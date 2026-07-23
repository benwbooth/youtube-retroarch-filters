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
    highp float SHARPNESS;
    highp float COLOR_BRIGHTNESS;
    highp float COLOR_BRIGHTNESS_O;
    highp float COLOR_SATURATION;
    highp float COLOR_CONTRAST_SIG;
    highp float COLOR_CONTRAST_SQR;
    highp float COLOR_CONTRAST_SQRL;
    highp float COLOR_GAMMA;
    highp float COLOR_BMIN;
    highp float COLOR_BMAX;
    highp float VIGNETTE_STRENGTH;
    highp float VIGNETTE_SIZE;
    highp float VIGNETTE_POW;
    highp float MAX_COLOR_BITS;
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

