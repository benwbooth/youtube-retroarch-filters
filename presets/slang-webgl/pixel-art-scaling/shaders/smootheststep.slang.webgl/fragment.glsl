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

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 p = vTexCoord;
    p = (p * params.SourceSize.xy) + vec2(0.5);
    highp vec2 i = floor(p);
    highp vec2 f = p - i;
    f = (((f * f) * f) * f) * ((f * ((f * ((f * (-20.0)) + vec2(70.0))) - vec2(84.0))) + vec2(35.0));
    p = i + f;
    p = (p - vec2(0.5)) * params.SourceSize.zw;
    FragColor = vec4(texture(Source, p).xyz, 1.0);
}

