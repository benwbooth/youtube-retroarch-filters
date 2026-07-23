#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    float RETRO_PIXEL_SIZE;
    float RETRO_COLOR_BOOST;
    float RETRO_GAMMA_IN;
    float RETRO_GAMMA_OUT;
};

uniform Push param;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
}

