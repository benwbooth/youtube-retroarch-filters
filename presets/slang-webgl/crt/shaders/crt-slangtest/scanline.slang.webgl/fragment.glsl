#version 300 es
precision highp float;
precision highp int;

struct UBO1
{
    highp mat4 MVP;
};

uniform UBO1 _159;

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

highp float luma(highp vec3 col)
{
    return dot(col, vec3(0.2899999916553497314453125, 0.60000002384185791015625, 0.10999999940395355224609375));
}

highp vec3 invgamma(highp vec3 v)
{
    return pow(clamp(v, vec3(0.0), vec3(1.0)), vec3(1.0 / global.OUT_GAMMA));
}

void main()
{
    highp vec2 tex = vTexCoord * global.SourceSize.xy;
    highp float fraction = fract(tex.y) - 0.5;
    tex.y = floor(tex.y) + 0.5;
    tex *= global.SourceSize.zw;
    highp vec3 l0 = textureLodOffset(Source, tex, 0.0, ivec2(0, -1)).xyz;
    highp vec3 l1 = textureLodOffset(Source, tex, 0.0, ivec2(0)).xyz;
    highp vec3 l2 = textureLodOffset(Source, tex, 0.0, ivec2(0, 1)).xyz;
    highp vec3 param = l0;
    highp vec3 param_1 = l1;
    highp vec3 param_2 = l2;
    highp vec3 dist = (vec3(3.5) - (vec3(luma(param), luma(param_1), luma(param_2)) * 1.0)) * (vec3(fraction) + vec3(1.0, 0.0, -1.0));
    dist = exp2((-dist) * dist);
    highp vec3 color = ((l0 * dist.x) + (l1 * dist.y)) + (l2 * dist.z);
    highp vec3 param_3 = color * global.BOOST;
    FragColor = vec4(invgamma(param_3), 1.0);
}

