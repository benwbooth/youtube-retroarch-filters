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
    highp float JINC2_WINDOW_SINC;
    highp float JINC2_SINC;
    highp float JINC2_AR_STRENGTH;
    highp float DDT_THRESHOLD;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float d(highp vec2 pt1, highp vec2 pt2)
{
    highp vec2 v = pt2 - pt1;
    return sqrt(dot(v, v));
}

highp vec4 resampler(highp vec4 x)
{
    highp float _84;
    if (x.x == 0.0)
    {
        _84 = (params.JINC2_WINDOW_SINC * 3.1415927410125732421875) * (params.JINC2_SINC * 3.1415927410125732421875);
    }
    else
    {
        _84 = (sin(x.x * (params.JINC2_WINDOW_SINC * 3.1415927410125732421875)) * sin(x.x * (params.JINC2_SINC * 3.1415927410125732421875))) / (x.x * x.x);
    }
    highp vec4 res;
    res.x = _84;
    highp float _130;
    if (x.y == 0.0)
    {
        _130 = (params.JINC2_WINDOW_SINC * 3.1415927410125732421875) * (params.JINC2_SINC * 3.1415927410125732421875);
    }
    else
    {
        _130 = (sin(x.y * (params.JINC2_WINDOW_SINC * 3.1415927410125732421875)) * sin(x.y * (params.JINC2_SINC * 3.1415927410125732421875))) / (x.y * x.y);
    }
    res.y = _130;
    highp float _168;
    if (x.z == 0.0)
    {
        _168 = (params.JINC2_WINDOW_SINC * 3.1415927410125732421875) * (params.JINC2_SINC * 3.1415927410125732421875);
    }
    else
    {
        _168 = (sin(x.z * (params.JINC2_WINDOW_SINC * 3.1415927410125732421875)) * sin(x.z * (params.JINC2_SINC * 3.1415927410125732421875))) / (x.z * x.z);
    }
    res.z = _168;
    highp float _206;
    if (x.w == 0.0)
    {
        _206 = (params.JINC2_WINDOW_SINC * 3.1415927410125732421875) * (params.JINC2_SINC * 3.1415927410125732421875);
    }
    else
    {
        _206 = (sin(x.w * (params.JINC2_WINDOW_SINC * 3.1415927410125732421875)) * sin(x.w * (params.JINC2_SINC * 3.1415927410125732421875))) / (x.w * x.w);
    }
    res.w = _206;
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

highp float luma(highp vec3 color)
{
    return dot(color, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
}

void main()
{
    highp vec2 dx = vec2(1.0, 0.0);
    highp vec2 dy = vec2(0.0, 1.0);
    highp vec2 pc = vTexCoord * params.SourceSize.xy;
    highp vec2 tc = floor(pc - vec2(0.5)) + vec2(0.5);
    highp vec2 pos = fract(pc - vec2(0.5));
    highp vec2 param = pc;
    highp vec2 param_1 = (tc - dx) - dy;
    highp vec2 param_2 = pc;
    highp vec2 param_3 = tc - dy;
    highp vec2 param_4 = pc;
    highp vec2 param_5 = (tc + dx) - dy;
    highp vec2 param_6 = pc;
    highp vec2 param_7 = (tc + (dx * 2.0)) - dy;
    highp vec4 param_8 = vec4(d(param, param_1), d(param_2, param_3), d(param_4, param_5), d(param_6, param_7));
    highp mat4 weights;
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
    highp vec3 param_44 = c11;
    highp float a = luma(param_44);
    highp vec3 param_45 = c21;
    highp float b = luma(param_45);
    highp vec3 param_46 = c12;
    highp float c = luma(param_46);
    highp vec3 param_47 = c22;
    highp float d_1 = luma(param_47);
    highp vec3 param_48 = c10;
    highp float a1 = luma(param_48);
    highp vec3 param_49 = c20;
    highp float b1 = luma(param_49);
    highp vec3 param_50 = c01;
    highp float a0 = luma(param_50);
    highp vec3 param_51 = c02;
    highp float c0 = luma(param_51);
    highp vec3 param_52 = c31;
    highp float b2 = luma(param_52);
    highp vec3 param_53 = c32;
    highp float d2 = luma(param_53);
    highp vec3 param_54 = c13;
    highp float c3 = luma(param_54);
    highp vec3 param_55 = c23;
    highp float d3 = luma(param_55);
    highp float p = abs(pos.x);
    highp float q = abs(pos.y);
    highp float wd1 = ((2.0 * abs(a - d_1)) + (1.0 * (((abs(b - a1) + abs(b - d2)) + abs(c - a0)) + abs(c - d3)))) + ((-1.0) * (abs(a1 - d2) + abs(a0 - d3)));
    highp float wd2 = ((2.0 * abs(b - c)) + (1.0 * (((abs(a - b1) + abs(a - c0)) + abs(d_1 - b2)) + abs(d_1 - c3)))) + ((-1.0) * (abs(b1 - c0) + abs(b2 - c3)));
    highp float irlv1 = (abs(a - b) + abs(a - c)) + abs(a - d_1);
    if ((((wd1 + (0.100000001490116119384765625 * params.DDT_THRESHOLD)) * params.DDT_THRESHOLD) < wd2) && (irlv1 > 0.0))
    {
        if (q <= p)
        {
            c12 = (c11 + c22) - c21;
            c01 = (c11 + c00) - c10;
            c23 = (c22 + c33) - c32;
            c03 = (c13 + c02) - c12;
        }
        else
        {
            c21 = (c11 + c22) - c12;
            c10 = (c11 + c00) - c01;
            c32 = (c22 + c33) - c23;
            c30 = (c31 + c20) - c21;
        }
    }
    else
    {
        if ((wd1 > ((wd2 + (0.100000001490116119384765625 * params.DDT_THRESHOLD)) * params.DDT_THRESHOLD)) && (irlv1 > 0.0))
        {
            if ((p + q) < 1.0)
            {
                c22 = (c21 + c12) - c11;
                c31 = (c21 + c30) - c20;
                c13 = (c12 + c03) - c02;
                c33 = (c23 + c32) - c22;
            }
            else
            {
                c11 = (c21 + c12) - c22;
                c20 = (c21 + c30) - c31;
                c02 = (c12 + c03) - c13;
                c00 = (c10 + c01) - c11;
            }
        }
    }
    highp vec3 color = mat4x3(vec3(c00), vec3(c10), vec3(c20), vec3(c30)) * weights[0];
    color += (mat4x3(vec3(c01), vec3(c11), vec3(c21), vec3(c31)) * weights[1]);
    color += (mat4x3(vec3(c02), vec3(c12), vec3(c22), vec3(c32)) * weights[2]);
    color += (mat4x3(vec3(c03), vec3(c13), vec3(c23), vec3(c33)) * weights[3]);
    color /= vec3(dot(weights * vec4(1.0), vec4(1.0)));
    highp vec3 aux = color;
    color = clamp(color, min_sample, max_sample);
    color = mix(aux, color, vec3(params.JINC2_AR_STRENGTH));
    FragColor = vec4(color, 1.0);
}

