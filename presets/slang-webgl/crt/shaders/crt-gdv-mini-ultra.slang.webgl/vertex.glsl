#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 FinalViewportSize;
    vec4 OutputSize;
    vec4 SourceSize;
    vec4 OriginalSize;
};

uniform UBO global;

struct Push
{
    float brightboost;
    float sat;
    float glow;
    float Size;
    float scanline;
    float beam_min;
    float beam_max;
    float h_sharp;
    float shadowMask;
    float masksize;
    float mcut;
    float maskDark;
    float maskLight;
    float CGWG;
    float csize;
    float warpX;
    float warpY;
    float gamma_out_red;
    float gamma_out_green;
    float gamma_out_blue;
    float vignette;
    float gdv_mono;
    float gdv_R;
    float gdv_G;
    float gdv_B;
    float thres;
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

