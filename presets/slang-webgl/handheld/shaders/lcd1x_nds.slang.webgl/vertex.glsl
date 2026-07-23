#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    float BRIGHTEN_SCANLINES;
    float BRIGHTEN_LCD;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
};

uniform Push registers;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

