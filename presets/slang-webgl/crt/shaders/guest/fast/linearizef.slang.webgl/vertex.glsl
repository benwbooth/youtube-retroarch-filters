#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 OriginalSize;
    vec4 OutputSize;
    vec4 SourceSize;
    uint FrameCount;
    float GAMMA_INPUT;
    float inter;
    float interm;
    float inters;
    float iscan;
    float intres;
    float RETROTUBE_FIELD_10_gamma;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.000010013580322265625;
}

