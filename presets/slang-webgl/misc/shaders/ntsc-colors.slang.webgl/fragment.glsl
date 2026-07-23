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
    highp float intensity;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 RGBtoXYZ(highp vec3 RGB)
{
    return RGB * mat3(vec3(0.6068909168243408203125, 0.1735011041164398193359375, 0.20034800469875335693359375), vec3(0.298916399478912353515625, 0.58659899234771728515625, 0.114484496414661407470703125), vec3(0.0, 0.066095702350139617919921875, 1.1162242889404296875));
}

highp vec3 NTSC(highp vec3 c)
{
    highp vec3 v = vec3(pow(c.x, 2.2000000476837158203125), pow(c.y, 2.2000000476837158203125), pow(c.z, 2.2000000476837158203125));
    highp vec3 param = v;
    return RGBtoXYZ(param);
}

highp vec3 XYZtoSRGB(highp vec3 XYZ)
{
    return XYZ * mat3(vec3(3.240454196929931640625, -1.537138462066650390625, -0.498531401157379150390625), vec3(-0.969265997409820556640625, 1.87601077556610107421875, 0.04155600070953369140625), vec3(0.0556433983147144317626953125, -0.2040258944034576416015625, 1.05722522735595703125));
}

highp vec3 DecodeGamma(inout highp vec3 color, highp float gamma)
{
    color = clamp(color, vec3(0.0), vec3(1.0));
    highp float _44;
    if (color.x <= 0.00313066854141652584075927734375)
    {
        _44 = color.x * 12.9200000762939453125;
    }
    else
    {
        _44 = (1.05499994754791259765625 * pow(color.x, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.x = _44;
    highp float _67;
    if (color.y <= 0.00313066854141652584075927734375)
    {
        _67 = color.y * 12.9200000762939453125;
    }
    else
    {
        _67 = (1.05499994754791259765625 * pow(color.y, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.y = _67;
    highp float _87;
    if (color.z <= 0.00313066854141652584075927734375)
    {
        _87 = color.z * 12.9200000762939453125;
    }
    else
    {
        _87 = (1.05499994754791259765625 * pow(color.z, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.z = _87;
    return color;
}

highp vec3 sRGB(highp vec3 c)
{
    highp vec3 param = c;
    highp vec3 v = XYZtoSRGB(param);
    highp vec3 param_1 = v;
    highp float param_2 = 2.400000095367431640625;
    highp vec3 _165 = DecodeGamma(param_1, param_2);
    v = _165;
    return v;
}

highp vec3 NTSCtoSRGB(highp vec3 c)
{
    highp vec3 param = c;
    highp vec3 param_1 = NTSC(param);
    return sRGB(param_1);
}

void main()
{
    highp vec3 color = texture(Source, vTexCoord).xyz;
    highp vec3 param = color;
    color = mix(color, NTSCtoSRGB(param), vec3(params.intensity));
    FragColor = vec4(color, 1.0);
}

