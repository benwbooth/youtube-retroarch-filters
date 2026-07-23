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
    highp vec2 texCoordHard = vec2(vTexCoord.x, (floor(vTexCoord.y * params.SourceSize.y) + 0.5) / params.SourceSize.y);
    FragColor = vec4(texture(Source, texCoordHard).xyz, 1.0);
}

