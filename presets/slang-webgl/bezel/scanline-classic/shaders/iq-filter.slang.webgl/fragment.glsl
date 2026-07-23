#version 300 es
precision highp float;
precision highp int;

struct TimebaseConfig
{
    highp float field;
    highp float field_phase;
    highp float h_freq_hz;
    highp float sc_freq_hz;
    highp float pixel_time;
    highp float pixel_time_px;
    highp float h_pixels;
    highp float v_lines_per_field;
    highp float v_lines_per_frame;
    highp float is_interlaced;
};

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    highp vec4 FrameHSize;
    uint FrameCount;
    highp float OriginalFPS;
    highp float V_FREQ_MODE;
    highp float V_FREQ;
    highp float SHORTEN_ODD_FIELD_TIME;
    highp float SC_FREQ_MODE;
    highp float SC_FREQ;
    highp float PIXEL_CLOCK_MODE;
    highp float PIXEL_CLOCK;
    highp float H_FREQ_MODE;
    highp float H_FREQ;
    highp float H_BLANK_FUZZ;
    highp float USB_BANDWIDTH;
    highp float LSB_BANDWIDTH;
    highp float USB_ROLL_OFF;
    highp float LSB_ROLL_OFF;
};

uniform Push config;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp float taps_i;
in highp float taps_q;
in highp float fc_i_norm;
in highp float fc_q_norm;
layout(location = 0) out highp vec4 FragColor;
in highp float tb_field;
in highp float tb_field_phase;
in highp float tb_h_freq_hz;
in highp float tb_sc_freq_hz;
in highp float tb_pixel_time;
in highp float tb_pixel_time_px;
in highp float tb_h_pixels;
in highp float tb_v_lines_per_field;
in highp float tb_v_lines_per_frame;
in highp float tb_is_interlaced;

highp float hamming(highp float n, highp float N)
{
    highp float Ne = max(N - 1.0, 1.0);
    highp float k = n + (0.5 * Ne);
    highp float x = (6.283185482025146484375 * k) / Ne;
    return 0.540000021457672119140625 - (0.4600000083446502685546875 * cos(x));
}

highp float sinc_lowpass_hamming(highp float n, highp float fc_norm, highp float N)
{
    highp float sinc;
    if (abs(n) < 1.1920928955078125e-07)
    {
        sinc = 2.0 * fc_norm;
    }
    else
    {
        highp float x = (6.283185482025146484375 * fc_norm) * n;
        sinc = sin(x) / (3.1415927410125732421875 * n);
    }
    highp float param = n;
    highp float param_1 = N;
    highp float w = hamming(param, param_1);
    return sinc * w;
}

highp float sinc_lowpass_hamming(highp float n, highp float fc_norm, highp float N, inout highp float w)
{
    highp float sinc;
    if (abs(n) < 1.1920928955078125e-07)
    {
        sinc = 2.0 * fc_norm;
    }
    else
    {
        highp float x = (6.283185482025146484375 * fc_norm) * n;
        sinc = sin(x) / (3.1415927410125732421875 * n);
    }
    highp float param = n;
    highp float param_1 = N;
    w = hamming(param, param_1);
    return sinc * w;
}

void main()
{
    highp vec2 UV = vTexCoord * config.OutputSize.xy;
    highp float line = floor(UV.y);
    highp float baseIndex = floor(UV.x);
    highp float baseCenter = baseIndex + 0.5;
    highp float Ax = UV.x - baseCenter;
    highp vec2 Tex = vec2(baseCenter * config.OutputSize.z, (floor(UV.y) + 0.5) * config.OutputSize.w);
    highp vec2 dx = vec2(config.OutputSize.z, 0.0);
    int max_tap_i = int(taps_i);
    int max_tap_q = int(taps_q);
    int max_tap = max(max_tap_i, max_tap_q);
    highp vec2 iq0 = texture(Source, Tex).xy;
    highp float i_signal = 0.0;
    highp float i_wsum = 0.0;
    highp float param = -Ax;
    highp float param_1 = fc_i_norm;
    highp float param_2 = taps_i;
    highp float coeff0_i = sinc_lowpass_hamming(param, param_1, param_2);
    i_signal = coeff0_i * iq0.x;
    i_wsum = coeff0_i;
    highp float q_signal = 0.0;
    highp float q_wsum = 0.0;
    highp float param_3 = -Ax;
    highp float param_4 = fc_q_norm;
    highp float param_5 = taps_q;
    highp float coeff0_q = sinc_lowpass_hamming(param_3, param_4, param_5);
    q_signal = coeff0_q * iq0.y;
    q_wsum = coeff0_q;
    int n_pairs = int(floor(float(max_tap) * 0.5));
    highp float param_9;
    highp float param_13;
    highp float param_17;
    highp float param_21;
    for (int n = 1; n <= 44; n++)
    {
        if (n > n_pairs)
        {
            break;
        }
        highp float nf = float(n);
        highp vec2 tex_r = Tex + (dx * nf);
        highp vec2 tex_l = Tex - (dx * nf);
        highp float env_max = 0.0;
        highp float coeff_r_i = 0.0;
        highp float coeff_l_i = 0.0;
        highp float coeff_r_q = 0.0;
        highp float coeff_l_q = 0.0;
        if (n <= max_tap_i)
        {
            highp float param_6 = nf - Ax;
            highp float param_7 = fc_i_norm;
            highp float param_8 = taps_i;
            highp float _284 = sinc_lowpass_hamming(param_6, param_7, param_8, param_9);
            highp float w_r_i = param_9;
            coeff_r_i = _284;
            highp float param_10 = (-nf) - Ax;
            highp float param_11 = fc_i_norm;
            highp float param_12 = taps_i;
            highp float _297 = sinc_lowpass_hamming(param_10, param_11, param_12, param_13);
            highp float w_l_i = param_13;
            coeff_l_i = _297;
            env_max = max(env_max, max(w_r_i, w_l_i));
        }
        if (n <= max_tap_q)
        {
            highp float param_14 = nf - Ax;
            highp float param_15 = fc_q_norm;
            highp float param_16 = taps_q;
            highp float _319 = sinc_lowpass_hamming(param_14, param_15, param_16, param_17);
            highp float w_r_q = param_17;
            coeff_r_q = _319;
            highp float param_18 = (-nf) - Ax;
            highp float param_19 = fc_q_norm;
            highp float param_20 = taps_q;
            highp float _332 = sinc_lowpass_hamming(param_18, param_19, param_20, param_21);
            highp float w_l_q = param_21;
            coeff_l_q = _332;
            env_max = max(env_max, max(w_r_q, w_l_q));
        }
        if (env_max < 0.0039215688593685626983642578125)
        {
            break;
        }
        highp vec2 iq_r = texture(Source, tex_r).xy;
        highp vec2 iq_l = texture(Source, tex_l).xy;
        i_signal += ((coeff_r_i * iq_r.x) + (coeff_l_i * iq_l.x));
        i_wsum += (coeff_r_i + coeff_l_i);
        q_signal += ((coeff_r_q * iq_r.y) + (coeff_l_q * iq_l.y));
        q_wsum += (coeff_r_q + coeff_l_q);
    }
    i_signal /= max(i_wsum, 1.1920928955078125e-07);
    q_signal /= max(q_wsum, 1.1920928955078125e-07);
    FragColor = vec4(i_signal, q_signal, 0.0, 1.0);
}

