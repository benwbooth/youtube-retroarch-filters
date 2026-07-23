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

highp float getFreqFactor()
{
    if (global.pn_nes_enable > 0.5)
    {
        return 0.14608405530452728271484375;
    }
    else
    {
        return (((global.pn_scanline_dur / getSizes().x) / global.pn_signal_res) * 2.0) * 3.1415927410125732421875;
    }
}

highp float sinc(highp float x)
{
    if (x == 0.0)
    {
        return 1.0;
    }
    else
    {
        return sin(x) / x;
    }
}

highp float blackman(int samplePos, int width)
{
    return (0.4199999868869781494140625 - (0.5 * cos((6.283185482025146484375 * float(samplePos)) / float(width)))) + (0.07999999821186065673828125 * cos((12.56637096405029296875 * float(samplePos)) / float(width)));
}

highp vec4 lowpass(highp float halfWidth, highp float level)
{
    highp float freqFactor = getFreqFactor();
    highp float levelFixed = level * freqFactor;
    int halfWidthInt = int(floor((halfWidth * (global.pn_signal_res * (((((getSizes().x / 320.0) * 47.700000762939453125) / global.pn_scanline_dur) * 3.579545497894287109375) / global.pn_color_freq))) + 0.5));
    highp float totalMax = 0.0;
    highp vec4 lowPassed = vec4(0.0);
    int _486 = -halfWidthInt;
    for (int i = _486; i <= halfWidthInt; i++)
    {
        highp vec4 samp = texture(Source, vTexCoord + vec2(float(i) * params.OutputSize.z, 0.0));
        highp float param = levelFixed * float(i);
        int param_1 = i + halfWidthInt;
        int param_2 = halfWidthInt * 2;
        highp float factor = (levelFixed * sinc(param)) * blackman(param_1, param_2);
        totalMax += factor;
        lowPassed += (samp * factor);
    }
    return lowPassed / vec4(totalMax);
}

highp vec4 lowpassGaussian(highp float sigma, highp float radius)
{
    highp float SIGMA_H = sigma * (global.pn_signal_res * (((((getSizes().x / 320.0) * 47.700000762939453125) / global.pn_scanline_dur) * 3.579545497894287109375) / global.pn_color_freq));
    highp float _580 = radius * (global.pn_signal_res * (((((getSizes().x / 320.0) * 47.700000762939453125) / global.pn_scanline_dur) * 3.579545497894287109375) / global.pn_color_freq));
    highp float invsqrsigma = 1.0 / ((2.0 * SIGMA_H) * SIGMA_H);
    highp float f = fract(params.OutputSize.x * vTexCoord.x);
    f = 0.5 - f;
    highp vec2 tex = (floor(params.OutputSize.xy * vTexCoord) * params.OutputSize.zw) + (params.OutputSize.zw * 0.5);
    highp vec4 color = vec4(0.0);
    highp vec2 dx = vec2(params.OutputSize.z, 0.0);
    highp vec4 baseTex = texture(Source, tex);
    highp float wsum = 0.0;
    highp float _625 = -_580;
    highp float SIZEH = _580;
    highp float n = _625;
    do
    {
        highp vec4 pixel = texture(Source, tex + (dx * n));
        highp float w = exp((-pow(n + f, 2.0)) * invsqrsigma);
        color += (pixel * w);
        wsum += w;
        n += 1.0;
    } while (n <= SIZEH);
    color /= vec4(wsum);
    return color;
}

highp float d(highp float x, highp float b)
{
    return (3.1415927410125732421875 * b) * min(abs(x) + 0.5, 1.0 / b);
}

highp float e(highp float x, highp float b)
{
    return (3.1415927410125732421875 * b) * min(max(abs(x) - 0.5, (-1.0) / b), 1.0 / b);
}

highp vec4 lowpassGTU(highp float signalRes)
{
    highp float offset = fract((vTexCoord.x * params.OutputSize.x) - 0.5);
    highp float _705;
    if (global.pn_nes_enable < 0.5)
    {
        _705 = params.OutputSize.x * (((((getSizes().x / 320.0) * 47.700000762939453125) / global.pn_scanline_dur) * 3.579545497894287109375) / global.pn_color_freq);
    }
    else
    {
        _705 = getSizes().x * global.pn_signal_res;
    }
    highp float range = ceil(0.5 + (_705 / signalRes));
    highp float _738;
    if (global.pn_nes_enable < 0.5)
    {
        _738 = params.OutputSize.z / (((((getSizes().x / 320.0) * 47.700000762939453125) / global.pn_scanline_dur) * 3.579545497894287109375) / global.pn_color_freq);
    }
    else
    {
        _738 = (1.0 / getSizes().x) / global.pn_signal_res;
    }
    highp float Y = signalRes * _738;
    highp vec4 combined = vec4(0.0);
    highp float _767 = 1.0 - range;
    for (highp float i = _767; i < (range + 1.0); i += 1.0)
    {
        highp float X = offset - i;
        highp vec4 c = texture(Source, vec2(vTexCoord.x - (X * params.OutputSize.z), vTexCoord.y));
        highp float param = X;
        highp float param_1 = Y;
        highp float param_2 = X;
        highp float param_3 = Y;
        highp float param_4 = X;
        highp float param_5 = Y;
        highp float param_6 = X;
        highp float param_7 = Y;
        c *= ((((d(param, param_1) + sin(d(param_2, param_3))) - e(param_4, param_5)) - sin(e(param_6, param_7))) / 6.283185482025146484375);
        combined += c;
    }
    return combined;
}

highp vec4 lowpassFullPhase(highp float width)
{
    highp float _880;
    if (global.pn_nes_enable < 0.5)
    {
        _880 = ((getSizes().x * global.pn_signal_res) / global.pn_scanline_dur) / global.pn_color_freq;
    }
    else
    {
        _880 = 12.0;
    }
    highp float wavelength = _880;
    wavelength *= width;
    int start = int(ceil((-wavelength) / 2.0) + 0.5);
    highp float end = float(start) + floor(wavelength + 0.5);
    highp vec4 sum = vec4(0.0);
    for (int i = start; float(i) < end; i++)
    {
        highp vec4 samp = texture(Source, vTexCoord + vec2(float(i) * params.OutputSize.z, 0.0));
        sum += samp;
    }
    return sum / vec4(end - float(start));
}

highp vec4 twoPointCombLuma()
{
    highp float halfPhase;
    if (global.pn_nes_enable > 0.5)
    {
        halfPhase = 6.0 * params.OutputSize.z;
    }
    else
    {
        halfPhase = ceil((((getSizes().x * global.pn_signal_res) / global.pn_scanline_dur) / global.pn_color_freq) / 2.0) * params.OutputSize.z;
    }
    return (texture(Source, vTexCoord + vec2(halfPhase / 2.0, 0.0)) + texture(Source, vTexCoord - vec2(halfPhase / 2.0, 0.0))) / vec4(2.0);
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

int getPhaseIntNES(int yOff)
{
    highp vec2 pixelCoord = realPixelCoord();
    return int(((0.100000001490116119384765625 + (8.0 * pixelCoord.x)) + (4.0 * (pixelCoord.y + float(yOff)))) + float(4 * (int(float(params.FrameCount) + 0.100000001490116119384765625) % int(2.099999904632568359375 + global.pn_nes_phase_mod))));
}

highp float getPhase(int yOff)
{
    if (global.pn_nes_enable > 0.5)
    {
        int param = yOff;
        int p = getPhaseIntNES(param);
        return (6.283185482025146484375 * float(p + 3)) / 12.0;
    }
    else
    {
        highp vec2 pixelCoord = realPixelCoord();
        highp float realOffX = pixelCoord.x / getSizes().x;
        uint _344;
        if (global.pn_color_screen_offset_modulo < 1.5)
        {
            _344 = params.FrameCount;
        }
        else
        {
            _344 = params.FrameCount % uint(int(global.pn_color_screen_offset_modulo + 0.5));
        }
        return 6.283185482025146484375 * (((((realOffX * global.pn_scanline_dur) * global.pn_color_freq) + global.pn_color_init_offset) + (global.pn_color_line_offset * (pixelCoord.y + float(yOff)))) + (float(_344) * global.pn_color_screen_offset));
    }
}

highp float getPhase()
{
    int param = 0;
    return getPhase(param);
}

highp vec4 twoLineComb(bool chroma)
{
    highp float _954;
    if (global.pn_nes_enable < 0.5)
    {
        _954 = ((getSizes().x * global.pn_signal_res) / global.pn_scanline_dur) / global.pn_color_freq;
    }
    else
    {
        _954 = 12.0;
    }
    highp float wavelength = _954;
    highp float thisOffset = mod((getPhase() / 2.0) / 3.1415927410125732421875, 1.0);
    int param = -1;
    highp float prevOffset = mod(((getPhase(param) / 2.0) / 3.1415927410125732421875) + 0.5, 1.0);
    highp float diff = mod((thisOffset - prevOffset) + 0.5, 1.0) - 0.5;
    highp vec4 thisLuma = texture(Source, vTexCoord);
    highp vec4 prevLuma = texture(Source, vTexCoord + (params.OutputSize.zw * vec2(diff * wavelength, -0.999000012874603271484375)));
    return (thisLuma + (prevLuma * float(chroma ? (-1) : 1))) / vec4(2.0);
}

highp vec4 threeLineComb(bool chroma)
{
    highp float _1023;
    if (global.pn_nes_enable < 0.5)
    {
        _1023 = ((getSizes().x * global.pn_signal_res) / global.pn_scanline_dur) / global.pn_color_freq;
    }
    else
    {
        _1023 = 12.0;
    }
    highp float wavelength = _1023;
    highp float thisOffset = mod((getPhase() / 2.0) / 3.1415927410125732421875, 1.0);
    int param = -1;
    highp float prevOffset = mod(((getPhase(param) / 2.0) / 3.1415927410125732421875) + 0.5, 1.0);
    int param_1 = 1;
    highp float nextOffset = mod(((getPhase(param_1) / 2.0) / 3.1415927410125732421875) + 0.5, 1.0);
    highp float diffPrev = mod((thisOffset - prevOffset) + 0.5, 1.0) - 0.5;
    highp float diffNext = mod((thisOffset - nextOffset) + 0.5, 1.0) - 0.5;
    highp vec4 thisLuma = texture(Source, vTexCoord);
    highp vec4 prevLuma = texture(Source, vTexCoord + (params.OutputSize.zw * vec2(diffPrev * wavelength, -0.999000012874603271484375)));
    highp vec4 nextLuma = texture(Source, vTexCoord + (params.OutputSize.zw * vec2(diffNext * wavelength, 0.999000012874603271484375)));
    return (thisLuma + (((prevLuma + nextLuma) / vec4(2.0)) * float(chroma ? (-1) : 1))) / vec4(2.0);
}

highp vec4 lowpassPickable(highp float type, highp float halfWidth, highp float level, highp float gaussSigma, highp float gaussRadius, highp float signalRes)
{
    if (type < (-0.5))
    {
        return texture(Source, vTexCoord);
    }
    else
    {
        if (type < 0.5)
        {
            highp float param = halfWidth;
            highp float param_1 = level;
            return lowpass(param, param_1);
        }
        else
        {
            if (type < 1.5)
            {
                highp float param_2 = gaussSigma;
                highp float param_3 = gaussRadius;
                return lowpassGaussian(param_2, param_3);
            }
            else
            {
                if (type < 2.5)
                {
                    highp float param_4 = signalRes;
                    return lowpassGTU(param_4);
                }
                else
                {
                    if (type < 3.5)
                    {
                        highp float param_5 = 1.0;
                        return lowpassFullPhase(param_5);
                    }
                    else
                    {
                        if (type < 4.5)
                        {
                            return twoPointCombLuma();
                        }
                        else
                        {
                            if (type < 5.5)
                            {
                                bool param_6 = false;
                                return twoLineComb(param_6);
                            }
                            else
                            {
                                bool param_7 = false;
                                return threeLineComb(param_7);
                            }
                        }
                    }
                }
            }
        }
    }
}

highp float getBurstRate()
{
    if (global.pn_nes_enable > 0.5)
    {
        return 0.52359879016876220703125;
    }
    else
    {
        return (((6.283185482025146484375 / global.pn_signal_res) / getSizes().x) * global.pn_scanline_dur) * global.pn_color_freq;
    }
}

highp vec4 bandpass(highp float halfWidth, highp float levelLo, highp float levelHi)
{
    highp float freqFactor = getFreqFactor();
    highp float levelFixedLo = levelLo * freqFactor;
    highp float levelFixedHi = levelHi * freqFactor;
    int halfWidthInt = int(floor((halfWidth * (global.pn_signal_res * (((((getSizes().x / 320.0) * 47.700000762939453125) / global.pn_scanline_dur) * 3.579545497894287109375) / global.pn_color_freq))) + 0.5));
    highp float burstRate = getBurstRate();
    highp vec4 bandPassed = vec4(0.0);
    highp float maxSum = 0.0;
    int _1227 = -halfWidthInt;
    for (int i = _1227; i <= halfWidthInt; i++)
    {
        highp vec4 samp = texture(Source, vTexCoord + vec2(float(i) * params.OutputSize.z, 0.0));
        int param = i + halfWidthInt;
        int param_1 = halfWidthInt * 2;
        highp float window = blackman(param, param_1);
        highp float param_2 = levelFixedLo * float(i);
        highp float factorLo = levelFixedLo * sinc(param_2);
        highp float param_3 = levelFixedHi * float(i);
        highp float factorHi = levelFixedHi * sinc(param_3);
        highp float factor = factorHi - factorLo;
        bandPassed += (samp * (window * factor));
        maxSum += ((window * factor) * cos(burstRate * float(i)));
    }
    return bandPassed / vec4(maxSum);
}

highp vec4 twoPointCombChroma()
{
    highp float halfPhase;
    if (global.pn_nes_enable < 0.5)
    {
        halfPhase = ((params.OutputSize.z * global.pn_signal_res) / 2.0) / ((global.pn_scanline_dur * global.pn_color_freq) / getSizes().x);
    }
    else
    {
        halfPhase = params.OutputSize.z * 6.0;
    }
    return (texture(Source, vTexCoord + vec2(halfPhase / 2.0, 0.0)) - texture(Source, vTexCoord - vec2(halfPhase / 2.0, 0.0))) / vec4(2.0);
}

highp vec4 bandpassPickable(highp float type, highp float halfWidth, highp float level, highp float levelDiff)
{
    if (type < (-0.5))
    {
        return texture(Source, vTexCoord);
    }
    else
    {
        if (type < 0.5)
        {
            highp float param = halfWidth;
            highp float param_1 = level;
            highp float param_2 = levelDiff;
            return bandpass(param, param_1, param_2);
        }
        else
        {
            if (type < 1.5)
            {
                return twoPointCombChroma();
            }
            else
            {
                if (type < 2.5)
                {
                    bool param_3 = true;
                    return twoLineComb(param_3);
                }
                else
                {
                    bool param_4 = true;
                    return threeLineComb(param_4);
                }
            }
        }
    }
}

void main()
{
    highp vec4 orig = texture(Source, vTexCoord);
    bool _1396 = global.pn_nes_enable > 0.5;
    bool _1404;
    if (!_1396)
    {
        _1404 = global.pn_connection_type > 1.5;
    }
    else
    {
        _1404 = _1396;
    }
    if (_1404)
    {
        FragColor = orig;
    }
    else
    {
        highp float luma = 0.0;
        highp float chroma = 0.0;
        highp float param = global.pn_modulator_luma_filter_type;
        highp float param_1 = global.pn_modulator_luma_filter_width;
        highp float param_2 = global.pn_modulator_luma_filter_level;
        highp float param_3 = global.pn_modulator_luma_sigma;
        highp float param_4 = global.pn_modulator_luma_radius;
        highp float param_5 = global.pn_modulator_luma_res;
        luma = lowpassPickable(param, param_1, param_2, param_3, param_4, param_5).x;
        highp float param_6 = global.pn_modulator_chroma_filter_type;
        highp float param_7 = global.pn_modulator_chroma_filter_width;
        highp float param_8 = global.pn_modulator_chroma_filter_level;
        highp float param_9 = global.pn_modulator_chroma_filter_level_diff;
        chroma = bandpassPickable(param_6, param_7, param_8, param_9).y;
        bool _1459 = global.pn_connection_type < 0.5;
        bool _1466;
        if (_1459)
        {
            _1466 = global.pn_genesis_jailbar_enable > 0.5;
        }
        else
        {
            _1466 = _1459;
        }
        if (_1466)
        {
            highp vec2 pixelCoord = realPixelCoord();
            chroma += ((0.0074999998323619365692138671875 * global.pn_genesis_jailbar_amplitude) * (-cos((3.1415927410125732421875 * pixelCoord.x) + (6.283185482025146484375 * global.pn_genesis_jailbar_offset))));
        }
        if (global.pn_connection_type < 0.5)
        {
            FragColor = vec4(luma + chroma, 0.0, 0.0, 1.0);
        }
        else
        {
            FragColor = vec4(chroma, luma, 0.0, 1.0);
        }
    }
}

