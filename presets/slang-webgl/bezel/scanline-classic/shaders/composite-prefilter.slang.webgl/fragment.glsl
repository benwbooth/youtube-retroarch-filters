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
    highp float BANDPASS_ATTEN_DB;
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
    highp float COLOR_FILTER_MODE;
    highp float NOTCH_WIDTH;
    highp float NOTCH_ATTEN_DB;
    highp float BANDPASS_WIDTH;
    highp float COMB_FILTER_LUMA_ADAPT;
    highp float COMB_FILTER_CHROMA_ADAPT;
    highp float BW_MODE;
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

highp float compute_point_correlation(highp float ref, highp float cmp)
{
    highp float diff = abs(ref - cmp);
    highp float sum = ref + cmp;
    return 1.0 - (diff / max(sum, 1.1920928955078125e-07));
}

void main()
{
    highp vec2 UV = vTexCoord * config.OutputSize.xy;
    highp float line = floor(UV.y);
    highp float baseCenter = floor(UV.x) + 0.5;
    highp float Ax = UV.x - baseCenter;
    highp vec2 Tex = vec2(baseCenter * config.OutputSize.z, (line + 0.5) * config.OutputSize.w);
    highp vec2 dx = vec2(config.OutputSize.z, 0.0);
    highp float composite0 = texture(Source, Tex).x;
    highp float y_notch = 0.0;
    highp float c_notch = 0.0;
    bool _137 = config.COLOR_FILTER_MODE < 0.5;
    bool _144;
    if (!_137)
    {
        _144 = config.COLOR_FILTER_MODE >= 2.0;
    }
    else
    {
        _144 = _137;
    }
    if (_144)
    {
        highp float c_accum = 0.0;
        highp float sum_c = 0.0;
        highp float notch_accum = 0.0;
        highp float sum_notch = 0.0;
        highp float f_sc_px = carrier_sc_freq_hz * carrier_pixel_time_px;
        highp float phase_scale = 6.283185482025146484375 * f_sc_px;
        highp float param = Ax;
        highp float param_1 = sigma_bp;
        highp float g_bp0 = gaussian(param, param_1);
        highp float w_bp0 = g_bp0 * cos(phase_scale * Ax);
        c_accum += (w_bp0 * composite0);
        sum_c += g_bp0;
        highp float param_2 = Ax;
        highp float param_3 = sigma_notch;
        highp float g_notch0 = gaussian(param_2, param_3);
        highp float w_notch0 = g_notch0 * cos(phase_scale * Ax);
        notch_accum += (w_notch0 * composite0);
        sum_notch += g_notch0;
        for (int n = 1; n <= 32; n++)
        {
            highp float nf = float(n);
            highp float param_4 = nf - Ax;
            highp float param_5 = sigma_bp;
            highp float g_bp_r = gaussian(param_4, param_5);
            highp float param_6 = nf + Ax;
            highp float param_7 = sigma_bp;
            highp float g_bp_l = gaussian(param_6, param_7);
            highp float param_8 = nf - Ax;
            highp float param_9 = sigma_notch;
            highp float g_notch_r = gaussian(param_8, param_9);
            highp float param_10 = nf + Ax;
            highp float param_11 = sigma_notch;
            highp float g_notch_l = gaussian(param_10, param_11);
            if ((((g_bp_r < 0.0039215688593685626983642578125) && (g_bp_l < 0.0039215688593685626983642578125)) && (g_notch_r < 0.0039215688593685626983642578125)) && (g_notch_l < 0.0039215688593685626983642578125))
            {
                break;
            }
            highp vec2 Tex_r = Tex + (dx * nf);
            highp float comp_r = texture(Source, Tex_r).x;
            highp float w_bp_r = g_bp_r * cos(phase_scale * (nf - Ax));
            highp float w_notch_r = g_notch_r * cos(phase_scale * (nf - Ax));
            highp vec2 Tex_l = Tex - (dx * nf);
            highp float comp_l = texture(Source, Tex_l).x;
            highp float w_bp_l = g_bp_l * cos(phase_scale * (nf + Ax));
            highp float w_notch_l = g_notch_l * cos(phase_scale * (nf + Ax));
            c_accum += ((w_bp_r * comp_r) + (w_bp_l * comp_l));
            sum_c += (g_bp_r + g_bp_l);
            notch_accum += ((w_notch_r * comp_r) + (w_notch_l * comp_l));
            sum_notch += (g_notch_r + g_notch_l);
        }
        highp float c_bp = (2.0 * c_accum) / max(sum_c, 1.1920928955078125e-07);
        highp float notch_component = (2.0 * notch_accum) / max(sum_notch, 1.1920928955078125e-07);
        y_notch = composite0 - notch_component;
        c_notch = c_bp;
    }
    highp vec2 color_comb = vec2(0.0);
    if (config.COLOR_FILTER_MODE >= 1.0)
    {
        highp float cycles_per_line = carrier_sc_freq_hz / carrier_h_freq_hz;
        highp float frac_cycles = fract(cycles_per_line);
        highp float system_phase_shift = 6.283185482025146484375 * frac_cycles;
        if (system_phase_shift > 3.1415927410125732421875)
        {
            system_phase_shift -= 6.283185482025146484375;
        }
        highp float sc_phase_inc_per_px = (6.283185482025146484375 * carrier_sc_freq_hz) * carrier_pixel_time_px;
        highp float target_phase = 3.1415927410125732421875;
        highp float phase_correction_needed = target_phase - system_phase_shift;
        highp float dx_phase_offset_px = phase_correction_needed / sc_phase_inc_per_px;
        highp float period_px = 6.283185482025146484375 / sc_phase_inc_per_px;
        dx_phase_offset_px -= (round(dx_phase_offset_px / period_px) * period_px);
        highp vec2 dxy = vec2((-dx_phase_offset_px) * config.OutputSize.z, -config.OutputSize.w);
        highp float comb_taps_composite = texture(Source, Tex + dxy).x;
        highp float y1 = 0.5 * (composite0 + comb_taps_composite);
        highp float c1 = 0.5 * (composite0 - comb_taps_composite);
        if (config.COLOR_FILTER_MODE >= 1.5)
        {
            highp float param_12 = abs(composite0);
            highp float param_13 = abs(comb_taps_composite);
            highp float composite_corr = compute_point_correlation(param_12, param_13);
            highp float luma_w = smoothstep(config.COMB_FILTER_LUMA_ADAPT - 0.0500000007450580596923828125, config.COMB_FILTER_LUMA_ADAPT + 0.0500000007450580596923828125, composite_corr);
            color_comb.x = mix(y_notch, y1, luma_w);
            color_comb.y = c1;
        }
        else
        {
            color_comb = vec2(y1, c1);
        }
    }
    highp float y_out;
    highp float c_out;
    highp vec2 color;
    if (config.COLOR_FILTER_MODE < 0.5)
    {
        y_out = y_notch;
        c_out = c_notch;
        color = vec2(y_out, c_out);
    }
    else
    {
        if (config.COLOR_FILTER_MODE < 1.5)
        {
            y_out = color_comb.x;
            c_out = color_comb.y;
            color = vec2(y_out, c_out);
        }
        else
        {
            y_out = color_comb.x;
            c_out = color_comb.y;
            color = vec2(y_out, c_out);
        }
    }
    if (config.BW_MODE < 0.5)
    {
    }
    else
    {
        if (config.BW_MODE < 2.5)
        {
            color = vec2(y_out, 0.0);
        }
        else
        {
            if (config.BW_MODE < 3.5)
            {
                color = vec2(0.0, c_out);
            }
            else
            {
                color = vec2(y_out, c_out);
            }
        }
    }
    FragColor = vec4(color, vec2(composite0, 1.0));
}

