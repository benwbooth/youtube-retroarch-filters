#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    float ntsc_scale;
    float ntsc_phase;
    float ntsc_ring;
    float ntsc_cscale;
    float ntsc_cscale1;
    float ntsc_taps;
    float auto_res;
    float ntsc_charp;
    float ntsc_charp3;
    float speedup;
    float nscale;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
float auto_rez;

void main()
{
    auto_rez = mix(1.0, 0.5, clamp((params.auto_res * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord + vec2(((0.5 / params.speedup) * (params.OriginalSize.z / auto_rez)) / 4.0, 0.0);
}

