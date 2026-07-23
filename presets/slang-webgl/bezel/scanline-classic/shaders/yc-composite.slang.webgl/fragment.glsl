#version 300 es
precision highp float;
precision highp int;

struct CarrierPhaseConfig
{
    highp float h_freq_hz;
    highp float sc_freq_hz;
    highp float pixel_time_px;
    highp float field_phase;
    highp float field;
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
    highp float CHROMA_BANDPASS_WIDTH;
    highp float CHROMA_EDGE_ATTEN_DB;
    highp float LUMA_LOWPASS_CUTOFF;
    highp float LUMA_LOWPASS_ATTEN;
    highp float LUMA_NOTCH_ENABLE;
    highp float LUMA_NOTCH_WIDTH;
    highp float LUMA_NOTCH_ATTEN_DB;
};

uniform Push config;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp float carrier_h_freq_hz;
in highp float carrier_sc_freq_hz;
in highp float carrier_pixel_time_px;
in highp float carrier_field_phase;
in highp float carrier_field;
in highp float sigma_bp;
in highp float sigma_notch;
in highp float sigma_lp;
layout(location = 0) out highp vec4 FragColor;

highp float sq(highp float x)
{
    return x * x;
}

highp float gaussian(highp float x, highp float sigma)
{
    if (sigma <= 0.0)
    {
        return float((x >= (-0.5)) && (x < 0.5));
    }
    highp float s = max(sigma, 1.1920928955078125e-07);
    return exp((-sq(x)) / (2.0 * sq(s)));
}

void main()
{
    highp vec2 UV = vTexCoord * config.OutputSize.xy;
    highp float line = floor(UV.y);
    highp float baseCenter = floor(UV.x) + 0.5;
    highp float Ax = UV.x - baseCenter;
    highp vec2 Tex = vec2(baseCenter * config.OutputSize.z, (line + 0.5) * config.OutputSize.w);
    highp vec2 dx = vec2(config.OutputSize.z, 0.0);
    highp vec2 yc0 = texture(Source, Tex).xy;
    highp float luma0 = yc0.x;
    highp float chroma0 = yc0.y;
    highp float bp_accum_c = 0.0;
    highp float notch_accum_y = 0.0;
    highp float sum_bp = 0.0;
    highp float sum_notch = 0.0;
    highp float lp_accum_y = 0.0;
    highp float sum_lp = 0.0;
    highp float f_sc_px = carrier_sc_freq_hz * carrier_pixel_time_px;
    highp float phase_scale = 6.283185482025146484375 * f_sc_px;
    highp float param = Ax;
    highp float param_1 = sigma_bp;
    highp float g_bp0 = gaussian(param, param_1);
    highp float w_bp0 = g_bp0 * cos(phase_scale * Ax);
    bp_accum_c += (w_bp0 * chroma0);
    sum_bp += g_bp0;
    highp float param_2 = Ax;
    highp float param_3 = sigma_notch;
    highp float g_notch0 = gaussian(param_2, param_3);
    highp float w_notch0 = g_notch0 * cos(phase_scale * Ax);
    notch_accum_y += (w_notch0 * luma0);
    sum_notch += g_notch0;
    highp float param_4 = Ax;
    highp float param_5 = sigma_lp;
    highp float g_lp0 = gaussian(param_4, param_5);
    lp_accum_y += (g_lp0 * luma0);
    sum_lp += g_lp0;
    for (int n = 1; n <= 32; n++)
    {
        highp float nf = float(n);
        highp float param_6 = nf - Ax;
        highp float param_7 = sigma_bp;
        highp float g_bp_r = gaussian(param_6, param_7);
        highp float param_8 = nf + Ax;
        highp float param_9 = sigma_bp;
        highp float g_bp_l = gaussian(param_8, param_9);
        highp float param_10 = nf - Ax;
        highp float param_11 = sigma_notch;
        highp float g_notch_r = gaussian(param_10, param_11);
        highp float param_12 = nf + Ax;
        highp float param_13 = sigma_notch;
        highp float g_notch_l = gaussian(param_12, param_13);
        highp float param_14 = nf - Ax;
        highp float param_15 = sigma_lp;
        highp float g_lp_r = gaussian(param_14, param_15);
        highp float param_16 = nf + Ax;
        highp float param_17 = sigma_lp;
        highp float g_lp_l = gaussian(param_16, param_17);
        if ((((((g_bp_r < 0.0039215688593685626983642578125) && (g_bp_l < 0.0039215688593685626983642578125)) && (g_notch_r < 0.0039215688593685626983642578125)) && (g_notch_l < 0.0039215688593685626983642578125)) && (g_lp_r < 0.0039215688593685626983642578125)) && (g_lp_l < 0.0039215688593685626983642578125))
        {
            break;
        }
        highp vec2 Tex_r = Tex + (dx * nf);
        highp vec2 yc_r = texture(Source, Tex_r).xy;
        highp vec2 Tex_l = Tex - (dx * nf);
        highp vec2 yc_l = texture(Source, Tex_l).xy;
        highp float w_bp_r = g_bp_r * cos(phase_scale * (nf - Ax));
        highp float w_bp_l = g_bp_l * cos(phase_scale * (nf + Ax));
        highp float w_notch_r = g_notch_r * cos(phase_scale * (nf - Ax));
        highp float w_notch_l = g_notch_l * cos(phase_scale * (nf + Ax));
        bp_accum_c += ((w_bp_r * yc_r.y) + (w_bp_l * yc_l.y));
        notch_accum_y += ((w_notch_r * yc_r.x) + (w_notch_l * yc_l.x));
        sum_bp += (g_bp_r + g_bp_l);
        sum_notch += (g_notch_r + g_notch_l);
        lp_accum_y += ((g_lp_r * yc_r.x) + (g_lp_l * yc_l.x));
        sum_lp += (g_lp_r + g_lp_l);
    }
    highp float c_bp = (2.0 * bp_accum_c) / max(sum_bp, 1.1920928955078125e-07);
    highp float y_bp_notch = (2.0 * notch_accum_y) / max(sum_notch, 1.1920928955078125e-07);
    highp float y_lp = lp_accum_y / max(sum_lp, 1.1920928955078125e-07);
    highp float y_notch = y_lp - y_bp_notch;
    highp float y_out = (config.LUMA_NOTCH_ENABLE > 0.5) ? y_notch : y_lp;
    highp float color = y_out + c_bp;
    FragColor = vec4(color, 0.0, 0.0, 1.0);
}

