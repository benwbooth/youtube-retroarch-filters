#version 300 es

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
    highp float FXAA_EDGE_THRESHOLD;
    highp float FXAA_EDGE_THRESHOLD_MIN;
    highp float FXAA_SEARCH_STEPS;
    highp float FXAA_SEARCH_THRESHOLD;
    highp float FXAA_SUBPIX_TRIM;
    highp float FXAA_SUBPIX_CAP;
};

uniform Push params;

layout(location = 0) in highp vec4 Position;
out highp vec2 vTexCoord;
layout(location = 1) in highp vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

