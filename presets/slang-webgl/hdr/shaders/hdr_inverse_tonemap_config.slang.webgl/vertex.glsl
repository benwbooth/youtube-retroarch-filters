#version 300 es

struct UBO
{
    mat4 MVP;
    uint HDRMode;
};

uniform UBO global;

struct Push
{
    float PaperWhiteNits;
    float PeakNits;
    float ExpandGamut;
    float DisplayGamma;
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

