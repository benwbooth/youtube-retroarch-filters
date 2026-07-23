#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out float vU;
layout(location = 1) in vec2 TexCoord;
out float vY;

void main()
{
    gl_Position = global.MVP * Position;
    vU = TexCoord.x;
    vY = (TexCoord.y * params.OutputSize.y) - round((params.OutputSize.y - params.SourceSize.y) / 2.0);
}

