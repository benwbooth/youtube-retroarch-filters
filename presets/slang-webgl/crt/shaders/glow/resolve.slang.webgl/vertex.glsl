#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    vec4 CRTPassSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    float BLOOM_STRENGTH;
    float OUTPUT_GAMMA;
    float CURVATURE;
    float warpX;
    float warpY;
    float shadowMask;
    float maskDark;
    float maskLight;
    float cornersize;
    float cornersmooth;
    float noise_amt;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
vec2 Distortion;

void main()
{
    Distortion = vec2(params.warpX, params.warpY) * 15.0;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

