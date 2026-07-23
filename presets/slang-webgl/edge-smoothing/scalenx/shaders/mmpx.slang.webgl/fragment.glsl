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
layout(location = 0) out highp vec4 FragColor;

bool same(highp vec3 B, highp vec3 A0)
{
    return all(equal(B, A0));
}

highp float luma(highp vec3 col)
{
    return dot(col, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
}

bool notsame(highp vec3 B, highp vec3 A0)
{
    return any(notEqual(B, A0));
}

bool any_eq3(highp vec3 B, highp vec3 A0, highp vec3 A1, highp vec3 A2)
{
    highp vec3 param = B;
    highp vec3 param_1 = A0;
    bool _156 = same(param, param_1);
    bool _165;
    if (!_156)
    {
        highp vec3 param_2 = B;
        highp vec3 param_3 = A1;
        _165 = same(param_2, param_3);
    }
    else
    {
        _165 = _156;
    }
    bool _174;
    if (!_165)
    {
        highp vec3 param_4 = B;
        highp vec3 param_5 = A2;
        _174 = same(param_4, param_5);
    }
    else
    {
        _174 = _165;
    }
    return _174;
}

bool all_eq4(highp vec3 B, highp vec3 A0, highp vec3 A1, highp vec3 A2, highp vec3 A3)
{
    highp vec3 param = B;
    highp vec3 param_1 = A0;
    bool _125 = same(param, param_1);
    bool _133;
    if (_125)
    {
        highp vec3 param_2 = B;
        highp vec3 param_3 = A1;
        _133 = same(param_2, param_3);
    }
    else
    {
        _133 = _125;
    }
    bool _141;
    if (_133)
    {
        highp vec3 param_4 = B;
        highp vec3 param_5 = A2;
        _141 = same(param_4, param_5);
    }
    else
    {
        _141 = _133;
    }
    bool _149;
    if (_141)
    {
        highp vec3 param_6 = B;
        highp vec3 param_7 = A3;
        _149 = same(param_6, param_7);
    }
    else
    {
        _149 = _141;
    }
    return _149;
}

bool all_eq2(highp vec3 B, highp vec3 A0, highp vec3 A1)
{
    highp vec3 param = B;
    highp vec3 param_1 = A0;
    bool _87 = same(param, param_1);
    bool _95;
    if (_87)
    {
        highp vec3 param_2 = B;
        highp vec3 param_3 = A1;
        _95 = same(param_2, param_3);
    }
    else
    {
        _95 = _87;
    }
    return _95;
}

bool none_eq4(highp vec3 B, highp vec3 A0, highp vec3 A1, highp vec3 A2, highp vec3 A3)
{
    highp vec3 param = B;
    highp vec3 param_1 = A0;
    bool _196 = notsame(param, param_1);
    bool _204;
    if (_196)
    {
        highp vec3 param_2 = B;
        highp vec3 param_3 = A1;
        _204 = notsame(param_2, param_3);
    }
    else
    {
        _204 = _196;
    }
    bool _212;
    if (_204)
    {
        highp vec3 param_4 = B;
        highp vec3 param_5 = A2;
        _212 = notsame(param_4, param_5);
    }
    else
    {
        _212 = _204;
    }
    bool _220;
    if (_212)
    {
        highp vec3 param_6 = B;
        highp vec3 param_7 = A3;
        _220 = notsame(param_6, param_7);
    }
    else
    {
        _220 = _212;
    }
    return _220;
}

bool all_eq3(highp vec3 B, highp vec3 A0, highp vec3 A1, highp vec3 A2)
{
    highp vec3 param = B;
    highp vec3 param_1 = A0;
    bool _102 = same(param, param_1);
    bool _110;
    if (_102)
    {
        highp vec3 param_2 = B;
        highp vec3 param_3 = A1;
        _110 = same(param_2, param_3);
    }
    else
    {
        _110 = _102;
    }
    bool _118;
    if (_110)
    {
        highp vec3 param_4 = B;
        highp vec3 param_5 = A2;
        _118 = same(param_4, param_5);
    }
    else
    {
        _118 = _110;
    }
    return _118;
}

bool none_eq2(highp vec3 B, highp vec3 A0, highp vec3 A1)
{
    highp vec3 param = B;
    highp vec3 param_1 = A0;
    bool _181 = notsame(param, param_1);
    bool _189;
    if (_181)
    {
        highp vec3 param_2 = B;
        highp vec3 param_3 = A1;
        _189 = notsame(param_2, param_3);
    }
    else
    {
        _189 = _181;
    }
    return _189;
}

void main()
{
    highp float srcX = 0.0;
    highp float srcY = 0.0;
    highp vec3 E = texture(Source, vTexCoord + (vec2(srcX + 0.0, srcY + 0.0) * params.SourceSize.zw)).xyz;
    highp vec3 A = texture(Source, vTexCoord + (vec2(srcX - 1.0, srcY - 1.0) * params.SourceSize.zw)).xyz;
    highp vec3 B = texture(Source, vTexCoord + (vec2(srcX + 0.0, srcY - 1.0) * params.SourceSize.zw)).xyz;
    highp vec3 C = texture(Source, vTexCoord + (vec2(srcX + 1.0, srcY - 1.0) * params.SourceSize.zw)).xyz;
    highp vec3 D = texture(Source, vTexCoord + (vec2(srcX - 1.0, srcY + 0.0) * params.SourceSize.zw)).xyz;
    highp vec3 F = texture(Source, vTexCoord + (vec2(srcX + 1.0, srcY + 0.0) * params.SourceSize.zw)).xyz;
    highp vec3 G = texture(Source, vTexCoord + (vec2(srcX - 1.0, srcY + 1.0) * params.SourceSize.zw)).xyz;
    highp vec3 H = texture(Source, vTexCoord + (vec2(srcX + 0.0, srcY + 1.0) * params.SourceSize.zw)).xyz;
    highp vec3 I = texture(Source, vTexCoord + (vec2(srcX + 1.0, srcY + 1.0) * params.SourceSize.zw)).xyz;
    highp vec3 J = E;
    highp vec3 K = E;
    highp vec3 L = E;
    highp vec3 M = E;
    FragColor = vec4(E, 1.0);
    highp vec3 param = E;
    highp vec3 param_1 = A;
    bool _397 = same(param, param_1);
    bool _405;
    if (_397)
    {
        highp vec3 param_2 = E;
        highp vec3 param_3 = B;
        _405 = same(param_2, param_3);
    }
    else
    {
        _405 = _397;
    }
    bool _413;
    if (_405)
    {
        highp vec3 param_4 = E;
        highp vec3 param_5 = C;
        _413 = same(param_4, param_5);
    }
    else
    {
        _413 = _405;
    }
    bool _421;
    if (_413)
    {
        highp vec3 param_6 = E;
        highp vec3 param_7 = D;
        _421 = same(param_6, param_7);
    }
    else
    {
        _421 = _413;
    }
    bool _429;
    if (_421)
    {
        highp vec3 param_8 = E;
        highp vec3 param_9 = F;
        _429 = same(param_8, param_9);
    }
    else
    {
        _429 = _421;
    }
    bool _437;
    if (_429)
    {
        highp vec3 param_10 = E;
        highp vec3 param_11 = G;
        _437 = same(param_10, param_11);
    }
    else
    {
        _437 = _429;
    }
    bool _445;
    if (_437)
    {
        highp vec3 param_12 = E;
        highp vec3 param_13 = H;
        _445 = same(param_12, param_13);
    }
    else
    {
        _445 = _437;
    }
    bool _453;
    if (_445)
    {
        highp vec3 param_14 = E;
        highp vec3 param_15 = I;
        _453 = same(param_14, param_15);
    }
    else
    {
        _453 = _445;
    }
    if (_453)
    {
        return;
    }
    highp vec3 P = texture(Source, vTexCoord + (vec2(srcX + 0.0, srcY - 2.0) * params.SourceSize.zw)).xyz;
    highp vec3 Q = texture(Source, vTexCoord + (vec2(srcX - 2.0, srcY + 0.0) * params.SourceSize.zw)).xyz;
    highp vec3 R = texture(Source, vTexCoord + (vec2(srcX + 2.0, srcY + 0.0) * params.SourceSize.zw)).xyz;
    highp vec3 S = texture(Source, vTexCoord + (vec2(srcX + 0.0, srcY + 2.0) * params.SourceSize.zw)).xyz;
    highp vec3 param_16 = B;
    highp float Bl = luma(param_16);
    highp vec3 param_17 = D;
    highp float Dl = luma(param_17);
    highp vec3 param_18 = E;
    highp float El = luma(param_18);
    highp vec3 param_19 = F;
    highp float Fl = luma(param_19);
    highp vec3 param_20 = H;
    highp float Hl = luma(param_20);
    highp vec3 param_21 = D;
    highp vec3 param_22 = B;
    bool _542 = same(param_21, param_22);
    bool _550;
    if (_542)
    {
        highp vec3 param_23 = D;
        highp vec3 param_24 = H;
        _550 = notsame(param_23, param_24);
    }
    else
    {
        _550 = _542;
    }
    bool _558;
    if (_550)
    {
        highp vec3 param_25 = D;
        highp vec3 param_26 = F;
        _558 = notsame(param_25, param_26);
    }
    else
    {
        _558 = _550;
    }
    bool _573;
    if (_558)
    {
        bool _563 = El >= Dl;
        bool _572;
        if (!_563)
        {
            highp vec3 param_27 = E;
            highp vec3 param_28 = A;
            _572 = same(param_27, param_28);
        }
        else
        {
            _572 = _563;
        }
        _573 = _572;
    }
    else
    {
        _573 = _558;
    }
    bool _585;
    if (_573)
    {
        highp vec3 param_29 = E;
        highp vec3 param_30 = A;
        highp vec3 param_31 = C;
        highp vec3 param_32 = G;
        _585 = any_eq3(param_29, param_30, param_31, param_32);
    }
    else
    {
        _585 = _573;
    }
    bool _618;
    if (_585)
    {
        bool _590 = El < Dl;
        bool _599;
        if (!_590)
        {
            highp vec3 param_33 = A;
            highp vec3 param_34 = D;
            _599 = notsame(param_33, param_34);
        }
        else
        {
            _599 = _590;
        }
        bool _608;
        if (!_599)
        {
            highp vec3 param_35 = E;
            highp vec3 param_36 = P;
            _608 = notsame(param_35, param_36);
        }
        else
        {
            _608 = _599;
        }
        bool _617;
        if (!_608)
        {
            highp vec3 param_37 = E;
            highp vec3 param_38 = Q;
            _617 = notsame(param_37, param_38);
        }
        else
        {
            _617 = _608;
        }
        _618 = _617;
    }
    else
    {
        _618 = _585;
    }
    if (_618)
    {
        J = D;
    }
    highp vec3 param_39 = B;
    highp vec3 param_40 = F;
    bool _626 = same(param_39, param_40);
    bool _634;
    if (_626)
    {
        highp vec3 param_41 = B;
        highp vec3 param_42 = D;
        _634 = notsame(param_41, param_42);
    }
    else
    {
        _634 = _626;
    }
    bool _642;
    if (_634)
    {
        highp vec3 param_43 = B;
        highp vec3 param_44 = H;
        _642 = notsame(param_43, param_44);
    }
    else
    {
        _642 = _634;
    }
    bool _657;
    if (_642)
    {
        bool _647 = El >= Bl;
        bool _656;
        if (!_647)
        {
            highp vec3 param_45 = E;
            highp vec3 param_46 = C;
            _656 = same(param_45, param_46);
        }
        else
        {
            _656 = _647;
        }
        _657 = _656;
    }
    else
    {
        _657 = _642;
    }
    bool _669;
    if (_657)
    {
        highp vec3 param_47 = E;
        highp vec3 param_48 = A;
        highp vec3 param_49 = C;
        highp vec3 param_50 = I;
        _669 = any_eq3(param_47, param_48, param_49, param_50);
    }
    else
    {
        _669 = _657;
    }
    bool _702;
    if (_669)
    {
        bool _674 = El < Bl;
        bool _683;
        if (!_674)
        {
            highp vec3 param_51 = C;
            highp vec3 param_52 = B;
            _683 = notsame(param_51, param_52);
        }
        else
        {
            _683 = _674;
        }
        bool _692;
        if (!_683)
        {
            highp vec3 param_53 = E;
            highp vec3 param_54 = P;
            _692 = notsame(param_53, param_54);
        }
        else
        {
            _692 = _683;
        }
        bool _701;
        if (!_692)
        {
            highp vec3 param_55 = E;
            highp vec3 param_56 = R;
            _701 = notsame(param_55, param_56);
        }
        else
        {
            _701 = _692;
        }
        _702 = _701;
    }
    else
    {
        _702 = _669;
    }
    if (_702)
    {
        K = B;
    }
    highp vec3 param_57 = H;
    highp vec3 param_58 = D;
    bool _710 = same(param_57, param_58);
    bool _718;
    if (_710)
    {
        highp vec3 param_59 = H;
        highp vec3 param_60 = F;
        _718 = notsame(param_59, param_60);
    }
    else
    {
        _718 = _710;
    }
    bool _726;
    if (_718)
    {
        highp vec3 param_61 = H;
        highp vec3 param_62 = B;
        _726 = notsame(param_61, param_62);
    }
    else
    {
        _726 = _718;
    }
    bool _741;
    if (_726)
    {
        bool _731 = El >= Hl;
        bool _740;
        if (!_731)
        {
            highp vec3 param_63 = E;
            highp vec3 param_64 = G;
            _740 = same(param_63, param_64);
        }
        else
        {
            _740 = _731;
        }
        _741 = _740;
    }
    else
    {
        _741 = _726;
    }
    bool _753;
    if (_741)
    {
        highp vec3 param_65 = E;
        highp vec3 param_66 = A;
        highp vec3 param_67 = G;
        highp vec3 param_68 = I;
        _753 = any_eq3(param_65, param_66, param_67, param_68);
    }
    else
    {
        _753 = _741;
    }
    bool _786;
    if (_753)
    {
        bool _758 = El < Hl;
        bool _767;
        if (!_758)
        {
            highp vec3 param_69 = G;
            highp vec3 param_70 = H;
            _767 = notsame(param_69, param_70);
        }
        else
        {
            _767 = _758;
        }
        bool _776;
        if (!_767)
        {
            highp vec3 param_71 = E;
            highp vec3 param_72 = S;
            _776 = notsame(param_71, param_72);
        }
        else
        {
            _776 = _767;
        }
        bool _785;
        if (!_776)
        {
            highp vec3 param_73 = E;
            highp vec3 param_74 = Q;
            _785 = notsame(param_73, param_74);
        }
        else
        {
            _785 = _776;
        }
        _786 = _785;
    }
    else
    {
        _786 = _753;
    }
    if (_786)
    {
        L = H;
    }
    highp vec3 param_75 = F;
    highp vec3 param_76 = H;
    bool _794 = same(param_75, param_76);
    bool _802;
    if (_794)
    {
        highp vec3 param_77 = F;
        highp vec3 param_78 = B;
        _802 = notsame(param_77, param_78);
    }
    else
    {
        _802 = _794;
    }
    bool _810;
    if (_802)
    {
        highp vec3 param_79 = F;
        highp vec3 param_80 = D;
        _810 = notsame(param_79, param_80);
    }
    else
    {
        _810 = _802;
    }
    bool _825;
    if (_810)
    {
        bool _815 = El >= Fl;
        bool _824;
        if (!_815)
        {
            highp vec3 param_81 = E;
            highp vec3 param_82 = I;
            _824 = same(param_81, param_82);
        }
        else
        {
            _824 = _815;
        }
        _825 = _824;
    }
    else
    {
        _825 = _810;
    }
    bool _837;
    if (_825)
    {
        highp vec3 param_83 = E;
        highp vec3 param_84 = C;
        highp vec3 param_85 = G;
        highp vec3 param_86 = I;
        _837 = any_eq3(param_83, param_84, param_85, param_86);
    }
    else
    {
        _837 = _825;
    }
    bool _870;
    if (_837)
    {
        bool _842 = El < Fl;
        bool _851;
        if (!_842)
        {
            highp vec3 param_87 = I;
            highp vec3 param_88 = H;
            _851 = notsame(param_87, param_88);
        }
        else
        {
            _851 = _842;
        }
        bool _860;
        if (!_851)
        {
            highp vec3 param_89 = E;
            highp vec3 param_90 = R;
            _860 = notsame(param_89, param_90);
        }
        else
        {
            _860 = _851;
        }
        bool _869;
        if (!_860)
        {
            highp vec3 param_91 = E;
            highp vec3 param_92 = S;
            _869 = notsame(param_91, param_92);
        }
        else
        {
            _869 = _860;
        }
        _870 = _869;
    }
    else
    {
        _870 = _837;
    }
    if (_870)
    {
        M = F;
    }
    highp vec3 param_93 = E;
    highp vec3 param_94 = F;
    bool _878 = notsame(param_93, param_94);
    bool _892;
    if (_878)
    {
        highp vec3 param_95 = E;
        highp vec3 param_96 = C;
        highp vec3 param_97 = I;
        highp vec3 param_98 = D;
        highp vec3 param_99 = Q;
        _892 = all_eq4(param_95, param_96, param_97, param_98, param_99);
    }
    else
    {
        _892 = _878;
    }
    bool _902;
    if (_892)
    {
        highp vec3 param_100 = F;
        highp vec3 param_101 = B;
        highp vec3 param_102 = H;
        _902 = all_eq2(param_100, param_101, param_102);
    }
    else
    {
        _902 = _892;
    }
    bool _923;
    if (_902)
    {
        highp vec3 param_103 = F;
        highp vec3 param_104 = texture(Source, vTexCoord + (vec2(srcX + 3.0, srcY) * params.SourceSize.zw)).xyz;
        _923 = notsame(param_103, param_104);
    }
    else
    {
        _923 = _902;
    }
    if (_923)
    {
        M = F;
        K = F;
    }
    highp vec3 param_105 = E;
    highp vec3 param_106 = D;
    bool _931 = notsame(param_105, param_106);
    bool _945;
    if (_931)
    {
        highp vec3 param_107 = E;
        highp vec3 param_108 = A;
        highp vec3 param_109 = G;
        highp vec3 param_110 = F;
        highp vec3 param_111 = R;
        _945 = all_eq4(param_107, param_108, param_109, param_110, param_111);
    }
    else
    {
        _945 = _931;
    }
    bool _955;
    if (_945)
    {
        highp vec3 param_112 = D;
        highp vec3 param_113 = B;
        highp vec3 param_114 = H;
        _955 = all_eq2(param_112, param_113, param_114);
    }
    else
    {
        _955 = _945;
    }
    bool _975;
    if (_955)
    {
        highp vec3 param_115 = D;
        highp vec3 param_116 = texture(Source, vTexCoord + (vec2(srcX - 3.0, srcY) * params.SourceSize.zw)).xyz;
        _975 = notsame(param_115, param_116);
    }
    else
    {
        _975 = _955;
    }
    if (_975)
    {
        L = D;
        J = D;
    }
    highp vec3 param_117 = E;
    highp vec3 param_118 = H;
    bool _983 = notsame(param_117, param_118);
    bool _997;
    if (_983)
    {
        highp vec3 param_119 = E;
        highp vec3 param_120 = G;
        highp vec3 param_121 = I;
        highp vec3 param_122 = B;
        highp vec3 param_123 = P;
        _997 = all_eq4(param_119, param_120, param_121, param_122, param_123);
    }
    else
    {
        _997 = _983;
    }
    bool _1007;
    if (_997)
    {
        highp vec3 param_124 = H;
        highp vec3 param_125 = D;
        highp vec3 param_126 = F;
        _1007 = all_eq2(param_124, param_125, param_126);
    }
    else
    {
        _1007 = _997;
    }
    bool _1027;
    if (_1007)
    {
        highp vec3 param_127 = H;
        highp vec3 param_128 = texture(Source, vTexCoord + (vec2(srcX, srcY + 3.0) * params.SourceSize.zw)).xyz;
        _1027 = notsame(param_127, param_128);
    }
    else
    {
        _1027 = _1007;
    }
    if (_1027)
    {
        M = H;
        L = H;
    }
    highp vec3 param_129 = E;
    highp vec3 param_130 = B;
    bool _1035 = notsame(param_129, param_130);
    bool _1049;
    if (_1035)
    {
        highp vec3 param_131 = E;
        highp vec3 param_132 = A;
        highp vec3 param_133 = C;
        highp vec3 param_134 = H;
        highp vec3 param_135 = S;
        _1049 = all_eq4(param_131, param_132, param_133, param_134, param_135);
    }
    else
    {
        _1049 = _1035;
    }
    bool _1059;
    if (_1049)
    {
        highp vec3 param_136 = B;
        highp vec3 param_137 = D;
        highp vec3 param_138 = F;
        _1059 = all_eq2(param_136, param_137, param_138);
    }
    else
    {
        _1059 = _1049;
    }
    bool _1079;
    if (_1059)
    {
        highp vec3 param_139 = B;
        highp vec3 param_140 = texture(Source, vTexCoord + (vec2(srcX, srcY - 3.0) * params.SourceSize.zw)).xyz;
        _1079 = notsame(param_139, param_140);
    }
    else
    {
        _1079 = _1059;
    }
    if (_1079)
    {
        K = B;
        J = B;
    }
    bool _1085 = Bl < El;
    bool _1099;
    if (_1085)
    {
        highp vec3 param_141 = E;
        highp vec3 param_142 = G;
        highp vec3 param_143 = H;
        highp vec3 param_144 = I;
        highp vec3 param_145 = S;
        _1099 = all_eq4(param_141, param_142, param_143, param_144, param_145);
    }
    else
    {
        _1099 = _1085;
    }
    bool _1113;
    if (_1099)
    {
        highp vec3 param_146 = E;
        highp vec3 param_147 = A;
        highp vec3 param_148 = D;
        highp vec3 param_149 = C;
        highp vec3 param_150 = F;
        _1113 = none_eq4(param_146, param_147, param_148, param_149, param_150);
    }
    else
    {
        _1113 = _1099;
    }
    if (_1113)
    {
        K = B;
        J = B;
    }
    bool _1119 = Hl < El;
    bool _1133;
    if (_1119)
    {
        highp vec3 param_151 = E;
        highp vec3 param_152 = A;
        highp vec3 param_153 = B;
        highp vec3 param_154 = C;
        highp vec3 param_155 = P;
        _1133 = all_eq4(param_151, param_152, param_153, param_154, param_155);
    }
    else
    {
        _1133 = _1119;
    }
    bool _1147;
    if (_1133)
    {
        highp vec3 param_156 = E;
        highp vec3 param_157 = D;
        highp vec3 param_158 = G;
        highp vec3 param_159 = I;
        highp vec3 param_160 = F;
        _1147 = none_eq4(param_156, param_157, param_158, param_159, param_160);
    }
    else
    {
        _1147 = _1133;
    }
    if (_1147)
    {
        M = H;
        L = H;
    }
    bool _1153 = Fl < El;
    bool _1167;
    if (_1153)
    {
        highp vec3 param_161 = E;
        highp vec3 param_162 = A;
        highp vec3 param_163 = D;
        highp vec3 param_164 = G;
        highp vec3 param_165 = Q;
        _1167 = all_eq4(param_161, param_162, param_163, param_164, param_165);
    }
    else
    {
        _1167 = _1153;
    }
    bool _1181;
    if (_1167)
    {
        highp vec3 param_166 = E;
        highp vec3 param_167 = B;
        highp vec3 param_168 = C;
        highp vec3 param_169 = I;
        highp vec3 param_170 = H;
        _1181 = none_eq4(param_166, param_167, param_168, param_169, param_170);
    }
    else
    {
        _1181 = _1167;
    }
    if (_1181)
    {
        M = F;
        K = F;
    }
    bool _1187 = Dl < El;
    bool _1201;
    if (_1187)
    {
        highp vec3 param_171 = E;
        highp vec3 param_172 = C;
        highp vec3 param_173 = F;
        highp vec3 param_174 = I;
        highp vec3 param_175 = R;
        _1201 = all_eq4(param_171, param_172, param_173, param_174, param_175);
    }
    else
    {
        _1201 = _1187;
    }
    bool _1215;
    if (_1201)
    {
        highp vec3 param_176 = E;
        highp vec3 param_177 = B;
        highp vec3 param_178 = A;
        highp vec3 param_179 = G;
        highp vec3 param_180 = H;
        _1215 = none_eq4(param_176, param_177, param_178, param_179, param_180);
    }
    else
    {
        _1215 = _1201;
    }
    if (_1215)
    {
        L = D;
        J = D;
    }
    highp vec3 param_181 = H;
    highp vec3 param_182 = B;
    if (notsame(param_181, param_182))
    {
        highp vec3 param_183 = H;
        highp vec3 param_184 = A;
        bool _1230 = notsame(param_183, param_184);
        bool _1238;
        if (_1230)
        {
            highp vec3 param_185 = H;
            highp vec3 param_186 = E;
            _1238 = notsame(param_185, param_186);
        }
        else
        {
            _1238 = _1230;
        }
        bool _1246;
        if (_1238)
        {
            highp vec3 param_187 = H;
            highp vec3 param_188 = C;
            _1246 = notsame(param_187, param_188);
        }
        else
        {
            _1246 = _1238;
        }
        if (_1246)
        {
            highp vec3 param_189 = H;
            highp vec3 param_190 = G;
            highp vec3 param_191 = F;
            highp vec3 param_192 = R;
            bool _1257 = all_eq3(param_189, param_190, param_191, param_192);
            bool _1280;
            if (_1257)
            {
                highp vec3 param_193 = H;
                highp vec3 param_194 = D;
                highp vec3 param_195 = texture(Source, vTexCoord + (vec2(srcX + 2.0, srcY - 1.0) * params.SourceSize.zw)).xyz;
                _1280 = none_eq2(param_193, param_194, param_195);
            }
            else
            {
                _1280 = _1257;
            }
            if (_1280)
            {
                L = M;
            }
            highp vec3 param_196 = H;
            highp vec3 param_197 = I;
            highp vec3 param_198 = D;
            highp vec3 param_199 = Q;
            bool _1292 = all_eq3(param_196, param_197, param_198, param_199);
            bool _1315;
            if (_1292)
            {
                highp vec3 param_200 = H;
                highp vec3 param_201 = F;
                highp vec3 param_202 = texture(Source, vTexCoord + (vec2(srcX - 2.0, srcY - 1.0) * params.SourceSize.zw)).xyz;
                _1315 = none_eq2(param_200, param_201, param_202);
            }
            else
            {
                _1315 = _1292;
            }
            if (_1315)
            {
                M = L;
            }
        }
        highp vec3 param_203 = B;
        highp vec3 param_204 = I;
        bool _1323 = notsame(param_203, param_204);
        bool _1331;
        if (_1323)
        {
            highp vec3 param_205 = B;
            highp vec3 param_206 = G;
            _1331 = notsame(param_205, param_206);
        }
        else
        {
            _1331 = _1323;
        }
        bool _1339;
        if (_1331)
        {
            highp vec3 param_207 = B;
            highp vec3 param_208 = E;
            _1339 = notsame(param_207, param_208);
        }
        else
        {
            _1339 = _1331;
        }
        if (_1339)
        {
            highp vec3 param_209 = B;
            highp vec3 param_210 = A;
            highp vec3 param_211 = F;
            highp vec3 param_212 = R;
            bool _1350 = all_eq3(param_209, param_210, param_211, param_212);
            bool _1373;
            if (_1350)
            {
                highp vec3 param_213 = B;
                highp vec3 param_214 = D;
                highp vec3 param_215 = texture(Source, vTexCoord + (vec2(srcX + 2.0, srcY + 1.0) * params.SourceSize.zw)).xyz;
                _1373 = none_eq2(param_213, param_214, param_215);
            }
            else
            {
                _1373 = _1350;
            }
            if (_1373)
            {
                J = K;
            }
            highp vec3 param_216 = B;
            highp vec3 param_217 = C;
            highp vec3 param_218 = D;
            highp vec3 param_219 = Q;
            bool _1385 = all_eq3(param_216, param_217, param_218, param_219);
            bool _1408;
            if (_1385)
            {
                highp vec3 param_220 = B;
                highp vec3 param_221 = F;
                highp vec3 param_222 = texture(Source, vTexCoord + (vec2(srcX - 2.0, srcY + 1.0) * params.SourceSize.zw)).xyz;
                _1408 = none_eq2(param_220, param_221, param_222);
            }
            else
            {
                _1408 = _1385;
            }
            if (_1408)
            {
                K = J;
            }
        }
    }
    highp vec3 param_223 = F;
    highp vec3 param_224 = D;
    if (notsame(param_223, param_224))
    {
        highp vec3 param_225 = D;
        highp vec3 param_226 = I;
        bool _1423 = notsame(param_225, param_226);
        bool _1431;
        if (_1423)
        {
            highp vec3 param_227 = D;
            highp vec3 param_228 = E;
            _1431 = notsame(param_227, param_228);
        }
        else
        {
            _1431 = _1423;
        }
        bool _1439;
        if (_1431)
        {
            highp vec3 param_229 = D;
            highp vec3 param_230 = C;
            _1439 = notsame(param_229, param_230);
        }
        else
        {
            _1439 = _1431;
        }
        if (_1439)
        {
            highp vec3 param_231 = D;
            highp vec3 param_232 = A;
            highp vec3 param_233 = H;
            highp vec3 param_234 = S;
            bool _1450 = all_eq3(param_231, param_232, param_233, param_234);
            bool _1473;
            if (_1450)
            {
                highp vec3 param_235 = D;
                highp vec3 param_236 = B;
                highp vec3 param_237 = texture(Source, vTexCoord + (vec2(srcX + 1.0, srcY + 2.0) * params.SourceSize.zw)).xyz;
                _1473 = none_eq2(param_235, param_236, param_237);
            }
            else
            {
                _1473 = _1450;
            }
            if (_1473)
            {
                J = L;
            }
            highp vec3 param_238 = D;
            highp vec3 param_239 = G;
            highp vec3 param_240 = B;
            highp vec3 param_241 = P;
            bool _1485 = all_eq3(param_238, param_239, param_240, param_241);
            bool _1508;
            if (_1485)
            {
                highp vec3 param_242 = D;
                highp vec3 param_243 = H;
                highp vec3 param_244 = texture(Source, vTexCoord + (vec2(srcX + 1.0, srcY - 2.0) * params.SourceSize.zw)).xyz;
                _1508 = none_eq2(param_242, param_243, param_244);
            }
            else
            {
                _1508 = _1485;
            }
            if (_1508)
            {
                L = J;
            }
        }
        highp vec3 param_245 = F;
        highp vec3 param_246 = E;
        bool _1516 = notsame(param_245, param_246);
        bool _1524;
        if (_1516)
        {
            highp vec3 param_247 = F;
            highp vec3 param_248 = A;
            _1524 = notsame(param_247, param_248);
        }
        else
        {
            _1524 = _1516;
        }
        bool _1532;
        if (_1524)
        {
            highp vec3 param_249 = F;
            highp vec3 param_250 = G;
            _1532 = notsame(param_249, param_250);
        }
        else
        {
            _1532 = _1524;
        }
        if (_1532)
        {
            highp vec3 param_251 = F;
            highp vec3 param_252 = C;
            highp vec3 param_253 = H;
            highp vec3 param_254 = S;
            bool _1543 = all_eq3(param_251, param_252, param_253, param_254);
            bool _1566;
            if (_1543)
            {
                highp vec3 param_255 = F;
                highp vec3 param_256 = B;
                highp vec3 param_257 = texture(Source, vTexCoord + (vec2(srcX - 1.0, srcY + 2.0) * params.SourceSize.zw)).xyz;
                _1566 = none_eq2(param_255, param_256, param_257);
            }
            else
            {
                _1566 = _1543;
            }
            if (_1566)
            {
                K = M;
            }
            highp vec3 param_258 = F;
            highp vec3 param_259 = I;
            highp vec3 param_260 = B;
            highp vec3 param_261 = P;
            bool _1578 = all_eq3(param_258, param_259, param_260, param_261);
            bool _1601;
            if (_1578)
            {
                highp vec3 param_262 = F;
                highp vec3 param_263 = H;
                highp vec3 param_264 = texture(Source, vTexCoord + (vec2(srcX - 1.0, srcY - 2.0) * params.SourceSize.zw)).xyz;
                _1601 = none_eq2(param_262, param_263, param_264);
            }
            else
            {
                _1601 = _1578;
            }
            if (_1601)
            {
                M = K;
            }
        }
    }
    highp vec2 a = fract(vTexCoord * params.SourceSize.xy);
    highp vec3 _1618;
    if (a.x < 0.5)
    {
        bvec3 _1627 = bvec3(a.y < 0.5);
        _1618 = vec3(_1627.x ? J.x : L.x, _1627.y ? J.y : L.y, _1627.z ? J.z : L.z);
    }
    else
    {
        bvec3 _1635 = bvec3(a.y < 0.5);
        _1618 = vec3(_1635.x ? K.x : M.x, _1635.y ? K.y : M.y, _1635.z ? K.z : M.z);
    }
    FragColor.x = _1618.x;
    FragColor.y = _1618.y;
    FragColor.z = _1618.z;
}

