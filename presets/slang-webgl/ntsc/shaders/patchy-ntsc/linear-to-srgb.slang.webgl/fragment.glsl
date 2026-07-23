#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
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

highp vec3 linear_to_sRGB(inout highp vec3 color, highp float gamma)
{
    color = clamp(color, vec3(0.0), vec3(1.0));
    highp float _28;
    if (color.x <= 0.00313066854141652584075927734375)
    {
        _28 = color.x * 12.9200000762939453125;
    }
    else
    {
        _28 = (1.05499994754791259765625 * pow(color.x, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.x = _28;
    highp float _51;
    if (color.y <= 0.00313066854141652584075927734375)
    {
        _51 = color.y * 12.9200000762939453125;
    }
    else
    {
        _51 = (1.05499994754791259765625 * pow(color.y, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.y = _51;
    highp float _71;
    if (color.z <= 0.00313066854141652584075927734375)
    {
        _71 = color.z * 12.9200000762939453125;
    }
    else
    {
        _71 = (1.05499994754791259765625 * pow(color.z, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.z = _71;
    return color;
}

void main()
{
    highp vec3 rgb = texture(Source, vTexCoord).xyz;
    highp vec3 param = rgb;
    highp float param_1 = 2.400000095367431640625;
    highp vec3 _107 = linear_to_sRGB(param, param_1);
    rgb = _107;
    FragColor = vec4(rgb, 1.0);
}

