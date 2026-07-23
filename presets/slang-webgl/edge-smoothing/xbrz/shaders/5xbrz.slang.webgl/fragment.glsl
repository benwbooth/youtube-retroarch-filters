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
in highp vec4 t1;
in highp vec4 t2;
in highp vec4 t3;
in highp vec4 t4;
in highp vec4 t5;
in highp vec4 t6;
in highp vec4 t7;
layout(location = 0) out highp vec4 FragColor;

highp float reduce(highp vec3 color)
{
    return dot(color, vec3(65536.0, 256.0, 1.0));
}

highp float DistYCbCr(highp vec3 pixA, highp vec3 pixB)
{
    highp vec3 diff = pixA - pixB;
    highp float Y = dot(diff, vec3(0.2626999914646148681640625, 0.677999973297119140625, 0.0593000017106533050537109375));
    highp float Cb = 0.53151905536651611328125 * (diff.z - Y);
    highp float Cr = 0.678149998188018798828125 * (diff.x - Y);
    return sqrt((((1.0 * Y) * (1.0 * Y)) + (Cb * Cb)) + (Cr * Cr));
}

bool IsBlendingNeeded(ivec4 blend)
{
    return any(notEqual(blend, ivec4(0)));
}

bool IsPixEqual(highp vec3 pixA, highp vec3 pixB)
{
    return DistYCbCr(pixA, pixB) < 0.117647059261798858642578125;
}

void main()
{
    highp vec2 f = fract(vTexCoord * params.SourceSize.xy);
    highp vec3 src[25];
    src[21] = texture(Source, t1.xw).xyz;
    src[22] = texture(Source, t1.yw).xyz;
    src[23] = texture(Source, t1.zw).xyz;
    src[6] = texture(Source, t2.xw).xyz;
    src[7] = texture(Source, t2.yw).xyz;
    src[8] = texture(Source, t2.zw).xyz;
    src[5] = texture(Source, t3.xw).xyz;
    src[0] = texture(Source, t3.yw).xyz;
    src[1] = texture(Source, t3.zw).xyz;
    src[4] = texture(Source, t4.xw).xyz;
    src[3] = texture(Source, t4.yw).xyz;
    src[2] = texture(Source, t4.zw).xyz;
    src[15] = texture(Source, t5.xw).xyz;
    src[14] = texture(Source, t5.yw).xyz;
    src[13] = texture(Source, t5.zw).xyz;
    src[19] = texture(Source, t6.xy).xyz;
    src[18] = texture(Source, t6.xz).xyz;
    src[17] = texture(Source, t6.xw).xyz;
    src[9] = texture(Source, t7.xy).xyz;
    src[10] = texture(Source, t7.xz).xyz;
    src[11] = texture(Source, t7.xw).xyz;
    highp float v[9];
    v[0] = reduce(src[0]);
    v[1] = reduce(src[1]);
    v[2] = reduce(src[2]);
    v[3] = reduce(src[3]);
    v[4] = reduce(src[4]);
    v[5] = reduce(src[5]);
    v[6] = reduce(src[6]);
    v[7] = reduce(src[7]);
    v[8] = reduce(src[8]);
    ivec4 blendResult = ivec4(0);
    bool _316 = v[0] == v[1];
    bool _324;
    if (_316)
    {
        _324 = v[3] == v[2];
    }
    else
    {
        _324 = _316;
    }
    bool _341;
    if (!_324)
    {
        bool _332 = v[0] == v[3];
        bool _340;
        if (_332)
        {
            _340 = v[1] == v[2];
        }
        else
        {
            _340 = _332;
        }
        _341 = _340;
    }
    else
    {
        _341 = _324;
    }
    if (_341 == false)
    {
        highp float dist_03_01 = (((DistYCbCr(src[4], src[0]) + DistYCbCr(src[0], src[8])) + DistYCbCr(src[14], src[2])) + DistYCbCr(src[2], src[10])) + (4.0 * DistYCbCr(src[3], src[1]));
        highp float dist_00_02 = (((DistYCbCr(src[5], src[3]) + DistYCbCr(src[3], src[13])) + DistYCbCr(src[7], src[1])) + DistYCbCr(src[1], src[11])) + (4.0 * DistYCbCr(src[0], src[2]));
        bool dominantGradient = (3.599999904632568359375 * dist_03_01) < dist_00_02;
        bool _418 = dist_03_01 < dist_00_02;
        bool _426;
        if (_418)
        {
            _426 = v[0] != v[1];
        }
        else
        {
            _426 = _418;
        }
        bool _434;
        if (_426)
        {
            _434 = v[0] != v[3];
        }
        else
        {
            _434 = _426;
        }
        int _436;
        if (_434)
        {
            _436 = dominantGradient ? 2 : 1;
        }
        else
        {
            _436 = 0;
        }
        blendResult.z = _436;
    }
    bool _448 = v[5] == v[0];
    bool _456;
    if (_448)
    {
        _456 = v[4] == v[3];
    }
    else
    {
        _456 = _448;
    }
    bool _473;
    if (!_456)
    {
        bool _464 = v[5] == v[4];
        bool _472;
        if (_464)
        {
            _472 = v[0] == v[3];
        }
        else
        {
            _472 = _464;
        }
        _473 = _472;
    }
    else
    {
        _473 = _456;
    }
    if (_473 == false)
    {
        highp float dist_04_00 = (((DistYCbCr(src[17], src[5]) + DistYCbCr(src[5], src[7])) + DistYCbCr(src[15], src[3])) + DistYCbCr(src[3], src[1])) + (4.0 * DistYCbCr(src[4], src[0]));
        highp float dist_05_03 = (((DistYCbCr(src[18], src[4]) + DistYCbCr(src[4], src[14])) + DistYCbCr(src[6], src[0])) + DistYCbCr(src[0], src[2])) + (4.0 * DistYCbCr(src[5], src[3]));
        bool dominantGradient_1 = (3.599999904632568359375 * dist_05_03) < dist_04_00;
        bool _546 = dist_04_00 > dist_05_03;
        bool _554;
        if (_546)
        {
            _554 = v[0] != v[5];
        }
        else
        {
            _554 = _546;
        }
        bool _562;
        if (_554)
        {
            _562 = v[0] != v[3];
        }
        else
        {
            _562 = _554;
        }
        int _563;
        if (_562)
        {
            _563 = dominantGradient_1 ? 2 : 1;
        }
        else
        {
            _563 = 0;
        }
        blendResult.w = _563;
    }
    bool _576 = v[7] == v[8];
    bool _584;
    if (_576)
    {
        _584 = v[0] == v[1];
    }
    else
    {
        _584 = _576;
    }
    bool _601;
    if (!_584)
    {
        bool _592 = v[7] == v[0];
        bool _600;
        if (_592)
        {
            _600 = v[8] == v[1];
        }
        else
        {
            _600 = _592;
        }
        _601 = _600;
    }
    else
    {
        _601 = _584;
    }
    if (_601 == false)
    {
        highp float dist_00_08 = (((DistYCbCr(src[5], src[7]) + DistYCbCr(src[7], src[23])) + DistYCbCr(src[3], src[1])) + DistYCbCr(src[1], src[9])) + (4.0 * DistYCbCr(src[0], src[8]));
        highp float dist_07_01 = (((DistYCbCr(src[6], src[0]) + DistYCbCr(src[0], src[2])) + DistYCbCr(src[22], src[8])) + DistYCbCr(src[8], src[10])) + (4.0 * DistYCbCr(src[7], src[1]));
        bool dominantGradient_2 = (3.599999904632568359375 * dist_07_01) < dist_00_08;
        bool _674 = dist_00_08 > dist_07_01;
        bool _682;
        if (_674)
        {
            _682 = v[0] != v[7];
        }
        else
        {
            _682 = _674;
        }
        bool _690;
        if (_682)
        {
            _690 = v[0] != v[1];
        }
        else
        {
            _690 = _682;
        }
        int _691;
        if (_690)
        {
            _691 = dominantGradient_2 ? 2 : 1;
        }
        else
        {
            _691 = 0;
        }
        blendResult.y = _691;
    }
    bool _704 = v[6] == v[7];
    bool _712;
    if (_704)
    {
        _712 = v[5] == v[0];
    }
    else
    {
        _712 = _704;
    }
    bool _729;
    if (!_712)
    {
        bool _720 = v[6] == v[5];
        bool _728;
        if (_720)
        {
            _728 = v[7] == v[0];
        }
        else
        {
            _728 = _720;
        }
        _729 = _728;
    }
    else
    {
        _729 = _712;
    }
    if (_729 == false)
    {
        highp float dist_05_07 = (((DistYCbCr(src[18], src[6]) + DistYCbCr(src[6], src[22])) + DistYCbCr(src[4], src[0])) + DistYCbCr(src[0], src[8])) + (4.0 * DistYCbCr(src[5], src[7]));
        highp float dist_06_00 = (((DistYCbCr(src[19], src[5]) + DistYCbCr(src[5], src[3])) + DistYCbCr(src[21], src[7])) + DistYCbCr(src[7], src[1])) + (4.0 * DistYCbCr(src[6], src[0]));
        bool dominantGradient_3 = (3.599999904632568359375 * dist_05_07) < dist_06_00;
        bool _802 = dist_05_07 < dist_06_00;
        bool _810;
        if (_802)
        {
            _810 = v[0] != v[5];
        }
        else
        {
            _810 = _802;
        }
        bool _818;
        if (_810)
        {
            _818 = v[0] != v[7];
        }
        else
        {
            _818 = _810;
        }
        int _819;
        if (_818)
        {
            _819 = dominantGradient_3 ? 2 : 1;
        }
        else
        {
            _819 = 0;
        }
        blendResult.x = _819;
    }
    highp vec3 dst[25];
    dst[0] = src[0];
    dst[1] = src[0];
    dst[2] = src[0];
    dst[3] = src[0];
    dst[4] = src[0];
    dst[5] = src[0];
    dst[6] = src[0];
    dst[7] = src[0];
    dst[8] = src[0];
    dst[9] = src[0];
    dst[10] = src[0];
    dst[11] = src[0];
    dst[12] = src[0];
    dst[13] = src[0];
    dst[14] = src[0];
    dst[15] = src[0];
    dst[16] = src[0];
    dst[17] = src[0];
    dst[18] = src[0];
    dst[19] = src[0];
    dst[20] = src[0];
    dst[21] = src[0];
    dst[22] = src[0];
    dst[23] = src[0];
    dst[24] = src[0];
    if (IsBlendingNeeded(blendResult) == true)
    {
        highp float dist_01_04 = DistYCbCr(src[1], src[4]);
        highp float dist_03_08 = DistYCbCr(src[3], src[8]);
        bool _930 = (2.2000000476837158203125 * dist_01_04) <= dist_03_08;
        bool _938;
        if (_930)
        {
            _938 = v[0] != v[4];
        }
        else
        {
            _938 = _930;
        }
        bool _946;
        if (_938)
        {
            _946 = v[5] != v[4];
        }
        else
        {
            _946 = _938;
        }
        bool haveShallowLine = _946;
        bool _951 = (2.2000000476837158203125 * dist_03_08) <= dist_01_04;
        bool _959;
        if (_951)
        {
            _959 = v[0] != v[8];
        }
        else
        {
            _959 = _951;
        }
        bool _967;
        if (_959)
        {
            _967 = v[7] != v[8];
        }
        else
        {
            _967 = _959;
        }
        bool haveSteepLine = _967;
        bool needBlend = blendResult.z != 0;
        bool _975 = blendResult.z >= 2;
        bool _1050;
        if (!_975)
        {
            bool _981 = blendResult.y != 0;
            bool _990;
            if (_981)
            {
                _990 = !IsPixEqual(src[0], src[4]);
            }
            else
            {
                _990 = _981;
            }
            bool _1006;
            if (!_990)
            {
                bool _996 = blendResult.w != 0;
                bool _1005;
                if (_996)
                {
                    _1005 = !IsPixEqual(src[0], src[8]);
                }
                else
                {
                    _1005 = _996;
                }
                _1006 = _1005;
            }
            else
            {
                _1006 = _990;
            }
            bool _1048;
            if (!_1006)
            {
                bool _1014 = IsPixEqual(src[4], src[3]);
                bool _1022;
                if (_1014)
                {
                    _1022 = IsPixEqual(src[3], src[2]);
                }
                else
                {
                    _1022 = _1014;
                }
                bool _1030;
                if (_1022)
                {
                    _1030 = IsPixEqual(src[2], src[1]);
                }
                else
                {
                    _1030 = _1022;
                }
                bool _1038;
                if (_1030)
                {
                    _1038 = IsPixEqual(src[1], src[8]);
                }
                else
                {
                    _1038 = _1030;
                }
                bool _1047;
                if (_1038)
                {
                    _1047 = IsPixEqual(src[0], src[2]) == false;
                }
                else
                {
                    _1047 = _1038;
                }
                _1048 = _1047;
            }
            else
            {
                _1048 = _1006;
            }
            _1050 = _1048 == false;
        }
        else
        {
            _1050 = _975;
        }
        bool doLineBlend = _1050;
        highp vec3 _1063;
        if (DistYCbCr(src[0], src[1]) <= DistYCbCr(src[0], src[3]))
        {
            _1063 = src[1];
        }
        else
        {
            _1063 = src[3];
        }
        highp vec3 blendPix = _1063;
        dst[1] = mix(dst[1], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        highp float _1092;
        if (needBlend && doLineBlend)
        {
            highp float _1096;
            if (haveShallowLine)
            {
                _1096 = haveSteepLine ? 0.666666686534881591796875 : 0.75;
            }
            else
            {
                _1096 = haveSteepLine ? 0.75 : 0.125;
            }
            _1092 = _1096;
        }
        else
        {
            _1092 = 0.0;
        }
        dst[2] = mix(dst[2], blendPix, vec3(_1092));
        dst[3] = mix(dst[3], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dst[9] = mix(dst[9], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.75 : 0.0));
        highp float _1143;
        if (needBlend && doLineBlend)
        {
            highp float _1147;
            if (haveSteepLine)
            {
                _1147 = 1.0;
            }
            else
            {
                _1147 = haveShallowLine ? 0.25 : 0.125;
            }
            _1143 = _1147;
        }
        else
        {
            _1143 = 0.0;
        }
        dst[10] = mix(dst[10], blendPix, vec3(_1143));
        highp float _1163;
        if (needBlend)
        {
            highp float _1167;
            if (doLineBlend)
            {
                _1167 = ((!haveShallowLine) && (!haveSteepLine)) ? 0.875 : 1.0;
            }
            else
            {
                _1167 = 0.23067496716976165771484375;
            }
            _1163 = _1167;
        }
        else
        {
            _1163 = 0.0;
        }
        dst[11] = mix(dst[11], blendPix, vec3(_1163));
        highp float _1189;
        if (needBlend)
        {
            _1189 = doLineBlend ? 1.0 : 0.863143384456634521484375;
        }
        else
        {
            _1189 = 0.0;
        }
        dst[12] = mix(dst[12], blendPix, vec3(_1189));
        highp float _1204;
        if (needBlend)
        {
            highp float _1208;
            if (doLineBlend)
            {
                _1208 = ((!haveShallowLine) && (!haveSteepLine)) ? 0.875 : 1.0;
            }
            else
            {
                _1208 = 0.23067496716976165771484375;
            }
            _1204 = _1208;
        }
        else
        {
            _1204 = 0.0;
        }
        dst[13] = mix(dst[13], blendPix, vec3(_1204));
        highp float _1230;
        if (needBlend && doLineBlend)
        {
            highp float _1234;
            if (haveShallowLine)
            {
                _1234 = 1.0;
            }
            else
            {
                _1234 = haveSteepLine ? 0.25 : 0.125;
            }
            _1230 = _1234;
        }
        else
        {
            _1230 = 0.0;
        }
        dst[14] = mix(dst[14], blendPix, vec3(_1230));
        dst[15] = mix(dst[15], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.75 : 0.0));
        dst[16] = mix(dst[16], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dst[24] = mix(dst[24], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        dist_01_04 = DistYCbCr(src[7], src[2]);
        dist_03_08 = DistYCbCr(src[1], src[6]);
        bool _1295 = (2.2000000476837158203125 * dist_01_04) <= dist_03_08;
        bool _1303;
        if (_1295)
        {
            _1303 = v[0] != v[2];
        }
        else
        {
            _1303 = _1295;
        }
        bool _1311;
        if (_1303)
        {
            _1311 = v[3] != v[2];
        }
        else
        {
            _1311 = _1303;
        }
        haveShallowLine = _1311;
        bool _1315 = (2.2000000476837158203125 * dist_03_08) <= dist_01_04;
        bool _1323;
        if (_1315)
        {
            _1323 = v[0] != v[6];
        }
        else
        {
            _1323 = _1315;
        }
        bool _1331;
        if (_1323)
        {
            _1331 = v[5] != v[6];
        }
        else
        {
            _1331 = _1323;
        }
        haveSteepLine = _1331;
        needBlend = blendResult.y != 0;
        bool _1337 = blendResult.y >= 2;
        bool _1412;
        if (!_1337)
        {
            bool _1343 = blendResult.x != 0;
            bool _1352;
            if (_1343)
            {
                _1352 = !IsPixEqual(src[0], src[2]);
            }
            else
            {
                _1352 = _1343;
            }
            bool _1368;
            if (!_1352)
            {
                bool _1358 = blendResult.z != 0;
                bool _1367;
                if (_1358)
                {
                    _1367 = !IsPixEqual(src[0], src[6]);
                }
                else
                {
                    _1367 = _1358;
                }
                _1368 = _1367;
            }
            else
            {
                _1368 = _1352;
            }
            bool _1410;
            if (!_1368)
            {
                bool _1376 = IsPixEqual(src[2], src[1]);
                bool _1384;
                if (_1376)
                {
                    _1384 = IsPixEqual(src[1], src[8]);
                }
                else
                {
                    _1384 = _1376;
                }
                bool _1392;
                if (_1384)
                {
                    _1392 = IsPixEqual(src[8], src[7]);
                }
                else
                {
                    _1392 = _1384;
                }
                bool _1400;
                if (_1392)
                {
                    _1400 = IsPixEqual(src[7], src[6]);
                }
                else
                {
                    _1400 = _1392;
                }
                bool _1409;
                if (_1400)
                {
                    _1409 = !IsPixEqual(src[0], src[8]);
                }
                else
                {
                    _1409 = _1400;
                }
                _1410 = _1409;
            }
            else
            {
                _1410 = _1368;
            }
            _1412 = !_1410;
        }
        else
        {
            _1412 = _1337;
        }
        doLineBlend = _1412;
        highp vec3 _1424;
        if (DistYCbCr(src[0], src[7]) <= DistYCbCr(src[0], src[1]))
        {
            _1424 = src[7];
        }
        else
        {
            _1424 = src[1];
        }
        blendPix = _1424;
        dst[7] = mix(dst[7], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        highp float _1451;
        if (needBlend && doLineBlend)
        {
            highp float _1455;
            if (haveShallowLine)
            {
                _1455 = haveSteepLine ? 0.666666686534881591796875 : 0.75;
            }
            else
            {
                _1455 = haveSteepLine ? 0.75 : 0.125;
            }
            _1451 = _1455;
        }
        else
        {
            _1451 = 0.0;
        }
        dst[8] = mix(dst[8], blendPix, vec3(_1451));
        dst[1] = mix(dst[1], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dst[21] = mix(dst[21], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.75 : 0.0));
        highp float _1499;
        if (needBlend && doLineBlend)
        {
            highp float _1503;
            if (haveSteepLine)
            {
                _1503 = 1.0;
            }
            else
            {
                _1503 = haveShallowLine ? 0.25 : 0.125;
            }
            _1499 = _1503;
        }
        else
        {
            _1499 = 0.0;
        }
        dst[22] = mix(dst[22], blendPix, vec3(_1499));
        highp float _1519;
        if (needBlend)
        {
            highp float _1523;
            if (doLineBlend)
            {
                _1523 = ((!haveShallowLine) && (!haveSteepLine)) ? 0.875 : 1.0;
            }
            else
            {
                _1523 = 0.23067496716976165771484375;
            }
            _1519 = _1523;
        }
        else
        {
            _1519 = 0.0;
        }
        dst[23] = mix(dst[23], blendPix, vec3(_1519));
        highp float _1543;
        if (needBlend)
        {
            _1543 = doLineBlend ? 1.0 : 0.863143384456634521484375;
        }
        else
        {
            _1543 = 0.0;
        }
        dst[24] = mix(dst[24], blendPix, vec3(_1543));
        highp float _1557;
        if (needBlend)
        {
            highp float _1561;
            if (doLineBlend)
            {
                _1561 = ((!haveShallowLine) && (!haveSteepLine)) ? 0.875 : 1.0;
            }
            else
            {
                _1561 = 0.23067496716976165771484375;
            }
            _1557 = _1561;
        }
        else
        {
            _1557 = 0.0;
        }
        dst[9] = mix(dst[9], blendPix, vec3(_1557));
        highp float _1583;
        if (needBlend && doLineBlend)
        {
            highp float _1587;
            if (haveShallowLine)
            {
                _1587 = 1.0;
            }
            else
            {
                _1587 = haveSteepLine ? 0.25 : 0.125;
            }
            _1583 = _1587;
        }
        else
        {
            _1583 = 0.0;
        }
        dst[10] = mix(dst[10], blendPix, vec3(_1583));
        dst[11] = mix(dst[11], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.75 : 0.0));
        dst[12] = mix(dst[12], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dst[20] = mix(dst[20], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        dist_01_04 = DistYCbCr(src[5], src[8]);
        dist_03_08 = DistYCbCr(src[7], src[4]);
        bool _1648 = (2.2000000476837158203125 * dist_01_04) <= dist_03_08;
        bool _1656;
        if (_1648)
        {
            _1656 = v[0] != v[8];
        }
        else
        {
            _1656 = _1648;
        }
        bool _1664;
        if (_1656)
        {
            _1664 = v[1] != v[8];
        }
        else
        {
            _1664 = _1656;
        }
        haveShallowLine = _1664;
        bool _1668 = (2.2000000476837158203125 * dist_03_08) <= dist_01_04;
        bool _1676;
        if (_1668)
        {
            _1676 = v[0] != v[4];
        }
        else
        {
            _1676 = _1668;
        }
        bool _1684;
        if (_1676)
        {
            _1684 = v[3] != v[4];
        }
        else
        {
            _1684 = _1676;
        }
        haveSteepLine = _1684;
        needBlend = blendResult.x != 0;
        bool _1690 = blendResult.x >= 2;
        bool _1765;
        if (!_1690)
        {
            bool _1696 = blendResult.w != 0;
            bool _1705;
            if (_1696)
            {
                _1705 = !IsPixEqual(src[0], src[8]);
            }
            else
            {
                _1705 = _1696;
            }
            bool _1721;
            if (!_1705)
            {
                bool _1711 = blendResult.y != 0;
                bool _1720;
                if (_1711)
                {
                    _1720 = !IsPixEqual(src[0], src[4]);
                }
                else
                {
                    _1720 = _1711;
                }
                _1721 = _1720;
            }
            else
            {
                _1721 = _1705;
            }
            bool _1763;
            if (!_1721)
            {
                bool _1729 = IsPixEqual(src[8], src[7]);
                bool _1737;
                if (_1729)
                {
                    _1737 = IsPixEqual(src[7], src[6]);
                }
                else
                {
                    _1737 = _1729;
                }
                bool _1745;
                if (_1737)
                {
                    _1745 = IsPixEqual(src[6], src[5]);
                }
                else
                {
                    _1745 = _1737;
                }
                bool _1753;
                if (_1745)
                {
                    _1753 = IsPixEqual(src[5], src[4]);
                }
                else
                {
                    _1753 = _1745;
                }
                bool _1762;
                if (_1753)
                {
                    _1762 = !IsPixEqual(src[0], src[6]);
                }
                else
                {
                    _1762 = _1753;
                }
                _1763 = _1762;
            }
            else
            {
                _1763 = _1721;
            }
            _1765 = !_1763;
        }
        else
        {
            _1765 = _1690;
        }
        doLineBlend = _1765;
        highp vec3 _1777;
        if (DistYCbCr(src[0], src[5]) <= DistYCbCr(src[0], src[7]))
        {
            _1777 = src[5];
        }
        else
        {
            _1777 = src[7];
        }
        blendPix = _1777;
        dst[5] = mix(dst[5], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        highp float _1804;
        if (needBlend && doLineBlend)
        {
            highp float _1808;
            if (haveShallowLine)
            {
                _1808 = haveSteepLine ? 0.666666686534881591796875 : 0.75;
            }
            else
            {
                _1808 = haveSteepLine ? 0.75 : 0.125;
            }
            _1804 = _1808;
        }
        else
        {
            _1804 = 0.0;
        }
        dst[6] = mix(dst[6], blendPix, vec3(_1804));
        dst[7] = mix(dst[7], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dst[17] = mix(dst[17], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.75 : 0.0));
        highp float _1852;
        if (needBlend && doLineBlend)
        {
            highp float _1856;
            if (haveSteepLine)
            {
                _1856 = 1.0;
            }
            else
            {
                _1856 = haveShallowLine ? 0.25 : 0.125;
            }
            _1852 = _1856;
        }
        else
        {
            _1852 = 0.0;
        }
        dst[18] = mix(dst[18], blendPix, vec3(_1852));
        highp float _1872;
        if (needBlend)
        {
            highp float _1876;
            if (doLineBlend)
            {
                _1876 = ((!haveShallowLine) && (!haveSteepLine)) ? 0.875 : 1.0;
            }
            else
            {
                _1876 = 0.23067496716976165771484375;
            }
            _1872 = _1876;
        }
        else
        {
            _1872 = 0.0;
        }
        dst[19] = mix(dst[19], blendPix, vec3(_1872));
        highp float _1896;
        if (needBlend)
        {
            _1896 = doLineBlend ? 1.0 : 0.863143384456634521484375;
        }
        else
        {
            _1896 = 0.0;
        }
        dst[20] = mix(dst[20], blendPix, vec3(_1896));
        highp float _1910;
        if (needBlend)
        {
            highp float _1914;
            if (doLineBlend)
            {
                _1914 = ((!haveShallowLine) && (!haveSteepLine)) ? 0.875 : 1.0;
            }
            else
            {
                _1914 = 0.23067496716976165771484375;
            }
            _1910 = _1914;
        }
        else
        {
            _1910 = 0.0;
        }
        dst[21] = mix(dst[21], blendPix, vec3(_1910));
        highp float _1936;
        if (needBlend && doLineBlend)
        {
            highp float _1940;
            if (haveShallowLine)
            {
                _1940 = 1.0;
            }
            else
            {
                _1940 = haveSteepLine ? 0.25 : 0.125;
            }
            _1936 = _1940;
        }
        else
        {
            _1936 = 0.0;
        }
        dst[22] = mix(dst[22], blendPix, vec3(_1936));
        dst[23] = mix(dst[23], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.75 : 0.0));
        dst[24] = mix(dst[24], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dst[16] = mix(dst[16], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        dist_01_04 = DistYCbCr(src[3], src[6]);
        dist_03_08 = DistYCbCr(src[5], src[2]);
        bool _2001 = (2.2000000476837158203125 * dist_01_04) <= dist_03_08;
        bool _2009;
        if (_2001)
        {
            _2009 = v[0] != v[6];
        }
        else
        {
            _2009 = _2001;
        }
        bool _2017;
        if (_2009)
        {
            _2017 = v[7] != v[6];
        }
        else
        {
            _2017 = _2009;
        }
        haveShallowLine = _2017;
        bool _2021 = (2.2000000476837158203125 * dist_03_08) <= dist_01_04;
        bool _2029;
        if (_2021)
        {
            _2029 = v[0] != v[2];
        }
        else
        {
            _2029 = _2021;
        }
        bool _2037;
        if (_2029)
        {
            _2037 = v[1] != v[2];
        }
        else
        {
            _2037 = _2029;
        }
        haveSteepLine = _2037;
        needBlend = blendResult.w != 0;
        bool _2043 = blendResult.w >= 2;
        bool _2118;
        if (!_2043)
        {
            bool _2049 = blendResult.z != 0;
            bool _2058;
            if (_2049)
            {
                _2058 = !IsPixEqual(src[0], src[6]);
            }
            else
            {
                _2058 = _2049;
            }
            bool _2074;
            if (!_2058)
            {
                bool _2064 = blendResult.x != 0;
                bool _2073;
                if (_2064)
                {
                    _2073 = !IsPixEqual(src[0], src[2]);
                }
                else
                {
                    _2073 = _2064;
                }
                _2074 = _2073;
            }
            else
            {
                _2074 = _2058;
            }
            bool _2116;
            if (!_2074)
            {
                bool _2082 = IsPixEqual(src[6], src[5]);
                bool _2090;
                if (_2082)
                {
                    _2090 = IsPixEqual(src[5], src[4]);
                }
                else
                {
                    _2090 = _2082;
                }
                bool _2098;
                if (_2090)
                {
                    _2098 = IsPixEqual(src[4], src[3]);
                }
                else
                {
                    _2098 = _2090;
                }
                bool _2106;
                if (_2098)
                {
                    _2106 = IsPixEqual(src[3], src[2]);
                }
                else
                {
                    _2106 = _2098;
                }
                bool _2115;
                if (_2106)
                {
                    _2115 = !IsPixEqual(src[0], src[4]);
                }
                else
                {
                    _2115 = _2106;
                }
                _2116 = _2115;
            }
            else
            {
                _2116 = _2074;
            }
            _2118 = !_2116;
        }
        else
        {
            _2118 = _2043;
        }
        doLineBlend = _2118;
        highp vec3 _2130;
        if (DistYCbCr(src[0], src[3]) <= DistYCbCr(src[0], src[5]))
        {
            _2130 = src[3];
        }
        else
        {
            _2130 = src[5];
        }
        blendPix = _2130;
        dst[3] = mix(dst[3], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        highp float _2157;
        if (needBlend && doLineBlend)
        {
            highp float _2161;
            if (haveShallowLine)
            {
                _2161 = haveSteepLine ? 0.666666686534881591796875 : 0.75;
            }
            else
            {
                _2161 = haveSteepLine ? 0.75 : 0.125;
            }
            _2157 = _2161;
        }
        else
        {
            _2157 = 0.0;
        }
        dst[4] = mix(dst[4], blendPix, vec3(_2157));
        dst[5] = mix(dst[5], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dst[13] = mix(dst[13], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.75 : 0.0));
        highp float _2205;
        if (needBlend && doLineBlend)
        {
            highp float _2209;
            if (haveSteepLine)
            {
                _2209 = 1.0;
            }
            else
            {
                _2209 = haveShallowLine ? 0.25 : 0.125;
            }
            _2205 = _2209;
        }
        else
        {
            _2205 = 0.0;
        }
        dst[14] = mix(dst[14], blendPix, vec3(_2205));
        highp float _2225;
        if (needBlend)
        {
            highp float _2229;
            if (doLineBlend)
            {
                _2229 = ((!haveShallowLine) && (!haveSteepLine)) ? 0.875 : 1.0;
            }
            else
            {
                _2229 = 0.23067496716976165771484375;
            }
            _2225 = _2229;
        }
        else
        {
            _2225 = 0.0;
        }
        dst[15] = mix(dst[15], blendPix, vec3(_2225));
        highp float _2249;
        if (needBlend)
        {
            _2249 = doLineBlend ? 1.0 : 0.863143384456634521484375;
        }
        else
        {
            _2249 = 0.0;
        }
        dst[16] = mix(dst[16], blendPix, vec3(_2249));
        highp float _2263;
        if (needBlend)
        {
            highp float _2267;
            if (doLineBlend)
            {
                _2267 = ((!haveShallowLine) && (!haveSteepLine)) ? 0.875 : 1.0;
            }
            else
            {
                _2267 = 0.23067496716976165771484375;
            }
            _2263 = _2267;
        }
        else
        {
            _2263 = 0.0;
        }
        dst[17] = mix(dst[17], blendPix, vec3(_2263));
        highp float _2289;
        if (needBlend && doLineBlend)
        {
            highp float _2293;
            if (haveShallowLine)
            {
                _2293 = 1.0;
            }
            else
            {
                _2293 = haveSteepLine ? 0.25 : 0.125;
            }
            _2289 = _2293;
        }
        else
        {
            _2289 = 0.0;
        }
        dst[18] = mix(dst[18], blendPix, vec3(_2289));
        dst[19] = mix(dst[19], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.75 : 0.0));
        dst[20] = mix(dst[20], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dst[12] = mix(dst[12], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
    }
    highp vec3 _2510 = mix(mix(mix(dst[19], mix(mix(dst[6], dst[7], vec3(step(0.4000000059604644775390625, f.x))), mix(dst[8], dst[9], vec3(step(0.800000011920928955078125, f.x))), vec3(step(0.60000002384185791015625, f.x))), vec3(step(0.20000000298023223876953125, f.x))), mix(dst[18], mix(mix(dst[5], dst[0], vec3(step(0.4000000059604644775390625, f.x))), mix(dst[1], dst[10], vec3(step(0.800000011920928955078125, f.x))), vec3(step(0.60000002384185791015625, f.x))), vec3(step(0.20000000298023223876953125, f.x))), vec3(step(0.4000000059604644775390625, f.y))), mix(mix(dst[17], mix(mix(dst[4], dst[3], vec3(step(0.4000000059604644775390625, f.x))), mix(dst[2], dst[11], vec3(step(0.800000011920928955078125, f.x))), vec3(step(0.60000002384185791015625, f.x))), vec3(step(0.20000000298023223876953125, f.x))), mix(dst[16], mix(mix(dst[15], dst[14], vec3(step(0.4000000059604644775390625, f.x))), mix(dst[13], dst[12], vec3(step(0.800000011920928955078125, f.x))), vec3(step(0.60000002384185791015625, f.x))), vec3(step(0.20000000298023223876953125, f.x))), vec3(step(0.800000011920928955078125, f.y))), vec3(step(0.60000002384185791015625, f.y)));
    highp vec3 res = mix(mix(dst[20], mix(mix(dst[21], dst[22], vec3(step(0.4000000059604644775390625, f.x))), mix(dst[23], dst[24], vec3(step(0.800000011920928955078125, f.x))), vec3(step(0.60000002384185791015625, f.x))), vec3(step(0.20000000298023223876953125, f.x))), _2510, vec3(step(0.20000000298023223876953125, f.y)));
    FragColor = vec4(res, 1.0);
}

