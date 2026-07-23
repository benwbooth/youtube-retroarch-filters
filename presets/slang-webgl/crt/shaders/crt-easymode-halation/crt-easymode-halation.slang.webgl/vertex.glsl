#version 300 es

struct UBO
{
    mat4 MVP;
    uint FrameCount;
    vec4 OriginalSize;
    vec4 ORIG_LINEARIZEDSize;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OutputSize;
    float GAMMA_OUTPUT;
    float SHARPNESS_H;
    float SHARPNESS_V;
    float MASK_TYPE;
    float MASK_STRENGTH_MIN;
    float MASK_STRENGTH_MAX;
    float MASK_SIZE;
    float SCANLINE_STRENGTH_MIN;
    float SCANLINE_STRENGTH_MAX;
    float SCANLINE_BEAM_MIN;
    float SCANLINE_BEAM_MAX;
    float GEOM_CURVATURE;
    float GEOM_WARP;
    float GEOM_CORNER_SIZE;
    float GEOM_CORNER_SMOOTH;
    float INTERLACING_TOGGLE;
    float HALATION;
    float DIFFUSION;
    float BRIGHTNESS;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

