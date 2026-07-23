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

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 SStep = (vTexCoord * params.SourceSize.xy) + vec2(0.5);
    highp vec2 SStepInt = floor(SStep);
    highp vec2 SStepFra = SStep - SStepInt;
    SStep = (((((((((pow(SStepFra, vec2(13.0)) * 924.0) - (pow(SStepFra, vec2(12.0)) * 6006.0)) + (pow(SStepFra, vec2(11.0)) * 16380.0)) - (pow(SStepFra, vec2(10.0)) * 24024.0)) + (pow(SStepFra, vec2(9.0)) * 20020.0)) - (pow(SStepFra, vec2(8.0)) * 9009.0)) + (pow(SStepFra, vec2(7.0)) * 1716.0)) + SStepInt) - vec2(0.5)) * params.SourceSize.zw;
    FragColor = texture(Source, SStep);
}

