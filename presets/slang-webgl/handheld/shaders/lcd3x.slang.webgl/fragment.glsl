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
    highp float brighten_scanlines;
    highp float brighten_lcd;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp vec2 omega;

void main()
{
    omega = vec2(6.283185482025146484375) * params.OriginalSize.xy;
    highp vec3 res = texture(Source, vTexCoord).xyz;
    highp vec2 angle = vTexCoord * omega;
    highp float yfactor = (params.brighten_scanlines + sin(angle.y)) / (params.brighten_scanlines + 1.0);
    highp vec3 xfactors = (vec3(params.brighten_lcd) + sin(vec3(angle.x) + vec3(1.57079637050628662109375, -0.52359879016876220703125, -2.617993831634521484375))) / vec3(params.brighten_lcd + 1.0);
    highp vec3 color = (xfactors * yfactor) * res;
    FragColor = vec4(color.x, color.y, color.z, 1.0);
}

