#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    float HFILTER_PROFILE;
    float SHARPNESS_HACK;
    float SHP;
    float RADIUS;
    float CRT_ANTI_RINGING;
    float CURVATURE;
    float WARP_X;
    float WARP_Y;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
vec2 CRT_Distortion;

void main()
{
    CRT_Distortion = vec2(params.WARP_X, 0.0) * 15.0;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
}

