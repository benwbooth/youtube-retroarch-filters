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
    float ntsc_pseudo;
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
    float _29;
    if (params.ntsc_pseudo == 1.0)
    {
        _29 = mix(1.0, 0.5, clamp((0.0 * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
    }
    else
    {
        bool _49 = params.ntsc_pseudo == 2.0;
        bool _59;
        if (_49)
        {
            _59 = (params.OriginalSize.x / params.OriginalSize.y) >= 2.0;
        }
        else
        {
            _59 = _49;
        }
        bool _74;
        if (!_59)
        {
            bool _66 = params.ntsc_pseudo == 3.0;
            bool _73;
            if (_66)
            {
                _73 = params.OriginalSize.x >= 480.0;
            }
            else
            {
                _73 = _66;
            }
            _74 = _73;
        }
        else
        {
            _74 = _59;
        }
        float _75;
        if (_74)
        {
            _75 = mix(1.0, 0.5, clamp((1.0 * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
        }
        else
        {
            _75 = 1.0;
        }
        _29 = _75;
    }
    auto_rez = _29;
    float res = min(params.ntsc_scale * auto_rez, 1.0);
    float OriginalSize = params.OriginalSize.x * auto_rez;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * vec2(params.speedup, 1.0);
    pix_no = ((vTexCoord * params.OriginalSize.xy) * vec2(res, res / auto_rez)) * vec2(4.0, 1.0);
    float _153;
    if (params.ntsc_phase < 1.5)
    {
        _153 = (OriginalSize > 300.0) ? 2.0 : 3.0;
    }
    else
    {
        _153 = (params.ntsc_phase > 2.5) ? 3.0 : 2.0;
    }
    phase = _153;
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
    bool _180 = phase == 2.0;
    bool _186;
    if (_180)
    {
        _186 = params.ntsc_phase != 5.0;
    }
    else
    {
        _186 = _180;
    }
    float _187;
    if (_186)
    {
        _187 = 0.83775806427001953125;
    }
    else
    {
        bool _193 = OriginalSize <= 300.0;
        bool _199;
        if (!_193)
        {
            _199 = phase == 3.0;
        }
        else
        {
            _199 = _193;
        }
        _187 = _199 ? 1.0471975803375244140625 : 1.57079637050628662109375;
    }
    CHROMA_MOD_FREQ = _187;
    ARTIFACTING = params.cust_artifacting;
    FRINGING = params.cust_fringing;
    SATURATION = params.ntsc_sat;
    BRIGHTNESS = params.ntsc_bright;
    MERGE = 0.0;
    bool _225 = params.ntsc_fields == (-1.0);
    bool _230;
    if (_225)
    {
        _230 = phase == 3.0;
    }
    else
    {
        _230 = _225;
    }
    if (_230)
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

