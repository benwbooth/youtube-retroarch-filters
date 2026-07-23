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
    float cropOverscan_x;
    float signalResolutionY;
    float signalResolutionI;
    float signalResolutionQ;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    if (params.cropOverscan_x > 0.0)
    {
        gl_Position.x /= 0.9375;
    }
    vTexCoord = TexCoord;
}

