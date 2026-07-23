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

void main()
{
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
    bool _234 = all(equal(E, F)) && all(equal(H, I));
    bool _247;
    if (!_234)
    {
        _247 = all(equal(E, H)) && all(equal(F, I));
    }
    else
    {
        _247 = _234;
    }
    if (!_247)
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
        int _372;
        if (((dist_H_F < dist_E_I) && any(notEqual(E, F))) && any(notEqual(E, H)))
        {
            int _376;
            if (dominantGradient)
            {
                _376 = int(params.blend_dominant);
            }
            else
            {
                _376 = int(params.blend_normal);
            }
            _372 = _376;
        }
        else
        {
            _372 = int(params.blend_none);
        }
        blendResult.z = _372;
    }
    bool _403 = all(equal(D, E)) && all(equal(G, H));
    bool _416;
    if (!_403)
    {
        _416 = all(equal(D, G)) && all(equal(E, H));
    }
    else
    {
        _416 = _403;
    }
    if (!_416)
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
        int _536;
        if (((dist_G_E > dist_D_H) && any(notEqual(E, D))) && any(notEqual(E, H)))
        {
            int _540;
            if (dominantGradient_1)
            {
                _540 = int(params.blend_dominant);
            }
            else
            {
                _540 = int(params.blend_normal);
            }
            _536 = _540;
        }
        else
        {
            _536 = int(params.blend_none);
        }
        blendResult.w = _536;
    }
    bool _566 = all(equal(B, C)) && all(equal(E, F));
    bool _579;
    if (!_566)
    {
        _579 = all(equal(B, E)) && all(equal(C, F));
    }
    else
    {
        _579 = _566;
    }
    if (!_579)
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
        int _698;
        if (((dist_E_C > dist_B_F) && any(notEqual(E, B))) && any(notEqual(E, F)))
        {
            int _702;
            if (dominantGradient_2)
            {
                _702 = int(params.blend_dominant);
            }
            else
            {
                _702 = int(params.blend_normal);
            }
            _698 = _702;
        }
        else
        {
            _698 = int(params.blend_none);
        }
        blendResult.y = _698;
    }
    bool _728 = all(equal(A, B)) && all(equal(D, E));
    bool _741;
    if (!_728)
    {
        _741 = all(equal(A, D)) && all(equal(B, E));
    }
    else
    {
        _741 = _728;
    }
    if (!_741)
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
        int _859;
        if (((dist_D_B < dist_A_E) && any(notEqual(E, D))) && any(notEqual(E, B)))
        {
            int _863;
            if (dominantGradient_3)
            {
                _863 = int(params.blend_dominant);
            }
            else
            {
                _863 = int(params.blend_normal);
            }
            _859 = _863;
        }
        else
        {
            _859 = int(params.blend_none);
        }
        blendResult.x = _859;
    }
    FragColor = vec4(blendResult);
    bool _889 = blendResult.z == int(params.blend_dominant);
    bool _965;
    if (!_889)
    {
        bool _898 = blendResult.z == int(params.blend_normal);
        bool _964;
        if (_898)
        {
            bool _906 = blendResult.y != int(params.blend_none);
            bool _913;
            if (_906)
            {
                _913 = !IsPixEqual(E, G);
            }
            else
            {
                _913 = _906;
            }
            bool _930;
            if (!_913)
            {
                bool _922 = blendResult.w != int(params.blend_none);
                bool _929;
                if (_922)
                {
                    _929 = !IsPixEqual(E, C);
                }
                else
                {
                    _929 = _922;
                }
                _930 = _929;
            }
            else
            {
                _930 = _913;
            }
            bool _962;
            if (!_930)
            {
                bool _936 = IsPixEqual(G, H);
                bool _942;
                if (_936)
                {
                    _942 = IsPixEqual(H, I);
                }
                else
                {
                    _942 = _936;
                }
                bool _948;
                if (_942)
                {
                    _948 = IsPixEqual(I, F);
                }
                else
                {
                    _948 = _942;
                }
                bool _954;
                if (_948)
                {
                    _954 = IsPixEqual(F, C);
                }
                else
                {
                    _954 = _948;
                }
                bool _961;
                if (_954)
                {
                    _961 = !IsPixEqual(E, I);
                }
                else
                {
                    _961 = _954;
                }
                _962 = _961;
            }
            else
            {
                _962 = _930;
            }
            _964 = !_962;
        }
        else
        {
            _964 = _898;
        }
        _965 = _964;
    }
    else
    {
        _965 = _889;
    }
    if (_965)
    {
        FragColor.z += 4.0;
        highp vec3 param_80 = F;
        highp vec3 param_81 = G;
        highp float dist_F_G = DistYCbCr(param_80, param_81);
        highp vec3 param_82 = H;
        highp vec3 param_83 = C;
        highp float dist_H_C = DistYCbCr(param_82, param_83);
        if ((((2.2000000476837158203125 * dist_F_G) <= dist_H_C) && any(notEqual(E, G))) && any(notEqual(D, G)))
        {
            FragColor.z += 16.0;
        }
        if ((((2.2000000476837158203125 * dist_H_C) <= dist_F_G) && any(notEqual(E, C))) && any(notEqual(B, C)))
        {
            FragColor.z += 64.0;
        }
    }
    bool _1033 = blendResult.w == int(params.blend_dominant);
    bool _1109;
    if (!_1033)
    {
        bool _1042 = blendResult.w == int(params.blend_normal);
        bool _1108;
        if (_1042)
        {
            bool _1050 = blendResult.z != int(params.blend_none);
            bool _1057;
            if (_1050)
            {
                _1057 = !IsPixEqual(E, A);
            }
            else
            {
                _1057 = _1050;
            }
            bool _1074;
            if (!_1057)
            {
                bool _1066 = blendResult.x != int(params.blend_none);
                bool _1073;
                if (_1066)
                {
                    _1073 = !IsPixEqual(E, I);
                }
                else
                {
                    _1073 = _1066;
                }
                _1074 = _1073;
            }
            else
            {
                _1074 = _1057;
            }
            bool _1106;
            if (!_1074)
            {
                bool _1080 = IsPixEqual(A, D);
                bool _1086;
                if (_1080)
                {
                    _1086 = IsPixEqual(D, G);
                }
                else
                {
                    _1086 = _1080;
                }
                bool _1092;
                if (_1086)
                {
                    _1092 = IsPixEqual(G, H);
                }
                else
                {
                    _1092 = _1086;
                }
                bool _1098;
                if (_1092)
                {
                    _1098 = IsPixEqual(H, I);
                }
                else
                {
                    _1098 = _1092;
                }
                bool _1105;
                if (_1098)
                {
                    _1105 = !IsPixEqual(E, G);
                }
                else
                {
                    _1105 = _1098;
                }
                _1106 = _1105;
            }
            else
            {
                _1106 = _1074;
            }
            _1108 = !_1106;
        }
        else
        {
            _1108 = _1042;
        }
        _1109 = _1108;
    }
    else
    {
        _1109 = _1033;
    }
    if (_1109)
    {
        FragColor.w += 4.0;
        highp vec3 param_84 = H;
        highp vec3 param_85 = A;
        highp float dist_H_A = DistYCbCr(param_84, param_85);
        highp vec3 param_86 = D;
        highp vec3 param_87 = I;
        highp float dist_D_I = DistYCbCr(param_86, param_87);
        if ((((2.2000000476837158203125 * dist_H_A) <= dist_D_I) && any(notEqual(E, A))) && any(notEqual(B, A)))
        {
            FragColor.w += 16.0;
        }
        if ((((2.2000000476837158203125 * dist_D_I) <= dist_H_A) && any(notEqual(E, I))) && any(notEqual(F, I)))
        {
            FragColor.w += 64.0;
        }
    }
    bool _1173 = blendResult.y == int(params.blend_dominant);
    bool _1249;
    if (!_1173)
    {
        bool _1182 = blendResult.y == int(params.blend_normal);
        bool _1248;
        if (_1182)
        {
            bool _1190 = blendResult.x != int(params.blend_none);
            bool _1197;
            if (_1190)
            {
                _1197 = !IsPixEqual(E, I);
            }
            else
            {
                _1197 = _1190;
            }
            bool _1214;
            if (!_1197)
            {
                bool _1206 = blendResult.z != int(params.blend_none);
                bool _1213;
                if (_1206)
                {
                    _1213 = !IsPixEqual(E, A);
                }
                else
                {
                    _1213 = _1206;
                }
                _1214 = _1213;
            }
            else
            {
                _1214 = _1197;
            }
            bool _1246;
            if (!_1214)
            {
                bool _1220 = IsPixEqual(I, F);
                bool _1226;
                if (_1220)
                {
                    _1226 = IsPixEqual(F, C);
                }
                else
                {
                    _1226 = _1220;
                }
                bool _1232;
                if (_1226)
                {
                    _1232 = IsPixEqual(C, B);
                }
                else
                {
                    _1232 = _1226;
                }
                bool _1238;
                if (_1232)
                {
                    _1238 = IsPixEqual(B, A);
                }
                else
                {
                    _1238 = _1232;
                }
                bool _1245;
                if (_1238)
                {
                    _1245 = !IsPixEqual(E, C);
                }
                else
                {
                    _1245 = _1238;
                }
                _1246 = _1245;
            }
            else
            {
                _1246 = _1214;
            }
            _1248 = !_1246;
        }
        else
        {
            _1248 = _1182;
        }
        _1249 = _1248;
    }
    else
    {
        _1249 = _1173;
    }
    if (_1249)
    {
        FragColor.y += 4.0;
        highp vec3 param_88 = B;
        highp vec3 param_89 = I;
        highp float dist_B_I = DistYCbCr(param_88, param_89);
        highp vec3 param_90 = F;
        highp vec3 param_91 = A;
        highp float dist_F_A = DistYCbCr(param_90, param_91);
        if ((((2.2000000476837158203125 * dist_B_I) <= dist_F_A) && any(notEqual(E, I))) && any(notEqual(H, I)))
        {
            FragColor.y += 16.0;
        }
        if ((((2.2000000476837158203125 * dist_F_A) <= dist_B_I) && any(notEqual(E, A))) && any(notEqual(D, A)))
        {
            FragColor.y += 64.0;
        }
    }
    bool _1313 = blendResult.x == int(params.blend_dominant);
    bool _1389;
    if (!_1313)
    {
        bool _1322 = blendResult.x == int(params.blend_normal);
        bool _1388;
        if (_1322)
        {
            bool _1330 = blendResult.w != int(params.blend_none);
            bool _1337;
            if (_1330)
            {
                _1337 = !IsPixEqual(E, C);
            }
            else
            {
                _1337 = _1330;
            }
            bool _1354;
            if (!_1337)
            {
                bool _1346 = blendResult.y != int(params.blend_none);
                bool _1353;
                if (_1346)
                {
                    _1353 = !IsPixEqual(E, G);
                }
                else
                {
                    _1353 = _1346;
                }
                _1354 = _1353;
            }
            else
            {
                _1354 = _1337;
            }
            bool _1386;
            if (!_1354)
            {
                bool _1360 = IsPixEqual(C, B);
                bool _1366;
                if (_1360)
                {
                    _1366 = IsPixEqual(B, A);
                }
                else
                {
                    _1366 = _1360;
                }
                bool _1372;
                if (_1366)
                {
                    _1372 = IsPixEqual(A, D);
                }
                else
                {
                    _1372 = _1366;
                }
                bool _1378;
                if (_1372)
                {
                    _1378 = IsPixEqual(D, G);
                }
                else
                {
                    _1378 = _1372;
                }
                bool _1385;
                if (_1378)
                {
                    _1385 = !IsPixEqual(E, A);
                }
                else
                {
                    _1385 = _1378;
                }
                _1386 = _1385;
            }
            else
            {
                _1386 = _1354;
            }
            _1388 = !_1386;
        }
        else
        {
            _1388 = _1322;
        }
        _1389 = _1388;
    }
    else
    {
        _1389 = _1313;
    }
    if (_1389)
    {
        FragColor.x += 4.0;
        highp vec3 param_92 = D;
        highp vec3 param_93 = C;
        highp float dist_D_C = DistYCbCr(param_92, param_93);
        highp vec3 param_94 = B;
        highp vec3 param_95 = G;
        highp float dist_B_G = DistYCbCr(param_94, param_95);
        if ((((2.2000000476837158203125 * dist_D_C) <= dist_B_G) && any(notEqual(E, C))) && any(notEqual(F, C)))
        {
            FragColor.x += 16.0;
        }
        if ((((2.2000000476837158203125 * dist_B_G) <= dist_D_C) && any(notEqual(E, G))) && any(notEqual(H, G)))
        {
            FragColor.x += 64.0;
        }
    }
    FragColor /= vec4(255.0);
}

