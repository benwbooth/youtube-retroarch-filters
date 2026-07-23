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
    float BRIGHTNESS;
    float SATURATION;
    float ARTIFACTING;
    float FRINGING;
    float RFNOISE;
    float RFNOISE1;
    float RFNOISE2;
    float PHMOD;
    float DLINE;
    float GCORR;
    float PAL_FILT;
    float ntsc_pseudo;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
mat3 mmat;
float auto_rez;

void main()
{
    mmat = mat3(vec3(params.BRIGHTNESS, params.FRINGING, params.FRINGING), vec3(params.ARTIFACTING, 2.0 * params.SATURATION, 0.0), vec3(params.ARTIFACTING, 0.0, 2.0 * params.SATURATION));
    float _53;
    if (params.ntsc_pseudo == 1.0)
    {
        _53 = 1.0;
    }
    else
    {
        bool _59 = params.ntsc_pseudo == 2.0;
        bool _71;
        if (_59)
        {
            _71 = (params.OriginalSize.x / params.OriginalSize.y) >= 2.0;
        }
        else
        {
            _71 = _59;
        }
        bool _86;
        if (!_71)
        {
            bool _78 = params.ntsc_pseudo == 3.0;
            bool _85;
            if (_78)
            {
                _85 = params.OriginalSize.x >= 480.0;
            }
            else
            {
                _85 = _78;
            }
            _86 = _85;
        }
        else
        {
            _86 = _71;
        }
        _53 = _86 ? 2.0 : 1.0;
    }
    auto_rez = _53;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.000010013580322265625;
}

