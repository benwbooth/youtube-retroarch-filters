#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float BloomPower;
    highp float BloomScalar;
    highp float Tuning_Overscan;
    highp float Tuning_Barrel;
    highp float mask_toggle;
};

uniform UBO global;

struct Push
{
    highp float CRTMask_Scale;
    highp float Tuning_Satur;
    highp float Tuning_Mask_Brightness;
    highp float Tuning_Mask_Opacity;
};

uniform Push params;

uniform highp sampler2D shadowMaskSampler;
uniform highp sampler2D CRTPASS;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 SampleCRT(highp sampler2D shadowMaskSampler_1, highp sampler2D compFrameSampler, highp vec2 uv)
{
    highp vec2 ScaledUV = uv;
    highp vec2 scanuv = fract((uv * global.SourceSize.xy) / vec2(params.CRTMask_Scale));
    highp vec3 scantex = texture(shadowMaskSampler_1, scanuv).xyz;
    scantex += vec3(params.Tuning_Mask_Brightness);
    scantex = mix(vec3(1.0), scantex, vec3(params.Tuning_Mask_Opacity));
    highp vec2 overscanuv = uv;
    highp vec3 comptex = texture(compFrameSampler, overscanuv).xyz;
    highp vec4 emissive = vec4(comptex * scantex, 1.0);
    highp float desat = dot(vec4(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625, 0.0), emissive);
    emissive = mix(vec4(desat, desat, desat, 1.0), emissive, vec4(params.Tuning_Satur));
    return emissive;
}

highp vec4 ColorPow(highp vec4 InColor, highp float InPower)
{
    highp vec4 RefLuma = vec4(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625, 0.0);
    highp float ActLuma = dot(InColor, RefLuma);
    highp vec4 ActColor = InColor / vec4(ActLuma);
    highp float PowLuma = pow(ActLuma, InPower);
    highp vec4 PowColor = ActColor * PowLuma;
    return PowColor;
}

void main()
{
    highp vec2 overscanuv = (vTexCoord * global.Tuning_Overscan) - vec2((global.Tuning_Overscan - 1.0) * 0.5);
    overscanuv -= vec2(0.5);
    highp float rsq = (overscanuv.x * overscanuv.x) + (overscanuv.y * overscanuv.y);
    overscanuv = (overscanuv + (overscanuv * (global.Tuning_Barrel * rsq))) + vec2(0.5);
    highp vec4 PreBloom = vec4(0.0);
    bvec2 _180 = bvec2(global.mask_toggle > 0.5);
    overscanuv = vec2(_180.x ? vTexCoord.x : overscanuv.x, _180.y ? vTexCoord.y : overscanuv.y);
    highp vec4 _185;
    if (global.mask_toggle > 0.5)
    {
        highp vec2 param = overscanuv;
        _185 = SampleCRT(shadowMaskSampler, CRTPASS, param);
    }
    else
    {
        _185 = texture(CRTPASS, overscanuv);
    }
    PreBloom = _185;
    highp vec4 Blurred = texture(Source, overscanuv);
    highp vec4 param_1 = Blurred;
    highp float param_2 = global.BloomPower;
    FragColor = PreBloom + (ColorPow(param_1, param_2) * global.BloomScalar);
}

