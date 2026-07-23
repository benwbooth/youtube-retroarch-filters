#version 300 es
precision highp float;
precision highp int;

const vec3 _689[8] = vec3[](vec3(1.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 0.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(0.0));
vec3 _744;

struct UBO
{
    highp mat4 MVP;
    highp float pn_test_pattern;
    highp float pn_test_pattern_split;
    highp float pn_signal_res;
    highp float pn_width_uncropped;
    highp float pn_height_uncropped;
    highp float pn_width_integer_mul;
    highp float pn_height_integer_mul;
    highp float pn_dual_width_mode;
    highp float pn_width_secondary_uncropped;
    highp float pn_scanline_dur;
    highp float pn_color_amplitude;
    highp float pn_color_freq;
    highp float pn_color_init_offset;
    highp float pn_color_line_offset;
    highp float pn_color_screen_offset;
    highp float pn_color_screen_offset_modulo;
    highp float pn_nes_enable;
    highp float pn_nes_phase_mod;
    highp float pn_nes_real_capture;
    highp float pn_nes_hue_skew;
    highp float pn_genesis_palette;
    highp float pn_genesis_jailbar_enable;
    highp float pn_genesis_jailbar_offset;
    highp float pn_genesis_jailbar_amplitude;
    highp float pn_rgb_blur_enable;
    highp float pn_rgb_blur_amount;
    highp float pn_modulator_std;
    highp float pn_modulator_luma_filter_type;
    highp float pn_modulator_luma_filter_width;
    highp float pn_modulator_luma_filter_level;
    highp float pn_modulator_luma_radius;
    highp float pn_modulator_luma_sigma;
    highp float pn_modulator_luma_res;
    highp float pn_modulator_luma_eq_f_lo;
    highp float pn_modulator_luma_eq_f_hi;
    highp float pn_modulator_luma_eq_g_lo;
    highp float pn_modulator_luma_eq_g_mid;
    highp float pn_modulator_luma_eq_g_hi;
    highp float pn_modulator_luma_eq_off;
    highp float pn_modulator_luma_eq_dist;
    highp float pn_modulator_chroma_filter_type;
    highp float pn_modulator_chroma_filter_width;
    highp float pn_modulator_chroma_filter_level;
    highp float pn_modulator_chroma_filter_level_diff;
    highp float pn_modulator_chroma_eq_f_lo;
    highp float pn_modulator_chroma_eq_f_hi;
    highp float pn_modulator_chroma_eq_g_lo;
    highp float pn_modulator_chroma_eq_g_mid;
    highp float pn_modulator_chroma_eq_g_hi;
    highp float pn_modulator_chroma_eq_off;
    highp float pn_modulator_chroma_eq_dist;
    highp float pn_demodulator_std;
    highp float pn_demodulator_std_defaults;
    highp float pn_demodulator_r_off;
    highp float pn_demodulator_r_amp;
    highp float pn_demodulator_g_off;
    highp float pn_demodulator_g_amp;
    highp float pn_demodulator_luma_filter_type;
    highp float pn_demodulator_luma_filter_width;
    highp float pn_demodulator_luma_filter_level;
    highp float pn_demodulator_luma_radius;
    highp float pn_demodulator_luma_sigma;
    highp float pn_demodulator_luma_res;
    highp float pn_demodulator_luma_eq_f_lo;
    highp float pn_demodulator_luma_eq_f_hi;
    highp float pn_demodulator_luma_eq_g_lo;
    highp float pn_demodulator_luma_eq_g_mid;
    highp float pn_demodulator_luma_eq_g_hi;
    highp float pn_demodulator_luma_eq_off;
    highp float pn_demodulator_luma_eq_dist;
    highp float pn_demodulator_chroma_filter_type;
    highp float pn_demodulator_chroma_filter_width;
    highp float pn_demodulator_chroma_filter_level;
    highp float pn_demodulator_chroma_filter_level_diff;
    highp float pn_demodulator_chroma_eq_f_lo;
    highp float pn_demodulator_chroma_eq_f_hi;
    highp float pn_demodulator_chroma_eq_g_lo;
    highp float pn_demodulator_chroma_eq_g_mid;
    highp float pn_demodulator_chroma_eq_g_hi;
    highp float pn_demodulator_chroma_eq_off;
    highp float pn_demodulator_chroma_eq_dist;
    highp float pn_demodulator_uv_filter_type;
    highp float pn_demodulator_uv_filter_width;
    highp float pn_connection_type;
    highp float pn_noise_rand_offset;
    highp float pn_noise_min_rate;
    highp float pn_noise_max_rate;
    highp float pn_noise_counter;
    highp float pn_noise_severity;
    highp float pn_bad_rgb_gamma;
    highp float pn_knob_contrast;
    highp float pn_knob_brightness;
    highp float pn_knob_saturation;
    highp float pn_knob_tint;
    highp float pn_rgb_smear_enable;
    highp float pn_rgb_smear_clamp;
    highp float pn_rgb_smear_rate;
    highp float pn_rgb_smear_limit;
    highp float pn_rgb_smear_res;
    highp float pn_gamma_type;
    highp float pn_g_CRT_l;
    highp float pn_power_gamma;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp vec4 FinalViewportSize;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float EOTF_1886a_inverse_max(highp float bl, highp float brightness, highp float contrast)
{
    highp float b = pow(bl, 0.4166666567325592041015625);
    highp float a = 6.81292057037353515625 - b;
    b = ((brightness * 100.0) / 250.0) + (b / a);
    a = contrast;
    highp float Lw = 1.0 * a;
    highp float Lb = min(b * a, 0.3499999940395355224609375);
    highp float k = Lw / pow(1.0 + Lb, 2.599999904632568359375);
    highp float sl = k * pow(0.3499999940395355224609375 + Lb, -0.4000000059604644775390625);
    highp float bc = 0.00446395017206668853759765625 * pow(bl, 1.234859943389892578125);
    highp float color = 1.0;
    color = pow(color, 1.0 / (1.0 - (0.00843282975256443023681640625 * pow(bl, 1.22743999958038330078125))));
    color = (color / (1.0 / (1.0 - bc))) + bc;
    color = pow(color / k, 0.3846153914928436279296875) - Lb;
    return color;
}

highp float EOTF_1886a_default_inverse_max(highp float brightness, highp float contrast)
{
    highp float Vc = 0.3499999940395355224609375;
    highp float a1 = 2.599999904632568359375;
    highp float a2 = 3.0;
    highp float Lw = contrast;
    highp float V = 1.0;
    highp float b = brightness;
    highp float k = Lw / pow(1.0 + b, a1);
    return pow(1.0 / k, 1.0 / a1) - b;
}

highp float gammaInverseMaxPickable()
{
    if (global.pn_gamma_type < 0.5)
    {
        highp float param = (-(100000.0 * log((72981.0 - (500000.0 / (3.0 * max(2.2999999523162841796875, global.pn_g_CRT_l)))) / 9058.0))) / 945461.0;
        highp float param_1 = global.pn_knob_brightness;
        highp float param_2 = global.pn_knob_contrast;
        return 1.0 / EOTF_1886a_inverse_max(param, param_1, param_2);
    }
    else
    {
        if (global.pn_gamma_type < 1.5)
        {
            highp float param_3 = global.pn_knob_brightness;
            highp float param_4 = global.pn_knob_contrast;
            return 1.0 / EOTF_1886a_default_inverse_max(param_3, param_4);
        }
        else
        {
            if (global.pn_gamma_type < 2.5)
            {
                return pow(global.pn_knob_contrast, 1.0 / global.pn_power_gamma);
            }
            else
            {
                highp float contr = (1.05499994754791259765625 * pow(global.pn_knob_contrast, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                return 1.0 / (((1.0 + global.pn_knob_brightness) / contr) - global.pn_knob_brightness);
            }
        }
    }
}

highp vec3 smpteBarsSplit(highp vec2 pos)
{
    highp float wholeRamp = pos.x * 8.0;
    highp float flooredWholeRamp = floor(pos.x * 8.0);
    if (pos.y < 0.75)
    {
        if (pos.y < 0.375)
        {
            return vec3(-43.0);
        }
        int index = 7 - int(flooredWholeRamp + 0.5);
        return vec3(float((index & 2) >> 1), float(index >> 2), float(index & 1));
    }
    else
    {
        if (pos.x > 0.875)
        {
            if (pos.y < 0.875)
            {
                return vec3(-43.0);
            }
            highp float partialRamp = wholeRamp - flooredWholeRamp;
            highp float steppedPartialRamp = floor(partialRamp * 3.0);
            return vec3((steppedPartialRamp - 1.0) * 0.07500000298023223876953125);
        }
        else
        {
            highp float normPos = pos.x / 0.875;
            highp float normY = (pos.y - 0.75) / 0.25;
            if (mod(normY, 0.25) < 0.125)
            {
                return vec3(-43.0);
            }
            highp float steppedPos = floor(normPos * 21.0);
            highp float finalRamp = (steppedPos - 10.0) / 10.0;
            if (normY < 0.25)
            {
                return vec3(finalRamp, 0.0, 0.0);
            }
            else
            {
                if (normY < 0.5)
                {
                    return vec3(0.0, finalRamp, 0.0);
                }
                else
                {
                    if (normY < 0.75)
                    {
                        return vec3(0.0, 0.0, finalRamp);
                    }
                    else
                    {
                        return vec3(finalRamp);
                    }
                }
            }
        }
    }
}

highp vec3 colorRampsSplit(highp vec2 pos)
{
    int x = int(pos.x * 17.0);
    int y = int(pos.y * 15.0);
    bool _665 = (x == 0) || (x == 16);
    bool _672;
    if (!_665)
    {
        _672 = (y & 1) == 1;
    }
    else
    {
        _672 = _665;
    }
    if (_672)
    {
        return vec3(-43.0);
    }
    else
    {
        return mix(vec3(0.0), _689[y >> 1], vec3(float(x) / 15.0));
    }
}

highp vec3 testPatternSplit(highp vec2 pos)
{
    if (global.pn_test_pattern < 1.5)
    {
        highp vec2 param = pos;
        return smpteBarsSplit(param);
    }
    else
    {
        if (global.pn_test_pattern < 2.5)
        {
            highp vec2 param_1 = pos;
            return colorRampsSplit(param_1);
        }
        else
        {
            if (global.pn_test_pattern < 3.5)
            {
                return vec3(-43.0);
            }
            else
            {
                if (global.pn_test_pattern < 4.5)
                {
                    return vec3(-43.0);
                }
                else
                {
                    if (global.pn_test_pattern < 5.5)
                    {
                        return vec3(-43.0);
                    }
                }
            }
        }
    }
}

highp float EOTF_1886a(inout highp float color, highp float bl, highp float brightness, highp float contrast)
{
    highp float b = pow(bl, 0.4166666567325592041015625);
    highp float a = 6.81292057037353515625 - b;
    b = ((brightness * 100.0) / 250.0) + (b / a);
    a = contrast;
    highp float Lw = 1.0 * a;
    highp float Lb = min(b * a, 0.3499999940395355224609375);
    highp float k = Lw / pow(1.0 + Lb, 2.599999904632568359375);
    highp float sl = k * pow(0.3499999940395355224609375 + Lb, -0.4000000059604644775390625);
    highp float _366;
    if (color >= 0.3499999940395355224609375)
    {
        _366 = k * pow(color + Lb, 2.599999904632568359375);
    }
    else
    {
        _366 = sl * pow(color + Lb, 3.0);
    }
    color = _366;
    highp float bc = 0.00446395017206668853759765625 * pow(bl, 1.234859943389892578125);
    color = min(max(color - bc, 0.0) * (1.0 / (1.0 - bc)), 1.0);
    color = pow(color, 1.0 - (0.00843282975256443023681640625 * pow(bl, 1.22743999958038330078125)));
    return color;
}

highp vec3 EOTF_1886a_f3(inout highp vec3 color, highp float BlackLevel, highp float brightness, highp float contrast)
{
    highp float param = color.x;
    highp float param_1 = BlackLevel;
    highp float param_2 = brightness;
    highp float param_3 = contrast;
    highp float _414 = EOTF_1886a(param, param_1, param_2, param_3);
    color.x = _414;
    highp float param_4 = color.y;
    highp float param_5 = BlackLevel;
    highp float param_6 = brightness;
    highp float param_7 = contrast;
    highp float _425 = EOTF_1886a(param_4, param_5, param_6, param_7);
    color.y = _425;
    highp float param_8 = color.z;
    highp float param_9 = BlackLevel;
    highp float param_10 = brightness;
    highp float param_11 = contrast;
    highp float _436 = EOTF_1886a(param_8, param_9, param_10, param_11);
    color.z = _436;
    return color;
}

highp float EOTF_1886a_default(highp float color, highp float brightness, highp float contrast)
{
    highp float Vc = 0.3499999940395355224609375;
    highp float a1 = 2.599999904632568359375;
    highp float a2 = 3.0;
    highp float Lw = contrast;
    highp float V = color;
    highp float b = brightness;
    highp float k = Lw / pow(1.0 + b, a1);
    if (V < Vc)
    {
        return (k * pow(Vc + b, a1 - a2)) * pow(V + b, a2);
    }
    else
    {
        return k * pow(V + b, a1);
    }
}

highp vec3 EOTF_1886a_default_f3(inout highp vec3 color, highp float brightness, highp float contrast)
{
    highp float param = color.x;
    highp float param_1 = brightness;
    highp float param_2 = contrast;
    color.x = EOTF_1886a_default(param, param_1, param_2);
    highp float param_3 = color.y;
    highp float param_4 = brightness;
    highp float param_5 = contrast;
    color.y = EOTF_1886a_default(param_3, param_4, param_5);
    highp float param_6 = color.z;
    highp float param_7 = brightness;
    highp float param_8 = contrast;
    color.z = EOTF_1886a_default(param_6, param_7, param_8);
    return color;
}

highp vec3 sRGB_to_linear(inout highp vec3 color, highp float gamma)
{
    color = clamp(color, vec3(0.0), vec3(1.0));
    highp float _79;
    if (color.x <= 0.040449999272823333740234375)
    {
        _79 = color.x / 12.9200000762939453125;
    }
    else
    {
        _79 = pow((color.x + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    color.x = _79;
    highp float _101;
    if (color.y <= 0.040449999272823333740234375)
    {
        _101 = color.y / 12.9200000762939453125;
    }
    else
    {
        _101 = pow((color.y + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    color.y = _101;
    highp float _120;
    if (color.z <= 0.040449999272823333740234375)
    {
        _120 = color.z / 12.9200000762939453125;
    }
    else
    {
        _120 = pow((color.z + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    color.z = _120;
    return color;
}

void main()
{
    highp vec3 rgb;
    if (global.pn_rgb_smear_enable < 0.5)
    {
        rgb = texture(Source, vTexCoord).xyz;
    }
    else
    {
        highp vec3 col = vec3(0.0);
        highp vec3 maxes = vec3(global.pn_rgb_smear_rate);
        highp float i = max(0.0, vTexCoord.x - (floor((params.OutputSize.x * global.pn_rgb_smear_limit) / 100.0) * params.OutputSize.z));
        while (i < (vTexCoord.x - (0.5 * params.OutputSize.z)))
        {
            col = max((col + texture(Source, vec2(i, vTexCoord.y)).xyz) - maxes, vec3(0.0));
            i += max((params.OutputSize.z * global.pn_signal_res) / pow(2.0, global.pn_rgb_smear_res), params.OutputSize.z);
        }
        col += texture(Source, vTexCoord).xyz;
        col = min(col, maxes);
        rgb = min(col, vec3(1.0));
    }
    rgb /= vec3(gammaInverseMaxPickable());
    rgb = (rgb * (1.0 + global.pn_knob_brightness)) - vec3(global.pn_knob_brightness);
    bool _859 = global.pn_test_pattern_split > 0.5;
    bool _865;
    if (_859)
    {
        _865 = global.pn_test_pattern > 0.5;
    }
    else
    {
        _865 = _859;
    }
    if (_865)
    {
        highp vec2 param = vTexCoord;
        highp vec3 rgb2 = testPatternSplit(param);
        if (any(notEqual(rgb2, vec3(-43.0))))
        {
            rgb = rgb2;
        }
    }
    if (global.pn_gamma_type < 0.5)
    {
        highp vec3 param_1 = rgb;
        highp float param_2 = (-(100000.0 * log((72981.0 - (500000.0 / (3.0 * max(2.2999999523162841796875, global.pn_g_CRT_l)))) / 9058.0))) / 945461.0;
        highp float param_3 = global.pn_knob_brightness;
        highp float param_4 = global.pn_knob_contrast;
        highp vec3 _906 = EOTF_1886a_f3(param_1, param_2, param_3, param_4);
        FragColor = vec4(_906, 1.0);
    }
    else
    {
        if (global.pn_gamma_type < 1.5)
        {
            highp vec3 param_5 = rgb;
            highp float param_6 = global.pn_knob_brightness;
            highp float param_7 = global.pn_knob_contrast;
            highp vec3 _925 = EOTF_1886a_default_f3(param_5, param_6, param_7);
            FragColor = vec4(clamp(_925, vec3(0.0), vec3(1.0)), 1.0);
        }
        else
        {
            if (global.pn_gamma_type < 2.5)
            {
                rgb = max((rgb + vec3(global.pn_knob_brightness)) / vec3(1.0 + global.pn_knob_brightness), vec3(0.0));
                rgb *= pow(global.pn_knob_contrast, 1.0 / global.pn_power_gamma);
                FragColor = vec4(pow(min(rgb, vec3(1.0)), vec3(global.pn_power_gamma)), 1.0);
            }
            else
            {
                highp float contr = (1.05499994754791259765625 * pow(global.pn_knob_contrast, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                rgb = ((rgb + vec3(global.pn_knob_brightness)) / vec3(1.0 + global.pn_knob_brightness)) * contr;
                highp vec3 param_8 = rgb;
                highp float param_9 = 2.400000095367431640625;
                highp vec3 _992 = sRGB_to_linear(param_8, param_9);
                FragColor = vec4(_992, 1.0);
            }
        }
    }
}

