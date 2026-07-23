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
uniform highp sampler2D Reference;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

void main()
{
    FragColor = vec4(1.0) - ((vec4(1.0) - texture(Source, vTexCoord)) * (vec4(1.0) - texture(Reference, vTexCoord)));
    FragColor = pow(FragColor, vec4(2.2000000476837158203125));
}

