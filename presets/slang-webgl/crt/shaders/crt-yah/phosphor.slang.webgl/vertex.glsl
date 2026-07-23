#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OriginalSize;
    vec4 SourceSize;
    vec4 OutputSize;
    vec4 FinalViewportSize;
    uint FrameCount;
    uint FrameTimeDelta;
    float GLOBAL_MASTER;
};

uniform UBO global;

struct Push
{
    float PHOSPHOR_AMOUNT;
    float PHOSPHOR_DECAY;
};

uniform Push param;

layout(location = 0) in vec4 Position;
out vec2 TexCoord;
layout(location = 1) in vec2 Coord;

void main()
{
    gl_Position = global.MVP * Position;
    TexCoord = Coord;
}

