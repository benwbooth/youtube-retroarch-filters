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
    highp float mixfactor0;
    highp float threshold;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D PassFeedback4;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp mat3 yiq2rgb_mat;
highp mat3 yiq_mat;

highp float lum(highp vec3 color)
{
    return dot(color, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
}

void main()
{
    yiq2rgb_mat = mat3(vec3(1.0), vec3(0.95599997043609619140625, -0.272000014781951904296875, -1.10599994659423828125), vec3(0.620999991893768310546875, -0.64740002155303955078125, 1.70459997653961181640625));
    yiq_mat = mat3(vec3(0.29890000820159912109375, 0.595899999141693115234375, 0.21150000393390655517578125), vec3(0.58700001239776611328125, -0.2743999958038330078125, -0.52289998531341552734375), vec3(0.114000000059604644775390625, -0.3215999901294708251953125, 0.311399996280670166015625));
    highp vec3 frame = texture(Source, vTexCoord).xyz;
    highp vec3 param = frame;
    highp float luma = lum(param);
    highp float trails = clamp(luma - params.threshold, 0.0, 1.0);
    highp vec4 fdback = pow(texture(PassFeedback4, vTexCoord), vec4(2.2000000476837158203125));
    highp vec4 mixed = clamp((vec4(trails) * (1.0 - params.mixfactor0)) - (fdback * params.mixfactor0), vec4(0.0), vec4(1.0)) + (fdback * params.mixfactor0);
    FragColor = pow(mixed, vec4(0.4545454680919647216796875));
}

