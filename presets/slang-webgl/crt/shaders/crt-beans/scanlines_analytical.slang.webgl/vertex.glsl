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
    bool _85 = params.OddFieldFirst <= 2.0;
    bool _92;
    if (_85)
    {
        _92 = params.SourceSize.y > 300.0;
    }
    else
    {
        _92 = _85;
    }
    if (_92)
    {
        delta = 0.5 * delta;
    }
    else
    {
        bool _101 = params.OddFieldFirst == 3.0;
        bool _108;
        if (_101)
        {
            _108 = params.SourceSize.y < 350.0;
        }
        else
        {
            _108 = _101;
        }
        if (_108)
        {
            delta = 2.0 * delta;
        }
    }
    viewportCoord = TexCoord;
}

