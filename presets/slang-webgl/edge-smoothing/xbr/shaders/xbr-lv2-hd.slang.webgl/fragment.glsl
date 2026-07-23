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
    highp float XBR_Y_WEIGHT;
    highp float XBR_EQ_THRESHOLD;
    highp float XBR_LV1_COEFFICIENT;
    highp float XBR_LV2_COEFFICIENT;
    highp float XBR_RES;
    highp float XBR_SCALE;
    highp float XBR_TEX;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec4 t1;
layout(location = 0) out highp vec4 FragColor;
highp vec4 delta;
highp vec4 delta_l;
highp vec4 delta_u;

highp vec4 df(highp vec4 A, highp vec4 B)
{
    return abs(A - B);
}

bvec4 eq(highp vec4 A, highp vec4 B)
{
    highp vec4 param = A;
    highp vec4 param_1 = B;
    return lessThan(df(param, param_1), vec4(params.XBR_EQ_THRESHOLD));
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

highp float c_df(highp vec3 c1, highp vec3 c2)
{
    highp vec3 df_1 = abs(c1 - c2);
    return (df_1.x + df_1.y) + df_1.z;
}

void main()
{
    delta = vec4(1.0 / params.XBR_SCALE, 1.0 / params.XBR_SCALE, 1.0 / params.XBR_SCALE, 1.0 / params.XBR_SCALE);
    delta_l = vec4(0.5 / params.XBR_SCALE, 1.0 / params.XBR_SCALE, 0.5 / params.XBR_SCALE, 1.0 / params.XBR_SCALE);
    delta_u = delta_l.yxwz;
    highp vec4 delta_1 = vec4(1.0 / params.XBR_SCALE, 1.0 / params.XBR_SCALE, 1.0 / params.XBR_SCALE, 1.0 / params.XBR_SCALE);
    highp vec4 deltaL = vec4(0.5 / params.XBR_SCALE, 1.0 / params.XBR_SCALE, 0.5 / params.XBR_SCALE, 1.0 / params.XBR_SCALE);
    highp vec4 deltaU = deltaL.yxwz;
    highp vec2 fp = fract((vTexCoord * params.SourceSize.xy) / vec2(params.XBR_RES));
    highp vec2 tex = ((floor((vTexCoord * params.SourceSize.xy) / vec2(params.XBR_RES)) + vec2(0.5)) * params.XBR_RES) / params.SourceSize.xy;
    highp vec2 dx = t1.xy;
    highp vec2 dy = t1.zw;
    highp vec3 A = texture(Source, (vTexCoord - dx) - dy).xyz;
    highp vec3 B = texture(Source, vTexCoord - dy).xyz;
    highp vec3 C = texture(Source, (vTexCoord + dx) - dy).xyz;
    highp vec3 D = texture(Source, vTexCoord - dx).xyz;
    highp vec3 E = texture(Source, vTexCoord).xyz;
    highp vec3 F = texture(Source, vTexCoord + dx).xyz;
    highp vec3 G = texture(Source, (vTexCoord - dx) + dy).xyz;
    highp vec3 H = texture(Source, vTexCoord + dy).xyz;
    highp vec3 I = texture(Source, (vTexCoord + dx) + dy).xyz;
    highp vec3 A1 = texture(Source, (vTexCoord - dx) - (dy * 2.0)).xyz;
    highp vec3 B1 = texture(Source, vTexCoord - (dy * 2.0)).xyz;
    highp vec3 C1 = texture(Source, (vTexCoord + dx) - (dy * 2.0)).xyz;
    highp vec3 G5 = texture(Source, (vTexCoord - dx) + (dy * 2.0)).xyz;
    highp vec3 H5 = texture(Source, vTexCoord + (dy * 2.0)).xyz;
    highp vec3 I5 = texture(Source, (vTexCoord + dx) + (dy * 2.0)).xyz;
    highp vec3 A0 = texture(Source, (vTexCoord - (dx * 2.0)) - dy).xyz;
    highp vec3 D0 = texture(Source, vTexCoord - (dx * 2.0)).xyz;
    highp vec3 G0 = texture(Source, (vTexCoord - (dx * 2.0)) + dy).xyz;
    highp vec3 C4 = texture(Source, (vTexCoord + (dx * 2.0)) - dy).xyz;
    highp vec3 F4 = texture(Source, vTexCoord + (dx * 2.0)).xyz;
    highp vec3 I4 = texture(Source, (vTexCoord + (dx * 2.0)) + dy).xyz;
    highp vec3 F6 = texture(Source, ((tex + dx) + (dx * params.XBR_TEX)) + (dy * params.XBR_TEX)).xyz;
    highp vec3 F7 = texture(Source, ((tex + dx) + (dx * params.XBR_TEX)) - (dy * params.XBR_TEX)).xyz;
    highp vec3 F8 = texture(Source, ((tex + dx) - (dx * params.XBR_TEX)) - (dy * params.XBR_TEX)).xyz;
    highp vec3 F9 = texture(Source, ((tex + dx) - (dx * params.XBR_TEX)) + (dy * params.XBR_TEX)).xyz;
    highp vec3 B6 = texture(Source, ((tex + (dx * params.XBR_TEX)) + (dy * params.XBR_TEX)) - dy).xyz;
    highp vec3 B7 = texture(Source, ((tex + (dx * params.XBR_TEX)) - (dy * params.XBR_TEX)) - dy).xyz;
    highp vec3 B8 = texture(Source, ((tex - (dx * params.XBR_TEX)) - (dy * params.XBR_TEX)) - dy).xyz;
    highp vec3 B9 = texture(Source, ((tex - (dx * params.XBR_TEX)) + (dy * params.XBR_TEX)) - dy).xyz;
    highp vec3 D6 = texture(Source, ((tex - dx) + (dx * params.XBR_TEX)) + (dy * params.XBR_TEX)).xyz;
    highp vec3 D7 = texture(Source, ((tex - dx) + (dx * params.XBR_TEX)) - (dy * params.XBR_TEX)).xyz;
    highp vec3 D8 = texture(Source, ((tex - dx) - (dx * params.XBR_TEX)) - (dy * params.XBR_TEX)).xyz;
    highp vec3 D9 = texture(Source, ((tex - dx) - (dx * params.XBR_TEX)) + (dy * params.XBR_TEX)).xyz;
    highp vec3 H6 = texture(Source, ((tex + (dx * params.XBR_TEX)) + (dy * params.XBR_TEX)) + dy).xyz;
    highp vec3 H7 = texture(Source, ((tex + (dx * params.XBR_TEX)) - (dy * params.XBR_TEX)) + dy).xyz;
    highp vec3 H8 = texture(Source, ((tex - (dx * params.XBR_TEX)) - (dy * params.XBR_TEX)) + dy).xyz;
    highp vec3 H9 = texture(Source, ((tex - (dx * params.XBR_TEX)) + (dy * params.XBR_TEX)) + dy).xyz;
    highp float y_weight = params.XBR_Y_WEIGHT;
    highp vec4 b = (vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875) * y_weight) * mat4x3(vec3(B), vec3(D), vec3(H), vec3(F));
    highp vec4 c = (vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875) * y_weight) * mat4x3(vec3(C), vec3(A), vec3(G), vec3(I));
    highp vec4 e = (vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875) * y_weight) * mat4x3(E, E, E, E);
    highp vec4 d = b.yzwx;
    highp vec4 f = b.wxyz;
    highp vec4 g = c.zwxy;
    highp vec4 h = b.zwxy;
    highp vec4 i = c.wxyz;
    highp vec4 i4 = (vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875) * y_weight) * mat4x3(vec3(I4), vec3(C1), vec3(A0), vec3(G5));
    highp vec4 i5 = (vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875) * y_weight) * mat4x3(vec3(I5), vec3(C4), vec3(A1), vec3(G0));
    highp vec4 h5 = (vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875) * y_weight) * mat4x3(vec3(H5), vec3(F4), vec3(B1), vec3(D0));
    highp vec4 f4 = h5.yzwx;
    highp vec4 f0 = (vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875) * y_weight) * mat4x3(vec3(F6), vec3(B6), vec3(D6), vec3(H6));
    highp vec4 f1 = (vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875) * y_weight) * mat4x3(vec3(F7), vec3(B7), vec3(D7), vec3(H7));
    highp vec4 f2 = (vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875) * y_weight) * mat4x3(vec3(F8), vec3(B8), vec3(D8), vec3(H8));
    highp vec4 f3 = (vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875) * y_weight) * mat4x3(vec3(F9), vec3(B9), vec3(D9), vec3(H9));
    highp vec4 h0 = f0.wxyz;
    highp vec4 h1 = f1.wxyz;
    highp vec4 h2 = f2.wxyz;
    highp vec4 h3 = f3.wxyz;
    highp vec4 fx = (vec4(1.0, -1.0, -1.0, 1.0) * fp.y) + (vec4(1.0, 1.0, -1.0, -1.0) * fp.x);
    highp vec4 fx_left = (vec4(1.0, -1.0, -1.0, 1.0) * fp.y) + (vec4(0.5, 2.0, -0.5, -2.0) * fp.x);
    highp vec4 fx_up = (vec4(1.0, -1.0, -1.0, 1.0) * fp.y) + (vec4(2.0, 0.5, -2.0, -0.5) * fp.x);
    bool _994 = f0.x == f1.x;
    bool _1002;
    if (_994)
    {
        _1002 = f1.x == f2.x;
    }
    else
    {
        _1002 = _994;
    }
    bool _1010;
    if (_1002)
    {
        _1010 = f2.x == f3.x;
    }
    else
    {
        _1010 = _1002;
    }
    bool _1034;
    if (_1010)
    {
        bool _1017 = h0.x == h1.x;
        bool _1025;
        if (_1017)
        {
            _1025 = h1.x == h2.x;
        }
        else
        {
            _1025 = _1017;
        }
        bool _1033;
        if (_1025)
        {
            _1033 = h2.x == h3.x;
        }
        else
        {
            _1033 = _1025;
        }
        _1034 = _1033;
    }
    else
    {
        _1034 = _1010;
    }
    bvec4 block_3d;
    block_3d.x = _1034;
    bool _1041 = f0.y == f1.y;
    bool _1049;
    if (_1041)
    {
        _1049 = f1.y == f2.y;
    }
    else
    {
        _1049 = _1041;
    }
    bool _1057;
    if (_1049)
    {
        _1057 = f2.y == f3.y;
    }
    else
    {
        _1057 = _1049;
    }
    bool _1081;
    if (_1057)
    {
        bool _1064 = h0.y == h1.y;
        bool _1072;
        if (_1064)
        {
            _1072 = h1.y == h2.y;
        }
        else
        {
            _1072 = _1064;
        }
        bool _1080;
        if (_1072)
        {
            _1080 = h2.y == h3.y;
        }
        else
        {
            _1080 = _1072;
        }
        _1081 = _1080;
    }
    else
    {
        _1081 = _1057;
    }
    block_3d.y = _1081;
    bool _1087 = f0.z == f1.z;
    bool _1095;
    if (_1087)
    {
        _1095 = f1.z == f2.z;
    }
    else
    {
        _1095 = _1087;
    }
    bool _1103;
    if (_1095)
    {
        _1103 = f2.z == f3.z;
    }
    else
    {
        _1103 = _1095;
    }
    bool _1127;
    if (_1103)
    {
        bool _1110 = h0.z == h1.z;
        bool _1118;
        if (_1110)
        {
            _1118 = h1.z == h2.z;
        }
        else
        {
            _1118 = _1110;
        }
        bool _1126;
        if (_1118)
        {
            _1126 = h2.z == h3.z;
        }
        else
        {
            _1126 = _1118;
        }
        _1127 = _1126;
    }
    else
    {
        _1127 = _1103;
    }
    block_3d.z = _1127;
    bool _1134 = f0.w == f1.w;
    bool _1142;
    if (_1134)
    {
        _1142 = f1.w == f2.w;
    }
    else
    {
        _1142 = _1134;
    }
    bool _1150;
    if (_1142)
    {
        _1150 = f2.w == f3.w;
    }
    else
    {
        _1150 = _1142;
    }
    bool _1174;
    if (_1150)
    {
        bool _1157 = h0.w == h1.w;
        bool _1165;
        if (_1157)
        {
            _1165 = h1.w == h2.w;
        }
        else
        {
            _1165 = _1157;
        }
        bool _1173;
        if (_1165)
        {
            _1173 = h2.w == h3.w;
        }
        else
        {
            _1173 = _1165;
        }
        _1174 = _1173;
    }
    else
    {
        _1174 = _1150;
    }
    block_3d.w = _1174;
    bool _1182 = e.x != f.x;
    bool _1190;
    if (_1182)
    {
        _1190 = e.x != h.x;
    }
    else
    {
        _1190 = _1182;
    }
    bool _1193 = _1190 && block_3d.x;
    bvec4 interp_restriction_lv0;
    interp_restriction_lv0.x = _1193;
    bvec4 interp_restriction_lv1;
    interp_restriction_lv1.x = _1193;
    bool _1200 = e.y != f.y;
    bool _1208;
    if (_1200)
    {
        _1208 = e.y != h.y;
    }
    else
    {
        _1208 = _1200;
    }
    bool _1211 = _1208 && block_3d.y;
    interp_restriction_lv0.y = _1211;
    interp_restriction_lv1.y = _1211;
    bool _1218 = e.z != f.z;
    bool _1226;
    if (_1218)
    {
        _1226 = e.z != h.z;
    }
    else
    {
        _1226 = _1218;
    }
    bool _1229 = _1226 && block_3d.z;
    interp_restriction_lv0.z = _1229;
    interp_restriction_lv1.z = _1229;
    bool _1236 = e.w != f.w;
    bool _1244;
    if (_1236)
    {
        _1244 = e.w != h.w;
    }
    else
    {
        _1244 = _1236;
    }
    bool _1247 = _1244 && block_3d.w;
    interp_restriction_lv0.w = _1247;
    interp_restriction_lv1.w = _1247;
    bool _1363;
    if (interp_restriction_lv0.x)
    {
        highp vec4 param = f;
        highp vec4 param_1 = b;
        bool _1260 = !eq(param, param_1).x;
        bool _1270;
        if (_1260)
        {
            highp vec4 param_2 = f;
            highp vec4 param_3 = c;
            _1270 = !eq(param_2, param_3).x;
        }
        else
        {
            _1270 = _1260;
        }
        bool _1291;
        if (!_1270)
        {
            highp vec4 param_4 = h;
            highp vec4 param_5 = d;
            bool _1280 = !eq(param_4, param_5).x;
            bool _1290;
            if (_1280)
            {
                highp vec4 param_6 = h;
                highp vec4 param_7 = g;
                _1290 = !eq(param_6, param_7).x;
            }
            else
            {
                _1290 = _1280;
            }
            _1291 = _1290;
        }
        else
        {
            _1291 = _1270;
        }
        bool _1342;
        if (!_1291)
        {
            highp vec4 param_8 = e;
            highp vec4 param_9 = i;
            bvec4 _1299 = eq(param_8, param_9);
            bool _1300 = _1299.x;
            bool _1341;
            if (_1300)
            {
                highp vec4 param_10 = f;
                highp vec4 param_11 = f4;
                bool _1309 = !eq(param_10, param_11).x;
                bool _1319;
                if (_1309)
                {
                    highp vec4 param_12 = f;
                    highp vec4 param_13 = i4;
                    _1319 = !eq(param_12, param_13).x;
                }
                else
                {
                    _1319 = _1309;
                }
                bool _1340;
                if (!_1319)
                {
                    highp vec4 param_14 = h;
                    highp vec4 param_15 = h5;
                    bool _1329 = !eq(param_14, param_15).x;
                    bool _1339;
                    if (_1329)
                    {
                        highp vec4 param_16 = h;
                        highp vec4 param_17 = i5;
                        _1339 = !eq(param_16, param_17).x;
                    }
                    else
                    {
                        _1339 = _1329;
                    }
                    _1340 = _1339;
                }
                else
                {
                    _1340 = _1319;
                }
                _1341 = _1340;
            }
            else
            {
                _1341 = _1300;
            }
            _1342 = _1341;
        }
        else
        {
            _1342 = _1291;
        }
        bool _1352;
        if (!_1342)
        {
            highp vec4 param_18 = e;
            highp vec4 param_19 = g;
            _1352 = eq(param_18, param_19).x;
        }
        else
        {
            _1352 = _1342;
        }
        bool _1362;
        if (!_1352)
        {
            highp vec4 param_20 = e;
            highp vec4 param_21 = c;
            _1362 = eq(param_20, param_21).x;
        }
        else
        {
            _1362 = _1352;
        }
        _1363 = _1362;
    }
    else
    {
        _1363 = interp_restriction_lv0.x;
    }
    interp_restriction_lv1.x = _1363;
    bool _1478;
    if (interp_restriction_lv0.y)
    {
        highp vec4 param_22 = f;
        highp vec4 param_23 = b;
        bool _1375 = !eq(param_22, param_23).y;
        bool _1385;
        if (_1375)
        {
            highp vec4 param_24 = f;
            highp vec4 param_25 = c;
            _1385 = !eq(param_24, param_25).y;
        }
        else
        {
            _1385 = _1375;
        }
        bool _1406;
        if (!_1385)
        {
            highp vec4 param_26 = h;
            highp vec4 param_27 = d;
            bool _1395 = !eq(param_26, param_27).y;
            bool _1405;
            if (_1395)
            {
                highp vec4 param_28 = h;
                highp vec4 param_29 = g;
                _1405 = !eq(param_28, param_29).y;
            }
            else
            {
                _1405 = _1395;
            }
            _1406 = _1405;
        }
        else
        {
            _1406 = _1385;
        }
        bool _1457;
        if (!_1406)
        {
            highp vec4 param_30 = e;
            highp vec4 param_31 = i;
            bvec4 _1414 = eq(param_30, param_31);
            bool _1415 = _1414.y;
            bool _1456;
            if (_1415)
            {
                highp vec4 param_32 = f;
                highp vec4 param_33 = f4;
                bool _1424 = !eq(param_32, param_33).y;
                bool _1434;
                if (_1424)
                {
                    highp vec4 param_34 = f;
                    highp vec4 param_35 = i4;
                    _1434 = !eq(param_34, param_35).y;
                }
                else
                {
                    _1434 = _1424;
                }
                bool _1455;
                if (!_1434)
                {
                    highp vec4 param_36 = h;
                    highp vec4 param_37 = h5;
                    bool _1444 = !eq(param_36, param_37).y;
                    bool _1454;
                    if (_1444)
                    {
                        highp vec4 param_38 = h;
                        highp vec4 param_39 = i5;
                        _1454 = !eq(param_38, param_39).y;
                    }
                    else
                    {
                        _1454 = _1444;
                    }
                    _1455 = _1454;
                }
                else
                {
                    _1455 = _1434;
                }
                _1456 = _1455;
            }
            else
            {
                _1456 = _1415;
            }
            _1457 = _1456;
        }
        else
        {
            _1457 = _1406;
        }
        bool _1467;
        if (!_1457)
        {
            highp vec4 param_40 = e;
            highp vec4 param_41 = g;
            _1467 = eq(param_40, param_41).y;
        }
        else
        {
            _1467 = _1457;
        }
        bool _1477;
        if (!_1467)
        {
            highp vec4 param_42 = e;
            highp vec4 param_43 = c;
            _1477 = eq(param_42, param_43).y;
        }
        else
        {
            _1477 = _1467;
        }
        _1478 = _1477;
    }
    else
    {
        _1478 = interp_restriction_lv0.y;
    }
    interp_restriction_lv1.y = _1478;
    bool _1593;
    if (interp_restriction_lv0.z)
    {
        highp vec4 param_44 = f;
        highp vec4 param_45 = b;
        bool _1490 = !eq(param_44, param_45).z;
        bool _1500;
        if (_1490)
        {
            highp vec4 param_46 = f;
            highp vec4 param_47 = c;
            _1500 = !eq(param_46, param_47).z;
        }
        else
        {
            _1500 = _1490;
        }
        bool _1521;
        if (!_1500)
        {
            highp vec4 param_48 = h;
            highp vec4 param_49 = d;
            bool _1510 = !eq(param_48, param_49).z;
            bool _1520;
            if (_1510)
            {
                highp vec4 param_50 = h;
                highp vec4 param_51 = g;
                _1520 = !eq(param_50, param_51).z;
            }
            else
            {
                _1520 = _1510;
            }
            _1521 = _1520;
        }
        else
        {
            _1521 = _1500;
        }
        bool _1572;
        if (!_1521)
        {
            highp vec4 param_52 = e;
            highp vec4 param_53 = i;
            bvec4 _1529 = eq(param_52, param_53);
            bool _1530 = _1529.z;
            bool _1571;
            if (_1530)
            {
                highp vec4 param_54 = f;
                highp vec4 param_55 = f4;
                bool _1539 = !eq(param_54, param_55).z;
                bool _1549;
                if (_1539)
                {
                    highp vec4 param_56 = f;
                    highp vec4 param_57 = i4;
                    _1549 = !eq(param_56, param_57).z;
                }
                else
                {
                    _1549 = _1539;
                }
                bool _1570;
                if (!_1549)
                {
                    highp vec4 param_58 = h;
                    highp vec4 param_59 = h5;
                    bool _1559 = !eq(param_58, param_59).z;
                    bool _1569;
                    if (_1559)
                    {
                        highp vec4 param_60 = h;
                        highp vec4 param_61 = i5;
                        _1569 = !eq(param_60, param_61).z;
                    }
                    else
                    {
                        _1569 = _1559;
                    }
                    _1570 = _1569;
                }
                else
                {
                    _1570 = _1549;
                }
                _1571 = _1570;
            }
            else
            {
                _1571 = _1530;
            }
            _1572 = _1571;
        }
        else
        {
            _1572 = _1521;
        }
        bool _1582;
        if (!_1572)
        {
            highp vec4 param_62 = e;
            highp vec4 param_63 = g;
            _1582 = eq(param_62, param_63).z;
        }
        else
        {
            _1582 = _1572;
        }
        bool _1592;
        if (!_1582)
        {
            highp vec4 param_64 = e;
            highp vec4 param_65 = c;
            _1592 = eq(param_64, param_65).z;
        }
        else
        {
            _1592 = _1582;
        }
        _1593 = _1592;
    }
    else
    {
        _1593 = interp_restriction_lv0.z;
    }
    interp_restriction_lv1.z = _1593;
    bool _1708;
    if (interp_restriction_lv0.w)
    {
        highp vec4 param_66 = f;
        highp vec4 param_67 = b;
        bool _1605 = !eq(param_66, param_67).w;
        bool _1615;
        if (_1605)
        {
            highp vec4 param_68 = f;
            highp vec4 param_69 = c;
            _1615 = !eq(param_68, param_69).w;
        }
        else
        {
            _1615 = _1605;
        }
        bool _1636;
        if (!_1615)
        {
            highp vec4 param_70 = h;
            highp vec4 param_71 = d;
            bool _1625 = !eq(param_70, param_71).w;
            bool _1635;
            if (_1625)
            {
                highp vec4 param_72 = h;
                highp vec4 param_73 = g;
                _1635 = !eq(param_72, param_73).w;
            }
            else
            {
                _1635 = _1625;
            }
            _1636 = _1635;
        }
        else
        {
            _1636 = _1615;
        }
        bool _1687;
        if (!_1636)
        {
            highp vec4 param_74 = e;
            highp vec4 param_75 = i;
            bvec4 _1644 = eq(param_74, param_75);
            bool _1645 = _1644.w;
            bool _1686;
            if (_1645)
            {
                highp vec4 param_76 = f;
                highp vec4 param_77 = f4;
                bool _1654 = !eq(param_76, param_77).w;
                bool _1664;
                if (_1654)
                {
                    highp vec4 param_78 = f;
                    highp vec4 param_79 = i4;
                    _1664 = !eq(param_78, param_79).w;
                }
                else
                {
                    _1664 = _1654;
                }
                bool _1685;
                if (!_1664)
                {
                    highp vec4 param_80 = h;
                    highp vec4 param_81 = h5;
                    bool _1674 = !eq(param_80, param_81).w;
                    bool _1684;
                    if (_1674)
                    {
                        highp vec4 param_82 = h;
                        highp vec4 param_83 = i5;
                        _1684 = !eq(param_82, param_83).w;
                    }
                    else
                    {
                        _1684 = _1674;
                    }
                    _1685 = _1684;
                }
                else
                {
                    _1685 = _1664;
                }
                _1686 = _1685;
            }
            else
            {
                _1686 = _1645;
            }
            _1687 = _1686;
        }
        else
        {
            _1687 = _1636;
        }
        bool _1697;
        if (!_1687)
        {
            highp vec4 param_84 = e;
            highp vec4 param_85 = g;
            _1697 = eq(param_84, param_85).w;
        }
        else
        {
            _1697 = _1687;
        }
        bool _1707;
        if (!_1697)
        {
            highp vec4 param_86 = e;
            highp vec4 param_87 = c;
            _1707 = eq(param_86, param_87).w;
        }
        else
        {
            _1707 = _1697;
        }
        _1708 = _1707;
    }
    else
    {
        _1708 = interp_restriction_lv0.w;
    }
    interp_restriction_lv1.w = _1708;
    bool _1715 = e.x != g.x;
    bool _1723;
    if (_1715)
    {
        _1723 = d.x != g.x;
    }
    else
    {
        _1723 = _1715;
    }
    bvec4 interp_restriction_lv2_left;
    interp_restriction_lv2_left.x = _1723;
    bool _1729 = e.y != g.y;
    bool _1737;
    if (_1729)
    {
        _1737 = d.y != g.y;
    }
    else
    {
        _1737 = _1729;
    }
    interp_restriction_lv2_left.y = _1737;
    bool _1743 = e.z != g.z;
    bool _1751;
    if (_1743)
    {
        _1751 = d.z != g.z;
    }
    else
    {
        _1751 = _1743;
    }
    interp_restriction_lv2_left.z = _1751;
    bool _1757 = e.w != g.w;
    bool _1765;
    if (_1757)
    {
        _1765 = d.w != g.w;
    }
    else
    {
        _1765 = _1757;
    }
    interp_restriction_lv2_left.w = _1765;
    bool _1772 = e.x != c.x;
    bool _1780;
    if (_1772)
    {
        _1780 = b.x != c.x;
    }
    else
    {
        _1780 = _1772;
    }
    bvec4 interp_restriction_lv2_up;
    interp_restriction_lv2_up.x = _1780;
    bool _1786 = e.y != c.y;
    bool _1794;
    if (_1786)
    {
        _1794 = b.y != c.y;
    }
    else
    {
        _1794 = _1786;
    }
    interp_restriction_lv2_up.y = _1794;
    bool _1800 = e.z != c.z;
    bool _1808;
    if (_1800)
    {
        _1808 = b.z != c.z;
    }
    else
    {
        _1808 = _1800;
    }
    interp_restriction_lv2_up.z = _1808;
    bool _1814 = e.w != c.w;
    bool _1822;
    if (_1814)
    {
        _1822 = b.w != c.w;
    }
    else
    {
        _1822 = _1814;
    }
    interp_restriction_lv2_up.w = _1822;
    highp vec4 fx45i = clamp((((fx + delta_1) - vec4(1.5, 0.5, -0.5, 0.5)) - vec4(0.25)) / (delta_1 * 2.0), vec4(0.0), vec4(1.0));
    highp vec4 fx45 = clamp(((fx + delta_1) - vec4(1.5, 0.5, -0.5, 0.5)) / (delta_1 * 2.0), vec4(0.0), vec4(1.0));
    highp vec4 fx30 = clamp(((fx_left + deltaL) - vec4(1.0, 1.0, -0.5, 0.0)) / (deltaL * 2.0), vec4(0.0), vec4(1.0));
    highp vec4 fx60 = clamp(((fx_up + deltaU) - vec4(2.0, 0.0, -1.0, 0.5)) / (deltaU * 2.0), vec4(0.0), vec4(1.0));
    highp vec4 param_88 = e;
    highp vec4 param_89 = c;
    highp vec4 param_90 = g;
    highp vec4 param_91 = i;
    highp vec4 param_92 = h5;
    highp vec4 param_93 = f4;
    highp vec4 param_94 = h;
    highp vec4 param_95 = f;
    highp vec4 wd1 = weighted_distance(param_88, param_89, param_90, param_91, param_92, param_93, param_94, param_95);
    highp vec4 param_96 = h;
    highp vec4 param_97 = d;
    highp vec4 param_98 = i5;
    highp vec4 param_99 = f;
    highp vec4 param_100 = i4;
    highp vec4 param_101 = b;
    highp vec4 param_102 = e;
    highp vec4 param_103 = i;
    highp vec4 wd2 = weighted_distance(param_96, param_97, param_98, param_99, param_100, param_101, param_102, param_103);
    bvec4 edri;
    edri.x = (wd1.x <= wd2.x) && interp_restriction_lv0.x;
    edri.y = (wd1.y <= wd2.y) && interp_restriction_lv0.y;
    edri.z = (wd1.z <= wd2.z) && interp_restriction_lv0.z;
    edri.w = (wd1.w <= wd2.w) && interp_restriction_lv0.w;
    bvec4 edr;
    edr.x = (wd1.x < wd2.x) && interp_restriction_lv1.x;
    edr.y = (wd1.y < wd2.y) && interp_restriction_lv1.y;
    edr.z = (wd1.z < wd2.z) && interp_restriction_lv1.z;
    edr.w = (wd1.w < wd2.w) && interp_restriction_lv1.w;
    highp vec4 param_104 = f;
    highp vec4 param_105 = g;
    highp vec4 param_106 = h;
    highp vec4 param_107 = c;
    bvec4 edr_left;
    edr_left.x = (((params.XBR_LV2_COEFFICIENT * df(param_104, param_105).x) <= df(param_106, param_107).x) && interp_restriction_lv2_left.x) && edr.x;
    highp vec4 param_108 = f;
    highp vec4 param_109 = g;
    highp vec4 param_110 = h;
    highp vec4 param_111 = c;
    edr_left.y = (((params.XBR_LV2_COEFFICIENT * df(param_108, param_109).y) <= df(param_110, param_111).y) && interp_restriction_lv2_left.y) && edr.y;
    highp vec4 param_112 = f;
    highp vec4 param_113 = g;
    highp vec4 param_114 = h;
    highp vec4 param_115 = c;
    edr_left.z = (((params.XBR_LV2_COEFFICIENT * df(param_112, param_113).z) <= df(param_114, param_115).z) && interp_restriction_lv2_left.z) && edr.z;
    highp vec4 param_116 = f;
    highp vec4 param_117 = g;
    highp vec4 param_118 = h;
    highp vec4 param_119 = c;
    edr_left.w = (((params.XBR_LV2_COEFFICIENT * df(param_116, param_117).w) <= df(param_118, param_119).w) && interp_restriction_lv2_left.w) && edr.w;
    highp vec4 param_120 = f;
    highp vec4 param_121 = g;
    highp vec4 param_122 = h;
    highp vec4 param_123 = c;
    bvec4 edr_up;
    edr_up.x = ((df(param_120, param_121).x >= (params.XBR_LV2_COEFFICIENT * df(param_122, param_123).x)) && interp_restriction_lv2_up.x) && edr.x;
    highp vec4 param_124 = f;
    highp vec4 param_125 = g;
    highp vec4 param_126 = h;
    highp vec4 param_127 = c;
    edr_up.y = ((df(param_124, param_125).y >= (params.XBR_LV2_COEFFICIENT * df(param_126, param_127).y)) && interp_restriction_lv2_up.y) && edr.y;
    highp vec4 param_128 = f;
    highp vec4 param_129 = g;
    highp vec4 param_130 = h;
    highp vec4 param_131 = c;
    edr_up.z = ((df(param_128, param_129).z >= (params.XBR_LV2_COEFFICIENT * df(param_130, param_131).z)) && interp_restriction_lv2_up.z) && edr.z;
    highp vec4 param_132 = f;
    highp vec4 param_133 = g;
    highp vec4 param_134 = h;
    highp vec4 param_135 = c;
    edr_up.w = ((df(param_132, param_133).w >= (params.XBR_LV2_COEFFICIENT * df(param_134, param_135).w)) && interp_restriction_lv2_up.w) && edr.w;
    fx45 = vec4(edr) * fx45;
    fx30 = vec4(edr_left) * fx30;
    fx60 = vec4(edr_up) * fx60;
    fx45i = vec4(edri) * fx45i;
    highp vec4 param_136 = e;
    highp vec4 param_137 = f3;
    highp vec4 param_138 = e;
    highp vec4 param_139 = h1;
    bvec4 px;
    px.x = df(param_136, param_137).x <= df(param_138, param_139).x;
    highp vec4 param_140 = e;
    highp vec4 param_141 = f3;
    highp vec4 param_142 = e;
    highp vec4 param_143 = h1;
    px.y = df(param_140, param_141).y <= df(param_142, param_143).y;
    highp vec4 param_144 = e;
    highp vec4 param_145 = f3;
    highp vec4 param_146 = e;
    highp vec4 param_147 = h1;
    px.z = df(param_144, param_145).z <= df(param_146, param_147).z;
    highp vec4 param_148 = e;
    highp vec4 param_149 = f3;
    highp vec4 param_150 = e;
    highp vec4 param_151 = h1;
    px.w = df(param_148, param_149).w <= df(param_150, param_151).w;
    highp vec4 maximos = max(max(fx30, fx60), max(fx45, fx45i));
    highp vec3 res1 = E;
    res1 = mix(res1, mix(H, F, vec3(float(px.x))), vec3(maximos.x));
    res1 = mix(res1, mix(B, D, vec3(float(px.z))), vec3(maximos.z));
    highp vec3 res2 = E;
    res2 = mix(res2, mix(F, B, vec3(float(px.y))), vec3(maximos.y));
    res2 = mix(res2, mix(D, H, vec3(float(px.w))), vec3(maximos.w));
    highp vec3 param_152 = E;
    highp vec3 param_153 = res1;
    highp vec3 param_154 = E;
    highp vec3 param_155 = res2;
    highp vec3 res = mix(res1, res2, vec3(step(c_df(param_152, param_153), c_df(param_154, param_155))));
    FragColor = vec4(res, 1.0);
}

