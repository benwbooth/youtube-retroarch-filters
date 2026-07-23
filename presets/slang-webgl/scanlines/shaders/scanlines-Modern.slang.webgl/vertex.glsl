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
    float sinCompX;
    float sinCompY;
    float densY;
    float densX;
    float colAtten;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 omega;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    omega = vec2((3.1415927410125732421875 * params.OutputSize.x) * params.densX, (6.28004360198974609375 * params.SourceSize.y) * params.densY);
}

