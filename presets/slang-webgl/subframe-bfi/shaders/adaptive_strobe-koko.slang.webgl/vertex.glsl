#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    uint FrameCount;
    uint CurrentSubFrame;
    uint TotalSubFrames;
    float _ADPT_STROBE_STR;
    float _ADPT_STROBE_GAIN_ADJ;
    float _ADPT_STROBE_GAMMA_ADJ;
    float _ADPT_STROBE_ADAPTIVE;
    float _ADPT_LCD_RETENTION_FIX;
    float _ADPT_STROBE_GAIN_ADJ_NODARK;
    float _ADPT_DEBUG_ONOFF;
    float _ADPT_STROBE_CEIL;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float vOsc;

uint frame_subframe()
{
    return (params.FrameCount * params.TotalSubFrames) + params.CurrentSubFrame;
}

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    float iFrameMod = 0.0;
    if (params._ADPT_LCD_RETENTION_FIX > 0.0)
    {
        iFrameMod = mod(float(frame_subframe()), (float(params.TotalSubFrames) * params._ADPT_LCD_RETENTION_FIX) + 1.0);
    }
    else
    {
        iFrameMod = mod(float(frame_subframe()), float(params.TotalSubFrames) * 300.0);
    }
    vOsc = cos(iFrameMod * 3.1415927410125732421875);
}

