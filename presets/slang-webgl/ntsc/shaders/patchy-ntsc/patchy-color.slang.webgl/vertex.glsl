#version 300 es

struct UBO
{
    mat4 MVP;
    float pc_unused1;
    float pc_unused2;
    float pc_testpattern;
    float pc_expose_demod_clamp_max;
    float pc_expose_demod_clamp_min;
    float pc_unused3;
    float pc_console;
    float pc_nes_lut;
    float pc_nes_lut_newyuv;
    float pc_nes_fbxcol;
    float pc_nes_fbxcol_sat;
    float pc_nes_version;
    float pc_genesis_needfix;
    float pc_unused4;
    float pc_enableComposite;
    float pc_demodulator;
    float pc_r_off;
    float pc_r_amp;
    float pc_g_off;
    float pc_g_amp;
    float pc_unused5;
    float pc_contrast_white_norm;
    float pc_contrast;
    float pc_brightness;
    float pc_color;
    float pc_tint;
    float pc_unused6;
    float pc_gamma_type;
    float pc_g_CRT_l;
    float pc_power_gamma;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    vec4 FinalViewportSize;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 v_texcoord0;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    v_texcoord0 = TexCoord;
}

