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
    highp float J2B_WA_BILATERAL;
    highp float J2B_WB_BILATERAL;
    highp float J2B_AR_STR;
    highp float J2B_STR;
};

uniform Push params;

uniform highp sampler2D XbrSource;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float d(highp vec2 pt1, highp vec2 pt2)
{
    highp vec2 v = pt2 - pt1;
    return sqrt(dot(v, v)) + 9.9999997473787516355514526367188e-06;
}

highp vec4 resampler(highp vec4 x)
{
    return (sin(x * (params.J2B_WA_BILATERAL * 3.1415927410125732421875)) * sin(x * (params.J2B_WB_BILATERAL * 3.1415927410125732421875))) / (x * x);
}

highp float luma(highp vec3 color)
{
    return dot(color, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
}

highp float sinc(highp float x)
{
    return sin(3.1415927410125732421875 * x) / (3.1415927410125732421875 * x);
}

highp float lanczos(highp float x, highp float a)
{
    highp float param = x;
    highp float param_1 = x / a;
    return sinc(param) * sinc(param_1);
}

highp float I(highp vec3 A, highp vec3 B)
{
    highp vec3 param = abs(A - B);
    highp float param_1 = (luma(param) * params.J2B_STR) + 9.9999997473787516355514526367188e-06;
    highp float param_2 = 2.0;
    return lanczos(param_1, param_2);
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
    highp vec2 pc = vTexCoord * params.OriginalSize.xy;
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
    dx *= params.OriginalSize.zw;
    dy *= params.OriginalSize.zw;
    tc *= params.OriginalSize.zw;
    highp vec3 c00 = texture(XbrSource, (tc - dx) - dy).xyz;
    highp vec3 c10 = texture(XbrSource, tc - dy).xyz;
    highp vec3 c20 = texture(XbrSource, (tc + dx) - dy).xyz;
    highp vec3 c30 = texture(XbrSource, (tc + (dx * 2.0)) - dy).xyz;
    highp vec3 c01 = texture(XbrSource, tc - dx).xyz;
    highp vec3 c11 = texture(XbrSource, tc).xyz;
    highp vec3 c21 = texture(XbrSource, tc + dx).xyz;
    highp vec3 c31 = texture(XbrSource, tc + (dx * 2.0)).xyz;
    highp vec3 c02 = texture(XbrSource, (tc - dx) + dy).xyz;
    highp vec3 c12 = texture(XbrSource, tc + dy).xyz;
    highp vec3 c22 = texture(XbrSource, (tc + dx) + dy).xyz;
    highp vec3 c32 = texture(XbrSource, (tc + (dx * 2.0)) + dy).xyz;
    highp vec3 c03 = texture(XbrSource, (tc - dx) + (dy * 2.0)).xyz;
    highp vec3 c13 = texture(XbrSource, tc + (dy * 2.0)).xyz;
    highp vec3 c23 = texture(XbrSource, (tc + dx) + (dy * 2.0)).xyz;
    highp vec3 c33 = texture(XbrSource, (tc + (dx * 2.0)) + (dy * 2.0)).xyz;
    highp vec3 p00 = texture(Source, vTexCoord).xyz;
    highp vec3 param_36 = p00;
    highp vec3 param_37 = c00;
    highp vec3 param_38 = p00;
    highp vec3 param_39 = c10;
    highp vec3 param_40 = p00;
    highp vec3 param_41 = c20;
    highp vec3 param_42 = p00;
    highp vec3 param_43 = c30;
    highp vec3 param_44 = p00;
    highp vec3 param_45 = c01;
    highp vec3 param_46 = p00;
    highp vec3 param_47 = c11;
    highp vec3 param_48 = p00;
    highp vec3 param_49 = c21;
    highp vec3 param_50 = p00;
    highp vec3 param_51 = c31;
    highp vec3 param_52 = p00;
    highp vec3 param_53 = c02;
    highp vec3 param_54 = p00;
    highp vec3 param_55 = c12;
    highp vec3 param_56 = p00;
    highp vec3 param_57 = c22;
    highp vec3 param_58 = p00;
    highp vec3 param_59 = c32;
    highp vec3 param_60 = p00;
    highp vec3 param_61 = c03;
    highp vec3 param_62 = p00;
    highp vec3 param_63 = c13;
    highp vec3 param_64 = p00;
    highp vec3 param_65 = c23;
    highp vec3 param_66 = p00;
    highp vec3 param_67 = c33;
    highp mat4 I_weights = mat4(vec4(vec4(I(param_36, param_37), I(param_38, param_39), I(param_40, param_41), I(param_42, param_43))), vec4(vec4(I(param_44, param_45), I(param_46, param_47), I(param_48, param_49), I(param_50, param_51))), vec4(vec4(I(param_52, param_53), I(param_54, param_55), I(param_56, param_57), I(param_58, param_59))), vec4(vec4(I(param_60, param_61), I(param_62, param_63), I(param_64, param_65), I(param_66, param_67))));
    weights = mat4(weights[0] * I_weights[0], weights[1] * I_weights[1], weights[2] * I_weights[2], weights[3] * I_weights[3]);
    highp vec3 color = mat4x3(vec3(c00), vec3(c10), vec3(c20), vec3(c30)) * weights[0];
    color += (mat4x3(vec3(c01), vec3(c11), vec3(c21), vec3(c31)) * weights[1]);
    color += (mat4x3(vec3(c02), vec3(c12), vec3(c22), vec3(c32)) * weights[2]);
    color += (mat4x3(vec3(c03), vec3(c13), vec3(c23), vec3(c33)) * weights[3]);
    color /= vec3(dot(weights * vec4(1.0), vec4(1.0)));
    highp vec3 param_68 = c11;
    highp vec3 param_69 = c21;
    highp vec3 param_70 = c12;
    highp vec3 param_71 = c22;
    highp vec3 min_sample = min4(param_68, param_69, param_70, param_71);
    highp vec3 param_72 = c11;
    highp vec3 param_73 = c21;
    highp vec3 param_74 = c12;
    highp vec3 param_75 = c22;
    highp vec3 max_sample = max4(param_72, param_73, param_74, param_75);
    highp vec3 aux = color;
    color = clamp(color, min_sample, max_sample);
    color = mix(aux, color, vec3(params.J2B_AR_STR));
    FragColor = vec4(color, 1.0);
}

