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
in highp vec2 t1;
layout(location = 0) out highp vec4 FragColor;

highp vec4 df(highp vec4 A, highp vec4 B)
{
    return abs(A - B);
}

bvec4 eq(highp vec4 A, highp vec4 B)
{
    highp vec4 param = A;
    highp vec4 param_1 = B;
    return lessThan(df(param, param_1), vec4(2.0));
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

bvec4 id(highp vec4 A, highp vec4 B, highp vec4 C, highp vec4 D)
{
    highp vec4 param = C;
    highp vec4 param_1 = D;
    highp vec4 param_2 = A;
    highp vec4 param_3 = B;
    return greaterThan(df(param, param_1), df(param_2, param_3));
}

highp vec4 remapTo01(highp vec4 v, highp vec4 high)
{
    return v / high;
}

void main()
{
    highp vec3 A3 = texture(Source, vTexCoord + (vec2(-1.0, -3.0) * t1)).xyz;
    highp vec3 B3 = texture(Source, vTexCoord + (vec2(0.0, -3.0) * t1)).xyz;
    highp vec3 C3 = texture(Source, vTexCoord + (vec2(1.0, -3.0) * t1)).xyz;
    highp vec3 A1 = texture(Source, vTexCoord + (vec2(-1.0, -2.0) * t1)).xyz;
    highp vec3 B1 = texture(Source, vTexCoord + (vec2(0.0, -2.0) * t1)).xyz;
    highp vec3 C1 = texture(Source, vTexCoord + (vec2(1.0, -2.0) * t1)).xyz;
    highp vec3 A2 = texture(Source, vTexCoord + (vec2(-3.0, -1.0) * t1)).xyz;
    highp vec3 A0 = texture(Source, vTexCoord + (vec2(-2.0, -1.0) * t1)).xyz;
    highp vec3 A = texture(Source, vTexCoord + (vec2(-1.0) * t1)).xyz;
    highp vec3 B = texture(Source, vTexCoord + (vec2(0.0, -1.0) * t1)).xyz;
    highp vec3 C = texture(Source, vTexCoord + (vec2(1.0, -1.0) * t1)).xyz;
    highp vec3 C4 = texture(Source, vTexCoord + (vec2(2.0, -1.0) * t1)).xyz;
    highp vec3 C6 = texture(Source, vTexCoord + (vec2(3.0, -1.0) * t1)).xyz;
    highp vec3 D2 = texture(Source, vTexCoord + (vec2(-3.0, 0.0) * t1)).xyz;
    highp vec3 D0 = texture(Source, vTexCoord + (vec2(-2.0, 0.0) * t1)).xyz;
    highp vec3 D = texture(Source, vTexCoord + (vec2(-1.0, 0.0) * t1)).xyz;
    highp vec3 E = texture(Source, vTexCoord + (vec2(0.0) * t1)).xyz;
    highp vec3 F = texture(Source, vTexCoord + (vec2(1.0, 0.0) * t1)).xyz;
    highp vec3 F4 = texture(Source, vTexCoord + (vec2(2.0, 0.0) * t1)).xyz;
    highp vec3 F6 = texture(Source, vTexCoord + (vec2(3.0, 0.0) * t1)).xyz;
    highp vec3 G2 = texture(Source, vTexCoord + (vec2(-3.0, 1.0) * t1)).xyz;
    highp vec3 G0 = texture(Source, vTexCoord + (vec2(-2.0, 1.0) * t1)).xyz;
    highp vec3 G = texture(Source, vTexCoord + (vec2(-1.0, 1.0) * t1)).xyz;
    highp vec3 H = texture(Source, vTexCoord + (vec2(0.0, 1.0) * t1)).xyz;
    highp vec3 I = texture(Source, vTexCoord + (vec2(1.0) * t1)).xyz;
    highp vec3 I4 = texture(Source, vTexCoord + (vec2(2.0, 1.0) * t1)).xyz;
    highp vec3 I6 = texture(Source, vTexCoord + (vec2(3.0, 1.0) * t1)).xyz;
    highp vec3 G5 = texture(Source, vTexCoord + (vec2(-1.0, 2.0) * t1)).xyz;
    highp vec3 H5 = texture(Source, vTexCoord + (vec2(0.0, 2.0) * t1)).xyz;
    highp vec3 I5 = texture(Source, vTexCoord + (vec2(1.0, 2.0) * t1)).xyz;
    highp vec3 G7 = texture(Source, vTexCoord + (vec2(-1.0, 3.0) * t1)).xyz;
    highp vec3 H7 = texture(Source, vTexCoord + (vec2(0.0, 3.0) * t1)).xyz;
    highp vec3 I7 = texture(Source, vTexCoord + (vec2(1.0, 3.0) * t1)).xyz;
    highp mat4x3 bdhf = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.499000012874603271484375), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4180000126361846923828125), vec3(0.114000000059604644775390625, 0.499000012874603271484375, -0.081299997866153717041015625)) * mat4x3(vec3(B), vec3(D), vec3(H), vec3(F));
    bdhf = mat4x3(vec3(abs(bdhf[0])), vec3(abs(bdhf[1])), vec3(abs(bdhf[2])), vec3(abs(bdhf[3])));
    highp vec4 b = vec3(4.0, 1.0, 2.0) * bdhf;
    bdhf = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.499000012874603271484375), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4180000126361846923828125), vec3(0.114000000059604644775390625, 0.499000012874603271484375, -0.081299997866153717041015625)) * mat4x3(vec3(C), vec3(A), vec3(G), vec3(I));
    bdhf = mat4x3(vec3(abs(bdhf[0])), vec3(abs(bdhf[1])), vec3(abs(bdhf[2])), vec3(abs(bdhf[3])));
    highp vec4 c = vec3(4.0, 1.0, 2.0) * bdhf;
    bdhf = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.499000012874603271484375), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4180000126361846923828125), vec3(0.114000000059604644775390625, 0.499000012874603271484375, -0.081299997866153717041015625)) * mat4x3(E, E, E, E);
    bdhf = mat4x3(vec3(abs(bdhf[0])), vec3(abs(bdhf[1])), vec3(abs(bdhf[2])), vec3(abs(bdhf[3])));
    highp vec4 e = vec3(4.0, 1.0, 2.0) * bdhf;
    highp vec4 d = b.yzwx;
    highp vec4 f = b.wxyz;
    highp vec4 g = c.zwxy;
    highp vec4 h = b.zwxy;
    highp vec4 i = c.wxyz;
    bdhf = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.499000012874603271484375), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4180000126361846923828125), vec3(0.114000000059604644775390625, 0.499000012874603271484375, -0.081299997866153717041015625)) * mat4x3(vec3(I4), vec3(C1), vec3(A0), vec3(G5));
    bdhf = mat4x3(vec3(abs(bdhf[0])), vec3(abs(bdhf[1])), vec3(abs(bdhf[2])), vec3(abs(bdhf[3])));
    highp vec4 i4 = vec3(4.0, 1.0, 2.0) * bdhf;
    bdhf = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.499000012874603271484375), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4180000126361846923828125), vec3(0.114000000059604644775390625, 0.499000012874603271484375, -0.081299997866153717041015625)) * mat4x3(vec3(I5), vec3(C4), vec3(A1), vec3(G0));
    bdhf = mat4x3(vec3(abs(bdhf[0])), vec3(abs(bdhf[1])), vec3(abs(bdhf[2])), vec3(abs(bdhf[3])));
    highp vec4 i5 = vec3(4.0, 1.0, 2.0) * bdhf;
    bdhf = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.499000012874603271484375), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4180000126361846923828125), vec3(0.114000000059604644775390625, 0.499000012874603271484375, -0.081299997866153717041015625)) * mat4x3(vec3(H5), vec3(F4), vec3(B1), vec3(D0));
    bdhf = mat4x3(vec3(abs(bdhf[0])), vec3(abs(bdhf[1])), vec3(abs(bdhf[2])), vec3(abs(bdhf[3])));
    highp vec4 h5 = vec3(4.0, 1.0, 2.0) * bdhf;
    highp vec4 f4 = h5.yzwx;
    highp vec4 c1 = i4.yzwx;
    highp vec4 g0 = i5.wxyz;
    highp vec4 b1 = h5.zwxy;
    highp vec4 d0 = h5.wxyz;
    bdhf = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.499000012874603271484375), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4180000126361846923828125), vec3(0.114000000059604644775390625, 0.499000012874603271484375, -0.081299997866153717041015625)) * mat4x3(vec3(I6), vec3(C3), vec3(A2), vec3(G7));
    bdhf = mat4x3(vec3(abs(bdhf[0])), vec3(abs(bdhf[1])), vec3(abs(bdhf[2])), vec3(abs(bdhf[3])));
    highp vec4 i6 = vec3(4.0, 1.0, 2.0) * bdhf;
    bdhf = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.499000012874603271484375), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4180000126361846923828125), vec3(0.114000000059604644775390625, 0.499000012874603271484375, -0.081299997866153717041015625)) * mat4x3(vec3(I7), vec3(C6), vec3(A3), vec3(G2));
    bdhf = mat4x3(vec3(abs(bdhf[0])), vec3(abs(bdhf[1])), vec3(abs(bdhf[2])), vec3(abs(bdhf[3])));
    highp vec4 i7 = vec3(4.0, 1.0, 2.0) * bdhf;
    bdhf = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.499000012874603271484375), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4180000126361846923828125), vec3(0.114000000059604644775390625, 0.499000012874603271484375, -0.081299997866153717041015625)) * mat4x3(vec3(H7), vec3(F6), vec3(B3), vec3(D2));
    bdhf = mat4x3(vec3(abs(bdhf[0])), vec3(abs(bdhf[1])), vec3(abs(bdhf[2])), vec3(abs(bdhf[3])));
    highp vec4 h7 = vec3(4.0, 1.0, 2.0) * bdhf;
    highp vec4 f6 = h7.yzwx;
    highp vec4 c3 = i6.yzwx;
    highp vec4 g2 = i7.wxyz;
    highp vec4 b3 = h7.zwxy;
    highp vec4 d2 = h7.wxyz;
    bool _966 = e.x != f.x;
    bool _974;
    if (_966)
    {
        _974 = e.x != h.x;
    }
    else
    {
        _974 = _966;
    }
    bvec4 interp_restriction_lv1;
    interp_restriction_lv1.x = _974;
    bool _982 = e.y != f.y;
    bool _990;
    if (_982)
    {
        _990 = e.y != h.y;
    }
    else
    {
        _990 = _982;
    }
    interp_restriction_lv1.y = _990;
    bool _997 = e.z != f.z;
    bool _1005;
    if (_997)
    {
        _1005 = e.z != h.z;
    }
    else
    {
        _1005 = _997;
    }
    interp_restriction_lv1.z = _1005;
    bool _1012 = e.w != f.w;
    bool _1020;
    if (_1012)
    {
        _1020 = e.w != h.w;
    }
    else
    {
        _1020 = _1012;
    }
    interp_restriction_lv1.w = _1020;
    bool _1027 = e.x != g.x;
    bool _1035;
    if (_1027)
    {
        _1035 = d.x != g.x;
    }
    else
    {
        _1035 = _1027;
    }
    bool _1054;
    if (_1035)
    {
        highp vec4 param = e;
        highp vec4 param_1 = d;
        bvec4 _1042 = eq(param, param_1);
        bool _1043 = _1042.x;
        bool _1053;
        if (!_1043)
        {
            highp vec4 param_2 = h;
            highp vec4 param_3 = g;
            _1053 = eq(param_2, param_3).x;
        }
        else
        {
            _1053 = _1043;
        }
        _1054 = _1053;
    }
    else
    {
        _1054 = _1035;
    }
    bvec4 interp_restriction_lv2_left;
    interp_restriction_lv2_left.x = _1054;
    bool _1060 = e.y != g.y;
    bool _1068;
    if (_1060)
    {
        _1068 = d.y != g.y;
    }
    else
    {
        _1068 = _1060;
    }
    bool _1087;
    if (_1068)
    {
        highp vec4 param_4 = e;
        highp vec4 param_5 = d;
        bvec4 _1075 = eq(param_4, param_5);
        bool _1076 = _1075.y;
        bool _1086;
        if (!_1076)
        {
            highp vec4 param_6 = h;
            highp vec4 param_7 = g;
            _1086 = eq(param_6, param_7).y;
        }
        else
        {
            _1086 = _1076;
        }
        _1087 = _1086;
    }
    else
    {
        _1087 = _1068;
    }
    interp_restriction_lv2_left.y = _1087;
    bool _1093 = e.z != g.z;
    bool _1101;
    if (_1093)
    {
        _1101 = d.z != g.z;
    }
    else
    {
        _1101 = _1093;
    }
    bool _1120;
    if (_1101)
    {
        highp vec4 param_8 = e;
        highp vec4 param_9 = d;
        bvec4 _1108 = eq(param_8, param_9);
        bool _1109 = _1108.z;
        bool _1119;
        if (!_1109)
        {
            highp vec4 param_10 = h;
            highp vec4 param_11 = g;
            _1119 = eq(param_10, param_11).z;
        }
        else
        {
            _1119 = _1109;
        }
        _1120 = _1119;
    }
    else
    {
        _1120 = _1101;
    }
    interp_restriction_lv2_left.z = _1120;
    bool _1126 = e.w != g.w;
    bool _1134;
    if (_1126)
    {
        _1134 = d.w != g.w;
    }
    else
    {
        _1134 = _1126;
    }
    bool _1153;
    if (_1134)
    {
        highp vec4 param_12 = e;
        highp vec4 param_13 = d;
        bvec4 _1141 = eq(param_12, param_13);
        bool _1142 = _1141.w;
        bool _1152;
        if (!_1142)
        {
            highp vec4 param_14 = h;
            highp vec4 param_15 = g;
            _1152 = eq(param_14, param_15).w;
        }
        else
        {
            _1152 = _1142;
        }
        _1153 = _1152;
    }
    else
    {
        _1153 = _1134;
    }
    interp_restriction_lv2_left.w = _1153;
    bool _1160 = e.x != c.x;
    bool _1168;
    if (_1160)
    {
        _1168 = b.x != c.x;
    }
    else
    {
        _1168 = _1160;
    }
    bool _1187;
    if (_1168)
    {
        highp vec4 param_16 = e;
        highp vec4 param_17 = b;
        bvec4 _1175 = eq(param_16, param_17);
        bool _1176 = _1175.x;
        bool _1186;
        if (!_1176)
        {
            highp vec4 param_18 = f;
            highp vec4 param_19 = c;
            _1186 = eq(param_18, param_19).x;
        }
        else
        {
            _1186 = _1176;
        }
        _1187 = _1186;
    }
    else
    {
        _1187 = _1168;
    }
    bvec4 interp_restriction_lv2_up;
    interp_restriction_lv2_up.x = _1187;
    bool _1193 = e.y != c.y;
    bool _1201;
    if (_1193)
    {
        _1201 = b.y != c.y;
    }
    else
    {
        _1201 = _1193;
    }
    bool _1220;
    if (_1201)
    {
        highp vec4 param_20 = e;
        highp vec4 param_21 = b;
        bvec4 _1208 = eq(param_20, param_21);
        bool _1209 = _1208.y;
        bool _1219;
        if (!_1209)
        {
            highp vec4 param_22 = f;
            highp vec4 param_23 = c;
            _1219 = eq(param_22, param_23).y;
        }
        else
        {
            _1219 = _1209;
        }
        _1220 = _1219;
    }
    else
    {
        _1220 = _1201;
    }
    interp_restriction_lv2_up.y = _1220;
    bool _1226 = e.z != c.z;
    bool _1234;
    if (_1226)
    {
        _1234 = b.z != c.z;
    }
    else
    {
        _1234 = _1226;
    }
    bool _1253;
    if (_1234)
    {
        highp vec4 param_24 = e;
        highp vec4 param_25 = b;
        bvec4 _1241 = eq(param_24, param_25);
        bool _1242 = _1241.z;
        bool _1252;
        if (!_1242)
        {
            highp vec4 param_26 = f;
            highp vec4 param_27 = c;
            _1252 = eq(param_26, param_27).z;
        }
        else
        {
            _1252 = _1242;
        }
        _1253 = _1252;
    }
    else
    {
        _1253 = _1234;
    }
    interp_restriction_lv2_up.z = _1253;
    bool _1259 = e.w != c.w;
    bool _1267;
    if (_1259)
    {
        _1267 = b.w != c.w;
    }
    else
    {
        _1267 = _1259;
    }
    bool _1286;
    if (_1267)
    {
        highp vec4 param_28 = e;
        highp vec4 param_29 = b;
        bvec4 _1274 = eq(param_28, param_29);
        bool _1275 = _1274.w;
        bool _1285;
        if (!_1275)
        {
            highp vec4 param_30 = f;
            highp vec4 param_31 = c;
            _1285 = eq(param_30, param_31).w;
        }
        else
        {
            _1285 = _1275;
        }
        _1286 = _1285;
    }
    else
    {
        _1286 = _1267;
    }
    interp_restriction_lv2_up.w = _1286;
    bool _1293 = e.x != g0.x;
    bool _1301;
    if (_1293)
    {
        _1301 = d0.x != g0.x;
    }
    else
    {
        _1301 = _1293;
    }
    bool _1320;
    if (_1301)
    {
        highp vec4 param_32 = d;
        highp vec4 param_33 = d0;
        bvec4 _1308 = eq(param_32, param_33);
        bool _1309 = _1308.x;
        bool _1319;
        if (!_1309)
        {
            highp vec4 param_34 = g;
            highp vec4 param_35 = g0;
            _1319 = eq(param_34, param_35).x;
        }
        else
        {
            _1319 = _1309;
        }
        _1320 = _1319;
    }
    else
    {
        _1320 = _1301;
    }
    bvec4 interp_restriction_lv3_left;
    interp_restriction_lv3_left.x = _1320;
    bool _1326 = e.y != g0.y;
    bool _1334;
    if (_1326)
    {
        _1334 = d0.y != g0.y;
    }
    else
    {
        _1334 = _1326;
    }
    bool _1353;
    if (_1334)
    {
        highp vec4 param_36 = d;
        highp vec4 param_37 = d0;
        bvec4 _1341 = eq(param_36, param_37);
        bool _1342 = _1341.y;
        bool _1352;
        if (!_1342)
        {
            highp vec4 param_38 = g;
            highp vec4 param_39 = g0;
            _1352 = eq(param_38, param_39).y;
        }
        else
        {
            _1352 = _1342;
        }
        _1353 = _1352;
    }
    else
    {
        _1353 = _1334;
    }
    interp_restriction_lv3_left.y = _1353;
    bool _1359 = e.z != g0.z;
    bool _1367;
    if (_1359)
    {
        _1367 = d0.z != g0.z;
    }
    else
    {
        _1367 = _1359;
    }
    bool _1386;
    if (_1367)
    {
        highp vec4 param_40 = d;
        highp vec4 param_41 = d0;
        bvec4 _1374 = eq(param_40, param_41);
        bool _1375 = _1374.z;
        bool _1385;
        if (!_1375)
        {
            highp vec4 param_42 = g;
            highp vec4 param_43 = g0;
            _1385 = eq(param_42, param_43).z;
        }
        else
        {
            _1385 = _1375;
        }
        _1386 = _1385;
    }
    else
    {
        _1386 = _1367;
    }
    interp_restriction_lv3_left.z = _1386;
    bool _1392 = e.w != g0.w;
    bool _1400;
    if (_1392)
    {
        _1400 = d0.w != g0.w;
    }
    else
    {
        _1400 = _1392;
    }
    bool _1419;
    if (_1400)
    {
        highp vec4 param_44 = d;
        highp vec4 param_45 = d0;
        bvec4 _1407 = eq(param_44, param_45);
        bool _1408 = _1407.w;
        bool _1418;
        if (!_1408)
        {
            highp vec4 param_46 = g;
            highp vec4 param_47 = g0;
            _1418 = eq(param_46, param_47).w;
        }
        else
        {
            _1418 = _1408;
        }
        _1419 = _1418;
    }
    else
    {
        _1419 = _1400;
    }
    interp_restriction_lv3_left.w = _1419;
    bool _1426 = e.x != c1.x;
    bool _1434;
    if (_1426)
    {
        _1434 = b1.x != c1.x;
    }
    else
    {
        _1434 = _1426;
    }
    bool _1453;
    if (_1434)
    {
        highp vec4 param_48 = b;
        highp vec4 param_49 = b1;
        bvec4 _1441 = eq(param_48, param_49);
        bool _1442 = _1441.x;
        bool _1452;
        if (!_1442)
        {
            highp vec4 param_50 = c;
            highp vec4 param_51 = c1;
            _1452 = eq(param_50, param_51).x;
        }
        else
        {
            _1452 = _1442;
        }
        _1453 = _1452;
    }
    else
    {
        _1453 = _1434;
    }
    bvec4 interp_restriction_lv3_up;
    interp_restriction_lv3_up.x = _1453;
    bool _1459 = e.y != c1.y;
    bool _1467;
    if (_1459)
    {
        _1467 = b1.y != c1.y;
    }
    else
    {
        _1467 = _1459;
    }
    bool _1486;
    if (_1467)
    {
        highp vec4 param_52 = b;
        highp vec4 param_53 = b1;
        bvec4 _1474 = eq(param_52, param_53);
        bool _1475 = _1474.y;
        bool _1485;
        if (!_1475)
        {
            highp vec4 param_54 = c;
            highp vec4 param_55 = c1;
            _1485 = eq(param_54, param_55).y;
        }
        else
        {
            _1485 = _1475;
        }
        _1486 = _1485;
    }
    else
    {
        _1486 = _1467;
    }
    interp_restriction_lv3_up.y = _1486;
    bool _1492 = e.z != c1.z;
    bool _1500;
    if (_1492)
    {
        _1500 = b1.z != c1.z;
    }
    else
    {
        _1500 = _1492;
    }
    bool _1519;
    if (_1500)
    {
        highp vec4 param_56 = b;
        highp vec4 param_57 = b1;
        bvec4 _1507 = eq(param_56, param_57);
        bool _1508 = _1507.z;
        bool _1518;
        if (!_1508)
        {
            highp vec4 param_58 = c;
            highp vec4 param_59 = c1;
            _1518 = eq(param_58, param_59).z;
        }
        else
        {
            _1518 = _1508;
        }
        _1519 = _1518;
    }
    else
    {
        _1519 = _1500;
    }
    interp_restriction_lv3_up.z = _1519;
    bool _1525 = e.w != c1.w;
    bool _1533;
    if (_1525)
    {
        _1533 = b1.w != c1.w;
    }
    else
    {
        _1533 = _1525;
    }
    bool _1552;
    if (_1533)
    {
        highp vec4 param_60 = b;
        highp vec4 param_61 = b1;
        bvec4 _1540 = eq(param_60, param_61);
        bool _1541 = _1540.w;
        bool _1551;
        if (!_1541)
        {
            highp vec4 param_62 = c;
            highp vec4 param_63 = c1;
            _1551 = eq(param_62, param_63).w;
        }
        else
        {
            _1551 = _1541;
        }
        _1552 = _1551;
    }
    else
    {
        _1552 = _1533;
    }
    interp_restriction_lv3_up.w = _1552;
    bool _1559 = e.x != g2.x;
    bool _1567;
    if (_1559)
    {
        _1567 = d2.x != g2.x;
    }
    else
    {
        _1567 = _1559;
    }
    bool _1586;
    if (_1567)
    {
        highp vec4 param_64 = d0;
        highp vec4 param_65 = d2;
        bvec4 _1574 = eq(param_64, param_65);
        bool _1575 = _1574.x;
        bool _1585;
        if (!_1575)
        {
            highp vec4 param_66 = g0;
            highp vec4 param_67 = g2;
            _1585 = eq(param_66, param_67).x;
        }
        else
        {
            _1585 = _1575;
        }
        _1586 = _1585;
    }
    else
    {
        _1586 = _1567;
    }
    bvec4 interp_restriction_lv4_left;
    interp_restriction_lv4_left.x = _1586;
    bool _1592 = e.y != g2.y;
    bool _1600;
    if (_1592)
    {
        _1600 = d2.y != g2.y;
    }
    else
    {
        _1600 = _1592;
    }
    bool _1619;
    if (_1600)
    {
        highp vec4 param_68 = d0;
        highp vec4 param_69 = d2;
        bvec4 _1607 = eq(param_68, param_69);
        bool _1608 = _1607.y;
        bool _1618;
        if (!_1608)
        {
            highp vec4 param_70 = g0;
            highp vec4 param_71 = g2;
            _1618 = eq(param_70, param_71).y;
        }
        else
        {
            _1618 = _1608;
        }
        _1619 = _1618;
    }
    else
    {
        _1619 = _1600;
    }
    interp_restriction_lv4_left.y = _1619;
    bool _1625 = e.z != g2.z;
    bool _1633;
    if (_1625)
    {
        _1633 = d2.z != g2.z;
    }
    else
    {
        _1633 = _1625;
    }
    bool _1652;
    if (_1633)
    {
        highp vec4 param_72 = d0;
        highp vec4 param_73 = d2;
        bvec4 _1640 = eq(param_72, param_73);
        bool _1641 = _1640.z;
        bool _1651;
        if (!_1641)
        {
            highp vec4 param_74 = g0;
            highp vec4 param_75 = g2;
            _1651 = eq(param_74, param_75).z;
        }
        else
        {
            _1651 = _1641;
        }
        _1652 = _1651;
    }
    else
    {
        _1652 = _1633;
    }
    interp_restriction_lv4_left.z = _1652;
    bool _1658 = e.w != g2.w;
    bool _1666;
    if (_1658)
    {
        _1666 = d2.w != g2.w;
    }
    else
    {
        _1666 = _1658;
    }
    bool _1685;
    if (_1666)
    {
        highp vec4 param_76 = d0;
        highp vec4 param_77 = d2;
        bvec4 _1673 = eq(param_76, param_77);
        bool _1674 = _1673.w;
        bool _1684;
        if (!_1674)
        {
            highp vec4 param_78 = g0;
            highp vec4 param_79 = g2;
            _1684 = eq(param_78, param_79).w;
        }
        else
        {
            _1684 = _1674;
        }
        _1685 = _1684;
    }
    else
    {
        _1685 = _1666;
    }
    interp_restriction_lv4_left.w = _1685;
    bool _1692 = e.x != c3.x;
    bool _1700;
    if (_1692)
    {
        _1700 = b3.x != c3.x;
    }
    else
    {
        _1700 = _1692;
    }
    bool _1719;
    if (_1700)
    {
        highp vec4 param_80 = b1;
        highp vec4 param_81 = b3;
        bvec4 _1707 = eq(param_80, param_81);
        bool _1708 = _1707.x;
        bool _1718;
        if (!_1708)
        {
            highp vec4 param_82 = c1;
            highp vec4 param_83 = c3;
            _1718 = eq(param_82, param_83).x;
        }
        else
        {
            _1718 = _1708;
        }
        _1719 = _1718;
    }
    else
    {
        _1719 = _1700;
    }
    bvec4 interp_restriction_lv4_up;
    interp_restriction_lv4_up.x = _1719;
    bool _1725 = e.y != c3.y;
    bool _1733;
    if (_1725)
    {
        _1733 = b3.y != c3.y;
    }
    else
    {
        _1733 = _1725;
    }
    bool _1752;
    if (_1733)
    {
        highp vec4 param_84 = b1;
        highp vec4 param_85 = b3;
        bvec4 _1740 = eq(param_84, param_85);
        bool _1741 = _1740.y;
        bool _1751;
        if (!_1741)
        {
            highp vec4 param_86 = c1;
            highp vec4 param_87 = c3;
            _1751 = eq(param_86, param_87).y;
        }
        else
        {
            _1751 = _1741;
        }
        _1752 = _1751;
    }
    else
    {
        _1752 = _1733;
    }
    interp_restriction_lv4_up.y = _1752;
    bool _1758 = e.z != c3.z;
    bool _1766;
    if (_1758)
    {
        _1766 = b3.z != c3.z;
    }
    else
    {
        _1766 = _1758;
    }
    bool _1785;
    if (_1766)
    {
        highp vec4 param_88 = b1;
        highp vec4 param_89 = b3;
        bvec4 _1773 = eq(param_88, param_89);
        bool _1774 = _1773.z;
        bool _1784;
        if (!_1774)
        {
            highp vec4 param_90 = c1;
            highp vec4 param_91 = c3;
            _1784 = eq(param_90, param_91).z;
        }
        else
        {
            _1784 = _1774;
        }
        _1785 = _1784;
    }
    else
    {
        _1785 = _1766;
    }
    interp_restriction_lv4_up.z = _1785;
    bool _1791 = e.w != c3.w;
    bool _1799;
    if (_1791)
    {
        _1799 = b3.w != c3.w;
    }
    else
    {
        _1799 = _1791;
    }
    bool _1818;
    if (_1799)
    {
        highp vec4 param_92 = b1;
        highp vec4 param_93 = b3;
        bvec4 _1806 = eq(param_92, param_93);
        bool _1807 = _1806.w;
        bool _1817;
        if (!_1807)
        {
            highp vec4 param_94 = c1;
            highp vec4 param_95 = c3;
            _1817 = eq(param_94, param_95).w;
        }
        else
        {
            _1817 = _1807;
        }
        _1818 = _1817;
    }
    else
    {
        _1818 = _1799;
    }
    interp_restriction_lv4_up.w = _1818;
    highp vec4 param_96 = e;
    highp vec4 param_97 = c;
    highp vec4 param_98 = g;
    highp vec4 param_99 = i;
    highp vec4 param_100 = h5;
    highp vec4 param_101 = f4;
    highp vec4 param_102 = h;
    highp vec4 param_103 = f;
    highp vec4 wd1 = weighted_distance(param_96, param_97, param_98, param_99, param_100, param_101, param_102, param_103);
    highp vec4 param_104 = h;
    highp vec4 param_105 = d;
    highp vec4 param_106 = i5;
    highp vec4 param_107 = f;
    highp vec4 param_108 = i4;
    highp vec4 param_109 = b;
    highp vec4 param_110 = e;
    highp vec4 param_111 = i;
    highp vec4 wd2 = weighted_distance(param_104, param_105, param_106, param_107, param_108, param_109, param_110, param_111);
    bvec4 edr0;
    edr0.x = (wd1.x <= wd2.x) && interp_restriction_lv1.x;
    edr0.y = (wd1.y <= wd2.y) && interp_restriction_lv1.y;
    edr0.z = (wd1.z <= wd2.z) && interp_restriction_lv1.z;
    edr0.w = (wd1.w <= wd2.w) && interp_restriction_lv1.w;
    bool _1901 = (wd1.x < wd2.x) && interp_restriction_lv1.x;
    bool _1970;
    if (_1901)
    {
        highp vec4 param_112 = f;
        highp vec4 param_113 = b;
        bool _1910 = !eq(param_112, param_113).x;
        bool _1924;
        if (_1910)
        {
            highp vec4 param_114 = f;
            highp vec4 param_115 = c;
            highp vec4 param_116 = f;
            highp vec4 param_117 = b;
            _1924 = !id(param_114, param_115, param_116, param_117).x;
        }
        else
        {
            _1924 = _1910;
        }
        bool _1949;
        if (!_1924)
        {
            highp vec4 param_118 = h;
            highp vec4 param_119 = d;
            bool _1934 = !eq(param_118, param_119).x;
            bool _1948;
            if (_1934)
            {
                highp vec4 param_120 = h;
                highp vec4 param_121 = g;
                highp vec4 param_122 = h;
                highp vec4 param_123 = d;
                _1948 = !id(param_120, param_121, param_122, param_123).x;
            }
            else
            {
                _1948 = _1934;
            }
            _1949 = _1948;
        }
        else
        {
            _1949 = _1924;
        }
        bool _1959;
        if (!_1949)
        {
            highp vec4 param_124 = e;
            highp vec4 param_125 = g;
            _1959 = eq(param_124, param_125).x;
        }
        else
        {
            _1959 = _1949;
        }
        bool _1969;
        if (!_1959)
        {
            highp vec4 param_126 = e;
            highp vec4 param_127 = c;
            _1969 = eq(param_126, param_127).x;
        }
        else
        {
            _1969 = _1959;
        }
        _1970 = _1969;
    }
    else
    {
        _1970 = _1901;
    }
    bvec4 edr;
    edr.x = _1970;
    bool _1979 = (wd1.y < wd2.y) && interp_restriction_lv1.y;
    bool _2048;
    if (_1979)
    {
        highp vec4 param_128 = f;
        highp vec4 param_129 = b;
        bool _1988 = !eq(param_128, param_129).y;
        bool _2002;
        if (_1988)
        {
            highp vec4 param_130 = f;
            highp vec4 param_131 = c;
            highp vec4 param_132 = f;
            highp vec4 param_133 = b;
            _2002 = !id(param_130, param_131, param_132, param_133).y;
        }
        else
        {
            _2002 = _1988;
        }
        bool _2027;
        if (!_2002)
        {
            highp vec4 param_134 = h;
            highp vec4 param_135 = d;
            bool _2012 = !eq(param_134, param_135).y;
            bool _2026;
            if (_2012)
            {
                highp vec4 param_136 = h;
                highp vec4 param_137 = g;
                highp vec4 param_138 = h;
                highp vec4 param_139 = d;
                _2026 = !id(param_136, param_137, param_138, param_139).y;
            }
            else
            {
                _2026 = _2012;
            }
            _2027 = _2026;
        }
        else
        {
            _2027 = _2002;
        }
        bool _2037;
        if (!_2027)
        {
            highp vec4 param_140 = e;
            highp vec4 param_141 = g;
            _2037 = eq(param_140, param_141).y;
        }
        else
        {
            _2037 = _2027;
        }
        bool _2047;
        if (!_2037)
        {
            highp vec4 param_142 = e;
            highp vec4 param_143 = c;
            _2047 = eq(param_142, param_143).y;
        }
        else
        {
            _2047 = _2037;
        }
        _2048 = _2047;
    }
    else
    {
        _2048 = _1979;
    }
    edr.y = _2048;
    bool _2057 = (wd1.z < wd2.z) && interp_restriction_lv1.z;
    bool _2126;
    if (_2057)
    {
        highp vec4 param_144 = f;
        highp vec4 param_145 = b;
        bool _2066 = !eq(param_144, param_145).z;
        bool _2080;
        if (_2066)
        {
            highp vec4 param_146 = f;
            highp vec4 param_147 = c;
            highp vec4 param_148 = f;
            highp vec4 param_149 = b;
            _2080 = !id(param_146, param_147, param_148, param_149).z;
        }
        else
        {
            _2080 = _2066;
        }
        bool _2105;
        if (!_2080)
        {
            highp vec4 param_150 = h;
            highp vec4 param_151 = d;
            bool _2090 = !eq(param_150, param_151).z;
            bool _2104;
            if (_2090)
            {
                highp vec4 param_152 = h;
                highp vec4 param_153 = g;
                highp vec4 param_154 = h;
                highp vec4 param_155 = d;
                _2104 = !id(param_152, param_153, param_154, param_155).z;
            }
            else
            {
                _2104 = _2090;
            }
            _2105 = _2104;
        }
        else
        {
            _2105 = _2080;
        }
        bool _2115;
        if (!_2105)
        {
            highp vec4 param_156 = e;
            highp vec4 param_157 = g;
            _2115 = eq(param_156, param_157).z;
        }
        else
        {
            _2115 = _2105;
        }
        bool _2125;
        if (!_2115)
        {
            highp vec4 param_158 = e;
            highp vec4 param_159 = c;
            _2125 = eq(param_158, param_159).z;
        }
        else
        {
            _2125 = _2115;
        }
        _2126 = _2125;
    }
    else
    {
        _2126 = _2057;
    }
    edr.z = _2126;
    bool _2135 = (wd1.w < wd2.w) && interp_restriction_lv1.w;
    bool _2204;
    if (_2135)
    {
        highp vec4 param_160 = f;
        highp vec4 param_161 = b;
        bool _2144 = !eq(param_160, param_161).w;
        bool _2158;
        if (_2144)
        {
            highp vec4 param_162 = f;
            highp vec4 param_163 = c;
            highp vec4 param_164 = f;
            highp vec4 param_165 = b;
            _2158 = !id(param_162, param_163, param_164, param_165).w;
        }
        else
        {
            _2158 = _2144;
        }
        bool _2183;
        if (!_2158)
        {
            highp vec4 param_166 = h;
            highp vec4 param_167 = d;
            bool _2168 = !eq(param_166, param_167).w;
            bool _2182;
            if (_2168)
            {
                highp vec4 param_168 = h;
                highp vec4 param_169 = g;
                highp vec4 param_170 = h;
                highp vec4 param_171 = d;
                _2182 = !id(param_168, param_169, param_170, param_171).w;
            }
            else
            {
                _2182 = _2168;
            }
            _2183 = _2182;
        }
        else
        {
            _2183 = _2158;
        }
        bool _2193;
        if (!_2183)
        {
            highp vec4 param_172 = e;
            highp vec4 param_173 = g;
            _2193 = eq(param_172, param_173).w;
        }
        else
        {
            _2193 = _2183;
        }
        bool _2203;
        if (!_2193)
        {
            highp vec4 param_174 = e;
            highp vec4 param_175 = c;
            _2203 = eq(param_174, param_175).w;
        }
        else
        {
            _2203 = _2193;
        }
        _2204 = _2203;
    }
    else
    {
        _2204 = _2135;
    }
    edr.w = _2204;
    highp vec4 param_176 = f;
    highp vec4 param_177 = g;
    highp vec4 param_178 = h;
    highp vec4 param_179 = c;
    bvec4 edr_left;
    edr_left.x = (((2.0 * df(param_176, param_177).x) <= df(param_178, param_179).x) && interp_restriction_lv2_left.x) && edr.x;
    highp vec4 param_180 = f;
    highp vec4 param_181 = g;
    highp vec4 param_182 = h;
    highp vec4 param_183 = c;
    edr_left.y = (((2.0 * df(param_180, param_181).y) <= df(param_182, param_183).y) && interp_restriction_lv2_left.y) && edr.y;
    highp vec4 param_184 = f;
    highp vec4 param_185 = g;
    highp vec4 param_186 = h;
    highp vec4 param_187 = c;
    edr_left.z = (((2.0 * df(param_184, param_185).z) <= df(param_186, param_187).z) && interp_restriction_lv2_left.z) && edr.z;
    highp vec4 param_188 = f;
    highp vec4 param_189 = g;
    highp vec4 param_190 = h;
    highp vec4 param_191 = c;
    edr_left.w = (((2.0 * df(param_188, param_189).w) <= df(param_190, param_191).w) && interp_restriction_lv2_left.w) && edr.w;
    highp vec4 param_192 = f;
    highp vec4 param_193 = g;
    highp vec4 param_194 = h;
    highp vec4 param_195 = c;
    bvec4 edr_up;
    edr_up.x = ((df(param_192, param_193).x >= (2.0 * df(param_194, param_195).x)) && interp_restriction_lv2_up.x) && edr.x;
    highp vec4 param_196 = f;
    highp vec4 param_197 = g;
    highp vec4 param_198 = h;
    highp vec4 param_199 = c;
    edr_up.y = ((df(param_196, param_197).y >= (2.0 * df(param_198, param_199).y)) && interp_restriction_lv2_up.y) && edr.y;
    highp vec4 param_200 = f;
    highp vec4 param_201 = g;
    highp vec4 param_202 = h;
    highp vec4 param_203 = c;
    edr_up.z = ((df(param_200, param_201).z >= (2.0 * df(param_202, param_203).z)) && interp_restriction_lv2_up.z) && edr.z;
    highp vec4 param_204 = f;
    highp vec4 param_205 = g;
    highp vec4 param_206 = h;
    highp vec4 param_207 = c;
    edr_up.w = ((df(param_204, param_205).w >= (2.0 * df(param_206, param_207).w)) && interp_restriction_lv2_up.w) && edr.w;
    highp vec4 param_208 = f;
    highp vec4 param_209 = g0;
    highp vec4 param_210 = h;
    highp vec4 param_211 = c1;
    bvec4 edr3_left;
    edr3_left.x = (((4.0 * df(param_208, param_209).x) <= df(param_210, param_211).x) && interp_restriction_lv3_left.x) && edr_left.x;
    highp vec4 param_212 = f;
    highp vec4 param_213 = g0;
    highp vec4 param_214 = h;
    highp vec4 param_215 = c1;
    edr3_left.y = (((4.0 * df(param_212, param_213).y) <= df(param_214, param_215).y) && interp_restriction_lv3_left.y) && edr_left.y;
    highp vec4 param_216 = f;
    highp vec4 param_217 = g0;
    highp vec4 param_218 = h;
    highp vec4 param_219 = c1;
    edr3_left.w = (((4.0 * df(param_216, param_217).w) <= df(param_218, param_219).w) && interp_restriction_lv3_left.w) && edr_left.w;
    highp vec4 param_220 = f;
    highp vec4 param_221 = g0;
    highp vec4 param_222 = h;
    highp vec4 param_223 = c1;
    edr3_left.z = (((4.0 * df(param_220, param_221).z) <= df(param_222, param_223).z) && interp_restriction_lv3_left.z) && edr_left.z;
    highp vec4 param_224 = f;
    highp vec4 param_225 = g0;
    highp vec4 param_226 = h;
    highp vec4 param_227 = c1;
    bvec4 edr3_up;
    edr3_up.x = ((df(param_224, param_225).x >= (4.0 * df(param_226, param_227).x)) && interp_restriction_lv3_up.x) && edr_up.x;
    highp vec4 param_228 = f;
    highp vec4 param_229 = g0;
    highp vec4 param_230 = h;
    highp vec4 param_231 = c1;
    edr3_up.y = ((df(param_228, param_229).y >= (4.0 * df(param_230, param_231).y)) && interp_restriction_lv3_up.y) && edr_up.y;
    highp vec4 param_232 = f;
    highp vec4 param_233 = g0;
    highp vec4 param_234 = h;
    highp vec4 param_235 = c1;
    edr3_up.w = ((df(param_232, param_233).w >= (4.0 * df(param_234, param_235).w)) && interp_restriction_lv3_up.w) && edr_up.w;
    highp vec4 param_236 = f;
    highp vec4 param_237 = g0;
    highp vec4 param_238 = h;
    highp vec4 param_239 = c1;
    edr3_up.z = ((df(param_236, param_237).z >= (4.0 * df(param_238, param_239).z)) && interp_restriction_lv3_up.z) && edr_up.z;
    highp vec4 param_240 = f;
    highp vec4 param_241 = g2;
    highp vec4 param_242 = h;
    highp vec4 param_243 = c3;
    bvec4 edr4_left;
    edr4_left.x = (((4.0 * df(param_240, param_241).x) <= df(param_242, param_243).x) && interp_restriction_lv4_left.x) && edr3_left.x;
    highp vec4 param_244 = f;
    highp vec4 param_245 = g2;
    highp vec4 param_246 = h;
    highp vec4 param_247 = c3;
    edr4_left.y = (((4.0 * df(param_244, param_245).y) <= df(param_246, param_247).y) && interp_restriction_lv4_left.y) && edr3_left.y;
    highp vec4 param_248 = f;
    highp vec4 param_249 = g2;
    highp vec4 param_250 = h;
    highp vec4 param_251 = c3;
    edr4_left.z = (((4.0 * df(param_248, param_249).z) <= df(param_250, param_251).z) && interp_restriction_lv4_left.z) && edr3_left.z;
    highp vec4 param_252 = f;
    highp vec4 param_253 = g2;
    highp vec4 param_254 = h;
    highp vec4 param_255 = c3;
    edr4_left.w = (((4.0 * df(param_252, param_253).w) <= df(param_254, param_255).w) && interp_restriction_lv4_left.w) && edr3_left.w;
    highp vec4 param_256 = f;
    highp vec4 param_257 = g2;
    highp vec4 param_258 = h;
    highp vec4 param_259 = c3;
    bvec4 edr4_up;
    edr4_up.x = ((df(param_256, param_257).x >= (4.0 * df(param_258, param_259).x)) && interp_restriction_lv4_up.x) && edr3_up.x;
    highp vec4 param_260 = f;
    highp vec4 param_261 = g2;
    highp vec4 param_262 = h;
    highp vec4 param_263 = c3;
    edr4_up.y = ((df(param_260, param_261).y >= (4.0 * df(param_262, param_263).y)) && interp_restriction_lv4_up.y) && edr3_up.y;
    highp vec4 param_264 = f;
    highp vec4 param_265 = g2;
    highp vec4 param_266 = h;
    highp vec4 param_267 = c3;
    edr4_up.z = ((df(param_264, param_265).z >= (4.0 * df(param_266, param_267).z)) && interp_restriction_lv4_up.z) && edr3_up.z;
    highp vec4 param_268 = f;
    highp vec4 param_269 = g2;
    highp vec4 param_270 = h;
    highp vec4 param_271 = c3;
    edr4_up.w = ((df(param_268, param_269).w >= (4.0 * df(param_270, param_271).w)) && interp_restriction_lv4_up.w) && edr3_up.w;
    bool _2724;
    if (edr4_left.x)
    {
        _2724 = !edr4_up.x;
    }
    else
    {
        _2724 = edr4_left.x;
    }
    highp float _2725;
    if (_2724)
    {
        _2725 = 8.0;
    }
    else
    {
        bool _2737;
        if (edr4_up.x)
        {
            _2737 = !edr4_left.x;
        }
        else
        {
            _2737 = edr4_up.x;
        }
        highp float _2738;
        if (_2737)
        {
            _2738 = 7.0;
        }
        else
        {
            bool _2750;
            if (edr3_left.x)
            {
                _2750 = !edr3_up.x;
            }
            else
            {
                _2750 = edr3_left.x;
            }
            highp float _2751;
            if (_2750)
            {
                _2751 = 6.0;
            }
            else
            {
                bool _2763;
                if (edr3_up.x)
                {
                    _2763 = !edr3_left.x;
                }
                else
                {
                    _2763 = edr3_up.x;
                }
                highp float _2764;
                if (_2763)
                {
                    _2764 = 5.0;
                }
                else
                {
                    bool _2776;
                    if (edr_left.x)
                    {
                        _2776 = !edr_up.x;
                    }
                    else
                    {
                        _2776 = edr_left.x;
                    }
                    highp float _2777;
                    if (_2776)
                    {
                        _2777 = 4.0;
                    }
                    else
                    {
                        bool _2788;
                        if (edr_up.x)
                        {
                            _2788 = !edr_left.x;
                        }
                        else
                        {
                            _2788 = edr_up.x;
                        }
                        highp float _2789;
                        if (_2788)
                        {
                            _2789 = 3.0;
                        }
                        else
                        {
                            highp float _2795;
                            if (edr.x)
                            {
                                _2795 = 2.0;
                            }
                            else
                            {
                                _2795 = float(edr0.x);
                            }
                            _2789 = _2795;
                        }
                        _2777 = _2789;
                    }
                    _2764 = _2777;
                }
                _2751 = _2764;
            }
            _2738 = _2751;
        }
        _2725 = _2738;
    }
    highp vec4 info;
    info.x = _2725;
    bool _2817;
    if (edr4_left.y)
    {
        _2817 = !edr4_up.y;
    }
    else
    {
        _2817 = edr4_left.y;
    }
    highp float _2818;
    if (_2817)
    {
        _2818 = 8.0;
    }
    else
    {
        bool _2829;
        if (edr4_up.y)
        {
            _2829 = !edr4_left.y;
        }
        else
        {
            _2829 = edr4_up.y;
        }
        highp float _2830;
        if (_2829)
        {
            _2830 = 7.0;
        }
        else
        {
            bool _2841;
            if (edr3_left.y)
            {
                _2841 = !edr3_up.y;
            }
            else
            {
                _2841 = edr3_left.y;
            }
            highp float _2842;
            if (_2841)
            {
                _2842 = 6.0;
            }
            else
            {
                bool _2853;
                if (edr3_up.y)
                {
                    _2853 = !edr3_left.y;
                }
                else
                {
                    _2853 = edr3_up.y;
                }
                highp float _2854;
                if (_2853)
                {
                    _2854 = 5.0;
                }
                else
                {
                    bool _2865;
                    if (edr_left.y)
                    {
                        _2865 = !edr_up.y;
                    }
                    else
                    {
                        _2865 = edr_left.y;
                    }
                    highp float _2866;
                    if (_2865)
                    {
                        _2866 = 4.0;
                    }
                    else
                    {
                        bool _2877;
                        if (edr_up.y)
                        {
                            _2877 = !edr_left.y;
                        }
                        else
                        {
                            _2877 = edr_up.y;
                        }
                        highp float _2878;
                        if (_2877)
                        {
                            _2878 = 3.0;
                        }
                        else
                        {
                            highp float _2884;
                            if (edr.y)
                            {
                                _2884 = 2.0;
                            }
                            else
                            {
                                _2884 = float(edr0.y);
                            }
                            _2878 = _2884;
                        }
                        _2866 = _2878;
                    }
                    _2854 = _2866;
                }
                _2842 = _2854;
            }
            _2830 = _2842;
        }
        _2818 = _2830;
    }
    info.y = _2818;
    bool _2906;
    if (edr4_left.z)
    {
        _2906 = !edr4_up.z;
    }
    else
    {
        _2906 = edr4_left.z;
    }
    highp float _2907;
    if (_2906)
    {
        _2907 = 8.0;
    }
    else
    {
        bool _2918;
        if (edr4_up.z)
        {
            _2918 = !edr4_left.z;
        }
        else
        {
            _2918 = edr4_up.z;
        }
        highp float _2919;
        if (_2918)
        {
            _2919 = 7.0;
        }
        else
        {
            bool _2930;
            if (edr3_left.z)
            {
                _2930 = !edr3_up.z;
            }
            else
            {
                _2930 = edr3_left.z;
            }
            highp float _2931;
            if (_2930)
            {
                _2931 = 6.0;
            }
            else
            {
                bool _2942;
                if (edr3_up.z)
                {
                    _2942 = !edr3_left.z;
                }
                else
                {
                    _2942 = edr3_up.z;
                }
                highp float _2943;
                if (_2942)
                {
                    _2943 = 5.0;
                }
                else
                {
                    bool _2954;
                    if (edr_left.z)
                    {
                        _2954 = !edr_up.z;
                    }
                    else
                    {
                        _2954 = edr_left.z;
                    }
                    highp float _2955;
                    if (_2954)
                    {
                        _2955 = 4.0;
                    }
                    else
                    {
                        bool _2966;
                        if (edr_up.z)
                        {
                            _2966 = !edr_left.z;
                        }
                        else
                        {
                            _2966 = edr_up.z;
                        }
                        highp float _2967;
                        if (_2966)
                        {
                            _2967 = 3.0;
                        }
                        else
                        {
                            highp float _2973;
                            if (edr.z)
                            {
                                _2973 = 2.0;
                            }
                            else
                            {
                                _2973 = float(edr0.z);
                            }
                            _2967 = _2973;
                        }
                        _2955 = _2967;
                    }
                    _2943 = _2955;
                }
                _2931 = _2943;
            }
            _2919 = _2931;
        }
        _2907 = _2919;
    }
    info.z = _2907;
    bool _2995;
    if (edr4_left.w)
    {
        _2995 = !edr4_up.w;
    }
    else
    {
        _2995 = edr4_left.w;
    }
    highp float _2996;
    if (_2995)
    {
        _2996 = 8.0;
    }
    else
    {
        bool _3007;
        if (edr4_up.w)
        {
            _3007 = !edr4_left.w;
        }
        else
        {
            _3007 = edr4_up.w;
        }
        highp float _3008;
        if (_3007)
        {
            _3008 = 7.0;
        }
        else
        {
            bool _3019;
            if (edr3_left.w)
            {
                _3019 = !edr3_up.w;
            }
            else
            {
                _3019 = edr3_left.w;
            }
            highp float _3020;
            if (_3019)
            {
                _3020 = 6.0;
            }
            else
            {
                bool _3031;
                if (edr3_up.w)
                {
                    _3031 = !edr3_left.w;
                }
                else
                {
                    _3031 = edr3_up.w;
                }
                highp float _3032;
                if (_3031)
                {
                    _3032 = 5.0;
                }
                else
                {
                    bool _3043;
                    if (edr_left.w)
                    {
                        _3043 = !edr_up.w;
                    }
                    else
                    {
                        _3043 = edr_left.w;
                    }
                    highp float _3044;
                    if (_3043)
                    {
                        _3044 = 4.0;
                    }
                    else
                    {
                        bool _3055;
                        if (edr_up.w)
                        {
                            _3055 = !edr_left.w;
                        }
                        else
                        {
                            _3055 = edr_up.w;
                        }
                        highp float _3056;
                        if (_3055)
                        {
                            _3056 = 3.0;
                        }
                        else
                        {
                            highp float _3062;
                            if (edr.w)
                            {
                                _3062 = 2.0;
                            }
                            else
                            {
                                _3062 = float(edr0.w);
                            }
                            _3056 = _3062;
                        }
                        _3044 = _3056;
                    }
                    _3032 = _3044;
                }
                _3020 = _3032;
            }
            _3008 = _3020;
        }
        _2996 = _3008;
    }
    info.w = _2996;
    highp vec4 param_272 = info;
    highp vec4 param_273 = vec4(255.0);
    FragColor = remapTo01(param_272, param_273);
}

