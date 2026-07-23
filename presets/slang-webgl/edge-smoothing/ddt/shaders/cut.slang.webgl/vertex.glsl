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
    float USE_DYNAMIC_SHARPNESS;
    float USE_SHARPENING_BIAS;
    float DYNAMIC_SHARPNESS_MIN;
    float DYNAMIC_SHARPNESS_MAX;
    float STATIC_SHARPNESS;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 screenCoords;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00000095367431640625;
    screenCoords = (vTexCoord * params.SourceSize.xy) - vec2(0.5);
}

