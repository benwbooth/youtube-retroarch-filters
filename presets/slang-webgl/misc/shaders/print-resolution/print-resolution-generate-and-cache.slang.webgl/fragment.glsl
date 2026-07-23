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
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp vec4 OutputSize;
    highp vec4 FinalViewportSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D TextGeneratePassFeedback;
uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
highp vec2 ch_spc;
highp vec2 ch_exc;
highp vec2 ch_quo;
highp vec2 ch_hsh;
highp vec2 ch_dol;
highp vec2 ch_pct;
highp vec2 ch_amp;
highp vec2 ch_apo;
highp vec2 ch_lbr;
highp vec2 ch_rbr;
highp vec2 ch_ast;
highp vec2 ch_crs;
highp vec2 ch_per;
highp vec2 ch_dsh;
highp vec2 ch_com;
highp vec2 ch_lsl;
highp vec2 ch_0;
highp vec2 ch_1;
highp vec2 ch_2;
highp vec2 ch_3;
highp vec2 ch_4;
highp vec2 ch_5;
highp vec2 ch_6;
highp vec2 ch_7;
highp vec2 ch_8;
highp vec2 ch_9;
highp vec2 ch_col;
highp vec2 ch_scl;
highp vec2 ch_les;
highp vec2 ch_equ;
highp vec2 ch_grt;
highp vec2 ch_que;
highp vec2 ch_ats;
highp vec2 ch_A;
highp vec2 ch_B;
highp vec2 ch_C;
highp vec2 ch_D;
highp vec2 ch_E;
highp vec2 ch_F;
highp vec2 ch_G;
highp vec2 ch_H;
highp vec2 ch_I;
highp vec2 ch_J;
highp vec2 ch_K;
highp vec2 ch_L;
highp vec2 ch_M;
highp vec2 ch_N;
highp vec2 ch_O;
highp vec2 ch_P;
highp vec2 ch_Q;
highp vec2 ch_R;
highp vec2 ch_S;
highp vec2 ch_T;
highp vec2 ch_U;
highp vec2 ch_V;
highp vec2 ch_W;
highp vec2 ch_X;
highp vec2 ch_Y;
highp vec2 ch_Z;
highp vec2 ch_lsb;
highp vec2 ch_rsl;
highp vec2 ch_rsb;
highp vec2 ch_pow;
highp vec2 ch_usc;
highp vec2 ch_a;
highp vec2 ch_b;
highp vec2 ch_c;
highp vec2 ch_d;
highp vec2 ch_e;
highp vec2 ch_f;
highp vec2 ch_g;
highp vec2 ch_h;
highp vec2 ch_i;
highp vec2 ch_j;
highp vec2 ch_k;
highp vec2 ch_l;
highp vec2 ch_m;
highp vec2 ch_n;
highp vec2 ch_o;
highp vec2 ch_p;
highp vec2 ch_q;
highp vec2 ch_r;
highp vec2 ch_s;
highp vec2 ch_t;
highp vec2 ch_u;
highp vec2 ch_v;
highp vec2 ch_w;
highp vec2 ch_x;
highp vec2 ch_y;
highp vec2 ch_z;
highp vec2 ch_lpa;
highp vec2 ch_bar;
highp vec2 ch_rpa;
highp vec2 ch_tid;
highp vec2 ch_lar;
highp float TEXT_MASK;
highp vec2 CUR_UV;
highp vec2 print_pos;
highp vec2 res;

highp float GetTestValue()
{
    highp float out_val = ((((((params.OriginalSize.x + params.OriginalSize.y) + params.SourceSize.x) + params.SourceSize.y) + params.OutputSize.x) + params.OutputSize.y) + params.FinalViewportSize.x) + params.FinalViewportSize.y;
    return out_val;
}

highp float extract_bit(highp float n, inout highp float b)
{
    b = clamp(b, -1.0, 22.0);
    return floor(mod(floor(n / pow(2.0, floor(b))), 2.0));
}

highp float sprite(highp vec2 spr, highp vec2 size, inout highp vec2 uv)
{
    uv = floor(uv);
    highp float bit = ((size.x - uv.x) - 1.0) + (uv.y * size.x);
    bool bounds = all(greaterThanEqual(uv, vec2(0.0)));
    bool _445;
    if (bounds)
    {
        _445 = all(lessThan(uv, size));
    }
    else
    {
        _445 = bounds;
    }
    bounds = _445;
    highp float _447;
    if (bounds)
    {
        highp float param = spr.x;
        highp float param_1 = bit - 21.0;
        highp float _457 = extract_bit(param, param_1);
        highp float param_2 = spr.y;
        highp float param_3 = bit;
        highp float _463 = extract_bit(param_2, param_3);
        _447 = _457 + _463;
    }
    else
    {
        _447 = 0.0;
    }
    return _447;
}

highp float char_px(highp vec2 ch, highp vec2 uv)
{
    highp vec2 param = ch;
    highp vec2 param_1 = vec2(6.0, 7.0);
    highp vec2 param_2 = uv - print_pos;
    highp float _479 = sprite(param, param_1, param_2);
    highp float px = _479;
    print_pos.x += 6.0;
    return px;
}

highp vec2 GetIntegerScaleMult()
{
    highp float epsilon = 0.00999999977648258209228515625;
    highp vec2 integer_scale = params.FinalViewportSize.xy / params.OriginalSize.xy;
    highp float _708;
    if (abs(integer_scale.x - round(integer_scale.x)) < epsilon)
    {
        _708 = round(integer_scale.x);
    }
    else
    {
        _708 = integer_scale.x;
    }
    highp float _727;
    if (abs(integer_scale.y - round(integer_scale.y)) < epsilon)
    {
        _727 = round(integer_scale.y);
    }
    else
    {
        _727 = integer_scale.y;
    }
    integer_scale = vec2(_708, _727);
    return integer_scale;
}

highp vec2 get_digit(inout highp float d)
{
    d = floor(d);
    if (d == 0.0)
    {
        return ch_0;
    }
    if (d == 1.0)
    {
        return ch_1;
    }
    if (d == 2.0)
    {
        return ch_2;
    }
    if (d == 3.0)
    {
        return ch_3;
    }
    if (d == 4.0)
    {
        return ch_4;
    }
    if (d == 5.0)
    {
        return ch_5;
    }
    if (d == 6.0)
    {
        return ch_6;
    }
    if (d == 7.0)
    {
        return ch_7;
    }
    if (d == 8.0)
    {
        return ch_8;
    }
    if (d == 9.0)
    {
        return ch_9;
    }
    return vec2(0.0);
}

highp float print_integer(highp float number, int zeros, highp vec2 uv)
{
    highp float result = 0.0;
    for (int i = 4; i >= 0; i--)
    {
        highp float digit = mod(number / pow(10.0, float(i)), 10.0);
        if (((abs(number) > pow(10.0, float(i))) || (zeros > i)) || (i == 0))
        {
            highp float param = digit;
            highp vec2 _672 = get_digit(param);
            highp vec2 param_1 = _672;
            highp vec2 param_2 = uv;
            highp float _676 = char_px(param_1, param_2);
            result += _676;
        }
    }
    return result;
}

highp float print_number(highp float number, highp vec2 pos, highp vec2 uv)
{
    highp vec2 dec_pos = pos;
    highp float result = 0.0;
    for (int i = 3; i >= (-2); i--)
    {
        highp float clip = float((abs(number) > pow(10.0, float(i))) || (i == 0));
        highp float digit = mod(number / pow(10.0, float(i)), 10.0);
        if (i == (-1))
        {
            highp vec2 param = ch_per;
            highp vec2 param_1 = vec2(6.0, 7.0);
            highp vec2 param_2 = uv - dec_pos;
            highp float _601 = sprite(param, param_1, param_2);
            result += (_601 * clip);
            dec_pos.x += (6.0 * clip);
        }
        highp float param_3 = digit;
        highp vec2 _614 = get_digit(param_3);
        highp vec2 param_4 = _614;
        highp vec2 param_5 = vec2(6.0, 7.0);
        highp vec2 param_6 = uv - dec_pos;
        highp float _621 = sprite(param_4, param_5, param_6);
        result += (_621 * clip);
        dec_pos.x += (6.0 * clip);
    }
    return result;
}

highp float DrawResolutions(highp vec2 uv)
{
    highp float col = 0.0;
    highp float current_line_index = 0.0;
    highp float margin = 11.0;
    print_pos = vec2(margin, 0.0);
    TEXT_MASK = 0.0;
    CUR_UV = uv;
    print_pos.x = margin;
    print_pos.y += 11.0;
    highp vec2 param = ch_I;
    highp vec2 param_1 = CUR_UV;
    highp float _758 = char_px(param, param_1);
    TEXT_MASK += _758;
    highp vec2 param_2 = ch_n;
    highp vec2 param_3 = CUR_UV;
    highp float _765 = char_px(param_2, param_3);
    TEXT_MASK += _765;
    highp vec2 param_4 = ch_t;
    highp vec2 param_5 = CUR_UV;
    highp float _772 = char_px(param_4, param_5);
    TEXT_MASK += _772;
    highp vec2 param_6 = ch_spc;
    highp vec2 param_7 = CUR_UV;
    highp float _779 = char_px(param_6, param_7);
    TEXT_MASK += _779;
    highp vec2 param_8 = ch_S;
    highp vec2 param_9 = CUR_UV;
    highp float _786 = char_px(param_8, param_9);
    TEXT_MASK += _786;
    highp vec2 param_10 = ch_c;
    highp vec2 param_11 = CUR_UV;
    highp float _793 = char_px(param_10, param_11);
    TEXT_MASK += _793;
    highp vec2 param_12 = ch_l;
    highp vec2 param_13 = CUR_UV;
    highp float _800 = char_px(param_12, param_13);
    TEXT_MASK += _800;
    highp vec2 param_14 = ch_spc;
    highp vec2 param_15 = CUR_UV;
    highp float _807 = char_px(param_14, param_15);
    TEXT_MASK += _807;
    highp vec2 param_16 = ch_V;
    highp vec2 param_17 = CUR_UV;
    highp float _814 = char_px(param_16, param_17);
    TEXT_MASK += _814;
    highp vec2 param_18 = ch_e;
    highp vec2 param_19 = CUR_UV;
    highp float _821 = char_px(param_18, param_19);
    TEXT_MASK += _821;
    highp vec2 param_20 = ch_r;
    highp vec2 param_21 = CUR_UV;
    highp float _828 = char_px(param_20, param_21);
    TEXT_MASK += _828;
    highp vec2 param_22 = ch_t;
    highp vec2 param_23 = CUR_UV;
    highp float _835 = char_px(param_22, param_23);
    TEXT_MASK += _835;
    highp vec2 param_24 = ch_spc;
    highp vec2 param_25 = CUR_UV;
    highp float _842 = char_px(param_24, param_25);
    TEXT_MASK += _842;
    highp vec2 param_26 = ch_dsh;
    highp vec2 param_27 = CUR_UV;
    highp float _849 = char_px(param_26, param_27);
    TEXT_MASK += _849;
    highp vec2 param_28 = ch_dsh;
    highp vec2 param_29 = CUR_UV;
    highp float _856 = char_px(param_28, param_29);
    TEXT_MASK += _856;
    highp vec2 param_30 = ch_dsh;
    highp vec2 param_31 = CUR_UV;
    highp float _863 = char_px(param_30, param_31);
    TEXT_MASK += _863;
    highp vec2 param_32 = ch_dsh;
    highp vec2 param_33 = CUR_UV;
    highp float _870 = char_px(param_32, param_33);
    TEXT_MASK += _870;
    highp vec2 param_34 = ch_dsh;
    highp vec2 param_35 = CUR_UV;
    highp float _877 = char_px(param_34, param_35);
    TEXT_MASK += _877;
    highp vec2 param_36 = ch_dsh;
    highp vec2 param_37 = CUR_UV;
    highp float _884 = char_px(param_36, param_37);
    TEXT_MASK += _884;
    highp vec2 param_38 = ch_spc;
    highp vec2 param_39 = CUR_UV;
    highp float _891 = char_px(param_38, param_39);
    TEXT_MASK += _891;
    highp vec2 int_mult = GetIntegerScaleMult();
    if (fract(int_mult.y) < 0.00999999977648258209228515625)
    {
        highp float param_40 = int_mult.y;
        int param_41 = 0;
        highp vec2 param_42 = uv;
        highp float _908 = print_integer(param_40, param_41, param_42);
        TEXT_MASK += _908;
    }
    else
    {
        highp float param_43 = int_mult.y;
        highp vec2 param_44 = print_pos;
        highp vec2 param_45 = uv;
        TEXT_MASK += print_number(param_43, param_44, param_45);
    }
    print_pos.x = margin;
    print_pos.y += 11.0;
    highp vec2 param_46 = ch_I;
    highp vec2 param_47 = CUR_UV;
    highp float _932 = char_px(param_46, param_47);
    TEXT_MASK += _932;
    highp vec2 param_48 = ch_n;
    highp vec2 param_49 = CUR_UV;
    highp float _939 = char_px(param_48, param_49);
    TEXT_MASK += _939;
    highp vec2 param_50 = ch_t;
    highp vec2 param_51 = CUR_UV;
    highp float _946 = char_px(param_50, param_51);
    TEXT_MASK += _946;
    highp vec2 param_52 = ch_spc;
    highp vec2 param_53 = CUR_UV;
    highp float _953 = char_px(param_52, param_53);
    TEXT_MASK += _953;
    highp vec2 param_54 = ch_S;
    highp vec2 param_55 = CUR_UV;
    highp float _960 = char_px(param_54, param_55);
    TEXT_MASK += _960;
    highp vec2 param_56 = ch_c;
    highp vec2 param_57 = CUR_UV;
    highp float _967 = char_px(param_56, param_57);
    TEXT_MASK += _967;
    highp vec2 param_58 = ch_l;
    highp vec2 param_59 = CUR_UV;
    highp float _974 = char_px(param_58, param_59);
    TEXT_MASK += _974;
    highp vec2 param_60 = ch_spc;
    highp vec2 param_61 = CUR_UV;
    highp float _981 = char_px(param_60, param_61);
    TEXT_MASK += _981;
    highp vec2 param_62 = ch_H;
    highp vec2 param_63 = CUR_UV;
    highp float _988 = char_px(param_62, param_63);
    TEXT_MASK += _988;
    highp vec2 param_64 = ch_o;
    highp vec2 param_65 = CUR_UV;
    highp float _995 = char_px(param_64, param_65);
    TEXT_MASK += _995;
    highp vec2 param_66 = ch_r;
    highp vec2 param_67 = CUR_UV;
    highp float _1002 = char_px(param_66, param_67);
    TEXT_MASK += _1002;
    highp vec2 param_68 = ch_z;
    highp vec2 param_69 = CUR_UV;
    highp float _1009 = char_px(param_68, param_69);
    TEXT_MASK += _1009;
    highp vec2 param_70 = ch_spc;
    highp vec2 param_71 = CUR_UV;
    highp float _1016 = char_px(param_70, param_71);
    TEXT_MASK += _1016;
    highp vec2 param_72 = ch_dsh;
    highp vec2 param_73 = CUR_UV;
    highp float _1023 = char_px(param_72, param_73);
    TEXT_MASK += _1023;
    highp vec2 param_74 = ch_dsh;
    highp vec2 param_75 = CUR_UV;
    highp float _1030 = char_px(param_74, param_75);
    TEXT_MASK += _1030;
    highp vec2 param_76 = ch_dsh;
    highp vec2 param_77 = CUR_UV;
    highp float _1037 = char_px(param_76, param_77);
    TEXT_MASK += _1037;
    highp vec2 param_78 = ch_dsh;
    highp vec2 param_79 = CUR_UV;
    highp float _1044 = char_px(param_78, param_79);
    TEXT_MASK += _1044;
    highp vec2 param_80 = ch_dsh;
    highp vec2 param_81 = CUR_UV;
    highp float _1051 = char_px(param_80, param_81);
    TEXT_MASK += _1051;
    highp vec2 param_82 = ch_dsh;
    highp vec2 param_83 = CUR_UV;
    highp float _1058 = char_px(param_82, param_83);
    TEXT_MASK += _1058;
    highp vec2 param_84 = ch_spc;
    highp vec2 param_85 = CUR_UV;
    highp float _1065 = char_px(param_84, param_85);
    TEXT_MASK += _1065;
    if (fract(int_mult.x) < 0.00999999977648258209228515625)
    {
        highp float param_86 = int_mult.x;
        int param_87 = 0;
        highp vec2 param_88 = uv;
        highp float _1080 = print_integer(param_86, param_87, param_88);
        TEXT_MASK += _1080;
    }
    else
    {
        highp float param_89 = int_mult.x;
        highp vec2 param_90 = print_pos;
        highp vec2 param_91 = uv;
        TEXT_MASK += print_number(param_89, param_90, param_91);
    }
    print_pos.x = margin;
    print_pos.y += 11.0;
    highp vec2 param_92 = ch_F;
    highp vec2 param_93 = CUR_UV;
    highp float _1104 = char_px(param_92, param_93);
    TEXT_MASK += _1104;
    highp vec2 param_94 = ch_i;
    highp vec2 param_95 = CUR_UV;
    highp float _1111 = char_px(param_94, param_95);
    TEXT_MASK += _1111;
    highp vec2 param_96 = ch_n;
    highp vec2 param_97 = CUR_UV;
    highp float _1118 = char_px(param_96, param_97);
    TEXT_MASK += _1118;
    highp vec2 param_98 = ch_a;
    highp vec2 param_99 = CUR_UV;
    highp float _1125 = char_px(param_98, param_99);
    TEXT_MASK += _1125;
    highp vec2 param_100 = ch_l;
    highp vec2 param_101 = CUR_UV;
    highp float _1132 = char_px(param_100, param_101);
    TEXT_MASK += _1132;
    highp vec2 param_102 = ch_spc;
    highp vec2 param_103 = CUR_UV;
    highp float _1139 = char_px(param_102, param_103);
    TEXT_MASK += _1139;
    highp vec2 param_104 = ch_A;
    highp vec2 param_105 = CUR_UV;
    highp float _1146 = char_px(param_104, param_105);
    TEXT_MASK += _1146;
    highp vec2 param_106 = ch_s;
    highp vec2 param_107 = CUR_UV;
    highp float _1153 = char_px(param_106, param_107);
    TEXT_MASK += _1153;
    highp vec2 param_108 = ch_p;
    highp vec2 param_109 = CUR_UV;
    highp float _1160 = char_px(param_108, param_109);
    TEXT_MASK += _1160;
    highp vec2 param_110 = ch_e;
    highp vec2 param_111 = CUR_UV;
    highp float _1167 = char_px(param_110, param_111);
    TEXT_MASK += _1167;
    highp vec2 param_112 = ch_c;
    highp vec2 param_113 = CUR_UV;
    highp float _1174 = char_px(param_112, param_113);
    TEXT_MASK += _1174;
    highp vec2 param_114 = ch_t;
    highp vec2 param_115 = CUR_UV;
    highp float _1181 = char_px(param_114, param_115);
    TEXT_MASK += _1181;
    highp vec2 param_116 = ch_spc;
    highp vec2 param_117 = CUR_UV;
    highp float _1188 = char_px(param_116, param_117);
    TEXT_MASK += _1188;
    highp vec2 param_118 = ch_dsh;
    highp vec2 param_119 = CUR_UV;
    highp float _1195 = char_px(param_118, param_119);
    TEXT_MASK += _1195;
    highp vec2 param_120 = ch_dsh;
    highp vec2 param_121 = CUR_UV;
    highp float _1202 = char_px(param_120, param_121);
    TEXT_MASK += _1202;
    highp vec2 param_122 = ch_dsh;
    highp vec2 param_123 = CUR_UV;
    highp float _1209 = char_px(param_122, param_123);
    TEXT_MASK += _1209;
    highp vec2 param_124 = ch_dsh;
    highp vec2 param_125 = CUR_UV;
    highp float _1216 = char_px(param_124, param_125);
    TEXT_MASK += _1216;
    highp vec2 param_126 = ch_dsh;
    highp vec2 param_127 = CUR_UV;
    highp float _1223 = char_px(param_126, param_127);
    TEXT_MASK += _1223;
    highp vec2 param_128 = ch_dsh;
    highp vec2 param_129 = CUR_UV;
    highp float _1230 = char_px(param_128, param_129);
    TEXT_MASK += _1230;
    highp vec2 param_130 = ch_spc;
    highp vec2 param_131 = CUR_UV;
    highp float _1237 = char_px(param_130, param_131);
    TEXT_MASK += _1237;
    highp float _1247;
    if ((params.FinalViewportSize.x / params.FinalViewportSize.y) > 1.0)
    {
        _1247 = params.FinalViewportSize.x / params.FinalViewportSize.y;
    }
    else
    {
        _1247 = params.FinalViewportSize.y / params.FinalViewportSize.x;
    }
    highp float param_132 = _1247;
    highp vec2 param_133 = print_pos;
    highp vec2 param_134 = uv;
    TEXT_MASK += print_number(param_132, param_133, param_134);
    print_pos.x = margin;
    print_pos.y += 11.0;
    highp vec2 param_135 = ch_F;
    highp vec2 param_136 = CUR_UV;
    highp float _1280 = char_px(param_135, param_136);
    TEXT_MASK += _1280;
    highp vec2 param_137 = ch_i;
    highp vec2 param_138 = CUR_UV;
    highp float _1287 = char_px(param_137, param_138);
    TEXT_MASK += _1287;
    highp vec2 param_139 = ch_n;
    highp vec2 param_140 = CUR_UV;
    highp float _1294 = char_px(param_139, param_140);
    TEXT_MASK += _1294;
    highp vec2 param_141 = ch_a;
    highp vec2 param_142 = CUR_UV;
    highp float _1301 = char_px(param_141, param_142);
    TEXT_MASK += _1301;
    highp vec2 param_143 = ch_l;
    highp vec2 param_144 = CUR_UV;
    highp float _1308 = char_px(param_143, param_144);
    TEXT_MASK += _1308;
    highp vec2 param_145 = ch_spc;
    highp vec2 param_146 = CUR_UV;
    highp float _1315 = char_px(param_145, param_146);
    TEXT_MASK += _1315;
    highp vec2 param_147 = ch_V;
    highp vec2 param_148 = CUR_UV;
    highp float _1322 = char_px(param_147, param_148);
    TEXT_MASK += _1322;
    highp vec2 param_149 = ch_i;
    highp vec2 param_150 = CUR_UV;
    highp float _1329 = char_px(param_149, param_150);
    TEXT_MASK += _1329;
    highp vec2 param_151 = ch_e;
    highp vec2 param_152 = CUR_UV;
    highp float _1336 = char_px(param_151, param_152);
    TEXT_MASK += _1336;
    highp vec2 param_153 = ch_w;
    highp vec2 param_154 = CUR_UV;
    highp float _1343 = char_px(param_153, param_154);
    TEXT_MASK += _1343;
    highp vec2 param_155 = ch_p;
    highp vec2 param_156 = CUR_UV;
    highp float _1350 = char_px(param_155, param_156);
    TEXT_MASK += _1350;
    highp vec2 param_157 = ch_o;
    highp vec2 param_158 = CUR_UV;
    highp float _1357 = char_px(param_157, param_158);
    TEXT_MASK += _1357;
    highp vec2 param_159 = ch_r;
    highp vec2 param_160 = CUR_UV;
    highp float _1364 = char_px(param_159, param_160);
    TEXT_MASK += _1364;
    highp vec2 param_161 = ch_t;
    highp vec2 param_162 = CUR_UV;
    highp float _1371 = char_px(param_161, param_162);
    TEXT_MASK += _1371;
    highp vec2 param_163 = ch_spc;
    highp vec2 param_164 = CUR_UV;
    highp float _1378 = char_px(param_163, param_164);
    TEXT_MASK += _1378;
    highp vec2 param_165 = ch_dsh;
    highp vec2 param_166 = CUR_UV;
    highp float _1385 = char_px(param_165, param_166);
    TEXT_MASK += _1385;
    highp vec2 param_167 = ch_dsh;
    highp vec2 param_168 = CUR_UV;
    highp float _1392 = char_px(param_167, param_168);
    TEXT_MASK += _1392;
    highp vec2 param_169 = ch_dsh;
    highp vec2 param_170 = CUR_UV;
    highp float _1399 = char_px(param_169, param_170);
    TEXT_MASK += _1399;
    highp vec2 param_171 = ch_dsh;
    highp vec2 param_172 = CUR_UV;
    highp float _1406 = char_px(param_171, param_172);
    TEXT_MASK += _1406;
    highp vec2 param_173 = ch_spc;
    highp vec2 param_174 = CUR_UV;
    highp float _1413 = char_px(param_173, param_174);
    TEXT_MASK += _1413;
    highp float param_175 = params.FinalViewportSize.x;
    int param_176 = 0;
    highp vec2 param_177 = uv;
    highp float _1422 = print_integer(param_175, param_176, param_177);
    TEXT_MASK += _1422;
    highp vec2 param_178 = ch_spc;
    highp vec2 param_179 = CUR_UV;
    highp float _1429 = char_px(param_178, param_179);
    TEXT_MASK += _1429;
    highp vec2 param_180 = ch_x;
    highp vec2 param_181 = CUR_UV;
    highp float _1436 = char_px(param_180, param_181);
    TEXT_MASK += _1436;
    highp vec2 param_182 = ch_spc;
    highp vec2 param_183 = CUR_UV;
    highp float _1443 = char_px(param_182, param_183);
    TEXT_MASK += _1443;
    highp float param_184 = params.FinalViewportSize.y;
    int param_185 = 0;
    highp vec2 param_186 = uv;
    highp float _1452 = print_integer(param_184, param_185, param_186);
    TEXT_MASK += _1452;
    print_pos.x = margin;
    print_pos.y += 11.0;
    highp vec2 param_187 = ch_T;
    highp vec2 param_188 = CUR_UV;
    highp float _1465 = char_px(param_187, param_188);
    TEXT_MASK += _1465;
    highp vec2 param_189 = ch_e;
    highp vec2 param_190 = CUR_UV;
    highp float _1472 = char_px(param_189, param_190);
    TEXT_MASK += _1472;
    highp vec2 param_191 = ch_x;
    highp vec2 param_192 = CUR_UV;
    highp float _1479 = char_px(param_191, param_192);
    TEXT_MASK += _1479;
    highp vec2 param_193 = ch_t;
    highp vec2 param_194 = CUR_UV;
    highp float _1486 = char_px(param_193, param_194);
    TEXT_MASK += _1486;
    highp vec2 param_195 = ch_spc;
    highp vec2 param_196 = CUR_UV;
    highp float _1493 = char_px(param_195, param_196);
    TEXT_MASK += _1493;
    highp vec2 param_197 = ch_O;
    highp vec2 param_198 = CUR_UV;
    highp float _1500 = char_px(param_197, param_198);
    TEXT_MASK += _1500;
    highp vec2 param_199 = ch_u;
    highp vec2 param_200 = CUR_UV;
    highp float _1507 = char_px(param_199, param_200);
    TEXT_MASK += _1507;
    highp vec2 param_201 = ch_t;
    highp vec2 param_202 = CUR_UV;
    highp float _1514 = char_px(param_201, param_202);
    TEXT_MASK += _1514;
    highp vec2 param_203 = ch_p;
    highp vec2 param_204 = CUR_UV;
    highp float _1521 = char_px(param_203, param_204);
    TEXT_MASK += _1521;
    highp vec2 param_205 = ch_u;
    highp vec2 param_206 = CUR_UV;
    highp float _1528 = char_px(param_205, param_206);
    TEXT_MASK += _1528;
    highp vec2 param_207 = ch_t;
    highp vec2 param_208 = CUR_UV;
    highp float _1535 = char_px(param_207, param_208);
    TEXT_MASK += _1535;
    highp vec2 param_209 = ch_spc;
    highp vec2 param_210 = CUR_UV;
    highp float _1542 = char_px(param_209, param_210);
    TEXT_MASK += _1542;
    highp vec2 param_211 = ch_R;
    highp vec2 param_212 = CUR_UV;
    highp float _1549 = char_px(param_211, param_212);
    TEXT_MASK += _1549;
    highp vec2 param_213 = ch_e;
    highp vec2 param_214 = CUR_UV;
    highp float _1556 = char_px(param_213, param_214);
    TEXT_MASK += _1556;
    highp vec2 param_215 = ch_s;
    highp vec2 param_216 = CUR_UV;
    highp float _1563 = char_px(param_215, param_216);
    TEXT_MASK += _1563;
    highp vec2 param_217 = ch_spc;
    highp vec2 param_218 = CUR_UV;
    highp float _1570 = char_px(param_217, param_218);
    TEXT_MASK += _1570;
    highp vec2 param_219 = ch_dsh;
    highp vec2 param_220 = CUR_UV;
    highp float _1577 = char_px(param_219, param_220);
    TEXT_MASK += _1577;
    highp vec2 param_221 = ch_dsh;
    highp vec2 param_222 = CUR_UV;
    highp float _1584 = char_px(param_221, param_222);
    TEXT_MASK += _1584;
    highp vec2 param_223 = ch_dsh;
    highp vec2 param_224 = CUR_UV;
    highp float _1591 = char_px(param_223, param_224);
    TEXT_MASK += _1591;
    highp vec2 param_225 = ch_spc;
    highp vec2 param_226 = CUR_UV;
    highp float _1598 = char_px(param_225, param_226);
    TEXT_MASK += _1598;
    highp float param_227 = params.OutputSize.x;
    int param_228 = 0;
    highp vec2 param_229 = uv;
    highp float _1608 = print_integer(param_227, param_228, param_229);
    TEXT_MASK += _1608;
    highp vec2 param_230 = ch_spc;
    highp vec2 param_231 = CUR_UV;
    highp float _1615 = char_px(param_230, param_231);
    TEXT_MASK += _1615;
    highp vec2 param_232 = ch_x;
    highp vec2 param_233 = CUR_UV;
    highp float _1622 = char_px(param_232, param_233);
    TEXT_MASK += _1622;
    highp vec2 param_234 = ch_spc;
    highp vec2 param_235 = CUR_UV;
    highp float _1629 = char_px(param_234, param_235);
    TEXT_MASK += _1629;
    highp float param_236 = params.OutputSize.y;
    int param_237 = 0;
    highp vec2 param_238 = uv;
    highp float _1638 = print_integer(param_236, param_237, param_238);
    TEXT_MASK += _1638;
    print_pos.x = margin;
    print_pos.y += 11.0;
    highp vec2 param_239 = ch_S;
    highp vec2 param_240 = CUR_UV;
    highp float _1651 = char_px(param_239, param_240);
    TEXT_MASK += _1651;
    highp vec2 param_241 = ch_o;
    highp vec2 param_242 = CUR_UV;
    highp float _1658 = char_px(param_241, param_242);
    TEXT_MASK += _1658;
    highp vec2 param_243 = ch_u;
    highp vec2 param_244 = CUR_UV;
    highp float _1665 = char_px(param_243, param_244);
    TEXT_MASK += _1665;
    highp vec2 param_245 = ch_r;
    highp vec2 param_246 = CUR_UV;
    highp float _1672 = char_px(param_245, param_246);
    TEXT_MASK += _1672;
    highp vec2 param_247 = ch_c;
    highp vec2 param_248 = CUR_UV;
    highp float _1679 = char_px(param_247, param_248);
    TEXT_MASK += _1679;
    highp vec2 param_249 = ch_e;
    highp vec2 param_250 = CUR_UV;
    highp float _1686 = char_px(param_249, param_250);
    TEXT_MASK += _1686;
    highp vec2 param_251 = ch_spc;
    highp vec2 param_252 = CUR_UV;
    highp float _1693 = char_px(param_251, param_252);
    TEXT_MASK += _1693;
    highp vec2 param_253 = ch_amp;
    highp vec2 param_254 = CUR_UV;
    highp float _1700 = char_px(param_253, param_254);
    TEXT_MASK += _1700;
    highp vec2 param_255 = ch_spc;
    highp vec2 param_256 = CUR_UV;
    highp float _1707 = char_px(param_255, param_256);
    TEXT_MASK += _1707;
    highp vec2 param_257 = ch_T;
    highp vec2 param_258 = CUR_UV;
    highp float _1714 = char_px(param_257, param_258);
    TEXT_MASK += _1714;
    highp vec2 param_259 = ch_e;
    highp vec2 param_260 = CUR_UV;
    highp float _1721 = char_px(param_259, param_260);
    TEXT_MASK += _1721;
    highp vec2 param_261 = ch_x;
    highp vec2 param_262 = CUR_UV;
    highp float _1728 = char_px(param_261, param_262);
    TEXT_MASK += _1728;
    highp vec2 param_263 = ch_t;
    highp vec2 param_264 = CUR_UV;
    highp float _1735 = char_px(param_263, param_264);
    TEXT_MASK += _1735;
    highp vec2 param_265 = ch_spc;
    highp vec2 param_266 = CUR_UV;
    highp float _1742 = char_px(param_265, param_266);
    TEXT_MASK += _1742;
    highp vec2 param_267 = ch_R;
    highp vec2 param_268 = CUR_UV;
    highp float _1749 = char_px(param_267, param_268);
    TEXT_MASK += _1749;
    highp vec2 param_269 = ch_e;
    highp vec2 param_270 = CUR_UV;
    highp float _1756 = char_px(param_269, param_270);
    TEXT_MASK += _1756;
    highp vec2 param_271 = ch_s;
    highp vec2 param_272 = CUR_UV;
    highp float _1763 = char_px(param_271, param_272);
    TEXT_MASK += _1763;
    highp vec2 param_273 = ch_spc;
    highp vec2 param_274 = CUR_UV;
    highp float _1770 = char_px(param_273, param_274);
    TEXT_MASK += _1770;
    highp vec2 param_275 = ch_dsh;
    highp vec2 param_276 = CUR_UV;
    highp float _1777 = char_px(param_275, param_276);
    TEXT_MASK += _1777;
    highp vec2 param_277 = ch_spc;
    highp vec2 param_278 = CUR_UV;
    highp float _1784 = char_px(param_277, param_278);
    TEXT_MASK += _1784;
    highp float param_279 = params.SourceSize.x;
    int param_280 = 0;
    highp vec2 param_281 = uv;
    highp float _1793 = print_integer(param_279, param_280, param_281);
    TEXT_MASK += _1793;
    highp vec2 param_282 = ch_spc;
    highp vec2 param_283 = CUR_UV;
    highp float _1800 = char_px(param_282, param_283);
    TEXT_MASK += _1800;
    highp vec2 param_284 = ch_x;
    highp vec2 param_285 = CUR_UV;
    highp float _1807 = char_px(param_284, param_285);
    TEXT_MASK += _1807;
    highp vec2 param_286 = ch_spc;
    highp vec2 param_287 = CUR_UV;
    highp float _1814 = char_px(param_286, param_287);
    TEXT_MASK += _1814;
    highp float param_288 = params.SourceSize.y;
    int param_289 = 0;
    highp vec2 param_290 = uv;
    highp float _1823 = print_integer(param_288, param_289, param_290);
    TEXT_MASK += _1823;
    print_pos.x = margin;
    print_pos.y += 11.0;
    highp vec2 param_291 = ch_O;
    highp vec2 param_292 = CUR_UV;
    highp float _1836 = char_px(param_291, param_292);
    TEXT_MASK += _1836;
    highp vec2 param_293 = ch_r;
    highp vec2 param_294 = CUR_UV;
    highp float _1843 = char_px(param_293, param_294);
    TEXT_MASK += _1843;
    highp vec2 param_295 = ch_i;
    highp vec2 param_296 = CUR_UV;
    highp float _1850 = char_px(param_295, param_296);
    TEXT_MASK += _1850;
    highp vec2 param_297 = ch_g;
    highp vec2 param_298 = CUR_UV;
    highp float _1857 = char_px(param_297, param_298);
    TEXT_MASK += _1857;
    highp vec2 param_299 = ch_i;
    highp vec2 param_300 = CUR_UV;
    highp float _1864 = char_px(param_299, param_300);
    TEXT_MASK += _1864;
    highp vec2 param_301 = ch_n;
    highp vec2 param_302 = CUR_UV;
    highp float _1871 = char_px(param_301, param_302);
    TEXT_MASK += _1871;
    highp vec2 param_303 = ch_a;
    highp vec2 param_304 = CUR_UV;
    highp float _1878 = char_px(param_303, param_304);
    TEXT_MASK += _1878;
    highp vec2 param_305 = ch_l;
    highp vec2 param_306 = CUR_UV;
    highp float _1885 = char_px(param_305, param_306);
    TEXT_MASK += _1885;
    highp vec2 param_307 = ch_spc;
    highp vec2 param_308 = CUR_UV;
    highp float _1892 = char_px(param_307, param_308);
    TEXT_MASK += _1892;
    highp vec2 param_309 = ch_R;
    highp vec2 param_310 = CUR_UV;
    highp float _1899 = char_px(param_309, param_310);
    TEXT_MASK += _1899;
    highp vec2 param_311 = ch_e;
    highp vec2 param_312 = CUR_UV;
    highp float _1906 = char_px(param_311, param_312);
    TEXT_MASK += _1906;
    highp vec2 param_313 = ch_s;
    highp vec2 param_314 = CUR_UV;
    highp float _1913 = char_px(param_313, param_314);
    TEXT_MASK += _1913;
    highp vec2 param_315 = ch_spc;
    highp vec2 param_316 = CUR_UV;
    highp float _1920 = char_px(param_315, param_316);
    TEXT_MASK += _1920;
    highp vec2 param_317 = ch_dsh;
    highp vec2 param_318 = CUR_UV;
    highp float _1927 = char_px(param_317, param_318);
    TEXT_MASK += _1927;
    highp vec2 param_319 = ch_dsh;
    highp vec2 param_320 = CUR_UV;
    highp float _1934 = char_px(param_319, param_320);
    TEXT_MASK += _1934;
    highp vec2 param_321 = ch_dsh;
    highp vec2 param_322 = CUR_UV;
    highp float _1941 = char_px(param_321, param_322);
    TEXT_MASK += _1941;
    highp vec2 param_323 = ch_dsh;
    highp vec2 param_324 = CUR_UV;
    highp float _1948 = char_px(param_323, param_324);
    TEXT_MASK += _1948;
    highp vec2 param_325 = ch_dsh;
    highp vec2 param_326 = CUR_UV;
    highp float _1955 = char_px(param_325, param_326);
    TEXT_MASK += _1955;
    highp vec2 param_327 = ch_dsh;
    highp vec2 param_328 = CUR_UV;
    highp float _1962 = char_px(param_327, param_328);
    TEXT_MASK += _1962;
    highp vec2 param_329 = ch_spc;
    highp vec2 param_330 = CUR_UV;
    highp float _1969 = char_px(param_329, param_330);
    TEXT_MASK += _1969;
    highp float param_331 = params.OriginalSize.x;
    int param_332 = 0;
    highp vec2 param_333 = uv;
    highp float _1978 = print_integer(param_331, param_332, param_333);
    TEXT_MASK += _1978;
    highp vec2 param_334 = ch_spc;
    highp vec2 param_335 = CUR_UV;
    highp float _1985 = char_px(param_334, param_335);
    TEXT_MASK += _1985;
    highp vec2 param_336 = ch_x;
    highp vec2 param_337 = CUR_UV;
    highp float _1992 = char_px(param_336, param_337);
    TEXT_MASK += _1992;
    highp vec2 param_338 = ch_spc;
    highp vec2 param_339 = CUR_UV;
    highp float _1999 = char_px(param_338, param_339);
    TEXT_MASK += _1999;
    highp float param_340 = params.OriginalSize.y;
    int param_341 = 0;
    highp vec2 param_342 = uv;
    highp float _2008 = print_integer(param_340, param_341, param_342);
    TEXT_MASK += _2008;
    return TEXT_MASK;
}

highp float GetText(inout highp vec2 in_coord)
{
    highp vec2 canvas_size = params.OutputSize.xy;
    in_coord = ((in_coord - vec2(0.5)) * vec2(1.0, -1.0)) + vec2(0.5);
    highp vec2 downscale = vec2(1.0);
    downscale.x = max(max(floor(canvas_size.x / 240.0), 1.0), 1.0);
    downscale.y = max(max(ceil(canvas_size.y / 200.0), 1.0), 1.0);
    highp vec2 uv = params.OutputSize.xy * in_coord;
    highp vec2 downscaled_uv = floor((params.OutputSize.xy * in_coord) / downscale);
    highp vec2 param = downscaled_uv;
    highp float _2062 = DrawResolutions(param);
    highp float pixel = _2062;
    highp vec3 col = vec3(1.0);
    pixel *= ((1.0 - distance(mod(uv, vec2(1.0)), vec2(0.64999997615814208984375))) * 1.2000000476837158203125);
    col *= mix(vec3(0.0), vec3(1.0), vec3(pixel));
    return col.x;
}

void main()
{
    ch_spc = vec2(0.0);
    ch_exc = vec2(276705.0, 32776.0);
    ch_quo = vec2(1797408.0, 0.0);
    ch_hsh = vec2(10738.0, 1134484.0);
    ch_dol = vec2(538883.0, 19976.0);
    ch_pct = vec2(1664033.0, 68006.0);
    ch_amp = vec2(545090.0, 174362.0);
    ch_apo = vec2(798848.0, 0.0);
    ch_lbr = vec2(270466.0, 66568.0);
    ch_rbr = vec2(528449.0, 33296.0);
    ch_ast = vec2(10471.0, 1688832.0);
    ch_crs = vec2(4167.0, 1606144.0);
    ch_per = vec2(0.0, 1560.0);
    ch_dsh = vec2(7.0, 1572864.0);
    ch_com = vec2(0.0, 1544.0);
    ch_lsl = vec2(1057.0, 67584.0);
    ch_0 = vec2(935221.0, 731292.0);
    ch_1 = vec2(274497.0, 33308.0);
    ch_2 = vec2(934929.0, 1116222.0);
    ch_3 = vec2(934931.0, 1058972.0);
    ch_4 = vec2(137380.0, 1302788.0);
    ch_5 = vec2(2048263.0, 1058972.0);
    ch_6 = vec2(401671.0, 1190044.0);
    ch_7 = vec2(2032673.0, 66576.0);
    ch_8 = vec2(935187.0, 1190044.0);
    ch_9 = vec2(935187.0, 1581336.0);
    ch_col = vec2(195.0, 1560.0);
    ch_scl = vec2(195.0, 1544.0);
    ch_les = vec2(135300.0, 66052.0);
    ch_equ = vec2(496.0, 3968.0);
    ch_grt = vec2(528416.0, 541200.0);
    ch_que = vec2(934929.0, 1081352.0);
    ch_ats = vec2(935285.0, 714780.0);
    ch_A = vec2(935188.0, 780450.0);
    ch_B = vec2(1983767.0, 1190076.0);
    ch_C = vec2(935172.0, 133276.0);
    ch_D = vec2(1983764.0, 665788.0);
    ch_E = vec2(2048263.0, 1181758.0);
    ch_F = vec2(2048263.0, 1181728.0);
    ch_G = vec2(935173.0, 1714334.0);
    ch_H = vec2(1131799.0, 1714338.0);
    ch_I = vec2(921665.0, 33308.0);
    ch_J = vec2(66576.0, 665756.0);
    ch_K = vec2(1132870.0, 166178.0);
    ch_L = vec2(1065220.0, 133182.0);
    ch_M = vec2(1142100.0, 665762.0);
    ch_N = vec2(1140052.0, 1714338.0);
    ch_O = vec2(935188.0, 665756.0);
    ch_P = vec2(1983767.0, 1181728.0);
    ch_Q = vec2(935188.0, 698650.0);
    ch_R = vec2(1983767.0, 1198242.0);
    ch_S = vec2(935171.0, 1058972.0);
    ch_T = vec2(2035777.0, 33288.0);
    ch_U = vec2(1131796.0, 665756.0);
    ch_V = vec2(1131796.0, 664840.0);
    ch_W = vec2(1131861.0, 699028.0);
    ch_X = vec2(1131681.0, 84130.0);
    ch_Y = vec2(1131794.0, 1081864.0);
    ch_Z = vec2(1968194.0, 133180.0);
    ch_lsb = vec2(925826.0, 66588.0);
    ch_rsl = vec2(16513.0, 16512.0);
    ch_rsb = vec2(919584.0, 1065244.0);
    ch_pow = vec2(272656.0, 0.0);
    ch_usc = vec2(0.0, 62.0);
    ch_a = vec2(224.0, 649374.0);
    ch_b = vec2(1065444.0, 665788.0);
    ch_c = vec2(228.0, 657564.0);
    ch_d = vec2(66804.0, 665758.0);
    ch_e = vec2(228.0, 772124.0);
    ch_f = vec2(401543.0, 1115152.0);
    ch_g = vec2(244.0, 665474.0);
    ch_h = vec2(1065444.0, 665762.0);
    ch_i = vec2(262209.0, 33292.0);
    ch_j = vec2(131168.0, 1066252.0);
    ch_k = vec2(1065253.0, 199204.0);
    ch_l = vec2(266305.0, 33292.0);
    ch_m = vec2(421.0, 698530.0);
    ch_n = vec2(452.0, 1198372.0);
    ch_o = vec2(228.0, 665756.0);
    ch_p = vec2(484.0, 667424.0);
    ch_q = vec2(244.0, 665474.0);
    ch_r = vec2(354.0, 590904.0);
    ch_s = vec2(228.0, 114844.0);
    ch_t = vec2(8674.0, 66824.0);
    ch_u = vec2(292.0, 1198868.0);
    ch_v = vec2(276.0, 664840.0);
    ch_w = vec2(276.0, 700308.0);
    ch_x = vec2(292.0, 1149220.0);
    ch_y = vec2(292.0, 1163824.0);
    ch_z = vec2(480.0, 1148988.0);
    ch_lpa = vec2(401542.0, 66572.0);
    ch_bar = vec2(266304.0, 33288.0);
    ch_rpa = vec2(788512.0, 1589528.0);
    ch_tid = vec2(675840.0, 0.0);
    ch_lar = vec2(8387.0, 1147904.0);
    TEXT_MASK = 0.0;
    CUR_UV = vec2(0.0);
    print_pos = vec2(0.0);
    highp float current_test_value = GetTestValue();
    highp float feedback_test_value = texture(TextGeneratePassFeedback, vec2(0.0)).w;
    if (feedback_test_value == current_test_value)
    {
        FragColor = texture(TextGeneratePassFeedback, vTexCoord);
        return;
    }
    highp vec4 _2141 = texture(Source, vTexCoord);
    FragColor = _2141;
    FragColor = _2141;
    highp vec2 param = vTexCoord;
    highp float _2144 = GetText(param);
    FragColor.w = _2144;
    bool _2154 = vTexCoord.x < (params.OutputSize.z * 2.0);
    bool _2163;
    if (_2154)
    {
        _2163 = vTexCoord.y < (params.OutputSize.w * 2.0);
    }
    else
    {
        _2163 = _2154;
    }
    if (_2163)
    {
        FragColor.w = current_test_value;
    }
}

