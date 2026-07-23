#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    uint FrameCount;
    float NTSC_CRT_GAMMA;
    float NTSC_DISPLAY_GAMMA;
};

uniform Push registers;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 pix_no;
out vec2 one;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    pix_no = TexCoord * registers.SourceSize.xy;
    one = vec2(1.0) / registers.SourceSize.xy;
}

