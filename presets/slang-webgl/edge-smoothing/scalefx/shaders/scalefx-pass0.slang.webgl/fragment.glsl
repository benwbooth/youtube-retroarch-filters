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
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float dist(highp vec3 A, highp vec3 B)
{
    highp float r = 0.5 * (A.x + B.x);
    highp vec3 d = A - B;
    highp vec3 c = vec3(2.0 + r, 4.0, 3.0 - r);
    return sqrt(dot(c * d, d)) / 3.0;
}

void main()
{
    highp vec3 A = textureOffset(Source, vTexCoord, ivec2(-1)).xyz;
    highp vec3 B = textureOffset(Source, vTexCoord, ivec2(0, -1)).xyz;
    highp vec3 C = textureOffset(Source, vTexCoord, ivec2(1, -1)).xyz;
    highp vec3 E = textureOffset(Source, vTexCoord, ivec2(0)).xyz;
    highp vec3 F = textureOffset(Source, vTexCoord, ivec2(1, 0)).xyz;
    highp vec3 param = E;
    highp vec3 param_1 = A;
    highp vec3 param_2 = E;
    highp vec3 param_3 = B;
    highp vec3 param_4 = E;
    highp vec3 param_5 = C;
    highp vec3 param_6 = E;
    highp vec3 param_7 = F;
    FragColor = vec4(dist(param, param_1), dist(param_2, param_3), dist(param_4, param_5), dist(param_6, param_7));
}

