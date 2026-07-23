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
    float BEAM_MIN_WIDTH;
    float BEAM_MAX_WIDTH;
    float SCANLINES_STRENGTH;
    float COLOR_BOOST;
    float SHARPNESS_HACK;
    float PHOSPHOR_LAYOUT;
    float MASK_INTENSITY;
    float InputGamma;
    float OutputGamma;
    float VSCANLINES;
    float CRT_ANTI_RINGING;
    float CRT_CURVATURE;
    float CRT_warpX;
    float CRT_warpY;
    float CRT_cornersize;
    float CRT_cornersmooth;
};

uniform Push param;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
vec2 CRT_Distortion;

void main()
{
    CRT_Distortion = vec2(param.CRT_warpX, param.CRT_warpY) * 15.0;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

