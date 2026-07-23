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
    highp float BloomIntensity;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 color = texture(Source, vTexCoord);
    FragColor = vec4(color.xyz * pow(abs(max(color.x, max(color.y, color.z))), 2.0), 2.0) * params.BloomIntensity;
}

