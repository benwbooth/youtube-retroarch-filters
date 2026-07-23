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
    highp float ce_mode;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 v_px;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 size;
in highp vec2 vTexCoord;
highp float lineWidth;
highp float similarThreshold;
bool mode;
highp vec3 highestColor;

highp float cd(highp vec4 col1, highp vec4 col2)
{
    return distance(col1, col2);
}

bool similar(highp vec4 col1, highp vec4 col2)
{
    bool _97 = col1.w == 0.0;
    bool _103;
    if (_97)
    {
        _103 = col2.w == 0.0;
    }
    else
    {
        _103 = _97;
    }
    bool _112;
    if (!_103)
    {
        _112 = distance(col1, col2) <= similarThreshold;
    }
    else
    {
        _112 = _103;
    }
    return _112;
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
    bool _134 = similar(param, param_1);
    bool _142;
    if (_134)
    {
        highp vec4 param_2 = col2;
        highp vec4 param_3 = col3;
        _142 = similar(param_2, param_3);
    }
    else
    {
        _142 = _134;
    }
    bool _150;
    if (_142)
    {
        highp vec4 param_4 = col3;
        highp vec4 param_5 = col4;
        _150 = similar(param_4, param_5);
    }
    else
    {
        _150 = _142;
    }
    return _150;
}

bool similar3(highp vec4 col1, highp vec4 col2, highp vec4 col3)
{
    highp vec4 param = col1;
    highp vec4 param_1 = col2;
    bool _119 = similar(param, param_1);
    bool _127;
    if (_119)
    {
        highp vec4 param_2 = col2;
        highp vec4 param_3 = col3;
        _127 = similar(param_2, param_3);
    }
    else
    {
        _127 = _119;
    }
    return _127;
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
    bool _307 = distAgainst < distTowards;
    bool _325;
    if (!_307)
    {
        bool _315 = distAgainst < (distTowards + 0.001000000047497451305389404296875);
        bool _324;
        if (_315)
        {
            highp vec4 param_20 = c;
            highp vec4 param_21 = f;
            _324 = !higher(param_20, param_21);
        }
        else
        {
            _324 = _315;
        }
        _325 = _324;
    }
    else
    {
        _325 = _307;
    }
    bool shouldSlice = _325;
    highp vec4 param_22 = f;
    highp vec4 param_23 = d;
    highp vec4 param_24 = b;
    highp vec4 param_25 = u;
    bool _334 = similar4(param_22, param_23, param_24, param_25);
    bool _344;
    if (_334)
    {
        highp vec4 param_26 = uf;
        highp vec4 param_27 = df;
        highp vec4 param_28 = db;
        _344 = similar3(param_26, param_27, param_28);
    }
    else
    {
        _344 = _334;
    }
    bool _353;
    if (_344)
    {
        highp vec4 param_29 = c;
        highp vec4 param_30 = f;
        _353 = !similar(param_29, param_30);
    }
    else
    {
        _353 = _344;
    }
    if (_353)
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
    bool _372 = similar3(param_31, param_32, param_33);
    bool _383;
    if (_372)
    {
        highp vec4 param_34 = f;
        highp vec4 param_35 = d;
        highp vec4 param_36 = b;
        _383 = !similar3(param_34, param_35, param_36);
    }
    else
    {
        _383 = _372;
    }
    bool _392;
    if (_383)
    {
        highp vec4 param_37 = uf;
        highp vec4 param_38 = db;
        _392 = !similar(param_37, param_38);
    }
    else
    {
        _392 = _383;
    }
    if (_392)
    {
        highp vec4 param_39 = c;
        highp vec4 param_40 = df;
        bool _399 = similar(param_39, param_40);
        bool _407;
        if (_399)
        {
            highp vec4 param_41 = c;
            highp vec4 param_42 = f;
            _407 = higher(param_41, param_42);
        }
        else
        {
            _407 = _399;
        }
        if (_407)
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
            bool _423 = similar(param_45, param_46);
            bool _432;
            if (_423)
            {
                highp vec4 param_47 = c;
                highp vec4 param_48 = df;
                _432 = !similar(param_47, param_48);
            }
            else
            {
                _432 = _423;
            }
            bool _441;
            if (_432)
            {
                highp vec4 param_49 = c;
                highp vec4 param_50 = u;
                _441 = !higher(param_49, param_50);
            }
            else
            {
                _441 = _432;
            }
            if (_441)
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
        bool _488 = !flip;
        bool _496;
        if (_488)
        {
            highp vec4 param_59 = c;
            highp vec4 param_60 = uf;
            _496 = similar(param_59, param_60);
        }
        else
        {
            _496 = _488;
        }
        bool _527;
        if (_496)
        {
            highp vec4 param_61 = c;
            highp vec4 param_62 = uf;
            highp vec4 param_63 = uff;
            bool _505 = similar3(param_61, param_62, param_63);
            bool _516;
            if (_505)
            {
                highp vec4 param_64 = c;
                highp vec4 param_65 = uf;
                highp vec4 param_66 = ff;
                _516 = !similar3(param_64, param_65, param_66);
            }
            else
            {
                _516 = _505;
            }
            bool _525;
            if (_516)
            {
                highp vec4 param_67 = d;
                highp vec4 param_68 = uff;
                _525 = !similar(param_67, param_68);
            }
            else
            {
                _525 = _516;
            }
            _527 = !_525;
        }
        else
        {
            _527 = _496;
        }
        if (_527)
        {
            highp vec2 param_69 = point;
            highp vec2 param_70 = center + (vec2(2.0, -1.0) * pointDir);
            highp vec2 param_71 = center + (vec2(-0.0, 1.0) * pointDir);
            highp vec2 param_72 = pointDir;
            highp float dist2 = distToLine(param_69, param_70, param_71, param_72);
            dist = min(dist, dist2);
        }
        dist -= (_lineWidth / 2.0);
        highp vec4 _559;
        if (dist <= 0.0)
        {
            highp vec4 param_73 = c;
            highp vec4 param_74 = f;
            highp vec4 param_75 = c;
            highp vec4 param_76 = d;
            bvec4 _576 = bvec4(cd(param_73, param_74) <= cd(param_75, param_76));
            _559 = vec4(_576.x ? f.x : d.x, _576.y ? f.y : d.y, _576.z ? f.z : d.z, _576.w ? f.w : d.w);
        }
        else
        {
            _559 = vec4(-1.0);
        }
        return _559;
    }
    else
    {
        highp vec4 param_77 = uf;
        highp vec4 param_78 = f;
        highp vec4 param_79 = d;
        bool _588 = similar3(param_77, param_78, param_79);
        bool _599;
        if (_588)
        {
            highp vec4 param_80 = u;
            highp vec4 param_81 = f;
            highp vec4 param_82 = d;
            _599 = !similar3(param_80, param_81, param_82);
        }
        else
        {
            _599 = _588;
        }
        bool _608;
        if (_599)
        {
            highp vec4 param_83 = uf;
            highp vec4 param_84 = db;
            _608 = !similar(param_83, param_84);
        }
        else
        {
            _608 = _599;
        }
        if (_608)
        {
            highp vec4 param_85 = c;
            highp vec4 param_86 = df;
            bool _615 = similar(param_85, param_86);
            bool _623;
            if (_615)
            {
                highp vec4 param_87 = c;
                highp vec4 param_88 = d;
                _623 = higher(param_87, param_88);
            }
            else
            {
                _623 = _615;
            }
            if (_623)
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
                bool _638 = similar(param_91, param_92);
                bool _647;
                if (_638)
                {
                    highp vec4 param_93 = c;
                    highp vec4 param_94 = df;
                    _647 = !similar(param_93, param_94);
                }
                else
                {
                    _647 = _638;
                }
                bool _656;
                if (_647)
                {
                    highp vec4 param_95 = c;
                    highp vec4 param_96 = d;
                    _656 = !higher(param_95, param_96);
                }
                else
                {
                    _656 = _647;
                }
                if (_656)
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
            bool _701 = !flip;
            bool _709;
            if (_701)
            {
                highp vec4 param_105 = c;
                highp vec4 param_106 = db;
                _709 = similar(param_105, param_106);
            }
            else
            {
                _709 = _701;
            }
            bool _740;
            if (_709)
            {
                highp vec4 param_107 = c;
                highp vec4 param_108 = db;
                highp vec4 param_109 = ddb;
                bool _718 = similar3(param_107, param_108, param_109);
                bool _729;
                if (_718)
                {
                    highp vec4 param_110 = c;
                    highp vec4 param_111 = db;
                    highp vec4 param_112 = dd;
                    _729 = !similar3(param_110, param_111, param_112);
                }
                else
                {
                    _729 = _718;
                }
                bool _738;
                if (_729)
                {
                    highp vec4 param_113 = f;
                    highp vec4 param_114 = ddb;
                    _738 = !similar(param_113, param_114);
                }
                else
                {
                    _738 = _729;
                }
                _740 = !_738;
            }
            else
            {
                _740 = _709;
            }
            if (_740)
            {
                highp vec2 param_115 = point;
                highp vec2 param_116 = center + (vec2(1.0, 0.0) * pointDir);
                highp vec2 param_117 = center + (vec2(-1.0, 2.0) * pointDir);
                highp vec2 param_118 = pointDir;
                highp float dist2_1 = distToLine(param_115, param_116, param_117, param_118);
                dist = min(dist, dist2_1);
            }
            dist -= (_lineWidth / 2.0);
            highp vec4 _770;
            if (dist <= 0.0)
            {
                highp vec4 param_119 = c;
                highp vec4 param_120 = f;
                highp vec4 param_121 = c;
                highp vec4 param_122 = d;
                bvec4 _786 = bvec4(cd(param_119, param_120) <= cd(param_121, param_122));
                _770 = vec4(_786.x ? f.x : d.x, _786.y ? f.y : d.y, _786.z ? f.z : d.z, _786.w ? f.w : d.w);
            }
            else
            {
                _770 = vec4(-1.0);
            }
            return _770;
        }
        else
        {
            highp vec4 param_123 = f;
            highp vec4 param_124 = d;
            if (similar(param_123, param_124))
            {
                highp vec4 param_125 = c;
                highp vec4 param_126 = df;
                bool _803 = similar(param_125, param_126);
                bool _811;
                if (_803)
                {
                    highp vec4 param_127 = c;
                    highp vec4 param_128 = f;
                    _811 = higher(param_127, param_128);
                }
                else
                {
                    _811 = _803;
                }
                if (_811)
                {
                    highp vec4 param_129 = c;
                    highp vec4 param_130 = dd;
                    bool _819 = !similar(param_129, param_130);
                    bool _828;
                    if (_819)
                    {
                        highp vec4 param_131 = c;
                        highp vec4 param_132 = ff;
                        _828 = !similar(param_131, param_132);
                    }
                    else
                    {
                        _828 = _819;
                    }
                    if (_828)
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
                    bool _844 = !similar(param_135, param_136);
                    bool _856;
                    if (_844)
                    {
                        highp vec4 param_137 = b;
                        highp vec4 param_138 = f;
                        highp vec4 param_139 = d;
                        highp vec4 param_140 = u;
                        _856 = similar4(param_137, param_138, param_139, param_140);
                    }
                    else
                    {
                        _856 = _844;
                    }
                    if (_856)
                    {
                        flip = true;
                    }
                }
                highp vec4 param_141 = f;
                highp vec4 param_142 = db;
                bool _863 = similar(param_141, param_142);
                bool _873;
                if (_863)
                {
                    highp vec4 param_143 = u;
                    highp vec4 param_144 = f;
                    highp vec4 param_145 = df;
                    _873 = similar3(param_143, param_144, param_145);
                }
                else
                {
                    _873 = _863;
                }
                bool _892;
                if (!_873)
                {
                    highp vec4 param_146 = uf;
                    highp vec4 param_147 = d;
                    bool _881 = similar(param_146, param_147);
                    bool _891;
                    if (_881)
                    {
                        highp vec4 param_148 = b;
                        highp vec4 param_149 = d;
                        highp vec4 param_150 = df;
                        _891 = similar3(param_148, param_149, param_150);
                    }
                    else
                    {
                        _891 = _881;
                    }
                    _892 = _891;
                }
                else
                {
                    _892 = _873;
                }
                bool _901;
                if (_892)
                {
                    highp vec4 param_151 = c;
                    highp vec4 param_152 = df;
                    _901 = !similar(param_151, param_152);
                }
                else
                {
                    _901 = _892;
                }
                if (_901)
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
                bool _945 = !flip;
                bool _955;
                if (_945)
                {
                    highp vec4 param_161 = c;
                    highp vec4 param_162 = uf;
                    highp vec4 param_163 = uff;
                    _955 = similar3(param_161, param_162, param_163);
                }
                else
                {
                    _955 = _945;
                }
                bool _966;
                if (_955)
                {
                    highp vec4 param_164 = c;
                    highp vec4 param_165 = uf;
                    highp vec4 param_166 = ff;
                    _966 = !similar3(param_164, param_165, param_166);
                }
                else
                {
                    _966 = _955;
                }
                bool _975;
                if (_966)
                {
                    highp vec4 param_167 = d;
                    highp vec4 param_168 = uff;
                    _975 = !similar(param_167, param_168);
                }
                else
                {
                    _975 = _966;
                }
                if (_975)
                {
                    highp vec2 param_169 = point;
                    highp vec2 param_170 = center + (vec2(1.5, 0.0) * pointDir);
                    highp vec2 param_171 = center + (vec2(-0.5, 1.0) * pointDir);
                    highp vec2 param_172 = pointDir;
                    highp float dist2_2 = distToLine(param_169, param_170, param_171, param_172);
                    dist = max(dist, dist2_2);
                }
                bool _998 = !flip;
                bool _1008;
                if (_998)
                {
                    highp vec4 param_173 = ddb;
                    highp vec4 param_174 = db;
                    highp vec4 param_175 = c;
                    _1008 = similar3(param_173, param_174, param_175);
                }
                else
                {
                    _1008 = _998;
                }
                bool _1019;
                if (_1008)
                {
                    highp vec4 param_176 = dd;
                    highp vec4 param_177 = db;
                    highp vec4 param_178 = c;
                    _1019 = !similar3(param_176, param_177, param_178);
                }
                else
                {
                    _1019 = _1008;
                }
                bool _1028;
                if (_1019)
                {
                    highp vec4 param_179 = ddb;
                    highp vec4 param_180 = f;
                    _1028 = !similar(param_179, param_180);
                }
                else
                {
                    _1028 = _1019;
                }
                if (_1028)
                {
                    highp vec2 param_181 = point;
                    highp vec2 param_182 = center + (vec2(1.0, -0.5) * pointDir);
                    highp vec2 param_183 = center + (vec2(0.0, 1.5) * pointDir);
                    highp vec2 param_184 = pointDir;
                    highp float dist2_3 = distToLine(param_181, param_182, param_183, param_184);
                    dist = max(dist, dist2_3);
                }
                dist -= (_lineWidth / 2.0);
                highp vec4 _1056;
                if (dist <= 0.0)
                {
                    highp vec4 param_185 = c;
                    highp vec4 param_186 = f;
                    highp vec4 param_187 = c;
                    highp vec4 param_188 = d;
                    bvec4 _1072 = bvec4(cd(param_185, param_186) <= cd(param_187, param_188));
                    _1056 = vec4(_1072.x ? f.x : d.x, _1072.y ? f.y : d.y, _1072.z ? f.z : d.z, _1072.w ? f.w : d.w);
                }
                else
                {
                    _1056 = vec4(-1.0);
                }
                return _1056;
            }
            else
            {
                highp vec4 param_189 = ff;
                highp vec4 param_190 = df;
                highp vec4 param_191 = d;
                bool _1084 = similar3(param_189, param_190, param_191);
                bool _1095;
                if (_1084)
                {
                    highp vec4 param_192 = ff;
                    highp vec4 param_193 = df;
                    highp vec4 param_194 = c;
                    _1095 = !similar3(param_192, param_193, param_194);
                }
                else
                {
                    _1095 = _1084;
                }
                bool _1104;
                if (_1095)
                {
                    highp vec4 param_195 = uff;
                    highp vec4 param_196 = d;
                    _1104 = !similar(param_195, param_196);
                }
                else
                {
                    _1104 = _1095;
                }
                if (_1104)
                {
                    highp vec4 param_197 = f;
                    highp vec4 param_198 = dff;
                    bool _1111 = similar(param_197, param_198);
                    bool _1119;
                    if (_1111)
                    {
                        highp vec4 param_199 = f;
                        highp vec4 param_200 = ff;
                        _1119 = higher(param_199, param_200);
                    }
                    else
                    {
                        _1119 = _1111;
                    }
                    if (_1119)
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
                        bool _1134 = similar(param_203, param_204);
                        bool _1143;
                        if (_1134)
                        {
                            highp vec4 param_205 = f;
                            highp vec4 param_206 = dff;
                            _1143 = !similar(param_205, param_206);
                        }
                        else
                        {
                            _1143 = _1134;
                        }
                        bool _1152;
                        if (_1143)
                        {
                            highp vec4 param_207 = f;
                            highp vec4 param_208 = uf;
                            _1152 = !higher(param_207, param_208);
                        }
                        else
                        {
                            _1152 = _1143;
                        }
                        if (_1152)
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
                    highp vec4 _1203;
                    if (dist <= 0.0)
                    {
                        highp vec4 param_217 = f;
                        highp vec4 param_218 = ff;
                        highp vec4 param_219 = f;
                        highp vec4 param_220 = df;
                        bvec4 _1219 = bvec4(cd(param_217, param_218) <= cd(param_219, param_220));
                        _1203 = vec4(_1219.x ? ff.x : df.x, _1219.y ? ff.y : df.y, _1219.z ? ff.z : df.z, _1219.w ? ff.w : df.w);
                    }
                    else
                    {
                        _1203 = vec4(-1.0);
                    }
                    return _1203;
                }
                else
                {
                    highp vec4 param_221 = f;
                    highp vec4 param_222 = df;
                    highp vec4 param_223 = dd;
                    bool _1231 = similar3(param_221, param_222, param_223);
                    bool _1242;
                    if (_1231)
                    {
                        highp vec4 param_224 = c;
                        highp vec4 param_225 = df;
                        highp vec4 param_226 = dd;
                        _1242 = !similar3(param_224, param_225, param_226);
                    }
                    else
                    {
                        _1242 = _1231;
                    }
                    bool _1251;
                    if (_1242)
                    {
                        highp vec4 param_227 = f;
                        highp vec4 param_228 = ddb;
                        _1251 = !similar(param_227, param_228);
                    }
                    else
                    {
                        _1251 = _1242;
                    }
                    if (_1251)
                    {
                        highp vec4 param_229 = d;
                        highp vec4 param_230 = ddf;
                        bool _1258 = similar(param_229, param_230);
                        bool _1266;
                        if (_1258)
                        {
                            highp vec4 param_231 = d;
                            highp vec4 param_232 = dd;
                            _1266 = higher(param_231, param_232);
                        }
                        else
                        {
                            _1266 = _1258;
                        }
                        if (_1266)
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
                            bool _1281 = similar(param_235, param_236);
                            bool _1290;
                            if (_1281)
                            {
                                highp vec4 param_237 = d;
                                highp vec4 param_238 = ddf;
                                _1290 = !similar(param_237, param_238);
                            }
                            else
                            {
                                _1290 = _1281;
                            }
                            bool _1299;
                            if (_1290)
                            {
                                highp vec4 param_239 = d;
                                highp vec4 param_240 = dd;
                                _1299 = !higher(param_239, param_240);
                            }
                            else
                            {
                                _1299 = _1290;
                            }
                            if (_1299)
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
                        highp vec4 _1349;
                        if (dist <= 0.0)
                        {
                            highp vec4 param_249 = d;
                            highp vec4 param_250 = df;
                            highp vec4 param_251 = d;
                            highp vec4 param_252 = dd;
                            bvec4 _1365 = bvec4(cd(param_249, param_250) <= cd(param_251, param_252));
                            _1349 = vec4(_1365.x ? df.x : dd.x, _1365.y ? df.y : dd.y, _1365.z ? df.z : dd.z, _1365.w ? df.w : dd.w);
                        }
                        else
                        {
                            _1349 = vec4(-1.0);
                        }
                        return _1349;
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
    highp vec4 _1649 = sliceDist(param, param_1, param_2, param_3, param_4, param_5, param_6, param_7, param_8, param_9, param_10, param_11, param_12, param_13, param_14, param_15, param_16);
    highp vec4 c_col = _1649;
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
    highp vec4 _1684 = sliceDist(param_17, param_18, param_19, param_20, param_21, param_22, param_23, param_24, param_25, param_26, param_27, param_28, param_29, param_30, param_31, param_32, param_33);
    highp vec4 b_col = _1684;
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
    highp vec4 _1719 = sliceDist(param_34, param_35, param_36, param_37, param_38, param_39, param_40, param_41, param_42, param_43, param_44, param_45, param_46, param_47, param_48, param_49, param_50);
    highp vec4 u_col = _1719;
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

