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

uniform highp sampler2D nnedipreint0;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp float is_interlaced;

void main()
{
    highp vec4 origp = texture(nnedipreint0, vTexCoord);
    FragColor = origp;
    if (!(is_interlaced != 0.0))
    {
        return;
    }
    highp vec4 inputUV = texture(Source, vTexCoord - vec2(0.0, mod(float(params.FrameCount), 2.0) * params.SourceSize.w));
    FragColor = inputUV;
}

