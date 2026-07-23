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
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D MASK;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 dot_size;
in highp vec2 one_texel;

void main()
{
    highp vec4 res = texture(Source, vTexCoord);
    highp float lum = max(res.y, res.z);
    lum = mix(1.0, 0.300000011920928955078125, lum);
    highp vec4 mask = texture(MASK, fract((vTexCoord * params.OutputSize.xy) / vec2(2.0, floor((params.OutputSize.y / params.SourceSize.y) + 9.9999999747524270787835121154785e-07))));
    mask = pow(mask, vec4(lum));
    res *= mix(1.0, 1.2000000476837158203125, lum);
    highp vec4 color = mask * res;
    FragColor = color;
}

