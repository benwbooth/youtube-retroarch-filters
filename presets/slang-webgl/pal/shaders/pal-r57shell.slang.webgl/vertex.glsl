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
    float Gamma;
    float Brightness;
    float Contrast;
    float Saturation;
    float HueShift;
    float HueRotation;
    float Ywidth;
    float Uwidth;
    float Vwidth;
    float TV_Pixels;
    float SizeX;
    float SizeY;
    float dark_scanline;
    float Phase_Y;
    float Phase_One;
    float Phase_Two;
    float USE_RAW_param;
    float USE_LUT_param;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float Voltage_0;
out float Voltage_1;
out float DeltaV;
bool USE_RAW;
bool USE_LUT;

void main()
{
    USE_RAW = params.USE_RAW_param != 0.0;
    USE_LUT = params.USE_LUT_param != 0.0;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    if (USE_RAW)
    {
        Voltage_0 = (!USE_LUT) ? 0.51800000667572021484375 : 0.151037693023681640625;
        Voltage_1 = (!USE_LUT) ? 1.96200001239776611328125 : 1.0;
        DeltaV = Voltage_1 - Voltage_0;
    }
    else
    {
        DeltaV = 1.0;
    }
}

