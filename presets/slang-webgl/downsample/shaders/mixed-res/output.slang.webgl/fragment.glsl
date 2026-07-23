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
    highp float B_VIEW;
    highp float B_TRESH;
    highp float B_HL;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D HiresSource;
uniform highp sampler2D BlurSource;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 c_lowres = texture(Source, vTexCoord).xyz;
    highp vec3 c_hires = texture(HiresSource, vTexCoord).xyz;
    highp float tag = texture(BlurSource, vTexCoord).w;
    c_hires = mix(c_lowres, c_hires, vec3(clamp((0.5 * tag) + params.B_HL, 0.0, 1.0)));
    highp vec3 color = mix(c_lowres, mix(c_hires, vec3(0.0, 0.0, dot(c_hires, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625))), vec3(params.B_VIEW)), vec3(smoothstep(0.0, params.B_TRESH, tag)));
    FragColor = vec4(color, 1.0);
}

