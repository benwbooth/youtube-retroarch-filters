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
    vec4 FinalViewportSize;
    float MaxSpotSize;
    float MinSpotSize;
    float OverscanHorizontal;
    float OverscanVertical;
    float OddFieldFirst;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
flat out float delta;

void main()
{
    gl_Position = _19.MVP * Position;
    vTexCoord = TexCoord;
    delta = ((((params.FinalViewportSize.x * params.FinalViewportSize.w) * params.SourceSize.y) * params.SourceSize.z) * (1.0 - params.OverscanVertical)) / (1.0 - params.OverscanHorizontal);
    bool _72 = params.OddFieldFirst <= 2.0;
    bool _79;
    if (_72)
    {
        _79 = params.SourceSize.y > 300.0;
    }
    else
    {
        _79 = _72;
    }
    if (_79)
    {
        delta = 0.5 * delta;
    }
    else
    {
        bool _89 = params.OddFieldFirst == 3.0;
        bool _96;
        if (_89)
        {
            _96 = params.SourceSize.y < 350.0;
        }
        else
        {
            _96 = _89;
        }
        if (_96)
        {
            delta = 2.0 * delta;
        }
    }
}

