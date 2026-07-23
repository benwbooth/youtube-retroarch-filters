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
    highp vec3 dst[36];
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
    dst[25] = src[0];
    dst[26] = src[0];
    dst[27] = src[0];
    dst[28] = src[0];
    dst[29] = src[0];
    dst[30] = src[0];
    dst[31] = src[0];
    dst[32] = src[0];
    dst[33] = src[0];
    dst[34] = src[0];
    dst[35] = src[0];
    if (IsBlendingNeeded(blendResult) == true)
    {
        highp float dist_01_04 = DistYCbCr(src[1], src[4]);
        highp float dist_03_08 = DistYCbCr(src[3], src[8]);
        bool _977 = (2.2000000476837158203125 * dist_01_04) <= dist_03_08;
        bool _985;
        if (_977)
        {
            _985 = v[0] != v[4];
        }
        else
        {
            _985 = _977;
        }
        bool _993;
        if (_985)
        {
            _993 = v[5] != v[4];
        }
        else
        {
            _993 = _985;
        }
        bool haveShallowLine = _993;
        bool _998 = (2.2000000476837158203125 * dist_03_08) <= dist_01_04;
        bool _1006;
        if (_998)
        {
            _1006 = v[0] != v[8];
        }
        else
        {
            _1006 = _998;
        }
        bool _1014;
        if (_1006)
        {
            _1014 = v[7] != v[8];
        }
        else
        {
            _1014 = _1006;
        }
        bool haveSteepLine = _1014;
        bool needBlend = blendResult.z != 0;
        bool _1022 = blendResult.z >= 2;
        bool _1097;
        if (!_1022)
        {
            bool _1028 = blendResult.y != 0;
            bool _1037;
            if (_1028)
            {
                _1037 = !IsPixEqual(src[0], src[4]);
            }
            else
            {
                _1037 = _1028;
            }
            bool _1053;
            if (!_1037)
            {
                bool _1043 = blendResult.w != 0;
                bool _1052;
                if (_1043)
                {
                    _1052 = !IsPixEqual(src[0], src[8]);
                }
                else
                {
                    _1052 = _1043;
                }
                _1053 = _1052;
            }
            else
            {
                _1053 = _1037;
            }
            bool _1095;
            if (!_1053)
            {
                bool _1061 = IsPixEqual(src[4], src[3]);
                bool _1069;
                if (_1061)
                {
                    _1069 = IsPixEqual(src[3], src[2]);
                }
                else
                {
                    _1069 = _1061;
                }
                bool _1077;
                if (_1069)
                {
                    _1077 = IsPixEqual(src[2], src[1]);
                }
                else
                {
                    _1077 = _1069;
                }
                bool _1085;
                if (_1077)
                {
                    _1085 = IsPixEqual(src[1], src[8]);
                }
                else
                {
                    _1085 = _1077;
                }
                bool _1094;
                if (_1085)
                {
                    _1094 = IsPixEqual(src[0], src[2]) == false;
                }
                else
                {
                    _1094 = _1085;
                }
                _1095 = _1094;
            }
            else
            {
                _1095 = _1053;
            }
            _1097 = _1095 == false;
        }
        else
        {
            _1097 = _1022;
        }
        bool doLineBlend = _1097;
        highp vec3 _1110;
        if (DistYCbCr(src[0], src[1]) <= DistYCbCr(src[0], src[3]))
        {
            _1110 = src[1];
        }
        else
        {
            _1110 = src[3];
        }
        highp vec3 blendPix = _1110;
        dst[10] = mix(dst[10], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        highp float _1139;
        if (needBlend && doLineBlend)
        {
            highp float _1143;
            if (haveSteepLine)
            {
                _1143 = 0.75;
            }
            else
            {
                _1143 = haveShallowLine ? 0.25 : 0.0;
            }
            _1139 = _1143;
        }
        else
        {
            _1139 = 0.0;
        }
        dst[11] = mix(dst[11], blendPix, vec3(_1139));
        highp float _1162;
        if (needBlend && doLineBlend)
        {
            _1162 = ((!haveShallowLine) && (!haveSteepLine)) ? 0.5 : 1.0;
        }
        else
        {
            _1162 = 0.0;
        }
        dst[12] = mix(dst[12], blendPix, vec3(_1162));
        highp float _1183;
        if (needBlend && doLineBlend)
        {
            highp float _1187;
            if (haveShallowLine)
            {
                _1187 = 0.75;
            }
            else
            {
                _1187 = haveSteepLine ? 0.25 : 0.0;
            }
            _1183 = _1187;
        }
        else
        {
            _1183 = 0.0;
        }
        dst[13] = mix(dst[13], blendPix, vec3(_1183));
        dst[14] = mix(dst[14], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dst[25] = mix(dst[25], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        dst[26] = mix(dst[26], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.75 : 0.0));
        dst[27] = mix(dst[27], blendPix, vec3(float((needBlend && doLineBlend) && haveSteepLine)));
        highp float _1251;
        if (needBlend)
        {
            highp float _1255;
            if (doLineBlend)
            {
                highp float _1259;
                if (haveSteepLine)
                {
                    _1259 = 1.0;
                }
                else
                {
                    _1259 = haveShallowLine ? 0.75 : 0.5;
                }
                _1255 = _1259;
            }
            else
            {
                _1255 = 0.0565203465521335601806640625;
            }
            _1251 = _1255;
        }
        else
        {
            _1251 = 0.0;
        }
        dst[28] = mix(dst[28], blendPix, vec3(_1251));
        highp float _1278;
        if (needBlend)
        {
            _1278 = doLineBlend ? 1.0 : 0.423637211322784423828125;
        }
        else
        {
            _1278 = 0.0;
        }
        dst[29] = mix(dst[29], blendPix, vec3(_1278));
        highp float _1293;
        if (needBlend)
        {
            _1293 = doLineBlend ? 1.0 : 0.97110140323638916015625;
        }
        else
        {
            _1293 = 0.0;
        }
        dst[30] = mix(dst[30], blendPix, vec3(_1293));
        highp float _1308;
        if (needBlend)
        {
            _1308 = doLineBlend ? 1.0 : 0.423637211322784423828125;
        }
        else
        {
            _1308 = 0.0;
        }
        dst[31] = mix(dst[31], blendPix, vec3(_1308));
        highp float _1322;
        if (needBlend)
        {
            highp float _1326;
            if (doLineBlend)
            {
                highp float _1330;
                if (haveShallowLine)
                {
                    _1330 = 1.0;
                }
                else
                {
                    _1330 = haveSteepLine ? 0.75 : 0.5;
                }
                _1326 = _1330;
            }
            else
            {
                _1326 = 0.0565203465521335601806640625;
            }
            _1322 = _1326;
        }
        else
        {
            _1322 = 0.0;
        }
        dst[32] = mix(dst[32], blendPix, vec3(_1322));
        dst[33] = mix(dst[33], blendPix, vec3(float((needBlend && doLineBlend) && haveShallowLine)));
        dst[34] = mix(dst[34], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.75 : 0.0));
        dst[35] = mix(dst[35], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dist_01_04 = DistYCbCr(src[7], src[2]);
        dist_03_08 = DistYCbCr(src[1], src[6]);
        bool _1393 = (2.2000000476837158203125 * dist_01_04) <= dist_03_08;
        bool _1401;
        if (_1393)
        {
            _1401 = v[0] != v[2];
        }
        else
        {
            _1401 = _1393;
        }
        bool _1409;
        if (_1401)
        {
            _1409 = v[3] != v[2];
        }
        else
        {
            _1409 = _1401;
        }
        haveShallowLine = _1409;
        bool _1413 = (2.2000000476837158203125 * dist_03_08) <= dist_01_04;
        bool _1421;
        if (_1413)
        {
            _1421 = v[0] != v[6];
        }
        else
        {
            _1421 = _1413;
        }
        bool _1429;
        if (_1421)
        {
            _1429 = v[5] != v[6];
        }
        else
        {
            _1429 = _1421;
        }
        haveSteepLine = _1429;
        needBlend = blendResult.y != 0;
        bool _1435 = blendResult.y >= 2;
        bool _1510;
        if (!_1435)
        {
            bool _1441 = blendResult.x != 0;
            bool _1450;
            if (_1441)
            {
                _1450 = !IsPixEqual(src[0], src[2]);
            }
            else
            {
                _1450 = _1441;
            }
            bool _1466;
            if (!_1450)
            {
                bool _1456 = blendResult.z != 0;
                bool _1465;
                if (_1456)
                {
                    _1465 = !IsPixEqual(src[0], src[6]);
                }
                else
                {
                    _1465 = _1456;
                }
                _1466 = _1465;
            }
            else
            {
                _1466 = _1450;
            }
            bool _1508;
            if (!_1466)
            {
                bool _1474 = IsPixEqual(src[2], src[1]);
                bool _1482;
                if (_1474)
                {
                    _1482 = IsPixEqual(src[1], src[8]);
                }
                else
                {
                    _1482 = _1474;
                }
                bool _1490;
                if (_1482)
                {
                    _1490 = IsPixEqual(src[8], src[7]);
                }
                else
                {
                    _1490 = _1482;
                }
                bool _1498;
                if (_1490)
                {
                    _1498 = IsPixEqual(src[7], src[6]);
                }
                else
                {
                    _1498 = _1490;
                }
                bool _1507;
                if (_1498)
                {
                    _1507 = !IsPixEqual(src[0], src[8]);
                }
                else
                {
                    _1507 = _1498;
                }
                _1508 = _1507;
            }
            else
            {
                _1508 = _1466;
            }
            _1510 = !_1508;
        }
        else
        {
            _1510 = _1435;
        }
        doLineBlend = _1510;
        dist_01_04 = DistYCbCr(src[7], src[2]);
        dist_03_08 = DistYCbCr(src[1], src[6]);
        bool _1524 = (2.2000000476837158203125 * dist_01_04) <= dist_03_08;
        bool _1532;
        if (_1524)
        {
            _1532 = v[0] != v[2];
        }
        else
        {
            _1532 = _1524;
        }
        bool _1540;
        if (_1532)
        {
            _1540 = v[3] != v[2];
        }
        else
        {
            _1540 = _1532;
        }
        haveShallowLine = _1540;
        bool _1544 = (2.2000000476837158203125 * dist_03_08) <= dist_01_04;
        bool _1552;
        if (_1544)
        {
            _1552 = v[0] != v[6];
        }
        else
        {
            _1552 = _1544;
        }
        bool _1560;
        if (_1552)
        {
            _1560 = v[5] != v[6];
        }
        else
        {
            _1560 = _1552;
        }
        haveSteepLine = _1560;
        needBlend = blendResult.y != 0;
        bool _1566 = blendResult.y >= 2;
        bool _1641;
        if (!_1566)
        {
            bool _1572 = blendResult.x != 0;
            bool _1581;
            if (_1572)
            {
                _1581 = !IsPixEqual(src[0], src[2]);
            }
            else
            {
                _1581 = _1572;
            }
            bool _1597;
            if (!_1581)
            {
                bool _1587 = blendResult.z != 0;
                bool _1596;
                if (_1587)
                {
                    _1596 = !IsPixEqual(src[0], src[6]);
                }
                else
                {
                    _1596 = _1587;
                }
                _1597 = _1596;
            }
            else
            {
                _1597 = _1581;
            }
            bool _1639;
            if (!_1597)
            {
                bool _1605 = IsPixEqual(src[2], src[1]);
                bool _1613;
                if (_1605)
                {
                    _1613 = IsPixEqual(src[1], src[8]);
                }
                else
                {
                    _1613 = _1605;
                }
                bool _1621;
                if (_1613)
                {
                    _1621 = IsPixEqual(src[8], src[7]);
                }
                else
                {
                    _1621 = _1613;
                }
                bool _1629;
                if (_1621)
                {
                    _1629 = IsPixEqual(src[7], src[6]);
                }
                else
                {
                    _1629 = _1621;
                }
                bool _1638;
                if (_1629)
                {
                    _1638 = !IsPixEqual(src[0], src[8]);
                }
                else
                {
                    _1638 = _1629;
                }
                _1639 = _1638;
            }
            else
            {
                _1639 = _1597;
            }
            _1641 = !_1639;
        }
        else
        {
            _1641 = _1566;
        }
        doLineBlend = _1641;
        highp vec3 _1653;
        if (DistYCbCr(src[0], src[7]) <= DistYCbCr(src[0], src[1]))
        {
            _1653 = src[7];
        }
        else
        {
            _1653 = src[1];
        }
        blendPix = _1653;
        dst[7] = mix(dst[7], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        highp float _1680;
        if (needBlend && doLineBlend)
        {
            highp float _1684;
            if (haveSteepLine)
            {
                _1684 = 0.75;
            }
            else
            {
                _1684 = haveShallowLine ? 0.25 : 0.0;
            }
            _1680 = _1684;
        }
        else
        {
            _1680 = 0.0;
        }
        dst[8] = mix(dst[8], blendPix, vec3(_1680));
        highp float _1702;
        if (needBlend && doLineBlend)
        {
            _1702 = ((!haveShallowLine) && (!haveSteepLine)) ? 0.5 : 1.0;
        }
        else
        {
            _1702 = 0.0;
        }
        dst[9] = mix(dst[9], blendPix, vec3(_1702));
        highp float _1722;
        if (needBlend && doLineBlend)
        {
            highp float _1726;
            if (haveShallowLine)
            {
                _1726 = 0.75;
            }
            else
            {
                _1726 = haveSteepLine ? 0.25 : 0.0;
            }
            _1722 = _1726;
        }
        else
        {
            _1722 = 0.0;
        }
        dst[10] = mix(dst[10], blendPix, vec3(_1722));
        dst[11] = mix(dst[11], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dst[20] = mix(dst[20], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        dst[21] = mix(dst[21], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.75 : 0.0));
        dst[22] = mix(dst[22], blendPix, vec3(float((needBlend && doLineBlend) && haveSteepLine)));
        highp float _1790;
        if (needBlend)
        {
            highp float _1794;
            if (doLineBlend)
            {
                highp float _1798;
                if (haveSteepLine)
                {
                    _1798 = 1.0;
                }
                else
                {
                    _1798 = haveShallowLine ? 0.75 : 0.5;
                }
                _1794 = _1798;
            }
            else
            {
                _1794 = 0.0565203465521335601806640625;
            }
            _1790 = _1794;
        }
        else
        {
            _1790 = 0.0;
        }
        dst[23] = mix(dst[23], blendPix, vec3(_1790));
        highp float _1816;
        if (needBlend)
        {
            _1816 = doLineBlend ? 1.0 : 0.423637211322784423828125;
        }
        else
        {
            _1816 = 0.0;
        }
        dst[24] = mix(dst[24], blendPix, vec3(_1816));
        highp float _1830;
        if (needBlend)
        {
            _1830 = doLineBlend ? 1.0 : 0.97110140323638916015625;
        }
        else
        {
            _1830 = 0.0;
        }
        dst[25] = mix(dst[25], blendPix, vec3(_1830));
        highp float _1844;
        if (needBlend)
        {
            _1844 = doLineBlend ? 1.0 : 0.423637211322784423828125;
        }
        else
        {
            _1844 = 0.0;
        }
        dst[26] = mix(dst[26], blendPix, vec3(_1844));
        highp float _1858;
        if (needBlend)
        {
            highp float _1862;
            if (doLineBlend)
            {
                highp float _1866;
                if (haveShallowLine)
                {
                    _1866 = 1.0;
                }
                else
                {
                    _1866 = haveSteepLine ? 0.75 : 0.5;
                }
                _1862 = _1866;
            }
            else
            {
                _1862 = 0.0565203465521335601806640625;
            }
            _1858 = _1862;
        }
        else
        {
            _1858 = 0.0;
        }
        dst[27] = mix(dst[27], blendPix, vec3(_1858));
        dst[28] = mix(dst[28], blendPix, vec3(float((needBlend && doLineBlend) && haveShallowLine)));
        dst[29] = mix(dst[29], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.75 : 0.0));
        dst[30] = mix(dst[30], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dist_01_04 = DistYCbCr(src[5], src[8]);
        dist_03_08 = DistYCbCr(src[7], src[4]);
        bool _1929 = (2.2000000476837158203125 * dist_01_04) <= dist_03_08;
        bool _1937;
        if (_1929)
        {
            _1937 = v[0] != v[8];
        }
        else
        {
            _1937 = _1929;
        }
        bool _1945;
        if (_1937)
        {
            _1945 = v[1] != v[8];
        }
        else
        {
            _1945 = _1937;
        }
        haveShallowLine = _1945;
        bool _1949 = (2.2000000476837158203125 * dist_03_08) <= dist_01_04;
        bool _1957;
        if (_1949)
        {
            _1957 = v[0] != v[4];
        }
        else
        {
            _1957 = _1949;
        }
        bool _1965;
        if (_1957)
        {
            _1965 = v[3] != v[4];
        }
        else
        {
            _1965 = _1957;
        }
        haveSteepLine = _1965;
        needBlend = blendResult.x != 0;
        bool _1971 = blendResult.x >= 2;
        bool _2046;
        if (!_1971)
        {
            bool _1977 = blendResult.w != 0;
            bool _1986;
            if (_1977)
            {
                _1986 = !IsPixEqual(src[0], src[8]);
            }
            else
            {
                _1986 = _1977;
            }
            bool _2002;
            if (!_1986)
            {
                bool _1992 = blendResult.y != 0;
                bool _2001;
                if (_1992)
                {
                    _2001 = !IsPixEqual(src[0], src[4]);
                }
                else
                {
                    _2001 = _1992;
                }
                _2002 = _2001;
            }
            else
            {
                _2002 = _1986;
            }
            bool _2044;
            if (!_2002)
            {
                bool _2010 = IsPixEqual(src[8], src[7]);
                bool _2018;
                if (_2010)
                {
                    _2018 = IsPixEqual(src[7], src[6]);
                }
                else
                {
                    _2018 = _2010;
                }
                bool _2026;
                if (_2018)
                {
                    _2026 = IsPixEqual(src[6], src[5]);
                }
                else
                {
                    _2026 = _2018;
                }
                bool _2034;
                if (_2026)
                {
                    _2034 = IsPixEqual(src[5], src[4]);
                }
                else
                {
                    _2034 = _2026;
                }
                bool _2043;
                if (_2034)
                {
                    _2043 = !IsPixEqual(src[0], src[6]);
                }
                else
                {
                    _2043 = _2034;
                }
                _2044 = _2043;
            }
            else
            {
                _2044 = _2002;
            }
            _2046 = !_2044;
        }
        else
        {
            _2046 = _1971;
        }
        doLineBlend = _2046;
        highp vec3 _2058;
        if (DistYCbCr(src[0], src[5]) <= DistYCbCr(src[0], src[7]))
        {
            _2058 = src[5];
        }
        else
        {
            _2058 = src[7];
        }
        blendPix = _2058;
        dst[4] = mix(dst[4], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        highp float _2085;
        if (needBlend && doLineBlend)
        {
            highp float _2089;
            if (haveSteepLine)
            {
                _2089 = 0.75;
            }
            else
            {
                _2089 = haveShallowLine ? 0.25 : 0.0;
            }
            _2085 = _2089;
        }
        else
        {
            _2085 = 0.0;
        }
        dst[5] = mix(dst[5], blendPix, vec3(_2085));
        highp float _2107;
        if (needBlend && doLineBlend)
        {
            _2107 = ((!haveShallowLine) && (!haveSteepLine)) ? 0.5 : 1.0;
        }
        else
        {
            _2107 = 0.0;
        }
        dst[6] = mix(dst[6], blendPix, vec3(_2107));
        highp float _2127;
        if (needBlend && doLineBlend)
        {
            highp float _2131;
            if (haveShallowLine)
            {
                _2131 = 0.75;
            }
            else
            {
                _2131 = haveSteepLine ? 0.25 : 0.0;
            }
            _2127 = _2131;
        }
        else
        {
            _2127 = 0.0;
        }
        dst[7] = mix(dst[7], blendPix, vec3(_2127));
        dst[8] = mix(dst[8], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dst[35] = mix(dst[35], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        dst[16] = mix(dst[16], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.75 : 0.0));
        dst[17] = mix(dst[17], blendPix, vec3(float((needBlend && doLineBlend) && haveSteepLine)));
        highp float _2195;
        if (needBlend)
        {
            highp float _2199;
            if (doLineBlend)
            {
                highp float _2203;
                if (haveSteepLine)
                {
                    _2203 = 1.0;
                }
                else
                {
                    _2203 = haveShallowLine ? 0.75 : 0.5;
                }
                _2199 = _2203;
            }
            else
            {
                _2199 = 0.0565203465521335601806640625;
            }
            _2195 = _2199;
        }
        else
        {
            _2195 = 0.0;
        }
        dst[18] = mix(dst[18], blendPix, vec3(_2195));
        highp float _2221;
        if (needBlend)
        {
            _2221 = doLineBlend ? 1.0 : 0.423637211322784423828125;
        }
        else
        {
            _2221 = 0.0;
        }
        dst[19] = mix(dst[19], blendPix, vec3(_2221));
        highp float _2235;
        if (needBlend)
        {
            _2235 = doLineBlend ? 1.0 : 0.97110140323638916015625;
        }
        else
        {
            _2235 = 0.0;
        }
        dst[20] = mix(dst[20], blendPix, vec3(_2235));
        highp float _2249;
        if (needBlend)
        {
            _2249 = doLineBlend ? 1.0 : 0.423637211322784423828125;
        }
        else
        {
            _2249 = 0.0;
        }
        dst[21] = mix(dst[21], blendPix, vec3(_2249));
        highp float _2263;
        if (needBlend)
        {
            highp float _2267;
            if (doLineBlend)
            {
                highp float _2271;
                if (haveShallowLine)
                {
                    _2271 = 1.0;
                }
                else
                {
                    _2271 = haveSteepLine ? 0.75 : 0.5;
                }
                _2267 = _2271;
            }
            else
            {
                _2267 = 0.0565203465521335601806640625;
            }
            _2263 = _2267;
        }
        else
        {
            _2263 = 0.0;
        }
        dst[22] = mix(dst[22], blendPix, vec3(_2263));
        dst[23] = mix(dst[23], blendPix, vec3(float((needBlend && doLineBlend) && haveShallowLine)));
        dst[24] = mix(dst[24], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.75 : 0.0));
        dst[25] = mix(dst[25], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dist_01_04 = DistYCbCr(src[3], src[6]);
        dist_03_08 = DistYCbCr(src[5], src[2]);
        bool _2334 = (2.2000000476837158203125 * dist_01_04) <= dist_03_08;
        bool _2342;
        if (_2334)
        {
            _2342 = v[0] != v[6];
        }
        else
        {
            _2342 = _2334;
        }
        bool _2350;
        if (_2342)
        {
            _2350 = v[7] != v[6];
        }
        else
        {
            _2350 = _2342;
        }
        haveShallowLine = _2350;
        bool _2354 = (2.2000000476837158203125 * dist_03_08) <= dist_01_04;
        bool _2362;
        if (_2354)
        {
            _2362 = v[0] != v[2];
        }
        else
        {
            _2362 = _2354;
        }
        bool _2370;
        if (_2362)
        {
            _2370 = v[1] != v[2];
        }
        else
        {
            _2370 = _2362;
        }
        haveSteepLine = _2370;
        needBlend = blendResult.w != 0;
        bool _2376 = blendResult.w >= 2;
        bool _2451;
        if (!_2376)
        {
            bool _2382 = blendResult.z != 0;
            bool _2391;
            if (_2382)
            {
                _2391 = !IsPixEqual(src[0], src[6]);
            }
            else
            {
                _2391 = _2382;
            }
            bool _2407;
            if (!_2391)
            {
                bool _2397 = blendResult.x != 0;
                bool _2406;
                if (_2397)
                {
                    _2406 = !IsPixEqual(src[0], src[2]);
                }
                else
                {
                    _2406 = _2397;
                }
                _2407 = _2406;
            }
            else
            {
                _2407 = _2391;
            }
            bool _2449;
            if (!_2407)
            {
                bool _2415 = IsPixEqual(src[6], src[5]);
                bool _2423;
                if (_2415)
                {
                    _2423 = IsPixEqual(src[5], src[4]);
                }
                else
                {
                    _2423 = _2415;
                }
                bool _2431;
                if (_2423)
                {
                    _2431 = IsPixEqual(src[4], src[3]);
                }
                else
                {
                    _2431 = _2423;
                }
                bool _2439;
                if (_2431)
                {
                    _2439 = IsPixEqual(src[3], src[2]);
                }
                else
                {
                    _2439 = _2431;
                }
                bool _2448;
                if (_2439)
                {
                    _2448 = !IsPixEqual(src[0], src[4]);
                }
                else
                {
                    _2448 = _2439;
                }
                _2449 = _2448;
            }
            else
            {
                _2449 = _2407;
            }
            _2451 = !_2449;
        }
        else
        {
            _2451 = _2376;
        }
        doLineBlend = _2451;
        highp vec3 _2463;
        if (DistYCbCr(src[0], src[3]) <= DistYCbCr(src[0], src[5]))
        {
            _2463 = src[3];
        }
        else
        {
            _2463 = src[5];
        }
        blendPix = _2463;
        dst[13] = mix(dst[13], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        highp float _2490;
        if (needBlend && doLineBlend)
        {
            highp float _2494;
            if (haveSteepLine)
            {
                _2494 = 0.75;
            }
            else
            {
                _2494 = haveShallowLine ? 0.25 : 0.0;
            }
            _2490 = _2494;
        }
        else
        {
            _2490 = 0.0;
        }
        dst[14] = mix(dst[14], blendPix, vec3(_2490));
        highp float _2512;
        if (needBlend && doLineBlend)
        {
            _2512 = ((!haveShallowLine) && (!haveSteepLine)) ? 0.5 : 1.0;
        }
        else
        {
            _2512 = 0.0;
        }
        dst[15] = mix(dst[15], blendPix, vec3(_2512));
        highp float _2532;
        if (needBlend && doLineBlend)
        {
            highp float _2536;
            if (haveShallowLine)
            {
                _2536 = 0.75;
            }
            else
            {
                _2536 = haveSteepLine ? 0.25 : 0.0;
            }
            _2532 = _2536;
        }
        else
        {
            _2532 = 0.0;
        }
        dst[4] = mix(dst[4], blendPix, vec3(_2532));
        dst[5] = mix(dst[5], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dst[30] = mix(dst[30], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        dst[31] = mix(dst[31], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.75 : 0.0));
        dst[32] = mix(dst[32], blendPix, vec3(float((needBlend && doLineBlend) && haveSteepLine)));
        highp float _2600;
        if (needBlend)
        {
            highp float _2604;
            if (doLineBlend)
            {
                highp float _2608;
                if (haveSteepLine)
                {
                    _2608 = 1.0;
                }
                else
                {
                    _2608 = haveShallowLine ? 0.75 : 0.5;
                }
                _2604 = _2608;
            }
            else
            {
                _2604 = 0.0565203465521335601806640625;
            }
            _2600 = _2604;
        }
        else
        {
            _2600 = 0.0;
        }
        dst[33] = mix(dst[33], blendPix, vec3(_2600));
        highp float _2626;
        if (needBlend)
        {
            _2626 = doLineBlend ? 1.0 : 0.423637211322784423828125;
        }
        else
        {
            _2626 = 0.0;
        }
        dst[34] = mix(dst[34], blendPix, vec3(_2626));
        highp float _2640;
        if (needBlend)
        {
            _2640 = doLineBlend ? 1.0 : 0.97110140323638916015625;
        }
        else
        {
            _2640 = 0.0;
        }
        dst[35] = mix(dst[35], blendPix, vec3(_2640));
        highp float _2654;
        if (needBlend)
        {
            _2654 = doLineBlend ? 1.0 : 0.423637211322784423828125;
        }
        else
        {
            _2654 = 0.0;
        }
        dst[16] = mix(dst[16], blendPix, vec3(_2654));
        highp float _2668;
        if (needBlend)
        {
            highp float _2672;
            if (doLineBlend)
            {
                highp float _2676;
                if (haveShallowLine)
                {
                    _2676 = 1.0;
                }
                else
                {
                    _2676 = haveSteepLine ? 0.75 : 0.5;
                }
                _2672 = _2676;
            }
            else
            {
                _2672 = 0.0565203465521335601806640625;
            }
            _2668 = _2672;
        }
        else
        {
            _2668 = 0.0;
        }
        dst[17] = mix(dst[17], blendPix, vec3(_2668));
        dst[18] = mix(dst[18], blendPix, vec3(float((needBlend && doLineBlend) && haveShallowLine)));
        dst[19] = mix(dst[19], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.75 : 0.0));
        dst[20] = mix(dst[20], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
    }
    highp vec3 _2851 = mix(mix(mix(mix(mix(dst[20], dst[21], vec3(step(0.16666667163372039794921875, f.x))), dst[22], vec3(step(0.3333333432674407958984375, f.x))), mix(mix(dst[23], dst[24], vec3(step(0.666666686534881591796875, f.x))), dst[25], vec3(step(0.833333313465118408203125, f.x))), vec3(step(0.5, f.x))), mix(mix(mix(dst[19], dst[6], vec3(step(0.16666667163372039794921875, f.x))), dst[7], vec3(step(0.3333333432674407958984375, f.x))), mix(mix(dst[8], dst[9], vec3(step(0.666666686534881591796875, f.x))), dst[26], vec3(step(0.833333313465118408203125, f.x))), vec3(step(0.5, f.x))), vec3(step(0.16666667163372039794921875, f.y))), mix(mix(mix(dst[18], dst[5], vec3(step(0.16666667163372039794921875, f.x))), dst[0], vec3(step(0.3333333432674407958984375, f.x))), mix(mix(dst[1], dst[10], vec3(step(0.666666686534881591796875, f.x))), dst[27], vec3(step(0.833333313465118408203125, f.x))), vec3(step(0.5, f.x))), vec3(step(0.3333333432674407958984375, f.y)));
    highp vec3 _2972 = mix(mix(mix(mix(mix(dst[17], dst[4], vec3(step(0.16666667163372039794921875, f.x))), dst[3], vec3(step(0.3333333432674407958984375, f.x))), mix(mix(dst[2], dst[11], vec3(step(0.666666686534881591796875, f.x))), dst[28], vec3(step(0.833333313465118408203125, f.x))), vec3(step(0.5, f.x))), mix(mix(mix(dst[16], dst[15], vec3(step(0.16666667163372039794921875, f.x))), dst[14], vec3(step(0.3333333432674407958984375, f.x))), mix(mix(dst[13], dst[12], vec3(step(0.666666686534881591796875, f.x))), dst[29], vec3(step(0.833333313465118408203125, f.x))), vec3(step(0.5, f.x))), vec3(step(0.666666686534881591796875, f.y))), mix(mix(mix(dst[35], dst[34], vec3(step(0.16666667163372039794921875, f.x))), dst[33], vec3(step(0.3333333432674407958984375, f.x))), mix(mix(dst[32], dst[31], vec3(step(0.666666686534881591796875, f.x))), dst[30], vec3(step(0.833333313465118408203125, f.x))), vec3(step(0.5, f.x))), vec3(step(0.833333313465118408203125, f.y)));
    highp vec3 res = mix(_2851, _2972, vec3(step(0.5, f.y)));
    FragColor = vec4(res, 1.0);
}

