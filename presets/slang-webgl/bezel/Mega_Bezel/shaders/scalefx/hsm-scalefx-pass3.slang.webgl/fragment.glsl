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
    highp vec4 scalefx_pass0Size;
    highp float HSM_SCALEFX_ON;
    highp float SFX_CLR;
    highp float SFX_SAA;
    highp float SFX_SCN;
    highp float SFX_RAA;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec4 HSM_TextureOffset(highp sampler2D in_sampler, highp vec2 in_coord, highp vec2 pixel_offset, highp vec2 texture_size)
{
    highp vec2 uv_offset = pixel_offset / params.SourceSize.xy;
    return texture(in_sampler, in_coord + uv_offset);
}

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
    if (params.HSM_SCALEFX_ON < 0.5)
    {
        FragColor = texture(Source, vTexCoord);
        return;
    }
    highp vec2 param = vTexCoord;
    highp vec2 param_1 = vec2(0.0);
    highp vec2 param_2 = params.SourceSize.xy;
    highp vec4 E = HSM_TextureOffset(Source, param, param_1, param_2);
    highp vec2 param_3 = vTexCoord;
    highp vec2 param_4 = vec2(-1.0, 0.0);
    highp vec2 param_5 = params.SourceSize.xy;
    highp vec4 D = HSM_TextureOffset(Source, param_3, param_4, param_5);
    highp vec2 param_6 = vTexCoord;
    highp vec2 param_7 = vec2(-2.0, 0.0);
    highp vec2 param_8 = params.SourceSize.xy;
    highp vec4 D0 = HSM_TextureOffset(Source, param_6, param_7, param_8);
    highp vec2 param_9 = vTexCoord;
    highp vec2 param_10 = vec2(-3.0, 0.0);
    highp vec2 param_11 = params.SourceSize.xy;
    highp vec4 D1 = HSM_TextureOffset(Source, param_9, param_10, param_11);
    highp vec2 param_12 = vTexCoord;
    highp vec2 param_13 = vec2(1.0, 0.0);
    highp vec2 param_14 = params.SourceSize.xy;
    highp vec4 F = HSM_TextureOffset(Source, param_12, param_13, param_14);
    highp vec2 param_15 = vTexCoord;
    highp vec2 param_16 = vec2(2.0, 0.0);
    highp vec2 param_17 = params.SourceSize.xy;
    highp vec4 F0 = HSM_TextureOffset(Source, param_15, param_16, param_17);
    highp vec2 param_18 = vTexCoord;
    highp vec2 param_19 = vec2(3.0, 0.0);
    highp vec2 param_20 = params.SourceSize.xy;
    highp vec4 F1 = HSM_TextureOffset(Source, param_18, param_19, param_20);
    highp vec2 param_21 = vTexCoord;
    highp vec2 param_22 = vec2(0.0, -1.0);
    highp vec2 param_23 = params.SourceSize.xy;
    highp vec4 B = HSM_TextureOffset(Source, param_21, param_22, param_23);
    highp vec2 param_24 = vTexCoord;
    highp vec2 param_25 = vec2(0.0, -2.0);
    highp vec2 param_26 = params.SourceSize.xy;
    highp vec4 B0 = HSM_TextureOffset(Source, param_24, param_25, param_26);
    highp vec2 param_27 = vTexCoord;
    highp vec2 param_28 = vec2(0.0, -3.0);
    highp vec2 param_29 = params.SourceSize.xy;
    highp vec4 B1 = HSM_TextureOffset(Source, param_27, param_28, param_29);
    highp vec2 param_30 = vTexCoord;
    highp vec2 param_31 = vec2(0.0, 1.0);
    highp vec2 param_32 = params.SourceSize.xy;
    highp vec4 H = HSM_TextureOffset(Source, param_30, param_31, param_32);
    highp vec2 param_33 = vTexCoord;
    highp vec2 param_34 = vec2(0.0, 2.0);
    highp vec2 param_35 = params.SourceSize.xy;
    highp vec4 H0 = HSM_TextureOffset(Source, param_33, param_34, param_35);
    highp vec2 param_36 = vTexCoord;
    highp vec2 param_37 = vec2(0.0, 3.0);
    highp vec2 param_38 = params.SourceSize.xy;
    highp vec4 H1 = HSM_TextureOffset(Source, param_36, param_37, param_38);
    highp vec4 param_39 = E;
    bvec4 Ec = loadCorn(param_39);
    highp vec4 param_40 = E;
    bvec4 Eh = loadHori(param_40);
    highp vec4 param_41 = E;
    bvec4 Ev = loadVert(param_41);
    highp vec4 param_42 = E;
    bvec4 Eo = loadOr(param_42);
    highp vec4 param_43 = D;
    bvec4 Dc = loadCorn(param_43);
    highp vec4 param_44 = D;
    bvec4 Dh = loadHori(param_44);
    highp vec4 param_45 = D;
    bvec4 Do = loadOr(param_45);
    highp vec4 param_46 = D0;
    bvec4 D0c = loadCorn(param_46);
    highp vec4 param_47 = D0;
    bvec4 D0h = loadHori(param_47);
    highp vec4 param_48 = D1;
    bvec4 D1h = loadHori(param_48);
    highp vec4 param_49 = F;
    bvec4 Fc = loadCorn(param_49);
    highp vec4 param_50 = F;
    bvec4 Fh = loadHori(param_50);
    highp vec4 param_51 = F;
    bvec4 Fo = loadOr(param_51);
    highp vec4 param_52 = F0;
    bvec4 F0c = loadCorn(param_52);
    highp vec4 param_53 = F0;
    bvec4 F0h = loadHori(param_53);
    highp vec4 param_54 = F1;
    bvec4 F1h = loadHori(param_54);
    highp vec4 param_55 = B;
    bvec4 Bc = loadCorn(param_55);
    highp vec4 param_56 = B;
    bvec4 Bv = loadVert(param_56);
    highp vec4 param_57 = B;
    bvec4 Bo = loadOr(param_57);
    highp vec4 param_58 = B0;
    bvec4 B0c = loadCorn(param_58);
    highp vec4 param_59 = B0;
    bvec4 B0v = loadVert(param_59);
    highp vec4 param_60 = B1;
    bvec4 B1v = loadVert(param_60);
    highp vec4 param_61 = H;
    bvec4 Hc = loadCorn(param_61);
    highp vec4 param_62 = H;
    bvec4 Hv = loadVert(param_62);
    highp vec4 param_63 = H;
    bvec4 Ho = loadOr(param_63);
    highp vec4 param_64 = H0;
    bvec4 H0c = loadCorn(param_64);
    highp vec4 param_65 = H0;
    bvec4 H0v = loadVert(param_65);
    highp vec4 param_66 = H1;
    bvec4 H1v = loadVert(param_66);
    bool _392;
    if (Ec.x)
    {
        bool _383 = Dc.z || Bc.z;
        bool _391;
        if (!_383)
        {
            _391 = params.SFX_SCN == 1.0;
        }
        else
        {
            _391 = _383;
        }
        _392 = _391;
    }
    else
    {
        _392 = Ec.x;
    }
    bool lvl1x = _392;
    bool _412;
    if (Ec.y)
    {
        bool _404 = Fc.w || Bc.w;
        bool _411;
        if (!_404)
        {
            _411 = params.SFX_SCN == 1.0;
        }
        else
        {
            _411 = _404;
        }
        _412 = _411;
    }
    else
    {
        _412 = Ec.y;
    }
    bool lvl1y = _412;
    bool _430;
    if (Ec.z)
    {
        bool _422 = Fc.x || Hc.x;
        bool _429;
        if (!_422)
        {
            _429 = params.SFX_SCN == 1.0;
        }
        else
        {
            _429 = _422;
        }
        _430 = _429;
    }
    else
    {
        _430 = Ec.z;
    }
    bool lvl1z = _430;
    bool _448;
    if (Ec.w)
    {
        bool _440 = Dc.y || Hc.y;
        bool _447;
        if (!_440)
        {
            _447 = params.SFX_SCN == 1.0;
        }
        else
        {
            _447 = _440;
        }
        _448 = _447;
    }
    else
    {
        _448 = Ec.w;
    }
    bool lvl1w = _448;
    bvec2 lvl2x = bvec2((Ec.x && Eh.y) && Dc.z, (Ec.y && Eh.x) && Fc.w);
    bvec2 lvl2y = bvec2((Ec.y && Ev.z) && Bc.w, (Ec.z && Ev.y) && Hc.x);
    bvec2 lvl2z = bvec2((Ec.w && Eh.z) && Dc.y, (Ec.z && Eh.w) && Fc.x);
    bvec2 lvl2w = bvec2((Ec.x && Ev.w) && Bc.z, (Ec.w && Ev.x) && Hc.y);
    bool _533;
    if (lvl2x.y)
    {
        _533 = Dh.y && Dh.x;
    }
    else
    {
        _533 = lvl2x.y;
    }
    bool _546;
    if (lvl2w.y)
    {
        _546 = Bv.w && Bv.x;
    }
    else
    {
        _546 = lvl2w.y;
    }
    bvec2 lvl3x = bvec2(_533 && Fh.z, _546 && Hv.z);
    bool _561;
    if (lvl2x.x)
    {
        _561 = Fh.x && Fh.y;
    }
    else
    {
        _561 = lvl2x.x;
    }
    bool _574;
    if (lvl2y.y)
    {
        _574 = Bv.z && Bv.y;
    }
    else
    {
        _574 = lvl2y.y;
    }
    bvec2 lvl3y = bvec2(_561 && Dh.w, _574 && Hv.w);
    bool _589;
    if (lvl2z.x)
    {
        _589 = Fh.w && Fh.z;
    }
    else
    {
        _589 = lvl2z.x;
    }
    bool _602;
    if (lvl2y.x)
    {
        _602 = Hv.y && Hv.z;
    }
    else
    {
        _602 = lvl2y.x;
    }
    bvec2 lvl3z = bvec2(_589 && Dh.x, _602 && Bv.x);
    bool _617;
    if (lvl2z.y)
    {
        _617 = Dh.z && Dh.w;
    }
    else
    {
        _617 = lvl2z.y;
    }
    bool _630;
    if (lvl2w.x)
    {
        _630 = Hv.x && Hv.w;
    }
    else
    {
        _630 = lvl2w.x;
    }
    bvec2 lvl3w = bvec2(_617 && Fh.y, _630 && Bv.y);
    bool _652 = ((((Dc.x && Dh.y) && Eh.x) && Eh.y) && Fh.x) && Fh.y;
    bool _660;
    if (_652)
    {
        _660 = D0c.z && D0h.w;
    }
    else
    {
        _660 = _652;
    }
    bool _677 = ((((Bc.x && Bv.w) && Ev.x) && Ev.w) && Hv.x) && Hv.w;
    bool _685;
    if (_677)
    {
        _685 = B0c.z && B0v.y;
    }
    else
    {
        _685 = _677;
    }
    bvec2 lvl4x = bvec2(_660, _685);
    bool _704 = ((((Fc.y && Fh.x) && Eh.y) && Eh.x) && Dh.y) && Dh.x;
    bool _712;
    if (_704)
    {
        _712 = F0c.w && F0h.z;
    }
    else
    {
        _712 = _704;
    }
    bool _729 = ((((Bc.y && Bv.z) && Ev.y) && Ev.z) && Hv.y) && Hv.z;
    bool _737;
    if (_729)
    {
        _737 = B0c.w && B0v.x;
    }
    else
    {
        _737 = _729;
    }
    bvec2 lvl4y = bvec2(_712, _737);
    bool _756 = ((((Fc.z && Fh.w) && Eh.z) && Eh.w) && Dh.z) && Dh.w;
    bool _764;
    if (_756)
    {
        _764 = F0c.x && F0h.y;
    }
    else
    {
        _764 = _756;
    }
    bool _781 = ((((Hc.z && Hv.y) && Ev.z) && Ev.y) && Bv.z) && Bv.y;
    bool _789;
    if (_781)
    {
        _789 = H0c.x && H0v.w;
    }
    else
    {
        _789 = _781;
    }
    bvec2 lvl4z = bvec2(_764, _789);
    bool _808 = ((((Dc.w && Dh.z) && Eh.w) && Eh.z) && Fh.w) && Fh.z;
    bool _816;
    if (_808)
    {
        _816 = D0c.y && D0h.x;
    }
    else
    {
        _816 = _808;
    }
    bool _833 = ((((Hc.w && Hv.x) && Ev.w) && Ev.x) && Bv.w) && Bv.x;
    bool _841;
    if (_833)
    {
        _841 = H0c.y && H0v.z;
    }
    else
    {
        _841 = _833;
    }
    bvec2 lvl4w = bvec2(_816, _841);
    bool _853;
    if (lvl4x.x)
    {
        _853 = F0h.x && F0h.y;
    }
    else
    {
        _853 = lvl4x.x;
    }
    bool _861;
    if (_853)
    {
        _861 = D1h.z && D1h.w;
    }
    else
    {
        _861 = _853;
    }
    bool _871;
    if (lvl4y.x)
    {
        _871 = D0h.y && D0h.x;
    }
    else
    {
        _871 = lvl4y.x;
    }
    bool _879;
    if (_871)
    {
        _879 = F1h.w && F1h.z;
    }
    else
    {
        _879 = _871;
    }
    bvec2 lvl5x = bvec2(_861, _879);
    bool _891;
    if (lvl4y.y)
    {
        _891 = H0v.y && H0v.z;
    }
    else
    {
        _891 = lvl4y.y;
    }
    bool _899;
    if (_891)
    {
        _899 = B1v.w && B1v.x;
    }
    else
    {
        _899 = _891;
    }
    bool _909;
    if (lvl4z.y)
    {
        _909 = B0v.z && B0v.y;
    }
    else
    {
        _909 = lvl4z.y;
    }
    bool _917;
    if (_909)
    {
        _917 = H1v.x && H1v.w;
    }
    else
    {
        _917 = _909;
    }
    bvec2 lvl5y = bvec2(_899, _917);
    bool _929;
    if (lvl4w.x)
    {
        _929 = F0h.w && F0h.z;
    }
    else
    {
        _929 = lvl4w.x;
    }
    bool _937;
    if (_929)
    {
        _937 = D1h.y && D1h.x;
    }
    else
    {
        _937 = _929;
    }
    bool _947;
    if (lvl4z.x)
    {
        _947 = D0h.z && D0h.w;
    }
    else
    {
        _947 = lvl4z.x;
    }
    bool _955;
    if (_947)
    {
        _955 = F1h.x && F1h.y;
    }
    else
    {
        _955 = _947;
    }
    bvec2 lvl5z = bvec2(_937, _955);
    bool _967;
    if (lvl4x.y)
    {
        _967 = H0v.x && H0v.w;
    }
    else
    {
        _967 = lvl4x.y;
    }
    bool _975;
    if (_967)
    {
        _975 = B1v.z && B1v.y;
    }
    else
    {
        _975 = _967;
    }
    bool _985;
    if (lvl4w.y)
    {
        _985 = B0v.w && B0v.x;
    }
    else
    {
        _985 = lvl4w.y;
    }
    bool _993;
    if (_985)
    {
        _993 = H1v.y && H1v.z;
    }
    else
    {
        _993 = _985;
    }
    bvec2 lvl5w = bvec2(_975, _993);
    bool _1005;
    if (lvl5x.y)
    {
        _1005 = D1h.y && D1h.x;
    }
    else
    {
        _1005 = lvl5x.y;
    }
    bool _1015;
    if (lvl5w.y)
    {
        _1015 = B1v.w && B1v.x;
    }
    else
    {
        _1015 = lvl5w.y;
    }
    bvec2 lvl6x = bvec2(_1005, _1015);
    bool _1027;
    if (lvl5x.x)
    {
        _1027 = F1h.x && F1h.y;
    }
    else
    {
        _1027 = lvl5x.x;
    }
    bool _1037;
    if (lvl5y.y)
    {
        _1037 = B1v.z && B1v.y;
    }
    else
    {
        _1037 = lvl5y.y;
    }
    bvec2 lvl6y = bvec2(_1027, _1037);
    bool _1049;
    if (lvl5z.x)
    {
        _1049 = F1h.w && F1h.z;
    }
    else
    {
        _1049 = lvl5z.x;
    }
    bool _1059;
    if (lvl5y.x)
    {
        _1059 = H1v.y && H1v.z;
    }
    else
    {
        _1059 = lvl5y.x;
    }
    bvec2 lvl6z = bvec2(_1049, _1059);
    bool _1071;
    if (lvl5z.y)
    {
        _1071 = D1h.z && D1h.w;
    }
    else
    {
        _1071 = lvl5z.y;
    }
    bool _1081;
    if (lvl5w.x)
    {
        _1081 = H1v.x && H1v.w;
    }
    else
    {
        _1081 = lvl5w.x;
    }
    bvec2 lvl6w = bvec2(_1071, _1081);
    bool _1087 = lvl1x && Eo.x;
    bool _1096;
    if (!_1087)
    {
        _1096 = lvl3x.x && Eo.y;
    }
    else
    {
        _1096 = _1087;
    }
    bool _1105;
    if (!_1096)
    {
        _1105 = lvl4x.x && Do.x;
    }
    else
    {
        _1105 = _1096;
    }
    bool _1114;
    if (!_1105)
    {
        _1114 = lvl6x.x && Fo.y;
    }
    else
    {
        _1114 = _1105;
    }
    int _1116;
    if (_1114)
    {
        _1116 = 5;
    }
    else
    {
        bool _1132;
        if (!lvl1x)
        {
            bool _1131;
            if (lvl3x.y)
            {
                _1131 = !Eo.w;
            }
            else
            {
                _1131 = lvl3x.y;
            }
            _1132 = _1131;
        }
        else
        {
            _1132 = lvl1x;
        }
        bool _1144;
        if (!_1132)
        {
            bool _1143;
            if (lvl4x.y)
            {
                _1143 = !Bo.x;
            }
            else
            {
                _1143 = lvl4x.y;
            }
            _1144 = _1143;
        }
        else
        {
            _1144 = _1132;
        }
        bool _1156;
        if (!_1144)
        {
            bool _1155;
            if (lvl6x.y)
            {
                _1155 = !Ho.w;
            }
            else
            {
                _1155 = lvl6x.y;
            }
            _1156 = _1155;
        }
        else
        {
            _1156 = _1144;
        }
        int _1157;
        if (_1156)
        {
            _1157 = 1;
        }
        else
        {
            int _1164;
            if (lvl3x.x)
            {
                _1164 = 3;
            }
            else
            {
                int _1171;
                if (lvl3x.y)
                {
                    _1171 = 7;
                }
                else
                {
                    int _1178;
                    if (lvl4x.x)
                    {
                        _1178 = 2;
                    }
                    else
                    {
                        int _1184;
                        if (lvl4x.y)
                        {
                            _1184 = 6;
                        }
                        else
                        {
                            int _1191;
                            if (lvl6x.x)
                            {
                                _1191 = 4;
                            }
                            else
                            {
                                _1191 = lvl6x.y ? 8 : 0;
                            }
                            _1184 = _1191;
                        }
                        _1178 = _1184;
                    }
                    _1171 = _1178;
                }
                _1164 = _1171;
            }
            _1157 = _1164;
        }
        _1116 = _1157;
    }
    highp vec4 crn;
    crn.x = float(_1116);
    bool _1213 = lvl1y && Eo.y;
    bool _1222;
    if (!_1213)
    {
        _1222 = lvl3y.x && Eo.x;
    }
    else
    {
        _1222 = _1213;
    }
    bool _1231;
    if (!_1222)
    {
        _1231 = lvl4y.x && Fo.y;
    }
    else
    {
        _1231 = _1222;
    }
    bool _1240;
    if (!_1231)
    {
        _1240 = lvl6y.x && Do.x;
    }
    else
    {
        _1240 = _1231;
    }
    int _1241;
    if (_1240)
    {
        _1241 = 5;
    }
    else
    {
        bool _1257;
        if (!lvl1y)
        {
            bool _1256;
            if (lvl3y.y)
            {
                _1256 = !Eo.z;
            }
            else
            {
                _1256 = lvl3y.y;
            }
            _1257 = _1256;
        }
        else
        {
            _1257 = lvl1y;
        }
        bool _1269;
        if (!_1257)
        {
            bool _1268;
            if (lvl4y.y)
            {
                _1268 = !Bo.y;
            }
            else
            {
                _1268 = lvl4y.y;
            }
            _1269 = _1268;
        }
        else
        {
            _1269 = _1257;
        }
        bool _1281;
        if (!_1269)
        {
            bool _1280;
            if (lvl6y.y)
            {
                _1280 = !Ho.z;
            }
            else
            {
                _1280 = lvl6y.y;
            }
            _1281 = _1280;
        }
        else
        {
            _1281 = _1269;
        }
        int _1282;
        if (_1281)
        {
            _1282 = 3;
        }
        else
        {
            int _1288;
            if (lvl3y.x)
            {
                _1288 = 1;
            }
            else
            {
                int _1294;
                if (lvl3y.y)
                {
                    _1294 = 7;
                }
                else
                {
                    int _1300;
                    if (lvl4y.x)
                    {
                        _1300 = 4;
                    }
                    else
                    {
                        int _1306;
                        if (lvl4y.y)
                        {
                            _1306 = 6;
                        }
                        else
                        {
                            int _1312;
                            if (lvl6y.x)
                            {
                                _1312 = 2;
                            }
                            else
                            {
                                _1312 = lvl6y.y ? 8 : 0;
                            }
                            _1306 = _1312;
                        }
                        _1300 = _1306;
                    }
                    _1294 = _1300;
                }
                _1288 = _1294;
            }
            _1282 = _1288;
        }
        _1241 = _1282;
    }
    crn.y = float(_1241);
    bool _1331 = lvl1z && Eo.z;
    bool _1340;
    if (!_1331)
    {
        _1340 = lvl3z.x && Eo.w;
    }
    else
    {
        _1340 = _1331;
    }
    bool _1349;
    if (!_1340)
    {
        _1349 = lvl4z.x && Fo.z;
    }
    else
    {
        _1349 = _1340;
    }
    bool _1358;
    if (!_1349)
    {
        _1358 = lvl6z.x && Do.w;
    }
    else
    {
        _1358 = _1349;
    }
    int _1359;
    if (_1358)
    {
        _1359 = 7;
    }
    else
    {
        bool _1375;
        if (!lvl1z)
        {
            bool _1374;
            if (lvl3z.y)
            {
                _1374 = !Eo.y;
            }
            else
            {
                _1374 = lvl3z.y;
            }
            _1375 = _1374;
        }
        else
        {
            _1375 = lvl1z;
        }
        bool _1387;
        if (!_1375)
        {
            bool _1386;
            if (lvl4z.y)
            {
                _1386 = !Ho.z;
            }
            else
            {
                _1386 = lvl4z.y;
            }
            _1387 = _1386;
        }
        else
        {
            _1387 = _1375;
        }
        bool _1399;
        if (!_1387)
        {
            bool _1398;
            if (lvl6z.y)
            {
                _1398 = !Bo.y;
            }
            else
            {
                _1398 = lvl6z.y;
            }
            _1399 = _1398;
        }
        else
        {
            _1399 = _1387;
        }
        int _1400;
        if (_1399)
        {
            _1400 = 3;
        }
        else
        {
            int _1406;
            if (lvl3z.x)
            {
                _1406 = 1;
            }
            else
            {
                int _1412;
                if (lvl3z.y)
                {
                    _1412 = 5;
                }
                else
                {
                    int _1418;
                    if (lvl4z.x)
                    {
                        _1418 = 4;
                    }
                    else
                    {
                        int _1424;
                        if (lvl4z.y)
                        {
                            _1424 = 8;
                        }
                        else
                        {
                            int _1430;
                            if (lvl6z.x)
                            {
                                _1430 = 2;
                            }
                            else
                            {
                                _1430 = lvl6z.y ? 6 : 0;
                            }
                            _1424 = _1430;
                        }
                        _1418 = _1424;
                    }
                    _1412 = _1418;
                }
                _1406 = _1412;
            }
            _1400 = _1406;
        }
        _1359 = _1400;
    }
    crn.z = float(_1359);
    bool _1449 = lvl1w && Eo.w;
    bool _1458;
    if (!_1449)
    {
        _1458 = lvl3w.x && Eo.z;
    }
    else
    {
        _1458 = _1449;
    }
    bool _1467;
    if (!_1458)
    {
        _1467 = lvl4w.x && Do.w;
    }
    else
    {
        _1467 = _1458;
    }
    bool _1476;
    if (!_1467)
    {
        _1476 = lvl6w.x && Fo.z;
    }
    else
    {
        _1476 = _1467;
    }
    int _1477;
    if (_1476)
    {
        _1477 = 7;
    }
    else
    {
        bool _1493;
        if (!lvl1w)
        {
            bool _1492;
            if (lvl3w.y)
            {
                _1492 = !Eo.x;
            }
            else
            {
                _1492 = lvl3w.y;
            }
            _1493 = _1492;
        }
        else
        {
            _1493 = lvl1w;
        }
        bool _1505;
        if (!_1493)
        {
            bool _1504;
            if (lvl4w.y)
            {
                _1504 = !Ho.w;
            }
            else
            {
                _1504 = lvl4w.y;
            }
            _1505 = _1504;
        }
        else
        {
            _1505 = _1493;
        }
        bool _1517;
        if (!_1505)
        {
            bool _1516;
            if (lvl6w.y)
            {
                _1516 = !Bo.x;
            }
            else
            {
                _1516 = lvl6w.y;
            }
            _1517 = _1516;
        }
        else
        {
            _1517 = _1505;
        }
        int _1518;
        if (_1517)
        {
            _1518 = 1;
        }
        else
        {
            int _1524;
            if (lvl3w.x)
            {
                _1524 = 3;
            }
            else
            {
                int _1530;
                if (lvl3w.y)
                {
                    _1530 = 5;
                }
                else
                {
                    int _1536;
                    if (lvl4w.x)
                    {
                        _1536 = 2;
                    }
                    else
                    {
                        int _1542;
                        if (lvl4w.y)
                        {
                            _1542 = 8;
                        }
                        else
                        {
                            int _1548;
                            if (lvl6w.x)
                            {
                                _1548 = 4;
                            }
                            else
                            {
                                _1548 = lvl6w.y ? 6 : 0;
                            }
                            _1542 = _1548;
                        }
                        _1536 = _1542;
                    }
                    _1530 = _1536;
                }
                _1524 = _1530;
            }
            _1518 = _1524;
        }
        _1477 = _1518;
    }
    crn.w = float(_1477);
    bool _1569 = lvl2x.x && Eo.x;
    bool _1578;
    if (!_1569)
    {
        _1578 = lvl2x.y && Eo.y;
    }
    else
    {
        _1578 = _1569;
    }
    bool _1587;
    if (!_1578)
    {
        _1587 = lvl5x.x && Do.x;
    }
    else
    {
        _1587 = _1578;
    }
    bool _1596;
    if (!_1587)
    {
        _1596 = lvl5x.y && Fo.y;
    }
    else
    {
        _1596 = _1587;
    }
    int _1597;
    if (_1596)
    {
        _1597 = 5;
    }
    else
    {
        int _1603;
        if (lvl2x.x)
        {
            _1603 = 1;
        }
        else
        {
            int _1609;
            if (lvl2x.y)
            {
                _1609 = 3;
            }
            else
            {
                int _1615;
                if (lvl5x.x)
                {
                    _1615 = 2;
                }
                else
                {
                    int _1621;
                    if (lvl5x.y)
                    {
                        _1621 = 4;
                    }
                    else
                    {
                        int _1636;
                        if (((Ec.x && Dc.z) && Ec.y) && Fc.w)
                        {
                            int _1641;
                            if (Eo.x)
                            {
                                _1641 = Eo.y ? 5 : 3;
                            }
                            else
                            {
                                _1641 = 1;
                            }
                            _1636 = _1641;
                        }
                        else
                        {
                            _1636 = 0;
                        }
                        _1621 = _1636;
                    }
                    _1615 = _1621;
                }
                _1609 = _1615;
            }
            _1603 = _1609;
        }
        _1597 = _1603;
    }
    highp vec4 mid;
    mid.x = float(_1597);
    bool _1665;
    if (lvl2y.x)
    {
        _1665 = !Eo.y;
    }
    else
    {
        _1665 = lvl2y.x;
    }
    bool _1677;
    if (!_1665)
    {
        bool _1676;
        if (lvl2y.y)
        {
            _1676 = !Eo.z;
        }
        else
        {
            _1676 = lvl2y.y;
        }
        _1677 = _1676;
    }
    else
    {
        _1677 = _1665;
    }
    bool _1689;
    if (!_1677)
    {
        bool _1688;
        if (lvl5y.x)
        {
            _1688 = !Bo.y;
        }
        else
        {
            _1688 = lvl5y.x;
        }
        _1689 = _1688;
    }
    else
    {
        _1689 = _1677;
    }
    bool _1701;
    if (!_1689)
    {
        bool _1700;
        if (lvl5y.y)
        {
            _1700 = !Ho.z;
        }
        else
        {
            _1700 = lvl5y.y;
        }
        _1701 = _1700;
    }
    else
    {
        _1701 = _1689;
    }
    int _1702;
    if (_1701)
    {
        _1702 = 3;
    }
    else
    {
        int _1708;
        if (lvl2y.x)
        {
            _1708 = 5;
        }
        else
        {
            int _1714;
            if (lvl2y.y)
            {
                _1714 = 7;
            }
            else
            {
                int _1720;
                if (lvl5y.x)
                {
                    _1720 = 6;
                }
                else
                {
                    int _1726;
                    if (lvl5y.y)
                    {
                        _1726 = 8;
                    }
                    else
                    {
                        int _1741;
                        if (((Ec.y && Bc.w) && Ec.z) && Hc.x)
                        {
                            int _1747;
                            if (!Eo.y)
                            {
                                _1747 = (!Eo.z) ? 3 : 7;
                            }
                            else
                            {
                                _1747 = 5;
                            }
                            _1741 = _1747;
                        }
                        else
                        {
                            _1741 = 0;
                        }
                        _1726 = _1741;
                    }
                    _1720 = _1726;
                }
                _1714 = _1720;
            }
            _1708 = _1714;
        }
        _1702 = _1708;
    }
    mid.y = float(_1702);
    bool _1769 = lvl2z.x && Eo.w;
    bool _1778;
    if (!_1769)
    {
        _1778 = lvl2z.y && Eo.z;
    }
    else
    {
        _1778 = _1769;
    }
    bool _1787;
    if (!_1778)
    {
        _1787 = lvl5z.x && Do.w;
    }
    else
    {
        _1787 = _1778;
    }
    bool _1796;
    if (!_1787)
    {
        _1796 = lvl5z.y && Fo.z;
    }
    else
    {
        _1796 = _1787;
    }
    int _1797;
    if (_1796)
    {
        _1797 = 7;
    }
    else
    {
        int _1803;
        if (lvl2z.x)
        {
            _1803 = 1;
        }
        else
        {
            int _1809;
            if (lvl2z.y)
            {
                _1809 = 3;
            }
            else
            {
                int _1815;
                if (lvl5z.x)
                {
                    _1815 = 2;
                }
                else
                {
                    int _1821;
                    if (lvl5z.y)
                    {
                        _1821 = 4;
                    }
                    else
                    {
                        int _1836;
                        if (((Ec.z && Fc.x) && Ec.w) && Dc.y)
                        {
                            int _1841;
                            if (Eo.z)
                            {
                                _1841 = Eo.w ? 7 : 1;
                            }
                            else
                            {
                                _1841 = 3;
                            }
                            _1836 = _1841;
                        }
                        else
                        {
                            _1836 = 0;
                        }
                        _1821 = _1836;
                    }
                    _1815 = _1821;
                }
                _1809 = _1815;
            }
            _1803 = _1809;
        }
        _1797 = _1803;
    }
    mid.z = float(_1797);
    bool _1865;
    if (lvl2w.x)
    {
        _1865 = !Eo.x;
    }
    else
    {
        _1865 = lvl2w.x;
    }
    bool _1877;
    if (!_1865)
    {
        bool _1876;
        if (lvl2w.y)
        {
            _1876 = !Eo.w;
        }
        else
        {
            _1876 = lvl2w.y;
        }
        _1877 = _1876;
    }
    else
    {
        _1877 = _1865;
    }
    bool _1889;
    if (!_1877)
    {
        bool _1888;
        if (lvl5w.x)
        {
            _1888 = !Bo.x;
        }
        else
        {
            _1888 = lvl5w.x;
        }
        _1889 = _1888;
    }
    else
    {
        _1889 = _1877;
    }
    bool _1901;
    if (!_1889)
    {
        bool _1900;
        if (lvl5w.y)
        {
            _1900 = !Ho.w;
        }
        else
        {
            _1900 = lvl5w.y;
        }
        _1901 = _1900;
    }
    else
    {
        _1901 = _1889;
    }
    int _1902;
    if (_1901)
    {
        _1902 = 1;
    }
    else
    {
        int _1908;
        if (lvl2w.x)
        {
            _1908 = 5;
        }
        else
        {
            int _1914;
            if (lvl2w.y)
            {
                _1914 = 7;
            }
            else
            {
                int _1920;
                if (lvl5w.x)
                {
                    _1920 = 6;
                }
                else
                {
                    int _1926;
                    if (lvl5w.y)
                    {
                        _1926 = 8;
                    }
                    else
                    {
                        int _1941;
                        if (((Ec.w && Hc.y) && Ec.x) && Bc.z)
                        {
                            int _1947;
                            if (!Eo.w)
                            {
                                _1947 = (!Eo.x) ? 1 : 5;
                            }
                            else
                            {
                                _1947 = 7;
                            }
                            _1941 = _1947;
                        }
                        else
                        {
                            _1941 = 0;
                        }
                        _1926 = _1941;
                    }
                    _1920 = _1926;
                }
                _1914 = _1920;
            }
            _1908 = _1914;
        }
        _1902 = _1908;
    }
    mid.w = float(_1902);
    FragColor = (crn + (mid * 9.0)) / vec4(80.0);
}

