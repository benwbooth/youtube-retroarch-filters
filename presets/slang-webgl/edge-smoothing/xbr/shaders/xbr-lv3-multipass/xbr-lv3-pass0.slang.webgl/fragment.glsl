#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
};

uniform UBO global;

struct Push
{
    highp float SMALL_DETAILS;
    highp float WP4;
    highp float KA;
    highp float XBR_EQ_THRESHOLD;
    highp float FD;
};

uniform Push params;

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

highp vec4 diff(highp vec4 A, highp vec4 B)
{
    return vec4(notEqual(A, B));
}

highp float dist(highp vec3 A, highp vec3 B)
{
    return dot(abs(A - B), vec3(0.2626999914646148681640625, 0.677999973297119140625, 0.0593000017106533050537109375));
}

highp vec4 dist4(highp mat4x3 A, highp mat4x3 B)
{
    highp vec3 param = A[0];
    highp vec3 param_1 = B[0];
    highp vec3 param_2 = A[1];
    highp vec3 param_3 = B[1];
    highp vec3 param_4 = A[2];
    highp vec3 param_5 = B[2];
    highp vec3 param_6 = A[3];
    highp vec3 param_7 = B[3];
    return vec4(dist(param, param_1), dist(param_2, param_3), dist(param_4, param_5), dist(param_6, param_7));
}

highp vec4 eq(highp mat4x3 A, highp mat4x3 B)
{
    highp mat4x3 param = A;
    highp mat4x3 param_1 = B;
    return step(dist4(param, param_1), vec4(params.XBR_EQ_THRESHOLD));
}

highp vec4 neq(highp mat4x3 A, highp mat4x3 B)
{
    highp mat4x3 param = A;
    highp mat4x3 param_1 = B;
    return vec4(1.0) - eq(param, param_1);
}

highp vec4 eq2(highp mat4x3 A, highp mat4x3 B)
{
    highp mat4x3 param = A;
    highp mat4x3 param_1 = B;
    return step(dist4(param, param_1), vec4(0.0199999995529651641845703125));
}

highp vec4 weighted_distance(highp mat4x3 a, highp mat4x3 b, highp mat4x3 c, highp mat4x3 d, highp mat4x3 e, highp mat4x3 f, highp mat4x3 g, highp mat4x3 h)
{
    if (params.SMALL_DETAILS < 0.5)
    {
        highp mat4x3 param = a;
        highp mat4x3 param_1 = b;
        highp mat4x3 param_2 = a;
        highp mat4x3 param_3 = c;
        highp mat4x3 param_4 = d;
        highp mat4x3 param_5 = e;
        highp mat4x3 param_6 = d;
        highp mat4x3 param_7 = f;
        highp mat4x3 param_8 = g;
        highp mat4x3 param_9 = h;
        return (((dist4(param, param_1) + dist4(param_2, param_3)) * (1.0 - params.FD)) * (dist4(param_4, param_5) + dist4(param_6, param_7))) + (dist4(param_8, param_9) * (5.0 * params.WP4));
    }
    else
    {
        highp mat4x3 param_10 = a;
        highp mat4x3 param_11 = b;
        highp mat4x3 param_12 = a;
        highp mat4x3 param_13 = c;
        highp mat4x3 param_14 = d;
        highp mat4x3 param_15 = e;
        highp mat4x3 param_16 = d;
        highp mat4x3 param_17 = f;
        highp mat4x3 param_18 = c;
        highp mat4x3 param_19 = e;
        highp mat4x3 param_20 = b;
        highp mat4x3 param_21 = f;
        highp mat4x3 param_22 = g;
        highp mat4x3 param_23 = h;
        return ((((((dist4(param_10, param_11) + dist4(param_12, param_13)) + dist4(param_14, param_15)) + dist4(param_16, param_17)) - dist4(param_18, param_19)) - dist4(param_20, param_21)) * (1.0 - params.FD)) + (dist4(param_22, param_23) * (5.0 * params.WP4));
    }
}

highp vec4 LTE(highp vec4 A, highp vec4 B)
{
    return step(A, B);
}

highp vec4 LT(highp vec4 A, highp vec4 B)
{
    return vec4(lessThan(A, B));
}

highp vec4 NOT(highp vec4 A)
{
    return vec4(1.0) - A;
}

highp vec4 remapTo01(highp vec4 v, highp vec4 low, highp vec4 high)
{
    return clamp((v - low) / (high - low), vec4(0.0), vec4(1.0));
}

void main()
{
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
    highp mat4x3 b = mat4x3(vec3(B), vec3(D), vec3(H), vec3(F));
    highp mat4x3 c = mat4x3(vec3(C), vec3(A), vec3(G), vec3(I));
    highp mat4x3 d = mat4x3(vec3(D), vec3(H), vec3(F), vec3(B));
    highp mat4x3 e = mat4x3(E, E, E, E);
    highp mat4x3 f = mat4x3(vec3(F), vec3(B), vec3(D), vec3(H));
    highp mat4x3 g = mat4x3(vec3(G), vec3(I), vec3(C), vec3(A));
    highp mat4x3 h = mat4x3(vec3(H), vec3(F), vec3(B), vec3(D));
    highp mat4x3 i = mat4x3(vec3(I), vec3(C), vec3(A), vec3(G));
    highp mat4x3 i4 = mat4x3(vec3(I4), vec3(C1), vec3(A0), vec3(G5));
    highp mat4x3 i5 = mat4x3(vec3(I5), vec3(C4), vec3(A1), vec3(G0));
    highp mat4x3 h5 = mat4x3(vec3(H5), vec3(F4), vec3(B1), vec3(D0));
    highp mat4x3 f4 = mat4x3(vec3(F4), vec3(B1), vec3(D0), vec3(H5));
    highp mat4x3 c4 = mat4x3(vec3(C4), vec3(A1), vec3(G0), vec3(I5));
    highp mat4x3 g5 = mat4x3(vec3(G5), vec3(I4), vec3(C1), vec3(A0));
    highp mat4x3 c1 = mat4x3(vec3(C1), vec3(A0), vec3(G5), vec3(I4));
    highp mat4x3 g0 = mat4x3(vec3(G0), vec3(I5), vec3(C4), vec3(A1));
    highp mat4x3 b1 = mat4x3(vec3(B1), vec3(D0), vec3(H5), vec3(F4));
    highp mat4x3 d0 = mat4x3(vec3(D0), vec3(H5), vec3(F4), vec3(B1));
    highp vec4 b_ = vec3(65536.0, 256.0, 1.0) * b;
    highp vec4 c_ = vec3(65536.0, 256.0, 1.0) * c;
    highp vec4 d_ = b_.yzwx;
    highp vec4 e_ = vec3(65536.0, 256.0, 1.0) * e;
    highp vec4 f_ = b_.wxyz;
    highp vec4 g_ = c_.zwxy;
    highp vec4 h_ = b_.zwxy;
    highp vec4 i_ = c_.wxyz;
    highp vec4 i4_ = vec3(65536.0, 256.0, 1.0) * i4;
    highp vec4 i5_ = vec3(65536.0, 256.0, 1.0) * i5;
    highp vec4 h5_ = vec3(65536.0, 256.0, 1.0) * h5;
    highp vec4 f4_ = h5_.yzwx;
    highp vec4 c4_ = i5_.yzwx;
    highp vec4 g5_ = i4_.wxyz;
    highp vec4 c1_ = i4_.yzwx;
    highp vec4 g0_ = i5_.wxyz;
    highp vec4 b1_ = h5_.zwxy;
    highp vec4 d0_ = h5_.wxyz;
    highp vec4 param = e_;
    highp vec4 param_1 = f_;
    highp vec4 param_2 = e_;
    highp vec4 param_3 = h_;
    highp vec4 irlv0 = diff(param, param_1) * diff(param_2, param_3);
    highp vec4 irlv1 = irlv0;
    highp mat4x3 param_4 = f;
    highp mat4x3 param_5 = b;
    highp mat4x3 param_6 = f;
    highp mat4x3 param_7 = c;
    highp mat4x3 param_8 = h;
    highp mat4x3 param_9 = d;
    highp mat4x3 param_10 = h;
    highp mat4x3 param_11 = g;
    highp mat4x3 param_12 = e;
    highp mat4x3 param_13 = i;
    highp mat4x3 param_14 = f;
    highp mat4x3 param_15 = f4;
    highp mat4x3 param_16 = f;
    highp mat4x3 param_17 = i4;
    highp mat4x3 param_18 = h;
    highp mat4x3 param_19 = h5;
    highp mat4x3 param_20 = h;
    highp mat4x3 param_21 = i5;
    highp mat4x3 param_22 = e;
    highp mat4x3 param_23 = g;
    highp mat4x3 param_24 = e;
    highp mat4x3 param_25 = c;
    irlv1 = clamp(irlv0 * (((((neq(param_4, param_5) * neq(param_6, param_7)) + (neq(param_8, param_9) * neq(param_10, param_11))) + (eq(param_12, param_13) * ((neq(param_14, param_15) * neq(param_16, param_17)) + (neq(param_18, param_19) * neq(param_20, param_21))))) + eq(param_22, param_23)) + eq(param_24, param_25)), vec4(0.0), vec4(1.0));
    highp vec4 param_26 = e_;
    highp vec4 param_27 = g_;
    highp vec4 param_28 = d_;
    highp vec4 param_29 = g_;
    highp vec4 irlv2l = diff(param_26, param_27) * diff(param_28, param_29);
    highp vec4 param_30 = e_;
    highp vec4 param_31 = c_;
    highp vec4 param_32 = b_;
    highp vec4 param_33 = c_;
    highp vec4 irlv2u = diff(param_30, param_31) * diff(param_32, param_33);
    highp mat4x3 param_34 = g;
    highp mat4x3 param_35 = g0;
    highp vec4 param_36 = d0_;
    highp vec4 param_37 = g0_;
    highp mat4x3 param_38 = e;
    highp mat4x3 param_39 = c4;
    highp vec4 irlv3l = (eq2(param_34, param_35) * diff(param_36, param_37)) * eq(param_38, param_39);
    highp mat4x3 param_40 = c;
    highp mat4x3 param_41 = c1;
    highp vec4 param_42 = b1_;
    highp vec4 param_43 = c1_;
    highp mat4x3 param_44 = e;
    highp mat4x3 param_45 = g5;
    highp vec4 irlv3u = (eq2(param_40, param_41) * diff(param_42, param_43)) * eq(param_44, param_45);
    highp mat4x3 param_46 = e;
    highp mat4x3 param_47 = c;
    highp mat4x3 param_48 = g;
    highp mat4x3 param_49 = i;
    highp mat4x3 param_50 = h5;
    highp mat4x3 param_51 = f4;
    highp mat4x3 param_52 = h;
    highp mat4x3 param_53 = f;
    highp vec4 wd1 = weighted_distance(param_46, param_47, param_48, param_49, param_50, param_51, param_52, param_53);
    highp mat4x3 param_54 = h;
    highp mat4x3 param_55 = d;
    highp mat4x3 param_56 = i5;
    highp mat4x3 param_57 = f;
    highp mat4x3 param_58 = i4;
    highp mat4x3 param_59 = b;
    highp mat4x3 param_60 = e;
    highp mat4x3 param_61 = i;
    highp vec4 wd2 = weighted_distance(param_54, param_55, param_56, param_57, param_58, param_59, param_60, param_61);
    highp mat4x3 param_62 = f;
    highp mat4x3 param_63 = g;
    highp vec4 d_fg = dist4(param_62, param_63);
    highp mat4x3 param_64 = h;
    highp mat4x3 param_65 = c;
    highp vec4 d_hc = dist4(param_64, param_65);
    highp vec4 param_66 = wd1;
    highp vec4 param_67 = wd2;
    highp vec4 edri = LTE(param_66, param_67) * irlv0;
    highp vec4 param_68 = wd1 * (6.0 - (5.0 * params.KA));
    highp vec4 param_69 = wd2;
    highp vec4 param_70 = edri.yzwx * edri.wxyz;
    highp vec4 edr = (LT(param_68, param_69) * irlv1) * NOT(param_70);
    highp vec4 param_71 = d_fg * 2.400000095367431640625;
    highp vec4 param_72 = d_hc;
    highp vec4 param_73 = edri.yzwx;
    highp mat4x3 param_74 = e;
    highp mat4x3 param_75 = c;
    highp vec4 edr_l = ((LTE(param_71, param_72) * irlv2l) * edr) * (NOT(param_73) * eq(param_74, param_75));
    highp vec4 param_76 = d_hc * 2.400000095367431640625;
    highp vec4 param_77 = d_fg;
    highp vec4 param_78 = edri.wxyz;
    highp mat4x3 param_79 = e;
    highp mat4x3 param_80 = g;
    highp vec4 edr_u = ((LTE(param_76, param_77) * irlv2u) * edr) * (NOT(param_78) * eq(param_79, param_80));
    highp vec4 edr3_l = irlv3l * edr_l;
    highp vec4 edr3_u = irlv3u * edr_u;
    highp mat4x3 param_81 = e;
    highp mat4x3 param_82 = f;
    highp mat4x3 param_83 = e;
    highp mat4x3 param_84 = h;
    highp vec4 param_85 = dist4(param_81, param_82);
    highp vec4 param_86 = dist4(param_83, param_84);
    highp vec4 px = LTE(param_85, param_86);
    highp vec4 info = vec4(1.0, 2.0, 4.0, 8.0) * mat4(vec4(edr), vec4(edr_l), vec4(edr_u), vec4(edri));
    info += (vec4(16.0, 32.0, 64.0, 128.0) * mat4(vec4(edr3_l), vec4(edr3_u), vec4(px), vec4(0.0, 0.0, 0.0, 0.0)));
    highp vec4 param_87 = info;
    highp vec4 param_88 = vec4(0.0);
    highp vec4 param_89 = vec4(255.0);
    FragColor = remapTo01(param_87, param_88, param_89);
}

