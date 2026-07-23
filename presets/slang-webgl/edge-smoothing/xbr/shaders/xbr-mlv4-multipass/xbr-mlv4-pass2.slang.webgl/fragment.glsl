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
uniform highp sampler2D REF;

in highp vec4 t2;
in highp vec4 t3;
in highp vec4 t4;
in highp vec4 t1;
in highp vec4 t5;
in highp vec4 t6;
in highp vec4 t7;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec4 remapFrom01(highp vec4 v, highp vec4 high)
{
    return floor((high * v) + vec4(0.5));
}

highp vec4 df(highp vec4 A, highp vec4 B)
{
    return abs(A - B);
}

bvec4 id(highp vec4 A, highp vec4 B, highp vec4 C, highp vec4 D)
{
    highp vec4 param = C;
    highp vec4 param_1 = D;
    highp vec4 param_2 = A;
    highp vec4 param_3 = B;
    return greaterThan(df(param, param_1), df(param_2, param_3));
}

bvec4 rd(highp vec4 A, highp vec4 B, highp vec4 C, highp vec4 D)
{
    highp vec4 param = C;
    highp vec4 param_1 = D;
    highp vec4 param_2 = A;
    highp vec4 param_3 = B;
    return greaterThan(df(param, param_1) / (df(param_2, param_3) + vec4(9.999999717180685365747194737196e-10)), vec4(2.0));
}

highp vec4 remapTo01(highp vec4 v, highp vec4 high)
{
    return v / high;
}

void main()
{
    highp vec4 PA = texture(Source, t2.xw);
    highp vec4 PB = texture(Source, t2.yw);
    highp vec4 PC = texture(Source, t2.zw);
    highp vec4 PD = texture(Source, t3.xw);
    highp vec4 PE = texture(Source, t3.yw);
    highp vec4 PF = texture(Source, t3.zw);
    highp vec4 PG = texture(Source, t4.xw);
    highp vec4 PH = texture(Source, t4.yw);
    highp vec4 PI = texture(Source, t4.zw);
    highp vec3 A1 = texture(REF, t1.xw).xyz;
    highp vec3 B1 = texture(REF, t1.yw).xyz;
    highp vec3 C1 = texture(REF, t1.zw).xyz;
    highp vec3 A = texture(REF, t2.xw).xyz;
    highp vec3 B = texture(REF, t2.yw).xyz;
    highp vec3 C = texture(REF, t2.zw).xyz;
    highp vec3 D = texture(REF, t3.xw).xyz;
    highp vec3 E = texture(REF, t3.yw).xyz;
    highp vec3 F = texture(REF, t3.zw).xyz;
    highp vec3 G = texture(REF, t4.xw).xyz;
    highp vec3 H = texture(REF, t4.yw).xyz;
    highp vec3 I = texture(REF, t4.zw).xyz;
    highp vec3 G5 = texture(REF, t5.xw).xyz;
    highp vec3 H5 = texture(REF, t5.yw).xyz;
    highp vec3 I5 = texture(REF, t5.zw).xyz;
    highp vec3 A0 = texture(REF, t6.xy).xyz;
    highp vec3 D0 = texture(REF, t6.xz).xyz;
    highp vec3 G0 = texture(REF, t6.xw).xyz;
    highp vec3 C4 = texture(REF, t7.xy).xyz;
    highp vec3 F4 = texture(REF, t7.xz).xyz;
    highp vec3 I4 = texture(REF, t7.xw).xyz;
    highp vec4 b = vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125) * mat4x3(vec3(B), vec3(D), vec3(H), vec3(F));
    highp vec4 c = vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125) * mat4x3(vec3(C), vec3(A), vec3(G), vec3(I));
    highp vec4 e = vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125) * mat4x3(E, E, E, E);
    highp vec4 d = b.yzwx;
    highp vec4 f = b.wxyz;
    highp vec4 g = c.zwxy;
    highp vec4 h = b.zwxy;
    highp vec4 i = c.wxyz;
    highp vec4 i4 = vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125) * mat4x3(vec3(I4), vec3(C1), vec3(A0), vec3(G5));
    highp vec4 i5 = vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125) * mat4x3(vec3(I5), vec3(C4), vec3(A1), vec3(G0));
    highp vec4 h5 = vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125) * mat4x3(vec3(H5), vec3(F4), vec3(B1), vec3(D0));
    highp vec4 f4 = h5.yzwx;
    highp vec4 param = PE;
    highp vec4 param_1 = vec4(255.0);
    highp vec4 pe = remapFrom01(param, param_1);
    highp vec4 param_2 = PF;
    highp vec4 param_3 = vec4(255.0);
    highp vec4 pf = remapFrom01(param_2, param_3);
    highp vec4 param_4 = PH;
    highp vec4 param_5 = vec4(255.0);
    highp vec4 ph = remapFrom01(param_4, param_5);
    highp vec4 param_6 = PB;
    highp vec4 param_7 = vec4(255.0);
    highp vec4 pb = remapFrom01(param_6, param_7);
    highp vec4 param_8 = PD;
    highp vec4 param_9 = vec4(255.0);
    highp vec4 pd = remapFrom01(param_8, param_9);
    highp vec4 f2 = vec4(pf.z, pb.w, pd.x, ph.y);
    highp vec4 h2 = vec4(ph.z, pf.w, pb.x, pd.y);
    highp vec4 f1 = vec4(pf.y, pb.z, pd.w, ph.x);
    highp vec4 h3 = vec4(ph.w, pf.x, pb.y, pd.z);
    bool _497 = pe.y > 1.0;
    bool _504;
    if (!_497)
    {
        _504 = pe.w > 1.0;
    }
    else
    {
        _504 = _497;
    }
    bvec4 nbrs;
    nbrs.x = _504;
    bool _509 = pe.z > 1.0;
    bool _516;
    if (!_509)
    {
        _516 = pe.x > 1.0;
    }
    else
    {
        _516 = _509;
    }
    nbrs.y = _516;
    bool _520 = pe.w > 1.0;
    bool _527;
    if (!_520)
    {
        _527 = pe.y > 1.0;
    }
    else
    {
        _527 = _520;
    }
    nbrs.z = _527;
    bool _531 = pe.x > 1.0;
    bool _538;
    if (!_531)
    {
        _538 = pe.z > 1.0;
    }
    else
    {
        _538 = _531;
    }
    nbrs.w = _538;
    bool _543 = f2.x > 1.0;
    bool _550;
    if (!_543)
    {
        _550 = h2.x > 1.0;
    }
    else
    {
        _550 = _543;
    }
    bvec4 jag1;
    jag1.x = _550;
    bool _554 = f2.y > 1.0;
    bool _561;
    if (!_554)
    {
        _561 = h2.y > 1.0;
    }
    else
    {
        _561 = _554;
    }
    jag1.y = _561;
    bool _565 = f2.z > 1.0;
    bool _572;
    if (!_565)
    {
        _572 = h2.z > 1.0;
    }
    else
    {
        _572 = _565;
    }
    jag1.z = _572;
    bool _576 = f2.w > 1.0;
    bool _583;
    if (!_576)
    {
        _583 = h2.w > 1.0;
    }
    else
    {
        _583 = _576;
    }
    jag1.w = _583;
    bool _588 = f2.x > 2.0;
    bool _595;
    if (!_588)
    {
        _595 = h2.x > 2.0;
    }
    else
    {
        _595 = _588;
    }
    bvec4 jag2;
    jag2.x = _595;
    bool _599 = f2.y > 2.0;
    bool _606;
    if (!_599)
    {
        _606 = h2.y > 2.0;
    }
    else
    {
        _606 = _599;
    }
    jag2.y = _606;
    bool _610 = f2.z > 2.0;
    bool _617;
    if (!_610)
    {
        _617 = h2.z > 2.0;
    }
    else
    {
        _617 = _610;
    }
    jag2.z = _617;
    bool _621 = f2.w > 2.0;
    bool _628;
    if (!_621)
    {
        _628 = h2.w > 2.0;
    }
    else
    {
        _628 = _621;
    }
    jag2.w = _628;
    bool _634 = f2.x > 4.0;
    bool _641;
    if (!_634)
    {
        _641 = h2.x > 4.0;
    }
    else
    {
        _641 = _634;
    }
    bvec4 jag3;
    jag3.x = _641;
    bool _645 = f2.y > 4.0;
    bool _652;
    if (!_645)
    {
        _652 = h2.y > 4.0;
    }
    else
    {
        _652 = _645;
    }
    jag3.y = _652;
    bool _656 = f2.z > 4.0;
    bool _663;
    if (!_656)
    {
        _663 = h2.z > 4.0;
    }
    else
    {
        _663 = _656;
    }
    jag3.z = _663;
    bool _667 = f2.w > 4.0;
    bool _674;
    if (!_667)
    {
        _674 = h2.w > 4.0;
    }
    else
    {
        _674 = _667;
    }
    jag3.w = _674;
    bool _679 = pe.x == 7.0;
    bool _687;
    if (!_679)
    {
        _687 = pe.x == 8.0;
    }
    else
    {
        _687 = _679;
    }
    highp float _688;
    if (_687)
    {
        highp float _693;
        if (jag3.x)
        {
            _693 = pe.x;
        }
        else
        {
            _693 = pe.x - 2.0;
        }
        _688 = _693;
    }
    else
    {
        _688 = pe.x;
    }
    pe.x = _688;
    bool _710 = pe.y == 7.0;
    bool _717;
    if (!_710)
    {
        _717 = pe.y == 8.0;
    }
    else
    {
        _717 = _710;
    }
    highp float _718;
    if (_717)
    {
        highp float _723;
        if (jag3.y)
        {
            _723 = pe.y;
        }
        else
        {
            _723 = pe.y - 2.0;
        }
        _718 = _723;
    }
    else
    {
        _718 = pe.y;
    }
    pe.y = _718;
    bool _740 = pe.z == 7.0;
    bool _747;
    if (!_740)
    {
        _747 = pe.z == 8.0;
    }
    else
    {
        _747 = _740;
    }
    highp float _748;
    if (_747)
    {
        highp float _753;
        if (jag3.z)
        {
            _753 = pe.z;
        }
        else
        {
            _753 = pe.z - 2.0;
        }
        _748 = _753;
    }
    else
    {
        _748 = pe.z;
    }
    pe.z = _748;
    bool _770 = pe.w == 7.0;
    bool _777;
    if (!_770)
    {
        _777 = pe.w == 8.0;
    }
    else
    {
        _777 = _770;
    }
    highp float _778;
    if (_777)
    {
        highp float _783;
        if (jag3.w)
        {
            _783 = pe.w;
        }
        else
        {
            _783 = pe.w - 2.0;
        }
        _778 = _783;
    }
    else
    {
        _778 = pe.w;
    }
    pe.w = _778;
    bool _801 = pe.x == 5.0;
    bool _809;
    if (!_801)
    {
        _809 = pe.x == 6.0;
    }
    else
    {
        _809 = _801;
    }
    highp float _810;
    if (_809)
    {
        highp float _815;
        if (jag2.x)
        {
            _815 = pe.x;
        }
        else
        {
            _815 = pe.x - 2.0;
        }
        _810 = _815;
    }
    else
    {
        _810 = pe.x;
    }
    pe.x = _810;
    bool _832 = pe.y == 5.0;
    bool _839;
    if (!_832)
    {
        _839 = pe.y == 6.0;
    }
    else
    {
        _839 = _832;
    }
    highp float _840;
    if (_839)
    {
        highp float _845;
        if (jag2.y)
        {
            _845 = pe.y;
        }
        else
        {
            _845 = pe.y - 2.0;
        }
        _840 = _845;
    }
    else
    {
        _840 = pe.y;
    }
    pe.y = _840;
    bool _862 = pe.z == 5.0;
    bool _869;
    if (!_862)
    {
        _869 = pe.z == 6.0;
    }
    else
    {
        _869 = _862;
    }
    highp float _870;
    if (_869)
    {
        highp float _875;
        if (jag2.z)
        {
            _875 = pe.z;
        }
        else
        {
            _875 = pe.z - 2.0;
        }
        _870 = _875;
    }
    else
    {
        _870 = pe.z;
    }
    pe.z = _870;
    bool _892 = pe.w == 5.0;
    bool _899;
    if (!_892)
    {
        _899 = pe.w == 6.0;
    }
    else
    {
        _899 = _892;
    }
    highp float _900;
    if (_899)
    {
        highp float _905;
        if (jag2.w)
        {
            _905 = pe.w;
        }
        else
        {
            _905 = pe.w - 2.0;
        }
        _900 = _905;
    }
    else
    {
        _900 = pe.w;
    }
    pe.w = _900;
    highp vec4 param_10 = h;
    highp vec4 param_11 = i;
    highp vec4 param_12 = e;
    highp vec4 param_13 = h;
    bvec4 _929 = id(param_10, param_11, param_12, param_13);
    bool _930 = _929.x;
    bool _944;
    if (!_930)
    {
        highp vec4 param_14 = i4;
        highp vec4 param_15 = i;
        highp vec4 param_16 = f4;
        highp vec4 param_17 = i4;
        _944 = id(param_14, param_15, param_16, param_17).x;
    }
    else
    {
        _944 = _930;
    }
    bool _950;
    if (_944)
    {
        _950 = f2.x > 1.0;
    }
    else
    {
        _950 = _944;
    }
    bool _956;
    if (_950)
    {
        _956 = f1.x > 1.0;
    }
    else
    {
        _956 = _950;
    }
    bvec4 jag91;
    jag91.x = _956;
    highp vec4 param_18 = h;
    highp vec4 param_19 = i;
    highp vec4 param_20 = e;
    highp vec4 param_21 = h;
    bvec4 _966 = id(param_18, param_19, param_20, param_21);
    bool _967 = _966.y;
    bool _981;
    if (!_967)
    {
        highp vec4 param_22 = i4;
        highp vec4 param_23 = i;
        highp vec4 param_24 = f4;
        highp vec4 param_25 = i4;
        _981 = id(param_22, param_23, param_24, param_25).y;
    }
    else
    {
        _981 = _967;
    }
    bool _987;
    if (_981)
    {
        _987 = f2.y > 1.0;
    }
    else
    {
        _987 = _981;
    }
    bool _993;
    if (_987)
    {
        _993 = f1.y > 1.0;
    }
    else
    {
        _993 = _987;
    }
    jag91.y = _993;
    highp vec4 param_26 = h;
    highp vec4 param_27 = i;
    highp vec4 param_28 = e;
    highp vec4 param_29 = h;
    bvec4 _1003 = id(param_26, param_27, param_28, param_29);
    bool _1004 = _1003.z;
    bool _1018;
    if (!_1004)
    {
        highp vec4 param_30 = i4;
        highp vec4 param_31 = i;
        highp vec4 param_32 = f4;
        highp vec4 param_33 = i4;
        _1018 = id(param_30, param_31, param_32, param_33).z;
    }
    else
    {
        _1018 = _1004;
    }
    bool _1024;
    if (_1018)
    {
        _1024 = f2.z > 1.0;
    }
    else
    {
        _1024 = _1018;
    }
    bool _1030;
    if (_1024)
    {
        _1030 = f1.z > 1.0;
    }
    else
    {
        _1030 = _1024;
    }
    jag91.z = _1030;
    highp vec4 param_34 = h;
    highp vec4 param_35 = i;
    highp vec4 param_36 = e;
    highp vec4 param_37 = h;
    bvec4 _1040 = id(param_34, param_35, param_36, param_37);
    bool _1041 = _1040.w;
    bool _1055;
    if (!_1041)
    {
        highp vec4 param_38 = i4;
        highp vec4 param_39 = i;
        highp vec4 param_40 = f4;
        highp vec4 param_41 = i4;
        _1055 = id(param_38, param_39, param_40, param_41).w;
    }
    else
    {
        _1055 = _1041;
    }
    bool _1061;
    if (_1055)
    {
        _1061 = f2.w > 1.0;
    }
    else
    {
        _1061 = _1055;
    }
    bool _1067;
    if (_1061)
    {
        _1067 = f1.w > 1.0;
    }
    else
    {
        _1067 = _1061;
    }
    jag91.w = _1067;
    highp vec4 param_42 = f;
    highp vec4 param_43 = i;
    highp vec4 param_44 = e;
    highp vec4 param_45 = f;
    bvec4 _1078 = id(param_42, param_43, param_44, param_45);
    bool _1079 = _1078.x;
    bool _1093;
    if (!_1079)
    {
        highp vec4 param_46 = i5;
        highp vec4 param_47 = i;
        highp vec4 param_48 = h5;
        highp vec4 param_49 = i5;
        _1093 = id(param_46, param_47, param_48, param_49).x;
    }
    else
    {
        _1093 = _1079;
    }
    bool _1099;
    if (_1093)
    {
        _1099 = h2.x > 1.0;
    }
    else
    {
        _1099 = _1093;
    }
    bool _1105;
    if (_1099)
    {
        _1105 = h3.x > 1.0;
    }
    else
    {
        _1105 = _1099;
    }
    bvec4 jag92;
    jag92.x = _1105;
    highp vec4 param_50 = f;
    highp vec4 param_51 = i;
    highp vec4 param_52 = e;
    highp vec4 param_53 = f;
    bvec4 _1115 = id(param_50, param_51, param_52, param_53);
    bool _1116 = _1115.y;
    bool _1130;
    if (!_1116)
    {
        highp vec4 param_54 = i5;
        highp vec4 param_55 = i;
        highp vec4 param_56 = h5;
        highp vec4 param_57 = i5;
        _1130 = id(param_54, param_55, param_56, param_57).y;
    }
    else
    {
        _1130 = _1116;
    }
    bool _1136;
    if (_1130)
    {
        _1136 = h2.y > 1.0;
    }
    else
    {
        _1136 = _1130;
    }
    bool _1142;
    if (_1136)
    {
        _1142 = h3.y > 1.0;
    }
    else
    {
        _1142 = _1136;
    }
    jag92.y = _1142;
    highp vec4 param_58 = f;
    highp vec4 param_59 = i;
    highp vec4 param_60 = e;
    highp vec4 param_61 = f;
    bvec4 _1152 = id(param_58, param_59, param_60, param_61);
    bool _1153 = _1152.z;
    bool _1167;
    if (!_1153)
    {
        highp vec4 param_62 = i5;
        highp vec4 param_63 = i;
        highp vec4 param_64 = h5;
        highp vec4 param_65 = i5;
        _1167 = id(param_62, param_63, param_64, param_65).z;
    }
    else
    {
        _1167 = _1153;
    }
    bool _1173;
    if (_1167)
    {
        _1173 = h2.z > 1.0;
    }
    else
    {
        _1173 = _1167;
    }
    bool _1179;
    if (_1173)
    {
        _1179 = h3.z > 1.0;
    }
    else
    {
        _1179 = _1173;
    }
    jag92.z = _1179;
    highp vec4 param_66 = f;
    highp vec4 param_67 = i;
    highp vec4 param_68 = e;
    highp vec4 param_69 = f;
    bvec4 _1189 = id(param_66, param_67, param_68, param_69);
    bool _1190 = _1189.w;
    bool _1204;
    if (!_1190)
    {
        highp vec4 param_70 = i5;
        highp vec4 param_71 = i;
        highp vec4 param_72 = h5;
        highp vec4 param_73 = i5;
        _1204 = id(param_70, param_71, param_72, param_73).w;
    }
    else
    {
        _1204 = _1190;
    }
    bool _1210;
    if (_1204)
    {
        _1210 = h2.w > 1.0;
    }
    else
    {
        _1210 = _1204;
    }
    bool _1216;
    if (_1210)
    {
        _1216 = h3.w > 1.0;
    }
    else
    {
        _1216 = _1210;
    }
    jag92.w = _1216;
    highp vec4 param_74 = h;
    highp vec4 param_75 = g;
    highp vec4 param_76 = e;
    highp vec4 param_77 = g;
    bvec4 jag93 = rd(param_74, param_75, param_76, param_77);
    highp vec4 param_78 = f;
    highp vec4 param_79 = c;
    highp vec4 param_80 = e;
    highp vec4 param_81 = c;
    bvec4 jag94 = rd(param_78, param_79, param_80, param_81);
    bool _1243 = jag91.x && jag93.x;
    bool _1252;
    if (!_1243)
    {
        _1252 = jag92.x && jag94.x;
    }
    else
    {
        _1252 = _1243;
    }
    bvec4 jag9;
    jag9.x = !_1252;
    bool _1259 = jag91.y && jag93.y;
    bool _1268;
    if (!_1259)
    {
        _1268 = jag92.y && jag94.y;
    }
    else
    {
        _1268 = _1259;
    }
    jag9.y = !_1268;
    bool _1275 = jag91.z && jag93.z;
    bool _1284;
    if (!_1275)
    {
        _1284 = jag92.z && jag94.z;
    }
    else
    {
        _1284 = _1275;
    }
    jag9.z = !_1284;
    bool _1291 = jag91.w && jag93.w;
    bool _1300;
    if (!_1291)
    {
        _1300 = jag92.w && jag94.w;
    }
    else
    {
        _1300 = _1291;
    }
    jag9.w = !_1300;
    bool _1305 = pe.x == 0.0;
    bool _1318;
    if (!_1305)
    {
        _1318 = ((!nbrs.x) || jag1.x) && jag9.x;
    }
    else
    {
        _1318 = _1305;
    }
    highp float _1319;
    if (_1318)
    {
        _1319 = pe.x;
    }
    else
    {
        _1319 = 1.0;
    }
    pe.x = _1319;
    bool _1329 = pe.y == 0.0;
    bool _1342;
    if (!_1329)
    {
        _1342 = ((!nbrs.y) || jag1.y) && jag9.y;
    }
    else
    {
        _1342 = _1329;
    }
    highp float _1343;
    if (_1342)
    {
        _1343 = pe.y;
    }
    else
    {
        _1343 = 1.0;
    }
    pe.y = _1343;
    bool _1353 = pe.z == 0.0;
    bool _1366;
    if (!_1353)
    {
        _1366 = ((!nbrs.z) || jag1.z) && jag9.z;
    }
    else
    {
        _1366 = _1353;
    }
    highp float _1367;
    if (_1366)
    {
        _1367 = pe.z;
    }
    else
    {
        _1367 = 1.0;
    }
    pe.z = _1367;
    bool _1377 = pe.w == 0.0;
    bool _1390;
    if (!_1377)
    {
        _1390 = ((!nbrs.w) || jag1.w) && jag9.w;
    }
    else
    {
        _1390 = _1377;
    }
    highp float _1391;
    if (_1390)
    {
        _1391 = pe.w;
    }
    else
    {
        _1391 = 1.0;
    }
    pe.w = _1391;
    highp vec4 param_82 = pe;
    highp vec4 param_83 = vec4(255.0);
    FragColor = remapTo01(param_82, param_83);
}

