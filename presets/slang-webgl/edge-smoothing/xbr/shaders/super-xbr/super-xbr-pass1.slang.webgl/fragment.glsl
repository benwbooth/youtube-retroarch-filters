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
    highp float XBR_EDGE_STR_P1;
};

uniform Push params;

uniform highp sampler2D XbrSource;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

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

highp float RGBtoYUV(highp vec3 color)
{
    return dot(color, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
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
        wp4 = 0.0;
        wp5 = 0.0;
        wp6 = 0.0;
        weight1 = 0.12963299453258514404296875;
        weight2 = 0.087534002959728240966796875;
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
            weight1 = 0.12963299453258514404296875;
            weight2 = 0.087534002959728240966796875;
        }
        else
        {
            wp1 = 8.0;
            wp2 = 0.0;
            wp3 = 0.0;
            wp4 = 0.0;
            wp5 = 0.0;
            wp6 = 0.0;
            weight1 = 0.12963299453258514404296875;
            weight2 = 0.087534002959728240966796875;
        }
    }
    highp vec2 fp = fract(vTexCoord * params.SourceSize.xy);
    highp vec2 dir = fp - vec2(0.5);
    if ((dir.x * dir.y) > 0.0)
    {
        FragColor = mix(texture(XbrSource, vTexCoord), texture(Source, vTexCoord), vec4(step(0.0, dir.x)));
    }
    else
    {
        highp vec2 _364;
        if (fp.x > 0.5)
        {
            _364 = vec2(0.5 / params.SourceSize.x, 0.0);
        }
        else
        {
            _364 = vec2(0.0, 0.5 / params.SourceSize.y);
        }
        highp vec2 g1 = _364;
        highp vec2 _381;
        if (fp.x > 0.5)
        {
            _381 = vec2(0.0, 0.5 / params.SourceSize.y);
        }
        else
        {
            _381 = vec2(0.5 / params.SourceSize.x, 0.0);
        }
        highp vec2 g2 = _381;
        highp vec4 P0_ = texture(XbrSource, vTexCoord - (g1 * 3.0));
        highp vec3 P0 = P0_.xyz;
        highp float p0 = P0_.w;
        highp vec4 P1_ = texture(Source, vTexCoord - (g2 * 3.0));
        highp vec3 P1 = P1_.xyz;
        highp float p1 = P1_.w;
        highp vec4 P2_ = texture(Source, vTexCoord + (g2 * 3.0));
        highp vec3 P2 = P2_.xyz;
        highp float p2 = P2_.w;
        highp vec4 P3_ = texture(XbrSource, vTexCoord + (g1 * 3.0));
        highp vec3 P3 = P3_.xyz;
        highp float p3 = P3_.w;
        highp vec4 B_ = texture(Source, (vTexCoord - (g1 * 2.0)) - g2);
        highp vec3 B = B_.xyz;
        highp float b = B_.w;
        highp vec4 C_ = texture(XbrSource, (vTexCoord - g1) - (g2 * 2.0));
        highp vec3 C = C_.xyz;
        highp float c = C_.w;
        highp vec4 D_ = texture(Source, (vTexCoord - (g1 * 2.0)) + g2);
        highp vec3 D = D_.xyz;
        highp float d = D_.w;
        highp vec4 E_ = texture(XbrSource, vTexCoord - g1);
        highp vec3 E = E_.xyz;
        highp float e = E_.w;
        highp vec4 F_ = texture(Source, vTexCoord - g2);
        highp vec3 F = F_.xyz;
        highp float f = F_.w;
        highp vec4 G_ = texture(XbrSource, (vTexCoord - g1) + (g2 * 2.0));
        highp vec3 G = G_.xyz;
        highp float g = G_.w;
        highp vec4 H_ = texture(Source, vTexCoord + g2);
        highp vec3 H = H_.xyz;
        highp float h = H_.w;
        highp vec4 I_ = texture(XbrSource, vTexCoord + g1);
        highp vec3 I = I_.xyz;
        highp float i = I_.w;
        highp vec4 F4_ = texture(XbrSource, (vTexCoord + g1) - (g2 * 2.0));
        highp vec3 F4 = F4_.xyz;
        highp float f4 = F4_.w;
        highp vec4 I4_ = texture(Source, (vTexCoord + (g1 * 2.0)) - g2);
        highp vec3 I4 = I4_.xyz;
        highp float i4 = I4_.w;
        highp vec4 H5_ = texture(XbrSource, (vTexCoord + g1) + (g2 * 2.0));
        highp vec3 H5 = H5_.xyz;
        highp float h5 = H5_.w;
        highp vec4 I5_ = texture(Source, (vTexCoord + (g1 * 2.0)) + g2);
        highp vec3 I5 = I5_.xyz;
        highp float i5 = I5_.w;
        highp float param = wp1;
        highp float param_1 = wp2;
        highp float param_2 = wp3;
        highp float param_3 = wp4;
        highp float param_4 = wp5;
        highp float param_5 = wp6;
        highp float param_6 = d;
        highp float param_7 = b;
        highp float param_8 = g;
        highp float param_9 = e;
        highp float param_10 = c;
        highp float param_11 = p2;
        highp float param_12 = h;
        highp float param_13 = f;
        highp float param_14 = p1;
        highp float param_15 = h5;
        highp float param_16 = i;
        highp float param_17 = f4;
        highp float param_18 = i5;
        highp float param_19 = i4;
        highp float param_20 = wp1;
        highp float param_21 = wp2;
        highp float param_22 = wp3;
        highp float param_23 = wp4;
        highp float param_24 = wp5;
        highp float param_25 = wp6;
        highp float param_26 = c;
        highp float param_27 = f4;
        highp float param_28 = b;
        highp float param_29 = f;
        highp float param_30 = i4;
        highp float param_31 = p0;
        highp float param_32 = e;
        highp float param_33 = i;
        highp float param_34 = p3;
        highp float param_35 = d;
        highp float param_36 = h;
        highp float param_37 = i5;
        highp float param_38 = g;
        highp float param_39 = h5;
        highp float d_edge = d_wd(param, param_1, param_2, param_3, param_4, param_5, param_6, param_7, param_8, param_9, param_10, param_11, param_12, param_13, param_14, param_15, param_16, param_17, param_18, param_19) - d_wd(param_20, param_21, param_22, param_23, param_24, param_25, param_26, param_27, param_28, param_29, param_30, param_31, param_32, param_33, param_34, param_35, param_36, param_37, param_38, param_39);
        highp float param_40 = wp1;
        highp float param_41 = wp2;
        highp float param_42 = wp3;
        highp float param_43 = wp4;
        highp float param_44 = wp5;
        highp float param_45 = wp6;
        highp float param_46 = f;
        highp float param_47 = i;
        highp float param_48 = e;
        highp float param_49 = h;
        highp float param_50 = c;
        highp float param_51 = i5;
        highp float param_52 = b;
        highp float param_53 = h5;
        highp float param_54 = wp1;
        highp float param_55 = wp2;
        highp float param_56 = wp3;
        highp float param_57 = wp4;
        highp float param_58 = wp5;
        highp float param_59 = wp6;
        highp float param_60 = e;
        highp float param_61 = f;
        highp float param_62 = h;
        highp float param_63 = i;
        highp float param_64 = d;
        highp float param_65 = f4;
        highp float param_66 = g;
        highp float param_67 = i4;
        highp float hv_edge = hv_wd(param_40, param_41, param_42, param_43, param_44, param_45, param_46, param_47, param_48, param_49, param_50, param_51, param_52, param_53) - hv_wd(param_54, param_55, param_56, param_57, param_58, param_59, param_60, param_61, param_62, param_63, param_64, param_65, param_66, param_67);
        highp float limits = params.XBR_EDGE_STR_P1 + 9.9999999747524270787835121154785e-07;
        highp float edge_strength = smoothstep(0.0, limits, abs(d_edge));
        highp vec4 w1;
        highp vec4 w2;
        highp vec3 c3;
        highp vec3 c4;
        if (params.MODE == 2.0)
        {
            highp float param_68 = e;
            highp float param_69 = f;
            highp float param_70 = e;
            highp float param_71 = i;
            highp float param_72 = e;
            highp float param_73 = h;
            highp float param_74 = f;
            highp float param_75 = h;
            highp float param_76 = df(param_68, param_69);
            highp float param_77 = df(param_70, param_71);
            highp float param_78 = df(param_72, param_73);
            highp float param_79 = df(param_74, param_75);
            highp float param_80 = f;
            highp float param_81 = i;
            highp float param_82 = h;
            highp float param_83 = i;
            highp float contrast = max(max4float(param_76, param_77, param_78, param_79), max(df(param_80, param_81), df(param_82, param_83))) / (e + 0.001000000047497451305389404296875);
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
        highp vec3 param_84 = E;
        highp vec3 param_85 = F;
        highp vec3 param_86 = H;
        highp vec3 param_87 = I;
        highp vec3 min_sample = min4(param_84, param_85, param_86, param_87);
        highp vec3 param_88 = E;
        highp vec3 param_89 = F;
        highp vec3 param_90 = H;
        highp vec3 param_91 = I;
        highp vec3 max_sample = max4(param_88, param_89, param_90, param_91);
        color = clamp(color, min_sample, max_sample);
        highp vec3 param_92 = color;
        FragColor = vec4(color, RGBtoYUV(param_92));
    }
}

