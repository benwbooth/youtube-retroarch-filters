#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 CellGraphSize;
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

uniform highp sampler2D CellGraph;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    ivec2 opos = ivec2(vTexCoord * params.OutputSize.xy);
    int base_row = opos.y * 3;
    highp vec4 val = texelFetch(CellGraph, ivec2(opos.x, base_row), 0);
    FragColor = vec4(val.x, val.y, 0.0, 0.0);
}

