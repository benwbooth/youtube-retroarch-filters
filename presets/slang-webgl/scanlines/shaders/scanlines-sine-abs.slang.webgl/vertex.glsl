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
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float angle;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    float omega = 3.1415927410125732421875;
    angle = ((vTexCoord.y * omega) * params.SourceSize.y) + params.phase;
}

