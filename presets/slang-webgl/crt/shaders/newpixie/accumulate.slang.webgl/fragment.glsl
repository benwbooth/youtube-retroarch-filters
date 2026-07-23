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
    highp float acc_modulate;
};

uniform Push params;

uniform highp sampler2D PassFeedback1;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 a = texture(PassFeedback1, vTexCoord) * vec4(params.acc_modulate);
    highp vec4 b = texture(Source, vTexCoord);
    FragColor = max(a, b * 0.959999978542327880859375);
}

