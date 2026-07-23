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

void main()
{
    float res = min(params.ntsc_scale, 1.0);
    float OriginalSize = params.OriginalSize.x;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    pix_no = ((TexCoord * params.OriginalSize.xy) * res) * vec2(4.0, 1.0);
    float _71;
    if (params.ntsc_phase < 1.5)
    {
        _71 = (OriginalSize > 300.0) ? 2.0 : 3.0;
    }
    else
    {
        _71 = (params.ntsc_phase > 2.5) ? 3.0 : 2.0;
    }
    phase = _71;
    if (params.ntsc_phase == 4.0)
    {
        phase = 3.0;
    }
    CHROMA_MOD_FREQ = (phase < 2.5) ? 0.83775806427001953125 : 1.0471975803375244140625;
    ARTIFACTING = params.cust_artifacting;
    FRINGING = params.cust_fringing;
    SATURATION = params.ntsc_sat;
    BRIGHTNESS = params.ntsc_bright;
    MERGE = 0.0;
    bool _120 = params.ntsc_fields == (-1.0);
    bool _125;
    if (_120)
    {
        _125 = phase == 3.0;
    }
    else
    {
        _125 = _120;
    }
    if (_125)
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

