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
    highp float MODE;
    highp float XBR_EDGE_SHP;
    highp float XBR_TEXTURE_SHP;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D PassPrev2;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float RGBtoYUV(highp vec3 color)
{
    return dot(color, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
}

highp float df(highp float A, highp float B)
{
    return abs(A - B);
}

highp float d_wd(highp float wp1, highp float wp2, highp float wp3, highp float wp4, highp float wp5, highp float wp6, highp float b0, highp float b1, highp float c0, highp float c1, highp float c2, highp float d0, highp float d1, highp float d2, highp float d3, highp float e1, highp float e2, highp float e3, highp float f2, highp float f3)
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
    return (((((wp1 * (((df(param, param_1) + df(param_2, param_3)) + df(param_4, param_5)) + df(param_6, param_7))) + (wp2 * (df(param_8, param_9) + df(param_10, param_11)))) + (wp3 * (df(param_12, param_13) + df(param_14, param_15)))) + (wp4 * df(param_16, param_17))) + (wp5 * (df(param_18, param_19) + df(param_20, param_21)))) + (wp6 * (df(param_22, param_23) + df(param_24, param_25)));
}

highp float hv_wd(highp float wp1, highp float wp2, highp float wp3, highp float wp4, highp float wp5, highp float wp6, highp float i1, highp float i2, highp float i3, highp float i4, highp float e1, highp float e2, highp float e3, highp float e4)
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
    highp float param_12 = i1;
    highp float param_13 = e2;
    highp float param_14 = i3;
    highp float param_15 = e4;
    highp float param_16 = e1;
    highp float param_17 = i2;
    highp float param_18 = e3;
    highp float param_19 = i4;
    return ((wp4 * (df(param, param_1) + df(param_2, param_3))) + (wp1 * (((df(param_4, param_5) + df(param_6, param_7)) + df(param_8, param_9)) + df(param_10, param_11)))) + (wp3 * (((df(param_12, param_13) + df(param_14, param_15)) + df(param_16, param_17)) + df(param_18, param_19)));
}

highp float max4float(highp float a, highp float b, highp float c, highp float d)
{
    return max(a, max(b, max(c, d)));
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
    highp float wp1;
    highp float wp2;
    highp float wp3;
    highp float wp4;
    highp float wp5;
    highp float wp6;
    highp float weight1;
    highp float weight2;
    if (params.MODE == 1.0)
    {
        wp1 = 1.0;
        wp2 = 0.0;
        wp3 = 0.0;
        wp4 = 1.0;
        wp5 = -1.0;
        wp6 = 0.0;
        weight1 = 0.17506800591945648193359375;
        weight2 = 0.064816497266292572021484375;
    }
    else
    {
        if (params.MODE == 2.0)
        {
            wp1 = 8.0;
            wp2 = 0.0;
            wp3 = 0.0;
            wp4 = 0.0;
            wp5 = 0.0;
            wp6 = 0.0;
            weight1 = 0.17506800591945648193359375;
            weight2 = 0.064816497266292572021484375;
        }
        else
        {
            wp1 = 8.0;
            wp2 = 0.0;
            wp3 = 0.0;
            wp4 = 0.0;
            wp5 = 0.0;
            wp6 = 0.0;
            weight1 = 0.17506800591945648193359375;
            weight2 = 0.064816497266292572021484375;
        }
    }
    highp vec2 fp = fract(vTexCoord * params.SourceSize.xy);
    highp vec2 dir = fp - vec2(0.5);
    if ((dir.x * dir.y) > 0.0)
    {
        highp vec4 _348;
        if (fp.x > 0.5)
        {
            _348 = texture(Source, vTexCoord);
        }
        else
        {
            _348 = texture(PassPrev2, vTexCoord);
        }
        FragColor = _348;
    }
    else
    {
        highp vec2 _369;
        if (fp.x > 0.5)
        {
            _369 = vec2(0.5 / params.SourceSize.x, 0.0);
        }
        else
        {
            _369 = vec2(0.0, 0.5 / params.SourceSize.y);
        }
        highp vec2 g1 = _369;
        highp vec2 _386;
        if (fp.x > 0.5)
        {
            _386 = vec2(0.0, 0.5 / params.SourceSize.y);
        }
        else
        {
            _386 = vec2(0.5 / params.SourceSize.x, 0.0);
        }
        highp vec2 g2 = _386;
        highp vec3 P0 = texture(PassPrev2, vTexCoord - (g1 * 3.0)).xyz;
        highp vec3 P1 = texture(Source, vTexCoord - (g2 * 3.0)).xyz;
        highp vec3 P2 = texture(Source, vTexCoord + (g2 * 3.0)).xyz;
        highp vec3 P3 = texture(PassPrev2, vTexCoord + (g1 * 3.0)).xyz;
        highp vec3 B = texture(Source, (vTexCoord - (g1 * 2.0)) - g2).xyz;
        highp vec3 C = texture(PassPrev2, (vTexCoord - g1) - (g2 * 2.0)).xyz;
        highp vec3 D = texture(Source, (vTexCoord - (g1 * 2.0)) + g2).xyz;
        highp vec3 E = texture(PassPrev2, vTexCoord - g1).xyz;
        highp vec3 F = texture(Source, vTexCoord - g2).xyz;
        highp vec3 G = texture(PassPrev2, (vTexCoord - g1) + (g2 * 2.0)).xyz;
        highp vec3 H = texture(Source, vTexCoord + g2).xyz;
        highp vec3 I = texture(PassPrev2, vTexCoord + g1).xyz;
        highp vec3 F4 = texture(PassPrev2, (vTexCoord + g1) - (g2 * 2.0)).xyz;
        highp vec3 I4 = texture(Source, (vTexCoord + (g1 * 2.0)) - g2).xyz;
        highp vec3 H5 = texture(PassPrev2, (vTexCoord + g1) + (g2 * 2.0)).xyz;
        highp vec3 I5 = texture(Source, (vTexCoord + (g1 * 2.0)) + g2).xyz;
        highp vec3 param = B;
        highp float b = RGBtoYUV(param);
        highp vec3 param_1 = C;
        highp float c = RGBtoYUV(param_1);
        highp vec3 param_2 = D;
        highp float d = RGBtoYUV(param_2);
        highp vec3 param_3 = E;
        highp float e = RGBtoYUV(param_3);
        highp vec3 param_4 = F;
        highp float f = RGBtoYUV(param_4);
        highp vec3 param_5 = G;
        highp float g = RGBtoYUV(param_5);
        highp vec3 param_6 = H;
        highp float h = RGBtoYUV(param_6);
        highp vec3 param_7 = I;
        highp float i = RGBtoYUV(param_7);
        highp vec3 param_8 = I4;
        highp float i4 = RGBtoYUV(param_8);
        highp vec3 param_9 = P0;
        highp float p0 = RGBtoYUV(param_9);
        highp vec3 param_10 = I5;
        highp float i5 = RGBtoYUV(param_10);
        highp vec3 param_11 = P1;
        highp float p1 = RGBtoYUV(param_11);
        highp vec3 param_12 = H5;
        highp float h5 = RGBtoYUV(param_12);
        highp vec3 param_13 = P2;
        highp float p2 = RGBtoYUV(param_13);
        highp vec3 param_14 = F4;
        highp float f4 = RGBtoYUV(param_14);
        highp vec3 param_15 = P3;
        highp float p3 = RGBtoYUV(param_15);
        highp float param_16 = wp1;
        highp float param_17 = wp2;
        highp float param_18 = wp3;
        highp float param_19 = wp4;
        highp float param_20 = wp5;
        highp float param_21 = wp6;
        highp float param_22 = d;
        highp float param_23 = b;
        highp float param_24 = g;
        highp float param_25 = e;
        highp float param_26 = c;
        highp float param_27 = p2;
        highp float param_28 = h;
        highp float param_29 = f;
        highp float param_30 = p1;
        highp float param_31 = h5;
        highp float param_32 = i;
        highp float param_33 = f4;
        highp float param_34 = i5;
        highp float param_35 = i4;
        highp float param_36 = wp1;
        highp float param_37 = wp2;
        highp float param_38 = wp3;
        highp float param_39 = wp4;
        highp float param_40 = wp5;
        highp float param_41 = wp6;
        highp float param_42 = c;
        highp float param_43 = f4;
        highp float param_44 = b;
        highp float param_45 = f;
        highp float param_46 = i4;
        highp float param_47 = p0;
        highp float param_48 = e;
        highp float param_49 = i;
        highp float param_50 = p3;
        highp float param_51 = d;
        highp float param_52 = h;
        highp float param_53 = i5;
        highp float param_54 = g;
        highp float param_55 = h5;
        highp float d_edge = d_wd(param_16, param_17, param_18, param_19, param_20, param_21, param_22, param_23, param_24, param_25, param_26, param_27, param_28, param_29, param_30, param_31, param_32, param_33, param_34, param_35) - d_wd(param_36, param_37, param_38, param_39, param_40, param_41, param_42, param_43, param_44, param_45, param_46, param_47, param_48, param_49, param_50, param_51, param_52, param_53, param_54, param_55);
        highp float param_56 = wp1;
        highp float param_57 = wp2;
        highp float param_58 = wp3;
        highp float param_59 = wp4;
        highp float param_60 = wp5;
        highp float param_61 = wp6;
        highp float param_62 = f;
        highp float param_63 = i;
        highp float param_64 = e;
        highp float param_65 = h;
        highp float param_66 = c;
        highp float param_67 = i5;
        highp float param_68 = b;
        highp float param_69 = h5;
        highp float param_70 = wp1;
        highp float param_71 = wp2;
        highp float param_72 = wp3;
        highp float param_73 = wp4;
        highp float param_74 = wp5;
        highp float param_75 = wp6;
        highp float param_76 = e;
        highp float param_77 = f;
        highp float param_78 = h;
        highp float param_79 = i;
        highp float param_80 = d;
        highp float param_81 = f4;
        highp float param_82 = g;
        highp float param_83 = i4;
        highp float hv_edge = hv_wd(param_56, param_57, param_58, param_59, param_60, param_61, param_62, param_63, param_64, param_65, param_66, param_67, param_68, param_69) - hv_wd(param_70, param_71, param_72, param_73, param_74, param_75, param_76, param_77, param_78, param_79, param_80, param_81, param_82, param_83);
        highp float limits = 0.60000097751617431640625;
        highp float edge_strength = smoothstep(0.0, limits, abs(d_edge));
        highp vec4 w1;
        highp vec4 w2;
        highp vec3 c3;
        highp vec3 c4;
        if (params.MODE == 2.0)
        {
            highp float param_84 = e;
            highp float param_85 = f;
            highp float param_86 = e;
            highp float param_87 = i;
            highp float param_88 = e;
            highp float param_89 = h;
            highp float param_90 = f;
            highp float param_91 = h;
            highp float param_92 = df(param_84, param_85);
            highp float param_93 = df(param_86, param_87);
            highp float param_94 = df(param_88, param_89);
            highp float param_95 = df(param_90, param_91);
            highp float param_96 = f;
            highp float param_97 = i;
            highp float param_98 = h;
            highp float param_99 = i;
            highp float contrast = max(max4float(param_92, param_93, param_94, param_95), max(df(param_96, param_97), df(param_98, param_99))) / (e + 0.001000000047497451305389404296875);
            highp float wgt1 = weight1 * ((smoothstep(0.0, 0.60000002384185791015625, contrast) * params.XBR_EDGE_SHP) + params.XBR_TEXTURE_SHP);
            highp float wgt2 = weight2 * ((smoothstep(0.0, 0.60000002384185791015625, contrast) * params.XBR_EDGE_SHP) + params.XBR_TEXTURE_SHP);
            w1 = vec4(-wgt1, wgt1 + 0.5, wgt1 + 0.5, -wgt1);
            w2 = vec4(-wgt2, wgt2 + 0.25, wgt2 + 0.25, -wgt2);
            c3 = (mat4x3(vec3((P0 + ((D + G) * 2.0)) + P2), vec3((B + ((E + H) * 2.0)) + H5), vec3((C + ((F + I) * 2.0)) + I5), vec3((P1 + ((F4 + I4) * 2.0)) + P3)) * w2) / vec3(3.0);
            c4 = (mat4x3(vec3((P0 + ((C + B) * 2.0)) + P1), vec3((D + ((F + E) * 2.0)) + F4), vec3((G + ((I + H) * 2.0)) + I4), vec3((P2 + ((I5 + H5) * 2.0)) + P3)) * w2) / vec3(3.0);
        }
        else
        {
            w1 = vec4(-weight1, weight1 + 0.5, weight1 + 0.5, -weight1);
            w2 = vec4(-weight2, weight2 + 0.25, weight2 + 0.25, -weight2);
            c3 = mat4x3(vec3(D + G), vec3(E + H), vec3(F + I), vec3(F4 + I4)) * w2;
            c4 = mat4x3(vec3(C + B), vec3(F + E), vec3(I + H), vec3(I5 + H5)) * w2;
        }
        highp vec3 c1 = mat4x3(vec3(P2), vec3(H), vec3(F), vec3(P1)) * w1;
        highp vec3 c2 = mat4x3(vec3(P0), vec3(E), vec3(I), vec3(P3)) * w1;
        highp vec3 color = mix(mix(c1, c2, vec3(step(0.0, d_edge))), mix(c3, c4, vec3(step(0.0, hv_edge))), vec3(1.0 - edge_strength));
        highp vec3 param_100 = E;
        highp vec3 param_101 = F;
        highp vec3 param_102 = H;
        highp vec3 param_103 = I;
        highp vec3 min_sample = min4(param_100, param_101, param_102, param_103) + (mix((P2 - H) * (F - P1), (P0 - E) * (I - P3), vec3(step(0.0, d_edge))) * 0.0);
        highp vec3 param_104 = E;
        highp vec3 param_105 = F;
        highp vec3 param_106 = H;
        highp vec3 param_107 = I;
        highp vec3 max_sample = max4(param_104, param_105, param_106, param_107) - (mix((P2 - H) * (F - P1), (P0 - E) * (I - P3), vec3(step(0.0, d_edge))) * 0.0);
        color = clamp(color, min_sample, max_sample);
        FragColor = vec4(color, 1.0);
    }
}

