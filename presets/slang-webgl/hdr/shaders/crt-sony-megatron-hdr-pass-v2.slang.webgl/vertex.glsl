#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    uint HDRMode;
    float BrightnessNits;
};

uniform UBO global;

struct Push
{
    float hcrt_colour_space;
    float hcrt_max_nits;
    float hcrt_r709_gamma_out;
    float hcrt_srgb_gamma_out;
    float hcrt_p3_gamma_out;
    float hcrt_adobe_gamma_out;
    float hcrt_r709_gamma_cutoff;
    float hcrt_srgb_gamma_cutoff;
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

