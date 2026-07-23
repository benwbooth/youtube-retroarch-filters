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
    highp float OverlayMix;
    highp float LUTWidth;
    highp float LUTHeight;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D overlay;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float blendOverlay(highp float base, highp float blend)
{
    highp float _17;
    if (base < 0.5)
    {
        _17 = (2.0 * base) * blend;
    }
    else
    {
        _17 = 1.0 - ((2.0 * (1.0 - base)) * (1.0 - blend));
    }
    return _17;
}

void main()
{
    highp vec3 Picture = texture(Source, vTexCoord).xyz;
    highp float Luminance = ((0.2989999949932098388671875 * Picture.x) + (0.58700001239776611328125 * Picture.y)) + (0.114000000059604644775390625 * Picture.z);
    highp vec2 LutCoord = vec2(fract((vTexCoord.x * params.OutputSize.x) / params.LUTWidth), fract((vTexCoord.y * params.OutputSize.y) / params.LUTHeight));
    highp vec3 ShadowMask = texture(overlay, LutCoord).xyz;
    highp vec3 ImageFinal = Picture;
    highp float param = ImageFinal.x;
    highp float param_1 = ShadowMask.x;
    ImageFinal.x = blendOverlay(param, param_1);
    highp float param_2 = ImageFinal.y;
    highp float param_3 = ShadowMask.y;
    ImageFinal.y = blendOverlay(param_2, param_3);
    highp float param_4 = ImageFinal.z;
    highp float param_5 = ShadowMask.z;
    ImageFinal.z = blendOverlay(param_4, param_5);
    ImageFinal = mix(Picture, clamp(ImageFinal, vec3(0.0), vec3(1.0)), vec3(params.OverlayMix));
    FragColor = vec4(ImageFinal, 1.0);
}

