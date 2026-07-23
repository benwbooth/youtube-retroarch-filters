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
uniform highp sampler2D Source;
uniform highp sampler2D OriginalHistory3;
uniform highp sampler2D OriginalHistory4;
uniform highp sampler2D OriginalHistory5;
uniform highp sampler2D OriginalHistory6;
uniform highp sampler2D OriginalHistory7;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp float red_result = texture(OriginalHistory1, vTexCoord).x + texture(OriginalHistory2, vTexCoord).x;
    highp float green_result = texture(OriginalHistory1, vTexCoord).y + texture(OriginalHistory2, vTexCoord).y;
    highp float blue_result = texture(OriginalHistory1, vTexCoord).z + texture(OriginalHistory2, vTexCoord).z;
    blue_result = clamp(blue_result, 0.0, 1.0);
    FragColor = clamp(texture(Source, vTexCoord) + (vec4(clamp(red_result - (7.0 * texture(Source, vTexCoord).x), 0.0, 1.0), clamp(green_result - (7.0 * texture(Source, vTexCoord).y), 0.0, 1.0), clamp(blue_result - (7.0 * texture(Source, vTexCoord).z), 0.0, 1.0), 1.0) * 0.4000000059604644775390625), vec4(0.0), vec4(1.0));
}

