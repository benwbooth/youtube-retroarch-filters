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
    highp float XBR_EQ_THRESHOLD;
    highp float XBR_LV2_COEFFICIENT;
    highp float XBR_BLENDING;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 texCoord;
in highp vec4 t1;
in highp vec4 t2;
in highp vec4 t3;
in highp vec4 t4;
in highp vec4 t5;
in highp vec4 t6;
in highp vec4 t7;
in highp float aa_factor;
layout(location = 0) out highp vec4 FragColor;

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

highp vec4 LT(highp vec4 A, highp vec4 B)
{
    return vec4(lessThan(A, B));
}

highp vec4 weighted_distance(highp mat4x3 a, highp mat4x3 b, highp mat4x3 c, highp mat4x3 d, highp mat4x3 e, highp mat4x3 f, highp mat4x3 g, highp mat4x3 h)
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
    return (((dist4(param, param_1) + dist4(param_2, param_3)) + dist4(param_4, param_5)) + dist4(param_6, param_7)) + (dist4(param_8, param_9) * 4.0);
}

highp vec4 LTE(highp vec4 A, highp vec4 B)
{
    return step(A, B);
}

highp vec4 NOT(highp vec4 A)
{
    return vec4(1.0) - A;
}

void main()
{
    highp vec2 fp = fract(texCoord * params.SourceSize.xy);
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
    highp vec4 fx = (vec4(1.0, -1.0, -1.0, 1.0) * fp.y) + (vec4(1.0, 1.0, -1.0, -1.0) * fp.x);
    highp vec4 fx_l = (vec4(1.0, -1.0, -1.0, 1.0) * fp.y) + (vec4(0.5, 2.0, -0.5, -2.0) * fp.x);
    highp vec4 fx_u = (vec4(1.0, -1.0, -1.0, 1.0) * fp.y) + (vec4(2.0, 0.5, -2.0, -0.5) * fp.x);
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
    highp vec4 fx45i;
    highp vec4 fx45;
    highp vec4 fx30;
    highp vec4 fx60;
    if (params.XBR_BLENDING == 1.0)
    {
        highp vec4 delta = vec4(aa_factor);
        highp vec4 deltaL = vec4(0.5, 1.0, 0.5, 1.0) * aa_factor;
        highp vec4 deltaU = deltaL.yxwz;
        fx45i = clamp(vec4(0.5) + (((fx - vec4(1.5, 0.5, -0.5, 0.5)) - vec4(0.25)) / delta), vec4(0.0), vec4(1.0));
        fx45 = clamp(vec4(0.5) + ((fx - vec4(1.5, 0.5, -0.5, 0.5)) / delta), vec4(0.0), vec4(1.0));
        fx30 = clamp(vec4(0.5) + ((fx_l - vec4(1.0, 1.0, -0.5, 0.0)) / deltaL), vec4(0.0), vec4(1.0));
        fx60 = clamp(vec4(0.5) + ((fx_u - vec4(2.0, 0.0, -1.0, 0.5)) / deltaU), vec4(0.0), vec4(1.0));
    }
    else
    {
        highp vec4 param_34 = vec4(1.75, 0.75, -0.25, 0.75);
        highp vec4 param_35 = fx;
        fx45i = LT(param_34, param_35);
        highp vec4 param_36 = vec4(1.5, 0.5, -0.5, 0.5);
        highp vec4 param_37 = fx;
        fx45 = LT(param_36, param_37);
        highp vec4 param_38 = vec4(1.0, 1.0, -0.5, 0.0);
        highp vec4 param_39 = fx_l;
        fx30 = LT(param_38, param_39);
        highp vec4 param_40 = vec4(2.0, 0.0, -1.0, 0.5);
        highp vec4 param_41 = fx_u;
        fx60 = LT(param_40, param_41);
    }
    highp mat4x3 param_42 = e;
    highp mat4x3 param_43 = c;
    highp mat4x3 param_44 = g;
    highp mat4x3 param_45 = i;
    highp mat4x3 param_46 = h5;
    highp mat4x3 param_47 = f4;
    highp mat4x3 param_48 = h;
    highp mat4x3 param_49 = f;
    highp vec4 wd1 = weighted_distance(param_42, param_43, param_44, param_45, param_46, param_47, param_48, param_49);
    highp mat4x3 param_50 = h;
    highp mat4x3 param_51 = d;
    highp mat4x3 param_52 = i5;
    highp mat4x3 param_53 = f;
    highp mat4x3 param_54 = i4;
    highp mat4x3 param_55 = b;
    highp mat4x3 param_56 = e;
    highp mat4x3 param_57 = i;
    highp vec4 wd2 = weighted_distance(param_50, param_51, param_52, param_53, param_54, param_55, param_56, param_57);
    highp mat4x3 param_58 = f;
    highp mat4x3 param_59 = g;
    highp vec4 d_fg = dist4(param_58, param_59);
    highp mat4x3 param_60 = h;
    highp mat4x3 param_61 = c;
    highp vec4 d_hc = dist4(param_60, param_61);
    highp vec4 param_62 = wd1;
    highp vec4 param_63 = wd2;
    highp vec4 edri = LTE(param_62, param_63) * irlv0;
    highp vec4 param_64 = wd1;
    highp vec4 param_65 = wd2;
    highp vec4 param_66 = edri.yzwx * edri.wxyz;
    highp vec4 edr = (LT(param_64, param_65) * irlv1) * NOT(param_66);
    highp vec4 param_67 = d_fg * (params.XBR_LV2_COEFFICIENT + 2.0);
    highp vec4 param_68 = d_hc;
    highp vec4 param_69 = edri.yzwx;
    highp mat4x3 param_70 = e;
    highp mat4x3 param_71 = c;
    highp vec4 edr_l = ((LTE(param_67, param_68) * irlv2l) * edr) * (NOT(param_69) * eq(param_70, param_71));
    highp vec4 param_72 = d_hc * (params.XBR_LV2_COEFFICIENT + 2.0);
    highp vec4 param_73 = d_fg;
    highp vec4 param_74 = edri.wxyz;
    highp mat4x3 param_75 = e;
    highp mat4x3 param_76 = g;
    highp vec4 edr_u = ((LTE(param_72, param_73) * irlv2u) * edr) * (NOT(param_74) * eq(param_75, param_76));
    fx45i = edri * fx45i;
    fx45 = edr * fx45;
    fx30 = edr_l * fx30;
    fx60 = edr_u * fx60;
    highp mat4x3 param_77 = e;
    highp mat4x3 param_78 = f;
    highp mat4x3 param_79 = e;
    highp mat4x3 param_80 = h;
    highp vec4 param_81 = dist4(param_77, param_78);
    highp vec4 param_82 = dist4(param_79, param_80);
    highp vec4 px = LTE(param_81, param_82);
    highp vec4 maximos = max(max(fx30, fx60), max(fx45, fx45i));
    highp vec3 res1 = mix(E, mix(H, F, vec3(px.x)), vec3(maximos.x));
    highp vec3 res2 = mix(E, mix(B, D, vec3(px.z)), vec3(maximos.z));
    highp vec3 param_83 = E;
    highp vec3 param_84 = res1;
    highp vec3 param_85 = E;
    highp vec3 param_86 = res2;
    highp vec3 res1a = mix(res1, res2, vec3(step(dist(param_83, param_84), dist(param_85, param_86))));
    res1 = mix(E, mix(F, B, vec3(px.y)), vec3(maximos.y));
    res2 = mix(E, mix(D, H, vec3(px.w)), vec3(maximos.w));
    highp vec3 param_87 = E;
    highp vec3 param_88 = res1;
    highp vec3 param_89 = E;
    highp vec3 param_90 = res2;
    highp vec3 res1b = mix(res1, res2, vec3(step(dist(param_87, param_88), dist(param_89, param_90))));
    highp vec3 param_91 = E;
    highp vec3 param_92 = res1a;
    highp vec3 param_93 = E;
    highp vec3 param_94 = res1b;
    highp vec3 res = mix(res1a, res1b, vec3(step(dist(param_91, param_92), dist(param_93, param_94))));
    FragColor = vec4(res, 1.0);
}

