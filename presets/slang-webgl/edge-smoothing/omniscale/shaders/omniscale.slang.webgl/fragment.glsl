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
    bool _87 = diff.x > 0.125;
    bool _95;
    if (!_87)
    {
        _95 = diff.y > 0.02700000070035457611083984375;
    }
    else
    {
        _95 = _87;
    }
    bool _103;
    if (!_95)
    {
        _103 = diff.z > 0.0309999994933605194091796875;
    }
    else
    {
        _103 = _95;
    }
    return _103;
}

highp vec4 scale(highp sampler2D image, highp vec2 coord)
{
    highp vec2 o = vec2(1.0) / params.SourceSize.xy;
    highp vec2 texCoord = coord;
    highp vec2 p = fract(texCoord * params.SourceSize.xy);
    if (p.x > 0.5)
    {
        o.x = -o.x;
        p.x = 1.0 - p.x;
    }
    if (p.y > 0.5)
    {
        o.y = -o.y;
        p.y = 1.0 - p.y;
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
    bool _325 = (pattern & 191) == 55;
    bool _334;
    if (!_325)
    {
        _334 = (pattern & 219) == 19;
    }
    else
    {
        _334 = _325;
    }
    bool _342;
    if (_334)
    {
        highp vec4 param_16 = w1;
        highp vec4 param_17 = w5;
        _342 = is_different(param_16, param_17);
    }
    else
    {
        _342 = _334;
    }
    if (_342)
    {
        return mix(w4, w3, vec4(0.5 - p.x));
    }
    bool _356 = (pattern & 219) == 73;
    bool _365;
    if (!_356)
    {
        _365 = (pattern & 239) == 109;
    }
    else
    {
        _365 = _356;
    }
    bool _373;
    if (_365)
    {
        highp vec4 param_18 = w7;
        highp vec4 param_19 = w3;
        _373 = is_different(param_18, param_19);
    }
    else
    {
        _373 = _365;
    }
    if (_373)
    {
        return mix(w4, w1, vec4(0.5 - p.y));
    }
    bool _387 = (pattern & 11) == 11;
    bool _396;
    if (!_387)
    {
        _396 = (pattern & 254) == 74;
    }
    else
    {
        _396 = _387;
    }
    bool _404;
    if (!_396)
    {
        _404 = (pattern & 254) == 26;
    }
    else
    {
        _404 = _396;
    }
    bool _412;
    if (_404)
    {
        highp vec4 param_20 = w3;
        highp vec4 param_21 = w1;
        _412 = is_different(param_20, param_21);
    }
    else
    {
        _412 = _404;
    }
    if (_412)
    {
        return w4;
    }
    bool _421 = (pattern & 111) == 42;
    bool _430;
    if (!_421)
    {
        _430 = (pattern & 91) == 10;
    }
    else
    {
        _430 = _421;
    }
    bool _438;
    if (!_430)
    {
        _438 = (pattern & 191) == 58;
    }
    else
    {
        _438 = _430;
    }
    bool _447;
    if (!_438)
    {
        _447 = (pattern & 223) == 90;
    }
    else
    {
        _447 = _438;
    }
    bool _456;
    if (!_447)
    {
        _456 = (pattern & 159) == 138;
    }
    else
    {
        _456 = _447;
    }
    bool _464;
    if (!_456)
    {
        _464 = (pattern & 207) == 138;
    }
    else
    {
        _464 = _456;
    }
    bool _472;
    if (!_464)
    {
        _472 = (pattern & 239) == 78;
    }
    else
    {
        _472 = _464;
    }
    bool _481;
    if (!_472)
    {
        _481 = (pattern & 63) == 14;
    }
    else
    {
        _481 = _472;
    }
    bool _489;
    if (!_481)
    {
        _489 = (pattern & 251) == 90;
    }
    else
    {
        _489 = _481;
    }
    bool _497;
    if (!_489)
    {
        _497 = (pattern & 187) == 138;
    }
    else
    {
        _497 = _489;
    }
    bool _505;
    if (!_497)
    {
        _505 = (pattern & 127) == 90;
    }
    else
    {
        _505 = _497;
    }
    bool _513;
    if (!_505)
    {
        _513 = (pattern & 175) == 138;
    }
    else
    {
        _513 = _505;
    }
    bool _521;
    if (!_513)
    {
        _521 = (pattern & 235) == 138;
    }
    else
    {
        _521 = _513;
    }
    bool _529;
    if (_521)
    {
        highp vec4 param_22 = w3;
        highp vec4 param_23 = w1;
        _529 = is_different(param_22, param_23);
    }
    else
    {
        _529 = _521;
    }
    if (_529)
    {
        return mix(w4, mix(w4, w0, vec4(0.5 - p.x)), vec4(0.5 - p.y));
    }
    if ((pattern & 11) == 8)
    {
        return mix(mix(((w0 * 0.375) + (w1 * 0.25)) + (w4 * 0.375), (w4 * 0.5) + (w1 * 0.5), vec4(p.x * 2.0)), w4, vec4(p.y * 2.0));
    }
    if ((pattern & 11) == 2)
    {
        return mix(mix(((w0 * 0.375) + (w3 * 0.25)) + (w4 * 0.375), (w4 * 0.5) + (w3 * 0.5), vec4(p.y * 2.0)), w4, vec4(p.x * 2.0));
    }
    if ((pattern & 47) == 47)
    {
        highp float dist = length(p - vec2(0.5));
        highp float pixel_size = length(vec2(1.0) / (params.OutputSize.xy / params.SourceSize.xy));
        if (dist < (0.5 - (pixel_size / 2.0)))
        {
            return w4;
        }
        highp vec4 param_24 = w0;
        highp vec4 param_25 = w1;
        bool _643 = is_different(param_24, param_25);
        bool _652;
        if (!_643)
        {
            highp vec4 param_26 = w0;
            highp vec4 param_27 = w3;
            _652 = is_different(param_26, param_27);
        }
        else
        {
            _652 = _643;
        }
        highp vec4 r;
        if (_652)
        {
            r = mix(w1, w3, vec4((p.y - p.x) + 0.5));
        }
        else
        {
            r = mix(mix(((w1 * 0.375) + (w0 * 0.25)) + (w3 * 0.375), w3, vec4(p.y * 2.0)), w1, vec4(p.x * 2.0));
        }
        if (dist > (0.5 + (pixel_size / 2.0)))
        {
            return r;
        }
        return mix(w4, r, vec4(((dist - 0.5) + (pixel_size / 2.0)) / pixel_size));
    }
    bool _710 = (pattern & 191) == 55;
    bool _717;
    if (!_710)
    {
        _717 = (pattern & 219) == 19;
    }
    else
    {
        _717 = _710;
    }
    if (_717)
    {
        highp float dist_1 = p.x - (2.0 * p.y);
        highp float pixel_size_1 = length(vec2(1.0) / (params.OutputSize.xy / params.SourceSize.xy)) * 2.2360680103302001953125;
        if (dist_1 > (pixel_size_1 / 2.0))
        {
            return w1;
        }
        highp vec4 r_1 = mix(w3, w4, vec4(p.x + 0.5));
        if (dist_1 < ((-pixel_size_1) / 2.0))
        {
            return r_1;
        }
        return mix(r_1, w1, vec4((dist_1 + (pixel_size_1 / 2.0)) / pixel_size_1));
    }
    bool _778 = (pattern & 219) == 73;
    bool _785;
    if (!_778)
    {
        _785 = (pattern & 239) == 109;
    }
    else
    {
        _785 = _778;
    }
    if (_785)
    {
        highp float dist_2 = p.y - (2.0 * p.x);
        highp float pixel_size_2 = length(vec2(1.0) / (params.OutputSize.xy / params.SourceSize.xy)) * 2.2360680103302001953125;
        if ((p.y - (2.0 * p.x)) > (pixel_size_2 / 2.0))
        {
            return w3;
        }
        highp vec4 r_2 = mix(w1, w4, vec4(p.x + 0.5));
        if (dist_2 < ((-pixel_size_2) / 2.0))
        {
            return r_2;
        }
        return mix(r_2, w3, vec4((dist_2 + (pixel_size_2 / 2.0)) / pixel_size_2));
    }
    bool _851 = (pattern & 191) == 143;
    bool _859;
    if (!_851)
    {
        _859 = (pattern & 126) == 14;
    }
    else
    {
        _859 = _851;
    }
    if (_859)
    {
        highp float dist_3 = p.x + (2.0 * p.y);
        highp float pixel_size_3 = length(vec2(1.0) / (params.OutputSize.xy / params.SourceSize.xy)) * 2.2360680103302001953125;
        if (dist_3 > (1.0 + (pixel_size_3 / 2.0)))
        {
            return w4;
        }
        highp vec4 param_28 = w0;
        highp vec4 param_29 = w1;
        bool _894 = is_different(param_28, param_29);
        bool _903;
        if (!_894)
        {
            highp vec4 param_30 = w0;
            highp vec4 param_31 = w3;
            _903 = is_different(param_30, param_31);
        }
        else
        {
            _903 = _894;
        }
        highp vec4 r_3;
        if (_903)
        {
            r_3 = mix(w1, w3, vec4((p.y - p.x) + 0.5));
        }
        else
        {
            r_3 = mix(mix(((w1 * 0.375) + (w0 * 0.25)) + (w3 * 0.375), w3, vec4(p.y * 2.0)), w1, vec4(p.x * 2.0));
        }
        if (dist_3 < (1.0 - (pixel_size_3 / 2.0)))
        {
            return r_3;
        }
        return mix(r_3, w4, vec4(((dist_3 + (pixel_size_3 / 2.0)) - 1.0) / pixel_size_3));
    }
    bool _961 = (pattern & 126) == 42;
    bool _969;
    if (!_961)
    {
        _969 = (pattern & 239) == 171;
    }
    else
    {
        _969 = _961;
    }
    if (_969)
    {
        highp float dist_4 = p.y + (2.0 * p.x);
        highp float pixel_size_4 = length(vec2(1.0) / (params.OutputSize.xy / params.SourceSize.xy)) * 2.2360680103302001953125;
        if ((p.y + (2.0 * p.x)) > (1.0 + (pixel_size_4 / 2.0)))
        {
            return w4;
        }
        highp vec4 param_32 = w0;
        highp vec4 param_33 = w1;
        bool _1009 = is_different(param_32, param_33);
        bool _1018;
        if (!_1009)
        {
            highp vec4 param_34 = w0;
            highp vec4 param_35 = w3;
            _1018 = is_different(param_34, param_35);
        }
        else
        {
            _1018 = _1009;
        }
        highp vec4 r_4;
        if (_1018)
        {
            r_4 = mix(w1, w3, vec4((p.y - p.x) + 0.5));
        }
        else
        {
            r_4 = mix(mix(((w1 * 0.375) + (w0 * 0.25)) + (w3 * 0.375), w3, vec4(p.y * 2.0)), w1, vec4(p.x * 2.0));
        }
        if (dist_4 < (1.0 - (pixel_size_4 / 2.0)))
        {
            return r_4;
        }
        return mix(r_4, w4, vec4(((dist_4 + (pixel_size_4 / 2.0)) - 1.0) / pixel_size_4));
    }
    bool _1078 = (pattern & 27) == 3;
    bool _1087;
    if (!_1078)
    {
        _1087 = (pattern & 79) == 67;
    }
    else
    {
        _1087 = _1078;
    }
    bool _1096;
    if (!_1087)
    {
        _1096 = (pattern & 139) == 131;
    }
    else
    {
        _1096 = _1087;
    }
    bool _1104;
    if (!_1096)
    {
        _1104 = (pattern & 107) == 67;
    }
    else
    {
        _1104 = _1096;
    }
    if (_1104)
    {
        return mix(w4, w3, vec4(0.5 - p.x));
    }
    bool _1119 = (pattern & 75) == 9;
    bool _1127;
    if (!_1119)
    {
        _1127 = (pattern & 139) == 137;
    }
    else
    {
        _1127 = _1119;
    }
    bool _1136;
    if (!_1127)
    {
        _1136 = (pattern & 31) == 25;
    }
    else
    {
        _1136 = _1127;
    }
    bool _1144;
    if (!_1136)
    {
        _1144 = (pattern & 59) == 25;
    }
    else
    {
        _1144 = _1136;
    }
    if (_1144)
    {
        return mix(w4, w1, vec4(0.5 - p.y));
    }
    bool _1158 = (pattern & 251) == 106;
    bool _1166;
    if (!_1158)
    {
        _1166 = (pattern & 111) == 110;
    }
    else
    {
        _1166 = _1158;
    }
    bool _1174;
    if (!_1166)
    {
        _1174 = (pattern & 63) == 62;
    }
    else
    {
        _1174 = _1166;
    }
    bool _1182;
    if (!_1174)
    {
        _1182 = (pattern & 251) == 250;
    }
    else
    {
        _1182 = _1174;
    }
    bool _1190;
    if (!_1182)
    {
        _1190 = (pattern & 223) == 222;
    }
    else
    {
        _1190 = _1182;
    }
    bool _1198;
    if (!_1190)
    {
        _1198 = (pattern & 223) == 30;
    }
    else
    {
        _1198 = _1190;
    }
    if (_1198)
    {
        return mix(w4, w0, vec4(((1.0 - p.x) - p.y) / 2.0));
    }
    bool _1215 = (pattern & 79) == 75;
    bool _1222;
    if (!_1215)
    {
        _1222 = (pattern & 159) == 27;
    }
    else
    {
        _1222 = _1215;
    }
    bool _1229;
    if (!_1222)
    {
        _1229 = (pattern & 47) == 11;
    }
    else
    {
        _1229 = _1222;
    }
    bool _1237;
    if (!_1229)
    {
        _1237 = (pattern & 190) == 10;
    }
    else
    {
        _1237 = _1229;
    }
    bool _1245;
    if (!_1237)
    {
        _1245 = (pattern & 238) == 10;
    }
    else
    {
        _1245 = _1237;
    }
    bool _1252;
    if (!_1245)
    {
        _1252 = (pattern & 126) == 10;
    }
    else
    {
        _1252 = _1245;
    }
    bool _1259;
    if (!_1252)
    {
        _1259 = (pattern & 235) == 75;
    }
    else
    {
        _1259 = _1252;
    }
    bool _1266;
    if (!_1259)
    {
        _1266 = (pattern & 59) == 27;
    }
    else
    {
        _1266 = _1259;
    }
    if (_1266)
    {
        highp float dist_5 = p.x + p.y;
        highp float pixel_size_5 = length(vec2(1.0) / (params.OutputSize.xy / params.SourceSize.xy));
        if (dist_5 > (0.5 + (pixel_size_5 / 2.0)))
        {
            return w4;
        }
        highp vec4 param_36 = w0;
        highp vec4 param_37 = w1;
        bool _1299 = is_different(param_36, param_37);
        bool _1308;
        if (!_1299)
        {
            highp vec4 param_38 = w0;
            highp vec4 param_39 = w3;
            _1308 = is_different(param_38, param_39);
        }
        else
        {
            _1308 = _1299;
        }
        highp vec4 r_5;
        if (_1308)
        {
            r_5 = mix(w1, w3, vec4((p.y - p.x) + 0.5));
        }
        else
        {
            r_5 = mix(mix(((w1 * 0.375) + (w0 * 0.25)) + (w3 * 0.375), w3, vec4(p.y * 2.0)), w1, vec4(p.x * 2.0));
        }
        if (dist_5 < (0.5 - (pixel_size_5 / 2.0)))
        {
            return r_5;
        }
        return mix(r_5, w4, vec4(((dist_5 + (pixel_size_5 / 2.0)) - 0.5) / pixel_size_5));
    }
    if ((pattern & 11) == 1)
    {
        return mix(mix(w4, w3, vec4(0.5 - p.x)), mix(w1, (w1 + w3) / vec4(2.0), vec4(0.5 - p.x)), vec4(0.5 - p.y));
    }
    if ((pattern & 11) == 0)
    {
        return mix(mix(w4, w3, vec4(0.5 - p.x)), mix(w1, w0, vec4(0.5 - p.x)), vec4(0.5 - p.y));
    }
    highp float dist_6 = p.x + p.y;
    highp float pixel_size_6 = length(vec2(1.0) / (params.OutputSize.xy / params.SourceSize.xy));
    if (dist_6 > (0.5 + (pixel_size_6 / 2.0)))
    {
        return w4;
    }
    highp vec4 x0 = texture(image, texCoord + vec2((-o.x) * 2.0, (-o.y) * 2.0));
    highp vec4 x1 = texture(image, texCoord + vec2(-o.x, (-o.y) * 2.0));
    highp vec4 x2 = texture(image, texCoord + vec2(0.0, (-o.y) * 2.0));
    highp vec4 x3 = texture(image, texCoord + vec2(o.x, (-o.y) * 2.0));
    highp vec4 x4 = texture(image, texCoord + vec2((-o.x) * 2.0, -o.y));
    highp vec4 x5 = texture(image, texCoord + vec2((-o.x) * 2.0, 0.0));
    highp vec4 x6 = texture(image, texCoord + vec2((-o.x) * 2.0, o.y));
    highp vec4 param_40 = x0;
    highp vec4 param_41 = w4;
    if (is_different(param_40, param_41))
    {
        pattern |= 256;
    }
    highp vec4 param_42 = x1;
    highp vec4 param_43 = w4;
    if (is_different(param_42, param_43))
    {
        pattern |= 512;
    }
    highp vec4 param_44 = x2;
    highp vec4 param_45 = w4;
    if (is_different(param_44, param_45))
    {
        pattern |= 1024;
    }
    highp vec4 param_46 = x3;
    highp vec4 param_47 = w4;
    if (is_different(param_46, param_47))
    {
        pattern |= 2048;
    }
    highp vec4 param_48 = x4;
    highp vec4 param_49 = w4;
    if (is_different(param_48, param_49))
    {
        pattern |= 4096;
    }
    highp vec4 param_50 = x5;
    highp vec4 param_51 = w4;
    if (is_different(param_50, param_51))
    {
        pattern |= 8192;
    }
    highp vec4 param_52 = x6;
    highp vec4 param_53 = w4;
    if (is_different(param_52, param_53))
    {
        pattern |= 16384;
    }
    int diagonal_bias = -7;
    while (pattern != 0)
    {
        diagonal_bias += (pattern & 1);
        pattern = pattern >> 1;
    }
    if (diagonal_bias <= 0)
    {
        highp vec4 r_6 = mix(w1, w3, vec4((p.y - p.x) + 0.5));
        if (dist_6 < (0.5 - (pixel_size_6 / 2.0)))
        {
            return r_6;
        }
        return mix(r_6, w4, vec4(((dist_6 + (pixel_size_6 / 2.0)) - 0.5) / pixel_size_6));
    }
    return w4;
}

void main()
{
    highp vec2 param = vTexCoord;
    FragColor = scale(Source, param);
}

