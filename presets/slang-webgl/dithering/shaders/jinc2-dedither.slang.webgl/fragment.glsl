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
    highp float JINC_SHARP;
};

uniform Push params;

uniform highp sampler2D Source;

in highp float wa;
in highp float wb;
in highp vec2 pc;
in highp vec2 vTexCoord;
in highp float JINC2_AR_STRENGTH;
layout(location = 0) out highp vec4 FragColor;

highp float d(highp vec2 pt1, highp vec2 pt2)
{
    highp vec2 v = pt2 - pt1;
    return sqrt(dot(v, v));
}

highp vec4 resampler(highp vec4 x)
{
    highp float _72;
    if (x.x == 0.0)
    {
        _72 = wa * wb;
    }
    else
    {
        _72 = (sin(x.x * wa) * sin(x.x * wb)) / (x.x * x.x);
    }
    highp vec4 res;
    res.x = _72;
    highp float _105;
    if (x.y == 0.0)
    {
        _105 = wa * wb;
    }
    else
    {
        _105 = (sin(x.y * wa) * sin(x.y * wb)) / (x.y * x.y);
    }
    res.y = _105;
    highp float _135;
    if (x.z == 0.0)
    {
        _135 = wa * wb;
    }
    else
    {
        _135 = (sin(x.z * wa) * sin(x.z * wb)) / (x.z * x.z);
    }
    res.z = _135;
    highp float _165;
    if (x.w == 0.0)
    {
        _165 = wa * wb;
    }
    else
    {
        _165 = (sin(x.w * wa) * sin(x.w * wb)) / (x.w * x.w);
    }
    res.w = _165;
    return res;
}

highp vec3 min4(highp vec3 a, highp vec3 b, highp vec3 c, highp vec3 d_1)
{
    return min(a, min(b, min(c, d_1)));
}

highp vec3 max4(highp vec3 a, highp vec3 b, highp vec3 c, highp vec3 d_1)
{
    return max(a, max(b, max(c, d_1)));
}

void main()
{
    highp vec2 dx = vec2(1.0, 0.0);
    highp vec2 dy = vec2(0.0, 1.0);
    highp vec2 tc = floor(pc - vec2(0.5)) + vec2(0.5);
    highp vec2 param = pc;
    highp vec2 param_1 = (tc - dx) - dy;
    highp vec2 param_2 = pc;
    highp vec2 param_3 = tc - dy;
    highp vec2 param_4 = pc;
    highp vec2 param_5 = (tc + dx) - dy;
    highp vec2 param_6 = pc;
    highp vec2 param_7 = (tc + (dx * 2.0)) - dy;
    highp vec4 param_8 = vec4(d(param, param_1), d(param_2, param_3), d(param_4, param_5), d(param_6, param_7));
    highp vec4 weights[4];
    weights[0] = resampler(param_8);
    highp vec2 param_9 = pc;
    highp vec2 param_10 = tc - dx;
    highp vec2 param_11 = pc;
    highp vec2 param_12 = tc;
    highp vec2 param_13 = pc;
    highp vec2 param_14 = tc + dx;
    highp vec2 param_15 = pc;
    highp vec2 param_16 = tc + (dx * 2.0);
    highp vec4 param_17 = vec4(d(param_9, param_10), d(param_11, param_12), d(param_13, param_14), d(param_15, param_16));
    weights[1] = resampler(param_17);
    highp vec2 param_18 = pc;
    highp vec2 param_19 = (tc - dx) + dy;
    highp vec2 param_20 = pc;
    highp vec2 param_21 = tc + dy;
    highp vec2 param_22 = pc;
    highp vec2 param_23 = (tc + dx) + dy;
    highp vec2 param_24 = pc;
    highp vec2 param_25 = (tc + (dx * 2.0)) + dy;
    highp vec4 param_26 = vec4(d(param_18, param_19), d(param_20, param_21), d(param_22, param_23), d(param_24, param_25));
    weights[2] = resampler(param_26);
    highp vec2 param_27 = pc;
    highp vec2 param_28 = (tc - dx) + (dy * 2.0);
    highp vec2 param_29 = pc;
    highp vec2 param_30 = tc + (dy * 2.0);
    highp vec2 param_31 = pc;
    highp vec2 param_32 = (tc + dx) + (dy * 2.0);
    highp vec2 param_33 = pc;
    highp vec2 param_34 = (tc + (dx * 2.0)) + (dy * 2.0);
    highp vec4 param_35 = vec4(d(param_27, param_28), d(param_29, param_30), d(param_31, param_32), d(param_33, param_34));
    weights[3] = resampler(param_35);
    dx *= params.SourceSize.zw;
    dy *= params.SourceSize.zw;
    tc *= params.SourceSize.zw;
    highp vec3 c00 = texture(Source, (tc - dx) - dy).xyz;
    highp vec3 c10 = texture(Source, tc - dy).xyz;
    highp vec3 c20 = texture(Source, (tc + dx) - dy).xyz;
    highp vec3 c30 = texture(Source, (tc + (dx * 2.0)) - dy).xyz;
    highp vec3 c01 = texture(Source, tc - dx).xyz;
    highp vec3 c11 = texture(Source, tc).xyz;
    highp vec3 c21 = texture(Source, tc + dx).xyz;
    highp vec3 c31 = texture(Source, tc + (dx * 2.0)).xyz;
    highp vec3 c02 = texture(Source, (tc - dx) + dy).xyz;
    highp vec3 c12 = texture(Source, tc + dy).xyz;
    highp vec3 c22 = texture(Source, (tc + dx) + dy).xyz;
    highp vec3 c32 = texture(Source, (tc + (dx * 2.0)) + dy).xyz;
    highp vec3 c03 = texture(Source, (tc - dx) + (dy * 2.0)).xyz;
    highp vec3 c13 = texture(Source, tc + (dy * 2.0)).xyz;
    highp vec3 c23 = texture(Source, (tc + dx) + (dy * 2.0)).xyz;
    highp vec3 c33 = texture(Source, (tc + (dx * 2.0)) + (dy * 2.0)).xyz;
    highp vec3 color = texture(Source, vTexCoord).xyz;
    highp vec3 param_36 = c11;
    highp vec3 param_37 = c21;
    highp vec3 param_38 = c12;
    highp vec3 param_39 = c22;
    highp vec3 min_sample = min4(param_36, param_37, param_38, param_39);
    highp vec3 param_40 = c11;
    highp vec3 param_41 = c21;
    highp vec3 param_42 = c12;
    highp vec3 param_43 = c22;
    highp vec3 max_sample = max4(param_40, param_41, param_42, param_43);
    color = vec3(dot(weights[0], vec4(c00.x, c10.x, c20.x, c30.x)), dot(weights[0], vec4(c00.y, c10.y, c20.y, c30.y)), dot(weights[0], vec4(c00.z, c10.z, c20.z, c30.z)));
    color += vec3(dot(weights[1], vec4(c01.x, c11.x, c21.x, c31.x)), dot(weights[1], vec4(c01.y, c11.y, c21.y, c31.y)), dot(weights[1], vec4(c01.z, c11.z, c21.z, c31.z)));
    color += vec3(dot(weights[2], vec4(c02.x, c12.x, c22.x, c32.x)), dot(weights[2], vec4(c02.y, c12.y, c22.y, c32.y)), dot(weights[2], vec4(c02.z, c12.z, c22.z, c32.z)));
    color += vec3(dot(weights[3], vec4(c03.x, c13.x, c23.x, c33.x)), dot(weights[3], vec4(c03.y, c13.y, c23.y, c33.y)), dot(weights[3], vec4(c03.z, c13.z, c23.z, c33.z)));
    color /= vec3(((dot(weights[0], vec4(1.0)) + dot(weights[1], vec4(1.0))) + dot(weights[2], vec4(1.0))) + dot(weights[3], vec4(1.0)));
    highp vec3 aux = color;
    color = clamp(color, min_sample, max_sample);
    color = mix(aux, color, vec3(JINC2_AR_STRENGTH));
    FragColor.x = color.x;
    FragColor.y = color.y;
    FragColor.z = color.z;
}

