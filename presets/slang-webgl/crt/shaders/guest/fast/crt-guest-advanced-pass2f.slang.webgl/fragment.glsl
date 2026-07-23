#version 300 es
precision highp float;
precision highp int;

const float _2210[15] = float[](2.0, 3.0, 3.0, 6.0, 6.0, 2.0, 3.0, 2.0, 3.0, 3.0, 4.0, 4.0, 7.0, 6.0, 5.0);

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float warpX;
    highp float warpY;
    highp float csize;
    highp float bsize;
    highp float c_shape;
    highp float scan_falloff;
    highp float bloom_dist;
    highp float mshift;
    highp float mask_layout;
    highp float maskboost;
    highp float no_scanlines;
    highp float intres;
    highp float smask_mit;
    highp float mask_bloom;
    highp float mask_zoom;
    highp float mzoom_sh;
    highp float hmask1;
    highp float bloom_size;
    highp float scans;
    highp float post_br;
};

uniform UBO global;

struct Push
{
    highp float brightboost;
    highp float brightboost1;
    highp float gsl;
    highp float scanline1;
    highp float scanline2;
    highp float beam_min;
    highp float beam_max;
    highp float beam_size;
    highp float shadowMask;
    highp float masksize;
    highp float vertmask;
    highp float slotmask;
    highp float slotmask1;
    highp float slotwidth;
    highp float double_slot;
    highp float mcut;
    highp float maskDark;
    highp float maskLight;
    highp float maskstr;
    highp float inters;
    highp float bloom;
    highp float halation;
    highp float slotms;
    highp float gamma_c;
    highp float RETROTUBE_FIELD_24_gamma;
    highp float DER;
    highp float DEG;
    highp float DEB;
    highp float DES;
    highp float IOS;
    highp float clips;
};

uniform Push params;

uniform highp sampler2D LinearizePass;
uniform highp sampler2D Pass2Feedback;
uniform highp sampler2D PerfPass;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 Overscan(inout highp vec2 pos, highp float dx, highp float dy)
{
    pos = (pos * 2.0) - vec2(1.0);
    pos *= vec2(dx, dy);
    return (pos * 0.5) + vec2(0.5);
}

highp vec2 Warp(inout highp vec2 pos)
{
    pos = (pos * 2.0) - vec2(1.0);
    pos = mix(pos, vec2(pos.x * inversesqrt(1.0 - ((global.c_shape * pos.y) * pos.y)), pos.y * inversesqrt(1.0 - ((global.c_shape * pos.x) * pos.x))), vec2(global.warpX, global.warpY) / vec2(global.c_shape));
    return (pos * 0.5) + vec2(0.5);
}

highp float corner(inout highp vec2 coord)
{
    coord = min(coord, vec2(1.0) - coord) * vec2(1.0, global.OutputSize.y / global.OutputSize.x);
    highp vec2 cdist = vec2(max(global.csize / 3.0, max((1.0 - smoothstep(100.0, 600.0, global.bsize)) * 0.00999999977648258209228515625, 0.00200000009499490261077880859375)));
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    return clamp((cdist.x - dist) * global.bsize, 0.0, 1.0);
}

highp float st(highp float x)
{
    return exp2(((-10.0) * x) * x);
}

highp vec3 sw0(highp float x, highp float color, highp float scanline, highp vec3 c)
{
    highp float tmp = mix(params.beam_min, params.beam_max, color);
    highp vec3 sat = mix(vec3(1.0) + vec3(1.5 * global.scans), vec3(1.0), c);
    highp float ex = x * tmp;
    highp float _126;
    if (params.gsl > (-0.5))
    {
        _126 = ex * ex;
    }
    else
    {
        _126 = mix(ex * ex, (ex * ex) * ex, 0.4000000059604644775390625);
    }
    ex = _126;
    return exp2(sat * ((-scanline) * ex));
}

highp vec3 sw1(inout highp float x, highp float color, highp float scanline, highp vec3 c)
{
    x = mix(x, params.beam_min * x, max(x - (0.4000000059604644775390625 * color), 0.0));
    highp vec3 sat = mix(vec3(1.0) + vec3(1.5 * global.scans), vec3(1.0), c);
    highp float tmp = mix(1.2000000476837158203125 * params.beam_min, params.beam_max, color);
    highp float ex = x * tmp;
    return exp2(sat * (((-scanline) * ex) * ex));
}

highp vec3 sw2(highp float x, highp float color, highp float scanline, highp vec3 c)
{
    highp float tmp = mix((2.5 - (0.5 * color)) * params.beam_min, params.beam_max, color);
    highp vec3 sat = mix(vec3(1.0) + vec3(1.5 * global.scans), vec3(1.0), c);
    tmp = mix(params.beam_max, tmp, pow(x, color + 0.300000011920928955078125));
    highp float ex = x * tmp;
    return exp2(sat * (((-scanline) * ex) * ex));
}

highp vec3 plant(highp vec3 tar, highp float r)
{
    highp float t = max(max(tar.x, tar.y), tar.z) + 9.9999997473787516355514526367188e-06;
    return (tar * r) / vec3(t);
}

highp vec3 gc(highp vec3 c)
{
    highp float mc = max(max(c.x, c.y), c.z);
    highp float mg = pow(mc, 1.0 / params.gamma_c);
    return (c * mg) / vec3(mc + 1.0000000133514319600180897396058e-10);
}

highp vec3 calculate_bloom(highp vec2 pos, highp vec2 x, highp vec2 y)
{
    return ((((((((texture(LinearizePass, (pos - x) - y).xyz + (texture(LinearizePass, pos - y).xyz * 2.0)) + texture(LinearizePass, (pos + x) - y).xyz) + (texture(LinearizePass, pos - x).xyz * 2.0)) + (texture(LinearizePass, pos).xyz * 4.0)) + (texture(LinearizePass, pos + x).xyz * 2.0)) + texture(LinearizePass, (pos - x) + y).xyz) + (texture(LinearizePass, pos + y).xyz * 2.0)) + texture(LinearizePass, (pos + x) + y).xyz) * 0.0625;
}

highp vec3 Mask(inout highp vec2 pos, highp float mx)
{
    highp vec3 mask = vec3(params.maskDark, params.maskDark, params.maskDark);
    highp vec3 one = vec3(1.0);
    if (params.shadowMask == 0.0)
    {
        highp float mc = 1.0 - max(params.maskstr, 0.0);
        pos.x = fract(pos.x * 0.5);
        if (pos.x < 0.4900000095367431640625)
        {
            mask.x = 1.0;
            mask.y = mc;
            mask.z = 1.0;
        }
        else
        {
            mask.x = mc;
            mask.y = 1.0;
            mask.z = mc;
        }
    }
    else
    {
        if (params.shadowMask == 1.0)
        {
            highp float line = params.maskLight;
            highp float odd = 0.0;
            if (fract(pos.x / 6.0) < 0.4900000095367431640625)
            {
                odd = 1.0;
            }
            if (fract((pos.y + odd) / 2.0) < 0.4900000095367431640625)
            {
                line = params.maskDark;
            }
            pos.x = floor(mod(pos.x, 3.0));
            if (pos.x < 0.5)
            {
                mask.x = params.maskLight;
            }
            else
            {
                if (pos.x < 1.5)
                {
                    mask.y = params.maskLight;
                }
                else
                {
                    mask.z = params.maskLight;
                }
            }
            mask *= line;
        }
        else
        {
            if (params.shadowMask == 2.0)
            {
                pos.x = floor(mod(pos.x, 3.0));
                if (pos.x < 0.5)
                {
                    mask.x = params.maskLight;
                }
                else
                {
                    if (pos.x < 1.5)
                    {
                        mask.y = params.maskLight;
                    }
                    else
                    {
                        mask.z = params.maskLight;
                    }
                }
            }
            else
            {
                if (params.shadowMask == 3.0)
                {
                    pos.x += (pos.y * 3.0);
                    pos.x = fract(pos.x / 6.0);
                    if (pos.x < 0.300000011920928955078125)
                    {
                        mask.x = params.maskLight;
                    }
                    else
                    {
                        if (pos.x < 0.60000002384185791015625)
                        {
                            mask.y = params.maskLight;
                        }
                        else
                        {
                            mask.z = params.maskLight;
                        }
                    }
                }
                else
                {
                    if (params.shadowMask == 4.0)
                    {
                        pos = floor(pos * vec2(1.0, 0.5));
                        pos.x += (pos.y * 3.0);
                        pos.x = fract(pos.x / 6.0);
                        if (pos.x < 0.300000011920928955078125)
                        {
                            mask.x = params.maskLight;
                        }
                        else
                        {
                            if (pos.x < 0.60000002384185791015625)
                            {
                                mask.y = params.maskLight;
                            }
                            else
                            {
                                mask.z = params.maskLight;
                            }
                        }
                    }
                    else
                    {
                        if (params.shadowMask == 5.0)
                        {
                            mask = vec3(0.0);
                            pos.x = fract(pos.x / 2.0);
                            if (pos.x < 0.4900000095367431640625)
                            {
                                mask.x = 1.0;
                                mask.z = 1.0;
                            }
                            else
                            {
                                mask.y = 1.0;
                            }
                            mask = clamp(mix(mix(one, mask, vec3(params.mcut)), mix(one, mask, vec3(params.maskstr)), vec3(mx)), vec3(0.0), vec3(1.0));
                        }
                        else
                        {
                            if (params.shadowMask == 6.0)
                            {
                                mask = vec3(0.0);
                                pos.x = floor(mod(pos.x, 3.0));
                                if (pos.x < 0.5)
                                {
                                    mask.x = 1.0;
                                }
                                else
                                {
                                    if (pos.x < 1.5)
                                    {
                                        mask.y = 1.0;
                                    }
                                    else
                                    {
                                        mask.z = 1.0;
                                    }
                                }
                                mask = clamp(mix(mix(one, mask, vec3(params.mcut)), mix(one, mask, vec3(params.maskstr)), vec3(mx)), vec3(0.0), vec3(1.0));
                            }
                            else
                            {
                                if (params.shadowMask == 7.0)
                                {
                                    mask = vec3(0.0);
                                    pos.x = fract(pos.x / 2.0);
                                    if (pos.x < 0.4900000095367431640625)
                                    {
                                        mask = vec3(0.0);
                                    }
                                    else
                                    {
                                        mask = vec3(1.0);
                                    }
                                    mask = clamp(mix(mix(one, mask, vec3(params.mcut)), mix(one, mask, vec3(params.maskstr)), vec3(mx)), vec3(0.0), vec3(1.0));
                                }
                                else
                                {
                                    if (params.shadowMask == 8.0)
                                    {
                                        mask = vec3(0.0);
                                        pos.x = fract(pos.x / 3.0);
                                        if (pos.x < 0.300000011920928955078125)
                                        {
                                            mask = vec3(0.0);
                                        }
                                        else
                                        {
                                            if (pos.x < 0.60000002384185791015625)
                                            {
                                                mask = vec3(1.0);
                                            }
                                            else
                                            {
                                                mask = vec3(1.0);
                                            }
                                        }
                                        mask = clamp(mix(mix(one, mask, vec3(params.mcut)), mix(one, mask, vec3(params.maskstr)), vec3(mx)), vec3(0.0), vec3(1.0));
                                    }
                                    else
                                    {
                                        if (params.shadowMask == 9.0)
                                        {
                                            mask = vec3(0.0);
                                            pos.x = fract(pos.x / 3.0);
                                            if (pos.x < 0.300000011920928955078125)
                                            {
                                                mask = vec3(0.0);
                                            }
                                            else
                                            {
                                                if (pos.x < 0.60000002384185791015625)
                                                {
                                                    mask.x = 1.0;
                                                    mask.z = 1.0;
                                                }
                                                else
                                                {
                                                    mask.y = 1.0;
                                                }
                                            }
                                            mask = clamp(mix(mix(one, mask, vec3(params.mcut)), mix(one, mask, vec3(params.maskstr)), vec3(mx)), vec3(0.0), vec3(1.0));
                                        }
                                        else
                                        {
                                            if (params.shadowMask == 10.0)
                                            {
                                                mask = vec3(0.0);
                                                pos.x = fract(pos.x * 0.25);
                                                if (pos.x < 0.20000000298023223876953125)
                                                {
                                                    mask = vec3(0.0);
                                                }
                                                else
                                                {
                                                    if (pos.x < 0.4000000059604644775390625)
                                                    {
                                                        mask.x = 1.0;
                                                    }
                                                    else
                                                    {
                                                        if (pos.x < 0.699999988079071044921875)
                                                        {
                                                            mask.y = 1.0;
                                                        }
                                                        else
                                                        {
                                                            mask.z = 1.0;
                                                        }
                                                    }
                                                }
                                                mask = clamp(mix(mix(one, mask, vec3(params.mcut)), mix(one, mask, vec3(params.maskstr)), vec3(mx)), vec3(0.0), vec3(1.0));
                                            }
                                            else
                                            {
                                                if (params.shadowMask == 11.0)
                                                {
                                                    mask = vec3(0.0);
                                                    pos.x = fract(pos.x * 0.25);
                                                    if (pos.x < 0.20000000298023223876953125)
                                                    {
                                                        mask.x = 1.0;
                                                    }
                                                    else
                                                    {
                                                        if (pos.x < 0.4000000059604644775390625)
                                                        {
                                                            mask.x = 1.0;
                                                            mask.y = 1.0;
                                                        }
                                                        else
                                                        {
                                                            if (pos.x < 0.699999988079071044921875)
                                                            {
                                                                mask.y = 1.0;
                                                                mask.z = 1.0;
                                                            }
                                                            else
                                                            {
                                                                mask.z = 1.0;
                                                            }
                                                        }
                                                    }
                                                    mask = clamp(mix(mix(one, mask, vec3(params.mcut)), mix(one, mask, vec3(params.maskstr)), vec3(mx)), vec3(0.0), vec3(1.0));
                                                }
                                                else
                                                {
                                                    if (params.shadowMask == 12.0)
                                                    {
                                                        mask = vec3(0.0);
                                                        pos.x = floor(mod(pos.x, 7.0));
                                                        if (pos.x < 0.5)
                                                        {
                                                            mask = vec3(0.0);
                                                        }
                                                        else
                                                        {
                                                            if (pos.x < 2.5)
                                                            {
                                                                mask.x = 1.0;
                                                            }
                                                            else
                                                            {
                                                                if (pos.x < 4.5)
                                                                {
                                                                    mask.y = 1.0;
                                                                }
                                                                else
                                                                {
                                                                    mask.z = 1.0;
                                                                }
                                                            }
                                                        }
                                                        mask = clamp(mix(mix(one, mask, vec3(params.mcut)), mix(one, mask, vec3(params.maskstr)), vec3(mx)), vec3(0.0), vec3(1.0));
                                                    }
                                                    else
                                                    {
                                                        if (params.shadowMask == 13.0)
                                                        {
                                                            mask = vec3(0.0);
                                                            pos.x = floor(mod(pos.x, 6.0));
                                                            if (pos.x < 0.5)
                                                            {
                                                                mask = vec3(0.0);
                                                            }
                                                            else
                                                            {
                                                                if (pos.x < 1.5)
                                                                {
                                                                    mask.x = 1.0;
                                                                }
                                                                else
                                                                {
                                                                    if (pos.x < 2.5)
                                                                    {
                                                                        mask.x = 1.0;
                                                                        mask.y = 1.0;
                                                                    }
                                                                    else
                                                                    {
                                                                        if (pos.x < 3.5)
                                                                        {
                                                                            mask = vec3(1.0);
                                                                        }
                                                                        else
                                                                        {
                                                                            if (pos.x < 4.5)
                                                                            {
                                                                                mask.y = 1.0;
                                                                                mask.z = 1.0;
                                                                            }
                                                                            else
                                                                            {
                                                                                mask.z = 1.0;
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            mask = clamp(mix(mix(one, mask, vec3(params.mcut)), mix(one, mask, vec3(params.maskstr)), vec3(mx)), vec3(0.0), vec3(1.0));
                                                        }
                                                        else
                                                        {
                                                            mask = vec3(0.0);
                                                            pos.x = floor(mod(pos.x, 5.0));
                                                            if (pos.x < 0.5)
                                                            {
                                                                mask = vec3(0.0);
                                                            }
                                                            else
                                                            {
                                                                if (pos.x < 1.5)
                                                                {
                                                                    mask.x = 1.0;
                                                                }
                                                                else
                                                                {
                                                                    if (pos.x < 2.5)
                                                                    {
                                                                        mask.x = 1.0;
                                                                        mask.y = 1.0;
                                                                    }
                                                                    else
                                                                    {
                                                                        if (pos.x < 3.5)
                                                                        {
                                                                            mask.y = 1.0;
                                                                            mask.z = 1.0;
                                                                        }
                                                                        else
                                                                        {
                                                                            mask.z = 1.0;
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            mask = clamp(mix(mix(one, mask, vec3(params.mcut)), mix(one, mask, vec3(params.maskstr)), vec3(mx)), vec3(0.0), vec3(1.0));
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    if (global.mask_layout > 0.5)
    {
        mask = mask.xzy;
    }
    highp float maskmin = min(min(mask.x, mask.y), mask.z);
    return ((mask - vec3(maskmin)) * (1.0 + (global.maskboost - 1.0))) + vec3(maskmin);
}

highp float SlotMask(inout highp vec2 pos, highp float m, highp float swidth)
{
    if ((params.slotmask + params.slotmask1) == 0.0)
    {
        return 1.0;
    }
    else
    {
        pos.y = floor(pos.y / params.slotms);
        highp float mlen = swidth * 2.0;
        highp float px = floor(mod(pos.x, 0.999989986419677734375 * mlen));
        highp float py = floor((fract(pos.y / (2.0 * params.double_slot)) * 2.0) * params.double_slot);
        highp float slot_dark = mix(1.0 - params.slotmask1, 1.0 - params.slotmask, m);
        highp float slot = 1.0;
        if ((py == 0.0) && (px < swidth))
        {
            slot = slot_dark;
        }
        else
        {
            if ((py == params.double_slot) && (px >= swidth))
            {
                slot = slot_dark;
            }
        }
        return slot;
    }
}

void main()
{
    highp float intera = texture(LinearizePass, vec2(0.75, 0.25)).w;
    bool _1327 = intera < 0.75;
    bool _1335;
    if (!_1327)
    {
        _1335 = global.no_scanlines > 0.02500000037252902984619140625;
    }
    else
    {
        _1335 = _1327;
    }
    bool interb = _1335;
    highp vec4 result = texture(Pass2Feedback, vTexCoord);
    highp vec2 texcoord = vTexCoord * 1.000010013580322265625;
    if ((params.IOS > 0.0) && (!interb))
    {
        highp vec2 ofactor = global.OutputSize.xy / global.OriginalSize.xy;
        highp vec2 _1370;
        if (params.IOS < 2.5)
        {
            _1370 = floor(ofactor);
        }
        else
        {
            _1370 = ceil(ofactor);
        }
        highp vec2 intfactor = _1370;
        highp vec2 diff = ofactor / intfactor;
        highp float scan = diff.y;
        highp vec2 param = texcoord;
        highp float param_1 = scan;
        highp float param_2 = scan;
        highp vec2 _1392 = Overscan(param, param_1, param_2);
        texcoord = _1392;
        bool _1395 = params.IOS == 1.0;
        bool _1402;
        if (!_1395)
        {
            _1402 = params.IOS == 3.0;
        }
        else
        {
            _1402 = _1395;
        }
        if (_1402)
        {
            texcoord = vec2(vTexCoord.x, texcoord.y);
        }
    }
    highp vec2 yy = vec2(0.0, global.OriginalSize.w);
    highp vec2 xx = vec2(global.OriginalSize.z, 0.0);
    highp vec2 y2 = yy + yy;
    highp vec2 param_3 = texcoord;
    highp vec2 _1426 = Warp(param_3);
    highp vec2 pos = _1426;
    bool not_same = texture(PerfPass, pos).w < 0.5;
    highp vec3 color = vec3(0.0);
    bool _1446;
    if (!not_same)
    {
        bool _1445;
        if (interb)
        {
            _1445 = global.no_scanlines < 0.02500000037252902984619140625;
        }
        else
        {
            _1445 = interb;
        }
        _1446 = _1445;
    }
    else
    {
        _1446 = not_same;
    }
    if (_1446)
    {
        highp vec4 SourceSize = global.OriginalSize;
        highp float SourceY = SourceSize.y;
        highp float sy = 1.0;
        if (global.intres > 0.25)
        {
            sy = global.intres;
        }
        SourceSize *= vec4(1.0, 1.0 / sy, 1.0, sy);
        highp float gamma = 1.0 / texture(LinearizePass, vec2(0.25)).w;
        bvec2 _1482 = bvec2(params.IOS > 2.5);
        highp vec2 cpos = vec2(_1482.x ? vTexCoord.x : texcoord.x, _1482.y ? vTexCoord.y : texcoord.y);
        highp vec2 param_4 = cpos;
        highp vec2 _1487 = Warp(param_4);
        highp vec2 param_5 = _1487;
        highp float _1489 = corner(param_5);
        highp float corner0 = _1489;
        highp float coffset = 0.5;
        highp vec2 ps = SourceSize.zw;
        highp float OGL2Pos = (pos.y * SourceSize.y) - coffset;
        highp float f = fract(OGL2Pos);
        highp vec2 dx = vec2(ps.x, 0.0);
        highp vec2 dy = vec2(0.0, ps.y);
        highp vec2 pC4;
        pC4.y = (floor(OGL2Pos) * ps.y) + (0.5 * ps.y);
        pC4.x = pos.x;
        if (global.intres == 0.5)
        {
            pC4.y = (floor(pC4.y * global.OriginalSize.y) * global.OriginalSize.w) + (0.5 * global.OriginalSize.w);
        }
        bool _1552;
        if (interb)
        {
            _1552 = global.no_scanlines < 0.02500000037252902984619140625;
        }
        else
        {
            _1552 = interb;
        }
        if (_1552)
        {
            pC4.y = pos.y - (params.inters * SourceSize.w);
        }
        else
        {
            if (interb)
            {
                pC4.y += (smoothstep(0.4000000059604644775390625 - (0.5 * global.no_scanlines), 0.60000002384185791015625 + (0.5 * global.no_scanlines), f) * SourceSize.w);
            }
        }
        highp vec3 color1 = texture(Source, pC4).xyz;
        highp vec3 dcolor1 = color1;
        dcolor1.x = texture(Source, pC4 + (dx * params.DER)).x;
        dcolor1.y = texture(Source, pC4 + (dx * params.DEG)).y;
        dcolor1.z = texture(Source, pC4 + (dx * params.DEB)).z;
        color1 = mix(color1, dcolor1, vec3(params.DES));
        highp vec3 scolor1 = texture(Source, pC4).www;
        bool _1645;
        if (interb)
        {
            _1645 = global.no_scanlines < 0.02500000037252902984619140625;
        }
        else
        {
            _1645 = interb;
        }
        if (_1645)
        {
            pC4.y = pos.y + (params.inters * SourceSize.w);
        }
        else
        {
            pC4 += dy;
        }
        if (global.intres == 0.5)
        {
            pC4.y = (floor((pos.y + (0.3300000131130218505859375 * dy.y)) * global.OriginalSize.y) * global.OriginalSize.w) + (0.5 * global.OriginalSize.w);
        }
        highp vec3 color2 = texture(Source, pC4).xyz;
        highp vec3 dcolor2 = color2;
        dcolor2.x = texture(Source, pC4 + (dx * params.DER)).x;
        dcolor2.y = texture(Source, pC4 + (dx * params.DEG)).y;
        dcolor2.z = texture(Source, pC4 + (dx * params.DEB)).z;
        color2 = mix(color2, dcolor2, vec3(params.DES));
        highp vec3 scolor2 = texture(Source, pC4).www;
        highp vec3 ctmp = color1;
        highp vec3 mcolor = scolor1;
        highp float w3 = 1.0;
        color = color1;
        highp vec3 one = vec3(1.0);
        highp vec3 clip = one;
        if (!interb)
        {
            highp float shape1 = mix(params.scanline1, params.scanline2, f);
            highp float shape2 = mix(params.scanline1, params.scanline2, 1.0 - f);
            highp float param_6 = f;
            highp float wt1 = st(param_6);
            highp float param_7 = 1.0 - f;
            highp float wt2 = st(param_7);
            highp vec3 color00 = (color1 * wt1) + (color2 * wt2);
            highp vec3 scolor0 = (scolor1 * wt1) + (scolor2 * wt2);
            ctmp = color00 / vec3(wt1 + wt2);
            highp vec3 sctmp = max(scolor0 / vec3(wt1 + wt2), ctmp);
            mcolor = sctmp;
            highp vec3 cref1 = mix(sctmp, scolor1, vec3(params.beam_size));
            highp float creff1 = pow(max(max(cref1.x, cref1.y), cref1.z), global.scan_falloff);
            highp vec3 cref2 = mix(sctmp, scolor2, vec3(params.beam_size));
            highp float creff2 = pow(max(max(cref2.x, cref2.y), cref2.z), global.scan_falloff);
            highp float f1 = f;
            highp float f2 = 1.0 - f;
            highp float mc1 = max(max(color1.x, color1.y), color1.z) + 1.0000000133514319600180897396058e-10;
            highp float mc2 = max(max(color2.x, color2.y), color2.z) + 1.0000000133514319600180897396058e-10;
            cref1 = color1 / vec3(mc1);
            cref2 = color2 / vec3(mc2);
            highp vec3 w1;
            highp vec3 w2;
            if (params.gsl < 0.5)
            {
                highp float param_8 = f1;
                highp float param_9 = creff1;
                highp float param_10 = shape1;
                highp vec3 param_11 = cref1;
                w1 = sw0(param_8, param_9, param_10, param_11);
                highp float param_12 = f2;
                highp float param_13 = creff2;
                highp float param_14 = shape2;
                highp vec3 param_15 = cref2;
                w2 = sw0(param_12, param_13, param_14, param_15);
            }
            else
            {
                if (params.gsl == 1.0)
                {
                    highp float param_16 = f1;
                    highp float param_17 = creff1;
                    highp float param_18 = shape1;
                    highp vec3 param_19 = cref1;
                    highp vec3 _1914 = sw1(param_16, param_17, param_18, param_19);
                    w1 = _1914;
                    highp float param_20 = f2;
                    highp float param_21 = creff2;
                    highp float param_22 = shape2;
                    highp vec3 param_23 = cref2;
                    highp vec3 _1923 = sw1(param_20, param_21, param_22, param_23);
                    w2 = _1923;
                }
                else
                {
                    highp float param_24 = f1;
                    highp float param_25 = creff1;
                    highp float param_26 = shape1;
                    highp vec3 param_27 = cref1;
                    w1 = sw2(param_24, param_25, param_26, param_27);
                    highp float param_28 = f2;
                    highp float param_29 = creff2;
                    highp float param_30 = shape2;
                    highp vec3 param_31 = cref2;
                    w2 = sw2(param_28, param_29, param_30, param_31);
                }
            }
            highp vec3 w4 = w1 + w2;
            highp float wf1 = max(max(w4.x, w4.y), w4.z);
            w3 = wf1;
            if (wf1 > 1.0)
            {
                wf1 = 1.0 / wf1;
                w1 *= wf1;
                w2 *= wf1;
            }
            highp vec3 cd1 = one;
            highp vec3 cd2 = one;
            if (abs(params.vertmask) > 0.02500000037252902984619140625)
            {
                highp float vm = sqrt(abs(params.vertmask));
                highp float v_high1 = 1.0 + (0.300000011920928955078125 * vm);
                highp float v_high2 = 1.0 + (0.60000002384185791015625 * vm);
                highp float v_low = 1.0 - vm;
                highp float ds1 = min(max(1.0 - (w3 * w3), 2.5 * f1), 1.0);
                highp float ds2 = min(max(1.0 - (w3 * w3), 2.5 * f2), 1.0);
                if (params.vertmask < 0.02500000037252902984619140625)
                {
                    cd1 = mix(one, vec3(v_high2, v_low, v_low), vec3(ds1));
                    cd2 = mix(one, vec3(v_low, v_high1, v_high1), vec3(ds2));
                }
                else
                {
                    cd1 = mix(one, vec3(v_high1, v_low, v_high1), vec3(ds1));
                    cd2 = mix(one, vec3(v_low, v_high2, v_low), vec3(ds2));
                }
            }
            highp float aclips = abs(params.clips);
            if (aclips > 0.004999999888241291046142578125)
            {
                sy = mc1;
                bvec3 _2065 = bvec3(params.clips > 0.0);
                clip = vec3(_2065.x ? w1.x : vec3(1.0).x, _2065.y ? w1.y : vec3(1.0).y, _2065.z ? w1.z : vec3(1.0).z);
                highp float sat = 1.00010001659393310546875 - min(min(cref1.x, cref1.y), cref1.z);
                highp vec3 param_32 = pow(color1, vec3(0.699999988079071044921875) - vec3(0.324999988079071044921875 * sat));
                highp float param_33 = sy;
                color1 = mix(color1, plant(param_32, param_33), (clip * pow(sat, 0.33329999446868896484375)) * aclips);
                sy = mc2;
                bvec3 _2104 = bvec3(params.clips > 0.0);
                clip = vec3(_2104.x ? w2.x : vec3(1.0).x, _2104.y ? w2.y : vec3(1.0).y, _2104.z ? w2.z : vec3(1.0).z);
                sat = 1.00010001659393310546875 - min(min(cref2.x, cref2.y), cref2.z);
                highp vec3 param_34 = pow(color2, vec3(0.699999988079071044921875) - vec3(0.324999988079071044921875 * sat));
                highp float param_35 = sy;
                color2 = mix(color2, plant(param_34, param_35), (clip * pow(sat, 0.33329999446868896484375)) * aclips);
            }
            color = ((color1 * w1) * cd1) + ((color2 * w2) * cd2);
            color = min(color, vec3(1.0));
        }
        if (interb)
        {
            color = color1;
            mcolor = scolor1;
            ctmp = color;
        }
        highp vec3 param_36 = color;
        color = gc(param_36);
        highp float mx = max(max(mcolor.x, mcolor.y), mcolor.z);
        highp float mxg = mx;
        mx = pow(mx, 1.39999997615814208984375 / gamma);
        highp vec2 param_37 = pos;
        highp vec2 param_38 = xx * global.bloom_size;
        highp vec2 param_39 = (yy * 0.75) * global.bloom_size;
        highp vec3 Bloom = calculate_bloom(param_37, param_38, param_39);
        highp float colmx = max(max(ctmp.x, ctmp.y), ctmp.z);
        highp vec3 orig1 = color;
        highp vec3 cmask = one;
        highp float mask_compensate = 1.0;
        if (params.shadowMask > (-0.5))
        {
            highp float mwidth = _2210[int(params.shadowMask)];
            if (params.shadowMask > 4.5)
            {
                mask_compensate = 1.3250000476837158203125;
            }
            highp vec2 maskcoord = (vTexCoord * global.OutputSize.xy) * 1.000010013580322265625;
            highp vec2 scoord = maskcoord;
            mwidth *= params.masksize;
            bool zoomed = abs(global.mask_zoom) > 0.5;
            highp float mscale = 1.0;
            highp vec2 maskcoord0 = maskcoord;
            maskcoord.y = floor(maskcoord.y / params.masksize);
            highp float mwidth1 = max(mwidth + global.mask_zoom, 2.0);
            highp float swidth = mwidth1;
            if (global.mshift > 0.25)
            {
                highp float stagg_lvl = 1.0;
                if (fract(global.mshift) > 0.25)
                {
                    stagg_lvl = 2.0;
                }
                highp float next_line = float(floor(mod(maskcoord.y, 2.0 * stagg_lvl)) < stagg_lvl);
                maskcoord0.x += (next_line * floor(0.5 * mwidth1));
            }
            maskcoord = maskcoord0 / vec2(params.masksize);
            if (!zoomed)
            {
                highp vec2 param_40 = floor(maskcoord);
                highp float param_41 = mx;
                highp vec3 _2304 = Mask(param_40, param_41);
                cmask = _2304;
            }
            else
            {
                mscale = mwidth1 / mwidth;
                highp float mlerp = fract(maskcoord.x / mscale);
                if (global.mzoom_sh > 0.02500000037252902984619140625)
                {
                    mlerp = clamp(((1.0 + global.mzoom_sh) * mlerp) - (0.5 * global.mzoom_sh), 0.0, 1.0);
                }
                highp float mcoord = floor(maskcoord.x / mscale);
                bool _2339 = params.shadowMask == 12.0;
                bool _2346;
                if (_2339)
                {
                    _2346 = global.mask_zoom == (-2.0);
                }
                else
                {
                    _2346 = _2339;
                }
                if (_2346)
                {
                    mcoord = ceil(maskcoord.x / mscale);
                }
                highp vec2 param_42 = vec2(mcoord, maskcoord.y);
                highp float param_43 = mx;
                highp vec3 _2361 = Mask(param_42, param_43);
                highp vec2 param_44 = vec2(mcoord + 1.0, maskcoord.y);
                highp float param_45 = mx;
                highp vec3 _2370 = Mask(param_44, param_45);
                cmask = mix(_2361, _2370, vec3(mlerp));
            }
            if (params.slotwidth > 0.5)
            {
                swidth = params.slotwidth;
            }
            highp float smask = 1.0;
            highp float sm_offset = 0.0;
            bool _2386 = params.shadowMask == 0.0;
            bool _2393;
            if (!_2386)
            {
                _2393 = params.shadowMask == 2.0;
            }
            else
            {
                _2393 = _2386;
            }
            bool _2400;
            if (!_2393)
            {
                _2400 = params.shadowMask == 5.0;
            }
            else
            {
                _2400 = _2393;
            }
            bool _2407;
            if (!_2400)
            {
                _2407 = params.shadowMask == 6.0;
            }
            else
            {
                _2407 = _2400;
            }
            bool _2414;
            if (!_2407)
            {
                _2414 = params.shadowMask == 8.0;
            }
            else
            {
                _2414 = _2407;
            }
            bool _2421;
            if (!_2414)
            {
                _2421 = params.shadowMask == 11.0;
            }
            else
            {
                _2421 = _2414;
            }
            bool bsm_offset = _2421;
            if (zoomed)
            {
                if ((global.mask_layout < 0.5) && bsm_offset)
                {
                    sm_offset = 1.0;
                }
                else
                {
                    if (bsm_offset)
                    {
                        sm_offset = -1.0;
                    }
                }
            }
            highp vec2 param_46 = scoord + vec2(sm_offset, 0.0);
            highp float param_47 = mx;
            highp float param_48 = swidth;
            highp float _2446 = SlotMask(param_46, param_47, param_48);
            smask = _2446;
            smask = clamp(smask + mix(global.smask_mit, 0.0, w3 * pow(colmx, 0.300000011920928955078125)), 0.0, 1.0);
            cmask *= smask;
            if (abs(global.mask_bloom) > 0.02500000037252902984619140625)
            {
                highp float maxbl = max(max(max(Bloom.x, Bloom.y), Bloom.z), mxg);
                maxbl *= max(mix(1.0, 2.0 - colmx, global.bloom_dist), 0.0);
                if (global.mask_bloom > 0.02500000037252902984619140625)
                {
                    cmask = max(min(cmask + vec3(maxbl * global.mask_bloom), vec3(1.0)), cmask);
                }
                else
                {
                    highp vec3 param_49 = pow(Bloom, vec3(0.3499999940395355224609375));
                    highp float param_50 = maxbl;
                    cmask = max(mix(cmask, (cmask * (1.0 - (0.5 * maxbl))) + plant(param_49, param_50), vec3(-global.mask_bloom)), cmask);
                }
            }
            color *= cmask;
            color = min(color, vec3(1.0));
            cmask = min(cmask, vec3(1.0));
        }
        highp float bb = mix(params.brightboost * mask_compensate, params.brightboost1, mx);
        color *= bb;
        if (params.bloom > 0.02500000037252902984619140625)
        {
            highp vec3 Bloom1 = min(Bloom * (orig1 + color), max(((vec3(colmx) + orig1) - color) * 0.5, vec3(0.0)));
            Bloom1 = (Bloom1 + mix(Bloom1, mix(orig1 * colmx, Bloom1, vec3(0.5)), vec3(1.0) - color)) * 0.5;
            Bloom1 *= mix(1.0, 2.0 - colmx, global.bloom_dist);
            color += (Bloom1 * params.bloom);
        }
        highp vec3 hcmask = mix(one, cmask, vec3(global.hmask1));
        if (params.halation > 0.02500000037252902984619140625)
        {
            highp float mbl = max(max(Bloom.x, Bloom.y), Bloom.z);
            highp vec3 param_51 = (Bloom + orig1) + ((Bloom * Bloom) * Bloom);
            highp float param_52 = min(mbl * mbl, 0.75);
            Bloom = plant(param_51, param_52);
            color += ((((hcmask * (2.0 * mix(1.0, w3, 0.5 * colmx))) * Bloom) * mix(1.0, 2.0 - colmx, global.bloom_dist)) * params.halation);
        }
        color = clamp(color, vec3(0.0), vec3(1.0));
        color = pow(color, vec3(1.0 / params.RETROTUBE_FIELD_24_gamma));
        highp vec3 _2669 = (color * corner0) * global.post_br;
        result.x = _2669.x;
        result.y = _2669.y;
        result.z = _2669.z;
    }
    FragColor = vec4(result.xyz, 1.0);
}

