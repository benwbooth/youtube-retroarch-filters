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

uniform highp sampler2D nnedi3Prev1;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    ivec2 src_size = ivec2(params.SourceSize.xy);
    ivec2 out_size = ivec2(params.OutputSize.xy);
    ivec2 op = clamp(ivec2(floor(vTexCoord * params.OutputSize.xy)), ivec2(0), out_size - ivec2(1));
    ivec2 base = clamp(ivec2(op.x >> 1, op.y), ivec2(0), src_size - ivec2(1));
    bool copy_source = (op.x & 1) == 0;
    highp vec4 _69;
    if (copy_source)
    {
        _69 = texelFetch(nnedi3Prev1, base, 0);
    }
    else
    {
        _69 = texelFetch(Source, base, 0);
    }
    FragColor = _69;
}

