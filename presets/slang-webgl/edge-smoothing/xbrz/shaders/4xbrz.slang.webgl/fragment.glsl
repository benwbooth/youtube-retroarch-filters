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
    highp vec3 dst[16];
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
    if (IsBlendingNeeded(blendResult) == true)
    {
        highp float dist_01_04 = DistYCbCr(src[1], src[4]);
        highp float dist_03_08 = DistYCbCr(src[3], src[8]);
        bool _903 = (2.2000000476837158203125 * dist_01_04) <= dist_03_08;
        bool _911;
        if (_903)
        {
            _911 = v[0] != v[4];
        }
        else
        {
            _911 = _903;
        }
        bool _919;
        if (_911)
        {
            _919 = v[5] != v[4];
        }
        else
        {
            _919 = _911;
        }
        bool haveShallowLine = _919;
        bool _924 = (2.2000000476837158203125 * dist_03_08) <= dist_01_04;
        bool _932;
        if (_924)
        {
            _932 = v[0] != v[8];
        }
        else
        {
            _932 = _924;
        }
        bool _940;
        if (_932)
        {
            _940 = v[7] != v[8];
        }
        else
        {
            _940 = _932;
        }
        bool haveSteepLine = _940;
        bool needBlend = blendResult.z != 0;
        bool _948 = blendResult.z >= 2;
        bool _1023;
        if (!_948)
        {
            bool _954 = blendResult.y != 0;
            bool _963;
            if (_954)
            {
                _963 = !IsPixEqual(src[0], src[4]);
            }
            else
            {
                _963 = _954;
            }
            bool _979;
            if (!_963)
            {
                bool _969 = blendResult.w != 0;
                bool _978;
                if (_969)
                {
                    _978 = !IsPixEqual(src[0], src[8]);
                }
                else
                {
                    _978 = _969;
                }
                _979 = _978;
            }
            else
            {
                _979 = _963;
            }
            bool _1021;
            if (!_979)
            {
                bool _987 = IsPixEqual(src[4], src[3]);
                bool _995;
                if (_987)
                {
                    _995 = IsPixEqual(src[3], src[2]);
                }
                else
                {
                    _995 = _987;
                }
                bool _1003;
                if (_995)
                {
                    _1003 = IsPixEqual(src[2], src[1]);
                }
                else
                {
                    _1003 = _995;
                }
                bool _1011;
                if (_1003)
                {
                    _1011 = IsPixEqual(src[1], src[8]);
                }
                else
                {
                    _1011 = _1003;
                }
                bool _1020;
                if (_1011)
                {
                    _1020 = IsPixEqual(src[0], src[2]) == false;
                }
                else
                {
                    _1020 = _1011;
                }
                _1021 = _1020;
            }
            else
            {
                _1021 = _979;
            }
            _1023 = _1021 == false;
        }
        else
        {
            _1023 = _948;
        }
        bool doLineBlend = _1023;
        highp vec3 _1036;
        if (DistYCbCr(src[0], src[1]) <= DistYCbCr(src[0], src[3]))
        {
            _1036 = src[1];
        }
        else
        {
            _1036 = src[3];
        }
        highp vec3 blendPix = _1036;
        highp float _1051;
        if (needBlend && doLineBlend)
        {
            highp float _1055;
            if (haveShallowLine)
            {
                _1055 = haveSteepLine ? 0.3333333432674407958984375 : 0.25;
            }
            else
            {
                _1055 = haveSteepLine ? 0.25 : 0.0;
            }
            _1051 = _1055;
        }
        else
        {
            _1051 = 0.0;
        }
        dst[2] = mix(dst[2], blendPix, vec3(_1051));
        dst[9] = mix(dst[9], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        dst[10] = mix(dst[10], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.75 : 0.0));
        highp float _1101;
        if (needBlend)
        {
            highp float _1105;
            if (doLineBlend)
            {
                highp float _1109;
                if (haveSteepLine)
                {
                    _1109 = 1.0;
                }
                else
                {
                    _1109 = haveShallowLine ? 0.75 : 0.5;
                }
                _1105 = _1109;
            }
            else
            {
                _1105 = 0.08677704632282257080078125;
            }
            _1101 = _1105;
        }
        else
        {
            _1101 = 0.0;
        }
        dst[11] = mix(dst[11], blendPix, vec3(_1101));
        highp float _1129;
        if (needBlend)
        {
            _1129 = doLineBlend ? 1.0 : 0.684853255748748779296875;
        }
        else
        {
            _1129 = 0.0;
        }
        dst[12] = mix(dst[12], blendPix, vec3(_1129));
        highp float _1144;
        if (needBlend)
        {
            highp float _1148;
            if (doLineBlend)
            {
                highp float _1152;
                if (haveShallowLine)
                {
                    _1152 = 1.0;
                }
                else
                {
                    _1152 = haveSteepLine ? 0.75 : 0.5;
                }
                _1148 = _1152;
            }
            else
            {
                _1148 = 0.08677704632282257080078125;
            }
            _1144 = _1148;
        }
        else
        {
            _1144 = 0.0;
        }
        dst[13] = mix(dst[13], blendPix, vec3(_1144));
        dst[14] = mix(dst[14], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.75 : 0.0));
        dst[15] = mix(dst[15], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dist_01_04 = DistYCbCr(src[7], src[2]);
        dist_03_08 = DistYCbCr(src[1], src[6]);
        bool _1203 = (2.2000000476837158203125 * dist_01_04) <= dist_03_08;
        bool _1211;
        if (_1203)
        {
            _1211 = v[0] != v[2];
        }
        else
        {
            _1211 = _1203;
        }
        bool _1219;
        if (_1211)
        {
            _1219 = v[3] != v[2];
        }
        else
        {
            _1219 = _1211;
        }
        haveShallowLine = _1219;
        bool _1223 = (2.2000000476837158203125 * dist_03_08) <= dist_01_04;
        bool _1231;
        if (_1223)
        {
            _1231 = v[0] != v[6];
        }
        else
        {
            _1231 = _1223;
        }
        bool _1239;
        if (_1231)
        {
            _1239 = v[5] != v[6];
        }
        else
        {
            _1239 = _1231;
        }
        haveSteepLine = _1239;
        needBlend = blendResult.y != 0;
        bool _1245 = blendResult.y >= 2;
        bool _1320;
        if (!_1245)
        {
            bool _1251 = blendResult.x != 0;
            bool _1260;
            if (_1251)
            {
                _1260 = !IsPixEqual(src[0], src[2]);
            }
            else
            {
                _1260 = _1251;
            }
            bool _1276;
            if (!_1260)
            {
                bool _1266 = blendResult.z != 0;
                bool _1275;
                if (_1266)
                {
                    _1275 = !IsPixEqual(src[0], src[6]);
                }
                else
                {
                    _1275 = _1266;
                }
                _1276 = _1275;
            }
            else
            {
                _1276 = _1260;
            }
            bool _1318;
            if (!_1276)
            {
                bool _1284 = IsPixEqual(src[2], src[1]);
                bool _1292;
                if (_1284)
                {
                    _1292 = IsPixEqual(src[1], src[8]);
                }
                else
                {
                    _1292 = _1284;
                }
                bool _1300;
                if (_1292)
                {
                    _1300 = IsPixEqual(src[8], src[7]);
                }
                else
                {
                    _1300 = _1292;
                }
                bool _1308;
                if (_1300)
                {
                    _1308 = IsPixEqual(src[7], src[6]);
                }
                else
                {
                    _1308 = _1300;
                }
                bool _1317;
                if (_1308)
                {
                    _1317 = !IsPixEqual(src[0], src[8]);
                }
                else
                {
                    _1317 = _1308;
                }
                _1318 = _1317;
            }
            else
            {
                _1318 = _1276;
            }
            _1320 = !_1318;
        }
        else
        {
            _1320 = _1245;
        }
        doLineBlend = _1320;
        highp vec3 _1332;
        if (DistYCbCr(src[0], src[7]) <= DistYCbCr(src[0], src[1]))
        {
            _1332 = src[7];
        }
        else
        {
            _1332 = src[1];
        }
        blendPix = _1332;
        highp float _1347;
        if (needBlend && doLineBlend)
        {
            highp float _1351;
            if (haveShallowLine)
            {
                _1351 = haveSteepLine ? 0.3333333432674407958984375 : 0.25;
            }
            else
            {
                _1351 = haveSteepLine ? 0.25 : 0.0;
            }
            _1347 = _1351;
        }
        else
        {
            _1347 = 0.0;
        }
        dst[1] = mix(dst[1], blendPix, vec3(_1347));
        dst[6] = mix(dst[6], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        dst[7] = mix(dst[7], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.75 : 0.0));
        highp float _1393;
        if (needBlend)
        {
            highp float _1397;
            if (doLineBlend)
            {
                highp float _1401;
                if (haveSteepLine)
                {
                    _1401 = 1.0;
                }
                else
                {
                    _1401 = haveShallowLine ? 0.75 : 0.5;
                }
                _1397 = _1401;
            }
            else
            {
                _1397 = 0.08677704632282257080078125;
            }
            _1393 = _1397;
        }
        else
        {
            _1393 = 0.0;
        }
        dst[8] = mix(dst[8], blendPix, vec3(_1393));
        highp float _1419;
        if (needBlend)
        {
            _1419 = doLineBlend ? 1.0 : 0.684853255748748779296875;
        }
        else
        {
            _1419 = 0.0;
        }
        dst[9] = mix(dst[9], blendPix, vec3(_1419));
        highp float _1433;
        if (needBlend)
        {
            highp float _1437;
            if (doLineBlend)
            {
                highp float _1441;
                if (haveShallowLine)
                {
                    _1441 = 1.0;
                }
                else
                {
                    _1441 = haveSteepLine ? 0.75 : 0.5;
                }
                _1437 = _1441;
            }
            else
            {
                _1437 = 0.08677704632282257080078125;
            }
            _1433 = _1437;
        }
        else
        {
            _1433 = 0.0;
        }
        dst[10] = mix(dst[10], blendPix, vec3(_1433));
        dst[11] = mix(dst[11], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.75 : 0.0));
        dst[12] = mix(dst[12], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dist_01_04 = DistYCbCr(src[5], src[8]);
        dist_03_08 = DistYCbCr(src[7], src[4]);
        bool _1492 = (2.2000000476837158203125 * dist_01_04) <= dist_03_08;
        bool _1500;
        if (_1492)
        {
            _1500 = v[0] != v[8];
        }
        else
        {
            _1500 = _1492;
        }
        bool _1508;
        if (_1500)
        {
            _1508 = v[1] != v[8];
        }
        else
        {
            _1508 = _1500;
        }
        haveShallowLine = _1508;
        bool _1512 = (2.2000000476837158203125 * dist_03_08) <= dist_01_04;
        bool _1520;
        if (_1512)
        {
            _1520 = v[0] != v[4];
        }
        else
        {
            _1520 = _1512;
        }
        bool _1528;
        if (_1520)
        {
            _1528 = v[3] != v[4];
        }
        else
        {
            _1528 = _1520;
        }
        haveSteepLine = _1528;
        needBlend = blendResult.x != 0;
        bool _1534 = blendResult.x >= 2;
        bool _1609;
        if (!_1534)
        {
            bool _1540 = blendResult.w != 0;
            bool _1549;
            if (_1540)
            {
                _1549 = !IsPixEqual(src[0], src[8]);
            }
            else
            {
                _1549 = _1540;
            }
            bool _1565;
            if (!_1549)
            {
                bool _1555 = blendResult.y != 0;
                bool _1564;
                if (_1555)
                {
                    _1564 = !IsPixEqual(src[0], src[4]);
                }
                else
                {
                    _1564 = _1555;
                }
                _1565 = _1564;
            }
            else
            {
                _1565 = _1549;
            }
            bool _1607;
            if (!_1565)
            {
                bool _1573 = IsPixEqual(src[8], src[7]);
                bool _1581;
                if (_1573)
                {
                    _1581 = IsPixEqual(src[7], src[6]);
                }
                else
                {
                    _1581 = _1573;
                }
                bool _1589;
                if (_1581)
                {
                    _1589 = IsPixEqual(src[6], src[5]);
                }
                else
                {
                    _1589 = _1581;
                }
                bool _1597;
                if (_1589)
                {
                    _1597 = IsPixEqual(src[5], src[4]);
                }
                else
                {
                    _1597 = _1589;
                }
                bool _1606;
                if (_1597)
                {
                    _1606 = !IsPixEqual(src[0], src[6]);
                }
                else
                {
                    _1606 = _1597;
                }
                _1607 = _1606;
            }
            else
            {
                _1607 = _1565;
            }
            _1609 = !_1607;
        }
        else
        {
            _1609 = _1534;
        }
        doLineBlend = _1609;
        highp vec3 _1621;
        if (DistYCbCr(src[0], src[5]) <= DistYCbCr(src[0], src[7]))
        {
            _1621 = src[5];
        }
        else
        {
            _1621 = src[7];
        }
        blendPix = _1621;
        highp float _1636;
        if (needBlend && doLineBlend)
        {
            highp float _1640;
            if (haveShallowLine)
            {
                _1640 = haveSteepLine ? 0.3333333432674407958984375 : 0.25;
            }
            else
            {
                _1640 = haveSteepLine ? 0.25 : 0.0;
            }
            _1636 = _1640;
        }
        else
        {
            _1636 = 0.0;
        }
        dst[0] = mix(dst[0], blendPix, vec3(_1636));
        dst[15] = mix(dst[15], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        dst[4] = mix(dst[4], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.75 : 0.0));
        highp float _1682;
        if (needBlend)
        {
            highp float _1686;
            if (doLineBlend)
            {
                highp float _1690;
                if (haveSteepLine)
                {
                    _1690 = 1.0;
                }
                else
                {
                    _1690 = haveShallowLine ? 0.75 : 0.5;
                }
                _1686 = _1690;
            }
            else
            {
                _1686 = 0.08677704632282257080078125;
            }
            _1682 = _1686;
        }
        else
        {
            _1682 = 0.0;
        }
        dst[5] = mix(dst[5], blendPix, vec3(_1682));
        highp float _1708;
        if (needBlend)
        {
            _1708 = doLineBlend ? 1.0 : 0.684853255748748779296875;
        }
        else
        {
            _1708 = 0.0;
        }
        dst[6] = mix(dst[6], blendPix, vec3(_1708));
        highp float _1722;
        if (needBlend)
        {
            highp float _1726;
            if (doLineBlend)
            {
                highp float _1730;
                if (haveShallowLine)
                {
                    _1730 = 1.0;
                }
                else
                {
                    _1730 = haveSteepLine ? 0.75 : 0.5;
                }
                _1726 = _1730;
            }
            else
            {
                _1726 = 0.08677704632282257080078125;
            }
            _1722 = _1726;
        }
        else
        {
            _1722 = 0.0;
        }
        dst[7] = mix(dst[7], blendPix, vec3(_1722));
        dst[8] = mix(dst[8], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.75 : 0.0));
        dst[9] = mix(dst[9], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
        dist_01_04 = DistYCbCr(src[3], src[6]);
        dist_03_08 = DistYCbCr(src[5], src[2]);
        bool _1781 = (2.2000000476837158203125 * dist_01_04) <= dist_03_08;
        bool _1789;
        if (_1781)
        {
            _1789 = v[0] != v[6];
        }
        else
        {
            _1789 = _1781;
        }
        bool _1797;
        if (_1789)
        {
            _1797 = v[7] != v[6];
        }
        else
        {
            _1797 = _1789;
        }
        haveShallowLine = _1797;
        bool _1801 = (2.2000000476837158203125 * dist_03_08) <= dist_01_04;
        bool _1809;
        if (_1801)
        {
            _1809 = v[0] != v[2];
        }
        else
        {
            _1809 = _1801;
        }
        bool _1817;
        if (_1809)
        {
            _1817 = v[1] != v[2];
        }
        else
        {
            _1817 = _1809;
        }
        haveSteepLine = _1817;
        needBlend = blendResult.w != 0;
        bool _1823 = blendResult.w >= 2;
        bool _1898;
        if (!_1823)
        {
            bool _1829 = blendResult.z != 0;
            bool _1838;
            if (_1829)
            {
                _1838 = !IsPixEqual(src[0], src[6]);
            }
            else
            {
                _1838 = _1829;
            }
            bool _1854;
            if (!_1838)
            {
                bool _1844 = blendResult.x != 0;
                bool _1853;
                if (_1844)
                {
                    _1853 = !IsPixEqual(src[0], src[2]);
                }
                else
                {
                    _1853 = _1844;
                }
                _1854 = _1853;
            }
            else
            {
                _1854 = _1838;
            }
            bool _1896;
            if (!_1854)
            {
                bool _1862 = IsPixEqual(src[6], src[5]);
                bool _1870;
                if (_1862)
                {
                    _1870 = IsPixEqual(src[5], src[4]);
                }
                else
                {
                    _1870 = _1862;
                }
                bool _1878;
                if (_1870)
                {
                    _1878 = IsPixEqual(src[4], src[3]);
                }
                else
                {
                    _1878 = _1870;
                }
                bool _1886;
                if (_1878)
                {
                    _1886 = IsPixEqual(src[3], src[2]);
                }
                else
                {
                    _1886 = _1878;
                }
                bool _1895;
                if (_1886)
                {
                    _1895 = !IsPixEqual(src[0], src[4]);
                }
                else
                {
                    _1895 = _1886;
                }
                _1896 = _1895;
            }
            else
            {
                _1896 = _1854;
            }
            _1898 = !_1896;
        }
        else
        {
            _1898 = _1823;
        }
        doLineBlend = _1898;
        highp vec3 _1910;
        if (DistYCbCr(src[0], src[3]) <= DistYCbCr(src[0], src[5]))
        {
            _1910 = src[3];
        }
        else
        {
            _1910 = src[5];
        }
        blendPix = _1910;
        highp float _1925;
        if (needBlend && doLineBlend)
        {
            highp float _1929;
            if (haveShallowLine)
            {
                _1929 = haveSteepLine ? 0.3333333432674407958984375 : 0.25;
            }
            else
            {
                _1929 = haveSteepLine ? 0.25 : 0.0;
            }
            _1925 = _1929;
        }
        else
        {
            _1925 = 0.0;
        }
        dst[3] = mix(dst[3], blendPix, vec3(_1925));
        dst[12] = mix(dst[12], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
        dst[13] = mix(dst[13], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.75 : 0.0));
        highp float _1971;
        if (needBlend)
        {
            highp float _1975;
            if (doLineBlend)
            {
                highp float _1979;
                if (haveSteepLine)
                {
                    _1979 = 1.0;
                }
                else
                {
                    _1979 = haveShallowLine ? 0.75 : 0.5;
                }
                _1975 = _1979;
            }
            else
            {
                _1975 = 0.08677704632282257080078125;
            }
            _1971 = _1975;
        }
        else
        {
            _1971 = 0.0;
        }
        dst[14] = mix(dst[14], blendPix, vec3(_1971));
        highp float _1997;
        if (needBlend)
        {
            _1997 = doLineBlend ? 1.0 : 0.684853255748748779296875;
        }
        else
        {
            _1997 = 0.0;
        }
        dst[15] = mix(dst[15], blendPix, vec3(_1997));
        highp float _2011;
        if (needBlend)
        {
            highp float _2015;
            if (doLineBlend)
            {
                highp float _2019;
                if (haveShallowLine)
                {
                    _2019 = 1.0;
                }
                else
                {
                    _2019 = haveSteepLine ? 0.75 : 0.5;
                }
                _2015 = _2019;
            }
            else
            {
                _2015 = 0.08677704632282257080078125;
            }
            _2011 = _2015;
        }
        else
        {
            _2011 = 0.0;
        }
        dst[4] = mix(dst[4], blendPix, vec3(_2011));
        dst[5] = mix(dst[5], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.75 : 0.0));
        dst[6] = mix(dst[6], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
    }
    highp vec3 res = mix(mix(mix(mix(dst[6], dst[7], vec3(step(0.25, f.x))), mix(dst[8], dst[9], vec3(step(0.75, f.x))), vec3(step(0.5, f.x))), mix(mix(dst[5], dst[0], vec3(step(0.25, f.x))), mix(dst[1], dst[10], vec3(step(0.75, f.x))), vec3(step(0.5, f.x))), vec3(step(0.25, f.y))), mix(mix(mix(dst[4], dst[3], vec3(step(0.25, f.x))), mix(dst[2], dst[11], vec3(step(0.75, f.x))), vec3(step(0.5, f.x))), mix(mix(dst[15], dst[14], vec3(step(0.25, f.x))), mix(dst[13], dst[12], vec3(step(0.75, f.x))), vec3(step(0.5, f.x))), vec3(step(0.75, f.y))), vec3(step(0.5, f.y)));
    FragColor = vec4(res, 1.0);
}

