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
    float SIGMA_HOR;
    float HSHARPNESS;
    float S_SHARP;
    float HARNG;
    float HSHARP;
    float spike;
    float SIGMA_VER;
    float VSHARPNESS;
    float internal_res;
    float auto_res;
    float MAXS;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
float internal_res;

void main()
{
    float _24;
    if (params.OriginalSize.y < 375.0)
    {
        _24 = mix(params.internal_res, 1.85000002384185791015625 * params.internal_res, clamp((params.auto_res * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
    }
    else
    {
        _24 = params.internal_res;
    }
    internal_res = _24;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.000010013580322265625;
}

