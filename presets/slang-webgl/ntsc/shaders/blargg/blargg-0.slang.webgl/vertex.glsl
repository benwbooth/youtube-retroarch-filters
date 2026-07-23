#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OriginalSize;
    vec4 OutputSize;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    uint FrameCount;
    float kernel_half;
    float ntsc_sat;
    float ntsc_res;
    float ntsc_bri;
    float ntsc_hue;
    float ntsc_sharp;
    float fring;
    float afacts;
    float ntsc_bleed;
    float LUMA_CUTOFF;
    float stat_ph;
    float dummy;
    float pi_mod;
    float vert_scal;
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

