#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    float BloomPower;
    float BloomScalar;
    float Tuning_Overscan;
    float Tuning_Barrel;
    float mask_toggle;
};

uniform UBO global;

struct Push
{
    float CRTMask_Scale;
    float Tuning_Satur;
    float Tuning_Mask_Brightness;
    float Tuning_Mask_Opacity;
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

