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
uniform highp sampler2D ORIG_LINEARIZED;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 diff = clamp(texture(Source, vTexCoord).xyz - texture(ORIG_LINEARIZED, vTexCoord).xyz, vec3(0.0), vec3(1.0));
    FragColor = vec4(diff, 1.0);
}

