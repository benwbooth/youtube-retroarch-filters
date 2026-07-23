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
    float filter_res;
    float MAXS;
    float ntsc_pseudo;
    float auto_res;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
float auto_rez;

void main()
{
    float _23;
    if (params.ntsc_pseudo == 1.0)
    {
        _23 = mix(1.0, 1.85000002384185791015625, clamp((0.0 * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
    }
    else
    {
        bool _43 = params.ntsc_pseudo == 2.0;
        bool _53;
        if (_43)
        {
            _53 = (params.OriginalSize.x / params.OriginalSize.y) >= 2.0;
        }
        else
        {
            _53 = _43;
        }
        bool _68;
        if (!_53)
        {
            bool _60 = params.ntsc_pseudo == 3.0;
            bool _67;
            if (_60)
            {
                _67 = params.OriginalSize.x >= 480.0;
            }
            else
            {
                _67 = _60;
            }
            _68 = _67;
        }
        else
        {
            _68 = _53;
        }
        float _69;
        if (_68)
        {
            _69 = mix(1.0, 1.85000002384185791015625, clamp((1.0 * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
        }
        else
        {
            _69 = 1.0;
        }
        _23 = _69;
    }
    auto_rez = _23;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.000010013580322265625;
}

