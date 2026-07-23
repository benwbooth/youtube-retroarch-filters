#version 300 es
precision highp float;
precision highp int;

const float _357[15] = float[](0.0, 27.0, 49.0, 71.0, 87.0, 103.0, 119.0, 130.0, 146.0, 157.0, 174.0, 190.0, 206.0, 228.0, 255.0);
const vec3 _536[7] = vec3[](vec3(1.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 0.0, 1.0), vec3(1.0, 1.0, 0.0));
const vec3 _554[9] = vec3[](vec3(1.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(1.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 1.0, 0.0));
const float _865[16] = float[](0.22800000011920928955078125, 0.3120000064373016357421875, 0.551999986171722412109375, 0.87999999523162841796875, 0.615999996662139892578125, 0.839999973773956298828125, 1.10000002384185791015625, 1.10000002384185791015625, 0.1920000016689300537109375, 0.2560000121593475341796875, 0.448000013828277587890625, 0.71200001239776611328125, 0.5, 0.67599999904632568359375, 0.89600002765655517578125, 0.89600002765655517578125);
vec3 _708;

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

highp vec3 smpteBars(highp vec2 pos)
{
    highp float wholeRamp = pos.x * 8.0;
    highp float flooredWholeRamp = floor(pos.x * 8.0);
    if (pos.y < 0.75)
    {
        int index = 7 - int(flooredWholeRamp + 0.5);
        return vec3(float((index & 2) >> 1), float(index >> 2), float(index & 1));
    }
    else
    {
        if (pos.x > 0.875)
        {
            highp float partialRamp = wholeRamp - flooredWholeRamp;
            highp float steppedPartialRamp = floor(partialRamp * 3.0);
            return vec3((steppedPartialRamp - 1.0) * 0.07500000298023223876953125);
        }
        else
        {
            highp float normPos = pos.x / 0.875;
            highp float normY = (pos.y - 0.75) / 0.25;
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

highp vec3 colorRamps(highp vec2 pos)
{
    int x = int(pos.x * 17.0);
    int y = int(pos.y * 15.0);
    bool _512 = (x == 0) || (x == 16);
    bool _519;
    if (!_512)
    {
        _519 = (y & 1) == 0;
    }
    else
    {
        _519 = _512;
    }
    if (_519)
    {
        return vec3(0.0);
    }
    else
    {
        return mix(vec3(0.0), _536[y >> 1], vec3(float(x) / 15.0));
    }
}

highp vec3 hsvSpectrum(highp vec2 pos, bool widenKeyAreas)
{
    highp vec3 black = vec3(0.0);
    highp vec3 white = vec3(1.0);
    highp float scaledY = (pos.y * 7.0) + 0.5;
    int lowIndex = int(floor(scaledY) + 0.100000001490116119384765625);
    int highIndex = int(ceil(scaledY) + 0.100000001490116119384765625);
    highp float interpolation = scaledY - float(lowIndex);
    if (widenKeyAreas)
    {
        interpolation = min(interpolation * 1.5, 1.0);
    }
    highp vec3 mixedCenter = mix(_554[lowIndex], _554[highIndex], vec3(interpolation));
    highp float scaledX = pos.x * 2.0;
    if (scaledX < 1.0)
    {
        if (widenKeyAreas)
        {
            scaledX = min(scaledX * 1.5, 1.0);
        }
        return mix(black, mixedCenter, vec3(scaledX));
    }
    else
    {
        return mix(mixedCenter, white, vec3(scaledX - 1.0));
    }
}

highp vec3 nesFullPalette(highp vec2 pos)
{
    highp float hue = floor(pos.x * 16.0) / 15.0;
    highp float emphasis = floor(pos.y * 8.0) / 7.0;
    highp float level = floor(4.0 * ((pos.y * 8.0) - floor(pos.y * 8.0))) / 3.0;
    return vec3(hue, level, emphasis);
}

highp vec3 testPattern(highp vec2 pos)
{
    if (global.pn_test_pattern < 1.5)
    {
        highp vec2 param = pos;
        return smpteBars(param);
    }
    else
    {
        if (global.pn_test_pattern < 2.5)
        {
            highp vec2 param_1 = pos;
            return colorRamps(param_1);
        }
        else
        {
            if (global.pn_test_pattern < 3.5)
            {
                highp vec2 param_2 = pos;
                bool param_3 = false;
                return hsvSpectrum(param_2, param_3);
            }
            else
            {
                if (global.pn_test_pattern < 4.5)
                {
                    highp vec2 param_4 = pos;
                    bool param_5 = true;
                    return hsvSpectrum(param_4, param_5);
                }
                else
                {
                    if (global.pn_test_pattern < 5.5)
                    {
                        highp vec2 param_6 = pos;
                        return nesFullPalette(param_6);
                    }
                }
            }
        }
    }
}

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

int getPhaseIntNES(int yOff)
{
    highp vec2 pixelCoord = realPixelCoord();
    return int(((0.100000001490116119384765625 + (8.0 * pixelCoord.x)) + (4.0 * (pixelCoord.y + float(yOff)))) + float(4 * (int(float(params.FrameCount) + 0.100000001490116119384765625) % int(2.099999904632568359375 + global.pn_nes_phase_mod))));
}

int getPhaseIntNES()
{
    int param = 0;
    return getPhaseIntNES(param);
}

bool InColorp(int p, int color)
{
    return ((color + p) % 12) < 6;
}

highp vec3 fixGenColor(inout highp vec3 src)
{
    for (int i = 0; i < 3; i++)
    {
        src[i] = _357[int(min((src[i] * 16.0) + 0.5, 14.5))] / 255.0;
    }
    return src;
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
        uint _310;
        if (global.pn_color_screen_offset_modulo < 1.5)
        {
            _310 = params.FrameCount;
        }
        else
        {
            _310 = params.FrameCount % uint(int(global.pn_color_screen_offset_modulo + 0.5));
        }
        return 6.283185482025146484375 * (((((realOffX * global.pn_scanline_dur) * global.pn_color_freq) + global.pn_color_init_offset) + (global.pn_color_line_offset * (pixelCoord.y + float(yOff)))) + (float(_310) * global.pn_color_screen_offset));
    }
}

highp float getPhase()
{
    int param = 0;
    return getPhase(param);
}

void main()
{
    highp vec4 colorIn;
    if (global.pn_test_pattern > 0.5)
    {
        highp vec2 param = vTexCoord;
        highp vec3 _717 = testPattern(param);
        colorIn.x = _717.x;
        colorIn.y = _717.y;
        colorIn.z = _717.z;
    }
    else
    {
        bool _728 = global.pn_nes_enable < 0.5;
        bool _735;
        if (_728)
        {
            _735 = global.pn_rgb_blur_enable > 0.5;
        }
        else
        {
            _735 = _728;
        }
        if (_735)
        {
            int xscale = int((getSizes().x / global.pn_width_uncropped) + 0.5);
            highp vec3 sum = vec3(0.0);
            int size = int(((float(xscale) * global.pn_signal_res) * global.pn_rgb_blur_amount) + 0.5);
            int start = (-size) / 2;
            int end = start + size;
            for (int i = start; i < end; i++)
            {
                sum += texture(Source, vTexCoord - vec2(float(i) * params.OutputSize.z, 0.0)).xyz;
            }
            highp vec3 _801 = sum / vec3(float(size));
            colorIn.x = _801.x;
            colorIn.y = _801.y;
            colorIn.z = _801.z;
        }
        else
        {
            colorIn = texture(Source, vTexCoord);
        }
    }
    highp vec2 pixelCoord = realPixelCoord();
    if (global.pn_nes_enable > 0.5)
    {
        int p = getPhaseIntNES();
        int color = int(floor((colorIn.x * 15.0) + 0.5));
        int level = int(floor((colorIn.y * 3.0) + 0.5));
        int emphasis = int(floor((colorIn.z * 7.0) + 0.5));
        if (color > 13)
        {
            level = 1;
        }
        highp float black = 0.3120000064373016357421875;
        highp float white = 1.10000002384185791015625;
        int amtAtten = 0;
        bool _869 = (emphasis & 1) != int(0u);
        bool _876;
        if (_869)
        {
            int param_1 = p;
            int param_2 = 0;
            _876 = InColorp(param_1, param_2);
        }
        else
        {
            _876 = _869;
        }
        bool _890;
        if (!_876)
        {
            bool _882 = (emphasis & 2) != int(0u);
            bool _889;
            if (_882)
            {
                int param_3 = p;
                int param_4 = 4;
                _889 = InColorp(param_3, param_4);
            }
            else
            {
                _889 = _882;
            }
            _890 = _889;
        }
        else
        {
            _890 = _876;
        }
        bool _904;
        if (!_890)
        {
            bool _896 = (emphasis & 4) != int(0u);
            bool _903;
            if (_896)
            {
                int param_5 = p;
                int param_6 = 8;
                _903 = InColorp(param_5, param_6);
            }
            else
            {
                _903 = _896;
            }
            _904 = _903;
        }
        else
        {
            _904 = _890;
        }
        if (_904 && (color < 14))
        {
            amtAtten = 8;
        }
        highp float low = _865[(0 + level) + amtAtten];
        highp float high = _865[(4 + level) + amtAtten];
        if (color == 0)
        {
            low = high;
        }
        else
        {
            if (color > 12)
            {
                high = low;
            }
        }
        int param_7 = p;
        int param_8 = color;
        highp float sig = InColorp(param_7, param_8) ? high : low;
        sig = (sig - black) / (white - black);
        FragColor = vec4(sig, 0.0, 0.0, 1.0);
    }
    else
    {
        bool _959 = global.pn_genesis_palette > 0.5;
        bool _965;
        if (_959)
        {
            _965 = global.pn_test_pattern < 0.5;
        }
        else
        {
            _965 = _959;
        }
        if (_965)
        {
            highp vec3 param_9 = colorIn.xyz;
            highp vec3 _971 = fixGenColor(param_9);
            colorIn.x = _971.x;
            colorIn.y = _971.y;
            colorIn.z = _971.z;
        }
        highp float phase = getPhase();
        highp mat3 yuvMat;
        if (global.pn_modulator_std < 0.5)
        {
            yuvMat = mat3(vec3(0.2989999949932098388671875, -0.14712999761104583740234375, 0.6150000095367431640625), vec3(0.58700001239776611328125, -0.2888599932193756103515625, -0.51498997211456298828125), vec3(0.114000000059604644775390625, 0.43599998950958251953125, -0.100010000169277191162109375));
        }
        else
        {
            if (global.pn_modulator_std < 1.5)
            {
                yuvMat = mat3(vec3(0.2125999927520751953125, -0.099909998476505279541015625, 0.6150000095367431640625), vec3(0.715200006961822509765625, -0.3360899984836578369140625, -0.558610022068023681640625), vec3(0.072200000286102294921875, 0.43599998950958251953125, -0.0563899986445903778076171875));
            }
        }
        highp vec3 yuvCol = yuvMat * colorIn.xyz;
        if (global.pn_connection_type < 1.5)
        {
            highp float luma = yuvCol.x / global.pn_color_amplitude;
            highp float chroma = (yuvCol.y * sin(phase)) + (yuvCol.z * cos(phase));
            FragColor = vec4(luma, chroma, 0.0, 1.0);
        }
        else
        {
            if (global.pn_connection_type < 2.5)
            {
                FragColor = vec4(yuvCol, 1.0);
            }
        }
    }
}

