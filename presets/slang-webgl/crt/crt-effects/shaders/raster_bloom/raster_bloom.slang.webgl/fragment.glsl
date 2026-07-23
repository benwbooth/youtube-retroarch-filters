#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    highp float RB_OS;
    highp float RB_BLOOM;
};

uniform Push params;

uniform highp sampler2D RBAvgLumPass;
uniform highp sampler2D PerRBAvgLumPass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 Overscan(inout highp vec2 pos, highp float dx, highp float dy)
{
    pos = (pos * 2.0) - vec2(1.0);
    pos *= vec2(dx, dy);
    return (pos * 0.5) + vec2(0.5);
}

void main()
{
    highp float lum = texture(RBAvgLumPass, vec2(0.5)).w;
    highp float factor = (1.0 + (((1.0 - (0.5 * params.RB_OS)) * params.RB_BLOOM) / 100.0)) - ((lum * params.RB_BLOOM) / 100.0);
    highp vec2 texcoord = vTexCoord;
    highp vec2 param = texcoord;
    highp float param_1 = factor;
    highp float param_2 = factor;
    highp vec2 _80 = Overscan(param, param_1, param_2);
    texcoord = _80;
    FragColor = vec4(texture(PerRBAvgLumPass, texcoord).xyz, 1.0);
}

