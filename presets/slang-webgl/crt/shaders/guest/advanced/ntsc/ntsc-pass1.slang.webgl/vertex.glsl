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
    uint FrameCount;
    float quality;
    float ntsc_sat;
    float cust_fringing;
    float cust_artifacting;
    float ntsc_bright;
    float ntsc_scale;
    float ntsc_fields;
    float ntsc_phase;
    float ntsc_gamma;
    float ntsc_rainbow1;
    float ntsc_taps;
    float auto_res;
    float ntsc_charp;
    float ntsc_charp3;
    float speedup;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 pix_no;
out float phase;
out float CHROMA_MOD_FREQ;
out float ARTIFACTING;
out float FRINGING;
out float SATURATION;
out float BRIGHTNESS;
out float MERGE;
float FrameCount;
float auto_rez;

void main()
{
    FrameCount = float(params.FrameCount);
    auto_rez = mix(1.0, 0.5, clamp((params.auto_res * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
    float res = min(params.ntsc_scale * auto_rez, 1.0);
    float OriginalSize = params.OriginalSize.x * auto_rez;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * vec2(params.speedup, 1.0);
    pix_no = ((vTexCoord * params.OriginalSize.xy) * vec2(res, res / auto_rez)) * vec2(4.0, 1.0);
    float _106;
    if (params.ntsc_phase < 1.5)
    {
        _106 = (OriginalSize > 300.0) ? 2.0 : 3.0;
    }
    else
    {
        _106 = (params.ntsc_phase > 2.5) ? 3.0 : 2.0;
    }
    phase = _106;
    if (params.ntsc_phase == 4.0)
    {
        phase = 3.0;
    }
    else
    {
        if (params.ntsc_phase == 5.0)
        {
            phase = 2.0;
        }
    }
    bool _135 = phase == 2.0;
    bool _141;
    if (_135)
    {
        _141 = params.ntsc_phase != 5.0;
    }
    else
    {
        _141 = _135;
    }
    float _142;
    if (_141)
    {
        _142 = 0.83775806427001953125;
    }
    else
    {
        bool _148 = OriginalSize <= 300.0;
        bool _154;
        if (!_148)
        {
            _154 = phase == 3.0;
        }
        else
        {
            _154 = _148;
        }
        _142 = _154 ? 1.0471975803375244140625 : 1.57079637050628662109375;
    }
    CHROMA_MOD_FREQ = _142;
    ARTIFACTING = params.cust_artifacting;
    FRINGING = params.cust_fringing;
    SATURATION = params.ntsc_sat;
    BRIGHTNESS = params.ntsc_bright;
    MERGE = 0.0;
    bool _180 = params.ntsc_fields == (-1.0);
    bool _185;
    if (_180)
    {
        _185 = phase == 3.0;
    }
    else
    {
        _185 = _180;
    }
    if (_185)
    {
        MERGE = 1.0;
    }
    else
    {
        if (params.ntsc_fields == 0.0)
        {
            MERGE = 0.0;
        }
        else
        {
            if (params.ntsc_fields == 1.0)
            {
                MERGE = 1.0;
            }
        }
    }
}

