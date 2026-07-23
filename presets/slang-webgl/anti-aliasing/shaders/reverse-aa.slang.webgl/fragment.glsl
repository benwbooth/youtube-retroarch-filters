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
    highp vec4 OutputSize;
    highp float REVERSEAA_SHARPNESS;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 res2x(highp vec3 pre2, highp vec3 pre1, highp vec3 px, highp vec3 pos1, highp vec3 pos2)
{
    highp mat4x3 pre = mat4x3(vec3(pre2), vec3(pre1), vec3(px), vec3(pos1));
    highp mat4x3 pos = mat4x3(vec3(pre1), vec3(px), vec3(pos1), vec3(pos2));
    highp mat4x3 df = mat4x3(pos[0] - pre[0], pos[1] - pre[1], pos[2] - pre[2], pos[3] - pre[3]);
    highp vec3 m = vec3(0.5) - abs(px - vec3(0.5));
    m = min(m, min(abs(df[1]), abs(df[2]))) * params.REVERSEAA_SHARPNESS;
    highp vec3 t = (((df[1] + df[2]) * 7.0) - ((df[0] + df[3]) * 3.0)) / vec3(16.0);
    t = clamp(t, -m, m);
    return t;
}

void main()
{
    highp vec2 pos = fract(vTexCoord * params.SourceSize.xy) - vec2(0.5);
    highp vec2 coord = vTexCoord - (pos * params.SourceSize.zw);
    highp vec3 E = texture(Source, coord + (params.SourceSize.zw * vec2(0.0))).xyz;
    highp vec3 param = texture(Source, coord + (params.SourceSize.zw * vec2(-2.0, 0.0))).xyz;
    highp vec3 param_1 = texture(Source, coord + (params.SourceSize.zw * vec2(-1.0, 0.0))).xyz;
    highp vec3 param_2 = E;
    highp vec3 param_3 = texture(Source, coord + (params.SourceSize.zw * vec2(1.0, 0.0))).xyz;
    highp vec3 param_4 = texture(Source, coord + (params.SourceSize.zw * vec2(2.0, 0.0))).xyz;
    highp vec3 _tx = res2x(param, param_1, param_2, param_3, param_4) * pos.x;
    highp vec3 param_5 = texture(Source, coord + (params.SourceSize.zw * vec2(0.0, -2.0))).xyz;
    highp vec3 param_6 = texture(Source, coord + (params.SourceSize.zw * vec2(0.0, -1.0))).xyz;
    highp vec3 param_7 = E;
    highp vec3 param_8 = texture(Source, coord + (params.SourceSize.zw * vec2(0.0, 1.0))).xyz;
    highp vec3 param_9 = texture(Source, coord + (params.SourceSize.zw * vec2(0.0, 2.0))).xyz;
    highp vec3 _ty = res2x(param_5, param_6, param_7, param_8, param_9) * pos.y;
    highp vec3 res = clamp(E + ((_tx + _ty) * 2.0), vec3(0.0), vec3(1.0));
    FragColor = vec4(res, 1.0);
}

