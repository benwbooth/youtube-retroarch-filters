#version 300 es

struct UBO
{
    mat4 MVP;
    float BLACK;
    float RG;
    float RB;
    float GB;
    float POTATO;
    float SATURATION;
    float BRIGHTNESS_;
    float bzl;
    float zoomx;
    float zoomy;
    float centerx;
    float centery;
    float vig;
    float ambient;
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    float SCANLINE;
    float INTERLACE;
    float M_TYPE;
    float MSIZE;
    float SLOT;
    float SLOTW;
    float BGR;
    float Maskl;
    float Maskh;
    float CONV_R;
    float CONV_G;
    float CONV_B;
    float WARPX;
    float WARPY;
    float BR_DEP;
    float c_space;
    float REFLECT;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 scale;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    scale = global.SourceSize.xy / global.OriginalSize.xy;
}

