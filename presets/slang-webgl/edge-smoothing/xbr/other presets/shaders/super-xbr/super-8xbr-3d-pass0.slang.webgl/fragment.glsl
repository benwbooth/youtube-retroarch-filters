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
    highp float XBR_EDGE_STR;
    highp float XBR_WEIGHT;
    highp float XBR_ANTI_RINGING;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 reduce4(highp vec3 A, highp vec3 B, highp vec3 C, highp vec3 D)
{
    return vec3(65536.0, 255.0, 1.0) * mat4x3(vec3(A), vec3(B), vec3(C), vec3(D));
}

highp float RGBtoYUV(highp vec3 color)
{
    return dot(color, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
}

highp float df(highp float A, highp float B)
{
    return abs(A - B);
}

highp float d_wd(highp float b0, highp float b1, highp float c0, highp float c1, highp float c2, highp float d0, highp float d1, highp float d2, highp float d3, highp float e1, highp float e2, highp float e3, highp float f2, highp float f3)
{
    highp float param = c1;
    highp float param_1 = c2;
    highp float param_2 = c1;
    highp float param_3 = c0;
    highp float param_4 = e2;
    highp float param_5 = e1;
    highp float param_6 = e2;
    highp float param_7 = e3;
    highp float param_8 = d2;
    highp float param_9 = d3;
    highp float param_10 = d0;
    highp float param_11 = d1;
    highp float param_12 = d1;
    highp float param_13 = d3;
    highp float param_14 = d0;
    highp float param_15 = d2;
    highp float param_16 = d1;
    highp float param_17 = d2;
    highp float param_18 = c0;
    highp float param_19 = c2;
    highp float param_20 = e1;
    highp float param_21 = e3;
    highp float param_22 = b0;
    highp float param_23 = b1;
    highp float param_24 = f2;
    highp float param_25 = f3;
    return (((((2.0 * (((df(param, param_1) + df(param_2, param_3)) + df(param_4, param_5)) + df(param_6, param_7))) + (1.0 * (df(param_8, param_9) + df(param_10, param_11)))) + ((-1.0) * (df(param_12, param_13) + df(param_14, param_15)))) + (4.0 * df(param_16, param_17))) + ((-1.0) * (df(param_18, param_19) + df(param_20, param_21)))) + (1.0 * (df(param_22, param_23) + df(param_24, param_25)));
}

highp float hv_wd(highp float i1, highp float i2, highp float i3, highp float i4, highp float e1, highp float e2, highp float e3, highp float e4)
{
    highp float param = i1;
    highp float param_1 = i2;
    highp float param_2 = i3;
    highp float param_3 = i4;
    highp float param_4 = i1;
    highp float param_5 = e1;
    highp float param_6 = i2;
    highp float param_7 = e2;
    highp float param_8 = i3;
    highp float param_9 = e3;
    highp float param_10 = i4;
    highp float param_11 = e4;
    return (4.0 * (df(param, param_1) + df(param_2, param_3))) + (2.0 * (((df(param_4, param_5) + df(param_6, param_7)) + df(param_8, param_9)) + df(param_10, param_11)));
}

bool eq(highp float A, highp float B)
{
    highp float param = A;
    highp float param_1 = B;
    return df(param, param_1) < 15.0;
}

highp vec3 min4(highp vec3 a, highp vec3 b, highp vec3 c, highp vec3 d)
{
    return min(a, min(b, min(c, d)));
}

highp vec3 max4(highp vec3 a, highp vec3 b, highp vec3 c, highp vec3 d)
{
    return max(a, max(b, max(c, d)));
}

void main()
{
    if (any(lessThan(fract((vTexCoord * params.SourceSize.xy) / vec2(8.0)), vec2(0.5))))
    {
        FragColor = texture(Source, vTexCoord);
    }
    else
    {
        highp vec2 tex = ((floor((vTexCoord * params.SourceSize.xy) / vec2(8.0)) + vec2(0.5)) * 8.0) * params.SourceSize.zw;
        highp vec2 g1 = vec2(8.0 / params.SourceSize.x, 0.0);
        highp vec2 g2 = vec2(0.0, 8.0 / params.SourceSize.y);
        highp vec3 P0 = texture(Source, (vTexCoord - g1) - g2).xyz;
        highp vec3 P1 = texture(Source, (vTexCoord + (g1 * 2.0)) - g2).xyz;
        highp vec3 P2 = texture(Source, (vTexCoord - g1) + (g2 * 2.0)).xyz;
        highp vec3 P3 = texture(Source, (vTexCoord + (g1 * 2.0)) + (g2 * 2.0)).xyz;
        highp vec3 B = texture(Source, vTexCoord - g2).xyz;
        highp vec3 C = texture(Source, (vTexCoord + g1) - g2).xyz;
        highp vec3 D = texture(Source, vTexCoord - g1).xyz;
        highp vec3 E = texture(Source, vTexCoord).xyz;
        highp vec3 F = texture(Source, vTexCoord + g1).xyz;
        highp vec3 G = texture(Source, (vTexCoord - g1) + g2).xyz;
        highp vec3 H = texture(Source, vTexCoord + g2).xyz;
        highp vec3 I = texture(Source, (vTexCoord + g1) + g2).xyz;
        highp vec3 F4 = texture(Source, vTexCoord + (g1 * 2.0)).xyz;
        highp vec3 I4 = texture(Source, (vTexCoord + g2) + (g1 * 2.0)).xyz;
        highp vec3 H5 = texture(Source, vTexCoord + (g2 * 2.0)).xyz;
        highp vec3 I5 = texture(Source, (vTexCoord + (g2 * 2.0)) + g1).xyz;
        highp vec3 F6 = texture(Source, ((tex + g1) + (g1 * 0.25)) + (g2 * 0.25)).xyz;
        highp vec3 F7 = texture(Source, ((tex + g1) + (g1 * 0.25)) - (g2 * 0.25)).xyz;
        highp vec3 F8 = texture(Source, ((tex + g1) - (g1 * 0.25)) - (g2 * 0.25)).xyz;
        highp vec3 F9 = texture(Source, ((tex + g1) - (g1 * 0.25)) + (g2 * 0.25)).xyz;
        highp vec3 H6 = texture(Source, ((tex + (g1 * 0.25)) + (g2 * 0.25)) + g2).xyz;
        highp vec3 H7 = texture(Source, ((tex + (g1 * 0.25)) - (g2 * 0.25)) + g2).xyz;
        highp vec3 H8 = texture(Source, ((tex - (g1 * 0.25)) - (g2 * 0.25)) + g2).xyz;
        highp vec3 H9 = texture(Source, ((tex - (g1 * 0.25)) + (g2 * 0.25)) + g2).xyz;
        highp vec3 param = F6;
        highp vec3 param_1 = F7;
        highp vec3 param_2 = F8;
        highp vec3 param_3 = F9;
        highp vec4 f0 = reduce4(param, param_1, param_2, param_3);
        highp vec3 param_4 = H6;
        highp vec3 param_5 = H7;
        highp vec3 param_6 = H8;
        highp vec3 param_7 = H9;
        highp vec4 h0 = reduce4(param_4, param_5, param_6, param_7);
        bool _607 = all(equal(f0.xyz, f0.yzw));
        bool _616;
        if (_607)
        {
            _616 = all(equal(h0.xyz, h0.yzw));
        }
        else
        {
            _616 = _607;
        }
        bool block_3d = _616;
        highp vec3 param_8 = B;
        highp float b = RGBtoYUV(param_8);
        highp vec3 param_9 = C;
        highp float c = RGBtoYUV(param_9);
        highp vec3 param_10 = D;
        highp float d = RGBtoYUV(param_10);
        highp vec3 param_11 = E;
        highp float e = RGBtoYUV(param_11);
        highp vec3 param_12 = F;
        highp float f = RGBtoYUV(param_12);
        highp vec3 param_13 = G;
        highp float g = RGBtoYUV(param_13);
        highp vec3 param_14 = H;
        highp float h = RGBtoYUV(param_14);
        highp vec3 param_15 = I;
        highp float i = RGBtoYUV(param_15);
        highp vec3 param_16 = I4;
        highp float i4 = RGBtoYUV(param_16);
        highp vec3 param_17 = P0;
        highp float p0 = RGBtoYUV(param_17);
        highp vec3 param_18 = I5;
        highp float i5 = RGBtoYUV(param_18);
        highp vec3 param_19 = P1;
        highp float p1 = RGBtoYUV(param_19);
        highp vec3 param_20 = H5;
        highp float h5 = RGBtoYUV(param_20);
        highp vec3 param_21 = P2;
        highp float p2 = RGBtoYUV(param_21);
        highp vec3 param_22 = F4;
        highp float f4 = RGBtoYUV(param_22);
        highp vec3 param_23 = P3;
        highp float p3 = RGBtoYUV(param_23);
        highp float param_24 = d;
        highp float param_25 = b;
        highp float param_26 = g;
        highp float param_27 = e;
        highp float param_28 = c;
        highp float param_29 = p2;
        highp float param_30 = h;
        highp float param_31 = f;
        highp float param_32 = p1;
        highp float param_33 = h5;
        highp float param_34 = i;
        highp float param_35 = f4;
        highp float param_36 = i5;
        highp float param_37 = i4;
        highp float param_38 = c;
        highp float param_39 = f4;
        highp float param_40 = b;
        highp float param_41 = f;
        highp float param_42 = i4;
        highp float param_43 = p0;
        highp float param_44 = e;
        highp float param_45 = i;
        highp float param_46 = p3;
        highp float param_47 = d;
        highp float param_48 = h;
        highp float param_49 = i5;
        highp float param_50 = g;
        highp float param_51 = h5;
        highp float d_edge = d_wd(param_24, param_25, param_26, param_27, param_28, param_29, param_30, param_31, param_32, param_33, param_34, param_35, param_36, param_37) - d_wd(param_38, param_39, param_40, param_41, param_42, param_43, param_44, param_45, param_46, param_47, param_48, param_49, param_50, param_51);
        highp float param_52 = f;
        highp float param_53 = i;
        highp float param_54 = e;
        highp float param_55 = h;
        highp float param_56 = c;
        highp float param_57 = i5;
        highp float param_58 = b;
        highp float param_59 = h5;
        highp float param_60 = e;
        highp float param_61 = f;
        highp float param_62 = h;
        highp float param_63 = i;
        highp float param_64 = d;
        highp float param_65 = f4;
        highp float param_66 = g;
        highp float param_67 = i4;
        highp float hv_edge = hv_wd(param_52, param_53, param_54, param_55, param_56, param_57, param_58, param_59) - hv_wd(param_60, param_61, param_62, param_63, param_64, param_65, param_66, param_67);
        highp float limits = params.XBR_EDGE_STR + 9.9999999747524270787835121154785e-07;
        highp float edge_strength = smoothstep(0.0, limits, abs(d_edge));
        highp vec4 w1 = vec4(-((params.XBR_WEIGHT * 1.296329975128173828125) / 10.0), ((params.XBR_WEIGHT * 1.296329975128173828125) / 10.0) + 0.5, ((params.XBR_WEIGHT * 1.296329975128173828125) / 10.0) + 0.5, -((params.XBR_WEIGHT * 1.296329975128173828125) / 10.0));
        highp vec4 w2 = vec4(-(((params.XBR_WEIGHT * 1.75067996978759765625) / 10.0) / 2.0), (((params.XBR_WEIGHT * 1.75067996978759765625) / 10.0) / 2.0) + 0.25, (((params.XBR_WEIGHT * 1.75067996978759765625) / 10.0) / 2.0) + 0.25, -(((params.XBR_WEIGHT * 1.75067996978759765625) / 10.0) / 2.0));
        highp vec3 c1 = mat4x3(vec3(P2), vec3(H), vec3(F), vec3(P1)) * w1;
        highp vec3 c2 = mat4x3(vec3(P0), vec3(E), vec3(I), vec3(P3)) * w1;
        highp vec3 c3 = mat4x3(vec3(D + G), vec3(E + H), vec3(F + I), vec3(F4 + I4)) * w2;
        highp vec3 c4 = mat4x3(vec3(C + B), vec3(F + E), vec3(I + H), vec3(I5 + H5)) * w2;
        bool _959 = (e != f) && (e != h);
        bool _1060;
        if (_959)
        {
            highp float param_68 = f;
            highp float param_69 = b;
            bool _967 = !eq(param_68, param_69);
            bool _976;
            if (_967)
            {
                highp float param_70 = f;
                highp float param_71 = c;
                _976 = !eq(param_70, param_71);
            }
            else
            {
                _976 = _967;
            }
            bool _995;
            if (!_976)
            {
                highp float param_72 = h;
                highp float param_73 = d;
                bool _985 = !eq(param_72, param_73);
                bool _994;
                if (_985)
                {
                    highp float param_74 = h;
                    highp float param_75 = g;
                    _994 = !eq(param_74, param_75);
                }
                else
                {
                    _994 = _985;
                }
                _995 = _994;
            }
            else
            {
                _995 = _976;
            }
            bool _1041;
            if (!_995)
            {
                highp float param_76 = e;
                highp float param_77 = i;
                bool _1003 = eq(param_76, param_77);
                bool _1040;
                if (_1003)
                {
                    highp float param_78 = f;
                    highp float param_79 = f4;
                    bool _1011 = !eq(param_78, param_79);
                    bool _1020;
                    if (_1011)
                    {
                        highp float param_80 = f;
                        highp float param_81 = i4;
                        _1020 = !eq(param_80, param_81);
                    }
                    else
                    {
                        _1020 = _1011;
                    }
                    bool _1039;
                    if (!_1020)
                    {
                        highp float param_82 = h;
                        highp float param_83 = h5;
                        bool _1029 = !eq(param_82, param_83);
                        bool _1038;
                        if (_1029)
                        {
                            highp float param_84 = h;
                            highp float param_85 = i5;
                            _1038 = !eq(param_84, param_85);
                        }
                        else
                        {
                            _1038 = _1029;
                        }
                        _1039 = _1038;
                    }
                    else
                    {
                        _1039 = _1020;
                    }
                    _1040 = _1039;
                }
                else
                {
                    _1040 = _1003;
                }
                _1041 = _1040;
            }
            else
            {
                _1041 = _995;
            }
            bool _1050;
            if (!_1041)
            {
                highp float param_86 = e;
                highp float param_87 = g;
                _1050 = eq(param_86, param_87);
            }
            else
            {
                _1050 = _1041;
            }
            bool _1059;
            if (!_1050)
            {
                highp float param_88 = e;
                highp float param_89 = c;
                _1059 = eq(param_88, param_89);
            }
            else
            {
                _1059 = _1050;
            }
            _1060 = _1059;
        }
        else
        {
            _1060 = _959;
        }
        bool ir_lv1 = _1060;
        highp vec3 color = mix(mix(c1, c2, vec3(step(0.0, d_edge))), mix(c3, c4, vec3(step(0.0, hv_edge))), vec3(1.0 - edge_strength));
        highp vec3 param_90 = E;
        highp vec3 param_91 = F;
        highp vec3 param_92 = H;
        highp vec3 param_93 = I;
        highp vec3 min_sample = min4(param_90, param_91, param_92, param_93) + (mix((P2 - H) * (F - P1), (P0 - E) * (I - P3), vec3(step(0.0, d_edge))) * (1.0 - params.XBR_ANTI_RINGING));
        highp vec3 param_94 = E;
        highp vec3 param_95 = F;
        highp vec3 param_96 = H;
        highp vec3 param_97 = I;
        highp vec3 max_sample = max4(param_94, param_95, param_96, param_97) - (mix((P2 - H) * (F - P1), (P0 - E) * (I - P3), vec3(step(0.0, d_edge))) * (1.0 - params.XBR_ANTI_RINGING));
        color = clamp(color, min_sample, max_sample);
        bvec3 _1152 = bvec3(block_3d);
        color = vec3(_1152.x ? color.x : E.x, _1152.y ? color.y : E.y, _1152.z ? color.z : E.z);
        FragColor = vec4(color, 1.0);
    }
}

