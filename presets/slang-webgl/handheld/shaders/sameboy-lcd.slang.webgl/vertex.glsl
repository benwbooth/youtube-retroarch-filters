#version 300 es

struct UBO
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    float COLOR_LOW;
    float COLOR_HIGH;
    float SCANLINE_DEPTH;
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

