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
    highp float c_shape;
    highp float intres;
    highp float prescalex;
    highp float scan_falloff;
    highp float bloom_dist;
    highp float scangamma;
    highp float bmask1;
    highp float hmask1;
    uint Rotation;
    highp float all_zoom;
    highp float fr_zoom;
    highp float fr_aspect_x;
    highp float fr_aspect_y;
    highp float fr_center_x;
    highp float fr_center_y;
    highp float fr_i_scaling;
    highp float fr_i_scaling_fac;
    highp float h_shape;
    highp float h_radius;
    highp float h_cornersize;
    highp float h_cornersmooth;
    highp float h_overscan_x;
    highp float h_overscan_y;
    highp float h_x_tilt;
    highp float h_y_tilt;
    highp float h_angle_x;
    highp float h_angle_y;
    highp float h_curvature;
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
    highp float ssharp;
    highp float hiscan;
    highp float rolling_scan;
};

uniform Push params;

uniform highp sampler2D LinearizePass;
uniform highp sampler2D AvgLumPass;
uniform highp sampler2D PrePass;

in highp vec2 uv;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float is_rotated;
highp vec2 fr_center;
highp float all_zoom;
highp vec2 OutputRotSize;
highp vec2 OriginalRotInvSize;
highp vec2 int_ar;
highp vec2 rot_ar;
highp float int_scale_factor;
highp vec2 int_scale;
highp vec2 float_scale;
highp vec2 overscan;
highp vec2 content_position;
highp vec2 fr_scale;
highp float r2;
highp vec2 aspect;
highp float cornersize;
highp float cornersmooth;
highp vec2 tilt;

highp vec2 get_rotated_vector(highp vec2 x, uint rotation)
{
    if (rotation == 0u)
    {
        return x;
    }
    else
    {
        if (rotation == 1u)
        {
            return vec2(-x.y, x.x);
        }
        else
        {
            if (rotation == 2u)
            {
                return -x;
            }
            else
            {
                return vec2(x.y, -x.x);
            }
        }
    }
}

highp vec2 get_rotated_size(highp vec2 x, uint rotation)
{
    if ((rotation == 0u) || (rotation == 2u))
    {
        return x;
    }
    else
    {
        return x.yx;
    }
}

highp vec2 h_warp(inout highp vec2 uv_1, highp float r, highp vec2 tilt_1)
{
    highp vec2 uvt = uv_1 + tilt_1;
    highp vec2 max_size = vec2(sqrt((r - 2.0) / (r - 1.0)), 1.0);
    highp vec2 cylinder = max_size * sqrt((r - (uvt.x * uvt.x)) / (r - ((2.0 * uvt.x) * uvt.x)));
    highp float sphere = sqrt((r - 1.0) / (r - dot(uvt, uvt)));
    uv_1 *= mix(vec2(sphere), cylinder, vec2(global.h_shape));
    return uv_1;
}

highp float fsmoothstep(highp float a, highp float b, highp float x)
{
    return clamp((x * (1.0 / (b - a))) - (a / (b - a)), 0.0, 1.0);
}

highp float h_corner(highp vec2 uv_1)
{
    highp vec2 d = abs(((uv_1 * 2.0) - vec2(1.0)) * aspect) - (aspect - vec2(cornersize));
    highp float borderline = (length(max(d, vec2(0.0))) + min(max(d.x, d.y), 0.0)) - cornersize;
    highp float param = cornersmooth;
    highp float param_1 = -cornersmooth;
    highp float param_2 = borderline;
    return fsmoothstep(param, param_1, param_2);
}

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
    highp float _497;
    if (params.gsl > (-0.5))
    {
        _497 = ex * ex;
    }
    else
    {
        _497 = mix(ex * ex, (ex * ex) * ex, 0.4000000059604644775390625);
    }
    ex = _497;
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
    is_rotated = mod(float(global.Rotation), 2.0);
    highp vec2 param = vec2(global.fr_center_x, global.fr_center_y) / vec2(100.0);
    uint param_1 = global.Rotation;
    fr_center = get_rotated_vector(param, param_1);
    all_zoom = global.all_zoom / 100.0;
    highp vec2 param_2 = global.OutputSize.xy;
    uint param_3 = global.Rotation;
    OutputRotSize = get_rotated_size(param_2, param_3);
    highp vec2 param_4 = global.OriginalSize.zw;
    uint param_5 = global.Rotation;
    OriginalRotInvSize = get_rotated_size(param_4, param_5);
    int_ar = vec2(global.fr_aspect_y / global.fr_aspect_x, 1.0);
    rot_ar = mix(int_ar, vec2(1.0) / int_ar.yx, vec2(is_rotated));
    int_scale_factor = max((floor(OutputRotSize.y * OriginalRotInvSize.y) + global.fr_i_scaling_fac) - is_rotated, 1.0);
    int_scale = ((OutputRotSize * OriginalRotInvSize.y) * rot_ar) / vec2(int_scale_factor);
    float_scale = vec2((OutputRotSize.x * global.fr_zoom) * all_zoom) / ((OutputRotSize * 100.0) * rot_ar);
    highp vec2 param_6 = vec2(global.h_overscan_x, global.h_overscan_y);
    uint param_7 = global.Rotation;
    overscan = vec2(100.0) / get_rotated_size(param_6, param_7);
    highp vec2 param_8 = vec2(global.h_angle_x, global.h_angle_y);
    uint param_9 = global.Rotation;
    content_position = get_rotated_vector(param_8, param_9) * 2.0;
    highp vec2 param_10 = mix(float_scale, vec2(1.0) / int_scale, vec2(global.fr_i_scaling));
    uint param_11 = global.Rotation;
    fr_scale = get_rotated_size(param_10, param_11);
    r2 = global.h_radius * global.h_radius;
    aspect = vec2(min(1.0, (OutputRotSize.x * fr_scale.x) / (fr_scale.y * OutputRotSize.y)));
    cornersize = global.h_cornersize * min(aspect.x, aspect.y);
    cornersmooth = global.h_cornersmooth / 100.0;
    highp vec2 param_12 = vec2(global.h_x_tilt, global.h_y_tilt);
    uint param_13 = global.Rotation;
    tilt = sin(get_rotated_vector(param_12, param_13)) * global.h_radius;
    highp vec2 prescalex = vec2(textureSize(LinearizePass, 0)) / global.OriginalSize.xy;
    highp vec4 SourceSize = global.OriginalSize * mix(vec4(prescalex.x, 1.0, 1.0 / prescalex.x, 1.0), vec4(1.0, prescalex.y, 1.0, 1.0 / prescalex.y), vec4(params.TATE));
    highp float lum = texture(AvgLumPass, vec2(0.5)).w;
    highp float gamma_in = 1.0 / texture(LinearizePass, vec2(0.25)).w;
    highp float intera = texture(LinearizePass, vec2(0.75, 0.25)).w;
    bool hscan = params.hiscan > 0.5;
    bool _787 = intera < 0.3499999940395355224609375;
    bool _796;
    if (!_787)
    {
        _796 = params.no_scanlines > 0.02500000037252902984619140625;
    }
    else
    {
        _796 = _787;
    }
    bool interb = _796 && (!hscan);
    bool notate = params.TATE < 0.5;
    bool _809 = abs(intera - 0.5) < 0.0500000007450580596923828125;
    bool _815;
    if (_809)
    {
        _815 = params.no_scanlines == 0.0;
    }
    else
    {
        _815 = _809;
    }
    bool vgascan = _815;
    highp float SourceY = mix(SourceSize.y, SourceSize.x, params.TATE);
    highp float sy = 1.0;
    if (global.intres == 1.0)
    {
        sy = max(round(SourceY / 224.0), 1.0);
    }
    bool _837 = global.intres > 0.25;
    bool _843;
    if (_837)
    {
        _843 = global.intres != 1.0;
    }
    else
    {
        _843 = _837;
    }
    if (_843)
    {
        sy = global.intres;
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
    highp vec2 param_14 = uv;
    highp float param_15 = r2;
    highp vec2 param_16 = tilt;
    highp vec2 _884 = h_warp(param_14, param_15, param_16);
    highp vec2 uvFC = mix(uv, _884, vec2(global.h_curvature));
    uvFC = (uvFC * overscan) - (vec2(global.h_angle_x, global.h_angle_y) * 2.0);
    highp vec2 vTex = (uvFC * 0.5) + vec2(0.5);
    highp vec2 param_17 = vTex;
    highp float cval = h_corner(param_17) * step(0.0, fract(vTex.y));
    highp vec2 texcoord = vTex;
    if ((params.IOS > 0.0) && (!interb))
    {
        highp vec2 ofactor = global.OutputSize.xy / global.OriginalSize.xy;
        highp vec2 _937;
        if (params.IOS < 2.5)
        {
            _937 = floor(ofactor);
        }
        else
        {
            _937 = ceil(ofactor);
        }
        highp vec2 intfactor = _937;
        highp vec2 diff = ofactor / intfactor;
        highp float scan = mix(diff.y, diff.x, params.TATE);
        highp vec2 param_18 = texcoord;
        highp float param_19 = scan;
        highp float param_20 = scan;
        highp vec2 _964 = Overscan(param_18, param_19, param_20);
        texcoord = _964;
        bool _967 = params.IOS == 1.0;
        bool _975;
        if (!_967)
        {
            _975 = params.IOS == 3.0;
        }
        else
        {
            _975 = _967;
        }
        if (_975)
        {
            texcoord = mix(vec2(vTexCoord.x, texcoord.y), vec2(texcoord.x, vTexCoord.y), vec2(params.TATE));
        }
    }
    highp float factor = (1.0 + (((1.0 - (0.5 * params.OS)) * params.BLOOM) / 100.0)) - ((lum * params.BLOOM) / 100.0);
    highp vec2 param_21 = texcoord;
    highp float param_22 = factor;
    highp float param_23 = factor;
    highp vec2 _1016 = Overscan(param_21, param_22, param_23);
    texcoord = _1016;
    highp vec2 param_24 = texcoord;
    highp float param_25 = (global.OriginalSize.x - global.overscanX) / global.OriginalSize.x;
    highp float param_26 = (global.OriginalSize.y - global.overscanY) / global.OriginalSize.y;
    highp vec2 _1039 = Overscan(param_24, param_25, param_26);
    texcoord = _1039;
    highp vec2 param_27 = texcoord;
    highp vec2 _1043 = Warp(param_27);
    highp vec2 pos = _1043;
    bool smarte = (global.smart_ei > 0.00999999977648258209228515625) && notate;
    highp vec2 coffset = vec2(0.5);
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
    highp float _1099;
    if (notate)
    {
        _1099 = fp.y;
    }
    else
    {
        _1099 = fp.x;
    }
    highp float f = _1099;
    highp vec2 pC4 = (floor(OGL2Pos) * ps) + (ps * 0.5);
    bool _1120 = (global.intres == 0.5) && notate;
    bool _1126;
    if (_1120)
    {
        _1126 = prescalex.y < 1.5;
    }
    else
    {
        _1126 = _1120;
    }
    if (_1126 || vgascan)
    {
        pC4.y = (floor(pC4.y * global.OriginalSize.y) * global.OriginalSize.w) + (0.5 * global.OriginalSize.w);
    }
    bool _1150 = (global.intres == 0.5) && (!notate);
    bool _1156;
    if (_1150)
    {
        _1156 = prescalex.x < 1.5;
    }
    else
    {
        _1156 = _1150;
    }
    bool _1164;
    if (!_1156)
    {
        _1164 = vgascan && (!notate);
    }
    else
    {
        _1164 = _1156;
    }
    if (_1164)
    {
        pC4.x = (floor(pC4.x * global.OriginalSize.x) * global.OriginalSize.z) + (0.5 * global.OriginalSize.z);
    }
    bool _1187;
    if (interb)
    {
        _1187 = params.no_scanlines < 0.02500000037252902984619140625;
    }
    else
    {
        _1187 = interb;
    }
    if (_1187 && (!hscan))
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
    highp vec3 r2_1 = texture(LinearizePass, pC4 + off2).xyz;
    highp vec3 r3 = texture(LinearizePass, (pC4 + offx) + off2).xyz;
    highp vec3 colmin = min(min(l1, r1), min(l2, r2_1));
    highp vec3 colmax = max(max(l1, r1), max(l2, r2_1));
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
    highp vec3 color1 = ((((((l3 * twl3) + (l2 * twl2)) + (l1 * twl1)) + (r1 * twr1)) + (r2_1 * twr2)) + (r3 * twr3)) / vec3(((((twl3 + twl2) + twl1) + twr1) + twr2) + twr3);
    if (sharp)
    {
        color1 = clamp(mix(clamp(color1, colmin, colmax), color1, vec3(params.ring)), vec3(0.0), vec3(1.0));
    }
    highp float ts = 0.02500000037252902984619140625;
    highp vec3 luma = vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875);
    highp float lm2 = max(max(l2.x, l2.y), l2.z);
    highp float lm1 = max(max(l1.x, l1.y), l1.z);
    highp float rm1 = max(max(r1.x, r1.y), r1.z);
    highp float rm2 = max(max(r2_1.x, r2_1.y), r2_1.z);
    highp float swl2 = max(twl2, 0.0) * (dot(l2, luma) + ts);
    highp float swl1 = max(twl1, 0.0) * (dot(l1, luma) + ts);
    highp float swr1 = max(twr1, 0.0) * (dot(r1, luma) + ts);
    highp float swr2 = max(twr2, 0.0) * (dot(r2_1, luma) + ts);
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
        bool _1753 = (global.intres == 0.5) && notate;
        bool _1759;
        if (_1753)
        {
            _1759 = prescalex.y < 1.5;
        }
        else
        {
            _1759 = _1753;
        }
        if (_1759 || vgascan)
        {
            pC4.y = (floor((pos.y + (0.3300000131130218505859375 * offy.y)) * global.OriginalSize.y) * global.OriginalSize.w) + (0.5 * global.OriginalSize.w);
        }
        bool _1788 = (global.intres == 0.5) && (!notate);
        bool _1794;
        if (_1788)
        {
            _1794 = prescalex.x < 1.5;
        }
        else
        {
            _1794 = _1788;
        }
        bool _1802;
        if (!_1794)
        {
            _1802 = vgascan && (!notate);
        }
        else
        {
            _1802 = _1794;
        }
        if (_1802)
        {
            pC4.x = (floor((pos.x + (0.3300000131130218505859375 * offy.x)) * global.OriginalSize.x) * global.OriginalSize.z) + (0.5 * global.OriginalSize.z);
        }
        l3 = texture(LinearizePass, pC4 - off2).xyz;
        l2 = texture(LinearizePass, pC4 - offx).xyz;
        l1 = texture(LinearizePass, pC4).xyz;
        r1 = texture(LinearizePass, pC4 + offx).xyz;
        r2_1 = texture(LinearizePass, pC4 + off2).xyz;
        r3 = texture(LinearizePass, (pC4 + offx) + off2).xyz;
        colmin = min(min(l1, r1), min(l2, r2_1));
        colmax = max(max(l1, r1), max(l2, r2_1));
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
        color2 = ((((((l3 * twl3) + (l2 * twl2)) + (l1 * twl1)) + (r1 * twr1)) + (r2_1 * twr2)) + (r3 * twr3)) / vec3(((((twl3 + twl2) + twl1) + twr1) + twr2) + twr3);
        if (sharp)
        {
            color2 = clamp(mix(clamp(color2, colmin, colmax), color2, vec3(params.ring)), vec3(0.0), vec3(1.0));
        }
        lm2 = max(max(l2.x, l2.y), l2.z);
        lm1 = max(max(l1.x, l1.y), l1.z);
        rm1 = max(max(r1.x, r1.y), r1.z);
        rm2 = max(max(r2_1.x, r2_1.y), r2_1.z);
        swl2 = max(twl2, 0.0) * (dot(l2, luma) + ts);
        swl1 = max(twl1, 0.0) * (dot(l1, luma) + ts);
        swr1 = max(twr1, 0.0) * (dot(r1, luma) + ts);
        swr2 = max(twr2, 0.0) * (dot(r2_1, luma) + ts);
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
        highp float ssub = params.ssharp * max(abs(scolor1.x - scolor2.x), abs(dot(color1, luma) - dot(color2, luma)));
        highp float shape1 = mix(params.scanline1, params.scanline2 + ((ssub * scolor1.x) * 35.0), f);
        highp float shape2 = mix(params.scanline1, params.scanline2 + ((ssub * scolor2.x) * 35.0), 1.0 - f);
        highp float param_28 = f;
        highp float wt1 = st(param_28);
        highp float param_29 = 1.0 - f;
        highp float wt2 = st(param_29);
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
            highp float param_30 = f1;
            highp float param_31 = creff1;
            highp float param_32 = shape1;
            highp vec3 param_33 = cref1;
            w1 = sw0(param_30, param_31, param_32, param_33);
            highp float param_34 = f2;
            highp float param_35 = creff2;
            highp float param_36 = shape2;
            highp vec3 param_37 = cref2;
            w2 = sw0(param_34, param_35, param_36, param_37);
        }
        else
        {
            if (params.gsl == 1.0)
            {
                highp float param_38 = f1;
                highp float param_39 = creff1;
                highp float param_40 = shape1;
                highp vec3 param_41 = cref1;
                highp vec3 _2359 = sw1(param_38, param_39, param_40, param_41);
                w1 = _2359;
                highp float param_42 = f2;
                highp float param_43 = creff2;
                highp float param_44 = shape2;
                highp vec3 param_45 = cref2;
                highp vec3 _2368 = sw1(param_42, param_43, param_44, param_45);
                w2 = _2368;
            }
            else
            {
                highp float param_46 = f1;
                highp float param_47 = creff1;
                highp float param_48 = shape1;
                highp vec3 param_49 = cref1;
                w1 = sw2(param_46, param_47, param_48, param_49);
                highp float param_50 = f2;
                highp float param_51 = creff2;
                highp float param_52 = shape2;
                highp vec3 param_53 = cref2;
                w2 = sw2(param_50, param_51, param_52, param_53);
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
            bvec3 _2425 = bvec3(params.clips > 0.0);
            one = vec3(_2425.x ? w1.x : vec3(1.0).x, _2425.y ? w1.y : vec3(1.0).y, _2425.z ? w1.z : vec3(1.0).z);
            highp float sat = 1.00010001659393310546875 - min(min(cref1.x, cref1.y), cref1.z);
            highp vec3 param_54 = pow(color1, vec3(0.699999988079071044921875) - vec3(0.324999988079071044921875 * sat));
            highp float param_55 = sy;
            color1 = mix(color1, plant(param_54, param_55), (one * pow(sat, 0.33329999446868896484375)) * abs(params.clips));
            sy = mc2;
            bvec3 _2467 = bvec3(params.clips > 0.0);
            one = vec3(_2467.x ? w2.x : vec3(1.0).x, _2467.y ? w2.y : vec3(1.0).y, _2467.z ? w2.z : vec3(1.0).z);
            sat = 1.00010001659393310546875 - min(min(cref2.x, cref2.y), cref2.z);
            highp vec3 param_56 = pow(color2, vec3(0.699999988079071044921875) - vec3(0.324999988079071044921875 * sat));
            highp float param_57 = sy;
            color2 = mix(color2, plant(param_56, param_57), (one * pow(sat, 0.33329999446868896484375)) * abs(params.clips));
        }
        highp vec3 param_58 = color1;
        highp vec3 param_59 = color2;
        color = (gc(param_58) * w1) + (gc(param_59) * w2);
        color = min(color, vec3(1.0));
    }
    if (interb)
    {
        highp vec3 param_60 = color1;
        color = gc(param_60);
    }
    highp float colmx = max(max(ctmp.x, ctmp.y), ctmp.z);
    if (!interb)
    {
        color = pow(color, vec3(gamma_in / global.scangamma));
    }
    FragColor = vec4(color, colmx) * vec4(cval);
}

