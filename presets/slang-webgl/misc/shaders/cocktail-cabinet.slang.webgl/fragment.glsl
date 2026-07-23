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
    highp float height;
    highp float width;
    highp float location;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp vec2 vTexCoord1;

void main()
{
    FragColor = vec4(texture(Source, vTexCoord).xyz, 1.0) + vec4(texture(Source, vTexCoord1).xyz, 1.0);
}

