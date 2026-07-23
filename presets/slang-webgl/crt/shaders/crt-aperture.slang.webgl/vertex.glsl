#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OutputSize;
    uint FrameCount;
    float SHARPNESS_IMAGE;
    float SHARPNESS_EDGES;
    float GLOW_WIDTH;
    float GLOW_HEIGHT;
    float GLOW_HALATION;
    float GLOW_DIFFUSION;
    float MASK_COLORS;
    float MASK_STRENGTH;
    float MASK_SIZE;
    float SCANLINE_SIZE_MIN;
    float SCANLINE_SIZE_MAX;
    float SCANLINE_SHAPE;
    float SCANLINE_OFFSET;
    float GAMMA_INPUT;
    float GAMMA_OUTPUT;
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

