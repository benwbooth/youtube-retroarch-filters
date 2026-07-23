#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    float GRID_INTENSITY;
    float GRID_WIDTH;
    float GRID_BIAS;
    float DARKEN_GRID;
    float DARKEN_COLOUR;
    float BACKGROUND_INTENSITY;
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

