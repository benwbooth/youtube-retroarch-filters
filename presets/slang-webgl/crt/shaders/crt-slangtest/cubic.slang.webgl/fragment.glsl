#version 300 es
precision highp float;
precision highp int;

struct UBO1
{
    highp mat4 MVP;
};

uniform UBO1 _136;

struct UBO
{
    highp vec4 SourceSize;
    highp float OUT_GAMMA;
    highp float BOOST;
};

uniform UBO global;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp float u = (vTexCoord.x * global.SourceSize.x) - 0.5;
    highp float a = fract(u);
    highp vec2 tex = vec2((floor(u) + 0.5) * global.SourceSize.z, vTexCoord.y);
    highp vec3 i0 = textureLodOffset(Source, tex, 0.0, ivec2(-1, 0)).xyz;
    highp vec3 i1 = textureLodOffset(Source, tex, 0.0, ivec2(0)).xyz;
    highp vec3 i2 = textureLodOffset(Source, tex, 0.0, ivec2(1, 0)).xyz;
    highp vec3 i3 = textureLodOffset(Source, tex, 0.0, ivec2(2, 0)).xyz;
    highp float a2 = a * a;
    highp float a3 = a2 * a;
    highp vec3 color = ((i1 + (((i2 - i0) * 0.5) * a)) + ((((i0 - (i1 * 2.5)) + (i2 * 2.0)) - (i3 * 0.5)) * a2)) + ((((i3 - i0) + ((i1 - i2) * 3.0)) * 0.5) * a3);
    FragColor = vec4(color, 1.0);
}

