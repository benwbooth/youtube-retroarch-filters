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
    float fAdapt_Speed;
    float fAdapt_Sensitivity;
    float f2Adapt_Clip_Min;
    float f2Adapt_Clip_Max;
    float ApplyBloom;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
float iAdaptResolution;
int sigma;
float double_pi;
float lowest_mip;
vec3 luma_value;
float fAdapt_Sensitivity;

void main()
{
    iAdaptResolution = 256.0;
    sigma = 2;
    double_pi = 6.283185482025146484375;
    lowest_mip = log2(iAdaptResolution) + 1.0;
    luma_value = vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875);
    fAdapt_Sensitivity = params.fAdapt_Sensitivity;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.000010013580322265625;
}

