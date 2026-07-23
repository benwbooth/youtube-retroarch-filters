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

in highp vec2 loc;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp vec4 t1;

highp vec3 three_point(highp vec2 fp, highp vec3 A, highp vec3 B, highp vec3 C)
{
    return (A + ((B - A) * fp.x)) + ((C - A) * fp.y);
}

void main()
{
    highp vec2 tc = floor(loc) + vec2(0.5);
    highp vec2 fp = loc - tc;
    tc /= params.SourceSize.xy;
    highp vec2 dx = vec2(sign(fp.x), 0.0) / params.SourceSize.xy;
    highp vec2 dy = vec2(0.0, sign(fp.y)) / params.SourceSize.xy;
    highp vec3 E = texture(Source, tc).xyz;
    highp vec3 F = texture(Source, tc + dx).xyz;
    highp vec3 H = texture(Source, tc + dy).xyz;
    highp vec3 I = texture(Source, (tc + dx) + dy).xyz;
    highp vec2 param = fp;
    highp vec3 param_1 = E;
    highp vec3 param_2 = F;
    highp vec3 param_3 = H;
    highp vec2 param_4 = vec2(1.0) - fp;
    highp vec3 param_5 = I;
    highp vec3 param_6 = H;
    highp vec3 param_7 = F;
    highp vec3 res = mix(three_point(param, param_1, param_2, param_3), three_point(param_4, param_5, param_6, param_7), vec3(step(1.0, fp.x + fp.y)));
    FragColor = vec4(res, 1.0);
}

