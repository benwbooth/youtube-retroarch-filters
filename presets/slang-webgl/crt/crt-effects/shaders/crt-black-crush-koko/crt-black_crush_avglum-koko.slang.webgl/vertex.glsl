#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    uint FrameCount;
    float OriginalFPS;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float vTsmooth;

float get_fps()
{
    return 60.0;
}

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vTsmooth = 0.800000011920928955078125;
    float t = (60.0 - get_fps()) / 30.0;
    vTsmooth = mix(0.800000011920928955078125, 0.64999997615814208984375, t);
}

