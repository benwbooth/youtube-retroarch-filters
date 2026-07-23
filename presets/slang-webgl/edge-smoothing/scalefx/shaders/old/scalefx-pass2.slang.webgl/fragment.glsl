#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
};

uniform UBO _1811;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

bvec4 loadCorn(highp vec4 x)
{
    return notEqual(floor(mod((x * 15.0) + vec4(0.5), vec4(2.0))), vec4(0.0));
}

bvec4 loadHori(highp vec4 x)
{
    return notEqual(floor(mod((x * 7.5) + vec4(0.25), vec4(2.0))), vec4(0.0));
}

bvec4 loadVert(highp vec4 x)
{
    return notEqual(floor(mod((x * 3.75) + vec4(0.125), vec4(2.0))), vec4(0.0));
}

bvec4 loadOr(highp vec4 x)
{
    return notEqual(floor(mod((x * 1.875) + vec4(0.0625), vec4(2.0))), vec4(0.0));
}

void main()
{
    highp vec4 E = textureOffset(Source, vTexCoord, ivec2(0));
    highp vec4 D = textureOffset(Source, vTexCoord, ivec2(-1, 0));
    highp vec4 D0 = textureOffset(Source, vTexCoord, ivec2(-2, 0));
    highp vec4 D1 = textureOffset(Source, vTexCoord, ivec2(-3, 0));
    highp vec4 F = textureOffset(Source, vTexCoord, ivec2(1, 0));
    highp vec4 F0 = textureOffset(Source, vTexCoord, ivec2(2, 0));
    highp vec4 F1 = textureOffset(Source, vTexCoord, ivec2(3, 0));
    highp vec4 B = textureOffset(Source, vTexCoord, ivec2(0, -1));
    highp vec4 B0 = textureOffset(Source, vTexCoord, ivec2(0, -2));
    highp vec4 B1 = textureOffset(Source, vTexCoord, ivec2(0, -3));
    highp vec4 H = textureOffset(Source, vTexCoord, ivec2(0, 1));
    highp vec4 H0 = textureOffset(Source, vTexCoord, ivec2(0, 2));
    highp vec4 H1 = textureOffset(Source, vTexCoord, ivec2(0, 3));
    highp vec4 param = E;
    bvec4 Ec = loadCorn(param);
    highp vec4 param_1 = E;
    bvec4 Eh = loadHori(param_1);
    highp vec4 param_2 = E;
    bvec4 Ev = loadVert(param_2);
    highp vec4 param_3 = E;
    bvec4 Eo = loadOr(param_3);
    highp vec4 param_4 = D;
    bvec4 Dc = loadCorn(param_4);
    highp vec4 param_5 = D;
    bvec4 Dh = loadHori(param_5);
    highp vec4 param_6 = D;
    bvec4 Do = loadOr(param_6);
    highp vec4 param_7 = D0;
    bvec4 D0c = loadCorn(param_7);
    highp vec4 param_8 = D0;
    bvec4 D0h = loadHori(param_8);
    highp vec4 param_9 = D1;
    bvec4 D1h = loadHori(param_9);
    highp vec4 param_10 = F;
    bvec4 Fc = loadCorn(param_10);
    highp vec4 param_11 = F;
    bvec4 Fh = loadHori(param_11);
    highp vec4 param_12 = F;
    bvec4 Fo = loadOr(param_12);
    highp vec4 param_13 = F0;
    bvec4 F0c = loadCorn(param_13);
    highp vec4 param_14 = F0;
    bvec4 F0h = loadHori(param_14);
    highp vec4 param_15 = F1;
    bvec4 F1h = loadHori(param_15);
    highp vec4 param_16 = B;
    bvec4 Bc = loadCorn(param_16);
    highp vec4 param_17 = B;
    bvec4 Bv = loadVert(param_17);
    highp vec4 param_18 = B;
    bvec4 Bo = loadOr(param_18);
    highp vec4 param_19 = B0;
    bvec4 B0c = loadCorn(param_19);
    highp vec4 param_20 = B0;
    bvec4 B0v = loadVert(param_20);
    highp vec4 param_21 = B1;
    bvec4 B1v = loadVert(param_21);
    highp vec4 param_22 = H;
    bvec4 Hc = loadCorn(param_22);
    highp vec4 param_23 = H;
    bvec4 Hv = loadVert(param_23);
    highp vec4 param_24 = H;
    bvec4 Ho = loadOr(param_24);
    highp vec4 param_25 = H0;
    bvec4 H0c = loadCorn(param_25);
    highp vec4 param_26 = H0;
    bvec4 H0v = loadVert(param_26);
    highp vec4 param_27 = H1;
    bvec4 H1v = loadVert(param_27);
    bvec2 lvl2x = bvec2((Ec.x && Eh.y) && Dc.z, (Ec.y && Eh.x) && Fc.w);
    bvec2 lvl2y = bvec2((Ec.y && Ev.z) && Bc.w, (Ec.z && Ev.y) && Hc.x);
    bvec2 lvl2z = bvec2((Ec.w && Eh.z) && Dc.y, (Ec.z && Eh.w) && Fc.x);
    bvec2 lvl2w = bvec2((Ec.x && Ev.w) && Bc.z, (Ec.w && Ev.x) && Hc.y);
    bool _359;
    if (lvl2x.y)
    {
        _359 = Dh.y && Dh.x;
    }
    else
    {
        _359 = lvl2x.y;
    }
    bool _372;
    if (lvl2w.y)
    {
        _372 = Bv.w && Bv.x;
    }
    else
    {
        _372 = lvl2w.y;
    }
    bvec2 lvl3x = bvec2(_359 && Fh.z, _372 && Hv.z);
    bool _387;
    if (lvl2x.x)
    {
        _387 = Fh.x && Fh.y;
    }
    else
    {
        _387 = lvl2x.x;
    }
    bool _400;
    if (lvl2y.y)
    {
        _400 = Bv.z && Bv.y;
    }
    else
    {
        _400 = lvl2y.y;
    }
    bvec2 lvl3y = bvec2(_387 && Dh.w, _400 && Hv.w);
    bool _415;
    if (lvl2z.x)
    {
        _415 = Fh.w && Fh.z;
    }
    else
    {
        _415 = lvl2z.x;
    }
    bool _428;
    if (lvl2y.x)
    {
        _428 = Hv.y && Hv.z;
    }
    else
    {
        _428 = lvl2y.x;
    }
    bvec2 lvl3z = bvec2(_415 && Dh.x, _428 && Bv.x);
    bool _443;
    if (lvl2z.y)
    {
        _443 = Dh.z && Dh.w;
    }
    else
    {
        _443 = lvl2z.y;
    }
    bool _456;
    if (lvl2w.x)
    {
        _456 = Hv.x && Hv.w;
    }
    else
    {
        _456 = lvl2w.x;
    }
    bvec2 lvl3w = bvec2(_443 && Fh.y, _456 && Bv.y);
    bool _478 = ((((Dc.x && Dh.y) && Eh.x) && Eh.y) && Fh.x) && Fh.y;
    bool _486;
    if (_478)
    {
        _486 = D0c.z && D0h.w;
    }
    else
    {
        _486 = _478;
    }
    bool _503 = ((((Bc.x && Bv.w) && Ev.x) && Ev.w) && Hv.x) && Hv.w;
    bool _511;
    if (_503)
    {
        _511 = B0c.z && B0v.y;
    }
    else
    {
        _511 = _503;
    }
    bvec2 lvl4x = bvec2(_486, _511);
    bool _530 = ((((Fc.y && Fh.x) && Eh.y) && Eh.x) && Dh.y) && Dh.x;
    bool _538;
    if (_530)
    {
        _538 = F0c.w && F0h.z;
    }
    else
    {
        _538 = _530;
    }
    bool _555 = ((((Bc.y && Bv.z) && Ev.y) && Ev.z) && Hv.y) && Hv.z;
    bool _563;
    if (_555)
    {
        _563 = B0c.w && B0v.x;
    }
    else
    {
        _563 = _555;
    }
    bvec2 lvl4y = bvec2(_538, _563);
    bool _582 = ((((Fc.z && Fh.w) && Eh.z) && Eh.w) && Dh.z) && Dh.w;
    bool _590;
    if (_582)
    {
        _590 = F0c.x && F0h.y;
    }
    else
    {
        _590 = _582;
    }
    bool _607 = ((((Hc.z && Hv.y) && Ev.z) && Ev.y) && Bv.z) && Bv.y;
    bool _615;
    if (_607)
    {
        _615 = H0c.x && H0v.w;
    }
    else
    {
        _615 = _607;
    }
    bvec2 lvl4z = bvec2(_590, _615);
    bool _634 = ((((Dc.w && Dh.z) && Eh.w) && Eh.z) && Fh.w) && Fh.z;
    bool _642;
    if (_634)
    {
        _642 = D0c.y && D0h.x;
    }
    else
    {
        _642 = _634;
    }
    bool _659 = ((((Hc.w && Hv.x) && Ev.w) && Ev.x) && Bv.w) && Bv.x;
    bool _667;
    if (_659)
    {
        _667 = H0c.y && H0v.z;
    }
    else
    {
        _667 = _659;
    }
    bvec2 lvl4w = bvec2(_642, _667);
    bool _679;
    if (lvl4x.x)
    {
        _679 = F0h.x && F0h.y;
    }
    else
    {
        _679 = lvl4x.x;
    }
    bool _687;
    if (_679)
    {
        _687 = D1h.z && D1h.w;
    }
    else
    {
        _687 = _679;
    }
    bool _697;
    if (lvl4y.x)
    {
        _697 = D0h.y && D0h.x;
    }
    else
    {
        _697 = lvl4y.x;
    }
    bool _705;
    if (_697)
    {
        _705 = F1h.w && F1h.z;
    }
    else
    {
        _705 = _697;
    }
    bvec2 lvl5x = bvec2(_687, _705);
    bool _717;
    if (lvl4y.y)
    {
        _717 = H0v.y && H0v.z;
    }
    else
    {
        _717 = lvl4y.y;
    }
    bool _725;
    if (_717)
    {
        _725 = B1v.w && B1v.x;
    }
    else
    {
        _725 = _717;
    }
    bool _735;
    if (lvl4z.y)
    {
        _735 = B0v.z && B0v.y;
    }
    else
    {
        _735 = lvl4z.y;
    }
    bool _743;
    if (_735)
    {
        _743 = H1v.x && H1v.w;
    }
    else
    {
        _743 = _735;
    }
    bvec2 lvl5y = bvec2(_725, _743);
    bool _755;
    if (lvl4w.x)
    {
        _755 = F0h.w && F0h.z;
    }
    else
    {
        _755 = lvl4w.x;
    }
    bool _763;
    if (_755)
    {
        _763 = D1h.y && D1h.x;
    }
    else
    {
        _763 = _755;
    }
    bool _773;
    if (lvl4z.x)
    {
        _773 = D0h.z && D0h.w;
    }
    else
    {
        _773 = lvl4z.x;
    }
    bool _781;
    if (_773)
    {
        _781 = F1h.x && F1h.y;
    }
    else
    {
        _781 = _773;
    }
    bvec2 lvl5z = bvec2(_763, _781);
    bool _793;
    if (lvl4x.y)
    {
        _793 = H0v.x && H0v.w;
    }
    else
    {
        _793 = lvl4x.y;
    }
    bool _801;
    if (_793)
    {
        _801 = B1v.z && B1v.y;
    }
    else
    {
        _801 = _793;
    }
    bool _811;
    if (lvl4w.y)
    {
        _811 = B0v.w && B0v.x;
    }
    else
    {
        _811 = lvl4w.y;
    }
    bool _819;
    if (_811)
    {
        _819 = H1v.y && H1v.z;
    }
    else
    {
        _819 = _811;
    }
    bvec2 lvl5w = bvec2(_801, _819);
    bool _831;
    if (lvl5x.y)
    {
        _831 = D1h.y && D1h.x;
    }
    else
    {
        _831 = lvl5x.y;
    }
    bool _841;
    if (lvl5w.y)
    {
        _841 = B1v.w && B1v.x;
    }
    else
    {
        _841 = lvl5w.y;
    }
    bvec2 lvl6x = bvec2(_831, _841);
    bool _853;
    if (lvl5x.x)
    {
        _853 = F1h.x && F1h.y;
    }
    else
    {
        _853 = lvl5x.x;
    }
    bool _863;
    if (lvl5y.y)
    {
        _863 = B1v.z && B1v.y;
    }
    else
    {
        _863 = lvl5y.y;
    }
    bvec2 lvl6y = bvec2(_853, _863);
    bool _875;
    if (lvl5z.x)
    {
        _875 = F1h.w && F1h.z;
    }
    else
    {
        _875 = lvl5z.x;
    }
    bool _885;
    if (lvl5y.x)
    {
        _885 = H1v.y && H1v.z;
    }
    else
    {
        _885 = lvl5y.x;
    }
    bvec2 lvl6z = bvec2(_875, _885);
    bool _897;
    if (lvl5z.y)
    {
        _897 = D1h.z && D1h.w;
    }
    else
    {
        _897 = lvl5z.y;
    }
    bool _907;
    if (lvl5w.x)
    {
        _907 = H1v.x && H1v.w;
    }
    else
    {
        _907 = lvl5w.x;
    }
    bvec2 lvl6w = bvec2(_897, _907);
    bool _914 = Ec.x && Eo.x;
    bool _923;
    if (!_914)
    {
        _923 = lvl3x.x && Eo.y;
    }
    else
    {
        _923 = _914;
    }
    bool _932;
    if (!_923)
    {
        _932 = lvl4x.x && Do.x;
    }
    else
    {
        _932 = _923;
    }
    bool _941;
    if (!_932)
    {
        _941 = lvl6x.x && Fo.y;
    }
    else
    {
        _941 = _932;
    }
    int _943;
    if (_941)
    {
        _943 = 5;
    }
    else
    {
        bool _961;
        if (!Ec.x)
        {
            bool _960;
            if (lvl3x.y)
            {
                _960 = !Eo.w;
            }
            else
            {
                _960 = lvl3x.y;
            }
            _961 = _960;
        }
        else
        {
            _961 = Ec.x;
        }
        bool _973;
        if (!_961)
        {
            bool _972;
            if (lvl4x.y)
            {
                _972 = !Bo.x;
            }
            else
            {
                _972 = lvl4x.y;
            }
            _973 = _972;
        }
        else
        {
            _973 = _961;
        }
        bool _985;
        if (!_973)
        {
            bool _984;
            if (lvl6x.y)
            {
                _984 = !Ho.w;
            }
            else
            {
                _984 = lvl6x.y;
            }
            _985 = _984;
        }
        else
        {
            _985 = _973;
        }
        int _986;
        if (_985)
        {
            _986 = 1;
        }
        else
        {
            int _992;
            if (lvl3x.x)
            {
                _992 = 3;
            }
            else
            {
                int _998;
                if (lvl3x.y)
                {
                    _998 = 7;
                }
                else
                {
                    int _1005;
                    if (lvl4x.x)
                    {
                        _1005 = 2;
                    }
                    else
                    {
                        int _1011;
                        if (lvl4x.y)
                        {
                            _1011 = 6;
                        }
                        else
                        {
                            int _1018;
                            if (lvl6x.x)
                            {
                                _1018 = 4;
                            }
                            else
                            {
                                _1018 = lvl6x.y ? 8 : 0;
                            }
                            _1011 = _1018;
                        }
                        _1005 = _1011;
                    }
                    _998 = _1005;
                }
                _992 = _998;
            }
            _986 = _992;
        }
        _943 = _986;
    }
    highp vec4 crn;
    crn.x = float(_943);
    bool _1041 = Ec.y && Eo.y;
    bool _1050;
    if (!_1041)
    {
        _1050 = lvl3y.x && Eo.x;
    }
    else
    {
        _1050 = _1041;
    }
    bool _1059;
    if (!_1050)
    {
        _1059 = lvl4y.x && Fo.y;
    }
    else
    {
        _1059 = _1050;
    }
    bool _1068;
    if (!_1059)
    {
        _1068 = lvl6y.x && Do.x;
    }
    else
    {
        _1068 = _1059;
    }
    int _1069;
    if (_1068)
    {
        _1069 = 5;
    }
    else
    {
        bool _1086;
        if (!Ec.y)
        {
            bool _1085;
            if (lvl3y.y)
            {
                _1085 = !Eo.z;
            }
            else
            {
                _1085 = lvl3y.y;
            }
            _1086 = _1085;
        }
        else
        {
            _1086 = Ec.y;
        }
        bool _1098;
        if (!_1086)
        {
            bool _1097;
            if (lvl4y.y)
            {
                _1097 = !Bo.y;
            }
            else
            {
                _1097 = lvl4y.y;
            }
            _1098 = _1097;
        }
        else
        {
            _1098 = _1086;
        }
        bool _1110;
        if (!_1098)
        {
            bool _1109;
            if (lvl6y.y)
            {
                _1109 = !Ho.z;
            }
            else
            {
                _1109 = lvl6y.y;
            }
            _1110 = _1109;
        }
        else
        {
            _1110 = _1098;
        }
        int _1111;
        if (_1110)
        {
            _1111 = 3;
        }
        else
        {
            int _1117;
            if (lvl3y.x)
            {
                _1117 = 1;
            }
            else
            {
                int _1123;
                if (lvl3y.y)
                {
                    _1123 = 7;
                }
                else
                {
                    int _1129;
                    if (lvl4y.x)
                    {
                        _1129 = 4;
                    }
                    else
                    {
                        int _1135;
                        if (lvl4y.y)
                        {
                            _1135 = 6;
                        }
                        else
                        {
                            int _1141;
                            if (lvl6y.x)
                            {
                                _1141 = 2;
                            }
                            else
                            {
                                _1141 = lvl6y.y ? 8 : 0;
                            }
                            _1135 = _1141;
                        }
                        _1129 = _1135;
                    }
                    _1123 = _1129;
                }
                _1117 = _1123;
            }
            _1111 = _1117;
        }
        _1069 = _1111;
    }
    crn.y = float(_1069);
    bool _1161 = Ec.z && Eo.z;
    bool _1170;
    if (!_1161)
    {
        _1170 = lvl3z.x && Eo.w;
    }
    else
    {
        _1170 = _1161;
    }
    bool _1179;
    if (!_1170)
    {
        _1179 = lvl4z.x && Fo.z;
    }
    else
    {
        _1179 = _1170;
    }
    bool _1188;
    if (!_1179)
    {
        _1188 = lvl6z.x && Do.w;
    }
    else
    {
        _1188 = _1179;
    }
    int _1189;
    if (_1188)
    {
        _1189 = 7;
    }
    else
    {
        bool _1206;
        if (!Ec.z)
        {
            bool _1205;
            if (lvl3z.y)
            {
                _1205 = !Eo.y;
            }
            else
            {
                _1205 = lvl3z.y;
            }
            _1206 = _1205;
        }
        else
        {
            _1206 = Ec.z;
        }
        bool _1218;
        if (!_1206)
        {
            bool _1217;
            if (lvl4z.y)
            {
                _1217 = !Ho.z;
            }
            else
            {
                _1217 = lvl4z.y;
            }
            _1218 = _1217;
        }
        else
        {
            _1218 = _1206;
        }
        bool _1230;
        if (!_1218)
        {
            bool _1229;
            if (lvl6z.y)
            {
                _1229 = !Bo.y;
            }
            else
            {
                _1229 = lvl6z.y;
            }
            _1230 = _1229;
        }
        else
        {
            _1230 = _1218;
        }
        int _1231;
        if (_1230)
        {
            _1231 = 3;
        }
        else
        {
            int _1237;
            if (lvl3z.x)
            {
                _1237 = 1;
            }
            else
            {
                int _1243;
                if (lvl3z.y)
                {
                    _1243 = 5;
                }
                else
                {
                    int _1249;
                    if (lvl4z.x)
                    {
                        _1249 = 4;
                    }
                    else
                    {
                        int _1255;
                        if (lvl4z.y)
                        {
                            _1255 = 8;
                        }
                        else
                        {
                            int _1261;
                            if (lvl6z.x)
                            {
                                _1261 = 2;
                            }
                            else
                            {
                                _1261 = lvl6z.y ? 6 : 0;
                            }
                            _1255 = _1261;
                        }
                        _1249 = _1255;
                    }
                    _1243 = _1249;
                }
                _1237 = _1243;
            }
            _1231 = _1237;
        }
        _1189 = _1231;
    }
    crn.z = float(_1189);
    bool _1281 = Ec.w && Eo.w;
    bool _1290;
    if (!_1281)
    {
        _1290 = lvl3w.x && Eo.z;
    }
    else
    {
        _1290 = _1281;
    }
    bool _1299;
    if (!_1290)
    {
        _1299 = lvl4w.x && Do.w;
    }
    else
    {
        _1299 = _1290;
    }
    bool _1308;
    if (!_1299)
    {
        _1308 = lvl6w.x && Fo.z;
    }
    else
    {
        _1308 = _1299;
    }
    int _1309;
    if (_1308)
    {
        _1309 = 7;
    }
    else
    {
        bool _1326;
        if (!Ec.w)
        {
            bool _1325;
            if (lvl3w.y)
            {
                _1325 = !Eo.x;
            }
            else
            {
                _1325 = lvl3w.y;
            }
            _1326 = _1325;
        }
        else
        {
            _1326 = Ec.w;
        }
        bool _1338;
        if (!_1326)
        {
            bool _1337;
            if (lvl4w.y)
            {
                _1337 = !Ho.w;
            }
            else
            {
                _1337 = lvl4w.y;
            }
            _1338 = _1337;
        }
        else
        {
            _1338 = _1326;
        }
        bool _1350;
        if (!_1338)
        {
            bool _1349;
            if (lvl6w.y)
            {
                _1349 = !Bo.x;
            }
            else
            {
                _1349 = lvl6w.y;
            }
            _1350 = _1349;
        }
        else
        {
            _1350 = _1338;
        }
        int _1351;
        if (_1350)
        {
            _1351 = 1;
        }
        else
        {
            int _1357;
            if (lvl3w.x)
            {
                _1357 = 3;
            }
            else
            {
                int _1363;
                if (lvl3w.y)
                {
                    _1363 = 5;
                }
                else
                {
                    int _1369;
                    if (lvl4w.x)
                    {
                        _1369 = 2;
                    }
                    else
                    {
                        int _1375;
                        if (lvl4w.y)
                        {
                            _1375 = 8;
                        }
                        else
                        {
                            int _1381;
                            if (lvl6w.x)
                            {
                                _1381 = 4;
                            }
                            else
                            {
                                _1381 = lvl6w.y ? 6 : 0;
                            }
                            _1375 = _1381;
                        }
                        _1369 = _1375;
                    }
                    _1363 = _1369;
                }
                _1357 = _1363;
            }
            _1351 = _1357;
        }
        _1309 = _1351;
    }
    crn.w = float(_1309);
    bool _1402 = lvl2x.x && Eo.x;
    bool _1411;
    if (!_1402)
    {
        _1411 = lvl2x.y && Eo.y;
    }
    else
    {
        _1411 = _1402;
    }
    bool _1420;
    if (!_1411)
    {
        _1420 = lvl5x.x && Do.x;
    }
    else
    {
        _1420 = _1411;
    }
    bool _1429;
    if (!_1420)
    {
        _1429 = lvl5x.y && Fo.y;
    }
    else
    {
        _1429 = _1420;
    }
    int _1430;
    if (_1429)
    {
        _1430 = 5;
    }
    else
    {
        int _1436;
        if (lvl2x.x)
        {
            _1436 = 1;
        }
        else
        {
            int _1442;
            if (lvl2x.y)
            {
                _1442 = 3;
            }
            else
            {
                int _1448;
                if (lvl5x.x)
                {
                    _1448 = 2;
                }
                else
                {
                    int _1454;
                    if (lvl5x.y)
                    {
                        _1454 = 4;
                    }
                    else
                    {
                        int _1469;
                        if (((Ec.x && Dc.z) && Ec.y) && Fc.w)
                        {
                            int _1474;
                            if (Eo.x)
                            {
                                _1474 = Eo.y ? 5 : 3;
                            }
                            else
                            {
                                _1474 = 1;
                            }
                            _1469 = _1474;
                        }
                        else
                        {
                            _1469 = 0;
                        }
                        _1454 = _1469;
                    }
                    _1448 = _1454;
                }
                _1442 = _1448;
            }
            _1436 = _1442;
        }
        _1430 = _1436;
    }
    highp vec4 mid;
    mid.x = float(_1430);
    bool _1498;
    if (lvl2y.x)
    {
        _1498 = !Eo.y;
    }
    else
    {
        _1498 = lvl2y.x;
    }
    bool _1510;
    if (!_1498)
    {
        bool _1509;
        if (lvl2y.y)
        {
            _1509 = !Eo.z;
        }
        else
        {
            _1509 = lvl2y.y;
        }
        _1510 = _1509;
    }
    else
    {
        _1510 = _1498;
    }
    bool _1522;
    if (!_1510)
    {
        bool _1521;
        if (lvl5y.x)
        {
            _1521 = !Bo.y;
        }
        else
        {
            _1521 = lvl5y.x;
        }
        _1522 = _1521;
    }
    else
    {
        _1522 = _1510;
    }
    bool _1534;
    if (!_1522)
    {
        bool _1533;
        if (lvl5y.y)
        {
            _1533 = !Ho.z;
        }
        else
        {
            _1533 = lvl5y.y;
        }
        _1534 = _1533;
    }
    else
    {
        _1534 = _1522;
    }
    int _1535;
    if (_1534)
    {
        _1535 = 3;
    }
    else
    {
        int _1541;
        if (lvl2y.x)
        {
            _1541 = 5;
        }
        else
        {
            int _1547;
            if (lvl2y.y)
            {
                _1547 = 7;
            }
            else
            {
                int _1553;
                if (lvl5y.x)
                {
                    _1553 = 6;
                }
                else
                {
                    int _1559;
                    if (lvl5y.y)
                    {
                        _1559 = 8;
                    }
                    else
                    {
                        int _1574;
                        if (((Ec.y && Bc.w) && Ec.z) && Hc.x)
                        {
                            int _1580;
                            if (!Eo.y)
                            {
                                _1580 = (!Eo.z) ? 3 : 7;
                            }
                            else
                            {
                                _1580 = 5;
                            }
                            _1574 = _1580;
                        }
                        else
                        {
                            _1574 = 0;
                        }
                        _1559 = _1574;
                    }
                    _1553 = _1559;
                }
                _1547 = _1553;
            }
            _1541 = _1547;
        }
        _1535 = _1541;
    }
    mid.y = float(_1535);
    bool _1602 = lvl2z.x && Eo.w;
    bool _1611;
    if (!_1602)
    {
        _1611 = lvl2z.y && Eo.z;
    }
    else
    {
        _1611 = _1602;
    }
    bool _1620;
    if (!_1611)
    {
        _1620 = lvl5z.x && Do.w;
    }
    else
    {
        _1620 = _1611;
    }
    bool _1629;
    if (!_1620)
    {
        _1629 = lvl5z.y && Fo.z;
    }
    else
    {
        _1629 = _1620;
    }
    int _1630;
    if (_1629)
    {
        _1630 = 7;
    }
    else
    {
        int _1636;
        if (lvl2z.x)
        {
            _1636 = 1;
        }
        else
        {
            int _1642;
            if (lvl2z.y)
            {
                _1642 = 3;
            }
            else
            {
                int _1648;
                if (lvl5z.x)
                {
                    _1648 = 2;
                }
                else
                {
                    int _1654;
                    if (lvl5z.y)
                    {
                        _1654 = 4;
                    }
                    else
                    {
                        int _1669;
                        if (((Ec.z && Fc.x) && Ec.w) && Dc.y)
                        {
                            int _1674;
                            if (Eo.z)
                            {
                                _1674 = Eo.w ? 7 : 1;
                            }
                            else
                            {
                                _1674 = 3;
                            }
                            _1669 = _1674;
                        }
                        else
                        {
                            _1669 = 0;
                        }
                        _1654 = _1669;
                    }
                    _1648 = _1654;
                }
                _1642 = _1648;
            }
            _1636 = _1642;
        }
        _1630 = _1636;
    }
    mid.z = float(_1630);
    bool _1698;
    if (lvl2w.x)
    {
        _1698 = !Eo.x;
    }
    else
    {
        _1698 = lvl2w.x;
    }
    bool _1710;
    if (!_1698)
    {
        bool _1709;
        if (lvl2w.y)
        {
            _1709 = !Eo.w;
        }
        else
        {
            _1709 = lvl2w.y;
        }
        _1710 = _1709;
    }
    else
    {
        _1710 = _1698;
    }
    bool _1722;
    if (!_1710)
    {
        bool _1721;
        if (lvl5w.x)
        {
            _1721 = !Bo.x;
        }
        else
        {
            _1721 = lvl5w.x;
        }
        _1722 = _1721;
    }
    else
    {
        _1722 = _1710;
    }
    bool _1734;
    if (!_1722)
    {
        bool _1733;
        if (lvl5w.y)
        {
            _1733 = !Ho.w;
        }
        else
        {
            _1733 = lvl5w.y;
        }
        _1734 = _1733;
    }
    else
    {
        _1734 = _1722;
    }
    int _1735;
    if (_1734)
    {
        _1735 = 1;
    }
    else
    {
        int _1741;
        if (lvl2w.x)
        {
            _1741 = 5;
        }
        else
        {
            int _1747;
            if (lvl2w.y)
            {
                _1747 = 7;
            }
            else
            {
                int _1753;
                if (lvl5w.x)
                {
                    _1753 = 6;
                }
                else
                {
                    int _1759;
                    if (lvl5w.y)
                    {
                        _1759 = 8;
                    }
                    else
                    {
                        int _1774;
                        if (((Ec.w && Hc.y) && Ec.x) && Bc.z)
                        {
                            int _1780;
                            if (!Eo.w)
                            {
                                _1780 = (!Eo.x) ? 1 : 5;
                            }
                            else
                            {
                                _1780 = 7;
                            }
                            _1774 = _1780;
                        }
                        else
                        {
                            _1774 = 0;
                        }
                        _1759 = _1774;
                    }
                    _1753 = _1759;
                }
                _1747 = _1753;
            }
            _1741 = _1747;
        }
        _1735 = _1741;
    }
    mid.w = float(_1735);
    FragColor = (crn + (mid * 9.0)) / vec4(80.0);
}

