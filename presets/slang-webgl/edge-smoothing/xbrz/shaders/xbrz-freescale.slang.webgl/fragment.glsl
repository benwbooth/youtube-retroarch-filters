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
    highp vec4 OutputSize;
    highp float blend_none;
    highp float blend_normal;
    highp float blend_dominant;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float DistYCbCr(highp vec3 pixA, highp vec3 pixB)
{
    highp vec3 diff = pixA - pixB;
    highp float Y = dot(diff, vec3(0.2626999914646148681640625, 0.677999973297119140625, 0.0593000017106533050537109375));
    highp float Cb = 0.53151905536651611328125 * (diff.z - Y);
    highp float Cr = 0.678149998188018798828125 * (diff.x - Y);
    return sqrt((((1.0 * Y) * (1.0 * Y)) + (Cb * Cb)) + (Cr * Cr));
}

bool IsPixEqual(highp vec3 pixA, highp vec3 pixB)
{
    highp vec3 param = pixA;
    highp vec3 param_1 = pixB;
    return DistYCbCr(param, param_1) < 0.117647059261798858642578125;
}

highp float get_left_ratio(highp vec2 center, highp vec2 origin, highp vec2 direction, highp vec2 scale)
{
    highp vec2 P0 = center - origin;
    highp vec2 proj = direction * (dot(P0, direction) / dot(direction, direction));
    highp vec2 distv = P0 - proj;
    highp vec2 orth = vec2(-direction.y, direction.x);
    highp float side = sign(dot(P0, orth));
    highp float v = side * length(distv * scale);
    return smoothstep(-0.707106769084930419921875, 0.707106769084930419921875, v);
}

void main()
{
    highp vec2 scale = params.OutputSize.xy * params.SourceSize.zw;
    highp vec2 pos = fract(vTexCoord * params.SourceSize.xy) - vec2(0.5);
    highp vec2 coord = vTexCoord - (pos * params.SourceSize.zw);
    highp vec3 A = texture(Source, coord + (params.SourceSize.zw * vec2(-1.0))).xyz;
    highp vec3 B = texture(Source, coord + (params.SourceSize.zw * vec2(0.0, -1.0))).xyz;
    highp vec3 C = texture(Source, coord + (params.SourceSize.zw * vec2(1.0, -1.0))).xyz;
    highp vec3 D = texture(Source, coord + (params.SourceSize.zw * vec2(-1.0, 0.0))).xyz;
    highp vec3 E = texture(Source, coord + (params.SourceSize.zw * vec2(0.0))).xyz;
    highp vec3 F = texture(Source, coord + (params.SourceSize.zw * vec2(1.0, 0.0))).xyz;
    highp vec3 G = texture(Source, coord + (params.SourceSize.zw * vec2(-1.0, 1.0))).xyz;
    highp vec3 H = texture(Source, coord + (params.SourceSize.zw * vec2(0.0, 1.0))).xyz;
    highp vec3 I = texture(Source, coord + (params.SourceSize.zw * vec2(1.0))).xyz;
    ivec4 blendResult = ivec4(int(params.blend_none), int(params.blend_none), int(params.blend_none), int(params.blend_none));
    bool _294 = all(equal(E, F)) && all(equal(H, I));
    bool _307;
    if (!_294)
    {
        _307 = all(equal(E, H)) && all(equal(F, I));
    }
    else
    {
        _307 = _294;
    }
    if (!_307)
    {
        highp vec3 param = G;
        highp vec3 param_1 = E;
        highp vec3 param_2 = E;
        highp vec3 param_3 = C;
        highp vec3 param_4 = texture(Source, coord + (params.SourceSize.zw * vec2(0.0, 2.0))).xyz;
        highp vec3 param_5 = I;
        highp vec3 param_6 = I;
        highp vec3 param_7 = texture(Source, coord + (params.SourceSize.zw * vec2(2.0, 0.0))).xyz;
        highp vec3 param_8 = H;
        highp vec3 param_9 = F;
        highp float dist_H_F = (((DistYCbCr(param, param_1) + DistYCbCr(param_2, param_3)) + DistYCbCr(param_4, param_5)) + DistYCbCr(param_6, param_7)) + (4.0 * DistYCbCr(param_8, param_9));
        highp vec3 param_10 = D;
        highp vec3 param_11 = H;
        highp vec3 param_12 = H;
        highp vec3 param_13 = texture(Source, coord + (params.SourceSize.zw * vec2(1.0, 2.0))).xyz;
        highp vec3 param_14 = B;
        highp vec3 param_15 = F;
        highp vec3 param_16 = F;
        highp vec3 param_17 = texture(Source, coord + (params.SourceSize.zw * vec2(2.0, 1.0))).xyz;
        highp vec3 param_18 = E;
        highp vec3 param_19 = I;
        highp float dist_E_I = (((DistYCbCr(param_10, param_11) + DistYCbCr(param_12, param_13)) + DistYCbCr(param_14, param_15)) + DistYCbCr(param_16, param_17)) + (4.0 * DistYCbCr(param_18, param_19));
        bool dominantGradient = (3.599999904632568359375 * dist_H_F) < dist_E_I;
        int _432;
        if (((dist_H_F < dist_E_I) && any(notEqual(E, F))) && any(notEqual(E, H)))
        {
            int _436;
            if (dominantGradient)
            {
                _436 = int(params.blend_dominant);
            }
            else
            {
                _436 = int(params.blend_normal);
            }
            _432 = _436;
        }
        else
        {
            _432 = int(params.blend_none);
        }
        blendResult.z = _432;
    }
    bool _463 = all(equal(D, E)) && all(equal(G, H));
    bool _476;
    if (!_463)
    {
        _476 = all(equal(D, G)) && all(equal(E, H));
    }
    else
    {
        _476 = _463;
    }
    if (!_476)
    {
        highp vec3 param_20 = texture(Source, coord + (params.SourceSize.zw * vec2(-2.0, 1.0))).xyz;
        highp vec3 param_21 = D;
        highp vec3 param_22 = D;
        highp vec3 param_23 = B;
        highp vec3 param_24 = texture(Source, coord + (params.SourceSize.zw * vec2(-1.0, 2.0))).xyz;
        highp vec3 param_25 = H;
        highp vec3 param_26 = H;
        highp vec3 param_27 = F;
        highp vec3 param_28 = G;
        highp vec3 param_29 = E;
        highp float dist_G_E = (((DistYCbCr(param_20, param_21) + DistYCbCr(param_22, param_23)) + DistYCbCr(param_24, param_25)) + DistYCbCr(param_26, param_27)) + (4.0 * DistYCbCr(param_28, param_29));
        highp vec3 param_30 = texture(Source, coord + (params.SourceSize.zw * vec2(-2.0, 0.0))).xyz;
        highp vec3 param_31 = G;
        highp vec3 param_32 = G;
        highp vec3 param_33 = texture(Source, coord + (params.SourceSize.zw * vec2(0.0, 2.0))).xyz;
        highp vec3 param_34 = A;
        highp vec3 param_35 = E;
        highp vec3 param_36 = E;
        highp vec3 param_37 = I;
        highp vec3 param_38 = D;
        highp vec3 param_39 = H;
        highp float dist_D_H = (((DistYCbCr(param_30, param_31) + DistYCbCr(param_32, param_33)) + DistYCbCr(param_34, param_35)) + DistYCbCr(param_36, param_37)) + (4.0 * DistYCbCr(param_38, param_39));
        bool dominantGradient_1 = (3.599999904632568359375 * dist_D_H) < dist_G_E;
        int _596;
        if (((dist_G_E > dist_D_H) && any(notEqual(E, D))) && any(notEqual(E, H)))
        {
            int _600;
            if (dominantGradient_1)
            {
                _600 = int(params.blend_dominant);
            }
            else
            {
                _600 = int(params.blend_normal);
            }
            _596 = _600;
        }
        else
        {
            _596 = int(params.blend_none);
        }
        blendResult.w = _596;
    }
    bool _626 = all(equal(B, C)) && all(equal(E, F));
    bool _639;
    if (!_626)
    {
        _639 = all(equal(B, E)) && all(equal(C, F));
    }
    else
    {
        _639 = _626;
    }
    if (!_639)
    {
        highp vec3 param_40 = D;
        highp vec3 param_41 = B;
        highp vec3 param_42 = B;
        highp vec3 param_43 = texture(Source, coord + (params.SourceSize.zw * vec2(1.0, -2.0))).xyz;
        highp vec3 param_44 = H;
        highp vec3 param_45 = F;
        highp vec3 param_46 = F;
        highp vec3 param_47 = texture(Source, coord + (params.SourceSize.zw * vec2(2.0, -1.0))).xyz;
        highp vec3 param_48 = E;
        highp vec3 param_49 = C;
        highp float dist_E_C = (((DistYCbCr(param_40, param_41) + DistYCbCr(param_42, param_43)) + DistYCbCr(param_44, param_45)) + DistYCbCr(param_46, param_47)) + (4.0 * DistYCbCr(param_48, param_49));
        highp vec3 param_50 = A;
        highp vec3 param_51 = E;
        highp vec3 param_52 = E;
        highp vec3 param_53 = I;
        highp vec3 param_54 = texture(Source, coord + (params.SourceSize.zw * vec2(0.0, -2.0))).xyz;
        highp vec3 param_55 = C;
        highp vec3 param_56 = C;
        highp vec3 param_57 = texture(Source, coord + (params.SourceSize.zw * vec2(2.0, 0.0))).xyz;
        highp vec3 param_58 = B;
        highp vec3 param_59 = F;
        highp float dist_B_F = (((DistYCbCr(param_50, param_51) + DistYCbCr(param_52, param_53)) + DistYCbCr(param_54, param_55)) + DistYCbCr(param_56, param_57)) + (4.0 * DistYCbCr(param_58, param_59));
        bool dominantGradient_2 = (3.599999904632568359375 * dist_B_F) < dist_E_C;
        int _758;
        if (((dist_E_C > dist_B_F) && any(notEqual(E, B))) && any(notEqual(E, F)))
        {
            int _762;
            if (dominantGradient_2)
            {
                _762 = int(params.blend_dominant);
            }
            else
            {
                _762 = int(params.blend_normal);
            }
            _758 = _762;
        }
        else
        {
            _758 = int(params.blend_none);
        }
        blendResult.y = _758;
    }
    bool _787 = all(equal(A, B)) && all(equal(D, E));
    bool _800;
    if (!_787)
    {
        _800 = all(equal(A, D)) && all(equal(B, E));
    }
    else
    {
        _800 = _787;
    }
    if (!_800)
    {
        highp vec3 param_60 = texture(Source, coord + (params.SourceSize.zw * vec2(-2.0, 0.0))).xyz;
        highp vec3 param_61 = A;
        highp vec3 param_62 = A;
        highp vec3 param_63 = texture(Source, coord + (params.SourceSize.zw * vec2(0.0, -2.0))).xyz;
        highp vec3 param_64 = G;
        highp vec3 param_65 = E;
        highp vec3 param_66 = E;
        highp vec3 param_67 = C;
        highp vec3 param_68 = D;
        highp vec3 param_69 = B;
        highp float dist_D_B = (((DistYCbCr(param_60, param_61) + DistYCbCr(param_62, param_63)) + DistYCbCr(param_64, param_65)) + DistYCbCr(param_66, param_67)) + (4.0 * DistYCbCr(param_68, param_69));
        highp vec3 param_70 = texture(Source, coord + (params.SourceSize.zw * vec2(-2.0, -1.0))).xyz;
        highp vec3 param_71 = D;
        highp vec3 param_72 = D;
        highp vec3 param_73 = H;
        highp vec3 param_74 = texture(Source, coord + (params.SourceSize.zw * vec2(-1.0, -2.0))).xyz;
        highp vec3 param_75 = B;
        highp vec3 param_76 = B;
        highp vec3 param_77 = F;
        highp vec3 param_78 = A;
        highp vec3 param_79 = E;
        highp float dist_A_E = (((DistYCbCr(param_70, param_71) + DistYCbCr(param_72, param_73)) + DistYCbCr(param_74, param_75)) + DistYCbCr(param_76, param_77)) + (4.0 * DistYCbCr(param_78, param_79));
        bool dominantGradient_3 = (3.599999904632568359375 * dist_D_B) < dist_A_E;
        int _918;
        if (((dist_D_B < dist_A_E) && any(notEqual(E, D))) && any(notEqual(E, B)))
        {
            int _922;
            if (dominantGradient_3)
            {
                _922 = int(params.blend_dominant);
            }
            else
            {
                _922 = int(params.blend_normal);
            }
            _918 = _922;
        }
        else
        {
            _918 = int(params.blend_none);
        }
        blendResult.x = _918;
    }
    highp vec3 res = E;
    if (blendResult.z != int(params.blend_none))
    {
        highp vec3 param_80 = F;
        highp vec3 param_81 = G;
        highp float dist_F_G = DistYCbCr(param_80, param_81);
        highp vec3 param_82 = H;
        highp vec3 param_83 = C;
        highp float dist_H_C = DistYCbCr(param_82, param_83);
        bool _967 = blendResult.z == int(params.blend_dominant);
        bool _1034;
        if (!_967)
        {
            bool _976 = blendResult.y != int(params.blend_none);
            bool _983;
            if (_976)
            {
                _983 = !IsPixEqual(E, G);
            }
            else
            {
                _983 = _976;
            }
            bool _1000;
            if (!_983)
            {
                bool _992 = blendResult.w != int(params.blend_none);
                bool _999;
                if (_992)
                {
                    _999 = !IsPixEqual(E, C);
                }
                else
                {
                    _999 = _992;
                }
                _1000 = _999;
            }
            else
            {
                _1000 = _983;
            }
            bool _1032;
            if (!_1000)
            {
                bool _1006 = IsPixEqual(G, H);
                bool _1012;
                if (_1006)
                {
                    _1012 = IsPixEqual(H, I);
                }
                else
                {
                    _1012 = _1006;
                }
                bool _1018;
                if (_1012)
                {
                    _1018 = IsPixEqual(I, F);
                }
                else
                {
                    _1018 = _1012;
                }
                bool _1024;
                if (_1018)
                {
                    _1024 = IsPixEqual(F, C);
                }
                else
                {
                    _1024 = _1018;
                }
                bool _1031;
                if (_1024)
                {
                    _1031 = !IsPixEqual(E, I);
                }
                else
                {
                    _1031 = _1024;
                }
                _1032 = _1031;
            }
            else
            {
                _1032 = _1000;
            }
            _1034 = !_1032;
        }
        else
        {
            _1034 = _967;
        }
        bool doLineBlend = _1034;
        highp vec2 origin = vec2(0.0, 0.707106769084930419921875);
        highp vec2 direction = vec2(1.0, -1.0);
        if (doLineBlend)
        {
            bool haveShallowLine = (((2.2000000476837158203125 * dist_F_G) <= dist_H_C) && any(notEqual(E, G))) && any(notEqual(D, G));
            bool haveSteepLine = (((2.2000000476837158203125 * dist_H_C) <= dist_F_G) && any(notEqual(E, C))) && any(notEqual(B, C));
            bvec2 _1077 = bvec2(haveShallowLine);
            origin = vec2(_1077.x ? vec2(0.0, 0.25).x : vec2(0.0, 0.5).x, _1077.y ? vec2(0.0, 0.25).y : vec2(0.0, 0.5).y);
            direction.x += float(haveShallowLine);
            direction.y -= float(haveSteepLine);
        }
        highp vec3 param_84 = E;
        highp vec3 param_85 = F;
        highp vec3 param_86 = E;
        highp vec3 param_87 = H;
        highp vec3 blendPix = mix(H, F, vec3(step(DistYCbCr(param_84, param_85), DistYCbCr(param_86, param_87))));
        highp vec2 param_88 = pos;
        highp vec2 param_89 = origin;
        highp vec2 param_90 = direction;
        highp vec2 param_91 = scale;
        res = mix(res, blendPix, vec3(get_left_ratio(param_88, param_89, param_90, param_91)));
    }
    if (blendResult.w != int(params.blend_none))
    {
        highp vec3 param_92 = H;
        highp vec3 param_93 = A;
        highp float dist_H_A = DistYCbCr(param_92, param_93);
        highp vec3 param_94 = D;
        highp vec3 param_95 = I;
        highp float dist_D_I = DistYCbCr(param_94, param_95);
        bool _1146 = blendResult.w == int(params.blend_dominant);
        bool _1213;
        if (!_1146)
        {
            bool _1155 = blendResult.z != int(params.blend_none);
            bool _1162;
            if (_1155)
            {
                _1162 = !IsPixEqual(E, A);
            }
            else
            {
                _1162 = _1155;
            }
            bool _1179;
            if (!_1162)
            {
                bool _1171 = blendResult.x != int(params.blend_none);
                bool _1178;
                if (_1171)
                {
                    _1178 = !IsPixEqual(E, I);
                }
                else
                {
                    _1178 = _1171;
                }
                _1179 = _1178;
            }
            else
            {
                _1179 = _1162;
            }
            bool _1211;
            if (!_1179)
            {
                bool _1185 = IsPixEqual(A, D);
                bool _1191;
                if (_1185)
                {
                    _1191 = IsPixEqual(D, G);
                }
                else
                {
                    _1191 = _1185;
                }
                bool _1197;
                if (_1191)
                {
                    _1197 = IsPixEqual(G, H);
                }
                else
                {
                    _1197 = _1191;
                }
                bool _1203;
                if (_1197)
                {
                    _1203 = IsPixEqual(H, I);
                }
                else
                {
                    _1203 = _1197;
                }
                bool _1210;
                if (_1203)
                {
                    _1210 = !IsPixEqual(E, G);
                }
                else
                {
                    _1210 = _1203;
                }
                _1211 = _1210;
            }
            else
            {
                _1211 = _1179;
            }
            _1213 = !_1211;
        }
        else
        {
            _1213 = _1146;
        }
        bool doLineBlend_1 = _1213;
        highp vec2 origin_1 = vec2(-0.707106769084930419921875, 0.0);
        highp vec2 direction_1 = vec2(1.0);
        if (doLineBlend_1)
        {
            bool haveShallowLine_1 = (((2.2000000476837158203125 * dist_H_A) <= dist_D_I) && any(notEqual(E, A))) && any(notEqual(B, A));
            bool haveSteepLine_1 = (((2.2000000476837158203125 * dist_D_I) <= dist_H_A) && any(notEqual(E, I))) && any(notEqual(F, I));
            bvec2 _1255 = bvec2(haveShallowLine_1);
            origin_1 = vec2(_1255.x ? vec2(-0.25, 0.0).x : vec2(-0.5, 0.0).x, _1255.y ? vec2(-0.25, 0.0).y : vec2(-0.5, 0.0).y);
            direction_1.y += float(haveShallowLine_1);
            direction_1.x += float(haveSteepLine_1);
        }
        origin_1 = origin_1;
        direction_1 = direction_1;
        highp vec3 param_96 = E;
        highp vec3 param_97 = D;
        highp vec3 param_98 = E;
        highp vec3 param_99 = H;
        highp vec3 blendPix_1 = mix(H, D, vec3(step(DistYCbCr(param_96, param_97), DistYCbCr(param_98, param_99))));
        highp vec2 param_100 = pos;
        highp vec2 param_101 = origin_1;
        highp vec2 param_102 = direction_1;
        highp vec2 param_103 = scale;
        res = mix(res, blendPix_1, vec3(get_left_ratio(param_100, param_101, param_102, param_103)));
    }
    if (blendResult.y != int(params.blend_none))
    {
        highp vec3 param_104 = B;
        highp vec3 param_105 = I;
        highp float dist_B_I = DistYCbCr(param_104, param_105);
        highp vec3 param_106 = F;
        highp vec3 param_107 = A;
        highp float dist_F_A = DistYCbCr(param_106, param_107);
        bool _1326 = blendResult.y == int(params.blend_dominant);
        bool _1393;
        if (!_1326)
        {
            bool _1335 = blendResult.x != int(params.blend_none);
            bool _1342;
            if (_1335)
            {
                _1342 = !IsPixEqual(E, I);
            }
            else
            {
                _1342 = _1335;
            }
            bool _1359;
            if (!_1342)
            {
                bool _1351 = blendResult.z != int(params.blend_none);
                bool _1358;
                if (_1351)
                {
                    _1358 = !IsPixEqual(E, A);
                }
                else
                {
                    _1358 = _1351;
                }
                _1359 = _1358;
            }
            else
            {
                _1359 = _1342;
            }
            bool _1391;
            if (!_1359)
            {
                bool _1365 = IsPixEqual(I, F);
                bool _1371;
                if (_1365)
                {
                    _1371 = IsPixEqual(F, C);
                }
                else
                {
                    _1371 = _1365;
                }
                bool _1377;
                if (_1371)
                {
                    _1377 = IsPixEqual(C, B);
                }
                else
                {
                    _1377 = _1371;
                }
                bool _1383;
                if (_1377)
                {
                    _1383 = IsPixEqual(B, A);
                }
                else
                {
                    _1383 = _1377;
                }
                bool _1390;
                if (_1383)
                {
                    _1390 = !IsPixEqual(E, C);
                }
                else
                {
                    _1390 = _1383;
                }
                _1391 = _1390;
            }
            else
            {
                _1391 = _1359;
            }
            _1393 = !_1391;
        }
        else
        {
            _1393 = _1326;
        }
        bool doLineBlend_2 = _1393;
        highp vec2 origin_2 = vec2(0.707106769084930419921875, 0.0);
        highp vec2 direction_2 = vec2(-1.0);
        if (doLineBlend_2)
        {
            bool haveShallowLine_2 = (((2.2000000476837158203125 * dist_B_I) <= dist_F_A) && any(notEqual(E, I))) && any(notEqual(H, I));
            bool haveSteepLine_2 = (((2.2000000476837158203125 * dist_F_A) <= dist_B_I) && any(notEqual(E, A))) && any(notEqual(D, A));
            bvec2 _1433 = bvec2(haveShallowLine_2);
            origin_2 = vec2(_1433.x ? vec2(0.25, 0.0).x : vec2(0.5, 0.0).x, _1433.y ? vec2(0.25, 0.0).y : vec2(0.5, 0.0).y);
            direction_2.y -= float(haveShallowLine_2);
            direction_2.x -= float(haveSteepLine_2);
        }
        highp vec3 param_108 = E;
        highp vec3 param_109 = B;
        highp vec3 param_110 = E;
        highp vec3 param_111 = F;
        highp vec3 blendPix_2 = mix(F, B, vec3(step(DistYCbCr(param_108, param_109), DistYCbCr(param_110, param_111))));
        highp vec2 param_112 = pos;
        highp vec2 param_113 = origin_2;
        highp vec2 param_114 = direction_2;
        highp vec2 param_115 = scale;
        res = mix(res, blendPix_2, vec3(get_left_ratio(param_112, param_113, param_114, param_115)));
    }
    if (blendResult.x != int(params.blend_none))
    {
        highp vec3 param_116 = D;
        highp vec3 param_117 = C;
        highp float dist_D_C = DistYCbCr(param_116, param_117);
        highp vec3 param_118 = B;
        highp vec3 param_119 = G;
        highp float dist_B_G = DistYCbCr(param_118, param_119);
        bool _1502 = blendResult.x == int(params.blend_dominant);
        bool _1569;
        if (!_1502)
        {
            bool _1511 = blendResult.w != int(params.blend_none);
            bool _1518;
            if (_1511)
            {
                _1518 = !IsPixEqual(E, C);
            }
            else
            {
                _1518 = _1511;
            }
            bool _1535;
            if (!_1518)
            {
                bool _1527 = blendResult.y != int(params.blend_none);
                bool _1534;
                if (_1527)
                {
                    _1534 = !IsPixEqual(E, G);
                }
                else
                {
                    _1534 = _1527;
                }
                _1535 = _1534;
            }
            else
            {
                _1535 = _1518;
            }
            bool _1567;
            if (!_1535)
            {
                bool _1541 = IsPixEqual(C, B);
                bool _1547;
                if (_1541)
                {
                    _1547 = IsPixEqual(B, A);
                }
                else
                {
                    _1547 = _1541;
                }
                bool _1553;
                if (_1547)
                {
                    _1553 = IsPixEqual(A, D);
                }
                else
                {
                    _1553 = _1547;
                }
                bool _1559;
                if (_1553)
                {
                    _1559 = IsPixEqual(D, G);
                }
                else
                {
                    _1559 = _1553;
                }
                bool _1566;
                if (_1559)
                {
                    _1566 = !IsPixEqual(E, A);
                }
                else
                {
                    _1566 = _1559;
                }
                _1567 = _1566;
            }
            else
            {
                _1567 = _1535;
            }
            _1569 = !_1567;
        }
        else
        {
            _1569 = _1502;
        }
        bool doLineBlend_3 = _1569;
        highp vec2 origin_3 = vec2(0.0, -0.707106769084930419921875);
        highp vec2 direction_3 = vec2(-1.0, 1.0);
        if (doLineBlend_3)
        {
            bool haveShallowLine_3 = (((2.2000000476837158203125 * dist_D_C) <= dist_B_G) && any(notEqual(E, C))) && any(notEqual(F, C));
            bool haveSteepLine_3 = (((2.2000000476837158203125 * dist_B_G) <= dist_D_C) && any(notEqual(E, G))) && any(notEqual(H, G));
            bvec2 _1609 = bvec2(haveShallowLine_3);
            origin_3 = vec2(_1609.x ? vec2(0.0, -0.25).x : vec2(0.0, -0.5).x, _1609.y ? vec2(0.0, -0.25).y : vec2(0.0, -0.5).y);
            direction_3.x -= float(haveShallowLine_3);
            direction_3.y += float(haveSteepLine_3);
        }
        highp vec3 param_120 = E;
        highp vec3 param_121 = B;
        highp vec3 param_122 = E;
        highp vec3 param_123 = D;
        highp vec3 blendPix_3 = mix(D, B, vec3(step(DistYCbCr(param_120, param_121), DistYCbCr(param_122, param_123))));
        highp vec2 param_124 = pos;
        highp vec2 param_125 = origin_3;
        highp vec2 param_126 = direction_3;
        highp vec2 param_127 = scale;
        res = mix(res, blendPix_3, vec3(get_left_ratio(param_124, param_125, param_126, param_127)));
    }
    FragColor = vec4(res, 1.0);
}

