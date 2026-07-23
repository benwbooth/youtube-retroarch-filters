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
    float GRAIN_AMOUNT;
    float COLOR_AMOUNT;
    float GRAIN_SIZE;
    float LUM_AMOUNT;
    float COLORED;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
float timer;

void main()
{
    timer = mod(float(params.FrameCount), 4268.0);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

