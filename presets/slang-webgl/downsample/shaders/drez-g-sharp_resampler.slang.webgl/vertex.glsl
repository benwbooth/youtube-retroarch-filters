#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    float DREZ_GSHARP_ON;
    float DREZ_SIGMA_HV;
    float DREZ_HSHARP0;
    float DREZ_HAR;
    float DREZ_SHAR;
    float DREZ_THRESHOLD_RATIO;
};

uniform UBO global;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

