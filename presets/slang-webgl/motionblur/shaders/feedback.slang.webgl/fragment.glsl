#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    highp float mixfactor;
};

uniform Push param;

uniform highp sampler2D Source;
uniform highp sampler2D PassFeedback0;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 current = pow(texture(Source, vTexCoord), vec4(2.2000000476837158203125));
    highp vec4 fdback = pow(texture(PassFeedback0, vTexCoord), vec4(2.2000000476837158203125));
    highp vec4 mixed = (current * (1.0 - param.mixfactor)) + (fdback * param.mixfactor);
    FragColor = pow(mixed, vec4(0.4545454680919647216796875));
}

