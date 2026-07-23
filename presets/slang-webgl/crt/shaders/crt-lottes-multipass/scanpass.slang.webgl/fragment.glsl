#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    highp float hardScan;
    highp float hardPix;
    highp float warpX;
    highp float warpY;
    highp float maskDark;
    highp float maskLight;
    highp float scaleInLinearGamma;
    highp float shadowMask;
    highp float brightBoost;
    highp float hardBloomScan;
    highp float hardBloomPix;
    highp float bloomAmount;
    highp float shape;
};

uniform Push param;

uniform highp sampler2D Reference;
uniform highp sampler2D BloomPass;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 Warp(inout highp vec2 pos)
{
    pos = (pos * 2.0) - vec2(1.0);
    pos *= vec2(1.0 + ((pos.y * pos.y) * param.warpX), 1.0 + ((pos.x * pos.x) * param.warpY));
    return (pos * 0.5) + vec2(0.5);
}

highp float ToLinear1(highp float c)
{
    if (param.scaleInLinearGamma == 0.0)
    {
        return c;
    }
    highp float _82;
    if (c <= 0.040449999272823333740234375)
    {
        _82 = c / 12.9200000762939453125;
    }
    else
    {
        _82 = pow((c + 0.054999999701976776123046875) / 1.05499994754791259765625, 2.400000095367431640625);
    }
    return _82;
}

highp vec3 ToLinear(highp vec3 c)
{
    if (param.scaleInLinearGamma == 0.0)
    {
        return c;
    }
    highp float param_1 = c.x;
    highp float param_2 = c.y;
    highp float param_3 = c.z;
    return vec3(ToLinear1(param_1), ToLinear1(param_2), ToLinear1(param_3));
}

highp vec3 Fetch(inout highp vec2 pos, highp vec2 off)
{
    pos = (floor((pos * global.SourceSize.xy) + off) + vec2(0.5)) / global.SourceSize.xy;
    highp vec3 param_1 = texture(Reference, pos).xyz * param.brightBoost;
    return ToLinear(param_1);
}

highp vec2 Dist(inout highp vec2 pos)
{
    pos *= global.SourceSize.xy;
    return -((pos - floor(pos)) - vec2(0.5));
}

highp float Gaus(highp float pos, highp float scale)
{
    return exp2(scale * pow(abs(pos), param.shape));
}

highp vec3 Horz3(highp vec2 pos, highp float off)
{
    highp vec2 param_1 = pos;
    highp vec2 param_2 = vec2(-1.0, off);
    highp vec3 _240 = Fetch(param_1, param_2);
    highp vec3 b = _240;
    highp vec2 param_3 = pos;
    highp vec2 param_4 = vec2(0.0, off);
    highp vec3 _247 = Fetch(param_3, param_4);
    highp vec3 c = _247;
    highp vec2 param_5 = pos;
    highp vec2 param_6 = vec2(1.0, off);
    highp vec3 _255 = Fetch(param_5, param_6);
    highp vec3 d = _255;
    highp vec2 param_7 = pos;
    highp vec2 _259 = Dist(param_7);
    highp float dst = _259.x;
    highp float scale = param.hardPix;
    highp float param_8 = dst - 1.0;
    highp float param_9 = scale;
    highp float wb = Gaus(param_8, param_9);
    highp float param_10 = dst + 0.0;
    highp float param_11 = scale;
    highp float wc = Gaus(param_10, param_11);
    highp float param_12 = dst + 1.0;
    highp float param_13 = scale;
    highp float wd = Gaus(param_12, param_13);
    return (((b * wb) + (c * wc)) + (d * wd)) / vec3((wb + wc) + wd);
}

highp vec3 Horz5(highp vec2 pos, highp float off)
{
    highp vec2 param_1 = pos;
    highp vec2 param_2 = vec2(-2.0, off);
    highp vec3 _313 = Fetch(param_1, param_2);
    highp vec3 a = _313;
    highp vec2 param_3 = pos;
    highp vec2 param_4 = vec2(-1.0, off);
    highp vec3 _320 = Fetch(param_3, param_4);
    highp vec3 b = _320;
    highp vec2 param_5 = pos;
    highp vec2 param_6 = vec2(0.0, off);
    highp vec3 _327 = Fetch(param_5, param_6);
    highp vec3 c = _327;
    highp vec2 param_7 = pos;
    highp vec2 param_8 = vec2(1.0, off);
    highp vec3 _334 = Fetch(param_7, param_8);
    highp vec3 d = _334;
    highp vec2 param_9 = pos;
    highp vec2 param_10 = vec2(2.0, off);
    highp vec3 _342 = Fetch(param_9, param_10);
    highp vec3 e = _342;
    highp vec2 param_11 = pos;
    highp vec2 _346 = Dist(param_11);
    highp float dst = _346.x;
    highp float scale = param.hardPix;
    highp float param_12 = dst - 2.0;
    highp float param_13 = scale;
    highp float wa = Gaus(param_12, param_13);
    highp float param_14 = dst - 1.0;
    highp float param_15 = scale;
    highp float wb = Gaus(param_14, param_15);
    highp float param_16 = dst + 0.0;
    highp float param_17 = scale;
    highp float wc = Gaus(param_16, param_17);
    highp float param_18 = dst + 1.0;
    highp float param_19 = scale;
    highp float wd = Gaus(param_18, param_19);
    highp float param_20 = dst + 2.0;
    highp float param_21 = scale;
    highp float we = Gaus(param_20, param_21);
    return (((((a * wa) + (b * wb)) + (c * wc)) + (d * wd)) + (e * we)) / vec3((((wa + wb) + wc) + wd) + we);
}

highp float Scan(highp vec2 pos, highp float off)
{
    highp vec2 param_1 = pos;
    highp vec2 _421 = Dist(param_1);
    highp float dst = _421.y;
    highp float param_2 = dst + off;
    highp float param_3 = param.hardScan;
    return Gaus(param_2, param_3);
}

highp vec3 Tri(highp vec2 pos)
{
    highp vec2 param_1 = pos;
    highp float param_2 = -1.0;
    highp vec3 a = Horz3(param_1, param_2);
    highp vec2 param_3 = pos;
    highp float param_4 = 0.0;
    highp vec3 b = Horz5(param_3, param_4);
    highp vec2 param_5 = pos;
    highp float param_6 = 1.0;
    highp vec3 c = Horz3(param_5, param_6);
    highp vec2 param_7 = pos;
    highp float param_8 = -1.0;
    highp float wa = Scan(param_7, param_8);
    highp vec2 param_9 = pos;
    highp float param_10 = 0.0;
    highp float wb = Scan(param_9, param_10);
    highp vec2 param_11 = pos;
    highp float param_12 = 1.0;
    highp float wc = Scan(param_11, param_12);
    return ((a * wa) + (b * wb)) + (c * wc);
}

highp vec3 Mask(inout highp vec2 pos)
{
    highp vec3 mask = vec3(param.maskDark, param.maskDark, param.maskDark);
    if (param.shadowMask == 1.0)
    {
        highp float line = param.maskLight;
        highp float odd = 0.0;
        if (fract(pos.x * 0.16666667163372039794921875) < 0.5)
        {
            odd = 1.0;
        }
        if (fract((pos.y + odd) * 0.5) < 0.5)
        {
            line = param.maskDark;
        }
        pos.x = fract(pos.x * 0.3333333432674407958984375);
        if (pos.x < 0.333000004291534423828125)
        {
            mask.x = param.maskLight;
        }
        else
        {
            if (pos.x < 0.66600000858306884765625)
            {
                mask.y = param.maskLight;
            }
            else
            {
                mask.z = param.maskLight;
            }
        }
        mask *= line;
    }
    else
    {
        if (param.shadowMask == 2.0)
        {
            pos.x = fract(pos.x * 0.3333333432674407958984375);
            if (pos.x < 0.333000004291534423828125)
            {
                mask.x = param.maskLight;
            }
            else
            {
                if (pos.x < 0.66600000858306884765625)
                {
                    mask.y = param.maskLight;
                }
                else
                {
                    mask.z = param.maskLight;
                }
            }
        }
        else
        {
            if (param.shadowMask == 3.0)
            {
                pos.x += (pos.y * 3.0);
                pos.x = fract(pos.x * 0.16666667163372039794921875);
                if (pos.x < 0.333000004291534423828125)
                {
                    mask.x = param.maskLight;
                }
                else
                {
                    if (pos.x < 0.66600000858306884765625)
                    {
                        mask.y = param.maskLight;
                    }
                    else
                    {
                        mask.z = param.maskLight;
                    }
                }
            }
            else
            {
                if (param.shadowMask == 4.0)
                {
                    pos = floor(pos * vec2(1.0, 0.5));
                    pos.x += (pos.y * 3.0);
                    pos.x = fract(pos.x * 0.16666667163372039794921875);
                    if (pos.x < 0.333000004291534423828125)
                    {
                        mask.x = param.maskLight;
                    }
                    else
                    {
                        if (pos.x < 0.66600000858306884765625)
                        {
                            mask.y = param.maskLight;
                        }
                        else
                        {
                            mask.z = param.maskLight;
                        }
                    }
                }
            }
        }
    }
    return mask;
}

highp float ToSrgb1(highp float c)
{
    if (param.scaleInLinearGamma == 0.0)
    {
        return c;
    }
    highp float _135;
    if (c < 0.003130800090730190277099609375)
    {
        _135 = c * 12.9200000762939453125;
    }
    else
    {
        _135 = (1.05499994754791259765625 * pow(c, 0.416660010814666748046875)) - 0.054999999701976776123046875;
    }
    return _135;
}

highp vec3 ToSrgb(highp vec3 c)
{
    if (param.scaleInLinearGamma == 0.0)
    {
        return c;
    }
    highp float param_1 = c.x;
    highp float param_2 = c.y;
    highp float param_3 = c.z;
    return vec3(ToSrgb1(param_1), ToSrgb1(param_2), ToSrgb1(param_3));
}

void main()
{
    highp vec2 param_1 = vTexCoord;
    highp vec2 _704 = Warp(param_1);
    highp vec2 pos = _704;
    highp vec2 param_2 = pos;
    highp vec3 outColor = Tri(param_2);
    if (param.shadowMask > 0.0)
    {
        highp vec2 param_3 = (vTexCoord / global.OutputSize.zw) * 1.00000095367431640625;
        highp vec3 _722 = Mask(param_3);
        outColor *= _722;
    }
    outColor += mix(vec3(0.0), texture(BloomPass, pos).xyz, vec3(param.bloomAmount));
    highp vec3 param_4 = outColor;
    FragColor = vec4(ToSrgb(param_4), 1.0);
}

