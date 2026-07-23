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
    highp float xbr_mode;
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
layout(location = 0) out highp vec4 FragColor;

highp vec4 df(highp vec4 A, highp vec4 B)
{
    return abs(A - B);
}

bvec4 eq2(highp vec4 A, highp vec4 B)
{
    highp vec4 param = A;
    highp vec4 param_1 = B;
    highp vec4 dif = df(param, param_1);
    return bvec4(dif.x < 2.0, dif.y < 2.0, dif.z < 2.0, dif.w < 2.0);
}

bvec4 eq(highp vec4 A, highp vec4 B)
{
    highp vec4 param = A;
    highp vec4 param_1 = B;
    highp vec4 dif = df(param, param_1);
    return bvec4(dif.x < 15.0, dif.y < 15.0, dif.z < 15.0, dif.w < 15.0);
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
    bvec4 e_not_f = notEqual(e, f);
    bvec4 e_not_h = notEqual(e, h);
    highp vec4 param = e;
    highp vec4 param_1 = b;
    bvec4 less2_eb = eq2(param, param_1);
    highp vec4 param_2 = e;
    highp vec4 param_3 = d;
    bvec4 less2_ed = eq2(param_2, param_3);
    highp vec4 param_4 = e;
    highp vec4 param_5 = a;
    bvec4 less2_ea = eq2(param_4, param_5);
    highp vec4 param_6 = f;
    highp vec4 param_7 = f4;
    bvec4 less2_ff4 = eq2(param_6, param_7);
    highp vec4 param_8 = f;
    highp vec4 param_9 = c;
    bvec4 less2_fc = eq2(param_8, param_9);
    highp vec4 param_10 = h;
    highp vec4 param_11 = h5;
    bvec4 less2_hh5 = eq2(param_10, param_11);
    highp vec4 param_12 = h;
    highp vec4 param_13 = g;
    bvec4 less2_hg = eq2(param_12, param_13);
    highp vec4 param_14 = f;
    highp vec4 param_15 = b;
    bvec4 dfthr_fb = eq(param_14, param_15);
    highp vec4 param_16 = f;
    highp vec4 param_17 = c;
    bvec4 dfthr_fc = eq(param_16, param_17);
    highp vec4 param_18 = h;
    highp vec4 param_19 = d;
    bvec4 dfthr_hd = eq(param_18, param_19);
    highp vec4 param_20 = h;
    highp vec4 param_21 = g;
    bvec4 dfthr_hg = eq(param_20, param_21);
    highp vec4 param_22 = e;
    highp vec4 param_23 = i;
    bvec4 dfthr_ei = eq(param_22, param_23);
    highp vec4 param_24 = f;
    highp vec4 param_25 = f4;
    bvec4 dfthr_ff4 = eq(param_24, param_25);
    highp vec4 param_26 = f;
    highp vec4 param_27 = i4;
    bvec4 dfthr_fi4 = eq(param_26, param_27);
    highp vec4 param_28 = h;
    highp vec4 param_29 = h5;
    bvec4 dfthr_hh5 = eq(param_28, param_29);
    highp vec4 param_30 = h;
    highp vec4 param_31 = i5;
    bvec4 dfthr_hi5 = eq(param_30, param_31);
    highp vec4 param_32 = e;
    highp vec4 param_33 = g;
    bvec4 dfthr_eg = eq(param_32, param_33);
    highp vec4 param_34 = e;
    highp vec4 param_35 = c;
    bvec4 dfthr_ec = eq(param_34, param_35);
    bvec4 interp_restriction_lv1;
    if (params.xbr_mode < 0.5)
    {
        bool _630 = e_not_f.x && e_not_h.x;
        bool _659;
        if (_630)
        {
            bool _637 = less2_eb.x || less2_ed.x;
            bool _644;
            if (!_637)
            {
                _644 = !less2_ea.x;
            }
            else
            {
                _644 = _637;
            }
            bool _658;
            if (_644)
            {
                _658 = ((less2_ff4.x || less2_fc.x) || less2_hh5.x) || less2_hg.x;
            }
            else
            {
                _658 = _644;
            }
            _659 = _658;
        }
        else
        {
            _659 = _630;
        }
        bool _721;
        if (_659)
        {
            bool _664 = !dfthr_fb.x;
            bool _670;
            if (_664)
            {
                _670 = !dfthr_fc.x;
            }
            else
            {
                _670 = _664;
            }
            bool _683;
            if (!_670)
            {
                bool _676 = !dfthr_hd.x;
                bool _682;
                if (_676)
                {
                    _682 = !dfthr_hg.x;
                }
                else
                {
                    _682 = _676;
                }
                _683 = _682;
            }
            else
            {
                _683 = _670;
            }
            bool _714;
            if (!_683)
            {
                bool _713;
                if (dfthr_ei.x)
                {
                    bool _693 = !dfthr_ff4.x;
                    bool _699;
                    if (_693)
                    {
                        _699 = !dfthr_fi4.x;
                    }
                    else
                    {
                        _699 = _693;
                    }
                    bool _712;
                    if (!_699)
                    {
                        bool _705 = !dfthr_hh5.x;
                        bool _711;
                        if (_705)
                        {
                            _711 = !dfthr_hi5.x;
                        }
                        else
                        {
                            _711 = _705;
                        }
                        _712 = _711;
                    }
                    else
                    {
                        _712 = _699;
                    }
                    _713 = _712;
                }
                else
                {
                    _713 = dfthr_ei.x;
                }
                _714 = _713;
            }
            else
            {
                _714 = _683;
            }
            _721 = (_714 || dfthr_eg.x) || dfthr_ec.x;
        }
        else
        {
            _721 = _659;
        }
        interp_restriction_lv1.x = _721;
        bool _727 = e_not_f.y && e_not_h.y;
        bool _756;
        if (_727)
        {
            bool _734 = less2_eb.y || less2_ed.y;
            bool _741;
            if (!_734)
            {
                _741 = !less2_ea.y;
            }
            else
            {
                _741 = _734;
            }
            bool _755;
            if (_741)
            {
                _755 = ((less2_ff4.y || less2_fc.y) || less2_hh5.y) || less2_hg.y;
            }
            else
            {
                _755 = _741;
            }
            _756 = _755;
        }
        else
        {
            _756 = _727;
        }
        bool _818;
        if (_756)
        {
            bool _761 = !dfthr_fb.y;
            bool _767;
            if (_761)
            {
                _767 = !dfthr_fc.y;
            }
            else
            {
                _767 = _761;
            }
            bool _780;
            if (!_767)
            {
                bool _773 = !dfthr_hd.y;
                bool _779;
                if (_773)
                {
                    _779 = !dfthr_hg.y;
                }
                else
                {
                    _779 = _773;
                }
                _780 = _779;
            }
            else
            {
                _780 = _767;
            }
            bool _811;
            if (!_780)
            {
                bool _810;
                if (dfthr_ei.y)
                {
                    bool _790 = !dfthr_ff4.y;
                    bool _796;
                    if (_790)
                    {
                        _796 = !dfthr_fi4.y;
                    }
                    else
                    {
                        _796 = _790;
                    }
                    bool _809;
                    if (!_796)
                    {
                        bool _802 = !dfthr_hh5.y;
                        bool _808;
                        if (_802)
                        {
                            _808 = !dfthr_hi5.y;
                        }
                        else
                        {
                            _808 = _802;
                        }
                        _809 = _808;
                    }
                    else
                    {
                        _809 = _796;
                    }
                    _810 = _809;
                }
                else
                {
                    _810 = dfthr_ei.y;
                }
                _811 = _810;
            }
            else
            {
                _811 = _780;
            }
            _818 = (_811 || dfthr_eg.y) || dfthr_ec.y;
        }
        else
        {
            _818 = _756;
        }
        interp_restriction_lv1.y = _818;
        bool _824 = e_not_f.z && e_not_h.z;
        bool _853;
        if (_824)
        {
            bool _831 = less2_eb.z || less2_ed.z;
            bool _838;
            if (!_831)
            {
                _838 = !less2_ea.z;
            }
            else
            {
                _838 = _831;
            }
            bool _852;
            if (_838)
            {
                _852 = ((less2_ff4.z || less2_fc.z) || less2_hh5.z) || less2_hg.z;
            }
            else
            {
                _852 = _838;
            }
            _853 = _852;
        }
        else
        {
            _853 = _824;
        }
        bool _915;
        if (_853)
        {
            bool _858 = !dfthr_fb.z;
            bool _864;
            if (_858)
            {
                _864 = !dfthr_fc.z;
            }
            else
            {
                _864 = _858;
            }
            bool _877;
            if (!_864)
            {
                bool _870 = !dfthr_hd.z;
                bool _876;
                if (_870)
                {
                    _876 = !dfthr_hg.z;
                }
                else
                {
                    _876 = _870;
                }
                _877 = _876;
            }
            else
            {
                _877 = _864;
            }
            bool _908;
            if (!_877)
            {
                bool _907;
                if (dfthr_ei.z)
                {
                    bool _887 = !dfthr_ff4.z;
                    bool _893;
                    if (_887)
                    {
                        _893 = !dfthr_fi4.z;
                    }
                    else
                    {
                        _893 = _887;
                    }
                    bool _906;
                    if (!_893)
                    {
                        bool _899 = !dfthr_hh5.z;
                        bool _905;
                        if (_899)
                        {
                            _905 = !dfthr_hi5.z;
                        }
                        else
                        {
                            _905 = _899;
                        }
                        _906 = _905;
                    }
                    else
                    {
                        _906 = _893;
                    }
                    _907 = _906;
                }
                else
                {
                    _907 = dfthr_ei.z;
                }
                _908 = _907;
            }
            else
            {
                _908 = _877;
            }
            _915 = (_908 || dfthr_eg.z) || dfthr_ec.z;
        }
        else
        {
            _915 = _853;
        }
        interp_restriction_lv1.z = _915;
        bool _921 = e_not_f.w && e_not_h.w;
        bool _950;
        if (_921)
        {
            bool _928 = less2_eb.w || less2_ed.w;
            bool _935;
            if (!_928)
            {
                _935 = !less2_ea.w;
            }
            else
            {
                _935 = _928;
            }
            bool _949;
            if (_935)
            {
                _949 = ((less2_ff4.w || less2_fc.w) || less2_hh5.w) || less2_hg.w;
            }
            else
            {
                _949 = _935;
            }
            _950 = _949;
        }
        else
        {
            _950 = _921;
        }
        bool _1012;
        if (_950)
        {
            bool _955 = !dfthr_fb.w;
            bool _961;
            if (_955)
            {
                _961 = !dfthr_fc.w;
            }
            else
            {
                _961 = _955;
            }
            bool _974;
            if (!_961)
            {
                bool _967 = !dfthr_hd.w;
                bool _973;
                if (_967)
                {
                    _973 = !dfthr_hg.w;
                }
                else
                {
                    _973 = _967;
                }
                _974 = _973;
            }
            else
            {
                _974 = _961;
            }
            bool _1005;
            if (!_974)
            {
                bool _1004;
                if (dfthr_ei.w)
                {
                    bool _984 = !dfthr_ff4.w;
                    bool _990;
                    if (_984)
                    {
                        _990 = !dfthr_fi4.w;
                    }
                    else
                    {
                        _990 = _984;
                    }
                    bool _1003;
                    if (!_990)
                    {
                        bool _996 = !dfthr_hh5.w;
                        bool _1002;
                        if (_996)
                        {
                            _1002 = !dfthr_hi5.w;
                        }
                        else
                        {
                            _1002 = _996;
                        }
                        _1003 = _1002;
                    }
                    else
                    {
                        _1003 = _990;
                    }
                    _1004 = _1003;
                }
                else
                {
                    _1004 = dfthr_ei.w;
                }
                _1005 = _1004;
            }
            else
            {
                _1005 = _974;
            }
            _1012 = (_1005 || dfthr_eg.w) || dfthr_ec.w;
        }
        else
        {
            _1012 = _950;
        }
        interp_restriction_lv1.w = _1012;
    }
    else
    {
        bool _1019 = e_not_f.x && e_not_h.x;
        bool _1048;
        if (_1019)
        {
            bool _1026 = less2_eb.x || less2_ed.x;
            bool _1033;
            if (!_1026)
            {
                _1033 = !less2_ea.x;
            }
            else
            {
                _1033 = _1026;
            }
            bool _1047;
            if (_1033)
            {
                _1047 = ((less2_ff4.x || less2_fc.x) || less2_hh5.x) || less2_hg.x;
            }
            else
            {
                _1047 = _1033;
            }
            _1048 = _1047;
        }
        else
        {
            _1048 = _1019;
        }
        bool _1084;
        if (_1048)
        {
            bool _1053 = !dfthr_fb.x;
            bool _1059;
            if (_1053)
            {
                _1059 = !dfthr_hd.x;
            }
            else
            {
                _1059 = _1053;
            }
            bool _1077;
            if (!_1059)
            {
                bool _1070;
                if (dfthr_ei.x)
                {
                    _1070 = !dfthr_fi4.x;
                }
                else
                {
                    _1070 = dfthr_ei.x;
                }
                bool _1076;
                if (_1070)
                {
                    _1076 = !dfthr_hi5.x;
                }
                else
                {
                    _1076 = _1070;
                }
                _1077 = _1076;
            }
            else
            {
                _1077 = _1059;
            }
            _1084 = (_1077 || dfthr_eg.x) || dfthr_ec.x;
        }
        else
        {
            _1084 = _1048;
        }
        interp_restriction_lv1.x = _1084;
        bool _1090 = e_not_f.y && e_not_h.y;
        bool _1119;
        if (_1090)
        {
            bool _1097 = less2_eb.y || less2_ed.y;
            bool _1104;
            if (!_1097)
            {
                _1104 = !less2_ea.y;
            }
            else
            {
                _1104 = _1097;
            }
            bool _1118;
            if (_1104)
            {
                _1118 = ((less2_ff4.y || less2_fc.y) || less2_hh5.y) || less2_hg.y;
            }
            else
            {
                _1118 = _1104;
            }
            _1119 = _1118;
        }
        else
        {
            _1119 = _1090;
        }
        bool _1155;
        if (_1119)
        {
            bool _1124 = !dfthr_fb.y;
            bool _1130;
            if (_1124)
            {
                _1130 = !dfthr_hd.y;
            }
            else
            {
                _1130 = _1124;
            }
            bool _1148;
            if (!_1130)
            {
                bool _1141;
                if (dfthr_ei.y)
                {
                    _1141 = !dfthr_fi4.y;
                }
                else
                {
                    _1141 = dfthr_ei.y;
                }
                bool _1147;
                if (_1141)
                {
                    _1147 = !dfthr_hi5.y;
                }
                else
                {
                    _1147 = _1141;
                }
                _1148 = _1147;
            }
            else
            {
                _1148 = _1130;
            }
            _1155 = (_1148 || dfthr_eg.y) || dfthr_ec.y;
        }
        else
        {
            _1155 = _1119;
        }
        interp_restriction_lv1.y = _1155;
        bool _1161 = e_not_f.z && e_not_h.z;
        bool _1190;
        if (_1161)
        {
            bool _1168 = less2_eb.z || less2_ed.z;
            bool _1175;
            if (!_1168)
            {
                _1175 = !less2_ea.z;
            }
            else
            {
                _1175 = _1168;
            }
            bool _1189;
            if (_1175)
            {
                _1189 = ((less2_ff4.z || less2_fc.z) || less2_hh5.z) || less2_hg.z;
            }
            else
            {
                _1189 = _1175;
            }
            _1190 = _1189;
        }
        else
        {
            _1190 = _1161;
        }
        bool _1226;
        if (_1190)
        {
            bool _1195 = !dfthr_fb.z;
            bool _1201;
            if (_1195)
            {
                _1201 = !dfthr_hd.z;
            }
            else
            {
                _1201 = _1195;
            }
            bool _1219;
            if (!_1201)
            {
                bool _1212;
                if (dfthr_ei.z)
                {
                    _1212 = !dfthr_fi4.z;
                }
                else
                {
                    _1212 = dfthr_ei.z;
                }
                bool _1218;
                if (_1212)
                {
                    _1218 = !dfthr_hi5.z;
                }
                else
                {
                    _1218 = _1212;
                }
                _1219 = _1218;
            }
            else
            {
                _1219 = _1201;
            }
            _1226 = (_1219 || dfthr_eg.z) || dfthr_ec.z;
        }
        else
        {
            _1226 = _1190;
        }
        interp_restriction_lv1.z = _1226;
        bool _1232 = e_not_f.w && e_not_h.w;
        bool _1261;
        if (_1232)
        {
            bool _1239 = less2_eb.w || less2_ed.w;
            bool _1246;
            if (!_1239)
            {
                _1246 = !less2_ea.w;
            }
            else
            {
                _1246 = _1239;
            }
            bool _1260;
            if (_1246)
            {
                _1260 = ((less2_ff4.w || less2_fc.w) || less2_hh5.w) || less2_hg.w;
            }
            else
            {
                _1260 = _1246;
            }
            _1261 = _1260;
        }
        else
        {
            _1261 = _1232;
        }
        bool _1297;
        if (_1261)
        {
            bool _1266 = !dfthr_fb.w;
            bool _1272;
            if (_1266)
            {
                _1272 = !dfthr_hd.w;
            }
            else
            {
                _1272 = _1266;
            }
            bool _1290;
            if (!_1272)
            {
                bool _1283;
                if (dfthr_ei.w)
                {
                    _1283 = !dfthr_fi4.w;
                }
                else
                {
                    _1283 = dfthr_ei.w;
                }
                bool _1289;
                if (_1283)
                {
                    _1289 = !dfthr_hi5.w;
                }
                else
                {
                    _1289 = _1283;
                }
                _1290 = _1289;
            }
            else
            {
                _1290 = _1272;
            }
            _1297 = (_1290 || dfthr_eg.w) || dfthr_ec.w;
        }
        else
        {
            _1297 = _1261;
        }
        interp_restriction_lv1.w = _1297;
    }
    bool _1304 = e.x != g.x;
    bool _1312;
    if (_1304)
    {
        _1312 = d.x != g.x;
    }
    else
    {
        _1312 = _1304;
    }
    bvec4 interp_restriction_lv2_left;
    interp_restriction_lv2_left.x = _1312;
    bool _1318 = e.y != g.y;
    bool _1326;
    if (_1318)
    {
        _1326 = d.y != g.y;
    }
    else
    {
        _1326 = _1318;
    }
    interp_restriction_lv2_left.y = _1326;
    bool _1332 = e.z != g.z;
    bool _1340;
    if (_1332)
    {
        _1340 = d.z != g.z;
    }
    else
    {
        _1340 = _1332;
    }
    interp_restriction_lv2_left.z = _1340;
    bool _1346 = e.w != g.w;
    bool _1354;
    if (_1346)
    {
        _1354 = d.w != g.w;
    }
    else
    {
        _1354 = _1346;
    }
    interp_restriction_lv2_left.w = _1354;
    bool _1361 = e.x != c.x;
    bool _1369;
    if (_1361)
    {
        _1369 = b.x != c.x;
    }
    else
    {
        _1369 = _1361;
    }
    bvec4 interp_restriction_lv2_up;
    interp_restriction_lv2_up.x = _1369;
    bool _1375 = e.y != c.y;
    bool _1383;
    if (_1375)
    {
        _1383 = b.y != c.y;
    }
    else
    {
        _1383 = _1375;
    }
    interp_restriction_lv2_up.y = _1383;
    bool _1389 = e.z != c.z;
    bool _1397;
    if (_1389)
    {
        _1397 = b.z != c.z;
    }
    else
    {
        _1397 = _1389;
    }
    interp_restriction_lv2_up.z = _1397;
    bool _1403 = e.w != c.w;
    bool _1411;
    if (_1403)
    {
        _1411 = b.w != c.w;
    }
    else
    {
        _1411 = _1403;
    }
    interp_restriction_lv2_up.w = _1411;
    highp vec4 fx45 = smoothstep(Co - vec4(0.4000000059604644775390625), Co + vec4(0.4000000059604644775390625), fx);
    highp vec4 fx30 = smoothstep(Cx - vec4(0.4000000059604644775390625), Cx + vec4(0.4000000059604644775390625), fx_left);
    highp vec4 fx60 = smoothstep(Cy - vec4(0.4000000059604644775390625), Cy + vec4(0.4000000059604644775390625), fx_up);
    highp vec4 param_36 = e;
    highp vec4 param_37 = c;
    highp vec4 param_38 = g;
    highp vec4 param_39 = i;
    highp vec4 param_40 = h5;
    highp vec4 param_41 = f4;
    highp vec4 param_42 = h;
    highp vec4 param_43 = f;
    highp vec4 wd1 = weighted_distance(param_36, param_37, param_38, param_39, param_40, param_41, param_42, param_43);
    highp vec4 param_44 = h;
    highp vec4 param_45 = d;
    highp vec4 param_46 = i5;
    highp vec4 param_47 = f;
    highp vec4 param_48 = i4;
    highp vec4 param_49 = b;
    highp vec4 param_50 = e;
    highp vec4 param_51 = i;
    highp vec4 wd2 = weighted_distance(param_44, param_45, param_46, param_47, param_48, param_49, param_50, param_51);
    bvec4 edr;
    edr.x = ((wd1.x + 3.5) < wd2.x) && interp_restriction_lv1.x;
    edr.y = ((wd1.y + 3.5) < wd2.y) && interp_restriction_lv1.y;
    edr.z = ((wd1.z + 3.5) < wd2.z) && interp_restriction_lv1.z;
    edr.w = ((wd1.w + 3.5) < wd2.w) && interp_restriction_lv1.w;
    highp vec4 param_52 = f;
    highp vec4 param_53 = g;
    highp vec4 diff_fg = df(param_52, param_53);
    highp vec4 param_54 = h;
    highp vec4 param_55 = c;
    highp vec4 diff_hc = df(param_54, param_55);
    bvec4 edr_left;
    edr_left.x = ((2.0 * diff_fg.x) <= diff_hc.x) && interp_restriction_lv2_left.x;
    edr_left.y = ((2.0 * diff_fg.y) <= diff_hc.y) && interp_restriction_lv2_left.y;
    edr_left.z = ((2.0 * diff_fg.z) <= diff_hc.z) && interp_restriction_lv2_left.z;
    edr_left.w = ((2.0 * diff_fg.w) <= diff_hc.w) && interp_restriction_lv2_left.w;
    bvec4 edr_up;
    edr_up.x = (diff_fg.x >= (2.0 * diff_hc.x)) && interp_restriction_lv2_up.x;
    edr_up.y = (diff_fg.y >= (2.0 * diff_hc.y)) && interp_restriction_lv2_up.y;
    edr_up.z = (diff_fg.z >= (2.0 * diff_hc.z)) && interp_restriction_lv2_up.z;
    edr_up.w = (diff_fg.w >= (2.0 * diff_hc.w)) && interp_restriction_lv2_up.w;
    bool _1616;
    if (edr.x)
    {
        _1616 = fx45.x != 0.0;
    }
    else
    {
        _1616 = edr.x;
    }
    bvec4 nc45;
    nc45.x = _1616;
    bool _1625;
    if (edr.y)
    {
        _1625 = fx45.y != 0.0;
    }
    else
    {
        _1625 = edr.y;
    }
    nc45.y = _1625;
    bool _1634;
    if (edr.z)
    {
        _1634 = fx45.z != 0.0;
    }
    else
    {
        _1634 = edr.z;
    }
    nc45.z = _1634;
    bool _1643;
    if (edr.w)
    {
        _1643 = fx45.w != 0.0;
    }
    else
    {
        _1643 = edr.w;
    }
    nc45.w = _1643;
    bool _1650 = edr.x && edr_left.x;
    bool _1656;
    if (_1650)
    {
        _1656 = fx30.x != 0.0;
    }
    else
    {
        _1656 = _1650;
    }
    bvec4 nc30;
    nc30.x = _1656;
    bool _1662 = edr.y && edr_left.y;
    bool _1668;
    if (_1662)
    {
        _1668 = fx30.y != 0.0;
    }
    else
    {
        _1668 = _1662;
    }
    nc30.y = _1668;
    bool _1674 = edr.z && edr_left.z;
    bool _1680;
    if (_1674)
    {
        _1680 = fx30.z != 0.0;
    }
    else
    {
        _1680 = _1674;
    }
    nc30.z = _1680;
    bool _1686 = edr.w && edr_left.w;
    bool _1692;
    if (_1686)
    {
        _1692 = fx30.w != 0.0;
    }
    else
    {
        _1692 = _1686;
    }
    nc30.w = _1692;
    bool _1699 = edr.x && edr_up.x;
    bool _1705;
    if (_1699)
    {
        _1705 = fx60.x != 0.0;
    }
    else
    {
        _1705 = _1699;
    }
    bvec4 nc60;
    nc60.x = _1705;
    bool _1711 = edr.y && edr_up.y;
    bool _1717;
    if (_1711)
    {
        _1717 = fx60.y != 0.0;
    }
    else
    {
        _1717 = _1711;
    }
    nc60.y = _1717;
    bool _1723 = edr.z && edr_up.z;
    bool _1729;
    if (_1723)
    {
        _1729 = fx60.z != 0.0;
    }
    else
    {
        _1729 = _1723;
    }
    nc60.z = _1729;
    bool _1735 = edr.w && edr_up.w;
    bool _1741;
    if (_1735)
    {
        _1741 = fx60.w != 0.0;
    }
    else
    {
        _1741 = _1735;
    }
    nc60.w = _1741;
    highp vec4 param_56 = e;
    highp vec4 param_57 = f;
    highp vec4 diff_ef = df(param_56, param_57);
    highp vec4 param_58 = e;
    highp vec4 param_59 = h;
    highp vec4 diff_eh = df(param_58, param_59);
    bvec4 px;
    px.x = diff_ef.x <= diff_eh.x;
    px.y = diff_ef.y <= diff_eh.y;
    px.z = diff_ef.z <= diff_eh.z;
    px.w = diff_ef.w <= diff_eh.w;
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
    highp float _1827;
    if (s.x < 0.5)
    {
        _1827 = 2.0 * s.x;
    }
    else
    {
        _1827 = 2.0 * (1.0 - s.x);
    }
    highp vec3 m;
    m.x = _1827;
    highp float _1843;
    if (s.y < 0.5)
    {
        _1843 = 2.0 * s.y;
    }
    else
    {
        _1843 = 2.0 * (1.0 - s.y);
    }
    m.y = _1843;
    highp float _1859;
    if (s.z < 0.5)
    {
        _1859 = 2.0 * s.z;
    }
    else
    {
        _1859 = 2.0 * (1.0 - s.z);
    }
    m.z = _1859;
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
    highp float _1928;
    if (s.x < 0.5)
    {
        _1928 = 2.0 * s.x;
    }
    else
    {
        _1928 = 2.0 * (1.0 - s.x);
    }
    m.x = _1928;
    highp float _1944;
    if (s.y < 0.5)
    {
        _1944 = 2.0 * s.y;
    }
    else
    {
        _1944 = 2.0 * (1.0 - s.y);
    }
    m.y = _1944;
    highp float _1960;
    if (s.z < 0.5)
    {
        _1960 = 2.0 * s.z;
    }
    else
    {
        _1960 = 2.0 * (1.0 - s.z);
    }
    m.z = _1960;
    m = min(m, abs(bb) * 0.64999997615814208984375);
    m = min(m, abs(cc) * 0.64999997615814208984375);
    t = clamp(t, -m, m);
    highp vec3 s0 = (t * ((2.0 * fp.x) - 1.0)) + s;
    bvec4 nc;
    nc.x = (nc30.x || nc60.x) || nc45.x;
    nc.y = (nc30.y || nc60.y) || nc45.y;
    nc.z = (nc30.z || nc60.z) || nc45.z;
    nc.w = (nc30.w || nc60.w) || nc45.w;
    highp float blend2 = 0.0;
    highp float blend1 = 0.0;
    highp vec4 final45 = vec4(dot(vec4(nc45), fx45));
    highp vec4 final30 = vec4(dot(vec4(nc30), fx30));
    highp vec4 final60 = vec4(dot(vec4(nc60), fx60));
    highp vec4 maximo = max(max(final30, final60), final45);
    highp vec3 pix1;
    if (nc.x)
    {
        bvec3 _2072 = bvec3(px.x);
        pix1 = vec3(_2072.x ? F.x : H.x, _2072.y ? F.y : H.y, _2072.z ? F.z : H.z);
        blend1 = maximo.x;
    }
    else
    {
        if (nc.y)
        {
            bvec3 _2085 = bvec3(px.y);
            pix1 = vec3(_2085.x ? B.x : F.x, _2085.y ? B.y : F.y, _2085.z ? B.z : F.z);
            blend1 = maximo.y;
        }
        else
        {
            if (nc.z)
            {
                bvec3 _2098 = bvec3(px.z);
                pix1 = vec3(_2098.x ? D.x : B.x, _2098.y ? D.y : B.y, _2098.z ? D.z : B.z);
                blend1 = maximo.z;
            }
            else
            {
                if (nc.w)
                {
                    bvec3 _2111 = bvec3(px.w);
                    pix1 = vec3(_2111.x ? H.x : D.x, _2111.y ? H.y : D.y, _2111.z ? H.z : D.z);
                    blend1 = maximo.w;
                }
            }
        }
    }
    highp vec3 pix2;
    if (nc.w)
    {
        bvec3 _2124 = bvec3(px.w);
        pix2 = vec3(_2124.x ? H.x : D.x, _2124.y ? H.y : D.y, _2124.z ? H.z : D.z);
        blend2 = maximo.w;
    }
    else
    {
        if (nc.z)
        {
            bvec3 _2137 = bvec3(px.z);
            pix2 = vec3(_2137.x ? D.x : B.x, _2137.y ? D.y : B.y, _2137.z ? D.z : B.z);
            blend2 = maximo.z;
        }
        else
        {
            if (nc.y)
            {
                bvec3 _2150 = bvec3(px.y);
                pix2 = vec3(_2150.x ? B.x : F.x, _2150.y ? B.y : F.y, _2150.z ? B.z : F.z);
                blend2 = maximo.y;
            }
            else
            {
                if (nc.x)
                {
                    bvec3 _2163 = bvec3(px.x);
                    pix2 = vec3(_2163.x ? F.x : H.x, _2163.y ? F.y : H.y, _2163.z ? F.z : H.z);
                    blend2 = maximo.x;
                }
            }
        }
    }
    highp vec3 res1 = mix(s0, pix1, vec3(blend1));
    highp vec3 res2 = mix(s0, pix2, vec3(blend2));
    highp vec3 param_60 = E;
    highp vec3 param_61 = res1;
    highp vec3 param_62 = E;
    highp vec3 param_63 = res2;
    res = mix(res1, res2, vec3(step(c_df(param_60, param_61), c_df(param_62, param_63))));
    highp vec3 color = pow(res, vec3(2.400000095367431640625));
    highp float ddy = fp.y - 0.5;
    highp float v_weight_00 = ddy / 0.579999983310699462890625;
    if (v_weight_00 > 1.0)
    {
        v_weight_00 = 1.0;
    }
    v_weight_00 = 1.0 - (v_weight_00 * v_weight_00);
    v_weight_00 *= v_weight_00;
    color *= vec3(v_weight_00);
    highp vec3 coords10;
    if (ddy > 0.0)
    {
        coords10 = H;
        ddy = 1.0 - ddy;
    }
    else
    {
        coords10 = B;
        ddy = 1.0 + ddy;
    }
    highp vec3 colorNB = pow(coords10, vec3(2.400000095367431640625));
    highp float v_weight_10 = ddy / 0.579999983310699462890625;
    if (v_weight_10 > 1.0)
    {
        v_weight_10 = 1.0;
    }
    v_weight_10 = 1.0 - (v_weight_10 * v_weight_10);
    v_weight_10 *= v_weight_10;
    color += (colorNB * vec3(v_weight_10));
    color *= vec3(1.4500000476837158203125);
    FragColor = vec4(clamp(pow(color, vec3(0.4545454680919647216796875)), vec3(0.0), vec3(1.0)), 1.0);
}

