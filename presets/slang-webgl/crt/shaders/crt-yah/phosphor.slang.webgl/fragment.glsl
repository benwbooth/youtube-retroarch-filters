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
};

uniform UBO global;

struct Push
{
    highp float PHOSPHOR_AMOUNT;
    highp float PHOSPHOR_DECAY;
};

uniform Push param;

uniform highp sampler2D Source;
uniform highp sampler2D PhosphorPassFeedback;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 TexCoord;

highp float mix_master(highp float value, highp float off_value, highp float min_value, highp float max_value)
{
    highp float scaled = off_value + ((value - off_value) * global.GLOBAL_MASTER);
    return clamp(scaled, min_value, max_value);
}

highp float srgb_to_linear(highp float value, highp float gamma)
{
    highp float _73;
    if (value <= 0.0404481999576091766357421875)
    {
        _73 = value / 12.9200000762939453125;
    }
    else
    {
        _73 = pow((value + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    return _73;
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

highp float GetUniformFrameFactor()
{
    highp float factor = 1.0;
    highp float _170;
    if (factor > 1.0)
    {
        _170 = round(factor);
    }
    else
    {
        _170 = round(factor * 4.0) / 4.0;
    }
    return _170;
}

highp float linear_to_srgb(highp float value, highp float gamma)
{
    highp float _117;
    if (value <= 0.0031306999735534191131591796875)
    {
        _117 = value * 12.9200000762939453125;
    }
    else
    {
        _117 = (1.05499994754791259765625 * pow(value, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    return _117;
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
    highp float param_1 = param.PHOSPHOR_AMOUNT;
    highp float param_2 = 0.0;
    highp float param_3 = 0.0;
    highp float param_4 = 1.0;
    if (mix_master(param_1, param_2, param_3, param_4) == 0.0)
    {
        FragColor = texture(Source, TexCoord);
        return;
    }
    highp vec3 param_5 = texture(Source, TexCoord).xyz;
    highp vec3 current = decode_gamma(param_5);
    highp vec3 param_6 = texture(PhosphorPassFeedback, TexCoord).xyz;
    highp vec3 feedback = decode_gamma(param_6);
    highp float r = feedback.x;
    highp float g = feedback.y;
    highp float b = feedback.z;
    highp float param_7 = param.PHOSPHOR_AMOUNT;
    highp float param_8 = 0.0;
    highp float param_9 = 0.0;
    highp float param_10 = 1.0;
    highp float amount = 1.0 / (mix_master(param_7, param_8, param_9, param_10) * 0.5);
    highp float decay = param.PHOSPHOR_DECAY + 1.0;
    decay *= GetUniformFrameFactor();
    highp float _258;
    if (r > 0.0)
    {
        _258 = pow(amount + pow(1.0 / r, 1.0 / decay), -decay);
    }
    else
    {
        _258 = r;
    }
    r = _258;
    highp float _276;
    if (g > 0.0)
    {
        _276 = pow(amount + pow(1.0 / g, 1.0 / decay), -decay);
    }
    else
    {
        _276 = g;
    }
    g = _276;
    highp float _294;
    if (b > 0.0)
    {
        _294 = pow(amount + pow(1.0 / b, 1.0 / decay), -decay);
    }
    else
    {
        _294 = b;
    }
    b = _294;
    r = max(current.x, r);
    g = max(current.y, g);
    b = max(current.z, b);
    highp vec3 param_11 = vec3(r, g, b);
    FragColor = vec4(encode_gamma(param_11), 1.0);
}

