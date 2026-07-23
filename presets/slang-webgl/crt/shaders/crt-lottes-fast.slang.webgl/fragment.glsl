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
    highp float MASK;
    highp float MASK_INTENSITY;
    highp float SCANLINE_THINNESS;
    highp float SCAN_BLUR;
    highp float CURVATURE;
    highp float TRINITRON_CURVE;
    highp float CORNER;
    highp float CRT_GAMMA;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec4 CrtsTone(highp float contrast, highp float saturation, highp float thin, inout highp float mask)
{
    if (params.MASK == 0.0)
    {
        mask = 1.0;
    }
    if (params.MASK == 1.0)
    {
        mask = 0.5 + (mask * 0.5);
    }
    highp float midOut = 0.180000007152557373046875 / ((1.5 - thin) * ((0.5 * mask) + 0.5));
    highp float pMidIn = pow(0.180000007152557373046875, contrast);
    highp vec4 ret;
    ret.x = contrast;
    ret.y = ((-pMidIn) + midOut) / ((1.0 - pMidIn) * midOut);
    ret.z = (((-pMidIn) * midOut) + pMidIn) / ((midOut * (-pMidIn)) + midOut);
    ret.w = contrast + saturation;
    return ret;
}

highp float FromSrgb1(highp float c)
{
    highp float _69;
    if (c <= 0.040449999272823333740234375)
    {
        _69 = c * 0.077399380505084991455078125;
    }
    else
    {
        _69 = pow((abs(c) * 0.94786727428436279296875) + 0.0521326996386051177978515625, params.CRT_GAMMA);
    }
    return _69;
}

highp vec3 FromSrgb(highp vec3 c)
{
    highp float param = c.x;
    highp float param_1 = c.y;
    highp float param_2 = c.z;
    return vec3(FromSrgb1(param), FromSrgb1(param_1), FromSrgb1(param_2));
}

highp vec3 CrtsFetch(inout highp vec2 uv)
{
    uv *= (vec2(params.SourceSize.x, params.SourceSize.y) / params.SourceSize.xy);
    highp vec3 param = texture(Source, uv, -16.0).xyz;
    return FromSrgb(param);
}

highp vec3 CrtsMask(inout highp vec2 pos, highp float dark)
{
    if (params.MASK == 2.0)
    {
        highp vec3 m = vec3(dark);
        highp float x = fract(pos.x * 0.3333333432674407958984375);
        if (x < 0.3333333432674407958984375)
        {
            m.x = 1.0;
        }
        else
        {
            if (x < 0.666666686534881591796875)
            {
                m.y = 1.0;
            }
            else
            {
                m.z = 1.0;
            }
        }
        return m;
    }
    else
    {
        if (params.MASK == 1.0)
        {
            highp vec3 m_1 = vec3(1.0);
            highp float x_1 = fract(pos.x * 0.3333333432674407958984375);
            if (x_1 < 0.3333333432674407958984375)
            {
                m_1.x = dark;
            }
            else
            {
                if (x_1 < 0.666666686534881591796875)
                {
                    m_1.y = dark;
                }
                else
                {
                    m_1.z = dark;
                }
            }
            return m_1;
        }
        else
        {
            if (params.MASK == 3.0)
            {
                pos.x += (pos.y * 2.9999001026153564453125);
                highp vec3 m_2 = vec3(dark);
                highp float x_2 = fract(pos.x * 0.16666667163372039794921875);
                if (x_2 < 0.3333333432674407958984375)
                {
                    m_2.x = 1.0;
                }
                else
                {
                    if (x_2 < 0.666666686534881591796875)
                    {
                        m_2.y = 1.0;
                    }
                    else
                    {
                        m_2.z = 1.0;
                    }
                }
                return m_2;
            }
            else
            {
                return vec3(1.0);
            }
        }
    }
}

highp float CrtsMax3F1(highp float a, highp float b, highp float c)
{
    return max(a, max(b, c));
}

highp vec3 CrtsFilter(highp vec2 ipos, highp vec2 inputSizeDivOutputSize, highp vec2 halfInputSize, highp vec2 rcpInputSize, highp vec2 rcpOutputSize, highp vec2 twoDivOutputSize, highp float inputHeight, highp vec2 warp, highp float thin, highp float blur, highp float mask, highp vec4 tone)
{
    highp vec2 pos = (ipos * twoDivOutputSize) - vec2(1.0);
    pos *= vec2(1.0 + ((pos.y * pos.y) * warp.x), 1.0 + ((pos.x * pos.x) * warp.y));
    highp float vin = (1.0 - ((1.0 - clamp(pos.x * pos.x, 0.0, 1.0)) * (1.0 - clamp(pos.y * pos.y, 0.0, 1.0)))) * (0.99800002574920654296875 + (0.001000000047497451305389404296875 * params.CORNER));
    vin = clamp(((-vin) * inputHeight) + inputHeight, 0.0, 1.0);
    pos = (pos * halfInputSize) + halfInputSize;
    highp float y0 = floor(pos.y - 0.5) + 0.5;
    highp float x0 = floor(pos.x - 1.5) + 0.5;
    highp vec2 p = vec2(x0 * rcpInputSize.x, y0 * rcpInputSize.y);
    highp vec2 param = p;
    highp vec3 _439 = CrtsFetch(param);
    highp vec3 colA0 = _439;
    p.x += rcpInputSize.x;
    highp vec2 param_1 = p;
    highp vec3 _449 = CrtsFetch(param_1);
    highp vec3 colA1 = _449;
    p.x += rcpInputSize.x;
    highp vec2 param_2 = p;
    highp vec3 _459 = CrtsFetch(param_2);
    highp vec3 colA2 = _459;
    p.x += rcpInputSize.x;
    highp vec2 param_3 = p;
    highp vec3 _469 = CrtsFetch(param_3);
    highp vec3 colA3 = _469;
    p.y += rcpInputSize.y;
    highp vec2 param_4 = p;
    highp vec3 _479 = CrtsFetch(param_4);
    highp vec3 colB3 = _479;
    p.x -= rcpInputSize.x;
    highp vec2 param_5 = p;
    highp vec3 _489 = CrtsFetch(param_5);
    highp vec3 colB2 = _489;
    p.x -= rcpInputSize.x;
    highp vec2 param_6 = p;
    highp vec3 _499 = CrtsFetch(param_6);
    highp vec3 colB1 = _499;
    p.x -= rcpInputSize.x;
    highp vec2 param_7 = p;
    highp vec3 _509 = CrtsFetch(param_7);
    highp vec3 colB0 = _509;
    highp float off = pos.y - y0;
    highp float pi2 = 6.283185482025146484375;
    highp float hlf = 0.5;
    highp float scanA = (cos(min(0.5, off * thin) * pi2) * hlf) + hlf;
    highp float scanB = (cos(min(0.5, ((-off) * thin) + thin) * pi2) * hlf) + hlf;
    highp float off0 = pos.x - x0;
    highp float off1 = off0 - 1.0;
    highp float off2 = off0 - 2.0;
    highp float off3 = off0 - 3.0;
    highp float pix0 = exp2((blur * off0) * off0);
    highp float pix1 = exp2((blur * off1) * off1);
    highp float pix2 = exp2((blur * off2) * off2);
    highp float pix3 = exp2((blur * off3) * off3);
    highp float pixT = 1.0 / (((pix0 + pix1) + pix2) + pix3);
    pixT *= vin;
    scanA *= pixT;
    scanB *= pixT;
    highp vec3 color = (((((colA0 * pix0) + (colA1 * pix1)) + (colA2 * pix2)) + (colA3 * pix3)) * scanA) + (((((colB0 * pix0) + (colB1 * pix1)) + (colB2 * pix2)) + (colB3 * pix3)) * scanB);
    highp vec2 param_8 = ipos;
    highp float param_9 = mask;
    highp vec3 _645 = CrtsMask(param_8, param_9);
    color *= _645;
    highp float param_10 = color.x;
    highp float param_11 = color.y;
    highp float param_12 = color.z;
    highp float peak = max(5.9604644775390625e-08, CrtsMax3F1(param_10, param_11, param_12));
    highp vec3 ratio = color * (1.0 / peak);
    peak = pow(peak, tone.x);
    peak *= (1.0 / ((peak * tone.y) + tone.z));
    ratio = pow(ratio, vec3(tone.w, tone.w, tone.w));
    return ratio * peak;
}

highp float ToSrgb1(highp float c)
{
    highp float _116;
    if (c < 0.003130800090730190277099609375)
    {
        _116 = c * 12.9200000762939453125;
    }
    else
    {
        _116 = (1.05499994754791259765625 * pow(c, 0.416660010814666748046875)) - 0.054999999701976776123046875;
    }
    return _116;
}

highp vec3 ToSrgb(highp vec3 c)
{
    highp float param = c.x;
    highp float param_1 = c.y;
    highp float param_2 = c.z;
    return vec3(ToSrgb1(param), ToSrgb1(param_1), ToSrgb1(param_2));
}

void main()
{
    highp vec2 warp_factor;
    warp_factor.x = params.CURVATURE;
    warp_factor.y = 0.75 * warp_factor.x;
    warp_factor.x *= (1.0 - params.TRINITRON_CURVE);
    highp float param = 1.0;
    highp float param_1 = 0.0;
    highp float param_2 = 0.5 + (0.5 * params.SCANLINE_THINNESS);
    highp float param_3 = 1.0 - params.MASK_INTENSITY;
    highp vec4 _763 = CrtsTone(param, param_1, param_2, param_3);
    highp vec2 param_4 = vTexCoord * params.OutputSize.xy;
    highp vec2 param_5 = params.SourceSize.xy * params.OutputSize.zw;
    highp vec2 param_6 = params.SourceSize.xy * vec2(0.5);
    highp vec2 param_7 = params.SourceSize.zw;
    highp vec2 param_8 = params.OutputSize.zw;
    highp vec2 param_9 = params.OutputSize.zw * 2.0;
    highp float param_10 = params.SourceSize.y;
    highp vec2 param_11 = warp_factor;
    highp float param_12 = 0.5 + (0.5 * params.SCANLINE_THINNESS);
    highp float param_13 = (-1.0) * params.SCAN_BLUR;
    highp float param_14 = 1.0 - params.MASK_INTENSITY;
    highp vec4 param_15 = _763;
    highp vec3 _785 = CrtsFilter(param_4, param_5, param_6, param_7, param_8, param_9, param_10, param_11, param_12, param_13, param_14, param_15);
    FragColor.x = _785.x;
    FragColor.y = _785.y;
    FragColor.z = _785.z;
    highp vec3 param_16 = FragColor.xyz;
    highp vec3 _796 = ToSrgb(param_16);
    FragColor.x = _796.x;
    FragColor.y = _796.y;
    FragColor.z = _796.z;
}

