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
    highp float BRIGHTBOOST;
    highp float INTENSITY;
    highp float SCANTHICK;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 texel = texture(Source, vTexCoord).xyz;
    highp vec3 pixelHigh = (vec3(1.0 + params.BRIGHTBOOST) - (texel * 0.20000000298023223876953125)) * texel;
    highp vec3 pixelLow = (vec3(1.0 - params.INTENSITY) + (texel * 0.100000001490116119384765625)) * texel;
    highp float selectY = mod((vTexCoord.y * params.SCANTHICK) * params.SourceSize.y, 2.0);
    highp float selectHigh = step(1.0, selectY);
    highp float selectLow = 1.0 - selectHigh;
    highp vec3 pixelColor = (pixelLow * selectLow) + (pixelHigh * selectHigh);
    FragColor = vec4(pixelColor, 1.0);
}

