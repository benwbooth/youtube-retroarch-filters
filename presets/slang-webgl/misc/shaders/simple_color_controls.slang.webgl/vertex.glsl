#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    float sc_sat;
    float sc_black;
    float sc_temp;
    float sc_sega;
    float sc_brightness;
    float sc_postbr;
    float sc_contrast;
    float RETROTUBE_FIELD_7_sc_gamma;
    float RETROTUBE_FIELD_8_sc_gamma_in;
    float sc_mono;
    float sc_r;
    float sc_g;
    float sc_b;
    float sc_cs;
    float sc_rg;
    float sc_rb;
    float sc_gb;
    float r_out;
    float g_out;
    float b_out;
    float sc_postdk;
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

