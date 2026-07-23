#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    vec4 FinalViewportSize;
    uint FrameCount;
    uint FrameDirection;
    uint CurrentSubFrame;
    uint TotalSubFrames;
    uint Rotation;
};

uniform UBO global;

struct Push
{
    float deadline;
    float debug_toggle;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
bool debug;

void main()
{
    debug = params.debug_toggle != 0.0;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

