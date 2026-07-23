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
    highp float IR_SCALE;
    highp float EQ_THRESH;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float diff(highp float a, highp float b)
{
    return abs(a - b);
}

bool eq(highp float a, highp float b)
{
    highp float param = a;
    highp float param_1 = b;
    return diff(param, param_1) <= params.EQ_THRESH;
}

void main()
{
    highp vec2 tex = ((floor((vTexCoord * params.SourceSize.xy) / vec2(params.IR_SCALE)) + vec2(0.5)) * params.IR_SCALE) / params.SourceSize.xy;
    highp vec2 dxy = params.SourceSize.zw * params.IR_SCALE;
    highp float k0 = texture(Source, tex + (dxy * 0.100000001490116119384765625)).w;
    highp float k1 = texture(Source, tex).w;
    highp float param = k0;
    highp float param_1 = k1;
    highp float hires = eq(param, param_1) ? 0.0 : 1.0;
    FragColor = vec4(texture(Source, vTexCoord).xyz, hires);
}

