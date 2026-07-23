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

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec3 rgb_to_hq_colospace(highp vec4 rgb)
{
    return vec3(((0.25 * rgb.x) + (0.25 * rgb.y)) + (0.25 * rgb.z), ((0.25 * rgb.x) - (0.0 * rgb.y)) - (0.25 * rgb.z), (((-0.125) * rgb.x) + (0.25 * rgb.y)) - (0.125 * rgb.z));
}

bool is_different(highp vec4 a, highp vec4 b)
{
    highp vec4 param = a;
    highp vec4 param_1 = b;
    highp vec3 diff = abs(rgb_to_hq_colospace(param) - rgb_to_hq_colospace(param_1));
    bool _104 = diff.x > 0.1879999935626983642578125;
    bool _112;
    if (!_104)
    {
        _112 = diff.y > 0.02700000070035457611083984375;
    }
    else
    {
        _112 = _104;
    }
    bool _120;
    if (!_112)
    {
        _120 = diff.z > 0.0309999994933605194091796875;
    }
    else
    {
        _120 = _112;
    }
    return _120;
}

highp vec4 interp_2px(highp vec4 c1, highp float w1, highp vec4 c2, highp float w2)
{
    return ((c1 * w1) + (c2 * w2)) / vec4(w1 + w2);
}

highp vec4 interp_3px(highp vec4 c1, highp float w1, highp vec4 c2, highp float w2, highp vec4 c3, highp float w3)
{
    return (((c1 * w1) + (c2 * w2)) + (c3 * w3)) / vec4((w1 + w2) + w3);
}

highp vec4 scale(highp sampler2D image, highp vec2 coord)
{
    highp vec2 o = vec2(1.0) / params.SourceSize.xy;
    highp vec2 texCoord = coord;
    highp vec2 p = fract(texCoord * params.SourceSize.xy);
    if (p.x > 0.5)
    {
        o.x = -o.x;
    }
    if (p.y > 0.5)
    {
        o.y = -o.y;
    }
    highp vec4 w0 = texture(image, texCoord + vec2(-o.x, -o.y));
    highp vec4 w1 = texture(image, texCoord + vec2(0.0, -o.y));
    highp vec4 w2 = texture(image, texCoord + vec2(o.x, -o.y));
    highp vec4 w3 = texture(image, texCoord + vec2(-o.x, 0.0));
    highp vec4 w4 = texture(image, texCoord + vec2(0.0));
    highp vec4 w5 = texture(image, texCoord + vec2(o.x, 0.0));
    highp vec4 w6 = texture(image, texCoord + vec2(-o.x, o.y));
    highp vec4 w7 = texture(image, texCoord + vec2(0.0, o.y));
    highp vec4 w8 = texture(image, texCoord + vec2(o.x, o.y));
    int pattern = 0;
    highp vec4 param = w0;
    highp vec4 param_1 = w4;
    if (is_different(param, param_1))
    {
        pattern |= 1;
    }
    highp vec4 param_2 = w1;
    highp vec4 param_3 = w4;
    if (is_different(param_2, param_3))
    {
        pattern |= 2;
    }
    highp vec4 param_4 = w2;
    highp vec4 param_5 = w4;
    if (is_different(param_4, param_5))
    {
        pattern |= 4;
    }
    highp vec4 param_6 = w3;
    highp vec4 param_7 = w4;
    if (is_different(param_6, param_7))
    {
        pattern |= 8;
    }
    highp vec4 param_8 = w5;
    highp vec4 param_9 = w4;
    if (is_different(param_8, param_9))
    {
        pattern |= 16;
    }
    highp vec4 param_10 = w6;
    highp vec4 param_11 = w4;
    if (is_different(param_10, param_11))
    {
        pattern |= 32;
    }
    highp vec4 param_12 = w7;
    highp vec4 param_13 = w4;
    if (is_different(param_12, param_13))
    {
        pattern |= 64;
    }
    highp vec4 param_14 = w8;
    highp vec4 param_15 = w4;
    if (is_different(param_14, param_15))
    {
        pattern |= 128;
    }
    bool _368 = (pattern & 191) == 55;
    bool _377;
    if (!_368)
    {
        _377 = (pattern & 219) == 19;
    }
    else
    {
        _377 = _368;
    }
    bool _385;
    if (_377)
    {
        highp vec4 param_16 = w1;
        highp vec4 param_17 = w5;
        _385 = is_different(param_16, param_17);
    }
    else
    {
        _385 = _377;
    }
    if (_385)
    {
        highp vec4 param_18 = w4;
        highp float param_19 = 3.0;
        highp vec4 param_20 = w3;
        highp float param_21 = 1.0;
        return interp_2px(param_18, param_19, param_20, param_21);
    }
    bool _400 = (pattern & 219) == 73;
    bool _409;
    if (!_400)
    {
        _409 = (pattern & 239) == 109;
    }
    else
    {
        _409 = _400;
    }
    bool _417;
    if (_409)
    {
        highp vec4 param_22 = w7;
        highp vec4 param_23 = w3;
        _417 = is_different(param_22, param_23);
    }
    else
    {
        _417 = _409;
    }
    if (_417)
    {
        highp vec4 param_24 = w4;
        highp float param_25 = 3.0;
        highp vec4 param_26 = w1;
        highp float param_27 = 1.0;
        return interp_2px(param_24, param_25, param_26, param_27);
    }
    bool _431 = (pattern & 11) == 11;
    bool _440;
    if (!_431)
    {
        _440 = (pattern & 254) == 74;
    }
    else
    {
        _440 = _431;
    }
    bool _448;
    if (!_440)
    {
        _448 = (pattern & 254) == 26;
    }
    else
    {
        _448 = _440;
    }
    bool _456;
    if (_448)
    {
        highp vec4 param_28 = w3;
        highp vec4 param_29 = w1;
        _456 = is_different(param_28, param_29);
    }
    else
    {
        _456 = _448;
    }
    if (_456)
    {
        return w4;
    }
    bool _465 = (pattern & 111) == 42;
    bool _474;
    if (!_465)
    {
        _474 = (pattern & 91) == 10;
    }
    else
    {
        _474 = _465;
    }
    bool _482;
    if (!_474)
    {
        _482 = (pattern & 191) == 58;
    }
    else
    {
        _482 = _474;
    }
    bool _491;
    if (!_482)
    {
        _491 = (pattern & 223) == 90;
    }
    else
    {
        _491 = _482;
    }
    bool _500;
    if (!_491)
    {
        _500 = (pattern & 159) == 138;
    }
    else
    {
        _500 = _491;
    }
    bool _508;
    if (!_500)
    {
        _508 = (pattern & 207) == 138;
    }
    else
    {
        _508 = _500;
    }
    bool _516;
    if (!_508)
    {
        _516 = (pattern & 239) == 78;
    }
    else
    {
        _516 = _508;
    }
    bool _525;
    if (!_516)
    {
        _525 = (pattern & 63) == 14;
    }
    else
    {
        _525 = _516;
    }
    bool _533;
    if (!_525)
    {
        _533 = (pattern & 251) == 90;
    }
    else
    {
        _533 = _525;
    }
    bool _541;
    if (!_533)
    {
        _541 = (pattern & 187) == 138;
    }
    else
    {
        _541 = _533;
    }
    bool _549;
    if (!_541)
    {
        _549 = (pattern & 127) == 90;
    }
    else
    {
        _549 = _541;
    }
    bool _557;
    if (!_549)
    {
        _557 = (pattern & 175) == 138;
    }
    else
    {
        _557 = _549;
    }
    bool _565;
    if (!_557)
    {
        _565 = (pattern & 235) == 138;
    }
    else
    {
        _565 = _557;
    }
    bool _573;
    if (_565)
    {
        highp vec4 param_30 = w3;
        highp vec4 param_31 = w1;
        _573 = is_different(param_30, param_31);
    }
    else
    {
        _573 = _565;
    }
    if (_573)
    {
        highp vec4 param_32 = w4;
        highp float param_33 = 3.0;
        highp vec4 param_34 = w0;
        highp float param_35 = 1.0;
        return interp_2px(param_32, param_33, param_34, param_35);
    }
    if ((pattern & 11) == 8)
    {
        highp vec4 param_36 = w4;
        highp float param_37 = 2.0;
        highp vec4 param_38 = w0;
        highp float param_39 = 1.0;
        highp vec4 param_40 = w1;
        highp float param_41 = 1.0;
        return interp_3px(param_36, param_37, param_38, param_39, param_40, param_41);
    }
    if ((pattern & 11) == 2)
    {
        highp vec4 param_42 = w4;
        highp float param_43 = 2.0;
        highp vec4 param_44 = w0;
        highp float param_45 = 1.0;
        highp vec4 param_46 = w3;
        highp float param_47 = 1.0;
        return interp_3px(param_42, param_43, param_44, param_45, param_46, param_47);
    }
    if ((pattern & 47) == 47)
    {
        highp vec4 param_48 = w4;
        highp float param_49 = 1.03999996185302734375;
        highp vec4 param_50 = w3;
        highp float param_51 = 1.0;
        highp vec4 param_52 = w1;
        highp float param_53 = 1.0;
        return interp_3px(param_48, param_49, param_50, param_51, param_52, param_53);
    }
    bool _637 = (pattern & 191) == 55;
    bool _644;
    if (!_637)
    {
        _644 = (pattern & 219) == 19;
    }
    else
    {
        _644 = _637;
    }
    if (_644)
    {
        highp vec4 param_54 = w4;
        highp float param_55 = 5.0;
        highp vec4 param_56 = w1;
        highp float param_57 = 2.0;
        highp vec4 param_58 = w3;
        highp float param_59 = 1.0;
        return interp_3px(param_54, param_55, param_56, param_57, param_58, param_59);
    }
    bool _661 = (pattern & 219) == 73;
    bool _668;
    if (!_661)
    {
        _668 = (pattern & 239) == 109;
    }
    else
    {
        _668 = _661;
    }
    if (_668)
    {
        highp vec4 param_60 = w4;
        highp float param_61 = 5.0;
        highp vec4 param_62 = w3;
        highp float param_63 = 2.0;
        highp vec4 param_64 = w1;
        highp float param_65 = 1.0;
        return interp_3px(param_60, param_61, param_62, param_63, param_64, param_65);
    }
    bool _686 = (pattern & 27) == 3;
    bool _695;
    if (!_686)
    {
        _695 = (pattern & 79) == 67;
    }
    else
    {
        _695 = _686;
    }
    bool _704;
    if (!_695)
    {
        _704 = (pattern & 139) == 131;
    }
    else
    {
        _704 = _695;
    }
    bool _712;
    if (!_704)
    {
        _712 = (pattern & 107) == 67;
    }
    else
    {
        _712 = _704;
    }
    if (_712)
    {
        highp vec4 param_66 = w4;
        highp float param_67 = 3.0;
        highp vec4 param_68 = w3;
        highp float param_69 = 1.0;
        return interp_2px(param_66, param_67, param_68, param_69);
    }
    bool _727 = (pattern & 75) == 9;
    bool _735;
    if (!_727)
    {
        _735 = (pattern & 139) == 137;
    }
    else
    {
        _735 = _727;
    }
    bool _744;
    if (!_735)
    {
        _744 = (pattern & 31) == 25;
    }
    else
    {
        _744 = _735;
    }
    bool _752;
    if (!_744)
    {
        _752 = (pattern & 59) == 25;
    }
    else
    {
        _752 = _744;
    }
    if (_752)
    {
        highp vec4 param_70 = w4;
        highp float param_71 = 3.0;
        highp vec4 param_72 = w1;
        highp float param_73 = 1.0;
        return interp_2px(param_70, param_71, param_72, param_73);
    }
    bool _766 = (pattern & 126) == 42;
    bool _774;
    if (!_766)
    {
        _774 = (pattern & 239) == 171;
    }
    else
    {
        _774 = _766;
    }
    bool _782;
    if (!_774)
    {
        _782 = (pattern & 191) == 143;
    }
    else
    {
        _782 = _774;
    }
    bool _789;
    if (!_782)
    {
        _789 = (pattern & 126) == 14;
    }
    else
    {
        _789 = _782;
    }
    if (_789)
    {
        highp vec4 param_74 = w4;
        highp float param_75 = 2.0;
        highp vec4 param_76 = w3;
        highp float param_77 = 3.0;
        highp vec4 param_78 = w1;
        highp float param_79 = 3.0;
        return interp_3px(param_74, param_75, param_76, param_77, param_78, param_79);
    }
    bool _806 = (pattern & 251) == 106;
    bool _814;
    if (!_806)
    {
        _814 = (pattern & 111) == 110;
    }
    else
    {
        _814 = _806;
    }
    bool _822;
    if (!_814)
    {
        _822 = (pattern & 63) == 62;
    }
    else
    {
        _822 = _814;
    }
    bool _830;
    if (!_822)
    {
        _830 = (pattern & 251) == 250;
    }
    else
    {
        _830 = _822;
    }
    bool _838;
    if (!_830)
    {
        _838 = (pattern & 223) == 222;
    }
    else
    {
        _838 = _830;
    }
    bool _846;
    if (!_838)
    {
        _846 = (pattern & 223) == 30;
    }
    else
    {
        _846 = _838;
    }
    if (_846)
    {
        highp vec4 param_80 = w4;
        highp float param_81 = 3.0;
        highp vec4 param_82 = w0;
        highp float param_83 = 1.0;
        return interp_2px(param_80, param_81, param_82, param_83);
    }
    bool _859 = (pattern & 10) == 0;
    bool _866;
    if (!_859)
    {
        _866 = (pattern & 79) == 75;
    }
    else
    {
        _866 = _859;
    }
    bool _873;
    if (!_866)
    {
        _873 = (pattern & 159) == 27;
    }
    else
    {
        _873 = _866;
    }
    bool _880;
    if (!_873)
    {
        _880 = (pattern & 47) == 11;
    }
    else
    {
        _880 = _873;
    }
    bool _888;
    if (!_880)
    {
        _888 = (pattern & 190) == 10;
    }
    else
    {
        _888 = _880;
    }
    bool _896;
    if (!_888)
    {
        _896 = (pattern & 238) == 10;
    }
    else
    {
        _896 = _888;
    }
    bool _903;
    if (!_896)
    {
        _903 = (pattern & 126) == 10;
    }
    else
    {
        _903 = _896;
    }
    bool _910;
    if (!_903)
    {
        _910 = (pattern & 235) == 75;
    }
    else
    {
        _910 = _903;
    }
    bool _917;
    if (!_910)
    {
        _917 = (pattern & 59) == 27;
    }
    else
    {
        _917 = _910;
    }
    if (_917)
    {
        highp vec4 param_84 = w4;
        highp float param_85 = 2.0;
        highp vec4 param_86 = w3;
        highp float param_87 = 1.0;
        highp vec4 param_88 = w1;
        highp float param_89 = 1.0;
        return interp_3px(param_84, param_85, param_86, param_87, param_88, param_89);
    }
    highp vec4 param_90 = w4;
    highp float param_91 = 6.0;
    highp vec4 param_92 = w3;
    highp float param_93 = 1.0;
    highp vec4 param_94 = w1;
    highp float param_95 = 1.0;
    return interp_3px(param_90, param_91, param_92, param_93, param_94, param_95);
}

void main()
{
    highp vec2 param = vTexCoord;
    FragColor = scale(Source, param);
}

