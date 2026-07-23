#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    float CURVATURE_X;
    float CURVATURE_Y;
    float MASK_BRIGHTNESS;
    float SCANLINE_WEIGHT;
    float SCANLINE_GAP_BRIGHTNESS;
    float BLOOM_FACTOR;
    float INPUT_GAMMA;
    float OUTPUT_GAMMA;
};

uniform Push param;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float filterWidth;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    filterWidth = (global.SourceSize.y * global.OutputSize.w) * 0.3333333432674407958984375;
}

