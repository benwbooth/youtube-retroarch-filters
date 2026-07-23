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
uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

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

void main()
{
    highp vec2 param = vTexCoord;
    FragColor = SampleCRT(shadowMaskSampler, Source, param);
}

