#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    float linearize;
    float ntsc_scale;
    float ntsc_phase;
    float auto_res;
    float chroma_scale;
};

uniform UBO global;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord - vec2(0.0, 0.5 / global.SourceSize.y);
}

