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
    uint FrameCount;
    float ntsc_phase;
    float auto_res;
    float ntsc_sharp;
    float ntsc_fonts;
    float ntsc_charp;
    float ntsc_charp3;
    float ntsc_shape;
    float ntsc_gamma;
    float ntsc_rainbow1;
    float speedup;
    float RFNOISE;
    float RFNOISE1;
    float RFNOISE2;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord0;
layout(location = 1) in vec2 TexCoord;
out vec2 vTexCoord1;
out vec2 vTexCoord;
float auto_rez;
float RFNOISE;

void main()
{
    auto_rez = mix(1.0, 0.5, clamp((params.auto_res * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
    RFNOISE = (params.RFNOISE * params.RFNOISE) + 9.9999997473787516355514526367188e-06;
    gl_Position = global.MVP * Position;
    vTexCoord0 = TexCoord / vec2(params.speedup, 1.0);
    vTexCoord1 = (floor(vTexCoord0 * params.OriginalSize.xy) + vec2(0.5)) * params.OriginalSize.zw;
    vTexCoord = TexCoord + vec2((0.5 * (params.OriginalSize.z / auto_rez)) / 4.0, 0.0);
}

