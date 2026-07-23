#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    float ntsc_scale;
    float ntsc_phase;
    float ntsc_ring;
    float ntsc_cscale;
    float ntsc_cscale1;
    float ntsc_taps;
    float ntsc_pseudo;
    float auto_res;
    float ntsc_charp;
    float ntsc_charp3;
    float speedup;
    float nscale;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
float auto_rez;

void main()
{
    float _22;
    if (params.ntsc_pseudo == 1.0)
    {
        _22 = mix(1.0, 0.5, clamp((0.0 * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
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
            _69 = mix(1.0, 0.5, clamp((1.0 * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
        }
        else
        {
            _69 = 1.0;
        }
        _22 = _69;
    }
    auto_rez = _22;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord + vec2(((0.5 / params.speedup) * (params.OriginalSize.z / auto_rez)) / 4.0, 0.0);
}

