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
    highp float HALATION_INTENSITY;
    highp float HALATION_DIFFUSION;
};

uniform UBO global;

uniform highp sampler2D PhosphorPass;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 TexCoord;
flat in highp float TabWeight;
flat in int HalfTabCount;
flat in highp float TabSize;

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
    highp float param = color.x;
    highp float param_1 = gamma;
    highp float param_2 = color.y;
    highp float param_3 = gamma;
    highp float param_4 = color.z;
    highp float param_5 = gamma;
    return vec3(srgb_to_linear(param, param_1), srgb_to_linear(param_2, param_3), srgb_to_linear(param_4, param_5));
}

highp vec3 decode_gamma(highp vec3 color)
{
    highp vec3 param = color;
    highp float param_1 = 2.400000095367431640625;
    return srgb_to_linear(param, param_1);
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
    highp float param = color.x;
    highp float param_1 = gamma;
    highp float param_2 = color.y;
    highp float param_3 = gamma;
    highp float param_4 = color.z;
    highp float param_5 = gamma;
    return vec3(linear_to_srgb(param, param_1), linear_to_srgb(param_2, param_3), linear_to_srgb(param_4, param_5));
}

highp vec3 encode_gamma(highp vec3 color)
{
    highp vec3 param = color;
    highp float param_1 = 2.400000095367431640625;
    return linear_to_srgb(param, param_1);
}

void main()
{
    highp float param = global.HALATION_INTENSITY;
    highp float param_1 = 0.0;
    highp float param_2 = 0.0;
    highp float param_3 = 1.0;
    if (mix_master(param, param_1, param_2, param_3) == 0.0)
    {
        FragColor = texture(PhosphorPass, TexCoord);
        return;
    }
    highp float sum = 1.0;
    highp vec3 param_4 = texture(PhosphorPass, TexCoord).xyz;
    highp vec3 color = decode_gamma(param_4);
    highp float weight = TabWeight;
    highp float weight_factor = weight * weight;
    highp float weight_step = weight * weight_factor;
    for (int i = 1; i <= HalfTabCount; i++)
    {
        highp float base_offset = float(i) * TabSize;
        highp vec2 pos_coord = vec2(TexCoord.x + (base_offset * global.OriginalSize.z), TexCoord.y);
        highp vec3 param_5 = texture(PhosphorPass, pos_coord).xyz;
        color += (decode_gamma(param_5) * weight);
        highp vec2 neg_coord = vec2(TexCoord.x + ((-base_offset) * global.OriginalSize.z), TexCoord.y);
        highp vec3 param_6 = texture(PhosphorPass, neg_coord).xyz;
        color += (decode_gamma(param_6) * weight);
        sum += (2.0 * weight);
        weight *= weight_step;
        weight_step *= weight_factor;
    }
    highp vec3 param_7 = color / vec3(sum);
    color = encode_gamma(param_7);
    FragColor = vec4(color, 1.0);
}

