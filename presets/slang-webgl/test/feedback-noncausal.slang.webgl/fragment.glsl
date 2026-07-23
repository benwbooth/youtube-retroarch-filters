#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 PassOutputSize0;
};

uniform UBO global;

uniform highp sampler2D Source;
uniform highp sampler2D PassOutput0;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 tex = floor(global.PassOutputSize0.xy * vTexCoord);
    tex = (tex + vec2(0.5)) * global.PassOutputSize0.zw;
    highp vec3 current = texture(Source, tex).xyz;
    highp vec3 prev = texture(PassOutput0, tex).xyz;
    FragColor = vec4(mix(current, prev, vec3(0.800000011920928955078125)), 1.0);
}

