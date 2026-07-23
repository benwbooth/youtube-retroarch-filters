#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OutputSize;
    float curvature;
    float vignette;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    vec4 modpos = vec4(Position.x, 1.0 - Position.y, Position.z, Position.w);
    gl_Position = global.MVP * modpos;
    vTexCoord = TexCoord;
}

