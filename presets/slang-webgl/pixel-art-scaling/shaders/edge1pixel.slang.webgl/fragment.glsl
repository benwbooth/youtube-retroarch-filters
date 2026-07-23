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
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 PixelCoords;
layout(location = 0) out highp vec4 FragColor;
highp vec2 inverseScaleHalf;

highp vec2 isInside(highp vec2 v, highp vec2 left, highp vec2 right)
{
    return step(left, v) - step(right, v);
}

void main()
{
    inverseScaleHalf = (params.OriginalSize.xy / params.OutputSize.xy) * 0.5;
    highp vec2 iPixelCoords = floor(PixelCoords);
    highp vec2 coordAtPixelCenter = iPixelCoords + vec2(0.5);
    highp vec2 coordBetweenPixels = round(PixelCoords);
    highp vec2 f = fract(PixelCoords) + vec2(0.001000000047497451305389404296875);
    highp vec2 param = f;
    highp vec2 param_1 = inverseScaleHalf;
    highp vec2 param_2 = vec2(1.0) - inverseScaleHalf;
    highp vec2 isFractionInside = isInside(param, param_1, param_2);
    highp vec2 newCoord = (isFractionInside * coordAtPixelCenter) + ((vec2(1.0) - isFractionInside) * coordBetweenPixels);
    highp vec2 newTexCoord = newCoord * params.SourceSize.zw;
    FragColor = texture(Source, newTexCoord);
}

