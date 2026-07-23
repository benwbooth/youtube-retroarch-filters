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
    float debug_toggle;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
int debug;

void main()
{
    debug = int(params.debug_toggle);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

