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
    highp float BLOOM_STRENGTH;
    highp float SOURCE_BOOST;
    highp float OUTPUT_GAMMA;
};

uniform Push params;

uniform highp sampler2D CRT_PASS;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 source = texture(CRT_PASS, vTexCoord).xyz * params.SOURCE_BOOST;
    highp vec3 bloom = texture(Source, vTexCoord).xyz;
    source += (bloom * params.BLOOM_STRENGTH);
    FragColor = vec4(pow(clamp(source, vec3(0.0), vec3(1.0)), vec3(1.0 / params.OUTPUT_GAMMA, 1.0 / params.OUTPUT_GAMMA, 1.0 / params.OUTPUT_GAMMA)), 1.0);
}

