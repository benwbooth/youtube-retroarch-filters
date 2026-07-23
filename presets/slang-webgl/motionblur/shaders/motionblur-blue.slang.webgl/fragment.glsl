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

uniform highp sampler2D OriginalHistory1;
uniform highp sampler2D OriginalHistory2;
uniform highp sampler2D OriginalHistory3;
uniform highp sampler2D OriginalHistory4;
uniform highp sampler2D OriginalHistory5;
uniform highp sampler2D OriginalHistory6;
uniform highp sampler2D OriginalHistory7;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp float blue_result = ((((((texture(OriginalHistory1, vTexCoord).z + texture(OriginalHistory2, vTexCoord).z) + texture(OriginalHistory3, vTexCoord).z) + texture(OriginalHistory4, vTexCoord).z) + texture(OriginalHistory5, vTexCoord).z) + texture(OriginalHistory6, vTexCoord).z) + texture(OriginalHistory7, vTexCoord).z) - (texture(Source, vTexCoord).z * 7.0);
    blue_result = clamp(blue_result, 0.0, 1.0);
    FragColor = clamp(texture(Source, vTexCoord) + (vec4(0.0, 0.0, blue_result, 1.0) * 0.4000000059604644775390625), vec4(0.0), vec4(1.0));
}

