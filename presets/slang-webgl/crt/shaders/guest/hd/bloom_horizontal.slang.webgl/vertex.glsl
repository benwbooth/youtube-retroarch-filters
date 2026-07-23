#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 LinearizePassSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    float SIZEHB;
    float SIGMA_HB;
    float FINE_BLOOM;
    float auto_res;
    float GLOW_MAX;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
float auto_rez;
float FINE_BLOOM;

void main()
{
    float _24;
    if (params.OriginalSize.y < 375.0)
    {
        _24 = mix(1.0, 2.0, clamp((params.auto_res * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
    }
    else
    {
        _24 = 1.0;
    }
    auto_rez = _24;
    float _51;
    if (params.FINE_BLOOM > 0.5)
    {
        _51 = params.FINE_BLOOM;
    }
    else
    {
        _51 = mix(0.75, 0.5, -params.FINE_BLOOM);
    }
    FINE_BLOOM = _51;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

