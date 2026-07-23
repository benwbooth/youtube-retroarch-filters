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
    highp float amp;
    highp float phase;
    highp float lines_black;
    highp float lines_white;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp float angle;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 color = texture(Source, vTexCoord).xyz;
    highp float lines = sin(angle);
    lines *= params.amp;
    lines += 0.0;
    lines = abs(lines);
    lines *= (params.lines_white - params.lines_black);
    lines += params.lines_black;
    color *= lines;
    FragColor = vec4(color, 1.0);
}

