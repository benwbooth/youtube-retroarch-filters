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

highp vec4 getLargest(highp vec4 cc, highp vec4 lightestColor, highp vec4 a, highp vec4 b, highp vec4 c)
{
    highp vec4 newColor = (cc * (1.0 - params.STRENGTH_PUSH)) + ((((a + b) + c) / vec4(3.0)) * params.STRENGTH_PUSH);
    if (newColor.w > lightestColor.w)
    {
        return newColor;
    }
    return lightestColor;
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
        highp vec4 param_7 = lightestColor;
        highp vec4 param_8 = tl;
        highp vec4 param_9 = t;
        highp vec4 param_10 = tr;
        lightestColor = getLargest(param_6, param_7, param_8, param_9, param_10);
    }
    else
    {
        highp vec4 param_11 = tl;
        highp vec4 param_12 = t;
        highp vec4 param_13 = tr;
        maxDark = max_3(param_11, param_12, param_13);
        highp vec4 param_14 = br;
        highp vec4 param_15 = b;
        highp vec4 param_16 = bl;
        minLight = min_3(param_14, param_15, param_16);
        if ((minLight > cc.w) && (minLight > maxDark))
        {
            highp vec4 param_17 = cc;
            highp vec4 param_18 = lightestColor;
            highp vec4 param_19 = br;
            highp vec4 param_20 = b;
            highp vec4 param_21 = bl;
            lightestColor = getLargest(param_17, param_18, param_19, param_20, param_21);
        }
    }
    highp vec4 param_22 = cc;
    highp vec4 param_23 = l;
    highp vec4 param_24 = b;
    maxDark = max_3(param_22, param_23, param_24);
    highp vec4 param_25 = r;
    highp vec4 param_26 = t;
    highp vec4 param_27 = tr;
    minLight = min_3(param_25, param_26, param_27);
    if (minLight > maxDark)
    {
        highp vec4 param_28 = cc;
        highp vec4 param_29 = lightestColor;
        highp vec4 param_30 = r;
        highp vec4 param_31 = t;
        highp vec4 param_32 = tr;
        lightestColor = getLargest(param_28, param_29, param_30, param_31, param_32);
    }
    else
    {
        highp vec4 param_33 = cc;
        highp vec4 param_34 = r;
        highp vec4 param_35 = t;
        maxDark = max_3(param_33, param_34, param_35);
        highp vec4 param_36 = bl;
        highp vec4 param_37 = l;
        highp vec4 param_38 = b;
        minLight = min_3(param_36, param_37, param_38);
        if (minLight > maxDark)
        {
            highp vec4 param_39 = cc;
            highp vec4 param_40 = lightestColor;
            highp vec4 param_41 = bl;
            highp vec4 param_42 = l;
            highp vec4 param_43 = b;
            lightestColor = getLargest(param_39, param_40, param_41, param_42, param_43);
        }
    }
    highp vec4 param_44 = l;
    highp vec4 param_45 = tl;
    highp vec4 param_46 = bl;
    maxDark = max_3(param_44, param_45, param_46);
    highp vec4 param_47 = r;
    highp vec4 param_48 = br;
    highp vec4 param_49 = tr;
    minLight = min_3(param_47, param_48, param_49);
    if ((minLight > cc.w) && (minLight > maxDark))
    {
        highp vec4 param_50 = cc;
        highp vec4 param_51 = lightestColor;
        highp vec4 param_52 = r;
        highp vec4 param_53 = br;
        highp vec4 param_54 = tr;
        lightestColor = getLargest(param_50, param_51, param_52, param_53, param_54);
    }
    else
    {
        highp vec4 param_55 = r;
        highp vec4 param_56 = br;
        highp vec4 param_57 = tr;
        maxDark = max_3(param_55, param_56, param_57);
        highp vec4 param_58 = l;
        highp vec4 param_59 = tl;
        highp vec4 param_60 = bl;
        minLight = min_3(param_58, param_59, param_60);
        if ((minLight > cc.w) && (minLight > maxDark))
        {
            highp vec4 param_61 = cc;
            highp vec4 param_62 = lightestColor;
            highp vec4 param_63 = l;
            highp vec4 param_64 = tl;
            highp vec4 param_65 = bl;
            lightestColor = getLargest(param_61, param_62, param_63, param_64, param_65);
        }
    }
    highp vec4 param_66 = cc;
    highp vec4 param_67 = l;
    highp vec4 param_68 = t;
    maxDark = max_3(param_66, param_67, param_68);
    highp vec4 param_69 = r;
    highp vec4 param_70 = br;
    highp vec4 param_71 = b;
    minLight = min_3(param_69, param_70, param_71);
    if (minLight > maxDark)
    {
        highp vec4 param_72 = cc;
        highp vec4 param_73 = lightestColor;
        highp vec4 param_74 = r;
        highp vec4 param_75 = br;
        highp vec4 param_76 = b;
        lightestColor = getLargest(param_72, param_73, param_74, param_75, param_76);
    }
    else
    {
        highp vec4 param_77 = cc;
        highp vec4 param_78 = r;
        highp vec4 param_79 = b;
        maxDark = max_3(param_77, param_78, param_79);
        highp vec4 param_80 = t;
        highp vec4 param_81 = l;
        highp vec4 param_82 = tl;
        minLight = min_3(param_80, param_81, param_82);
        if (minLight > maxDark)
        {
            highp vec4 param_83 = cc;
            highp vec4 param_84 = lightestColor;
            highp vec4 param_85 = t;
            highp vec4 param_86 = l;
            highp vec4 param_87 = tl;
            lightestColor = getLargest(param_83, param_84, param_85, param_86, param_87);
        }
    }
    FragColor = lightestColor;
}

