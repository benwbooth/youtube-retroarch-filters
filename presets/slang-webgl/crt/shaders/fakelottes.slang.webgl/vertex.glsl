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
    float shadowMask;
    float SCANLINE_SINE_COMP_B;
    float warpX;
    float warpY;
    float maskDark;
    float maskLight;
    float monitor_gamma;
    float crt_gamma;
    float SCANLINE_SINE_COMP_A;
    float SCANLINE_BASE_BRIGHTNESS;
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

