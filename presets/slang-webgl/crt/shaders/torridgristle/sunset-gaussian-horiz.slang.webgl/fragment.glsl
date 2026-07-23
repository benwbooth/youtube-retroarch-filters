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

in highp vec2 blurCoordinates[5];
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

void main()
{
    highp vec4 sum = vec4(0.0);
    sum += (texture(Source, blurCoordinates[0]) * 0.2041639983654022216796875);
    sum += (texture(Source, blurCoordinates[1]) * 0.3040049970149993896484375);
    sum += (texture(Source, blurCoordinates[2]) * 0.3040049970149993896484375);
    sum += (texture(Source, blurCoordinates[3]) * 0.093912996351718902587890625);
    sum += (texture(Source, blurCoordinates[4]) * 0.093912996351718902587890625);
    FragColor = sum;
}

