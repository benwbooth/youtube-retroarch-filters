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
    highp float simthresh;
    highp float linewidth;
    highp float ce_rotation;
    highp float ce_zoom;
    highp float ce_x_off;
    highp float ce_y_off;
    highp float ce_mode;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 v_px;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 size;
in highp vec2 vTexCoord;
highp float lineWidth;
highp float ROTATION;
highp float ZOOM;
highp float X_OFF;
highp float Y_OFF;
highp float similarThreshold;
bool mode;
highp vec3 highestColor;

highp float cd(highp vec4 col1, highp vec4 col2)
{
    return distance(col1, col2);
}

bool similar(highp vec4 col1, highp vec4 col2)
{
    bool _113 = col1.w == 0.0;
    bool _119;
    if (_113)
    {
        _119 = col2.w == 0.0;
    }
    else
    {
        _119 = _113;
    }
    bool _128;
    if (!_119)
    {
        _128 = distance(col1, col2) <= similarThreshold;
    }
    else
    {
        _128 = _119;
    }
    return _128;
}

bool higher(highp vec4 thisCol, highp vec4 otherCol)
{
    highp vec4 param = thisCol;
    highp vec4 param_1 = otherCol;
    if (similar(param, param_1))
    {
        return false;
    }
    if (thisCol.w == otherCol.w)
    {
        return distance(thisCol.xyz, highestColor) < distance(otherCol.xyz, highestColor);
    }
    else
    {
        return thisCol.w > otherCol.w;
    }
}

bool similar4(highp vec4 col1, highp vec4 col2, highp vec4 col3, highp vec4 col4)
{
    highp vec4 param = col1;
    highp vec4 param_1 = col2;
    bool _150 = similar(param, param_1);
    bool _158;
    if (_150)
    {
        highp vec4 param_2 = col2;
        highp vec4 param_3 = col3;
        _158 = similar(param_2, param_3);
    }
    else
    {
        _158 = _150;
    }
    bool _166;
    if (_158)
    {
        highp vec4 param_4 = col3;
        highp vec4 param_5 = col4;
        _166 = similar(param_4, param_5);
    }
    else
    {
        _166 = _158;
    }
    return _166;
}

bool similar3(highp vec4 col1, highp vec4 col2, highp vec4 col3)
{
    highp vec4 param = col1;
    highp vec4 param_1 = col2;
    bool _135 = similar(param, param_1);
    bool _143;
    if (_135)
    {
        highp vec4 param_2 = col2;
        highp vec4 param_3 = col3;
        _143 = similar(param_2, param_3);
    }
    else
    {
        _143 = _135;
    }
    return _143;
}

highp float distToLine(highp vec2 testPt, highp vec2 pt1, highp vec2 pt2, highp vec2 dir)
{
    highp vec2 lineDir = pt2 - pt1;
    highp vec2 perpDir = vec2(lineDir.y, -lineDir.x);
    highp vec2 dirToPt1 = pt1 - testPt;
    return ((dot(perpDir, dir) > 0.0) ? 1.0 : (-1.0)) * dot(normalize(perpDir), dirToPt1);
}

highp vec4 sliceDist(inout highp vec2 point, highp vec2 mainDir, highp vec2 pointDir, highp vec4 u, highp vec4 uf, highp vec4 uff, highp vec4 b, highp vec4 c, highp vec4 f, highp vec4 ff, highp vec4 db, highp vec4 d, highp vec4 df, highp vec4 dff, highp vec4 ddb, highp vec4 dd, highp vec4 ddf)
{
    highp float minWidth = 0.439999997615814208984375;
    highp float maxWidth = 1.1419999599456787109375;
    highp float _lineWidth = max(minWidth, min(maxWidth, lineWidth));
    point = (mainDir * (point - vec2(0.5))) + vec2(0.5);
    highp vec4 param = f;
    highp vec4 param_1 = d;
    highp vec4 param_2 = uf;
    highp vec4 param_3 = c;
    highp vec4 param_4 = c;
    highp vec4 param_5 = db;
    highp vec4 param_6 = ff;
    highp vec4 param_7 = df;
    highp vec4 param_8 = df;
    highp vec4 param_9 = dd;
    highp float distAgainst = ((((4.0 * cd(param, param_1)) + cd(param_2, param_3)) + cd(param_4, param_5)) + cd(param_6, param_7)) + cd(param_8, param_9);
    highp vec4 param_10 = c;
    highp vec4 param_11 = df;
    highp vec4 param_12 = u;
    highp vec4 param_13 = f;
    highp vec4 param_14 = f;
    highp vec4 param_15 = dff;
    highp vec4 param_16 = b;
    highp vec4 param_17 = d;
    highp vec4 param_18 = d;
    highp vec4 param_19 = ddf;
    highp float distTowards = ((((4.0 * cd(param_10, param_11)) + cd(param_12, param_13)) + cd(param_14, param_15)) + cd(param_16, param_17)) + cd(param_18, param_19);
    bool _323 = distAgainst < distTowards;
    bool _341;
    if (!_323)
    {
        bool _331 = distAgainst < (distTowards + 0.001000000047497451305389404296875);
        bool _340;
        if (_331)
        {
            highp vec4 param_20 = c;
            highp vec4 param_21 = f;
            _340 = !higher(param_20, param_21);
        }
        else
        {
            _340 = _331;
        }
        _341 = _340;
    }
    else
    {
        _341 = _323;
    }
    bool shouldSlice = _341;
    highp vec4 param_22 = f;
    highp vec4 param_23 = d;
    highp vec4 param_24 = b;
    highp vec4 param_25 = u;
    bool _350 = similar4(param_22, param_23, param_24, param_25);
    bool _360;
    if (_350)
    {
        highp vec4 param_26 = uf;
        highp vec4 param_27 = df;
        highp vec4 param_28 = db;
        _360 = similar3(param_26, param_27, param_28);
    }
    else
    {
        _360 = _350;
    }
    bool _369;
    if (_360)
    {
        highp vec4 param_29 = c;
        highp vec4 param_30 = f;
        _369 = !similar(param_29, param_30);
    }
    else
    {
        _369 = _360;
    }
    if (_369)
    {
        shouldSlice = false;
    }
    if (!shouldSlice)
    {
        return vec4(-1.0);
    }
    highp float dist = 1.0;
    bool flip = false;
    highp vec2 center = vec2(0.5);
    highp vec4 param_31 = f;
    highp vec4 param_32 = d;
    highp vec4 param_33 = db;
    bool _388 = similar3(param_31, param_32, param_33);
    bool _399;
    if (_388)
    {
        highp vec4 param_34 = f;
        highp vec4 param_35 = d;
        highp vec4 param_36 = b;
        _399 = !similar3(param_34, param_35, param_36);
    }
    else
    {
        _399 = _388;
    }
    bool _408;
    if (_399)
    {
        highp vec4 param_37 = uf;
        highp vec4 param_38 = db;
        _408 = !similar(param_37, param_38);
    }
    else
    {
        _408 = _399;
    }
    if (_408)
    {
        highp vec4 param_39 = c;
        highp vec4 param_40 = df;
        bool _415 = similar(param_39, param_40);
        bool _423;
        if (_415)
        {
            highp vec4 param_41 = c;
            highp vec4 param_42 = f;
            _423 = higher(param_41, param_42);
        }
        else
        {
            _423 = _415;
        }
        if (_423)
        {
        }
        else
        {
            highp vec4 param_43 = c;
            highp vec4 param_44 = f;
            if (higher(param_43, param_44))
            {
                flip = true;
            }
            highp vec4 param_45 = u;
            highp vec4 param_46 = f;
            bool _439 = similar(param_45, param_46);
            bool _448;
            if (_439)
            {
                highp vec4 param_47 = c;
                highp vec4 param_48 = df;
                _448 = !similar(param_47, param_48);
            }
            else
            {
                _448 = _439;
            }
            bool _457;
            if (_448)
            {
                highp vec4 param_49 = c;
                highp vec4 param_50 = u;
                _457 = !higher(param_49, param_50);
            }
            else
            {
                _457 = _448;
            }
            if (_457)
            {
                flip = true;
            }
        }
        if (flip)
        {
            highp vec2 param_51 = point;
            highp vec2 param_52 = center + (vec2(1.5, -1.0) * pointDir);
            highp vec2 param_53 = center + (vec2(-0.5, 0.0) * pointDir);
            highp vec2 param_54 = -pointDir;
            dist = _lineWidth - distToLine(param_51, param_52, param_53, param_54);
        }
        else
        {
            highp vec2 param_55 = point;
            highp vec2 param_56 = center + (vec2(1.5, 0.0) * pointDir);
            highp vec2 param_57 = center + (vec2(-0.5, 1.0) * pointDir);
            highp vec2 param_58 = pointDir;
            dist = distToLine(param_55, param_56, param_57, param_58);
        }
        bool _504 = !flip;
        bool _512;
        if (_504)
        {
            highp vec4 param_59 = c;
            highp vec4 param_60 = uf;
            _512 = similar(param_59, param_60);
        }
        else
        {
            _512 = _504;
        }
        bool _543;
        if (_512)
        {
            highp vec4 param_61 = c;
            highp vec4 param_62 = uf;
            highp vec4 param_63 = uff;
            bool _521 = similar3(param_61, param_62, param_63);
            bool _532;
            if (_521)
            {
                highp vec4 param_64 = c;
                highp vec4 param_65 = uf;
                highp vec4 param_66 = ff;
                _532 = !similar3(param_64, param_65, param_66);
            }
            else
            {
                _532 = _521;
            }
            bool _541;
            if (_532)
            {
                highp vec4 param_67 = d;
                highp vec4 param_68 = uff;
                _541 = !similar(param_67, param_68);
            }
            else
            {
                _541 = _532;
            }
            _543 = !_541;
        }
        else
        {
            _543 = _512;
        }
        if (_543)
        {
            highp vec2 param_69 = point;
            highp vec2 param_70 = center + (vec2(2.0, -1.0) * pointDir);
            highp vec2 param_71 = center + (vec2(-0.0, 1.0) * pointDir);
            highp vec2 param_72 = pointDir;
            highp float dist2 = distToLine(param_69, param_70, param_71, param_72);
            dist = min(dist, dist2);
        }
        dist -= (_lineWidth / 2.0);
        highp vec4 _575;
        if (dist <= 0.0)
        {
            highp vec4 param_73 = c;
            highp vec4 param_74 = f;
            highp vec4 param_75 = c;
            highp vec4 param_76 = d;
            bvec4 _592 = bvec4(cd(param_73, param_74) <= cd(param_75, param_76));
            _575 = vec4(_592.x ? f.x : d.x, _592.y ? f.y : d.y, _592.z ? f.z : d.z, _592.w ? f.w : d.w);
        }
        else
        {
            _575 = vec4(-1.0);
        }
        return _575;
    }
    else
    {
        highp vec4 param_77 = uf;
        highp vec4 param_78 = f;
        highp vec4 param_79 = d;
        bool _604 = similar3(param_77, param_78, param_79);
        bool _615;
        if (_604)
        {
            highp vec4 param_80 = u;
            highp vec4 param_81 = f;
            highp vec4 param_82 = d;
            _615 = !similar3(param_80, param_81, param_82);
        }
        else
        {
            _615 = _604;
        }
        bool _624;
        if (_615)
        {
            highp vec4 param_83 = uf;
            highp vec4 param_84 = db;
            _624 = !similar(param_83, param_84);
        }
        else
        {
            _624 = _615;
        }
        if (_624)
        {
            highp vec4 param_85 = c;
            highp vec4 param_86 = df;
            bool _631 = similar(param_85, param_86);
            bool _639;
            if (_631)
            {
                highp vec4 param_87 = c;
                highp vec4 param_88 = d;
                _639 = higher(param_87, param_88);
            }
            else
            {
                _639 = _631;
            }
            if (_639)
            {
            }
            else
            {
                highp vec4 param_89 = c;
                highp vec4 param_90 = d;
                if (higher(param_89, param_90))
                {
                    flip = true;
                }
                highp vec4 param_91 = b;
                highp vec4 param_92 = d;
                bool _654 = similar(param_91, param_92);
                bool _663;
                if (_654)
                {
                    highp vec4 param_93 = c;
                    highp vec4 param_94 = df;
                    _663 = !similar(param_93, param_94);
                }
                else
                {
                    _663 = _654;
                }
                bool _672;
                if (_663)
                {
                    highp vec4 param_95 = c;
                    highp vec4 param_96 = d;
                    _672 = !higher(param_95, param_96);
                }
                else
                {
                    _672 = _663;
                }
                if (_672)
                {
                    flip = true;
                }
            }
            if (flip)
            {
                highp vec2 param_97 = point;
                highp vec2 param_98 = center + (vec2(0.0, -0.5) * pointDir);
                highp vec2 param_99 = center + (vec2(-1.0, 1.5) * pointDir);
                highp vec2 param_100 = -pointDir;
                dist = _lineWidth - distToLine(param_97, param_98, param_99, param_100);
            }
            else
            {
                highp vec2 param_101 = point;
                highp vec2 param_102 = center + (vec2(1.0, -0.5) * pointDir);
                highp vec2 param_103 = center + (vec2(0.0, 1.5) * pointDir);
                highp vec2 param_104 = pointDir;
                dist = distToLine(param_101, param_102, param_103, param_104);
            }
            bool _717 = !flip;
            bool _725;
            if (_717)
            {
                highp vec4 param_105 = c;
                highp vec4 param_106 = db;
                _725 = similar(param_105, param_106);
            }
            else
            {
                _725 = _717;
            }
            bool _756;
            if (_725)
            {
                highp vec4 param_107 = c;
                highp vec4 param_108 = db;
                highp vec4 param_109 = ddb;
                bool _734 = similar3(param_107, param_108, param_109);
                bool _745;
                if (_734)
                {
                    highp vec4 param_110 = c;
                    highp vec4 param_111 = db;
                    highp vec4 param_112 = dd;
                    _745 = !similar3(param_110, param_111, param_112);
                }
                else
                {
                    _745 = _734;
                }
                bool _754;
                if (_745)
                {
                    highp vec4 param_113 = f;
                    highp vec4 param_114 = ddb;
                    _754 = !similar(param_113, param_114);
                }
                else
                {
                    _754 = _745;
                }
                _756 = !_754;
            }
            else
            {
                _756 = _725;
            }
            if (_756)
            {
                highp vec2 param_115 = point;
                highp vec2 param_116 = center + (vec2(1.0, 0.0) * pointDir);
                highp vec2 param_117 = center + (vec2(-1.0, 2.0) * pointDir);
                highp vec2 param_118 = pointDir;
                highp float dist2_1 = distToLine(param_115, param_116, param_117, param_118);
                dist = min(dist, dist2_1);
            }
            dist -= (_lineWidth / 2.0);
            highp vec4 _786;
            if (dist <= 0.0)
            {
                highp vec4 param_119 = c;
                highp vec4 param_120 = f;
                highp vec4 param_121 = c;
                highp vec4 param_122 = d;
                bvec4 _802 = bvec4(cd(param_119, param_120) <= cd(param_121, param_122));
                _786 = vec4(_802.x ? f.x : d.x, _802.y ? f.y : d.y, _802.z ? f.z : d.z, _802.w ? f.w : d.w);
            }
            else
            {
                _786 = vec4(-1.0);
            }
            return _786;
        }
        else
        {
            highp vec4 param_123 = f;
            highp vec4 param_124 = d;
            if (similar(param_123, param_124))
            {
                highp vec4 param_125 = c;
                highp vec4 param_126 = df;
                bool _819 = similar(param_125, param_126);
                bool _827;
                if (_819)
                {
                    highp vec4 param_127 = c;
                    highp vec4 param_128 = f;
                    _827 = higher(param_127, param_128);
                }
                else
                {
                    _827 = _819;
                }
                if (_827)
                {
                    highp vec4 param_129 = c;
                    highp vec4 param_130 = dd;
                    bool _835 = !similar(param_129, param_130);
                    bool _844;
                    if (_835)
                    {
                        highp vec4 param_131 = c;
                        highp vec4 param_132 = ff;
                        _844 = !similar(param_131, param_132);
                    }
                    else
                    {
                        _844 = _835;
                    }
                    if (_844)
                    {
                        flip = true;
                    }
                }
                else
                {
                    highp vec4 param_133 = c;
                    highp vec4 param_134 = f;
                    if (higher(param_133, param_134))
                    {
                        flip = true;
                    }
                    highp vec4 param_135 = c;
                    highp vec4 param_136 = b;
                    bool _860 = !similar(param_135, param_136);
                    bool _872;
                    if (_860)
                    {
                        highp vec4 param_137 = b;
                        highp vec4 param_138 = f;
                        highp vec4 param_139 = d;
                        highp vec4 param_140 = u;
                        _872 = similar4(param_137, param_138, param_139, param_140);
                    }
                    else
                    {
                        _872 = _860;
                    }
                    if (_872)
                    {
                        flip = true;
                    }
                }
                highp vec4 param_141 = f;
                highp vec4 param_142 = db;
                bool _879 = similar(param_141, param_142);
                bool _889;
                if (_879)
                {
                    highp vec4 param_143 = u;
                    highp vec4 param_144 = f;
                    highp vec4 param_145 = df;
                    _889 = similar3(param_143, param_144, param_145);
                }
                else
                {
                    _889 = _879;
                }
                bool _908;
                if (!_889)
                {
                    highp vec4 param_146 = uf;
                    highp vec4 param_147 = d;
                    bool _897 = similar(param_146, param_147);
                    bool _907;
                    if (_897)
                    {
                        highp vec4 param_148 = b;
                        highp vec4 param_149 = d;
                        highp vec4 param_150 = df;
                        _907 = similar3(param_148, param_149, param_150);
                    }
                    else
                    {
                        _907 = _897;
                    }
                    _908 = _907;
                }
                else
                {
                    _908 = _889;
                }
                bool _917;
                if (_908)
                {
                    highp vec4 param_151 = c;
                    highp vec4 param_152 = df;
                    _917 = !similar(param_151, param_152);
                }
                else
                {
                    _917 = _908;
                }
                if (_917)
                {
                    flip = true;
                }
                if (flip)
                {
                    highp vec2 param_153 = point;
                    highp vec2 param_154 = center + (vec2(1.0, -1.0) * pointDir);
                    highp vec2 param_155 = center + (vec2(-1.0, 1.0) * pointDir);
                    highp vec2 param_156 = -pointDir;
                    dist = _lineWidth - distToLine(param_153, param_154, param_155, param_156);
                }
                else
                {
                    highp vec2 param_157 = point;
                    highp vec2 param_158 = center + (vec2(1.0, 0.0) * pointDir);
                    highp vec2 param_159 = center + (vec2(0.0, 1.0) * pointDir);
                    highp vec2 param_160 = pointDir;
                    dist = distToLine(param_157, param_158, param_159, param_160);
                }
                bool _961 = !flip;
                bool _971;
                if (_961)
                {
                    highp vec4 param_161 = c;
                    highp vec4 param_162 = uf;
                    highp vec4 param_163 = uff;
                    _971 = similar3(param_161, param_162, param_163);
                }
                else
                {
                    _971 = _961;
                }
                bool _982;
                if (_971)
                {
                    highp vec4 param_164 = c;
                    highp vec4 param_165 = uf;
                    highp vec4 param_166 = ff;
                    _982 = !similar3(param_164, param_165, param_166);
                }
                else
                {
                    _982 = _971;
                }
                bool _991;
                if (_982)
                {
                    highp vec4 param_167 = d;
                    highp vec4 param_168 = uff;
                    _991 = !similar(param_167, param_168);
                }
                else
                {
                    _991 = _982;
                }
                if (_991)
                {
                    highp vec2 param_169 = point;
                    highp vec2 param_170 = center + (vec2(1.5, 0.0) * pointDir);
                    highp vec2 param_171 = center + (vec2(-0.5, 1.0) * pointDir);
                    highp vec2 param_172 = pointDir;
                    highp float dist2_2 = distToLine(param_169, param_170, param_171, param_172);
                    dist = max(dist, dist2_2);
                }
                bool _1014 = !flip;
                bool _1024;
                if (_1014)
                {
                    highp vec4 param_173 = ddb;
                    highp vec4 param_174 = db;
                    highp vec4 param_175 = c;
                    _1024 = similar3(param_173, param_174, param_175);
                }
                else
                {
                    _1024 = _1014;
                }
                bool _1035;
                if (_1024)
                {
                    highp vec4 param_176 = dd;
                    highp vec4 param_177 = db;
                    highp vec4 param_178 = c;
                    _1035 = !similar3(param_176, param_177, param_178);
                }
                else
                {
                    _1035 = _1024;
                }
                bool _1044;
                if (_1035)
                {
                    highp vec4 param_179 = ddb;
                    highp vec4 param_180 = f;
                    _1044 = !similar(param_179, param_180);
                }
                else
                {
                    _1044 = _1035;
                }
                if (_1044)
                {
                    highp vec2 param_181 = point;
                    highp vec2 param_182 = center + (vec2(1.0, -0.5) * pointDir);
                    highp vec2 param_183 = center + (vec2(0.0, 1.5) * pointDir);
                    highp vec2 param_184 = pointDir;
                    highp float dist2_3 = distToLine(param_181, param_182, param_183, param_184);
                    dist = max(dist, dist2_3);
                }
                dist -= (_lineWidth / 2.0);
                highp vec4 _1072;
                if (dist <= 0.0)
                {
                    highp vec4 param_185 = c;
                    highp vec4 param_186 = f;
                    highp vec4 param_187 = c;
                    highp vec4 param_188 = d;
                    bvec4 _1088 = bvec4(cd(param_185, param_186) <= cd(param_187, param_188));
                    _1072 = vec4(_1088.x ? f.x : d.x, _1088.y ? f.y : d.y, _1088.z ? f.z : d.z, _1088.w ? f.w : d.w);
                }
                else
                {
                    _1072 = vec4(-1.0);
                }
                return _1072;
            }
            else
            {
                highp vec4 param_189 = ff;
                highp vec4 param_190 = df;
                highp vec4 param_191 = d;
                bool _1100 = similar3(param_189, param_190, param_191);
                bool _1111;
                if (_1100)
                {
                    highp vec4 param_192 = ff;
                    highp vec4 param_193 = df;
                    highp vec4 param_194 = c;
                    _1111 = !similar3(param_192, param_193, param_194);
                }
                else
                {
                    _1111 = _1100;
                }
                bool _1120;
                if (_1111)
                {
                    highp vec4 param_195 = uff;
                    highp vec4 param_196 = d;
                    _1120 = !similar(param_195, param_196);
                }
                else
                {
                    _1120 = _1111;
                }
                if (_1120)
                {
                    highp vec4 param_197 = f;
                    highp vec4 param_198 = dff;
                    bool _1127 = similar(param_197, param_198);
                    bool _1135;
                    if (_1127)
                    {
                        highp vec4 param_199 = f;
                        highp vec4 param_200 = ff;
                        _1135 = higher(param_199, param_200);
                    }
                    else
                    {
                        _1135 = _1127;
                    }
                    if (_1135)
                    {
                    }
                    else
                    {
                        highp vec4 param_201 = f;
                        highp vec4 param_202 = ff;
                        if (higher(param_201, param_202))
                        {
                            flip = true;
                        }
                        highp vec4 param_203 = uf;
                        highp vec4 param_204 = ff;
                        bool _1150 = similar(param_203, param_204);
                        bool _1159;
                        if (_1150)
                        {
                            highp vec4 param_205 = f;
                            highp vec4 param_206 = dff;
                            _1159 = !similar(param_205, param_206);
                        }
                        else
                        {
                            _1159 = _1150;
                        }
                        bool _1168;
                        if (_1159)
                        {
                            highp vec4 param_207 = f;
                            highp vec4 param_208 = uf;
                            _1168 = !higher(param_207, param_208);
                        }
                        else
                        {
                            _1168 = _1159;
                        }
                        if (_1168)
                        {
                            flip = true;
                        }
                    }
                    if (flip)
                    {
                        highp vec2 param_209 = point;
                        highp vec2 param_210 = center + (vec2(2.5, -1.0) * pointDir);
                        highp vec2 param_211 = center + (vec2(0.5, 0.0) * pointDir);
                        highp vec2 param_212 = -pointDir;
                        dist = _lineWidth - distToLine(param_209, param_210, param_211, param_212);
                    }
                    else
                    {
                        highp vec2 param_213 = point;
                        highp vec2 param_214 = center + (vec2(2.5, 0.0) * pointDir);
                        highp vec2 param_215 = center + (vec2(0.5, 1.0) * pointDir);
                        highp vec2 param_216 = pointDir;
                        dist = distToLine(param_213, param_214, param_215, param_216);
                    }
                    dist -= (_lineWidth / 2.0);
                    highp vec4 _1219;
                    if (dist <= 0.0)
                    {
                        highp vec4 param_217 = f;
                        highp vec4 param_218 = ff;
                        highp vec4 param_219 = f;
                        highp vec4 param_220 = df;
                        bvec4 _1235 = bvec4(cd(param_217, param_218) <= cd(param_219, param_220));
                        _1219 = vec4(_1235.x ? ff.x : df.x, _1235.y ? ff.y : df.y, _1235.z ? ff.z : df.z, _1235.w ? ff.w : df.w);
                    }
                    else
                    {
                        _1219 = vec4(-1.0);
                    }
                    return _1219;
                }
                else
                {
                    highp vec4 param_221 = f;
                    highp vec4 param_222 = df;
                    highp vec4 param_223 = dd;
                    bool _1247 = similar3(param_221, param_222, param_223);
                    bool _1258;
                    if (_1247)
                    {
                        highp vec4 param_224 = c;
                        highp vec4 param_225 = df;
                        highp vec4 param_226 = dd;
                        _1258 = !similar3(param_224, param_225, param_226);
                    }
                    else
                    {
                        _1258 = _1247;
                    }
                    bool _1267;
                    if (_1258)
                    {
                        highp vec4 param_227 = f;
                        highp vec4 param_228 = ddb;
                        _1267 = !similar(param_227, param_228);
                    }
                    else
                    {
                        _1267 = _1258;
                    }
                    if (_1267)
                    {
                        highp vec4 param_229 = d;
                        highp vec4 param_230 = ddf;
                        bool _1274 = similar(param_229, param_230);
                        bool _1282;
                        if (_1274)
                        {
                            highp vec4 param_231 = d;
                            highp vec4 param_232 = dd;
                            _1282 = higher(param_231, param_232);
                        }
                        else
                        {
                            _1282 = _1274;
                        }
                        if (_1282)
                        {
                        }
                        else
                        {
                            highp vec4 param_233 = d;
                            highp vec4 param_234 = dd;
                            if (higher(param_233, param_234))
                            {
                                flip = true;
                            }
                            highp vec4 param_235 = db;
                            highp vec4 param_236 = dd;
                            bool _1297 = similar(param_235, param_236);
                            bool _1306;
                            if (_1297)
                            {
                                highp vec4 param_237 = d;
                                highp vec4 param_238 = ddf;
                                _1306 = !similar(param_237, param_238);
                            }
                            else
                            {
                                _1306 = _1297;
                            }
                            bool _1315;
                            if (_1306)
                            {
                                highp vec4 param_239 = d;
                                highp vec4 param_240 = dd;
                                _1315 = !higher(param_239, param_240);
                            }
                            else
                            {
                                _1315 = _1306;
                            }
                            if (_1315)
                            {
                                flip = true;
                            }
                        }
                        if (flip)
                        {
                            highp vec2 param_241 = point;
                            highp vec2 param_242 = center + (vec2(0.0, 0.5) * pointDir);
                            highp vec2 param_243 = center + (vec2(-1.0, 2.5) * pointDir);
                            highp vec2 param_244 = -pointDir;
                            dist = _lineWidth - distToLine(param_241, param_242, param_243, param_244);
                        }
                        else
                        {
                            highp vec2 param_245 = point;
                            highp vec2 param_246 = center + (vec2(1.0, 0.5) * pointDir);
                            highp vec2 param_247 = center + (vec2(0.0, 2.5) * pointDir);
                            highp vec2 param_248 = pointDir;
                            dist = distToLine(param_245, param_246, param_247, param_248);
                        }
                        dist -= (_lineWidth / 2.0);
                        highp vec4 _1365;
                        if (dist <= 0.0)
                        {
                            highp vec4 param_249 = d;
                            highp vec4 param_250 = df;
                            highp vec4 param_251 = d;
                            highp vec4 param_252 = dd;
                            bvec4 _1381 = bvec4(cd(param_249, param_250) <= cd(param_251, param_252));
                            _1365 = vec4(_1381.x ? df.x : dd.x, _1381.y ? df.y : dd.y, _1381.z ? df.z : dd.z, _1381.w ? df.w : dd.w);
                        }
                        else
                        {
                            _1365 = vec4(-1.0);
                        }
                        return _1365;
                    }
                }
            }
        }
    }
    return vec4(-1.0);
}

void main()
{
    lineWidth = params.linewidth;
    ROTATION = params.ce_rotation;
    ZOOM = params.ce_zoom;
    X_OFF = params.ce_x_off;
    Y_OFF = params.ce_y_off;
    similarThreshold = params.simthresh;
    mode = params.ce_mode != 0.0;
    highestColor = vec3(1.0);
    highp vec2 f_px = v_px;
    highp vec2 local = fract(f_px);
    highp vec2 px = ceil(f_px);
    highp vec2 pointDir = (round(local) * 2.0) - vec2(1.0);
    if (!mode)
    {
        FragColor = texture(Source, (px + (vec2(0.0) * pointDir)) / size);
        return;
    }
    highp vec4 uub = texture(Source, (px + (vec2(-1.0, -2.0) * pointDir)) / size);
    highp vec4 uu = texture(Source, (px + (vec2(0.0, -2.0) * pointDir)) / size);
    highp vec4 uuf = texture(Source, (px + (vec2(1.0, -2.0) * pointDir)) / size);
    highp vec4 ubb = texture(Source, (px + (vec2(-2.0) * pointDir)) / size);
    highp vec4 ub = texture(Source, (px + (vec2(-1.0) * pointDir)) / size);
    highp vec4 u = texture(Source, (px + (vec2(0.0, -1.0) * pointDir)) / size);
    highp vec4 uf = texture(Source, (px + (vec2(1.0, -1.0) * pointDir)) / size);
    highp vec4 uff = texture(Source, (px + (vec2(2.0, -1.0) * pointDir)) / size);
    highp vec4 bb = texture(Source, (px + (vec2(-2.0, 0.0) * pointDir)) / size);
    highp vec4 b = texture(Source, (px + (vec2(-1.0, 0.0) * pointDir)) / size);
    highp vec4 c = texture(Source, (px + (vec2(0.0) * pointDir)) / size);
    highp vec4 f = texture(Source, (px + (vec2(1.0, 0.0) * pointDir)) / size);
    highp vec4 ff = texture(Source, (px + (vec2(2.0, 0.0) * pointDir)) / size);
    highp vec4 dbb = texture(Source, (px + (vec2(-2.0, 1.0) * pointDir)) / size);
    highp vec4 db = texture(Source, (px + (vec2(-1.0, 1.0) * pointDir)) / size);
    highp vec4 d = texture(Source, (px + (vec2(0.0, 1.0) * pointDir)) / size);
    highp vec4 df = texture(Source, (px + (vec2(1.0) * pointDir)) / size);
    highp vec4 dff = texture(Source, (px + (vec2(2.0, 1.0) * pointDir)) / size);
    highp vec4 ddb = texture(Source, (px + (vec2(-1.0, 2.0) * pointDir)) / size);
    highp vec4 dd = texture(Source, (px + (vec2(0.0, 2.0) * pointDir)) / size);
    highp vec4 ddf = texture(Source, (px + (vec2(1.0, 2.0) * pointDir)) / size);
    highp vec4 col = c;
    highp vec2 param = local;
    highp vec2 param_1 = vec2(1.0);
    highp vec2 param_2 = pointDir;
    highp vec4 param_3 = u;
    highp vec4 param_4 = uf;
    highp vec4 param_5 = uff;
    highp vec4 param_6 = b;
    highp vec4 param_7 = c;
    highp vec4 param_8 = f;
    highp vec4 param_9 = ff;
    highp vec4 param_10 = db;
    highp vec4 param_11 = d;
    highp vec4 param_12 = df;
    highp vec4 param_13 = dff;
    highp vec4 param_14 = ddb;
    highp vec4 param_15 = dd;
    highp vec4 param_16 = ddf;
    highp vec4 _1665 = sliceDist(param, param_1, param_2, param_3, param_4, param_5, param_6, param_7, param_8, param_9, param_10, param_11, param_12, param_13, param_14, param_15, param_16);
    highp vec4 c_col = _1665;
    highp vec2 param_17 = local;
    highp vec2 param_18 = vec2(-1.0, 1.0);
    highp vec2 param_19 = pointDir;
    highp vec4 param_20 = u;
    highp vec4 param_21 = ub;
    highp vec4 param_22 = ubb;
    highp vec4 param_23 = f;
    highp vec4 param_24 = c;
    highp vec4 param_25 = b;
    highp vec4 param_26 = bb;
    highp vec4 param_27 = df;
    highp vec4 param_28 = d;
    highp vec4 param_29 = db;
    highp vec4 param_30 = dbb;
    highp vec4 param_31 = ddf;
    highp vec4 param_32 = dd;
    highp vec4 param_33 = ddb;
    highp vec4 _1700 = sliceDist(param_17, param_18, param_19, param_20, param_21, param_22, param_23, param_24, param_25, param_26, param_27, param_28, param_29, param_30, param_31, param_32, param_33);
    highp vec4 b_col = _1700;
    highp vec2 param_34 = local;
    highp vec2 param_35 = vec2(1.0, -1.0);
    highp vec2 param_36 = pointDir;
    highp vec4 param_37 = d;
    highp vec4 param_38 = df;
    highp vec4 param_39 = dff;
    highp vec4 param_40 = b;
    highp vec4 param_41 = c;
    highp vec4 param_42 = f;
    highp vec4 param_43 = ff;
    highp vec4 param_44 = ub;
    highp vec4 param_45 = u;
    highp vec4 param_46 = uf;
    highp vec4 param_47 = uff;
    highp vec4 param_48 = uub;
    highp vec4 param_49 = uu;
    highp vec4 param_50 = uuf;
    highp vec4 _1735 = sliceDist(param_34, param_35, param_36, param_37, param_38, param_39, param_40, param_41, param_42, param_43, param_44, param_45, param_46, param_47, param_48, param_49, param_50);
    highp vec4 u_col = _1735;
    if (c_col.x >= 0.0)
    {
        col = c_col;
    }
    if (b_col.x >= 0.0)
    {
        col = b_col;
    }
    if (u_col.x >= 0.0)
    {
        col = u_col;
    }
    FragColor = col;
}

