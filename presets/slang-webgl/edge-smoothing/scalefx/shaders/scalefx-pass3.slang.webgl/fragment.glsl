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
    highp float SFX_SCN;
};

uniform Push params;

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
    bool _295;
    if (Ec.x)
    {
        bool _282 = Dc.z || Bc.z;
        bool _294;
        if (!_282)
        {
            _294 = params.SFX_SCN == 1.0;
        }
        else
        {
            _294 = _282;
        }
        _295 = _294;
    }
    else
    {
        _295 = Ec.x;
    }
    bool lvl1x = _295;
    bool _315;
    if (Ec.y)
    {
        bool _307 = Fc.w || Bc.w;
        bool _314;
        if (!_307)
        {
            _314 = params.SFX_SCN == 1.0;
        }
        else
        {
            _314 = _307;
        }
        _315 = _314;
    }
    else
    {
        _315 = Ec.y;
    }
    bool lvl1y = _315;
    bool _333;
    if (Ec.z)
    {
        bool _325 = Fc.x || Hc.x;
        bool _332;
        if (!_325)
        {
            _332 = params.SFX_SCN == 1.0;
        }
        else
        {
            _332 = _325;
        }
        _333 = _332;
    }
    else
    {
        _333 = Ec.z;
    }
    bool lvl1z = _333;
    bool _351;
    if (Ec.w)
    {
        bool _343 = Dc.y || Hc.y;
        bool _350;
        if (!_343)
        {
            _350 = params.SFX_SCN == 1.0;
        }
        else
        {
            _350 = _343;
        }
        _351 = _350;
    }
    else
    {
        _351 = Ec.w;
    }
    bool lvl1w = _351;
    bvec2 lvl2x = bvec2((Ec.x && Eh.y) && Dc.z, (Ec.y && Eh.x) && Fc.w);
    bvec2 lvl2y = bvec2((Ec.y && Ev.z) && Bc.w, (Ec.z && Ev.y) && Hc.x);
    bvec2 lvl2z = bvec2((Ec.w && Eh.z) && Dc.y, (Ec.z && Eh.w) && Fc.x);
    bvec2 lvl2w = bvec2((Ec.x && Ev.w) && Bc.z, (Ec.w && Ev.x) && Hc.y);
    bool _436;
    if (lvl2x.y)
    {
        _436 = Dh.y && Dh.x;
    }
    else
    {
        _436 = lvl2x.y;
    }
    bool _449;
    if (lvl2w.y)
    {
        _449 = Bv.w && Bv.x;
    }
    else
    {
        _449 = lvl2w.y;
    }
    bvec2 lvl3x = bvec2(_436 && Fh.z, _449 && Hv.z);
    bool _464;
    if (lvl2x.x)
    {
        _464 = Fh.x && Fh.y;
    }
    else
    {
        _464 = lvl2x.x;
    }
    bool _477;
    if (lvl2y.y)
    {
        _477 = Bv.z && Bv.y;
    }
    else
    {
        _477 = lvl2y.y;
    }
    bvec2 lvl3y = bvec2(_464 && Dh.w, _477 && Hv.w);
    bool _492;
    if (lvl2z.x)
    {
        _492 = Fh.w && Fh.z;
    }
    else
    {
        _492 = lvl2z.x;
    }
    bool _505;
    if (lvl2y.x)
    {
        _505 = Hv.y && Hv.z;
    }
    else
    {
        _505 = lvl2y.x;
    }
    bvec2 lvl3z = bvec2(_492 && Dh.x, _505 && Bv.x);
    bool _520;
    if (lvl2z.y)
    {
        _520 = Dh.z && Dh.w;
    }
    else
    {
        _520 = lvl2z.y;
    }
    bool _533;
    if (lvl2w.x)
    {
        _533 = Hv.x && Hv.w;
    }
    else
    {
        _533 = lvl2w.x;
    }
    bvec2 lvl3w = bvec2(_520 && Fh.y, _533 && Bv.y);
    bool _555 = ((((Dc.x && Dh.y) && Eh.x) && Eh.y) && Fh.x) && Fh.y;
    bool _563;
    if (_555)
    {
        _563 = D0c.z && D0h.w;
    }
    else
    {
        _563 = _555;
    }
    bool _580 = ((((Bc.x && Bv.w) && Ev.x) && Ev.w) && Hv.x) && Hv.w;
    bool _588;
    if (_580)
    {
        _588 = B0c.z && B0v.y;
    }
    else
    {
        _588 = _580;
    }
    bvec2 lvl4x = bvec2(_563, _588);
    bool _607 = ((((Fc.y && Fh.x) && Eh.y) && Eh.x) && Dh.y) && Dh.x;
    bool _615;
    if (_607)
    {
        _615 = F0c.w && F0h.z;
    }
    else
    {
        _615 = _607;
    }
    bool _632 = ((((Bc.y && Bv.z) && Ev.y) && Ev.z) && Hv.y) && Hv.z;
    bool _640;
    if (_632)
    {
        _640 = B0c.w && B0v.x;
    }
    else
    {
        _640 = _632;
    }
    bvec2 lvl4y = bvec2(_615, _640);
    bool _659 = ((((Fc.z && Fh.w) && Eh.z) && Eh.w) && Dh.z) && Dh.w;
    bool _667;
    if (_659)
    {
        _667 = F0c.x && F0h.y;
    }
    else
    {
        _667 = _659;
    }
    bool _684 = ((((Hc.z && Hv.y) && Ev.z) && Ev.y) && Bv.z) && Bv.y;
    bool _692;
    if (_684)
    {
        _692 = H0c.x && H0v.w;
    }
    else
    {
        _692 = _684;
    }
    bvec2 lvl4z = bvec2(_667, _692);
    bool _711 = ((((Dc.w && Dh.z) && Eh.w) && Eh.z) && Fh.w) && Fh.z;
    bool _719;
    if (_711)
    {
        _719 = D0c.y && D0h.x;
    }
    else
    {
        _719 = _711;
    }
    bool _736 = ((((Hc.w && Hv.x) && Ev.w) && Ev.x) && Bv.w) && Bv.x;
    bool _744;
    if (_736)
    {
        _744 = H0c.y && H0v.z;
    }
    else
    {
        _744 = _736;
    }
    bvec2 lvl4w = bvec2(_719, _744);
    bool _756;
    if (lvl4x.x)
    {
        _756 = F0h.x && F0h.y;
    }
    else
    {
        _756 = lvl4x.x;
    }
    bool _764;
    if (_756)
    {
        _764 = D1h.z && D1h.w;
    }
    else
    {
        _764 = _756;
    }
    bool _774;
    if (lvl4y.x)
    {
        _774 = D0h.y && D0h.x;
    }
    else
    {
        _774 = lvl4y.x;
    }
    bool _782;
    if (_774)
    {
        _782 = F1h.w && F1h.z;
    }
    else
    {
        _782 = _774;
    }
    bvec2 lvl5x = bvec2(_764, _782);
    bool _794;
    if (lvl4y.y)
    {
        _794 = H0v.y && H0v.z;
    }
    else
    {
        _794 = lvl4y.y;
    }
    bool _802;
    if (_794)
    {
        _802 = B1v.w && B1v.x;
    }
    else
    {
        _802 = _794;
    }
    bool _812;
    if (lvl4z.y)
    {
        _812 = B0v.z && B0v.y;
    }
    else
    {
        _812 = lvl4z.y;
    }
    bool _820;
    if (_812)
    {
        _820 = H1v.x && H1v.w;
    }
    else
    {
        _820 = _812;
    }
    bvec2 lvl5y = bvec2(_802, _820);
    bool _832;
    if (lvl4w.x)
    {
        _832 = F0h.w && F0h.z;
    }
    else
    {
        _832 = lvl4w.x;
    }
    bool _840;
    if (_832)
    {
        _840 = D1h.y && D1h.x;
    }
    else
    {
        _840 = _832;
    }
    bool _850;
    if (lvl4z.x)
    {
        _850 = D0h.z && D0h.w;
    }
    else
    {
        _850 = lvl4z.x;
    }
    bool _858;
    if (_850)
    {
        _858 = F1h.x && F1h.y;
    }
    else
    {
        _858 = _850;
    }
    bvec2 lvl5z = bvec2(_840, _858);
    bool _870;
    if (lvl4x.y)
    {
        _870 = H0v.x && H0v.w;
    }
    else
    {
        _870 = lvl4x.y;
    }
    bool _878;
    if (_870)
    {
        _878 = B1v.z && B1v.y;
    }
    else
    {
        _878 = _870;
    }
    bool _888;
    if (lvl4w.y)
    {
        _888 = B0v.w && B0v.x;
    }
    else
    {
        _888 = lvl4w.y;
    }
    bool _896;
    if (_888)
    {
        _896 = H1v.y && H1v.z;
    }
    else
    {
        _896 = _888;
    }
    bvec2 lvl5w = bvec2(_878, _896);
    bool _908;
    if (lvl5x.y)
    {
        _908 = D1h.y && D1h.x;
    }
    else
    {
        _908 = lvl5x.y;
    }
    bool _918;
    if (lvl5w.y)
    {
        _918 = B1v.w && B1v.x;
    }
    else
    {
        _918 = lvl5w.y;
    }
    bvec2 lvl6x = bvec2(_908, _918);
    bool _930;
    if (lvl5x.x)
    {
        _930 = F1h.x && F1h.y;
    }
    else
    {
        _930 = lvl5x.x;
    }
    bool _940;
    if (lvl5y.y)
    {
        _940 = B1v.z && B1v.y;
    }
    else
    {
        _940 = lvl5y.y;
    }
    bvec2 lvl6y = bvec2(_930, _940);
    bool _952;
    if (lvl5z.x)
    {
        _952 = F1h.w && F1h.z;
    }
    else
    {
        _952 = lvl5z.x;
    }
    bool _962;
    if (lvl5y.x)
    {
        _962 = H1v.y && H1v.z;
    }
    else
    {
        _962 = lvl5y.x;
    }
    bvec2 lvl6z = bvec2(_952, _962);
    bool _974;
    if (lvl5z.y)
    {
        _974 = D1h.z && D1h.w;
    }
    else
    {
        _974 = lvl5z.y;
    }
    bool _984;
    if (lvl5w.x)
    {
        _984 = H1v.x && H1v.w;
    }
    else
    {
        _984 = lvl5w.x;
    }
    bvec2 lvl6w = bvec2(_974, _984);
    bool _990 = lvl1x && Eo.x;
    bool _999;
    if (!_990)
    {
        _999 = lvl3x.x && Eo.y;
    }
    else
    {
        _999 = _990;
    }
    bool _1008;
    if (!_999)
    {
        _1008 = lvl4x.x && Do.x;
    }
    else
    {
        _1008 = _999;
    }
    bool _1017;
    if (!_1008)
    {
        _1017 = lvl6x.x && Fo.y;
    }
    else
    {
        _1017 = _1008;
    }
    int _1019;
    if (_1017)
    {
        _1019 = 5;
    }
    else
    {
        bool _1036;
        if (!lvl1x)
        {
            bool _1035;
            if (lvl3x.y)
            {
                _1035 = !Eo.w;
            }
            else
            {
                _1035 = lvl3x.y;
            }
            _1036 = _1035;
        }
        else
        {
            _1036 = lvl1x;
        }
        bool _1048;
        if (!_1036)
        {
            bool _1047;
            if (lvl4x.y)
            {
                _1047 = !Bo.x;
            }
            else
            {
                _1047 = lvl4x.y;
            }
            _1048 = _1047;
        }
        else
        {
            _1048 = _1036;
        }
        bool _1060;
        if (!_1048)
        {
            bool _1059;
            if (lvl6x.y)
            {
                _1059 = !Ho.w;
            }
            else
            {
                _1059 = lvl6x.y;
            }
            _1060 = _1059;
        }
        else
        {
            _1060 = _1048;
        }
        int _1061;
        if (_1060)
        {
            _1061 = 1;
        }
        else
        {
            int _1067;
            if (lvl3x.x)
            {
                _1067 = 3;
            }
            else
            {
                int _1073;
                if (lvl3x.y)
                {
                    _1073 = 7;
                }
                else
                {
                    int _1080;
                    if (lvl4x.x)
                    {
                        _1080 = 2;
                    }
                    else
                    {
                        int _1086;
                        if (lvl4x.y)
                        {
                            _1086 = 6;
                        }
                        else
                        {
                            int _1093;
                            if (lvl6x.x)
                            {
                                _1093 = 4;
                            }
                            else
                            {
                                _1093 = lvl6x.y ? 8 : 0;
                            }
                            _1086 = _1093;
                        }
                        _1080 = _1086;
                    }
                    _1073 = _1080;
                }
                _1067 = _1073;
            }
            _1061 = _1067;
        }
        _1019 = _1061;
    }
    highp vec4 crn;
    crn.x = float(_1019);
    bool _1115 = lvl1y && Eo.y;
    bool _1124;
    if (!_1115)
    {
        _1124 = lvl3y.x && Eo.x;
    }
    else
    {
        _1124 = _1115;
    }
    bool _1133;
    if (!_1124)
    {
        _1133 = lvl4y.x && Fo.y;
    }
    else
    {
        _1133 = _1124;
    }
    bool _1142;
    if (!_1133)
    {
        _1142 = lvl6y.x && Do.x;
    }
    else
    {
        _1142 = _1133;
    }
    int _1143;
    if (_1142)
    {
        _1143 = 5;
    }
    else
    {
        bool _1159;
        if (!lvl1y)
        {
            bool _1158;
            if (lvl3y.y)
            {
                _1158 = !Eo.z;
            }
            else
            {
                _1158 = lvl3y.y;
            }
            _1159 = _1158;
        }
        else
        {
            _1159 = lvl1y;
        }
        bool _1171;
        if (!_1159)
        {
            bool _1170;
            if (lvl4y.y)
            {
                _1170 = !Bo.y;
            }
            else
            {
                _1170 = lvl4y.y;
            }
            _1171 = _1170;
        }
        else
        {
            _1171 = _1159;
        }
        bool _1183;
        if (!_1171)
        {
            bool _1182;
            if (lvl6y.y)
            {
                _1182 = !Ho.z;
            }
            else
            {
                _1182 = lvl6y.y;
            }
            _1183 = _1182;
        }
        else
        {
            _1183 = _1171;
        }
        int _1184;
        if (_1183)
        {
            _1184 = 3;
        }
        else
        {
            int _1190;
            if (lvl3y.x)
            {
                _1190 = 1;
            }
            else
            {
                int _1196;
                if (lvl3y.y)
                {
                    _1196 = 7;
                }
                else
                {
                    int _1202;
                    if (lvl4y.x)
                    {
                        _1202 = 4;
                    }
                    else
                    {
                        int _1208;
                        if (lvl4y.y)
                        {
                            _1208 = 6;
                        }
                        else
                        {
                            int _1214;
                            if (lvl6y.x)
                            {
                                _1214 = 2;
                            }
                            else
                            {
                                _1214 = lvl6y.y ? 8 : 0;
                            }
                            _1208 = _1214;
                        }
                        _1202 = _1208;
                    }
                    _1196 = _1202;
                }
                _1190 = _1196;
            }
            _1184 = _1190;
        }
        _1143 = _1184;
    }
    crn.y = float(_1143);
    bool _1233 = lvl1z && Eo.z;
    bool _1242;
    if (!_1233)
    {
        _1242 = lvl3z.x && Eo.w;
    }
    else
    {
        _1242 = _1233;
    }
    bool _1251;
    if (!_1242)
    {
        _1251 = lvl4z.x && Fo.z;
    }
    else
    {
        _1251 = _1242;
    }
    bool _1260;
    if (!_1251)
    {
        _1260 = lvl6z.x && Do.w;
    }
    else
    {
        _1260 = _1251;
    }
    int _1261;
    if (_1260)
    {
        _1261 = 7;
    }
    else
    {
        bool _1277;
        if (!lvl1z)
        {
            bool _1276;
            if (lvl3z.y)
            {
                _1276 = !Eo.y;
            }
            else
            {
                _1276 = lvl3z.y;
            }
            _1277 = _1276;
        }
        else
        {
            _1277 = lvl1z;
        }
        bool _1289;
        if (!_1277)
        {
            bool _1288;
            if (lvl4z.y)
            {
                _1288 = !Ho.z;
            }
            else
            {
                _1288 = lvl4z.y;
            }
            _1289 = _1288;
        }
        else
        {
            _1289 = _1277;
        }
        bool _1301;
        if (!_1289)
        {
            bool _1300;
            if (lvl6z.y)
            {
                _1300 = !Bo.y;
            }
            else
            {
                _1300 = lvl6z.y;
            }
            _1301 = _1300;
        }
        else
        {
            _1301 = _1289;
        }
        int _1302;
        if (_1301)
        {
            _1302 = 3;
        }
        else
        {
            int _1308;
            if (lvl3z.x)
            {
                _1308 = 1;
            }
            else
            {
                int _1314;
                if (lvl3z.y)
                {
                    _1314 = 5;
                }
                else
                {
                    int _1320;
                    if (lvl4z.x)
                    {
                        _1320 = 4;
                    }
                    else
                    {
                        int _1326;
                        if (lvl4z.y)
                        {
                            _1326 = 8;
                        }
                        else
                        {
                            int _1332;
                            if (lvl6z.x)
                            {
                                _1332 = 2;
                            }
                            else
                            {
                                _1332 = lvl6z.y ? 6 : 0;
                            }
                            _1326 = _1332;
                        }
                        _1320 = _1326;
                    }
                    _1314 = _1320;
                }
                _1308 = _1314;
            }
            _1302 = _1308;
        }
        _1261 = _1302;
    }
    crn.z = float(_1261);
    bool _1351 = lvl1w && Eo.w;
    bool _1360;
    if (!_1351)
    {
        _1360 = lvl3w.x && Eo.z;
    }
    else
    {
        _1360 = _1351;
    }
    bool _1369;
    if (!_1360)
    {
        _1369 = lvl4w.x && Do.w;
    }
    else
    {
        _1369 = _1360;
    }
    bool _1378;
    if (!_1369)
    {
        _1378 = lvl6w.x && Fo.z;
    }
    else
    {
        _1378 = _1369;
    }
    int _1379;
    if (_1378)
    {
        _1379 = 7;
    }
    else
    {
        bool _1395;
        if (!lvl1w)
        {
            bool _1394;
            if (lvl3w.y)
            {
                _1394 = !Eo.x;
            }
            else
            {
                _1394 = lvl3w.y;
            }
            _1395 = _1394;
        }
        else
        {
            _1395 = lvl1w;
        }
        bool _1407;
        if (!_1395)
        {
            bool _1406;
            if (lvl4w.y)
            {
                _1406 = !Ho.w;
            }
            else
            {
                _1406 = lvl4w.y;
            }
            _1407 = _1406;
        }
        else
        {
            _1407 = _1395;
        }
        bool _1419;
        if (!_1407)
        {
            bool _1418;
            if (lvl6w.y)
            {
                _1418 = !Bo.x;
            }
            else
            {
                _1418 = lvl6w.y;
            }
            _1419 = _1418;
        }
        else
        {
            _1419 = _1407;
        }
        int _1420;
        if (_1419)
        {
            _1420 = 1;
        }
        else
        {
            int _1426;
            if (lvl3w.x)
            {
                _1426 = 3;
            }
            else
            {
                int _1432;
                if (lvl3w.y)
                {
                    _1432 = 5;
                }
                else
                {
                    int _1438;
                    if (lvl4w.x)
                    {
                        _1438 = 2;
                    }
                    else
                    {
                        int _1444;
                        if (lvl4w.y)
                        {
                            _1444 = 8;
                        }
                        else
                        {
                            int _1450;
                            if (lvl6w.x)
                            {
                                _1450 = 4;
                            }
                            else
                            {
                                _1450 = lvl6w.y ? 6 : 0;
                            }
                            _1444 = _1450;
                        }
                        _1438 = _1444;
                    }
                    _1432 = _1438;
                }
                _1426 = _1432;
            }
            _1420 = _1426;
        }
        _1379 = _1420;
    }
    crn.w = float(_1379);
    bool _1471 = lvl2x.x && Eo.x;
    bool _1480;
    if (!_1471)
    {
        _1480 = lvl2x.y && Eo.y;
    }
    else
    {
        _1480 = _1471;
    }
    bool _1489;
    if (!_1480)
    {
        _1489 = lvl5x.x && Do.x;
    }
    else
    {
        _1489 = _1480;
    }
    bool _1498;
    if (!_1489)
    {
        _1498 = lvl5x.y && Fo.y;
    }
    else
    {
        _1498 = _1489;
    }
    int _1499;
    if (_1498)
    {
        _1499 = 5;
    }
    else
    {
        int _1505;
        if (lvl2x.x)
        {
            _1505 = 1;
        }
        else
        {
            int _1511;
            if (lvl2x.y)
            {
                _1511 = 3;
            }
            else
            {
                int _1517;
                if (lvl5x.x)
                {
                    _1517 = 2;
                }
                else
                {
                    int _1523;
                    if (lvl5x.y)
                    {
                        _1523 = 4;
                    }
                    else
                    {
                        int _1538;
                        if (((Ec.x && Dc.z) && Ec.y) && Fc.w)
                        {
                            int _1543;
                            if (Eo.x)
                            {
                                _1543 = Eo.y ? 5 : 3;
                            }
                            else
                            {
                                _1543 = 1;
                            }
                            _1538 = _1543;
                        }
                        else
                        {
                            _1538 = 0;
                        }
                        _1523 = _1538;
                    }
                    _1517 = _1523;
                }
                _1511 = _1517;
            }
            _1505 = _1511;
        }
        _1499 = _1505;
    }
    highp vec4 mid;
    mid.x = float(_1499);
    bool _1567;
    if (lvl2y.x)
    {
        _1567 = !Eo.y;
    }
    else
    {
        _1567 = lvl2y.x;
    }
    bool _1579;
    if (!_1567)
    {
        bool _1578;
        if (lvl2y.y)
        {
            _1578 = !Eo.z;
        }
        else
        {
            _1578 = lvl2y.y;
        }
        _1579 = _1578;
    }
    else
    {
        _1579 = _1567;
    }
    bool _1591;
    if (!_1579)
    {
        bool _1590;
        if (lvl5y.x)
        {
            _1590 = !Bo.y;
        }
        else
        {
            _1590 = lvl5y.x;
        }
        _1591 = _1590;
    }
    else
    {
        _1591 = _1579;
    }
    bool _1603;
    if (!_1591)
    {
        bool _1602;
        if (lvl5y.y)
        {
            _1602 = !Ho.z;
        }
        else
        {
            _1602 = lvl5y.y;
        }
        _1603 = _1602;
    }
    else
    {
        _1603 = _1591;
    }
    int _1604;
    if (_1603)
    {
        _1604 = 3;
    }
    else
    {
        int _1610;
        if (lvl2y.x)
        {
            _1610 = 5;
        }
        else
        {
            int _1616;
            if (lvl2y.y)
            {
                _1616 = 7;
            }
            else
            {
                int _1622;
                if (lvl5y.x)
                {
                    _1622 = 6;
                }
                else
                {
                    int _1628;
                    if (lvl5y.y)
                    {
                        _1628 = 8;
                    }
                    else
                    {
                        int _1643;
                        if (((Ec.y && Bc.w) && Ec.z) && Hc.x)
                        {
                            int _1649;
                            if (!Eo.y)
                            {
                                _1649 = (!Eo.z) ? 3 : 7;
                            }
                            else
                            {
                                _1649 = 5;
                            }
                            _1643 = _1649;
                        }
                        else
                        {
                            _1643 = 0;
                        }
                        _1628 = _1643;
                    }
                    _1622 = _1628;
                }
                _1616 = _1622;
            }
            _1610 = _1616;
        }
        _1604 = _1610;
    }
    mid.y = float(_1604);
    bool _1671 = lvl2z.x && Eo.w;
    bool _1680;
    if (!_1671)
    {
        _1680 = lvl2z.y && Eo.z;
    }
    else
    {
        _1680 = _1671;
    }
    bool _1689;
    if (!_1680)
    {
        _1689 = lvl5z.x && Do.w;
    }
    else
    {
        _1689 = _1680;
    }
    bool _1698;
    if (!_1689)
    {
        _1698 = lvl5z.y && Fo.z;
    }
    else
    {
        _1698 = _1689;
    }
    int _1699;
    if (_1698)
    {
        _1699 = 7;
    }
    else
    {
        int _1705;
        if (lvl2z.x)
        {
            _1705 = 1;
        }
        else
        {
            int _1711;
            if (lvl2z.y)
            {
                _1711 = 3;
            }
            else
            {
                int _1717;
                if (lvl5z.x)
                {
                    _1717 = 2;
                }
                else
                {
                    int _1723;
                    if (lvl5z.y)
                    {
                        _1723 = 4;
                    }
                    else
                    {
                        int _1738;
                        if (((Ec.z && Fc.x) && Ec.w) && Dc.y)
                        {
                            int _1743;
                            if (Eo.z)
                            {
                                _1743 = Eo.w ? 7 : 1;
                            }
                            else
                            {
                                _1743 = 3;
                            }
                            _1738 = _1743;
                        }
                        else
                        {
                            _1738 = 0;
                        }
                        _1723 = _1738;
                    }
                    _1717 = _1723;
                }
                _1711 = _1717;
            }
            _1705 = _1711;
        }
        _1699 = _1705;
    }
    mid.z = float(_1699);
    bool _1767;
    if (lvl2w.x)
    {
        _1767 = !Eo.x;
    }
    else
    {
        _1767 = lvl2w.x;
    }
    bool _1779;
    if (!_1767)
    {
        bool _1778;
        if (lvl2w.y)
        {
            _1778 = !Eo.w;
        }
        else
        {
            _1778 = lvl2w.y;
        }
        _1779 = _1778;
    }
    else
    {
        _1779 = _1767;
    }
    bool _1791;
    if (!_1779)
    {
        bool _1790;
        if (lvl5w.x)
        {
            _1790 = !Bo.x;
        }
        else
        {
            _1790 = lvl5w.x;
        }
        _1791 = _1790;
    }
    else
    {
        _1791 = _1779;
    }
    bool _1803;
    if (!_1791)
    {
        bool _1802;
        if (lvl5w.y)
        {
            _1802 = !Ho.w;
        }
        else
        {
            _1802 = lvl5w.y;
        }
        _1803 = _1802;
    }
    else
    {
        _1803 = _1791;
    }
    int _1804;
    if (_1803)
    {
        _1804 = 1;
    }
    else
    {
        int _1810;
        if (lvl2w.x)
        {
            _1810 = 5;
        }
        else
        {
            int _1816;
            if (lvl2w.y)
            {
                _1816 = 7;
            }
            else
            {
                int _1822;
                if (lvl5w.x)
                {
                    _1822 = 6;
                }
                else
                {
                    int _1828;
                    if (lvl5w.y)
                    {
                        _1828 = 8;
                    }
                    else
                    {
                        int _1843;
                        if (((Ec.w && Hc.y) && Ec.x) && Bc.z)
                        {
                            int _1849;
                            if (!Eo.w)
                            {
                                _1849 = (!Eo.x) ? 1 : 5;
                            }
                            else
                            {
                                _1849 = 7;
                            }
                            _1843 = _1849;
                        }
                        else
                        {
                            _1843 = 0;
                        }
                        _1828 = _1843;
                    }
                    _1822 = _1828;
                }
                _1816 = _1822;
            }
            _1810 = _1816;
        }
        _1804 = _1810;
    }
    mid.w = float(_1804);
    FragColor = (crn + (mid * 9.0)) / vec4(80.0);
}

