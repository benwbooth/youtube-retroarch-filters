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
    float u_svideo;
    float u_system;
    float u_comb;
    float u_chroma;
    float LPY;
    float LPC;
    float u_res;
    float uModePAL;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 ogl2pos;
out vec2 invdims;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    ogl2pos = vTexCoord * global.SourceSize.xy;
    invdims = vec2(1.0) / global.SourceSize.xy;
}

