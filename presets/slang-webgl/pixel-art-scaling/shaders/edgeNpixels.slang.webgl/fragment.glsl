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
    highp float PixelCount;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 PixelCoords;
layout(location = 0) out highp vec4 FragColor;
highp vec4 sizeScale;
highp vec2 interpolationRangeHalf;
highp float stepPerRow;

void main()
{
    sizeScale = params.OutputSize / params.OriginalSize;
    interpolationRangeHalf = sizeScale.zw * (params.PixelCount * 0.5);
    stepPerRow = 1.0 / (params.PixelCount + 1.0);
    highp vec2 coordAtPixelCenter = floor(PixelCoords) + vec2(0.5);
    highp vec2 coordBetweenPixels = round(PixelCoords);
    highp vec2 origOffset = (PixelCoords - coordBetweenPixels) + vec2(0.001000000047497451305389404296875);
    highp vec2 needInterpolate = step(abs(origOffset), interpolationRangeHalf);
    highp vec2 segmentIndex = floor((origOffset + interpolationRangeHalf) * sizeScale.xy);
    highp vec2 transformedOffset = ((segmentIndex + vec2(1.0)) * stepPerRow) - vec2(0.5);
    highp vec2 interpolatedCoord = coordBetweenPixels + transformedOffset;
    highp vec2 newCoord = ((vec2(1.0) - needInterpolate) * coordAtPixelCenter) + (needInterpolate * interpolatedCoord);
    highp vec2 newTexCoord = newCoord * params.SourceSize.zw;
    FragColor = texture(Source, newTexCoord);
}

