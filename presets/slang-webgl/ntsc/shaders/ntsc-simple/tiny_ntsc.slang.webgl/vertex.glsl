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
    float comb;
    float taps;
    float lpf_w;
    float lpf_w_c;
    float y_lpf;
    float c_lpf;
    float ntsc_sat;
    float NINT_MOD;
    float D_CRAWL;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 ogl2pos;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    ogl2pos = vTexCoord * global.SourceSize.xy;
}

