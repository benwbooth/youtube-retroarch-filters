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
uniform highp sampler2D diff_refpass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float RGBtoYUV(highp vec3 color)
{
    return dot(color, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
}

void main()
{
    highp vec2 tex = vTexCoord;
    highp vec4 c0 = texture(Source, tex);
    highp vec4 c1 = texture(diff_refpass, tex);
    highp vec3 param = c0.xyz;
    FragColor = vec4(c0.xyz - c1.xyz, RGBtoYUV(param));
}

