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

in highp vec2 vTexCoord;
in highp vec4 t1;
in highp vec4 t2;
in highp vec4 t3;
in highp vec4 t4;
in highp vec4 t5;
in highp vec4 t6;
in highp vec4 t7;
layout(location = 0) out highp vec4 FragColor;

highp vec4 df(highp vec4 A, highp vec4 B)
{
    return abs(A - B);
}

bvec4 eq(highp vec4 A, highp vec4 B)
{
    highp vec4 param = A;
    highp vec4 param_1 = B;
    return lessThan(df(param, param_1), vec4(15.0));
}

bvec4 and(bvec4 A, bvec4 B)
{
    return bvec4(A.x && B.x, A.y && B.y, A.z && B.z, A.w && B.w);
}

bvec4 or(bvec4 A, bvec4 B)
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

bvec4 eq3(highp vec4 A, highp vec4 B)
{
    highp vec4 param = A;
    highp vec4 param_1 = B;
    return lessThan(df(param, param_1), vec4(5.0));
}

bvec4 eq2(highp vec4 A, highp vec4 B)
{
    highp vec4 param = A;
    highp vec4 param_1 = B;
    return lessThan(df(param, param_1), vec4(2.0));
}

void main()
{
    highp vec2 fp = fract(vTexCoord * params.SourceSize.xy);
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
    highp vec4 b = vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125) * mat4x3(vec3(B), vec3(D), vec3(H), vec3(F));
    highp vec4 c = vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125) * mat4x3(vec3(C), vec3(A), vec3(G), vec3(I));
    highp vec4 e = vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125) * mat4x3(E, E, E, E);
    highp vec4 a = c.yzwx;
    highp vec4 d = b.yzwx;
    highp vec4 f = b.wxyz;
    highp vec4 g = c.zwxy;
    highp vec4 h = b.zwxy;
    highp vec4 i = c.wxyz;
    highp vec4 i4 = vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125) * mat4x3(vec3(I4), vec3(C1), vec3(A0), vec3(G5));
    highp vec4 i5 = vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125) * mat4x3(vec3(I5), vec3(C4), vec3(A1), vec3(G0));
    highp vec4 h5 = vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125) * mat4x3(vec3(H5), vec3(F4), vec3(B1), vec3(D0));
    highp vec4 f4 = h5.yzwx;
    highp vec4 Ao = vec4(1.0, -1.0, -1.0, 1.0);
    highp vec4 Bo = vec4(1.0, 1.0, -1.0, -1.0);
    highp vec4 Co = vec4(1.5, 0.5, -0.5, 0.5);
    highp vec4 Ax = vec4(1.0, -1.0, -1.0, 1.0);
    highp vec4 Bx = vec4(0.5, 2.0, -0.5, -2.0);
    highp vec4 Cx = vec4(1.0, 1.0, -0.5, 0.0);
    highp vec4 Ay = vec4(1.0, -1.0, -1.0, 1.0);
    highp vec4 By = vec4(2.0, 0.5, -2.0, -0.5);
    highp vec4 Cy = vec4(2.0, 0.0, -1.0, 0.5);
    highp vec4 fx = (Ao * fp.y) + (Bo * fp.x);
    highp vec4 fx_left = (Ax * fp.y) + (Bx * fp.x);
    highp vec4 fx_up = (Ay * fp.y) + (By * fp.x);
    highp vec4 param = h;
    highp vec4 param_1 = h5;
    highp vec4 param_2 = h;
    highp vec4 param_3 = i5;
    bvec4 param_4 = not(eq(param, param_1));
    bvec4 param_5 = not(eq(param_2, param_3));
    bvec4 block1 = and(param_4, param_5);
    highp vec4 param_6 = f;
    highp vec4 param_7 = f4;
    highp vec4 param_8 = f;
    highp vec4 param_9 = i4;
    bvec4 param_10 = not(eq(param_6, param_7));
    bvec4 param_11 = not(eq(param_8, param_9));
    bvec4 block2 = and(param_10, param_11);
    highp vec4 param_12 = h;
    highp vec4 param_13 = d;
    highp vec4 param_14 = h;
    highp vec4 param_15 = g;
    bvec4 param_16 = not(eq(param_12, param_13));
    bvec4 param_17 = not(eq(param_14, param_15));
    bvec4 block3 = and(param_16, param_17);
    highp vec4 param_18 = f;
    highp vec4 param_19 = b;
    highp vec4 param_20 = f;
    highp vec4 param_21 = c;
    bvec4 param_22 = not(eq(param_18, param_19));
    bvec4 param_23 = not(eq(param_20, param_21));
    bvec4 block4 = and(param_22, param_23);
    highp vec4 param_24 = e;
    highp vec4 param_25 = i;
    bvec4 param_26 = block2;
    bvec4 param_27 = block1;
    bvec4 param_28 = eq(param_24, param_25);
    bvec4 param_29 = or(param_26, param_27);
    bvec4 block5 = and(param_28, param_29);
    highp vec4 param_30 = e;
    highp vec4 param_31 = g;
    highp vec4 param_32 = e;
    highp vec4 param_33 = c;
    bvec4 param_34 = eq(param_30, param_31);
    bvec4 param_35 = eq(param_32, param_33);
    bvec4 param_36 = block5;
    bvec4 param_37 = or(param_34, param_35);
    bvec4 param_38 = block3;
    bvec4 param_39 = or(param_36, param_37);
    bvec4 param_40 = block4;
    bvec4 param_41 = or(param_38, param_39);
    bvec4 block_comp = or(param_40, param_41);
    bvec4 param_42 = notEqual(e, h);
    bvec4 param_43 = block_comp;
    bvec4 param_44 = notEqual(e, f);
    bvec4 param_45 = and(param_42, param_43);
    bvec4 interp_restriction_lv1 = and(param_44, param_45);
    bvec4 param_46 = notEqual(e, g);
    bvec4 param_47 = notEqual(d, g);
    bvec4 interp_restriction_lv2_left = and(param_46, param_47);
    bvec4 param_48 = notEqual(e, c);
    bvec4 param_49 = notEqual(b, c);
    bvec4 interp_restriction_lv2_up = and(param_48, param_49);
    highp vec4 fx45 = smoothstep(Co - vec4(0.5), Co + vec4(0.5), fx);
    highp vec4 fx30 = smoothstep(Cx - vec4(0.5), Cx + vec4(0.5), fx_left);
    highp vec4 fx60 = smoothstep(Cy - vec4(0.5), Cy + vec4(0.5), fx_up);
    highp vec4 param_50 = e;
    highp vec4 param_51 = c;
    highp vec4 param_52 = g;
    highp vec4 param_53 = i;
    highp vec4 param_54 = h5;
    highp vec4 param_55 = f4;
    highp vec4 param_56 = h;
    highp vec4 param_57 = f;
    highp vec4 param_58 = h;
    highp vec4 param_59 = d;
    highp vec4 param_60 = i5;
    highp vec4 param_61 = f;
    highp vec4 param_62 = i4;
    highp vec4 param_63 = b;
    highp vec4 param_64 = e;
    highp vec4 param_65 = i;
    bvec4 param_66 = lessThan(weighted_distance(param_50, param_51, param_52, param_53, param_54, param_55, param_56, param_57) + vec4(3.5), weighted_distance(param_58, param_59, param_60, param_61, param_62, param_63, param_64, param_65));
    bvec4 param_67 = interp_restriction_lv1;
    bvec4 edr = and(param_66, param_67);
    highp vec4 param_68 = f;
    highp vec4 param_69 = g;
    highp vec4 param_70 = h;
    highp vec4 param_71 = c;
    bvec4 param_72 = lessThanEqual(df(param_68, param_69) * 2.0, df(param_70, param_71));
    bvec4 param_73 = interp_restriction_lv2_left;
    bvec4 edr_left = and(param_72, param_73);
    highp vec4 param_74 = f;
    highp vec4 param_75 = g;
    highp vec4 param_76 = h;
    highp vec4 param_77 = c;
    bvec4 param_78 = greaterThanEqual(df(param_74, param_75), df(param_76, param_77) * 2.0);
    bvec4 param_79 = interp_restriction_lv2_up;
    bvec4 edr_up = and(param_78, param_79);
    bvec4 param_80 = edr;
    bvec4 param_81 = notEqual(fx45, vec4(0.0));
    bvec4 nc45 = and(param_80, param_81);
    bvec4 param_82 = edr_left;
    bvec4 param_83 = notEqual(fx30, vec4(0.0));
    bvec4 param_84 = edr;
    bvec4 param_85 = and(param_82, param_83);
    bvec4 nc30 = and(param_84, param_85);
    bvec4 param_86 = edr_up;
    bvec4 param_87 = notEqual(fx60, vec4(0.0));
    bvec4 param_88 = edr;
    bvec4 param_89 = and(param_86, param_87);
    bvec4 nc60 = and(param_88, param_89);
    highp vec4 param_90 = e;
    highp vec4 param_91 = f;
    highp vec4 param_92 = e;
    highp vec4 param_93 = h;
    bvec4 px = lessThanEqual(df(param_90, param_91), df(param_92, param_93));
    highp vec3 res = E;
    highp vec3 n1 = B1;
    highp vec3 n2 = B;
    highp vec3 s = E;
    highp vec3 n3 = H;
    highp vec3 n4 = H5;
    highp vec3 aa = n2 - n1;
    highp vec3 bb = s - n2;
    highp vec3 cc = n3 - s;
    highp vec3 dd = n4 - n3;
    highp vec3 t = (((bb + cc) * 7.0) - ((aa + dd) * 3.0)) / vec3(16.0);
    highp float _853;
    if (s.x < 0.5)
    {
        _853 = 2.0 * s.x;
    }
    else
    {
        _853 = 2.0 * (1.0 - s.x);
    }
    highp vec3 m;
    m.x = _853;
    highp float _869;
    if (s.y < 0.5)
    {
        _869 = 2.0 * s.y;
    }
    else
    {
        _869 = 2.0 * (1.0 - s.y);
    }
    m.y = _869;
    highp float _885;
    if (s.z < 0.5)
    {
        _885 = 2.0 * s.z;
    }
    else
    {
        _885 = 2.0 * (1.0 - s.z);
    }
    m.z = _885;
    m = min(m, abs(bb) * 0.64999997615814208984375);
    m = min(m, abs(cc) * 0.64999997615814208984375);
    t = clamp(t, -m, m);
    highp vec3 s1 = (t * ((2.0 * fp.y) - 1.0)) + s;
    n1 = D0;
    n2 = D;
    s = s1;
    n3 = F;
    n4 = F4;
    aa = n2 - n1;
    bb = s - n2;
    cc = n3 - s;
    dd = n4 - n3;
    t = (((bb + cc) * 7.0) - ((aa + dd) * 3.0)) / vec3(16.0);
    highp float _954;
    if (s.x < 0.5)
    {
        _954 = 2.0 * s.x;
    }
    else
    {
        _954 = 2.0 * (1.0 - s.x);
    }
    m.x = _954;
    highp float _970;
    if (s.y < 0.5)
    {
        _970 = 2.0 * s.y;
    }
    else
    {
        _970 = 2.0 * (1.0 - s.y);
    }
    m.y = _970;
    highp float _986;
    if (s.z < 0.5)
    {
        _986 = 2.0 * s.z;
    }
    else
    {
        _986 = 2.0 * (1.0 - s.z);
    }
    m.z = _986;
    m = min(m, abs(bb) * 0.64999997615814208984375);
    m = min(m, abs(cc) * 0.64999997615814208984375);
    t = clamp(t, -m, m);
    highp vec3 s0 = (t * ((2.0 * fp.x) - 1.0)) + s;
    bvec4 param_94 = nc60;
    bvec4 param_95 = nc45;
    bvec4 param_96 = nc30;
    bvec4 param_97 = or(param_94, param_95);
    bvec4 nc = or(param_96, param_97);
    highp float blend = 0.0;
    highp vec4 r1 = vec4(edr.x ? f.x : e.x, edr.y ? f.y : e.y, edr.z ? f.z : e.z, edr.w ? f.w : e.w);
    bool yeseq3 = false;
    highp vec4 param_98 = r1;
    highp vec4 param_99 = e;
    highp vec3 pix;
    if (all(eq3(param_98, param_99)))
    {
        yeseq3 = true;
        res = s0;
        pix = s0;
    }
    else
    {
        res = E;
        pix = E;
    }
    highp vec4 param_100 = e;
    highp vec4 param_101 = vec4(px.x ? h.x : f.x, px.y ? h.y : f.y, px.z ? h.z : f.z, px.w ? h.w : f.w);
    bvec4 param_102 = bvec4(yeseq3);
    bvec4 param_103 = eq2(param_100, param_101);
    bvec4 yes = and(param_102, param_103);
    highp vec4 final45 = vec4(nc45) * fx45;
    highp vec4 final30 = vec4(nc30) * fx30;
    highp vec4 final60 = vec4(nc60) * fx60;
    highp vec4 maximo = max(max(final30, final60), final45);
    if (nc.x)
    {
        bvec3 _1099 = bvec3(px.x);
        pix = vec3(_1099.x ? F.x : H.x, _1099.y ? F.y : H.y, _1099.z ? F.z : H.z);
        blend = maximo.x;
        if (yes.x)
        {
            res = s0;
            pix = s0;
        }
        else
        {
            res = E;
        }
    }
    else
    {
        if (nc.y)
        {
            bvec3 _1119 = bvec3(px.y);
            pix = vec3(_1119.x ? B.x : F.x, _1119.y ? B.y : F.y, _1119.z ? B.z : F.z);
            blend = maximo.y;
            if (yes.y)
            {
                res = s0;
                pix = s0;
            }
            else
            {
                res = E;
            }
        }
        else
        {
            if (nc.z)
            {
                bvec3 _1139 = bvec3(px.z);
                pix = vec3(_1139.x ? D.x : B.x, _1139.y ? D.y : B.y, _1139.z ? D.z : B.z);
                blend = maximo.z;
                if (yes.z)
                {
                    res = s0;
                    pix = s0;
                }
                else
                {
                    res = E;
                }
            }
            else
            {
                if (nc.w)
                {
                    bvec3 _1159 = bvec3(px.w);
                    pix = vec3(_1159.x ? H.x : D.x, _1159.y ? H.y : D.y, _1159.z ? H.z : D.z);
                    blend = maximo.w;
                    if (yes.w)
                    {
                        res = s0;
                        pix = s0;
                    }
                    else
                    {
                        res = E;
                    }
                }
            }
        }
    }
    res = pow(res, vec3(2.400000095367431640625));
    pix = pow(pix, vec3(2.400000095367431640625));
    res = mix(res, pix, vec3(blend));
    FragColor = vec4(clamp(pow(res, vec3(0.4545454680919647216796875)), vec3(0.0), vec3(1.0)), 1.0);
}

