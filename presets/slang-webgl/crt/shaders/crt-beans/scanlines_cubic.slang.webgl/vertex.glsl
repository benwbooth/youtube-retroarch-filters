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
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
flat out float delta;
out vec2 viewportCoord;

void main()
{
    gl_Position = _19.MVP * Position;
    vTexCoord = ((vec2(1.0) - vec2(params.OverscanHorizontal, params.OverscanVertical)) * (TexCoord - vec2(0.5))) + vec2(0.5);
    delta = ((((params.OutputSize.x * params.OutputSize.w) * params.SourceSize.y) * params.SourceSize.z) * (1.0 - params.OverscanVertical)) / (1.0 - params.OverscanHorizontal);
    float _86;
    if (params.SourceSize.y > 300.0)
    {
        _86 = 0.5 * delta;
    }
    else
    {
        _86 = delta;
    }
    delta = _86;
    viewportCoord = TexCoord;
}

