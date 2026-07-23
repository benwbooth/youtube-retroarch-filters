#version 300 es
precision highp float;
precision highp int;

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

highp vec4 getSizes()
{
    highp vec2 sizeUncropped = vec2(global.pn_width_uncropped, global.pn_height_uncropped);
    highp vec2 sizeCropped = params.OutputSize.xy / vec2(global.pn_signal_res, 1.0);
    if (global.pn_width_integer_mul > 0.5)
    {
        sizeUncropped.x *= floor(0.500999987125396728515625 + (sizeCropped.x / sizeUncropped.x));
    }
    if (global.pn_height_integer_mul > 0.5)
    {
        sizeUncropped.y *= floor(0.500999987125396728515625 + (sizeCropped.y / sizeUncropped.y));
    }
    if (global.pn_dual_width_mode > 0.5)
    {
        highp float smallWidthUncropped = global.pn_width_secondary_uncropped;
        if (global.pn_width_integer_mul > 0.5)
        {
            smallWidthUncropped *= floor(0.500999987125396728515625 + (sizeCropped.x / smallWidthUncropped));
        }
        highp float smallDiff = abs(sizeCropped.x - smallWidthUncropped);
        highp float largeDiff = abs(sizeCropped.x - sizeUncropped.x);
        if (smallDiff < largeDiff)
        {
            sizeUncropped.x = smallWidthUncropped;
        }
    }
    return vec4(sizeUncropped, sizeCropped);
}

highp vec2 realPixelCoord()
{
    highp vec4 sizes = getSizes();
    highp vec2 sizeUncropped = sizes.xy;
    highp vec2 sizeCropped = sizes.zw;
    highp vec2 pixelCoord = (vTexCoord * sizeCropped) + ((sizeUncropped - sizeCropped) / vec2(2.0));
    pixelCoord.y = floor(pixelCoord.y + 0.00999999977648258209228515625);
    return pixelCoord;
}

highp float getNoise()
{
    highp vec2 pixelCoord = realPixelCoord();
    highp float _noise = 0.0;
    highp float offsetXPart = (((pixelCoord.x * 47.700000762939453125) / global.pn_scanline_dur) * 256.0) / 341.25;
    int offsetYPart = int(pixelCoord.y + 0.5);
    int offsetFramePart = int(float(params.FrameCount) + 0.5);
    highp float offsetFull = (offsetXPart + float(offsetYPart)) + float(262 * offsetFramePart);
    uint randOffset = uint(int(((global.pn_noise_rand_offset / 1000.0) * 2147483648.0) + 0.5));
    highp float minRate = global.pn_noise_min_rate;
    highp float maxRate = global.pn_noise_max_rate;
    for (int i = 0; i < int(global.pn_noise_counter + 0.5); i++)
    {
        uint _247 = randOffset;
        uint _252 = ((_247 * 48271u) + 0u) & 2147483647u;
        randOffset = _252;
        highp float rate = ((float(_252 >> 8u) / 8388607.0) * (maxRate - minRate)) + minRate;
        highp float overAmt = rate;
        highp float overAmtFrame = (overAmt * 262.0) - (floor(overAmt * 41.698596954345703125) * 6.283185482025146484375);
        _noise += ((sin(((offsetXPart * rate) + (float(offsetYPart) * overAmt)) + (float(offsetFramePart) * overAmtFrame)) * global.pn_noise_severity) / global.pn_noise_counter);
    }
    return _noise;
}

void main()
{
    highp vec4 orig = texture(Source, vTexCoord);
    if (global.pn_connection_type < (-0.5))
    {
        orig.x += getNoise();
    }
    FragColor = orig;
}

