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
    highp float trail_bright;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D glow_trails_refpass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp mat3 yiq_mat;

void main()
{
    yiq_mat = mat3(vec3(0.29890000820159912109375, 0.595899999141693115234375, 0.21150000393390655517578125), vec3(0.58700001239776611328125, -0.2743999958038330078125, -0.52289998531341552734375), vec3(0.114000000059604644775390625, -0.3215999901294708251953125, 0.311399996280670166015625));
    highp vec4 trails = texture(Source, vTexCoord);
    highp vec4 current = pow(texture(glow_trails_refpass, vTexCoord), vec4(2.2000000476837158203125));
    FragColor = pow(current + vec4(clamp(trails.x - current.x, 0.0, 1.0) * params.trail_bright), vec4(0.4545454680919647216796875));
}

