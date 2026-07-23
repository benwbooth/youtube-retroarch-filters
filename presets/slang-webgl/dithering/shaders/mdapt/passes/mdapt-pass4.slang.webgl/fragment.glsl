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
    highp float VL;
    highp float CB;
    highp float DEBUG;
    highp float linear_gamma;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D mdapt_refpass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 TEX(highp float dx, highp float dy)
{
    if (params.linear_gamma > 0.5)
    {
        return pow(texture(Source, vTexCoord + (vec2(dx, dy) * params.SourceSize.zw)), vec4(2.2000000476837158203125));
    }
    else
    {
        return texture(Source, vTexCoord + (vec2(dx, dy) * params.SourceSize.zw));
    }
}

highp vec4 TEXt0(highp float dx, highp float dy)
{
    if (params.linear_gamma > 0.5)
    {
        return pow(texture(mdapt_refpass, vTexCoord + (vec2(dx, dy) * params.SourceSize.zw)), vec4(2.2000000476837158203125));
    }
    else
    {
        return texture(mdapt_refpass, vTexCoord + (vec2(dx, dy) * params.SourceSize.zw));
    }
}

highp vec2 or_(highp vec2 a, highp vec2 b, highp vec2 c, highp vec2 d)
{
    return max(a, max(b, max(c, d)));
}

highp vec2 and_(highp vec2 a, highp vec2 b)
{
    return min(a, b);
}

highp vec2 or_(highp vec2 a, highp vec2 b)
{
    return max(a, b);
}

bool eq(highp vec3 A, highp vec3 B)
{
    return all(equal(A, B));
}

highp float or_(highp float a, highp float b)
{
    return max(a, b);
}

highp float and_(highp float a, highp float b)
{
    return min(a, b);
}

highp float or_(highp float a, highp float b, highp float c, highp float d, highp float e, highp float f, highp float g, highp float h, highp float i)
{
    return max(a, max(b, max(c, max(d, max(e, max(f, max(g, max(h, i))))))));
}

void main()
{
    highp float param = 0.0;
    highp float param_1 = 0.0;
    highp vec4 C = TEX(param, param_1);
    highp float param_2 = 0.0;
    highp float param_3 = 0.0;
    highp vec3 c = TEXt0(param_2, param_3).xyz;
    highp float param_4 = -1.0;
    highp float param_5 = 0.0;
    highp vec2 L = TEX(param_4, param_5).xy;
    highp float param_6 = -1.0;
    highp float param_7 = 0.0;
    highp vec3 l = TEXt0(param_6, param_7).xyz;
    highp float param_8 = 1.0;
    highp float param_9 = 0.0;
    highp vec2 R = TEX(param_8, param_9).xy;
    highp float param_10 = 1.0;
    highp float param_11 = 0.0;
    highp vec3 r = TEXt0(param_10, param_11).xyz;
    highp float param_12 = 0.0;
    highp float param_13 = -1.0;
    highp vec2 U = TEX(param_12, param_13).xy;
    highp float param_14 = 0.0;
    highp float param_15 = 1.0;
    highp vec2 D = TEX(param_14, param_15).xy;
    highp float prVL = 0.0;
    highp float prCB = 0.0;
    highp vec3 fVL = vec3(0.0);
    highp vec3 fCB = vec3(0.0);
    highp vec2 param_16 = L;
    highp vec2 param_17 = R;
    highp vec2 param_18 = U;
    highp vec2 param_19 = D;
    highp vec2 param_20 = C.zw;
    highp vec2 param_21 = or_(param_16, param_17, param_18, param_19);
    highp vec2 param_22 = C.xy;
    highp vec2 param_23 = and_(param_20, param_21);
    highp vec2 _269 = or_(param_22, param_23);
    C.x = _269.x;
    C.y = _269.y;
    if (params.VL > 0.5)
    {
        highp float prSum = L.x + R.x;
        prVL = max(L.x, R.x);
        highp float _295;
        if (prVL == 0.0)
        {
            _295 = 1.0;
        }
        else
        {
            _295 = prSum / prVL;
        }
        prVL = _295;
        fVL = (((c * prVL) + (l * L.x)) + (r * R.x)) / vec3(prVL + prSum);
        prVL = C.x;
    }
    if (params.CB > 0.5)
    {
        highp float param_24 = 0.0;
        highp float param_25 = -1.0;
        highp vec3 u = TEXt0(param_24, param_25).xyz;
        highp float param_26 = 0.0;
        highp float param_27 = 1.0;
        highp vec3 d = TEXt0(param_26, param_27).xyz;
        highp vec3 param_28 = c;
        highp vec3 param_29 = l;
        highp float eqCL = float(eq(param_28, param_29));
        highp vec3 param_30 = c;
        highp vec3 param_31 = r;
        highp float eqCR = float(eq(param_30, param_31));
        highp vec3 param_32 = c;
        highp vec3 param_33 = u;
        highp float eqCU = float(eq(param_32, param_33));
        highp vec3 param_34 = c;
        highp vec3 param_35 = d;
        highp float eqCD = float(eq(param_34, param_35));
        highp float param_36 = U.y;
        highp float param_37 = eqCU;
        highp float prU = or_(param_36, param_37);
        highp float param_38 = D.y;
        highp float param_39 = eqCD;
        highp float prD = or_(param_38, param_39);
        highp float param_40 = L.y;
        highp float param_41 = eqCL;
        highp float prL = or_(param_40, param_41);
        highp float param_42 = R.y;
        highp float param_43 = eqCR;
        highp float prR = or_(param_42, param_43);
        highp float prSum_1 = ((prU + prD) + prL) + prR;
        prCB = max(prL, max(prR, max(prU, prD)));
        highp float _412;
        if (prCB == 0.0)
        {
            _412 = 1.0;
        }
        else
        {
            _412 = prSum_1 / prCB;
        }
        prCB = _412;
        fCB = (((((c * prCB) + (u * prU)) + (d * prD)) + (l * prL)) + (r * prR)) / vec3(prCB + prSum_1);
        highp float param_44 = -1.0;
        highp float param_45 = -1.0;
        highp float UL = TEX(param_44, param_45).y;
        highp float param_46 = -1.0;
        highp float param_47 = -1.0;
        highp vec3 ul = TEXt0(param_46, param_47).xyz;
        highp float param_48 = 1.0;
        highp float param_49 = -1.0;
        highp float UR = TEX(param_48, param_49).y;
        highp float param_50 = 1.0;
        highp float param_51 = -1.0;
        highp vec3 ur = TEXt0(param_50, param_51).xyz;
        highp float param_52 = -1.0;
        highp float param_53 = 1.0;
        highp float DL = TEX(param_52, param_53).y;
        highp float param_54 = -1.0;
        highp float param_55 = 1.0;
        highp vec3 dl = TEXt0(param_54, param_55).xyz;
        highp float param_56 = 1.0;
        highp float param_57 = 1.0;
        highp float DR = TEX(param_56, param_57).y;
        highp float param_58 = 1.0;
        highp float param_59 = 1.0;
        highp vec3 dr = TEXt0(param_58, param_59).xyz;
        highp float param_60 = L.y;
        highp float param_61 = eqCL;
        highp float param_62 = R.y;
        highp float param_63 = eqCR;
        highp float param_64 = U.y;
        highp float param_65 = eqCU;
        highp float param_66 = D.y;
        highp float param_67 = eqCD;
        highp vec3 param_68 = c;
        highp vec3 param_69 = ul;
        highp float param_70 = UL;
        highp float param_71 = float(eq(param_68, param_69));
        highp vec3 param_72 = c;
        highp vec3 param_73 = ur;
        highp float param_74 = UR;
        highp float param_75 = float(eq(param_72, param_73));
        highp vec3 param_76 = c;
        highp vec3 param_77 = dl;
        highp float param_78 = DL;
        highp float param_79 = float(eq(param_76, param_77));
        highp vec3 param_80 = c;
        highp vec3 param_81 = dr;
        highp float param_82 = DR;
        highp float param_83 = float(eq(param_80, param_81));
        highp float param_84 = C.y;
        highp float param_85 = and_(param_60, param_61);
        highp float param_86 = and_(param_62, param_63);
        highp float param_87 = and_(param_64, param_65);
        highp float param_88 = and_(param_66, param_67);
        highp float param_89 = and_(param_70, param_71);
        highp float param_90 = and_(param_74, param_75);
        highp float param_91 = and_(param_78, param_79);
        highp float param_92 = and_(param_82, param_83);
        prCB = or_(param_84, param_85, param_86, param_87, param_88, param_89, param_90, param_91, param_92);
    }
    if (params.DEBUG > 0.5)
    {
        FragColor = vec4(prVL, prCB, 0.0, 0.0);
    }
    highp vec4 _575;
    if (prCB >= prVL)
    {
        _575 = vec4(mix(c, fCB, vec3(prCB)), 1.0);
    }
    else
    {
        _575 = vec4(mix(c, fVL, vec3(prVL)), 1.0);
    }
    highp vec4 final = _575;
    highp vec4 _601;
    if (params.linear_gamma > 0.5)
    {
        _601 = pow(final, vec4(0.4545454680919647216796875));
    }
    else
    {
        _601 = final;
    }
    FragColor = _601;
}

