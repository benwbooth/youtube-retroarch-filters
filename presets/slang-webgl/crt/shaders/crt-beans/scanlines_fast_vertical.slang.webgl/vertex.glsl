#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO _19;

struct Push
{
    vec4 SourceSize;
    vec4 OutputSize;
    uint FrameCount;
    float MaxSpotSize;
    float MinSpotSize;
    float OddFieldFirst;
    float OverscanHorizontal;
    float OverscanVertical;
    float MaskType;
    float SubpixelMaskPattern;
    float SubpixelPattern;
    float DynamicMaskTriads;
    float OutputGamma;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 viewportCoord;

void main()
{
    gl_Position = _19.MVP * Position;
    vTexCoord = ((vec2(1.0) - vec2(params.OverscanHorizontal, params.OverscanVertical)) * (TexCoord - vec2(0.5))) + vec2(0.5);
    viewportCoord = TexCoord;
}

