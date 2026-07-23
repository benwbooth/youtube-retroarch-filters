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
    highp float BrightenLevel;
    highp float BrightenAmount;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 Picture = texture(Source, vTexCoord).xyz;
    Picture = clamp(Picture, vec3(0.0), vec3(1.0));
    FragColor = vec4(mix(Picture, vec3(1.0) - pow(vec3(1.0) - Picture, vec3(params.BrightenLevel)), vec3(params.BrightenAmount)), 1.0);
}

