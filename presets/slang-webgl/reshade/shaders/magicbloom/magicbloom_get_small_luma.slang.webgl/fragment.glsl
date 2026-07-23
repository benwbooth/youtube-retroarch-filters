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
    highp float ApplyBloom;
};

uniform Push params;

uniform highp sampler2D PreBloomPass;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
highp float iAdaptResolution;
int sigma;
highp float double_pi;
highp float lowest_mip;
highp vec3 luma_value;

highp float PS_GetSmall(highp vec2 uv)
{
    return dot(texture(PreBloomPass, uv).xyz, luma_value);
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
    FragColor = vec4(PS_GetSmall(param));
}

