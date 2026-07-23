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
    highp vec4 c0 = texture(Source, vTexCoord);
    highp float lum = (((((c0.x + c0.x) + c0.y) + c0.y) + c0.y) + c0.z) / 6.0;
    FragColor = vec4(c0.x, c0.y, c0.z, lum);
}

