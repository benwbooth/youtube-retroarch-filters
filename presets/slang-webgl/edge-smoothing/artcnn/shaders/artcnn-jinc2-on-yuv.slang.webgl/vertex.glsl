#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 artcnn_yuvSize;
    vec4 OutputSize;
    uint FrameCount;
    float JINC2_WINDOW_SINC;
    float JINC2_SINC;
    float JINC2_AR_STRENGTH;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * vec2(1.00010001659393310546875);
}

