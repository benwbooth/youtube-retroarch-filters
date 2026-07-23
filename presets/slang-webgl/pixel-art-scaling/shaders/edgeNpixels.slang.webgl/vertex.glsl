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
    float PixelCount;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 PixelCoords;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    PixelCoords = TexCoord * params.SourceSize.xy;
}

