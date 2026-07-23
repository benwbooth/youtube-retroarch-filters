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
    float MASK_INTENSITY;
    float InputGamma;
    float OutputGamma;
    float THRESH;
    float size;
    float msk_scale;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 ps;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

