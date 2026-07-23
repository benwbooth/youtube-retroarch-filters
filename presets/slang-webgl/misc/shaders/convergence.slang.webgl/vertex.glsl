#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 FinalViewportSize;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    float C_STR;
    float Rx;
    float Ry;
    float Gx;
    float Gy;
    float Bx;
    float By;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

