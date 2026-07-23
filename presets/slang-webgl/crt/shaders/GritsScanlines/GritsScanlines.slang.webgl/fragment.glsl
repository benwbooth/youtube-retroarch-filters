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
    highp float ScanlinesOpacity;
    highp float GammaCorrection;
};

uniform Push params;

uniform highp sampler2D luminance_LUT;
uniform highp sampler2D Source;
uniform highp sampler2D scanlines_LUT;
uniform highp sampler2D color_LUT;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float luminancelut(highp vec4 org)
{
    highp vec4 imgColorLum = org;
    highp float redLum = ((imgColorLum.x * 15.0) + 0.4999000132083892822265625) / 256.0;
    highp float greenLum = ((imgColorLum.y * 15.0) + 0.4999000132083892822265625) / 16.0;
    highp float blue1Lum = (floor(imgColorLum.z * 15.0) / 16.0) + redLum;
    highp float blue2Lum = (ceil(imgColorLum.z * 15.0) / 16.0) + redLum;
    highp float mixerLum = clamp(max((imgColorLum.z - blue1Lum) / (blue2Lum - blue1Lum), 0.0), 0.0, 32.0);
    highp float color1Lum = texture(luminance_LUT, vec2(blue1Lum, greenLum)).x;
    highp float color2Lum = texture(luminance_LUT, vec2(blue2Lum, greenLum)).x;
    return mix(color1Lum, color2Lum, mixerLum);
}

void main()
{
    highp vec4 org = texture(Source, vTexCoord);
    highp vec4 param = org;
    highp float luminance = luminancelut(param);
    luminance = clamp(luminance, 0.0, 1.0);
    highp vec2 LUTeffectiveCoord = vec2(luminance, fract(vTexCoord.y * params.SourceSize.y));
    highp vec4 screen = texture(scanlines_LUT, LUTeffectiveCoord);
    FragColor = ((screen * params.ScanlinesOpacity) + vec4(1.0 - params.ScanlinesOpacity)) * org;
}

