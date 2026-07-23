#version 300 es
precision highp float;
precision highp int;

vec3 _321;

struct UBO
{
    highp mat4 MVP;
    highp float BLACK;
    highp float RG;
    highp float RB;
    highp float GB;
    highp float POTATO;
    highp float SATURATION;
    highp float BRIGHTNESS_;
    highp float bzl;
    highp float zoomx;
    highp float zoomy;
    highp float centerx;
    highp float centery;
    highp float vig;
    highp float ambient;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    highp float SCANLINE;
    highp float INTERLACE;
    highp float M_TYPE;
    highp float MSIZE;
    highp float SLOT;
    highp float SLOTW;
    highp float BGR;
    highp float Maskl;
    highp float Maskh;
    highp float CONV_R;
    highp float CONV_G;
    highp float CONV_B;
    highp float WARPX;
    highp float WARPY;
    highp float BR_DEP;
    highp float c_space;
    highp float REFLECT;
};

uniform Push params;

uniform highp sampler2D bezel;
uniform highp sampler2D stock;
uniform highp sampler2D blur;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 scale;
layout(location = 0) out highp vec4 FragColor;
highp mat3 PAL;
highp mat3 NTSC;
highp mat3 NTSC_J;

highp vec2 Warp(inout highp vec2 pos)
{
    pos = (pos * 2.0) - vec2(1.0);
    pos *= vec2(1.0 + ((pos.y * pos.y) * params.WARPX), 1.0 + ((pos.x * pos.x) * params.WARPY));
    pos = (pos * 0.5) + vec2(0.5);
    return pos;
}

highp float scanlineWeights(highp float _distance, highp vec3 color, highp float x)
{
    highp float wid = params.SCANLINE + (0.1500000059604644775390625 * dot(color, vec3(0.25 - (0.800000011920928955078125 * x))));
    highp float weights = _distance / wid;
    return (0.4000000059604644775390625 * exp((-weights) * weights)) / wid;
}

highp vec3 Mask(highp vec2 pos, highp float CGWG)
{
    highp vec3 mask = vec3(CGWG);
    if (params.M_TYPE == 0.0)
    {
        if (global.POTATO == 1.0)
        {
            return vec3(((1.0 - CGWG) * sin(pos.x * 3.1415927410125732421875)) + CGWG);
        }
        else
        {
            highp float m = fract(pos.x * 0.5);
            if (m < 0.5)
            {
                mask.x = 1.0;
                mask.z = 1.0;
            }
            else
            {
                mask.y = 1.0;
            }
            return mask;
        }
    }
    if (params.M_TYPE == 1.0)
    {
        if (global.POTATO == 1.0)
        {
            return vec3(((1.0 - CGWG) * sin((pos.x * 3.1415927410125732421875) * 0.66670000553131103515625)) + CGWG);
        }
        else
        {
            highp float m_1 = fract(pos.x * 0.33329999446868896484375);
            if (m_1 < 0.33329999446868896484375)
            {
                highp vec3 _183;
                if (params.BGR == 0.0)
                {
                    _183 = vec3(mask.x, mask.y, 1.0);
                }
                else
                {
                    _183 = vec3(1.0, mask.y, mask.z);
                }
                mask = _183;
            }
            else
            {
                if (m_1 < 0.6665999889373779296875)
                {
                    mask.y = 1.0;
                }
                else
                {
                    highp vec3 _209;
                    if (params.BGR == 0.0)
                    {
                        _209 = vec3(1.0, mask.y, mask.z);
                    }
                    else
                    {
                        _209 = vec3(mask.x, mask.y, 1.0);
                    }
                    mask = _209;
                }
            }
            return mask;
        }
    }
    else
    {
        return vec3(1.0);
    }
}

highp vec3 slot(highp vec2 pos)
{
    highp float h = fract(pos.x / params.SLOTW);
    highp float v = fract(pos.y);
    highp float odd;
    if (v < 0.5)
    {
        odd = 0.0;
    }
    else
    {
        odd = 1.0;
    }
    if (odd == 0.0)
    {
        if (h < 0.5)
        {
            return vec3(0.5);
        }
        else
        {
            return vec3(1.5);
        }
    }
    else
    {
        if (odd == 1.0)
        {
            if (h < 0.5)
            {
                return vec3(1.5);
            }
            else
            {
                return vec3(0.5);
            }
        }
    }
}

highp vec3 inv_gamma(inout highp vec3 col, highp vec3 power)
{
    highp vec3 cir = col - vec3(1.0);
    cir *= cir;
    col = mix(sqrt(col), sqrt(vec3(1.0) - cir), power);
    return col;
}

void main()
{
    PAL = mat3(vec3(1.07400000095367431640625, -0.0573999993503093719482421875, -0.011900000274181365966796875), vec3(0.038400001823902130126953125, 0.96990001201629638671875, -0.005900000222027301788330078125), vec3(-0.0078999996185302734375, 0.02040000073611736297607421875, 0.988399982452392578125));
    NTSC = mat3(vec3(0.93180000782012939453125, 0.0412000007927417755126953125, 0.02170000039041042327880859375), vec3(0.013500000350177288055419921875, 0.97109997272491455078125, 0.014800000004470348358154296875), vec3(0.0054999999701976776123046875, -0.0142999999225139617919921875, 1.00849997997283935546875));
    NTSC_J = mat3(vec3(0.950100004673004150390625, -0.04309999942779541015625, 0.085699997842311859130859375), vec3(0.02649999968707561492919921875, 0.927799999713897705078125, 0.04320000112056732177734375), vec3(0.0010999999940395355224609375, -0.02060000039637088775634765625, 1.31529998779296875));
    highp mat3 hue = mat3(vec3(1.0, -global.RG, -global.RB), vec3(global.RG, 1.0, -global.GB), vec3(global.RB, global.GB, 1.0));
    highp vec2 param = (vTexCoord * vec2(1.0 - global.zoomx, 1.0 - global.zoomy)) - (vec2(global.centerx, global.centery) / vec2(100.0));
    highp vec2 _405 = Warp(param);
    highp vec2 pos = _405;
    highp vec4 bez = vec4(0.0);
    if (global.bzl == 1.0)
    {
        bez = texture(bezel, (((vTexCoord * global.SourceSize.xy) / global.OriginalSize.xy) * 0.9700000286102294921875) + vec2(0.014999999664723873138427734375));
    }
    highp vec2 bpos = pos;
    highp vec2 ps = global.SourceSize.zw;
    highp vec2 dx = vec2(ps.x, 0.0);
    highp vec2 ogl2 = pos * global.SourceSize.xy;
    highp vec2 i = floor(pos * global.SourceSize.xy) + vec2(0.5);
    highp float f = ogl2.y - i.y;
    pos.y = (i.y + (((4.0 * f) * f) * f)) * ps.y;
    pos.x = mix(pos.x, i.x * ps.x, 0.20000000298023223876953125);
    highp vec3 res0 = texture(stock, pos).xyz;
    highp float resr = texture(stock, pos + (dx * params.CONV_R)).x;
    highp float resb = texture(stock, pos + (dx * params.CONV_B)).z;
    highp float resg = texture(stock, pos + (dx * params.CONV_G)).y;
    highp vec3 res = vec3((res0.x * 0.5) + (resr * 0.5), (res0.y * 0.5) + (resg * 0.5), (res0.z * 0.5) + (resb * 0.5));
    highp vec3 pinc = texture(blur, pos).xyz;
    highp vec4 _555 = bez;
    highp vec3 _567 = mix(_555.xyz, vec3(global.ambient) + (pinc * params.REFLECT), vec3(0.5));
    bez.x = _567.x;
    bez.y = _567.y;
    bez.z = _567.z;
    highp float x = 0.0;
    if (global.vig == 1.0)
    {
        x = (vTexCoord.x * scale.x) - 0.5;
        x *= x;
    }
    highp float l = dot(vec3(params.BR_DEP), res);
    if (params.c_space != 0.0)
    {
        if (params.c_space == 1.0)
        {
            res *= PAL;
        }
        if (params.c_space == 2.0)
        {
            res *= NTSC;
        }
        if (params.c_space == 3.0)
        {
            res *= NTSC_J;
        }
        res /= vec3(0.23999999463558197021484375, 0.689999997615814208984375, 0.070000000298023223876953125);
        res *= vec3(0.2899999916553497314453125, 0.60000002384185791015625, 0.10999999940395355224609375);
        res = clamp(res, vec3(0.0), vec3(1.0));
    }
    highp float s = fract((bpos.y * global.SourceSize.y) - 0.5);
    if (global.OriginalSize.y > 400.0)
    {
        s = fract(((bpos.y * global.SourceSize.y) / 2.0) - 0.5);
        if (params.INTERLACE == 1.0)
        {
            highp float _678;
            if (mod(float(global.FrameCount), 2.0) < 1.0)
            {
                _678 = s;
            }
            else
            {
                _678 = s + 0.5;
            }
            s = _678;
        }
    }
    highp float param_1 = s;
    highp vec3 param_2 = res;
    highp float param_3 = x;
    highp float weight = scanlineWeights(param_1, param_2, param_3);
    highp float param_4 = 1.0 - s;
    highp vec3 param_5 = res;
    highp float param_6 = x;
    highp float weight2 = scanlineWeights(param_4, param_5, param_6);
    res *= (weight + weight2);
    highp vec2 xy = ((vTexCoord * global.OutputSize.xy) * scale) / vec2(params.MSIZE);
    highp float CGWG = mix(params.Maskl, params.Maskh, l);
    highp vec2 param_7 = xy;
    highp float param_8 = CGWG;
    res *= Mask(param_7, param_8);
    if (params.SLOT == 1.0)
    {
        highp vec2 param_9 = xy / vec2(2.0);
        res *= mix(slot(param_9), vec3(1.0), vec3(CGWG));
    }
    if (global.POTATO == 0.0)
    {
        highp vec3 param_10 = res;
        highp vec3 param_11 = vec3((1.0 / ((((-1.0) * params.SCANLINE) + 1.0) * (((-0.800000011920928955078125) * CGWG) + 1.0))) - 1.2000000476837158203125);
        highp vec3 _773 = inv_gamma(param_10, param_11);
        res = _773;
    }
    else
    {
        res = sqrt(res);
        res *= mix(1.2999999523162841796875, 1.10000002384185791015625, l);
    }
    highp float lum = dot(vec3(0.2899999916553497314453125, 0.60000002384185791015625, 0.10999999940395355224609375), res);
    res = mix(vec3(lum), res, vec3(global.SATURATION));
    res *= global.BRIGHTNESS_;
    res *= hue;
    res -= vec3(global.BLACK);
    res *= (1.0 / (1.0 - global.BLACK));
    if (global.bzl > 0.0)
    {
        res = mix(res, mix(max(res, vec3(0.0)), pow(abs(bez.xyz), vec3(1.39999997615814208984375)), vec3(bez.w * bez.w)), vec3(1.0));
    }
    FragColor = vec4(res, 1.0);
}

