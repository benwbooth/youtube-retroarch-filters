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

uniform highp sampler2D MASK;
uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp vec2 dot_size;
in highp vec2 one_texel;

void main()
{
    FragColor = texture(MASK, fract((vTexCoord * params.OutputSize.xy) / vec2(2.0, floor((params.OutputSize.y / params.SourceSize.y) + 9.9999999747524270787835121154785e-07)))) * texture(Source, vTexCoord);
}

