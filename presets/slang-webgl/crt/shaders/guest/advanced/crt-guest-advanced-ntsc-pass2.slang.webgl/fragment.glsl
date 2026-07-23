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
    highp float RETROTUBE_FIELD_10_gamma;
    highp float overscanX;
    highp float overscanY;
    highp float VShift;
    highp float intres;
    highp float prescalex;
    highp float c_shape;
    highp float scangamma;
    highp float sborder;
    highp float scan_falloff;
    highp float bloom_dist;
    highp float bmask1;
    highp float hmask1;
    highp float interm;
};

uniform UBO global;

struct Push
{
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
    highp float warpX;
    highp float warpY;
    highp float glow;
    highp float shadowMask;
    highp float masksize;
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
uniform highp sampler2D Pass1;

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
    return (c * mg) / vec3(mc + 9.9999999392252902907785028219223e-09);
}

void main()
{
    highp float prescalex = float(textureSize(LinearizePass, 0).x) / (2.0 * global.OriginalSize.x);
    highp vec4 SourceSize = global.OriginalSize * vec4(prescalex, 1.0, 1.0 / prescalex, 1.0);
    SourceSize *= vec4(2.0, 1.0, 0.5, 1.0);
    highp float lum = texture(AvgLumPass, vec2(0.5)).w;
    highp float gamma = 1.0 / texture(LinearizePass, vec2(0.25)).w;
    highp float intera = texture(LinearizePass, vec2(0.75, 0.25)).w;
    bool hscan = params.hiscan > 0.5;
    bool _394 = intera < 0.3499999940395355224609375;
    bool _402;
    if (_394)
    {
        _402 = global.interm == 6.0;
    }
    else
    {
        _402 = _394;
    }
    bool inter6 = _402;
    bool _408 = (intera < 0.3499999940395355224609375) && (!inter6);
    bool _417;
    if (!_408)
    {
        _417 = params.no_scanlines > 0.02500000037252902984619140625;
    }
    else
    {
        _417 = _408;
    }
    bool interb = _417 && (!hscan);
    highp float SourceY = SourceSize.y;
    highp float sy = 1.0;
    if (global.intres == 1.0)
    {
        sy = max(round(SourceY / 224.0), 1.0);
    }
    bool _437 = global.intres > 0.25;
    bool _443;
    if (_437)
    {
        _443 = global.intres != 1.0;
    }
    else
    {
        _443 = _437;
    }
    if (_443)
    {
        sy = global.intres;
    }
    if (inter6)
    {
        sy *= 2.0;
    }
    SourceSize *= vec4(1.0, 1.0 / sy, 1.0, sy);
    highp vec2 texcoord = vTexCoord;
    if ((params.IOS > 0.0) && (!interb))
    {
        highp vec2 ofactor = global.OutputSize.xy / global.OriginalSize.xy;
        highp vec2 _484;
        if (params.IOS < 2.5)
        {
            _484 = floor(ofactor);
        }
        else
        {
            _484 = ceil(ofactor);
        }
        highp vec2 intfactor = _484;
        highp vec2 diff = ofactor / intfactor;
        highp float scan = diff.y;
        highp vec2 param = texcoord;
        highp float param_1 = scan;
        highp float param_2 = scan;
        highp vec2 _506 = Overscan(param, param_1, param_2);
        texcoord = _506;
        bool _509 = params.IOS == 1.0;
        bool _517;
        if (!_509)
        {
            _517 = params.IOS == 3.0;
        }
        else
        {
            _517 = _509;
        }
        if (_517)
        {
            texcoord = vec2(vTexCoord.x, texcoord.y);
        }
    }
    highp float factor = (1.0 + (((1.0 - (0.5 * params.OS)) * params.BLOOM) / 100.0)) - ((lum * params.BLOOM) / 100.0);
    highp vec2 param_3 = texcoord;
    highp float param_4 = factor;
    highp float param_5 = factor;
    highp vec2 _550 = Overscan(param_3, param_4, param_5);
    texcoord = _550;
    texcoord.y -= (global.VShift * global.OriginalSize.w);
    highp vec2 param_6 = texcoord;
    highp float param_7 = (global.OriginalSize.x - global.overscanX) / global.OriginalSize.x;
    highp float param_8 = (global.OriginalSize.y - global.overscanY) / global.OriginalSize.y;
    highp vec2 _582 = Overscan(param_6, param_7, param_8);
    texcoord = _582;
    highp vec2 param_9 = texcoord;
    highp vec2 _586 = Warp(param_9);
    highp vec2 pos = _586;
    highp vec2 param_10 = vTexCoord;
    highp vec2 _590 = Warp(param_10);
    highp vec2 pos0 = _590;
    highp float ii = float(inter6) * floor(mod(float(global.FrameCount), 2.0));
    highp vec2 coffset = vec2(0.5, 0.5 + (0.5 * ii));
    highp vec2 ps = SourceSize.zw;
    highp vec2 OGL2Pos = (pos * SourceSize.xy) - coffset;
    highp vec2 fp = fract(OGL2Pos);
    highp vec2 dx = vec2(ps.x, 0.0);
    highp vec2 dy = vec2(0.0, ps.y);
    highp float f = fp.y;
    highp vec2 pC4 = (floor(OGL2Pos) * ps) + (ps * 0.5);
    pC4.y += ((float(inter6) * 0.25) * dy.y);
    pC4.x = pos.x;
    if ((global.intres == 0.5) && (prescalex < 1.5))
    {
        pC4.y = (floor(pC4.y * global.OriginalSize.y) * global.OriginalSize.w) + (0.5 * global.OriginalSize.w);
    }
    bool _680;
    if (interb)
    {
        _680 = params.no_scanlines < 0.02500000037252902984619140625;
    }
    else
    {
        _680 = interb;
    }
    if (_680 || hscan)
    {
        pC4.y = pos.y;
    }
    else
    {
        if (interb)
        {
            pC4.y += (smoothstep(0.4000000059604644775390625 - (0.5 * params.no_scanlines), 0.60000002384185791015625 + (0.5 * params.no_scanlines), f) * SourceSize.w);
        }
    }
    highp vec3 color1 = texture(Pass1, pC4).xyz;
    highp vec3 scolor1 = texture(Pass1, pC4).www;
    if (!interb)
    {
        color1 = pow(color1, vec3(global.scangamma / gamma));
    }
    pC4 += dy;
    if ((global.intres == 0.5) && (prescalex < 1.5))
    {
        pC4.y = (floor((pos.y + (0.3300000131130218505859375 * dy.y)) * global.OriginalSize.y) * global.OriginalSize.w) + (0.5 * global.OriginalSize.w);
    }
    highp vec3 color2 = texture(Pass1, pC4).xyz;
    highp vec3 scolor2 = texture(Pass1, pC4).www;
    if (!interb)
    {
        color2 = pow(color2, vec3(global.scangamma / gamma));
    }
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
        highp float param_11 = f;
        highp float wt1 = st(param_11);
        highp float param_12 = 1.0 - f;
        highp float wt2 = st(param_12);
        highp vec3 color00 = (color1 * wt1) + (color2 * wt2);
        highp vec3 scolor0 = (scolor1 * wt1) + (scolor2 * wt2);
        ctmp = color00 / vec3(wt1 + wt2);
        highp vec3 sctmp = scolor0 / vec3(wt1 + wt2);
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
        highp float mc1 = max(max(color1.x, color1.y), color1.z) + 9.9999999392252902907785028219223e-09;
        highp float mc2 = max(max(color2.x, color2.y), color2.z) + 9.9999999392252902907785028219223e-09;
        cref1 = color1 / vec3(mc1);
        cref2 = color2 / vec3(mc2);
        highp vec3 w1;
        highp vec3 w2;
        if (params.gsl < 0.5)
        {
            highp float param_13 = f1;
            highp float param_14 = creff1;
            highp float param_15 = shape1;
            highp vec3 param_16 = cref1;
            w1 = sw0(param_13, param_14, param_15, param_16);
            highp float param_17 = f2;
            highp float param_18 = creff2;
            highp float param_19 = shape2;
            highp vec3 param_20 = cref2;
            w2 = sw0(param_17, param_18, param_19, param_20);
        }
        else
        {
            if (params.gsl == 1.0)
            {
                highp float param_21 = f1;
                highp float param_22 = creff1;
                highp float param_23 = shape1;
                highp vec3 param_24 = cref1;
                highp vec3 _1009 = sw1(param_21, param_22, param_23, param_24);
                w1 = _1009;
                highp float param_25 = f2;
                highp float param_26 = creff2;
                highp float param_27 = shape2;
                highp vec3 param_28 = cref2;
                highp vec3 _1018 = sw1(param_25, param_26, param_27, param_28);
                w2 = _1018;
            }
            else
            {
                highp float param_29 = f1;
                highp float param_30 = creff1;
                highp float param_31 = shape1;
                highp vec3 param_32 = cref1;
                w1 = sw2(param_29, param_30, param_31, param_32);
                highp float param_33 = f2;
                highp float param_34 = creff2;
                highp float param_35 = shape2;
                highp vec3 param_36 = cref2;
                w2 = sw2(param_33, param_34, param_35, param_36);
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
            bvec3 _1076 = bvec3(params.clips > 0.0);
            one = vec3(_1076.x ? w1.x : vec3(1.0).x, _1076.y ? w1.y : vec3(1.0).y, _1076.z ? w1.z : vec3(1.0).z);
            highp float sat = 1.00010001659393310546875 - min(min(cref1.x, cref1.y), cref1.z);
            highp vec3 param_37 = pow(color1, vec3(0.699999988079071044921875) - vec3(0.324999988079071044921875 * sat));
            highp float param_38 = sy;
            color1 = mix(color1, plant(param_37, param_38), (one * pow(sat, 0.33329999446868896484375)) * abs(params.clips));
            sy = mc2;
            bvec3 _1118 = bvec3(params.clips > 0.0);
            one = vec3(_1118.x ? w2.x : vec3(1.0).x, _1118.y ? w2.y : vec3(1.0).y, _1118.z ? w2.z : vec3(1.0).z);
            sat = 1.00010001659393310546875 - min(min(cref2.x, cref2.y), cref2.z);
            highp vec3 param_39 = pow(color2, vec3(0.699999988079071044921875) - vec3(0.324999988079071044921875 * sat));
            highp float param_40 = sy;
            color2 = mix(color2, plant(param_39, param_40), (one * pow(sat, 0.33329999446868896484375)) * abs(params.clips));
        }
        highp vec3 param_41 = color1;
        highp vec3 param_42 = color2;
        color = (gc(param_41) * w1) + (gc(param_42) * w2);
        color = min(color, vec3(1.0));
    }
    if (interb)
    {
        highp vec3 param_43 = color1;
        color = gc(param_43);
    }
    highp float colmx = max(max(ctmp.x, ctmp.y), ctmp.z);
    if (!interb)
    {
        color = pow(color, vec3(gamma / global.scangamma));
    }
    FragColor = vec4(color, colmx);
}

