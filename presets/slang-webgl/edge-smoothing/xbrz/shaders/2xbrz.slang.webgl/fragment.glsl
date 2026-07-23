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

in highp vec4 t1;
in highp vec4 t2;
in highp vec4 t3;
in highp vec4 t4;
in highp vec4 t5;
in highp vec4 t6;
in highp vec4 t7;
in highp vec2 vTexCoord;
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

void ScalePixel(ivec4 blend, highp vec3 k[9], inout highp vec3 dst[4])
{
    highp float v0 = reduce(k[0]);
    highp float v4 = reduce(k[4]);
    highp float v5 = reduce(k[5]);
    highp float v7 = reduce(k[7]);
    highp float v8 = reduce(k[8]);
    highp float dist_01_04 = DistYCbCr(k[1], k[4]);
    highp float dist_03_08 = DistYCbCr(k[3], k[8]);
    bool haveShallowLine = (((2.2000000476837158203125 * dist_01_04) <= dist_03_08) && (v0 != v4)) && (v5 != v4);
    bool haveSteepLine = (((2.2000000476837158203125 * dist_03_08) <= dist_01_04) && (v0 != v8)) && (v7 != v8);
    bool needBlend = blend.z != 0;
    bool _166 = blend.z >= 2;
    bool _227;
    if (!_166)
    {
        bool _172 = blend.y != 0;
        bool _179;
        if (_172)
        {
            _179 = !IsPixEqual(k[0], k[4]);
        }
        else
        {
            _179 = _172;
        }
        bool _193;
        if (!_179)
        {
            bool _185 = blend.w != 0;
            bool _192;
            if (_185)
            {
                _192 = !IsPixEqual(k[0], k[8]);
            }
            else
            {
                _192 = _185;
            }
            _193 = _192;
        }
        else
        {
            _193 = _179;
        }
        bool _225;
        if (!_193)
        {
            bool _199 = IsPixEqual(k[4], k[3]);
            bool _205;
            if (_199)
            {
                _205 = IsPixEqual(k[3], k[2]);
            }
            else
            {
                _205 = _199;
            }
            bool _211;
            if (_205)
            {
                _211 = IsPixEqual(k[2], k[1]);
            }
            else
            {
                _211 = _205;
            }
            bool _217;
            if (_211)
            {
                _217 = IsPixEqual(k[1], k[8]);
            }
            else
            {
                _217 = _211;
            }
            bool _224;
            if (_217)
            {
                _224 = !IsPixEqual(k[0], k[2]);
            }
            else
            {
                _224 = _217;
            }
            _225 = _224;
        }
        else
        {
            _225 = _193;
        }
        _227 = !_225;
    }
    else
    {
        _227 = _166;
    }
    bool doLineBlend = _227;
    highp vec3 _236;
    if (DistYCbCr(k[0], k[1]) <= DistYCbCr(k[0], k[3]))
    {
        _236 = k[1];
    }
    else
    {
        _236 = k[3];
    }
    highp vec3 blendPix = _236;
    dst[1] = mix(dst[1], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
    highp float _261;
    if (needBlend)
    {
        highp float _265;
        if (doLineBlend)
        {
            highp float _269;
            if (haveShallowLine)
            {
                _269 = haveSteepLine ? 0.833333313465118408203125 : 0.75;
            }
            else
            {
                _269 = haveSteepLine ? 0.75 : 0.5;
            }
            _265 = _269;
        }
        else
        {
            _265 = 0.21460182964801788330078125;
        }
        _261 = _265;
    }
    else
    {
        _261 = 0.0;
    }
    dst[2] = mix(dst[2], blendPix, vec3(_261));
    dst[3] = mix(dst[3], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
}

void main()
{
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
    bool _503 = v[0] == v[1];
    bool _511;
    if (_503)
    {
        _511 = v[3] == v[2];
    }
    else
    {
        _511 = _503;
    }
    bool _528;
    if (!_511)
    {
        bool _519 = v[0] == v[3];
        bool _527;
        if (_519)
        {
            _527 = v[1] == v[2];
        }
        else
        {
            _527 = _519;
        }
        _528 = _527;
    }
    else
    {
        _528 = _511;
    }
    if (_528 == false)
    {
        highp float dist_03_01 = (((DistYCbCr(src[4], src[0]) + DistYCbCr(src[0], src[8])) + DistYCbCr(src[14], src[2])) + DistYCbCr(src[2], src[10])) + (4.0 * DistYCbCr(src[3], src[1]));
        highp float dist_00_02 = (((DistYCbCr(src[5], src[3]) + DistYCbCr(src[3], src[13])) + DistYCbCr(src[7], src[1])) + DistYCbCr(src[1], src[11])) + (4.0 * DistYCbCr(src[0], src[2]));
        bool dominantGradient = (3.599999904632568359375 * dist_03_01) < dist_00_02;
        bool _604 = dist_03_01 < dist_00_02;
        bool _612;
        if (_604)
        {
            _612 = v[0] != v[1];
        }
        else
        {
            _612 = _604;
        }
        bool _620;
        if (_612)
        {
            _620 = v[0] != v[3];
        }
        else
        {
            _620 = _612;
        }
        int _622;
        if (_620)
        {
            _622 = dominantGradient ? 2 : 1;
        }
        else
        {
            _622 = 0;
        }
        blendResult.z = _622;
    }
    bool _634 = v[5] == v[0];
    bool _642;
    if (_634)
    {
        _642 = v[4] == v[3];
    }
    else
    {
        _642 = _634;
    }
    bool _659;
    if (!_642)
    {
        bool _650 = v[5] == v[4];
        bool _658;
        if (_650)
        {
            _658 = v[0] == v[3];
        }
        else
        {
            _658 = _650;
        }
        _659 = _658;
    }
    else
    {
        _659 = _642;
    }
    if (_659 == false)
    {
        highp float dist_04_00 = (((DistYCbCr(src[17], src[5]) + DistYCbCr(src[5], src[7])) + DistYCbCr(src[15], src[3])) + DistYCbCr(src[3], src[1])) + (4.0 * DistYCbCr(src[4], src[0]));
        highp float dist_05_03 = (((DistYCbCr(src[18], src[4]) + DistYCbCr(src[4], src[14])) + DistYCbCr(src[6], src[0])) + DistYCbCr(src[0], src[2])) + (4.0 * DistYCbCr(src[5], src[3]));
        bool dominantGradient_1 = (3.599999904632568359375 * dist_05_03) < dist_04_00;
        bool _732 = dist_04_00 > dist_05_03;
        bool _740;
        if (_732)
        {
            _740 = v[0] != v[5];
        }
        else
        {
            _740 = _732;
        }
        bool _748;
        if (_740)
        {
            _748 = v[0] != v[3];
        }
        else
        {
            _748 = _740;
        }
        int _749;
        if (_748)
        {
            _749 = dominantGradient_1 ? 2 : 1;
        }
        else
        {
            _749 = 0;
        }
        blendResult.w = _749;
    }
    bool _761 = v[7] == v[8];
    bool _769;
    if (_761)
    {
        _769 = v[0] == v[1];
    }
    else
    {
        _769 = _761;
    }
    bool _786;
    if (!_769)
    {
        bool _777 = v[7] == v[0];
        bool _785;
        if (_777)
        {
            _785 = v[8] == v[1];
        }
        else
        {
            _785 = _777;
        }
        _786 = _785;
    }
    else
    {
        _786 = _769;
    }
    if (_786 == false)
    {
        highp float dist_00_08 = (((DistYCbCr(src[5], src[7]) + DistYCbCr(src[7], src[23])) + DistYCbCr(src[3], src[1])) + DistYCbCr(src[1], src[9])) + (4.0 * DistYCbCr(src[0], src[8]));
        highp float dist_07_01 = (((DistYCbCr(src[6], src[0]) + DistYCbCr(src[0], src[2])) + DistYCbCr(src[22], src[8])) + DistYCbCr(src[8], src[10])) + (4.0 * DistYCbCr(src[7], src[1]));
        bool dominantGradient_2 = (3.599999904632568359375 * dist_07_01) < dist_00_08;
        bool _859 = dist_00_08 > dist_07_01;
        bool _867;
        if (_859)
        {
            _867 = v[0] != v[7];
        }
        else
        {
            _867 = _859;
        }
        bool _875;
        if (_867)
        {
            _875 = v[0] != v[1];
        }
        else
        {
            _875 = _867;
        }
        int _876;
        if (_875)
        {
            _876 = dominantGradient_2 ? 2 : 1;
        }
        else
        {
            _876 = 0;
        }
        blendResult.y = _876;
    }
    bool _888 = v[6] == v[7];
    bool _896;
    if (_888)
    {
        _896 = v[5] == v[0];
    }
    else
    {
        _896 = _888;
    }
    bool _913;
    if (!_896)
    {
        bool _904 = v[6] == v[5];
        bool _912;
        if (_904)
        {
            _912 = v[7] == v[0];
        }
        else
        {
            _912 = _904;
        }
        _913 = _912;
    }
    else
    {
        _913 = _896;
    }
    if (_913 == false)
    {
        highp float dist_05_07 = (((DistYCbCr(src[18], src[6]) + DistYCbCr(src[6], src[22])) + DistYCbCr(src[4], src[0])) + DistYCbCr(src[0], src[8])) + (4.0 * DistYCbCr(src[5], src[7]));
        highp float dist_06_00 = (((DistYCbCr(src[19], src[5]) + DistYCbCr(src[5], src[3])) + DistYCbCr(src[21], src[7])) + DistYCbCr(src[7], src[1])) + (4.0 * DistYCbCr(src[6], src[0]));
        bool dominantGradient_3 = (3.599999904632568359375 * dist_05_07) < dist_06_00;
        bool _986 = dist_05_07 < dist_06_00;
        bool _994;
        if (_986)
        {
            _994 = v[0] != v[5];
        }
        else
        {
            _994 = _986;
        }
        bool _1002;
        if (_994)
        {
            _1002 = v[0] != v[7];
        }
        else
        {
            _1002 = _994;
        }
        int _1003;
        if (_1002)
        {
            _1003 = dominantGradient_3 ? 2 : 1;
        }
        else
        {
            _1003 = 0;
        }
        blendResult.x = _1003;
    }
    highp vec3 dst[4];
    dst[0] = src[0];
    dst[1] = src[0];
    dst[2] = src[0];
    dst[3] = src[0];
    if (IsBlendingNeeded(blendResult) == true)
    {
        highp vec3 k[9];
        k[0] = src[0];
        k[1] = src[1];
        k[2] = src[2];
        k[3] = src[3];
        k[4] = src[4];
        k[5] = src[5];
        k[6] = src[6];
        k[7] = src[7];
        k[8] = src[8];
        highp vec3 param[4] = dst;
        ScalePixel(blendResult, k, param);
        dst = param;
        k[1] = src[7];
        k[2] = src[8];
        k[3] = src[1];
        k[4] = src[2];
        k[5] = src[3];
        k[6] = src[4];
        k[7] = src[5];
        k[8] = src[6];
        highp vec3 tempDst3 = dst[3];
        dst[3] = dst[2];
        dst[2] = dst[1];
        dst[1] = dst[0];
        dst[0] = tempDst3;
        highp vec3 param_1[4] = dst;
        ScalePixel(blendResult.wxyz, k, param_1);
        dst = param_1;
        k[1] = src[5];
        k[2] = src[6];
        k[3] = src[7];
        k[4] = src[8];
        k[5] = src[1];
        k[6] = src[2];
        k[7] = src[3];
        k[8] = src[4];
        tempDst3 = dst[3];
        dst[3] = dst[2];
        dst[2] = dst[1];
        dst[1] = dst[0];
        dst[0] = tempDst3;
        highp vec3 param_2[4] = dst;
        ScalePixel(blendResult.zwxy, k, param_2);
        dst = param_2;
        k[1] = src[3];
        k[2] = src[4];
        k[3] = src[5];
        k[4] = src[6];
        k[5] = src[7];
        k[6] = src[8];
        k[7] = src[1];
        k[8] = src[2];
        tempDst3 = dst[3];
        dst[3] = dst[2];
        dst[2] = dst[1];
        dst[1] = dst[0];
        dst[0] = tempDst3;
        highp vec3 param_3[4] = dst;
        ScalePixel(blendResult.yzwx, k, param_3);
        dst = param_3;
        tempDst3 = dst[3];
        dst[3] = dst[2];
        dst[2] = dst[1];
        dst[1] = dst[0];
        dst[0] = tempDst3;
    }
    highp vec2 f = step(vec2(0.5), fract(vTexCoord * params.SourceSize.xy));
    highp vec3 res = mix(mix(dst[0], dst[1], vec3(f.x)), mix(dst[3], dst[2], vec3(f.x)), vec3(f.y));
    FragColor = vec4(res, 1.0);
}

