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
    highp float bloom;
    highp float halation;
    highp float scans;
    highp float gamma_c;
    highp float gamma_c2;
    highp float smart_ei;
    highp float ei_limit;
    highp float sth;
    highp float overscanX;
    highp float overscanY;
    highp float VShift;
    highp float c_shape;
    highp float intres;
    highp float prescalex;
    highp float scan_falloff;
    highp float bloom_dist;
    highp float scangamma;
    highp float bmask1;
    highp float hmask1;
    highp float interm;
};

uniform UBO global;

struct Push
{
    highp float TATE;
    highp float IOS;
    highp float OS;
    highp float BLOOM;
    highp float brightboost;
    highp float brightboost1;
    highp float gsl;
    highp float scanline1;
    highp float scanline2;
    highp float beam_min;
    highp float beam_max;
    highp float beam_size;
    highp float h_sharp;
    highp float s_sharp;
    highp float csize;
    highp float bsize1;
    highp float warpX;
    highp float warpY;
    highp float glow;
    highp float spike;
    highp float ring;
    highp float no_scanlines;
    highp float tds;
    highp float clips;
    highp float hiscan;
    highp float rolling_scan;
};

uniform Push params;

uniform highp sampler2D LinearizePass;
uniform highp sampler2D AvgLumPass;
uniform highp sampler2D PrePass;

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
    pos = mix(pos, vec2(pos.x * inversesqrt(1.0 - ((global.c_shape * pos.y) * pos.y)), pos.y * inversesqrt(1.0 - ((global.c_shape * pos.x) * pos.x))), vec2(params.warpX, params.warpY) / vec2(global.c_shape));
    return (pos * 0.5) + vec2(0.5);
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
    highp float _105;
    if (params.gsl > (-0.5))
    {
        _105 = ex * ex;
    }
    else
    {
        _105 = mix(ex * ex, (ex * ex) * ex, 0.4000000059604644775390625);
    }
    ex = _105;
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
    highp float mg = pow(mc, 1.0 / global.gamma_c);
    return (c * mg) / vec3(mc + 1.0000000133514319600180897396058e-10);
}

void main()
{
    highp vec2 prescalex = vec2(textureSize(LinearizePass, 0)) / global.OriginalSize.xy;
    highp vec4 SourceSize = global.OriginalSize * mix(vec4(prescalex.x, 1.0, 1.0 / prescalex.x, 1.0), vec4(1.0, prescalex.y, 1.0, 1.0 / prescalex.y), vec4(params.TATE));
    highp float lum = texture(AvgLumPass, vec2(0.5)).w;
    highp float gamma_in = 1.0 / texture(LinearizePass, vec2(0.25)).w;
    highp float intera = texture(LinearizePass, vec2(0.75, 0.25)).w;
    bool hscan = params.hiscan > 0.5;
    bool _402 = intera < 0.3499999940395355224609375;
    bool _409;
    if (_402)
    {
        _409 = global.interm == 6.0;
    }
    else
    {
        _409 = _402;
    }
    bool inter6 = _409;
    bool _415 = (intera < 0.3499999940395355224609375) && (!inter6);
    bool _424;
    if (!_415)
    {
        _424 = params.no_scanlines > 0.02500000037252902984619140625;
    }
    else
    {
        _424 = _415;
    }
    bool interb = _424 && (!hscan);
    bool notate = params.TATE < 0.5;
    bool _437 = abs(intera - 0.5) < 0.0500000007450580596923828125;
    bool _443;
    if (_437)
    {
        _443 = params.no_scanlines == 0.0;
    }
    else
    {
        _443 = _437;
    }
    bool vgascan = _443;
    highp float SourceY = mix(SourceSize.y, SourceSize.x, params.TATE);
    highp float sy = 1.0;
    if (global.intres == 1.0)
    {
        sy = max(round(SourceY / 224.0), 1.0);
    }
    bool _465 = global.intres > 0.25;
    bool _471;
    if (_465)
    {
        _471 = global.intres != 1.0;
    }
    else
    {
        _471 = _465;
    }
    if (_471)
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
    if (notate)
    {
        SourceSize *= vec4(1.0, 1.0 / sy, 1.0, sy);
    }
    else
    {
        SourceSize *= vec4(1.0 / sy, 1.0, sy, 1.0);
    }
    highp vec2 texcoord = vTexCoord;
    if ((params.IOS > 0.0) && (!interb))
    {
        highp vec2 ofactor = global.OutputSize.xy / global.OriginalSize.xy;
        highp vec2 _533;
        if (params.IOS < 2.5)
        {
            _533 = floor(ofactor);
        }
        else
        {
            _533 = ceil(ofactor);
        }
        highp vec2 intfactor = _533;
        highp vec2 diff = ofactor / intfactor;
        highp float scan = mix(diff.y, diff.x, params.TATE);
        highp vec2 param = texcoord;
        highp float param_1 = scan;
        highp float param_2 = scan;
        highp vec2 _560 = Overscan(param, param_1, param_2);
        texcoord = _560;
        bool _563 = params.IOS == 1.0;
        bool _571;
        if (!_563)
        {
            _571 = params.IOS == 3.0;
        }
        else
        {
            _571 = _563;
        }
        if (_571)
        {
            texcoord = mix(vec2(vTexCoord.x, texcoord.y), vec2(texcoord.x, vTexCoord.y), vec2(params.TATE));
        }
    }
    highp float factor = (1.0 + (((1.0 - (0.5 * params.OS)) * params.BLOOM) / 100.0)) - ((lum * params.BLOOM) / 100.0);
    highp vec2 param_3 = texcoord;
    highp float param_4 = factor;
    highp float param_5 = factor;
    highp vec2 _612 = Overscan(param_3, param_4, param_5);
    texcoord = _612;
    texcoord.y -= (global.VShift * global.OriginalSize.w);
    highp vec2 param_6 = texcoord;
    highp float param_7 = (global.OriginalSize.x - global.overscanX) / global.OriginalSize.x;
    highp float param_8 = (global.OriginalSize.y - global.overscanY) / global.OriginalSize.y;
    highp vec2 _645 = Overscan(param_6, param_7, param_8);
    texcoord = _645;
    highp vec2 param_9 = texcoord;
    highp vec2 _649 = Warp(param_9);
    highp vec2 pos = _649;
    bool smarte = (global.smart_ei > 0.00999999977648258209228515625) && notate;
    highp float ii = float(inter6) * floor(mod(float(global.FrameCount), 2.0));
    highp vec2 coffset = vec2(0.5, 0.5 + (0.5 * ii));
    highp vec2 ps = SourceSize.zw;
    highp vec2 OGL2Pos = (pos * SourceSize.xy) - coffset;
    highp vec2 fp = fract(OGL2Pos);
    highp vec2 dx = vec2(ps.x, 0.0);
    highp vec2 dy = vec2(0.0, ps.y);
    highp vec2 x2 = dx * 2.0;
    highp vec2 y2 = dy * 2.0;
    highp vec2 offx = dx;
    highp vec2 off2 = x2;
    highp vec2 offy = dy;
    highp float fpx = fp.x;
    if (!notate)
    {
        offx = dy;
        off2 = y2;
        offy = dx;
        fpx = fp.y;
    }
    highp float _720;
    if (notate)
    {
        _720 = fp.y;
    }
    else
    {
        _720 = fp.x;
    }
    highp float f = _720;
    highp vec2 pC4 = (floor(OGL2Pos) * ps) + (ps * 0.5);
    pC4.y += ((float(inter6) * 0.25) * dy.y);
    bool _751 = (global.intres == 0.5) && notate;
    bool _757;
    if (_751)
    {
        _757 = prescalex.y < 1.5;
    }
    else
    {
        _757 = _751;
    }
    if (_757 || vgascan)
    {
        pC4.y = (floor(pC4.y * global.OriginalSize.y) * global.OriginalSize.w) + (0.5 * global.OriginalSize.w);
    }
    bool _781 = (global.intres == 0.5) && (!notate);
    bool _787;
    if (_781)
    {
        _787 = prescalex.x < 1.5;
    }
    else
    {
        _787 = _781;
    }
    bool _795;
    if (!_787)
    {
        _795 = vgascan && (!notate);
    }
    else
    {
        _795 = _787;
    }
    if (_795)
    {
        pC4.x = (floor(pC4.x * global.OriginalSize.x) * global.OriginalSize.z) + (0.5 * global.OriginalSize.z);
    }
    bool _818;
    if (interb)
    {
        _818 = params.no_scanlines < 0.02500000037252902984619140625;
    }
    else
    {
        _818 = interb;
    }
    if (_818 && (!hscan))
    {
        pC4.y = pos.y;
    }
    else
    {
        if (interb)
        {
            pC4.y += (smoothstep(0.4000000059604644775390625 - (0.5 * params.no_scanlines), 0.60000002384185791015625 + (0.5 * params.no_scanlines), f) * mix(SourceSize.w, SourceSize.z, params.TATE));
        }
    }
    if (hscan)
    {
        pC4 = mix(vec2(pC4.x, pos.y), vec2(pos.x, pC4.y), vec2(params.TATE));
    }
    highp float zero = exp2(-params.h_sharp);
    highp float sharp1 = params.s_sharp * zero;
    highp float idiv = clamp(mix(SourceSize.x, SourceSize.y, params.TATE) / 400.0, 1.0, 2.0);
    highp float fdivider = max(min(mix(prescalex.x, prescalex.y, params.TATE), 2.0), idiv * float(interb));
    fdivider = 1.0 / max(fdivider, 1.0);
    highp float wl3 = (2.0 + fpx) * fdivider;
    highp float wl2 = (1.0 + fpx) * fdivider;
    highp float wl1 = fpx * fdivider;
    highp float wr1 = (1.0 - fpx) * fdivider;
    highp float wr2 = (2.0 - fpx) * fdivider;
    highp float wr3 = (3.0 - fpx) * fdivider;
    wl3 *= wl3;
    wl3 = exp2((-params.h_sharp) * wl3);
    wl2 *= wl2;
    wl2 = exp2((-params.h_sharp) * wl2);
    wl1 *= wl1;
    wl1 = exp2((-params.h_sharp) * wl1);
    wr1 *= wr1;
    wr1 = exp2((-params.h_sharp) * wr1);
    wr2 *= wr2;
    wr2 = exp2((-params.h_sharp) * wr2);
    wr3 *= wr3;
    wr3 = exp2((-params.h_sharp) * wr3);
    highp float fp1 = 1.0 - fpx;
    highp float twl3 = max(wl3 - sharp1, 0.0);
    highp float twl2 = max(wl2 - sharp1, mix(-0.119999997317790985107421875, 0.0, 1.0 - (fp1 * fp1)));
    highp float twl1 = max(wl1 - sharp1, -0.119999997317790985107421875);
    highp float twr1 = max(wr1 - sharp1, -0.119999997317790985107421875);
    highp float twr2 = max(wr2 - sharp1, mix(-0.119999997317790985107421875, 0.0, 1.0 - (fpx * fpx)));
    highp float twr3 = max(wr3 - sharp1, 0.0);
    bool sharp = sharp1 > 0.0;
    highp vec3 c1;
    highp vec3 c2;
    if (smarte)
    {
        twl3 = 0.0;
        twr3 = 0.0;
        c1 = texture(AvgLumPass, pC4).xyz;
        c2 = texture(AvgLumPass, pC4 + offy).xyz;
        c1 = max(c1 - vec3(global.sth), vec3(0.0));
        c2 = max(c2 - vec3(global.sth), vec3(0.0));
    }
    highp vec3 l3 = texture(LinearizePass, pC4 - off2).xyz;
    highp vec3 l2 = texture(LinearizePass, pC4 - offx).xyz;
    highp vec3 l1 = texture(LinearizePass, pC4).xyz;
    highp vec3 r1 = texture(LinearizePass, pC4 + offx).xyz;
    highp vec3 r2 = texture(LinearizePass, pC4 + off2).xyz;
    highp vec3 r3 = texture(LinearizePass, (pC4 + offx) + off2).xyz;
    highp vec3 colmin = min(min(l1, r1), min(l2, r2));
    highp vec3 colmax = max(max(l1, r1), max(l2, r2));
    if (smarte)
    {
        highp float pc = min(global.smart_ei * c1.y, global.ei_limit);
        highp float pl = min(global.smart_ei * max(c1.y, c1.x), global.ei_limit);
        highp float pr = min(global.smart_ei * max(c1.y, c1.z), global.ei_limit);
        twl1 = max(wl1 - pc, 0.00999999977648258209228515625 * wl1);
        twr1 = max(wr1 - pc, 0.00999999977648258209228515625 * wr1);
        twl2 = max(wl2 - pl, 0.00999999977648258209228515625 * wl2);
        twr2 = max(wr2 - pr, 0.00999999977648258209228515625 * wr2);
    }
    highp vec3 color1 = ((((((l3 * twl3) + (l2 * twl2)) + (l1 * twl1)) + (r1 * twr1)) + (r2 * twr2)) + (r3 * twr3)) / vec3(((((twl3 + twl2) + twl1) + twr1) + twr2) + twr3);
    if (sharp)
    {
        color1 = clamp(mix(clamp(color1, colmin, colmax), color1, vec3(params.ring)), vec3(0.0), vec3(1.0));
    }
    highp float ts = 0.02500000037252902984619140625;
    highp vec3 luma = vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875);
    highp float lm2 = max(max(l2.x, l2.y), l2.z);
    highp float lm1 = max(max(l1.x, l1.y), l1.z);
    highp float rm1 = max(max(r1.x, r1.y), r1.z);
    highp float rm2 = max(max(r2.x, r2.y), r2.z);
    highp float swl2 = max(twl2, 0.0) * (dot(l2, luma) + ts);
    highp float swl1 = max(twl1, 0.0) * (dot(l1, luma) + ts);
    highp float swr1 = max(twr1, 0.0) * (dot(r1, luma) + ts);
    highp float swr2 = max(twr2, 0.0) * (dot(r2, luma) + ts);
    highp float fscolor1 = ((((lm2 * swl2) + (lm1 * swl1)) + (rm1 * swr1)) + (rm2 * swr2)) / (((swl2 + swl1) + swr1) + swr2);
    highp vec3 scolor1 = vec3(clamp(mix(max(max(color1.x, color1.y), color1.z), fscolor1, params.spike), 0.0, 1.0));
    if (!interb)
    {
        color1 = pow(color1, vec3(global.scangamma / gamma_in));
    }
    highp vec3 color2;
    highp vec3 scolor2;
    if ((!interb) && (!hscan))
    {
        pC4 += offy;
        bool _1384 = (global.intres == 0.5) && notate;
        bool _1390;
        if (_1384)
        {
            _1390 = prescalex.y < 1.5;
        }
        else
        {
            _1390 = _1384;
        }
        if (_1390 || vgascan)
        {
            pC4.y = (floor((pos.y + (0.3300000131130218505859375 * offy.y)) * global.OriginalSize.y) * global.OriginalSize.w) + (0.5 * global.OriginalSize.w);
        }
        bool _1419 = (global.intres == 0.5) && (!notate);
        bool _1425;
        if (_1419)
        {
            _1425 = prescalex.x < 1.5;
        }
        else
        {
            _1425 = _1419;
        }
        bool _1433;
        if (!_1425)
        {
            _1433 = vgascan && (!notate);
        }
        else
        {
            _1433 = _1425;
        }
        if (_1433)
        {
            pC4.x = (floor((pos.x + (0.3300000131130218505859375 * offy.x)) * global.OriginalSize.x) * global.OriginalSize.z) + (0.5 * global.OriginalSize.z);
        }
        l3 = texture(LinearizePass, pC4 - off2).xyz;
        l2 = texture(LinearizePass, pC4 - offx).xyz;
        l1 = texture(LinearizePass, pC4).xyz;
        r1 = texture(LinearizePass, pC4 + offx).xyz;
        r2 = texture(LinearizePass, pC4 + off2).xyz;
        r3 = texture(LinearizePass, (pC4 + offx) + off2).xyz;
        colmin = min(min(l1, r1), min(l2, r2));
        colmax = max(max(l1, r1), max(l2, r2));
        if (smarte)
        {
            highp float pc_1 = min(global.smart_ei * c2.y, global.ei_limit);
            highp float pl_1 = min(global.smart_ei * max(c2.y, c2.x), global.ei_limit);
            highp float pr_1 = min(global.smart_ei * max(c2.y, c2.z), global.ei_limit);
            twl1 = max(wl1 - pc_1, 0.00999999977648258209228515625 * wl1);
            twr1 = max(wr1 - pc_1, 0.00999999977648258209228515625 * wr1);
            twl2 = max(wl2 - pl_1, 0.00999999977648258209228515625 * wl2);
            twr2 = max(wr2 - pr_1, 0.00999999977648258209228515625 * wr2);
        }
        color2 = ((((((l3 * twl3) + (l2 * twl2)) + (l1 * twl1)) + (r1 * twr1)) + (r2 * twr2)) + (r3 * twr3)) / vec3(((((twl3 + twl2) + twl1) + twr1) + twr2) + twr3);
        if (sharp)
        {
            color2 = clamp(mix(clamp(color2, colmin, colmax), color2, vec3(params.ring)), vec3(0.0), vec3(1.0));
        }
        lm2 = max(max(l2.x, l2.y), l2.z);
        lm1 = max(max(l1.x, l1.y), l1.z);
        rm1 = max(max(r1.x, r1.y), r1.z);
        rm2 = max(max(r2.x, r2.y), r2.z);
        swl2 = max(twl2, 0.0) * (dot(l2, luma) + ts);
        swl1 = max(twl1, 0.0) * (dot(l1, luma) + ts);
        swr1 = max(twr1, 0.0) * (dot(r1, luma) + ts);
        swr2 = max(twr2, 0.0) * (dot(r2, luma) + ts);
        highp float fscolor2 = ((((lm2 * swl2) + (lm1 * swl1)) + (rm1 * swr1)) + (rm2 * swr2)) / (((swl2 + swl1) + swr1) + swr2);
        scolor2 = vec3(clamp(mix(max(max(color2.x, color2.y), color2.z), fscolor2, params.spike), 0.0, 1.0));
        color2 = pow(color2, vec3(global.scangamma / gamma_in));
    }
    highp vec3 ctmp = color1;
    highp vec3 sctmp = color1;
    highp float w3 = 1.0;
    highp vec3 color = color1;
    highp vec3 one = vec3(1.0);
    if (hscan)
    {
        color2 = color1;
        scolor2 = scolor1;
    }
    if (!interb)
    {
        highp float shape1 = mix(params.scanline1, params.scanline2, f);
        highp float shape2 = mix(params.scanline1, params.scanline2, 1.0 - f);
        highp float param_10 = f;
        highp float wt1 = st(param_10);
        highp float param_11 = 1.0 - f;
        highp float wt2 = st(param_11);
        highp vec3 color00 = (color1 * wt1) + (color2 * wt2);
        highp vec3 scolor0 = (scolor1 * wt1) + (scolor2 * wt2);
        ctmp = color00 / vec3(wt1 + wt2);
        sctmp = scolor0 / vec3(wt1 + wt2);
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
        highp float scanpix = mix(global.OriginalSize.x / global.OutputSize.x, global.OriginalSize.y / global.OutputSize.y, float(notate));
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
            highp float param_12 = f1;
            highp float param_13 = creff1;
            highp float param_14 = shape1;
            highp vec3 param_15 = cref1;
            w1 = sw0(param_12, param_13, param_14, param_15);
            highp float param_16 = f2;
            highp float param_17 = creff2;
            highp float param_18 = shape2;
            highp vec3 param_19 = cref2;
            w2 = sw0(param_16, param_17, param_18, param_19);
        }
        else
        {
            if (params.gsl == 1.0)
            {
                highp float param_20 = f1;
                highp float param_21 = creff1;
                highp float param_22 = shape1;
                highp vec3 param_23 = cref1;
                highp vec3 _1957 = sw1(param_20, param_21, param_22, param_23);
                w1 = _1957;
                highp float param_24 = f2;
                highp float param_25 = creff2;
                highp float param_26 = shape2;
                highp vec3 param_27 = cref2;
                highp vec3 _1966 = sw1(param_24, param_25, param_26, param_27);
                w2 = _1966;
            }
            else
            {
                highp float param_28 = f1;
                highp float param_29 = creff1;
                highp float param_30 = shape1;
                highp vec3 param_31 = cref1;
                w1 = sw2(param_28, param_29, param_30, param_31);
                highp float param_32 = f2;
                highp float param_33 = creff2;
                highp float param_34 = shape2;
                highp vec3 param_35 = cref2;
                w2 = sw2(param_32, param_33, param_34, param_35);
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
            bvec3 _2024 = bvec3(params.clips > 0.0);
            one = vec3(_2024.x ? w1.x : vec3(1.0).x, _2024.y ? w1.y : vec3(1.0).y, _2024.z ? w1.z : vec3(1.0).z);
            highp float sat = 1.00010001659393310546875 - min(min(cref1.x, cref1.y), cref1.z);
            highp vec3 param_36 = pow(color1, vec3(0.699999988079071044921875) - vec3(0.324999988079071044921875 * sat));
            highp float param_37 = sy;
            color1 = mix(color1, plant(param_36, param_37), (one * pow(sat, 0.33329999446868896484375)) * abs(params.clips));
            sy = mc2;
            bvec3 _2066 = bvec3(params.clips > 0.0);
            one = vec3(_2066.x ? w2.x : vec3(1.0).x, _2066.y ? w2.y : vec3(1.0).y, _2066.z ? w2.z : vec3(1.0).z);
            sat = 1.00010001659393310546875 - min(min(cref2.x, cref2.y), cref2.z);
            highp vec3 param_38 = pow(color2, vec3(0.699999988079071044921875) - vec3(0.324999988079071044921875 * sat));
            highp float param_39 = sy;
            color2 = mix(color2, plant(param_38, param_39), (one * pow(sat, 0.33329999446868896484375)) * abs(params.clips));
        }
        highp vec3 param_40 = color1;
        highp vec3 param_41 = color2;
        color = (gc(param_40) * w1) + (gc(param_41) * w2);
        color = min(color, vec3(1.0));
    }
    if (interb)
    {
        highp vec3 param_42 = color1;
        color = gc(param_42);
    }
    highp float colmx = max(max(ctmp.x, ctmp.y), ctmp.z);
    if (!interb)
    {
        color = pow(color, vec3(gamma_in / global.scangamma));
    }
    FragColor = vec4(color, colmx);
}

