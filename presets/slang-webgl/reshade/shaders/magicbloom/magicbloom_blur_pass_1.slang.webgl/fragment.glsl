#version 300 es
precision highp float;
precision highp int;

const float _66[9] = float[](0.02699550054967403411865234375, 0.064758799970149993896484375, 0.1209850013256072998046875, 0.17603300511837005615234375, 0.199470996856689453125, 0.17603300511837005615234375, 0.1209850013256072998046875, 0.064758799970149993896484375, 0.02699550054967403411865234375);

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
    highp float fBloom_Intensity;
    highp float fBloom_Threshold;
    highp float ApplyBloom;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
highp float iAdaptResolution;
int sigma;
highp float double_pi;
highp float lowest_mip;
highp vec3 luma_value;

highp vec3 blur(highp sampler2D sp, highp vec2 uv, highp float scale)
{
    highp vec2 ps = params.OutputSize.zw * scale;
    highp float accum = 1.023519992828369140625;
    highp float gaussian_weight = 0.0;
    highp vec3 col = vec3(0.0);
    for (int x = -4; x <= 4; x++)
    {
        for (int y = -4; y <= 4; y++)
        {
            gaussian_weight = _66[x + 4] * _66[y + 4];
            col += (texture(sp, uv + (ps * vec2(float(x), float(y)))).xyz * gaussian_weight);
        }
    }
    return col * accum;
}

highp vec4 PS_Blur1(highp vec2 uv, highp sampler2D in_sampler)
{
    highp vec2 param = uv;
    highp float param_1 = 2.0;
    highp vec3 col = blur(in_sampler, param, param_1);
    col = pow(abs(col), vec3(params.fBloom_Threshold));
    col *= (params.fBloom_Intensity / 4.0);
    return vec4(col, 1.0);
}

void main()
{
    iAdaptResolution = 256.0;
    sigma = 2;
    double_pi = 6.283185482025146484375;
    lowest_mip = log2(iAdaptResolution) + 1.0;
    luma_value = vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875);
    if (params.ApplyBloom < 1.0)
    {
        return;
    }
    highp vec2 param = vTexCoord;
    FragColor = PS_Blur1(param, Source);
}

