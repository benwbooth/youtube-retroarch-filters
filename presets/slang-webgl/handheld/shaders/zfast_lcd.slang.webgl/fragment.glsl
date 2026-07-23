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
    highp float BORDERMULT;
    highp float GBAGAMMA;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 texcoordInPixels = vTexCoord * params.SourceSize.xy;
    highp vec2 centerCoord = floor(texcoordInPixels) + vec2(0.5);
    highp vec2 distFromCenter = abs(centerCoord - texcoordInPixels);
    highp float Y = max(distFromCenter.x, distFromCenter.y);
    Y *= Y;
    highp float YY = Y * Y;
    highp float YYY = YY * Y;
    highp float LineWeight = YY - (2.7000000476837158203125 * YYY);
    LineWeight = 1.0 - (params.BORDERMULT * LineWeight);
    highp vec3 colour = texture(Source, params.SourceSize.zw * centerCoord).xyz * LineWeight;
    if (params.GBAGAMMA > 0.5)
    {
        colour *= (vec3(0.60000002384185791015625) + (colour * 0.4000000059604644775390625));
    }
    FragColor = vec4(colour, 1.0);
}

