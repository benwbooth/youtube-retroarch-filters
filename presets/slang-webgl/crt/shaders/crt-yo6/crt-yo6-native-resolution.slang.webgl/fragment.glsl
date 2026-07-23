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

uniform highp sampler2D Source;

in highp float vY;
in highp float vU;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp float clip0 = (sign(vY) + 1.0) / 2.0;
    highp float clipH = (sign(params.SourceSize.y - vY) + 1.0) / 2.0;
    highp vec3 col = texture(Source, vec2(vU, vY / params.SourceSize.y)).xyz;
    FragColor = vec4(col * (clip0 * clipH), 1.0);
}

