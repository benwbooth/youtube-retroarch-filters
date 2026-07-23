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
    highp float GLOBAL_MASTER;
    highp float SCREEN_RESOLUTION_SCALE;
    highp float SCREEN_ORIENTATION;
    highp float SCREEN_SCALE;
};

uniform UBO global;

struct Push
{
    highp float DECONVERGE_LINEAR;
    highp float DECONVERGE_RADIAL;
};

uniform Push param;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 TexCoord;
in highp vec2 TexCoordR;
in highp vec2 TexCoordG;
in highp vec2 TexCoordB;

highp float mix_master(highp float value, highp float off_value, highp float min_value, highp float max_value)
{
    highp float scaled = off_value + ((value - off_value) * global.GLOBAL_MASTER);
    return clamp(scaled, min_value, max_value);
}

highp float srgb_to_linear(highp float value, highp float gamma)
{
    highp float _69;
    if (value <= 0.0404481999576091766357421875)
    {
        _69 = value / 12.9200000762939453125;
    }
    else
    {
        _69 = pow((value + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    return _69;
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

highp float linear_to_srgb(highp float value, highp float gamma)
{
    highp float _114;
    if (value <= 0.0031306999735534191131591796875)
    {
        _114 = value * 12.9200000762939453125;
    }
    else
    {
        _114 = (1.05499994754791259765625 * pow(value, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    return _114;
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
    highp float param_1 = param.DECONVERGE_LINEAR;
    highp float param_2 = 0.0;
    highp float param_3 = -2.0;
    highp float param_4 = 2.0;
    bool _179 = mix_master(param_1, param_2, param_3, param_4) == 0.0;
    bool _191;
    if (_179)
    {
        highp float param_5 = param.DECONVERGE_RADIAL;
        highp float param_6 = 0.0;
        highp float param_7 = -2.0;
        highp float param_8 = 2.0;
        _191 = mix_master(param_5, param_6, param_7, param_8) == 0.0;
    }
    else
    {
        _191 = _179;
    }
    if (_191)
    {
        FragColor = texture(Source, TexCoord);
        return;
    }
    highp vec3 param_9 = texture(Source, TexCoord).xyz;
    highp vec3 color = decode_gamma(param_9);
    highp vec3 param_10 = texture(Source, TexCoordR).xyz;
    highp vec3 param_11 = texture(Source, TexCoordG).xyz;
    highp vec3 param_12 = texture(Source, TexCoordB).xyz;
    highp vec3 deconverge_color = vec3(decode_gamma(param_10).x, decode_gamma(param_11).y, decode_gamma(param_12).z);
    highp float param_13 = param.DECONVERGE_RADIAL;
    highp float param_14 = 0.0;
    highp float param_15 = -2.0;
    highp float param_16 = 2.0;
    highp float param_17 = param.DECONVERGE_LINEAR;
    highp float param_18 = 0.0;
    highp float param_19 = -2.0;
    highp float param_20 = 2.0;
    highp float limit = max(abs(mix_master(param_13, param_14, param_15, param_16)), abs(mix_master(param_17, param_18, param_19, param_20)));
    highp float merge = max(0.0, limit - 1.0);
    deconverge_color = mix((color + deconverge_color) / vec3(2.0), deconverge_color, vec3(merge));
    highp vec3 param_21 = deconverge_color;
    FragColor = vec4(encode_gamma(param_21), 1.0);
}

