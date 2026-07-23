#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform UBO global;

uniform highp sampler2D Source;

in highp vec4 t1;
in highp vec4 t2;
in highp vec4 t3;
in highp vec4 t4;
in highp vec4 t5;
in highp vec4 t6;
in highp vec4 t7;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
highp float threshold;
highp float y_weight;
highp float u_weight;
highp float v_weight;
highp mat3 yuv;
highp mat3 yuv_weighted;
highp vec4 bin;
highp vec4 maximo;

bvec4 _and_(bvec4 A, bvec4 B)
{
    return bvec4(A.x && B.x, A.y && B.y, A.z && B.z, A.w && B.w);
}

highp vec4 df(highp vec4 A, highp vec4 B)
{
    return abs(A - B);
}

bvec4 close(highp vec4 A, highp vec4 B)
{
    highp vec4 param = A;
    highp vec4 param_1 = B;
    return lessThan(df(param, param_1), vec4(threshold));
}

bvec4 _or_(bvec4 A, bvec4 B)
{
    return bvec4(A.x || B.x, A.y || B.y, A.z || B.z, A.w || B.w);
}

highp vec4 weighted_distance(highp vec4 a, highp vec4 b, highp vec4 c, highp vec4 d, highp vec4 e, highp vec4 f, highp vec4 g, highp vec4 h)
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
    return (((df(param, param_1) + df(param_2, param_3)) + df(param_4, param_5)) + df(param_6, param_7)) + (df(param_8, param_9) * 4.0);
}

highp vec4 remapTo01(highp vec4 v, highp vec4 high)
{
    return v / high;
}

void main()
{
    threshold = 15.0;
    y_weight = 48.0;
    u_weight = 7.0;
    v_weight = 6.0;
    yuv = mat3(vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(-0.1689999997615814208984375, -0.3310000002384185791015625, 0.499000012874603271484375), vec3(0.499000012874603271484375, -0.4180000126361846923828125, -0.081299997866153717041015625));
    yuv_weighted = mat3(vec3(yuv[0] * y_weight), vec3(yuv[1] * u_weight), vec3(yuv[2] * v_weight));
    bin = vec4(1.0, 2.0, 4.0, 8.0);
    maximo = vec4(255.0);
    highp vec3 A1 = texture(Source, t1.xw).xyz;
    highp vec3 B1 = texture(Source, t1.yw).xyz;
    highp vec3 C1 = texture(Source, t1.zw).xyz;
    highp vec3 A = texture(Source, t2.xw).xyz;
    highp vec3 B = texture(Source, t2.yw).xyz;
    highp vec3 C = texture(Source, t2.zw).xyz;
    highp vec3 D = texture(Source, t3.xw).xyz;
    highp vec3 E = texture(Source, t3.yw).xyz;
    highp vec3 F = texture(Source, t3.zw).xyz;
    highp vec3 G = texture(Source, t4.xw).xyz;
    highp vec3 H = texture(Source, t4.yw).xyz;
    highp vec3 I = texture(Source, t4.zw).xyz;
    highp vec3 G5 = texture(Source, t5.xw).xyz;
    highp vec3 H5 = texture(Source, t5.yw).xyz;
    highp vec3 I5 = texture(Source, t5.zw).xyz;
    highp vec3 A0 = texture(Source, t6.xy).xyz;
    highp vec3 D0 = texture(Source, t6.xz).xyz;
    highp vec3 G0 = texture(Source, t6.xw).xyz;
    highp vec3 C4 = texture(Source, t7.xy).xyz;
    highp vec3 F4 = texture(Source, t7.xz).xyz;
    highp vec3 I4 = texture(Source, t7.xw).xyz;
    highp vec4 bdhf = yuv_weighted[0] * mat4x3(vec3(B), vec3(D), vec3(H), vec3(F));
    highp vec4 cagi = yuv_weighted[0] * mat4x3(vec3(C), vec3(A), vec3(G), vec3(I));
    highp vec4 e = yuv_weighted[0] * mat4x3(E, E, E, E);
    highp vec4 i4 = yuv_weighted[0] * mat4x3(vec3(I4), vec3(C4), vec3(A0), vec3(G0));
    highp vec4 i5 = yuv_weighted[0] * mat4x3(vec3(I5), vec3(C1), vec3(A1), vec3(G5));
    highp vec4 h5x = yuv_weighted[0] * mat4x3(vec3(H5), vec3(F4), vec3(B1), vec3(D0));
    highp vec4 b = bdhf.xzzx;
    highp vec4 d = bdhf.yyww;
    highp vec4 h = bdhf.zxxz;
    highp vec4 f = bdhf.wwyy;
    highp vec4 c = cagi.xwzy;
    highp vec4 a = cagi.yzwx;
    highp vec4 g = cagi.zyxw;
    highp vec4 i = cagi.wxyz;
    highp vec4 f4 = h5x.yyww;
    highp vec4 h5 = h5x.xzzx;
    bvec4 param = notEqual(e, f);
    bvec4 param_1 = notEqual(e, h);
    bvec4 r1 = _and_(param, param_1);
    highp vec4 param_2 = f;
    highp vec4 param_3 = b;
    highp vec4 param_4 = f;
    highp vec4 param_5 = c;
    bvec4 param_6 = not(close(param_2, param_3));
    bvec4 param_7 = not(close(param_4, param_5));
    bvec4 r2 = _and_(param_6, param_7);
    highp vec4 param_8 = h;
    highp vec4 param_9 = d;
    highp vec4 param_10 = h;
    highp vec4 param_11 = g;
    bvec4 param_12 = not(close(param_8, param_9));
    bvec4 param_13 = not(close(param_10, param_11));
    bvec4 r3 = _and_(param_12, param_13);
    highp vec4 param_14 = f;
    highp vec4 param_15 = f4;
    highp vec4 param_16 = f;
    highp vec4 param_17 = i4;
    bvec4 param_18 = not(close(param_14, param_15));
    bvec4 param_19 = not(close(param_16, param_17));
    bvec4 r4 = _and_(param_18, param_19);
    highp vec4 param_20 = h;
    highp vec4 param_21 = h5;
    highp vec4 param_22 = h;
    highp vec4 param_23 = i5;
    bvec4 param_24 = not(close(param_20, param_21));
    bvec4 param_25 = not(close(param_22, param_23));
    bvec4 r5 = _and_(param_24, param_25);
    highp vec4 param_26 = e;
    highp vec4 param_27 = i;
    bvec4 param_28 = r4;
    bvec4 param_29 = r5;
    bvec4 param_30 = close(param_26, param_27);
    bvec4 param_31 = _or_(param_28, param_29);
    bvec4 r6 = _and_(param_30, param_31);
    highp vec4 param_32 = e;
    highp vec4 param_33 = g;
    highp vec4 param_34 = e;
    highp vec4 param_35 = c;
    bvec4 param_36 = close(param_32, param_33);
    bvec4 param_37 = close(param_34, param_35);
    bvec4 r7 = _or_(param_36, param_37);
    bvec4 param_38 = r2;
    bvec4 param_39 = r3;
    bvec4 param_40 = _or_(param_38, param_39);
    bvec4 param_41 = r6;
    bvec4 param_42 = _or_(param_40, param_41);
    bvec4 param_43 = r7;
    bvec4 param_44 = r1;
    bvec4 param_45 = _or_(param_42, param_43);
    bvec4 interp_restriction_lv1 = _and_(param_44, param_45);
    highp vec4 param_46 = e;
    highp vec4 param_47 = c;
    highp vec4 param_48 = g;
    highp vec4 param_49 = i;
    highp vec4 param_50 = h5;
    highp vec4 param_51 = f4;
    highp vec4 param_52 = h;
    highp vec4 param_53 = f;
    highp vec4 param_54 = h;
    highp vec4 param_55 = d;
    highp vec4 param_56 = i5;
    highp vec4 param_57 = f;
    highp vec4 param_58 = i4;
    highp vec4 param_59 = b;
    highp vec4 param_60 = e;
    highp vec4 param_61 = i;
    bvec4 param_62 = lessThan(weighted_distance(param_46, param_47, param_48, param_49, param_50, param_51, param_52, param_53), weighted_distance(param_54, param_55, param_56, param_57, param_58, param_59, param_60, param_61));
    bvec4 param_63 = interp_restriction_lv1;
    bvec4 edr = _and_(param_62, param_63);
    highp vec4 param_64 = e;
    highp vec4 param_65 = f;
    highp vec4 param_66 = e;
    highp vec4 param_67 = h;
    bvec4 px = lessThanEqual(df(param_64, param_65), df(param_66, param_67));
    highp vec4 info = bin * mat4(vec4(float(edr.x), float(px.x), 0.0, 0.0), vec4(float(edr.y), float(px.y), 0.0, 0.0), vec4(float(edr.z), float(px.z), 0.0, 0.0), vec4(float(edr.w), float(px.w), 0.0, 0.0));
    highp vec4 param_68 = info;
    highp vec4 param_69 = maximo;
    FragColor = remapTo01(param_68, param_69);
}

