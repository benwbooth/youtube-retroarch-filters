#version 300 es

struct UBO
{
    mat4 MVP;
    float DOTMASK_STRENGTH;
    float maskDark;
    float maskLight;
    float shadowMask;
    float bgr;
    float maskl;
    float maskh;
    float gl;
    float ntsc;
    float TEMP;
    float size;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    float gammaout;
    float warpX;
    float warpY;
    float vignette;
    float vign;
    float corners;
    float beam1;
    float beam2;
    float scanline1;
    float scanline2;
    float interlace;
    float progress;
    float boost1;
    float boost2;
    float sat;
    float flick;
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

