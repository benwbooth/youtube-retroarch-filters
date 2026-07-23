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
    highp float fAdapt_Speed;
    highp float fAdapt_Sensitivity;
    highp float f2Adapt_Clip_Min;
    highp float f2Adapt_Clip_Max;
    highp float ApplyBloom;
};

uniform Push params;

uniform highp sampler2D tMagicBloom_Small;
uniform highp sampler2D tMagicBloom_AdaptFeedback;
uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
highp float iAdaptResolution;
int sigma;
highp float double_pi;
highp float lowest_mip;
highp vec3 luma_value;
highp float fAdapt_Sensitivity;

highp float PS_GetAdapt(highp vec2 uv)
{
    highp float m = max(log2(params.SourceSize.x), log2(params.SourceSize.y));
    highp float curr = textureLod(tMagicBloom_Small, vec2(0.5), m - 2.0).x;
    curr *= fAdapt_Sensitivity;
    curr = clamp(curr, params.f2Adapt_Clip_Min, params.f2Adapt_Clip_Max);
    highp float last = texture(tMagicBloom_AdaptFeedback, vec2(0.5)).x;
    return mix(last, curr, params.fAdapt_Speed);
}

void main()
{
    iAdaptResolution = 256.0;
    sigma = 2;
    double_pi = 6.283185482025146484375;
    lowest_mip = log2(iAdaptResolution) + 1.0;
    luma_value = vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875);
    fAdapt_Sensitivity = params.fAdapt_Sensitivity;
    if (params.ApplyBloom < 1.0)
    {
        return;
    }
    highp vec2 param = vTexCoord;
    FragColor = vec4(PS_GetAdapt(param));
}

