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
    highp float SGPT_BLEND_OPTION;
    highp float UseGamma;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

void main()
{
    FragColor = vec4(pow(texture(Source, vTexCoord).xyz, vec3(params.UseGamma + 1.0, params.UseGamma + 1.0, params.UseGamma + 1.0)), 1.0);
}

