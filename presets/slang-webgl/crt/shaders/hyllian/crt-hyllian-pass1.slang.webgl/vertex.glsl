#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    float H_OUTPUT_GAMMA;
    float PHOSPHOR_LAYOUT;
    float MASK_STRENGTH;
    float MONITOR_SUBPIXELS;
    float BRIGHTBOOST;
    float SCANLINES_SHAPE;
    float SCANLINES_STRENGTH;
    float BEAM_MIN_WIDTH;
    float BEAM_MAX_WIDTH;
    float POST_BRIGHTNESS;
    float CURVATURE;
    float WARP_X;
    float WARP_Y;
    float CORNER_SIZE;
    float CORNER_SMOOTHNESS;
    float H_MaskGamma;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
}

