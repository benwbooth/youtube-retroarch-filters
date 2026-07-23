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
    highp float STRENGTH_PUSH;
    highp float STRENGTH_GRAD;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float max_3(highp vec4 a, highp vec4 b, highp vec4 c)
{
    return max(max(a.w, b.w), c.w);
}

highp float min_3(highp vec4 a, highp vec4 b, highp vec4 c)
{
    return min(min(a.w, b.w), c.w);
}

highp vec4 getAverage(highp vec4 cc, highp vec4 a, highp vec4 b, highp vec4 c)
{
    return (cc * (1.0 - params.STRENGTH_GRAD)) + ((((a + b) + c) / vec4(3.0)) * params.STRENGTH_GRAD);
}

void main()
{
    highp float dx = params.SourceSize.z;
    highp float dy = params.SourceSize.w;
    highp vec4 cc = texture(Source, vTexCoord);
    highp vec4 t = texture(Source, vTexCoord + vec2(0.0, -dy));
    highp vec4 tl = texture(Source, vTexCoord + vec2(-dx, -dy));
    highp vec4 tr = texture(Source, vTexCoord + vec2(dx, -dy));
    highp vec4 l = texture(Source, vTexCoord + vec2(-dx, 0.0));
    highp vec4 r = texture(Source, vTexCoord + vec2(dx, 0.0));
    highp vec4 b = texture(Source, vTexCoord + vec2(0.0, dy));
    highp vec4 bl = texture(Source, vTexCoord + vec2(-dx, dy));
    highp vec4 br = texture(Source, vTexCoord + vec2(dx, dy));
    highp vec4 lightestColor = cc;
    highp vec4 param = br;
    highp vec4 param_1 = b;
    highp vec4 param_2 = bl;
    highp float maxDark = max_3(param, param_1, param_2);
    highp vec4 param_3 = tl;
    highp vec4 param_4 = t;
    highp vec4 param_5 = tr;
    highp float minLight = min_3(param_3, param_4, param_5);
    if ((minLight > cc.w) && (minLight > maxDark))
    {
        highp vec4 param_6 = cc;
        highp vec4 param_7 = tl;
        highp vec4 param_8 = t;
        highp vec4 param_9 = tr;
        FragColor = getAverage(param_6, param_7, param_8, param_9);
        return;
    }
    else
    {
        highp vec4 param_10 = tl;
        highp vec4 param_11 = t;
        highp vec4 param_12 = tr;
        maxDark = max_3(param_10, param_11, param_12);
        highp vec4 param_13 = br;
        highp vec4 param_14 = b;
        highp vec4 param_15 = bl;
        minLight = min_3(param_13, param_14, param_15);
        if ((minLight > cc.w) && (minLight > maxDark))
        {
            highp vec4 param_16 = cc;
            highp vec4 param_17 = br;
            highp vec4 param_18 = b;
            highp vec4 param_19 = bl;
            FragColor = getAverage(param_16, param_17, param_18, param_19);
            return;
        }
    }
    highp vec4 param_20 = cc;
    highp vec4 param_21 = l;
    highp vec4 param_22 = b;
    maxDark = max_3(param_20, param_21, param_22);
    highp vec4 param_23 = r;
    highp vec4 param_24 = t;
    highp vec4 param_25 = tr;
    minLight = min_3(param_23, param_24, param_25);
    if (minLight > maxDark)
    {
        highp vec4 param_26 = cc;
        highp vec4 param_27 = r;
        highp vec4 param_28 = t;
        highp vec4 param_29 = tr;
        FragColor = getAverage(param_26, param_27, param_28, param_29);
        return;
    }
    else
    {
        highp vec4 param_30 = cc;
        highp vec4 param_31 = r;
        highp vec4 param_32 = t;
        maxDark = max_3(param_30, param_31, param_32);
        highp vec4 param_33 = bl;
        highp vec4 param_34 = l;
        highp vec4 param_35 = b;
        minLight = min_3(param_33, param_34, param_35);
        if (minLight > maxDark)
        {
            highp vec4 param_36 = cc;
            highp vec4 param_37 = bl;
            highp vec4 param_38 = l;
            highp vec4 param_39 = b;
            FragColor = getAverage(param_36, param_37, param_38, param_39);
            return;
        }
    }
    highp vec4 param_40 = l;
    highp vec4 param_41 = tl;
    highp vec4 param_42 = bl;
    maxDark = max_3(param_40, param_41, param_42);
    highp vec4 param_43 = r;
    highp vec4 param_44 = br;
    highp vec4 param_45 = tr;
    minLight = min_3(param_43, param_44, param_45);
    if ((minLight > cc.w) && (minLight > maxDark))
    {
        highp vec4 param_46 = cc;
        highp vec4 param_47 = r;
        highp vec4 param_48 = br;
        highp vec4 param_49 = tr;
        FragColor = getAverage(param_46, param_47, param_48, param_49);
        return;
    }
    else
    {
        highp vec4 param_50 = r;
        highp vec4 param_51 = br;
        highp vec4 param_52 = tr;
        maxDark = max_3(param_50, param_51, param_52);
        highp vec4 param_53 = l;
        highp vec4 param_54 = tl;
        highp vec4 param_55 = bl;
        minLight = min_3(param_53, param_54, param_55);
        if ((minLight > cc.w) && (minLight > maxDark))
        {
            highp vec4 param_56 = cc;
            highp vec4 param_57 = l;
            highp vec4 param_58 = tl;
            highp vec4 param_59 = bl;
            FragColor = getAverage(param_56, param_57, param_58, param_59);
            return;
        }
    }
    highp vec4 param_60 = cc;
    highp vec4 param_61 = l;
    highp vec4 param_62 = t;
    maxDark = max_3(param_60, param_61, param_62);
    highp vec4 param_63 = r;
    highp vec4 param_64 = br;
    highp vec4 param_65 = b;
    minLight = min_3(param_63, param_64, param_65);
    if (minLight > maxDark)
    {
        highp vec4 param_66 = cc;
        highp vec4 param_67 = r;
        highp vec4 param_68 = br;
        highp vec4 param_69 = b;
        FragColor = getAverage(param_66, param_67, param_68, param_69);
        return;
    }
    else
    {
        highp vec4 param_70 = cc;
        highp vec4 param_71 = r;
        highp vec4 param_72 = b;
        maxDark = max_3(param_70, param_71, param_72);
        highp vec4 param_73 = t;
        highp vec4 param_74 = l;
        highp vec4 param_75 = tl;
        minLight = min_3(param_73, param_74, param_75);
        if (minLight > maxDark)
        {
            highp vec4 param_76 = cc;
            highp vec4 param_77 = t;
            highp vec4 param_78 = l;
            highp vec4 param_79 = tl;
            FragColor = getAverage(param_76, param_77, param_78, param_79);
            return;
        }
    }
    FragColor = cc;
}

