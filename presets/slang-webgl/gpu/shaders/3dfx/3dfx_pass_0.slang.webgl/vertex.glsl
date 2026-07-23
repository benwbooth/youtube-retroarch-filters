#version 300 es

const float _28[16] = float[](16.0, 4.0, 13.0, 1.0, 8.0, 12.0, 5.0, 9.0, 14.0, 2.0, 15.0, 3.0, 6.0, 10.0, 7.0, 11.0);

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
    float LEIFX_LINES;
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

