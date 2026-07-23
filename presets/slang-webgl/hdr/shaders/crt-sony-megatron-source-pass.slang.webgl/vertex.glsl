#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    float hcrt_hdr;
    float hcrt_colour_space;
    float hcrt_max_nits;
    float hcrt_paper_white_nits;
    float hcrt_lcd_resolution;
    float hcrt_lcd_subpixel;
    float hcrt_colour_system;
    float hcrt_phosphor_set;
    float hcrt_expand_gamut;
    float hcrt_white_temperature_D65;
    float hcrt_white_temperature_D93;
    float hcrt_brightness;
    float hcrt_contrast;
    float hcrt_saturation;
    float hcrt_gamma_in;
    float hcrt_gamma_cutoff;
    float hcrt_colour_accurate;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * vec2(1.000010013580322265625);
}

