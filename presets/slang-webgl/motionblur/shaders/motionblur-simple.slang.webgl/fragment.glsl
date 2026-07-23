#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform UBO global;

uniform highp sampler2D OriginalHistory7;
uniform highp sampler2D OriginalHistory6;
uniform highp sampler2D OriginalHistory5;
uniform highp sampler2D OriginalHistory4;
uniform highp sampler2D OriginalHistory3;
uniform highp sampler2D OriginalHistory2;
uniform highp sampler2D OriginalHistory1;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 color = texture(OriginalHistory7, vTexCoord);
    color = (color + texture(OriginalHistory6, vTexCoord)) * 0.5;
    color = (color + texture(OriginalHistory5, vTexCoord)) * 0.5;
    color = (color + texture(OriginalHistory4, vTexCoord)) * 0.5;
    color = (color + texture(OriginalHistory3, vTexCoord)) * 0.5;
    color = (color + texture(OriginalHistory2, vTexCoord)) * 0.5;
    color = (color + texture(OriginalHistory1, vTexCoord)) * 0.5;
    color = (color + texture(Source, vTexCoord)) * 0.5;
    FragColor = color;
}

