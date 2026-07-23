#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct push_constant
{
    vec4 SourceSize;
    vec4 OutputSize;
    float GIN;
    float GOUT;
    float Y;
    float I;
    float Q;
};

uniform push_constant params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

