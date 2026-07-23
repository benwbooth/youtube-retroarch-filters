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
    highp float minimum;
    highp float maximum;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 tc;
in highp vec4 xyp_1_2_3;
in highp vec4 xyp_5_10_15;
in highp vec4 xyp_6_7_8;
in highp vec4 xyp_9_14_9;
in highp vec4 xyp_11_12_13;
in highp vec4 xyp_16_17_18;
in highp vec4 xyp_21_22_23;
layout(location = 0) out highp vec4 FragColor;

highp vec4 get_pixel(highp sampler2D tex, highp vec2 coords, highp float dx, highp float dy)
{
    return texture(tex, coords + vec2(dx, dy));
}

highp float avg_intensity(highp vec4 pix)
{
    return dot(pix.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
}

highp float thresh(highp float thr1, highp float thr2, inout highp float val)
{
    val = (val < thr1) ? 0.0 : val;
    val = (val > thr2) ? 1.0 : val;
    return val;
}

highp float IsEdge(highp sampler2D tex, highp vec2 coords)
{
    highp float dxtex = params.SourceSize.z;
    highp float dytex = params.SourceSize.w;
    int k = -1;
    highp float pix[9];
    for (int i = -1; i < 2; i++)
    {
        for (int j = -1; j < 2; j++)
        {
            k++;
            highp vec2 param = coords;
            highp float param_1 = float(i) * dxtex;
            highp float param_2 = float(j) * dytex;
            highp vec4 param_3 = get_pixel(tex, param, param_1, param_2);
            pix[k] = avg_intensity(param_3);
        }
    }
    highp float delta_lum = (((abs(pix[1] - pix[7]) + abs(pix[5] - pix[3])) + abs(pix[0] - pix[8])) + abs(pix[2] - pix[6])) / 4.0;
    highp float param_4 = params.minimum;
    highp float param_5 = params.maximum;
    highp float param_6 = clamp(delta_lum, 0.0, 1.0);
    highp float _374 = thresh(param_4, param_5, param_6);
    return _374;
}

highp float normpdf(highp float x, highp float sigma)
{
    return (0.3989399969577789306640625 * exp((((-0.5) * x) * x) / (sigma * sigma))) / sigma;
}

highp vec4 Smooth(highp sampler2D tex, highp vec2 tc_1)
{
    int kSize = 3;
    highp vec3 final_colour = vec3(0.0);
    highp float sigma = 7.0;
    highp float Z = 0.0;
    highp float kernel[7];
    for (int j = 0; j <= kSize; j++)
    {
        highp float param = float(j);
        highp float param_1 = sigma;
        highp float _1135 = normpdf(param, param_1);
        kernel[kSize - j] = _1135;
        kernel[kSize + j] = _1135;
    }
    for (int j_1 = 0; j_1 < 7; j_1++)
    {
        Z += kernel[j_1];
    }
    int _1157 = -kSize;
    for (int i = _1157; i <= kSize; i++)
    {
        int _1168 = -kSize;
        for (int j_2 = _1168; j_2 <= kSize; j_2++)
        {
            final_colour += (texture(Source, ((tc_1 * params.OutputSize.xy) + vec2(float(i), float(j_2))) / params.OutputSize.xy).xyz * (kernel[kSize + j_2] * kernel[kSize + i]));
        }
    }
    return vec4(final_colour / vec3(Z * Z), 1.0);
}

highp vec4 lum_to(highp vec3 v0, highp vec3 v1, highp vec3 v2, highp vec3 v3)
{
    return vec4(dot(vec3(0.20999999344348907470703125, 0.7200000286102294921875, 0.070000000298023223876953125), v0), dot(vec3(0.20999999344348907470703125, 0.7200000286102294921875, 0.070000000298023223876953125), v1), dot(vec3(0.20999999344348907470703125, 0.7200000286102294921875, 0.070000000298023223876953125), v2), dot(vec3(0.20999999344348907470703125, 0.7200000286102294921875, 0.070000000298023223876953125), v3));
}

highp vec4 lum_df(highp vec4 A, highp vec4 B)
{
    return abs(A - B);
}

highp vec4 lum_wd(highp vec4 a, highp vec4 b, highp vec4 c, highp vec4 d, highp vec4 e, highp vec4 f, highp vec4 g, highp vec4 h)
{
    highp vec4 param = a;
    highp vec4 param_1 = b;
    highp vec4 param_2 = a;
    highp vec4 param_3 = c;
    highp vec4 param_4 = d;
    highp vec4 param_5 = e;
    highp vec4 param_6 = d;
    highp vec4 param_7 = f;
    highp vec4 param_8 = g;
    highp vec4 param_9 = h;
    return (((lum_df(param, param_1) + lum_df(param_2, param_3)) + lum_df(param_4, param_5)) + lum_df(param_6, param_7)) + (lum_df(param_8, param_9) * 4.0);
}

bvec4 _and_(bvec4 A, bvec4 B)
{
    return bvec4(A.x && B.x, A.y && B.y, A.z && B.z, A.w && B.w);
}

bvec4 lum_eq(highp vec4 A, highp vec4 B)
{
    highp vec4 param = A;
    highp vec4 param_1 = B;
    return lessThan(lum_df(param, param_1), vec4(0.319999992847442626953125));
}

bvec4 _or_(bvec4 A, bvec4 B)
{
    return bvec4(A.x || B.x, A.y || B.y, A.z || B.z, A.w || B.w);
}

highp float c_df(highp vec3 c1, highp vec3 c2)
{
    highp vec3 df = abs(c1 - c2);
    return (df.x + df.y) + df.z;
}

highp vec4 Sharp(highp sampler2D tex, highp vec2 tc_1, highp vec4 xyp_1_2_3_1, highp vec4 xyp_5_10_15_1, highp vec4 xyp_6_7_8_1, highp vec4 xyp_9_14_9_1, highp vec4 xyp_11_12_13_1, highp vec4 xyp_16_17_18_1, highp vec4 xyp_21_22_23_1)
{
    highp vec3 P1 = texture(Source, xyp_1_2_3_1.xw).xyz;
    highp vec3 P2 = texture(Source, xyp_1_2_3_1.yw).xyz;
    highp vec3 P3 = texture(Source, xyp_1_2_3_1.zw).xyz;
    highp vec3 P6 = texture(Source, xyp_6_7_8_1.xw).xyz;
    highp vec3 P7 = texture(Source, xyp_6_7_8_1.yw).xyz;
    highp vec3 P8 = texture(Source, xyp_6_7_8_1.zw).xyz;
    highp vec3 P11 = texture(Source, xyp_11_12_13_1.xw).xyz;
    highp vec3 P12 = texture(Source, xyp_11_12_13_1.yw).xyz;
    highp vec3 P13 = texture(Source, xyp_11_12_13_1.zw).xyz;
    highp vec3 P16 = texture(Source, xyp_16_17_18_1.xw).xyz;
    highp vec3 P17 = texture(Source, xyp_16_17_18_1.yw).xyz;
    highp vec3 P18 = texture(Source, xyp_16_17_18_1.zw).xyz;
    highp vec3 P21 = texture(Source, xyp_21_22_23_1.xw).xyz;
    highp vec3 P22 = texture(Source, xyp_21_22_23_1.yw).xyz;
    highp vec3 P23 = texture(Source, xyp_21_22_23_1.zw).xyz;
    highp vec3 P5 = texture(Source, xyp_5_10_15_1.xy).xyz;
    highp vec3 P10 = texture(Source, xyp_5_10_15_1.xz).xyz;
    highp vec3 P15 = texture(Source, xyp_5_10_15_1.xw).xyz;
    highp vec3 P9 = texture(Source, xyp_9_14_9_1.xy).xyz;
    highp vec3 P14 = texture(Source, xyp_9_14_9_1.xz).xyz;
    highp vec3 P19 = texture(Source, xyp_9_14_9_1.xw).xyz;
    highp vec3 param = P7;
    highp vec3 param_1 = P11;
    highp vec3 param_2 = P17;
    highp vec3 param_3 = P13;
    highp vec4 p7 = lum_to(param, param_1, param_2, param_3);
    highp vec3 param_4 = P8;
    highp vec3 param_5 = P6;
    highp vec3 param_6 = P16;
    highp vec3 param_7 = P18;
    highp vec4 p8 = lum_to(param_4, param_5, param_6, param_7);
    highp vec4 p11 = p7.yzwx;
    highp vec3 param_8 = P12;
    highp vec3 param_9 = P12;
    highp vec3 param_10 = P12;
    highp vec3 param_11 = P12;
    highp vec4 p12 = lum_to(param_8, param_9, param_10, param_11);
    highp vec4 p13 = p7.wxyz;
    highp vec3 param_12 = P14;
    highp vec3 param_13 = P2;
    highp vec3 param_14 = P10;
    highp vec3 param_15 = P22;
    highp vec4 p14 = lum_to(param_12, param_13, param_14, param_15);
    highp vec4 p16 = p8.zwxy;
    highp vec4 p17 = p7.zwxy;
    highp vec4 p18 = p8.wxyz;
    highp vec3 param_16 = P19;
    highp vec3 param_17 = P3;
    highp vec3 param_18 = P5;
    highp vec3 param_19 = P21;
    highp vec4 p19 = lum_to(param_16, param_17, param_18, param_19);
    highp vec4 p22 = p14.wxyz;
    highp vec3 param_20 = P23;
    highp vec3 param_21 = P9;
    highp vec3 param_22 = P1;
    highp vec3 param_23 = P15;
    highp vec4 p23 = lum_to(param_20, param_21, param_22, param_23);
    highp vec2 fp = fract(tc_1 * params.SourceSize.xy);
    highp vec4 ma45 = smoothstep(vec4(1.10000002384185791015625, 0.100000001490116119384765625, -0.89999997615814208984375, 0.100000001490116119384765625), vec4(1.89999997615814208984375, 0.89999997615814208984375, -0.100000001490116119384765625, 0.89999997615814208984375), (vec4(1.0, -1.0, -1.0, 1.0) * fp.y) + (vec4(1.0, 1.0, -1.0, -1.0) * fp.x));
    highp vec4 ma30 = smoothstep(vec4(0.800000011920928955078125, 0.60000002384185791015625, -0.699999988079071044921875, -0.4000000059604644775390625), vec4(1.2000000476837158203125, 1.39999997615814208984375, -0.300000011920928955078125, 0.4000000059604644775390625), (vec4(1.0, -1.0, -1.0, 1.0) * fp.y) + (vec4(0.5, 2.0, -0.5, -2.0) * fp.x));
    highp vec4 ma60 = smoothstep(vec4(1.60000002384185791015625, -0.20000000298023223876953125, -1.39999997615814208984375, 0.300000011920928955078125), vec4(2.400000095367431640625, 0.20000000298023223876953125, -0.60000002384185791015625, 0.699999988079071044921875), (vec4(1.0, -1.0, -1.0, 1.0) * fp.y) + (vec4(2.0, 0.5, -2.0, -0.5) * fp.x));
    highp vec4 marn = smoothstep(vec4(1.2999999523162841796875, 0.300000011920928955078125, -0.699999988079071044921875, 0.300000011920928955078125), vec4(2.099999904632568359375, 1.10000002384185791015625, 0.100000001490116119384765625, 1.10000002384185791015625), (vec4(1.0, -1.0, -1.0, 1.0) * fp.y) + (vec4(1.0, 1.0, -1.0, -1.0) * fp.x));
    highp vec4 param_24 = p12;
    highp vec4 param_25 = p8;
    highp vec4 param_26 = p16;
    highp vec4 param_27 = p18;
    highp vec4 param_28 = p22;
    highp vec4 param_29 = p14;
    highp vec4 param_30 = p17;
    highp vec4 param_31 = p13;
    highp vec4 e45 = lum_wd(param_24, param_25, param_26, param_27, param_28, param_29, param_30, param_31);
    highp vec4 param_32 = p17;
    highp vec4 param_33 = p11;
    highp vec4 param_34 = p23;
    highp vec4 param_35 = p13;
    highp vec4 param_36 = p7;
    highp vec4 param_37 = p19;
    highp vec4 param_38 = p12;
    highp vec4 param_39 = p18;
    highp vec4 econt = lum_wd(param_32, param_33, param_34, param_35, param_36, param_37, param_38, param_39);
    highp vec4 param_40 = p13;
    highp vec4 param_41 = p16;
    highp vec4 e30 = lum_df(param_40, param_41);
    highp vec4 param_42 = p8;
    highp vec4 param_43 = p17;
    highp vec4 e60 = lum_df(param_42, param_43);
    bvec4 param_44 = notEqual(p12, p13);
    bvec4 param_45 = notEqual(p12, p17);
    bvec4 r45_1 = _and_(param_44, param_45);
    highp vec4 param_46 = p13;
    highp vec4 param_47 = p7;
    highp vec4 param_48 = p13;
    highp vec4 param_49 = p8;
    bvec4 param_50 = not(lum_eq(param_46, param_47));
    bvec4 param_51 = not(lum_eq(param_48, param_49));
    bvec4 r45_2 = _and_(param_50, param_51);
    highp vec4 param_52 = p17;
    highp vec4 param_53 = p11;
    highp vec4 param_54 = p17;
    highp vec4 param_55 = p16;
    bvec4 param_56 = not(lum_eq(param_52, param_53));
    bvec4 param_57 = not(lum_eq(param_54, param_55));
    bvec4 r45_3 = _and_(param_56, param_57);
    highp vec4 param_58 = p13;
    highp vec4 param_59 = p14;
    highp vec4 param_60 = p13;
    highp vec4 param_61 = p19;
    bvec4 param_62 = not(lum_eq(param_58, param_59));
    bvec4 param_63 = not(lum_eq(param_60, param_61));
    bvec4 r45_4_1 = _and_(param_62, param_63);
    highp vec4 param_64 = p17;
    highp vec4 param_65 = p22;
    highp vec4 param_66 = p17;
    highp vec4 param_67 = p23;
    bvec4 param_68 = not(lum_eq(param_64, param_65));
    bvec4 param_69 = not(lum_eq(param_66, param_67));
    bvec4 r45_4_2 = _and_(param_68, param_69);
    highp vec4 param_70 = p12;
    highp vec4 param_71 = p18;
    bvec4 param_72 = r45_4_1;
    bvec4 param_73 = r45_4_2;
    bvec4 param_74 = lum_eq(param_70, param_71);
    bvec4 param_75 = _or_(param_72, param_73);
    bvec4 r45_4 = _and_(param_74, param_75);
    highp vec4 param_76 = p12;
    highp vec4 param_77 = p16;
    highp vec4 param_78 = p12;
    highp vec4 param_79 = p8;
    bvec4 param_80 = lum_eq(param_76, param_77);
    bvec4 param_81 = lum_eq(param_78, param_79);
    bvec4 r45_5 = _or_(param_80, param_81);
    bvec4 param_82 = r45_2;
    bvec4 param_83 = r45_3;
    bvec4 param_84 = _or_(param_82, param_83);
    bvec4 param_85 = r45_4;
    bvec4 param_86 = _or_(param_84, param_85);
    bvec4 param_87 = r45_5;
    bvec4 param_88 = r45_1;
    bvec4 param_89 = _or_(param_86, param_87);
    bvec4 r45 = _and_(param_88, param_89);
    bvec4 param_90 = notEqual(p12, p16);
    bvec4 param_91 = notEqual(p11, p16);
    bvec4 r30 = _and_(param_90, param_91);
    bvec4 param_92 = notEqual(p12, p8);
    bvec4 param_93 = notEqual(p7, p8);
    bvec4 r60 = _and_(param_92, param_93);
    bvec4 param_94 = lessThan(e45, econt);
    bvec4 param_95 = r45;
    bvec4 edr45 = _and_(param_94, param_95);
    bvec4 edrrn = lessThanEqual(e45, econt);
    bvec4 param_96 = lessThanEqual(e30 * 2.0, e60);
    bvec4 param_97 = r30;
    bvec4 edr30 = _and_(param_96, param_97);
    bvec4 param_98 = lessThanEqual(e60 * 2.0, e30);
    bvec4 param_99 = r60;
    bvec4 edr60 = _and_(param_98, param_99);
    bvec4 param_100 = not(edr30);
    bvec4 param_101 = not(edr60);
    bvec4 param_102 = _and_(param_100, param_101);
    bvec4 param_103 = edr45;
    highp vec4 final45 = vec4(_and_(param_102, param_103));
    bvec4 param_104 = edr45;
    bvec4 param_105 = not(edr60);
    bvec4 param_106 = _and_(param_104, param_105);
    bvec4 param_107 = edr30;
    highp vec4 final30 = vec4(_and_(param_106, param_107));
    bvec4 param_108 = edr45;
    bvec4 param_109 = not(edr30);
    bvec4 param_110 = _and_(param_108, param_109);
    bvec4 param_111 = edr60;
    highp vec4 final60 = vec4(_and_(param_110, param_111));
    bvec4 param_112 = edr60;
    bvec4 param_113 = edr30;
    bvec4 param_114 = _and_(param_112, param_113);
    bvec4 param_115 = edr45;
    highp vec4 final36 = vec4(_and_(param_114, param_115));
    bvec4 param_116 = not(edr45);
    bvec4 param_117 = edrrn;
    highp vec4 finalrn = vec4(_and_(param_116, param_117));
    highp vec4 param_118 = p12;
    highp vec4 param_119 = p17;
    highp vec4 param_120 = p12;
    highp vec4 param_121 = p13;
    highp vec4 px = step(lum_df(param_118, param_119), lum_df(param_120, param_121));
    highp vec4 mac = ((((final36 * max(ma30, ma60)) + (final30 * ma30)) + (final60 * ma60)) + (final45 * ma45)) + (finalrn * marn);
    highp vec3 res1 = P12;
    res1 = mix(res1, mix(P13, P17, vec3(px.x)), vec3(mac.x));
    res1 = mix(res1, mix(P7, P13, vec3(px.y)), vec3(mac.y));
    res1 = mix(res1, mix(P11, P7, vec3(px.z)), vec3(mac.z));
    res1 = mix(res1, mix(P17, P11, vec3(px.w)), vec3(mac.w));
    highp vec3 res2 = P12;
    res2 = mix(res2, mix(P17, P11, vec3(px.w)), vec3(mac.w));
    res2 = mix(res2, mix(P11, P7, vec3(px.z)), vec3(mac.z));
    res2 = mix(res2, mix(P7, P13, vec3(px.y)), vec3(mac.y));
    res2 = mix(res2, mix(P13, P17, vec3(px.x)), vec3(mac.x));
    highp vec3 param_122 = P12;
    highp vec3 param_123 = res1;
    highp vec3 param_124 = P12;
    highp vec3 param_125 = res2;
    return vec4(mix(res1, res2, vec3(step(c_df(param_122, param_123), c_df(param_124, param_125)))), 1.0);
}

void main()
{
    highp vec2 param = tc;
    highp float test = IsEdge(Source, param);
    highp vec4 hybrid = vec4(0.0);
    highp vec4 _1234;
    if (test < 0.5)
    {
        highp vec2 param_1 = tc;
        _1234 = Smooth(Source, param_1);
    }
    else
    {
        highp vec2 param_2 = tc;
        highp vec4 param_3 = xyp_1_2_3;
        highp vec4 param_4 = xyp_5_10_15;
        highp vec4 param_5 = xyp_6_7_8;
        highp vec4 param_6 = xyp_9_14_9;
        highp vec4 param_7 = xyp_11_12_13;
        highp vec4 param_8 = xyp_16_17_18;
        highp vec4 param_9 = xyp_21_22_23;
        _1234 = Sharp(Source, param_2, param_3, param_4, param_5, param_6, param_7, param_8, param_9);
    }
    hybrid = _1234;
    FragColor = hybrid;
}

