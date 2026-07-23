#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    int FrameDirection;
};

uniform UBO global;

uniform highp sampler2D Source;
uniform highp sampler2D OriginalHistory7;
uniform highp sampler2D OriginalHistory6;
uniform highp sampler2D OriginalHistory5;
uniform highp sampler2D OriginalHistory4;
uniform highp sampler2D OriginalHistory3;
uniform highp sampler2D OriginalHistory2;
uniform highp sampler2D OriginalHistory1;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 current = texture(Source, vTexCoord);
    highp vec4 color = ((((((texture(OriginalHistory7, vTexCoord) + texture(OriginalHistory6, vTexCoord)) + texture(OriginalHistory5, vTexCoord)) + texture(OriginalHistory4, vTexCoord)) + texture(OriginalHistory3, vTexCoord)) + texture(OriginalHistory2, vTexCoord)) + texture(OriginalHistory1, vTexCoord)) + current;
    highp vec4 sepia = vec4(1.0, 0.800000011920928955078125, 0.60000002384185791015625, 1.0);
    if (global.FrameDirection < 0)
    {
        current = ((current + (color * 0.14285714924335479736328125)) * 0.5) * sepia;
    }
    FragColor = current;
}

