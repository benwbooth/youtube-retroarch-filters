#version 300 es
precision highp float;
precision highp int;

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
    highp float bsize1;
    highp float intres;
    highp float c_shape;
    highp float barspeed;
    highp float barintensity;
    highp float bardir;
    highp float internal_res;
    highp float scangamma;
    highp float sborder;
    highp float scan_falloff;
    highp float overscanX;
    highp float overscanY;
    highp float VShift;
    highp float bloom_dist;
    highp float bmask1;
    highp float hmask1;
    highp float interm;
};

uniform UBO global;

struct Push
{
    highp float IOS;
    highp float brightboost;
    highp float brightboost1;
    highp float gsl;
    highp float scanline1;
    highp float scanline2;
    highp float beam_min;
    highp float beam_max;
    highp float beam_size;
    highp float glow;
    highp float inters;
    highp float bloom;
    highp float halation;
    highp float scans;
    highp float gamma_c;
    highp float gamma_c2;
    highp float no_scanlines;
    highp float MAXS;
    highp float tds;
    highp float clips;
    highp float hiscan;
    highp float SIGMA_VER;
    highp float VSHARPNESS;
    highp float HARNG;
    highp float HSHARP;
    highp float S_SHARP;
    highp float rolling_scan;
};

uniform Push params;

uniform highp sampler2D Pass1;
uniform highp sampler2D LinearizePass;
uniform highp sampler2D BloomPass;
uniform highp sampler2D PrePass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float invsqrsigma;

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

highp float gaussian(highp float x)
{
    return exp(((-x) * x) * invsqrsigma);
}

highp vec3 v_resample(highp vec2 tex0, highp vec4 Size)
{
    highp float f = fract(Size.y * tex0.y);
    f = 0.5 - f;
    highp vec2 tex = tex0;
    tex.y = (floor(Size.y * tex.y) * Size.w) + (0.5 * Size.w);
    highp vec3 color = vec3(0.0);
    highp vec2 dy = vec2(0.0, Size.w);
    highp float w = 0.0;
    highp float wsum = 0.0;
    highp vec3 cmax = vec3(0.0);
    highp vec3 cmin = vec3(1.0);
    highp float vsharpness = max((params.VSHARPNESS * global.internal_res) * (1.0 / (1.0 + params.hiscan)), 0.60000002384185791015625);
    highp float param = vsharpness;
    highp float sharp = gaussian(param) * params.S_SHARP;
    highp float maxsharp = params.MAXS;
    highp float FPR = vsharpness;
    highp float FPRi = 1.0 / vsharpness;
    highp float fpx = 0.0;
    highp float _432 = ceil(2.0 * FPR);
    highp float _435 = -_432;
    highp float LOOPSIZE = _432;
    highp float n = _435;
    do
    {
        highp vec3 pixel = texture(Pass1, tex + (dy * n)).xyz;
        highp float param_1 = n + f;
        w = gaussian(param_1) - sharp;
        fpx = (abs(n + f) - FPR) * FPRi;
        if (w < 0.0)
        {
            w = max(w, mix(-maxsharp, 0.0, pow(clamp(fpx, 0.0, 1.0), params.HSHARP)));
        }
        else
        {
            cmax = max(cmax, pixel);
            cmin = min(cmin, pixel);
        }
        color += (pixel * w);
        wsum += w;
        n += 1.0;
    } while (n <= LOOPSIZE);
    color /= vec3(wsum);
    color = clamp(mix(clamp(color, cmin, cmax), color, vec3(params.HARNG)), vec3(0.0), vec3(1.0));
    return color;
}

highp float st(highp float x)
{
    return exp2(((-10.0) * x) * x);
}

highp vec3 sw0(highp float x, highp float color, highp float scanline, highp vec3 c)
{
    highp float tmp = mix(params.beam_min, params.beam_max, color);
    highp vec3 sat = mix(vec3(1.0) + vec3(1.5 * params.scans), vec3(1.0), c);
    highp float ex = x * tmp;
    highp float _143;
    if (params.gsl > (-0.5))
    {
        _143 = ex * ex;
    }
    else
    {
        _143 = mix(ex * ex, (ex * ex) * ex, 0.4000000059604644775390625);
    }
    ex = _143;
    return exp2(sat * ((-scanline) * ex));
}

highp vec3 sw1(inout highp float x, highp float color, highp float scanline, highp vec3 c)
{
    x = mix(x, params.beam_min * x, max(x - (0.4000000059604644775390625 * color), 0.0));
    highp vec3 sat = mix(vec3(1.0) + vec3(1.5 * params.scans), vec3(1.0), c);
    highp float tmp = mix(1.2000000476837158203125 * params.beam_min, params.beam_max, color);
    highp float ex = x * tmp;
    return exp2(sat * (((-scanline) * ex) * ex));
}

highp vec3 sw2(highp float x, highp float color, highp float scanline, highp vec3 c)
{
    highp float tmp = mix((2.5 - (0.5 * color)) * params.beam_min, params.beam_max, color);
    highp vec3 sat = mix(vec3(1.0) + vec3(1.5 * params.scans), vec3(1.0), c);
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

void main()
{
    invsqrsigma = 1.0 / ((((((2.0 * params.SIGMA_VER) * params.SIGMA_VER) * global.internal_res) * (1.0 / (1.0 + params.hiscan))) * global.internal_res) * (1.0 / (1.0 + params.hiscan)));
    highp vec2 prescalex = vec2(textureSize(LinearizePass, 0)) / global.OriginalSize.xy;
    highp vec4 SourceSize = vec4(global.SourceSize.x, global.OriginalSize.y, global.SourceSize.z, global.OriginalSize.w);
    highp float gamma_in = 1.0 / texture(LinearizePass, vec2(0.25)).w;
    highp float intera = texture(LinearizePass, vec2(0.75, 0.25)).w;
    bool hscan = params.hiscan > 0.5;
    bool _588 = intera < 0.3499999940395355224609375;
    bool _595;
    if (_588)
    {
        _595 = global.interm == 5.0;
    }
    else
    {
        _595 = _588;
    }
    bool inter6 = _595;
    bool _601 = (intera < 0.3499999940395355224609375) && (!inter6);
    bool _610;
    if (!_601)
    {
        _610 = params.no_scanlines > 0.02500000037252902984619140625;
    }
    else
    {
        _610 = _601;
    }
    bool interb = _610 && (!hscan);
    bool _619 = abs(intera - 0.5) < 0.0500000007450580596923828125;
    bool _625;
    if (_619)
    {
        _625 = params.no_scanlines == 0.0;
    }
    else
    {
        _625 = _619;
    }
    bool vgascan = _625;
    highp float SourceY = SourceSize.y;
    highp float sy = 1.0;
    if (global.intres == 1.0)
    {
        sy = max(round(SourceY / 224.0), 1.0);
    }
    bool _643 = global.intres > 0.25;
    bool _649;
    if (_643)
    {
        _649 = global.intres != 1.0;
    }
    else
    {
        _649 = _643;
    }
    if (_649)
    {
        sy = global.intres;
    }
    if (inter6)
    {
        sy *= 2.0;
    }
    if (vgascan)
    {
        sy = 0.5;
    }
    else
    {
        if (abs(intera - 0.75) < 0.0500000007450580596923828125)
        {
            sy = 1.0;
        }
    }
    SourceSize *= vec4(1.0, 1.0 / sy, 1.0, sy);
    highp vec2 texcoord = vTexCoord;
    if ((params.IOS > 0.0) && (!interb))
    {
        highp vec2 ofactor = global.OutputSize.xy / global.OriginalSize.xy;
        highp vec2 _699;
        if (params.IOS < 2.5)
        {
            _699 = floor(ofactor);
        }
        else
        {
            _699 = ceil(ofactor);
        }
        highp vec2 intfactor = _699;
        highp vec2 diff = ofactor / intfactor;
        highp float scan = diff.y;
        highp vec2 param = texcoord;
        highp float param_1 = scan;
        highp float param_2 = scan;
        highp vec2 _721 = Overscan(param, param_1, param_2);
        texcoord = _721;
        bool _724 = params.IOS == 1.0;
        bool _732;
        if (!_724)
        {
            _732 = params.IOS == 3.0;
        }
        else
        {
            _732 = _724;
        }
        if (_732)
        {
            texcoord = vec2(vTexCoord.x, texcoord.y);
        }
    }
    texcoord.y -= (global.VShift * global.OriginalSize.w);
    highp vec2 param_3 = texcoord;
    highp float param_4 = (global.OriginalSize.x - global.overscanX) / global.OriginalSize.x;
    highp float param_5 = (global.OriginalSize.y - global.overscanY) / global.OriginalSize.y;
    highp vec2 _772 = Overscan(param_3, param_4, param_5);
    texcoord = _772;
    highp vec2 param_6 = texcoord;
    highp vec2 _776 = Warp(param_6);
    highp vec2 pos = _776;
    highp float ii = float(inter6) * floor(mod(float(global.FrameCount), 2.0));
    highp float coffset = 0.5 + (0.5 * ii);
    highp vec2 ps = SourceSize.zw;
    highp float OGL2Pos = (pos.y * SourceSize.y) - coffset;
    highp float f = fract(OGL2Pos);
    highp vec2 dx = vec2(ps.x, 0.0);
    highp vec2 dy = vec2(0.0, ps.y);
    highp vec2 pC4;
    pC4.y = (floor(OGL2Pos) * ps.y) + (0.5 * ps.y);
    pC4.y += ((float(inter6) * 0.25) * dy.y);
    pC4.x = pos.x;
    bool _840 = global.intres == 0.5;
    bool _846;
    if (_840)
    {
        _846 = prescalex.y < 1.5;
    }
    else
    {
        _846 = _840;
    }
    if (_846 || vgascan)
    {
        pC4.y = (floor(pC4.y * global.OriginalSize.y) * global.OriginalSize.w) + (0.5 * global.OriginalSize.w);
    }
    bool _871;
    if (interb)
    {
        _871 = params.no_scanlines > 0.02500000037252902984619140625;
    }
    else
    {
        _871 = interb;
    }
    if (_871)
    {
        pC4.y += (smoothstep(0.4000000059604644775390625 - (0.5 * params.no_scanlines), 0.60000002384185791015625 + (0.5 * params.no_scanlines), f) * SourceSize.w);
    }
    highp vec3 color1 = texture(Pass1, pC4).xyz;
    highp vec3 scolor1 = texture(Pass1, pC4).www;
    highp float prescaley = float(textureSize(LinearizePass, 0).y) / global.OriginalSize.y;
    bool _916;
    if (interb)
    {
        _916 = params.no_scanlines < 0.0500000007450580596923828125;
    }
    else
    {
        _916 = interb;
    }
    bool _923;
    if (!_916)
    {
        _923 = hscan && vgascan;
    }
    else
    {
        _923 = _916;
    }
    if (_923 || hscan)
    {
        highp vec2 param_7 = pos;
        highp vec4 param_8 = SourceSize * vec4(1.0, prescaley, 1.0, 1.0 / prescaley);
        color1 = v_resample(param_7, param_8);
    }
    color1 = pow(color1, vec3(global.scangamma / gamma_in));
    pC4 += dy;
    bool _951 = global.intres == 0.5;
    bool _957;
    if (_951)
    {
        _957 = prescalex.y < 1.5;
    }
    else
    {
        _957 = _951;
    }
    if (_957 || vgascan)
    {
        pC4.y = (floor((pos.y + (0.3300000131130218505859375 * dy.y)) * global.OriginalSize.y) * global.OriginalSize.w) + (0.5 * global.OriginalSize.w);
    }
    highp vec3 color2 = texture(Pass1, pC4).xyz;
    highp vec3 scolor2 = texture(Pass1, pC4).www;
    color2 = pow(color2, vec3(global.scangamma / gamma_in));
    highp vec3 ctmp = color1;
    highp float w3 = 1.0;
    highp vec3 color = color1;
    highp vec3 one = vec3(1.0);
    if (hscan)
    {
        color2 = color1;
        scolor2 = scolor1;
    }
    if ((!interb) || hscan)
    {
        highp float shape1 = mix(params.scanline1, params.scanline2, f);
        highp float shape2 = mix(params.scanline1, params.scanline2, 1.0 - f);
        highp float param_9 = f;
        highp float wt1 = st(param_9);
        highp float param_10 = 1.0 - f;
        highp float wt2 = st(param_10);
        highp vec3 color00 = (color1 * wt1) + (color2 * wt2);
        highp vec3 scolor0 = (scolor1 * wt1) + (scolor2 * wt2);
        ctmp = color00 / vec3(wt1 + wt2);
        highp vec3 sctmp = max(scolor0 / vec3(wt1 + wt2), ctmp);
        if (abs(params.rolling_scan) > 0.004999999888241291046142578125)
        {
            color1 = ctmp;
            color2 = ctmp;
            scolor1 = sctmp;
            scolor2 = sctmp;
        }
        highp vec3 cref1 = mix(sctmp, scolor1, vec3(params.beam_size));
        highp float creff1 = pow(max(max(cref1.x, cref1.y), cref1.z), global.scan_falloff);
        highp vec3 cref2 = mix(sctmp, scolor2, vec3(params.beam_size));
        highp float creff2 = pow(max(max(cref2.x, cref2.y), cref2.z), global.scan_falloff);
        if (params.tds > 0.5)
        {
            shape1 = mix(params.scanline2, shape1, creff1);
            shape2 = mix(params.scanline2, shape2, creff2);
        }
        highp float scanpix = global.OriginalSize.y / global.OutputSize.y;
        highp float f1 = fract(f - ((params.rolling_scan * float(global.FrameCount)) * scanpix));
        highp float f2 = 1.0 - f1;
        highp float mc1 = max(max(color1.x, color1.y), color1.z) + 1.0000000133514319600180897396058e-10;
        highp float mc2 = max(max(color2.x, color2.y), color2.z) + 1.0000000133514319600180897396058e-10;
        cref1 = color1 / vec3(mc1);
        cref2 = color2 / vec3(mc2);
        highp vec3 w1;
        highp vec3 w2;
        if (params.gsl < 0.5)
        {
            highp float param_11 = f1;
            highp float param_12 = creff1;
            highp float param_13 = shape1;
            highp vec3 param_14 = cref1;
            w1 = sw0(param_11, param_12, param_13, param_14);
            highp float param_15 = f2;
            highp float param_16 = creff2;
            highp float param_17 = shape2;
            highp vec3 param_18 = cref2;
            w2 = sw0(param_15, param_16, param_17, param_18);
        }
        else
        {
            if (params.gsl == 1.0)
            {
                highp float param_19 = f1;
                highp float param_20 = creff1;
                highp float param_21 = shape1;
                highp vec3 param_22 = cref1;
                highp vec3 _1224 = sw1(param_19, param_20, param_21, param_22);
                w1 = _1224;
                highp float param_23 = f2;
                highp float param_24 = creff2;
                highp float param_25 = shape2;
                highp vec3 param_26 = cref2;
                highp vec3 _1233 = sw1(param_23, param_24, param_25, param_26);
                w2 = _1233;
            }
            else
            {
                highp float param_27 = f1;
                highp float param_28 = creff1;
                highp float param_29 = shape1;
                highp vec3 param_30 = cref1;
                w1 = sw2(param_27, param_28, param_29, param_30);
                highp float param_31 = f2;
                highp float param_32 = creff2;
                highp float param_33 = shape2;
                highp vec3 param_34 = cref2;
                w2 = sw2(param_31, param_32, param_33, param_34);
            }
        }
        highp vec3 w3_1 = w1 + w2;
        highp float wf1 = max(max(w3_1.x, w3_1.y), w3_1.z);
        if (wf1 > 1.0)
        {
            wf1 = 1.0 / wf1;
            w1 *= wf1;
            w2 *= wf1;
        }
        if (abs(params.clips) > 0.004999999888241291046142578125)
        {
            sy = mc1;
            bvec3 _1290 = bvec3(params.clips > 0.0);
            one = vec3(_1290.x ? w1.x : vec3(1.0).x, _1290.y ? w1.y : vec3(1.0).y, _1290.z ? w1.z : vec3(1.0).z);
            highp float sat = 1.00010001659393310546875 - min(min(cref1.x, cref1.y), cref1.z);
            highp vec3 param_35 = pow(color1, vec3(0.699999988079071044921875) - vec3(0.324999988079071044921875 * sat));
            highp float param_36 = sy;
            color1 = mix(color1, plant(param_35, param_36), (one * pow(sat, 0.33329999446868896484375)) * abs(params.clips));
            sy = mc2;
            bvec3 _1332 = bvec3(params.clips > 0.0);
            one = vec3(_1332.x ? w2.x : vec3(1.0).x, _1332.y ? w2.y : vec3(1.0).y, _1332.z ? w2.z : vec3(1.0).z);
            sat = 1.00010001659393310546875 - min(min(cref2.x, cref2.y), cref2.z);
            highp vec3 param_37 = pow(color2, vec3(0.699999988079071044921875) - vec3(0.324999988079071044921875 * sat));
            highp float param_38 = sy;
            color2 = mix(color2, plant(param_37, param_38), (one * pow(sat, 0.33329999446868896484375)) * abs(params.clips));
        }
        highp vec3 param_39 = color1;
        highp vec3 param_40 = color2;
        color = (gc(param_39) * w1) + (gc(param_40) * w2);
        color = min(color, vec3(1.0));
    }
    if (interb)
    {
        highp vec3 param_41 = color1;
        color = gc(param_41);
    }
    highp float colmx = max(max(ctmp.x, ctmp.y), ctmp.z);
    color = pow(color, vec3(gamma_in / global.scangamma));
    FragColor = vec4(color, colmx);
}

