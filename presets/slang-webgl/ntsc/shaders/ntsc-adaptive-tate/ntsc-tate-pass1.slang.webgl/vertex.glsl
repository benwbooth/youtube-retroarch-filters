#version 300 es

struct UBO
{
    mat4 MVP;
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
};

uniform UBO global;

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
    float res = global.ntsc_scale;
    float OriginalSize = global.OriginalSize.y;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    if (res < 1.0)
    {
        pix_no = (TexCoord * global.SourceSize.xy) * ((global.OutputSize.xy * res) / global.SourceSize.xy);
    }
    else
    {
        pix_no = (TexCoord * global.SourceSize.xy) * (global.OutputSize.xy / global.SourceSize.xy);
    }
    float _91;
    if (global.ntsc_phase < 1.5)
    {
        _91 = (OriginalSize > 300.0) ? 2.0 : 3.0;
    }
    else
    {
        _91 = (global.ntsc_phase > 2.5) ? 3.0 : 2.0;
    }
    phase = _91;
    res = max(res, 1.0);
    CHROMA_MOD_FREQ = (phase < 2.5) ? 0.83775806427001953125 : 1.0471975803375244140625;
    float _121;
    if (global.quality > (-0.5))
    {
        _121 = (global.quality * 0.5) * (res + 1.0);
    }
    else
    {
        _121 = global.cust_artifacting;
    }
    ARTIFACTING = _121;
    float _140;
    if (global.quality > (-0.5))
    {
        _140 = global.quality;
    }
    else
    {
        _140 = global.cust_fringing;
    }
    FRINGING = _140;
    SATURATION = global.ntsc_sat;
    BRIGHTNESS = global.ntsc_bright;
    pix_no.y *= res;
    bool _167 = int(global.quality) == 2;
    bool _173;
    if (!_167)
    {
        _173 = phase < 2.5;
    }
    else
    {
        _173 = _167;
    }
    MERGE = _173 ? 0.0 : 1.0;
    float _181;
    if (int(global.quality) == (-1))
    {
        _181 = global.ntsc_fields;
    }
    else
    {
        _181 = MERGE;
    }
    MERGE = _181;
}

