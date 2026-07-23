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
    highp float GLOW_WHITEPOINT;
    highp float GLOW_ROLLOFF;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 color = texture(Source, vTexCoord).xyz * 1.14999997615814208984375;
    highp vec3 factor = clamp(color / vec3(params.GLOW_WHITEPOINT), vec3(0.0), vec3(1.0));
    FragColor = vec4(pow(factor, vec3(params.GLOW_ROLLOFF)), 1.0);
}

