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
    float BrightenLevel;
    float BrightenAmount;
    float ContrastAmount;
    float ChromaLevel;
    float IAmount;
    float QAmount;
    float ITilt;
    float QTilt;
    float ITiltHigh;
    float QTiltHigh;
    float ITiltMid;
    float QTiltMid;
    float ITiltLow;
    float QTiltLow;
    float LumBoost;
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

