#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp vec4 OutputSize;
    highp vec4 FinalViewportSize;
    uint FrameCount;
    uint FrameTimeDelta;
    highp float GLOBAL_MASTER;
    highp float SCREEN_RESOLUTION_SCALE;
    highp float SCREEN_ORIENTATION;
    highp float SCREEN_SCALE;
    highp float SCREEN_FREQUENCY;
};

uniform UBO global;

struct Push
{
    highp float COLOR_TEMPERATUE;
    highp float COLOR_CONTRAST;
    highp float COLOR_SATURATION;
    highp float COLOR_OVERFLOW;
    highp float COLOR_BRIGHTNESS;
    highp float COLOR_BRIGHTNESS_FLICKER;
    highp float SCANLINES_STRENGTH;
    highp float SCANLINES_OFFSET;
};

uniform Push param;

uniform highp sampler2D Source;

flat in int ScreenOrientation;
in highp float ScreenMultiple;
flat in uint FrequencyMod;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 TexCoord;

highp vec2 vec2o(highp float x, highp float y)
{
    highp vec2 _434;
    if (ScreenOrientation == 0)
    {
        _434 = vec2(x, y);
    }
    else
    {
        _434 = vec2(y, x);
    }
    return _434;
}

highp float srgb_to_linear(highp float value, highp float gamma)
{
    highp float _130;
    if (value <= 0.0404481999576091766357421875)
    {
        _130 = value / 12.9200000762939453125;
    }
    else
    {
        _130 = pow((value + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    return _130;
}

highp vec3 srgb_to_linear(highp vec3 color, highp float gamma)
{
    highp float param_1 = color.x;
    highp float param_2 = gamma;
    highp float param_3 = color.y;
    highp float param_4 = gamma;
    highp float param_5 = color.z;
    highp float param_6 = gamma;
    return vec3(srgb_to_linear(param_1, param_2), srgb_to_linear(param_3, param_4), srgb_to_linear(param_5, param_6));
}

highp vec3 decode_gamma(highp vec3 color)
{
    highp vec3 param_1 = color;
    highp float param_2 = 2.400000095367431640625;
    return srgb_to_linear(param_1, param_2);
}

highp float mix_master(highp float value, highp float off_value, highp float min_value, highp float max_value)
{
    highp float scaled = off_value + ((value - off_value) * global.GLOBAL_MASTER);
    return clamp(scaled, min_value, max_value);
}

highp vec3 apply_color_overflow(inout highp vec3 color, highp float overflow)
{
    if (overflow == 0.0)
    {
        return color;
    }
    highp vec3 color_overflow = (color * color) * overflow;
    color.x += (0.15205152332782745361328125 * color_overflow.y);
    color.x += (0.0153497196733951568603515625 * color_overflow.z);
    color.y += (0.15205152332782745361328125 * color_overflow.x);
    color.y += (0.0516374409198760986328125 * color_overflow.z);
    color.z += (0.0153497196733951568603515625 * color_overflow.x);
    color.z += (0.0516374409198760986328125 * color_overflow.y);
    return color;
}

highp vec3 apply_brightness(highp vec3 color, highp float brightness)
{
    return color * (1.0 + brightness);
}

highp float max_color(highp vec3 color)
{
    return max(max(color.x, color.y), color.z);
}

highp vec3 apply_contrast(highp vec3 color, highp float contrast)
{
    if (contrast == 0.0)
    {
        return color;
    }
    highp vec3 param_1 = color;
    highp float linear = clamp(max_color(param_1), 0.0, 1.0);
    highp float nonlinear = linear;
    nonlinear = (nonlinear * 2.0) - 1.0;
    nonlinear = sin((nonlinear * 3.141592502593994140625) * 0.5);
    nonlinear = (nonlinear + 1.0) * 0.5;
    highp float scale = mix(linear, nonlinear, contrast);
    highp float factor = scale / (linear + 9.9999997473787516355514526367188e-06);
    return color * factor;
}

highp vec3 apply_temperature(highp vec3 color, highp float white_point_relative)
{
    if (white_point_relative == 0.0)
    {
        return color;
    }
    highp mat3 _372;
    if (white_point_relative < 0.0)
    {
        _372 = mat3(vec3(1.04668915271759033203125, 0.056597299873828887939453125, -0.02677500061690807342529296875), vec3(-0.006178599782288074493408203125, 0.9779288768768310546875, 0.0521964989602565765380859375), vec3(-0.055953301489353179931640625, -0.0360764004290103912353515625, 0.841718494892120361328125));
    }
    else
    {
        _372 = mat3(vec3(0.969639599323272705078125, -0.0362020991742610931396484375, 0.0240234993398189544677734375), vec3(0.001201599952764809131622314453125, 1.01146495342254638671875, -0.044550500810146331787109375), vec3(0.044388599693775177001953125, 0.02780899964272975921630859375, 1.129950046539306640625));
    }
    highp mat3 white_point = _372;
    return mix(color, color * white_point, vec3(abs(white_point_relative)));
}

highp float get_luminance(highp vec3 color)
{
    return dot(color, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
}

highp vec3 apply_saturation(highp vec3 color, highp float saturation)
{
    if (saturation == 1.0)
    {
        return color;
    }
    highp vec3 param_1 = color;
    highp float luminance = get_luminance(param_1);
    return mix(vec3(luminance), color, vec3(saturation));
}

highp float get_luminance_corrected(inout highp vec3 color)
{
    highp float param_1 = param.COLOR_OVERFLOW;
    highp float param_2 = 0.0;
    highp float param_3 = 0.0;
    highp float param_4 = 2.0;
    highp vec3 param_5 = color;
    highp float param_6 = mix_master(param_1, param_2, param_3, param_4);
    highp vec3 _462 = apply_color_overflow(param_5, param_6);
    color = _462;
    highp float param_7 = param.COLOR_BRIGHTNESS;
    highp float param_8 = 0.0;
    highp float param_9 = -1.0;
    highp float param_10 = 4.0;
    highp vec3 param_11 = color;
    highp float param_12 = mix_master(param_7, param_8, param_9, param_10);
    color = apply_brightness(param_11, param_12);
    highp float param_13 = param.COLOR_CONTRAST;
    highp float param_14 = 0.0;
    highp float param_15 = -1.0;
    highp float param_16 = 2.0;
    highp vec3 param_17 = color;
    highp float param_18 = mix_master(param_13, param_14, param_15, param_16);
    color = apply_contrast(param_17, param_18);
    highp float param_19 = param.COLOR_TEMPERATUE * (-1.0);
    highp float param_20 = 0.0;
    highp float param_21 = -1.0;
    highp float param_22 = 1.0;
    highp vec3 param_23 = color;
    highp float param_24 = mix_master(param_19, param_20, param_21, param_22);
    color = apply_temperature(param_23, param_24);
    highp float param_25 = param.COLOR_SATURATION;
    highp float param_26 = 1.0;
    highp float param_27 = 0.0;
    highp float param_28 = 2.0;
    highp vec3 param_29 = color;
    highp float param_30 = mix_master(param_25, param_26, param_27, param_28);
    color = apply_saturation(param_29, param_30);
    color = min(vec3(1.0), color);
    highp vec3 param_31 = color;
    return get_luminance(param_31);
}

highp float normalized_sigmoid(highp float value, highp float slope)
{
    return (value - (value * slope)) / ((slope - ((abs(value) * 2.0) * slope)) + 1.0);
}

highp vec3 get_color(highp sampler2D source, highp vec2 tex_coord)
{
    highp float param_1 = 0.0;
    highp float param_2 = 1.0;
    highp vec2 texel_size = (global.SourceSize.zw * ScreenMultiple) * vec2o(param_1, param_2);
    highp float scanlines_offset = 0.0;
    if (param.SCANLINES_OFFSET > 0.0)
    {
        highp float offset_amount = 0.5;
        highp float _546;
        if (float(FrequencyMod) > 1.0)
        {
            _546 = 1.0;
        }
        else
        {
            _546 = (float(FrequencyMod) > 0.0) ? (-1.0) : 0.0;
        }
        scanlines_offset = _546;
        highp vec3 param_3 = texture(source, tex_coord + (texel_size * (scanlines_offset * offset_amount))).xyz;
        highp vec3 color = decode_gamma(param_3);
        highp vec3 param_4 = color;
        highp float _571 = get_luminance_corrected(param_4);
        highp float luma = _571;
        scanlines_offset *= ((luma * offset_amount) * param.SCANLINES_OFFSET);
    }
    else
    {
        scanlines_offset = abs(param.SCANLINES_OFFSET);
    }
    highp float param_5 = param.SCANLINES_STRENGTH;
    highp float param_6 = 0.0;
    highp float param_7 = 0.0;
    highp float param_8 = 1.0;
    highp float param_9 = mix_master(param_5, param_6, param_7, param_8);
    highp float param_10 = -0.5;
    scanlines_offset *= normalized_sigmoid(param_9, param_10);
    highp vec3 param_11 = texture(source, tex_coord + (texel_size * scanlines_offset)).xyz;
    return decode_gamma(param_11);
}

highp float get_brightness_offset(highp vec3 color)
{
    highp vec3 param_1 = color;
    highp float _613 = get_luminance_corrected(param_1);
    highp float luma = _613;
    highp float _618;
    if (float(FrequencyMod) > 1.0)
    {
        _618 = luma;
    }
    else
    {
        highp float _626;
        if (float(FrequencyMod) > 0.0)
        {
            _626 = -luma;
        }
        else
        {
            _626 = 0.0;
        }
        _618 = _626;
    }
    highp float brightness_offset = _618;
    highp float param_2 = param.COLOR_BRIGHTNESS_FLICKER * 0.5;
    highp float param_3 = 0.5;
    brightness_offset *= normalized_sigmoid(param_2, param_3);
    return brightness_offset;
}

highp float linear_to_srgb(highp float value, highp float gamma)
{
    highp float _174;
    if (value <= 0.0031306999735534191131591796875)
    {
        _174 = value * 12.9200000762939453125;
    }
    else
    {
        _174 = (1.05499994754791259765625 * pow(value, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    return _174;
}

highp vec3 linear_to_srgb(highp vec3 color, highp float gamma)
{
    highp float param_1 = color.x;
    highp float param_2 = gamma;
    highp float param_3 = color.y;
    highp float param_4 = gamma;
    highp float param_5 = color.z;
    highp float param_6 = gamma;
    return vec3(linear_to_srgb(param_1, param_2), linear_to_srgb(param_3, param_4), linear_to_srgb(param_5, param_6));
}

highp vec3 encode_gamma(highp vec3 color)
{
    highp vec3 param_1 = color;
    highp float param_2 = 2.400000095367431640625;
    return linear_to_srgb(param_1, param_2);
}

void main()
{
    bool _648 = param.COLOR_BRIGHTNESS_FLICKER == 0.0;
    bool _654;
    if (_648)
    {
        _654 = param.SCANLINES_OFFSET == 0.0;
    }
    else
    {
        _654 = _648;
    }
    if (_654)
    {
        FragColor = texture(Source, TexCoord);
        return;
    }
    highp vec2 param_1 = TexCoord;
    highp vec3 color = get_color(Source, param_1);
    highp vec3 param_2 = color;
    highp float brightness_offset = get_brightness_offset(param_2);
    highp vec3 param_3 = color;
    highp float param_4 = brightness_offset;
    highp vec3 param_5 = apply_brightness(param_3, param_4);
    FragColor = vec4(encode_gamma(param_5), 1.0);
}

