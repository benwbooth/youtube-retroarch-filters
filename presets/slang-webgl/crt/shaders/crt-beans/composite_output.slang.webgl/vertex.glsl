#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO _19;

struct Push
{
    float OutputGamma;
    vec4 SourceSize;
    vec4 ScanlinesSize;
    uint FrameCount;
    float GlowSigma;
    float GlowAmount;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = _19.MVP * Position;
    vTexCoord = TexCoord;
}

