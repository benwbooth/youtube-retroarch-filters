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
    highp float SIGMA;
};

uniform Push param;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp float get_offset(highp float sigma)
{
    highp float w = exp((-1.0) / (sigma * sigma));
    return (2.0 * w) / ((2.0 * w) + 1.0);
}

void main()
{
    highp float param_1 = param.SIGMA;
    highp vec2 offset = vec2(0.0, get_offset(param_1) * param.SourceSize.w);
    FragColor = (texture(Source, vTexCoord - offset) + texture(Source, vTexCoord + offset)) * 0.5;
}

