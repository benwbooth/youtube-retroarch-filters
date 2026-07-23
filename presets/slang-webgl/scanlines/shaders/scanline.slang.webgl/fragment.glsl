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
    highp float SCANLINE_SINE_COMP_A;
    highp float SCANLINE_SINE_COMP_B;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 omega;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 sine_comp = vec2(params.SCANLINE_SINE_COMP_A, params.SCANLINE_SINE_COMP_B);
    highp vec3 res = texture(Source, vTexCoord).xyz;
    highp vec3 scanline = res * ((1.0 - (params.SCANLINE_SINE_COMP_B * 0.5)) + dot(sine_comp * sin(vTexCoord * omega), vec2(1.0)));
    FragColor = vec4(scanline, 1.0);
}

