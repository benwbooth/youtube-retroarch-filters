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
    float amp;
    float phase;
    float lines_black;
    float lines_white;
    float mask;
    float mask_weight;
    float fauxRes;
    float autoscale;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float omega;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    omega = 3.1415927410125732421875;
}

