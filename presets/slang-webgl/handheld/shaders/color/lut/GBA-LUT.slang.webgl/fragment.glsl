#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float LUT_selector_param;
    highp float darken_gamma;
};

uniform Push params;

uniform highp sampler2D SamplerLUT1;
uniform highp sampler2D SamplerLUT2;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
int LUT_selector;

highp vec4 mixfix(highp vec4 a, highp vec4 b, highp float c)
{
    highp vec4 _34;
    if (a.z < 1.0)
    {
        _34 = mix(a, b, vec4(c));
    }
    else
    {
        _34 = a;
    }
    return _34;
}

void main()
{
    LUT_selector = int(params.LUT_selector_param);
    highp float LUT_Size = mix(float(textureSize(SamplerLUT1, 0).y), float(textureSize(SamplerLUT2, 0).y), params.LUT_selector_param - 1.0);
    highp vec4 imgColor = pow(texture(Source, vTexCoord), vec4(((params.darken_gamma * 1.60000002384185791015625) + 2.2000000476837158203125) * 0.4545454680919647216796875));
    highp vec4 color2 = vec4(0.0);
    highp float mixer = 0.0;
    highp float red = ((imgColor.x * (LUT_Size - 1.0)) + 0.4999000132083892822265625) / (LUT_Size * LUT_Size);
    highp float green = ((imgColor.y * (LUT_Size - 1.0)) + 0.4999000132083892822265625) / LUT_Size;
    highp float blue1 = (floor(imgColor.z * (LUT_Size - 1.0)) / LUT_Size) + red;
    highp float blue2 = (ceil(imgColor.z * (LUT_Size - 1.0)) / LUT_Size) + red;
    mixer = clamp(max((imgColor.z - blue1) / (blue2 - blue1), 0.0), 0.0, 32.0);
    highp vec4 color1;
    if (LUT_selector == 1)
    {
        color1 = texture(SamplerLUT1, vec2(blue1, green));
        color2 = texture(SamplerLUT1, vec2(blue2, green));
    }
    else
    {
        color1 = texture(SamplerLUT2, vec2(blue1, green));
        color2 = texture(SamplerLUT2, vec2(blue2, green));
    }
    highp vec4 param = color1;
    highp vec4 param_1 = color2;
    highp float param_2 = mixer;
    FragColor = mixfix(param, param_1, param_2);
}

