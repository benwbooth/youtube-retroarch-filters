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
    highp float intres;
    highp float prescalex;
    highp float c_shape;
    highp float scangamma;
    highp float sborder;
    highp float scan_falloff;
    highp float bloom_dist;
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
    highp float ssharp;
    highp float hiscan;
    highp float rolling_scan;
};

uniform Push params;

uniform highp sampler2D LinearizePass;
uniform highp sampler2D AvgLumPass;
uniform highp sampler2D Pass1;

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
    return (c * mg) / vec3(mc + 9.9999999392252902907785028219223e-09);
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
    highp float prescalex = float(textureSize(LinearizePass, 0).x) / (2.0 * global.OriginalSize.x);
    highp vec4 SourceSize = global.OriginalSize * vec4(prescalex, 1.0, 1.0 / prescalex, 1.0);
    SourceSize *= vec4(2.0, 1.0, 0.5, 1.0);
    highp float lum = texture(AvgLumPass, vec2(0.5)).w;
    highp float gamma = 1.0 / texture(LinearizePass, vec2(0.25)).w;
    highp float intera = texture(LinearizePass, vec2(0.75, 0.25)).w;
    bool hscan = params.hiscan > 0.5;
    bool _778 = intera < 0.3499999940395355224609375;
    bool _787;
    if (!_778)
    {
        _787 = params.no_scanlines > 0.02500000037252902984619140625;
    }
    else
    {
        _787 = _778;
    }
    bool interb = _787 && (!hscan);
    highp float SourceY = SourceSize.y;
    highp float sy = 1.0;
    if (global.intres == 1.0)
    {
        sy = max(round(SourceY / 224.0), 1.0);
    }
    bool _807 = global.intres > 0.25;
    bool _813;
    if (_807)
    {
        _813 = global.intres != 1.0;
    }
    else
    {
        _813 = _807;
    }
    if (_813)
    {
        sy = global.intres;
    }
    SourceSize *= vec4(1.0, 1.0 / sy, 1.0, sy);
    highp vec2 param_14 = uv;
    highp float param_15 = r2;
    highp vec2 param_16 = tilt;
    highp vec2 _834 = h_warp(param_14, param_15, param_16);
    highp vec2 uvFC = mix(uv, _834, vec2(global.h_curvature));
    uvFC = (uvFC * overscan) - (vec2(global.h_angle_x, global.h_angle_y) * 2.0);
    highp vec2 vTex = (uvFC * 0.5) + vec2(0.5);
    highp vec2 param_17 = vTex;
    highp float cval = h_corner(param_17) * step(0.0, fract(vTex.y));
    highp vec2 texcoord = vTex;
    if ((params.IOS > 0.0) && (!interb))
    {
        highp vec2 ofactor = global.OutputSize.xy / global.OriginalSize.xy;
        highp vec2 _886;
        if (params.IOS < 2.5)
        {
            _886 = floor(ofactor);
        }
        else
        {
            _886 = ceil(ofactor);
        }
        highp vec2 intfactor = _886;
        highp vec2 diff = ofactor / intfactor;
        highp float scan = diff.y;
        highp vec2 param_18 = texcoord;
        highp float param_19 = scan;
        highp float param_20 = scan;
        highp vec2 _908 = Overscan(param_18, param_19, param_20);
        texcoord = _908;
        bool _911 = params.IOS == 1.0;
        bool _919;
        if (!_911)
        {
            _919 = params.IOS == 3.0;
        }
        else
        {
            _919 = _911;
        }
        if (_919)
        {
            texcoord = vec2(vTexCoord.x, texcoord.y);
        }
    }
    highp float factor = (1.0 + (((1.0 - (0.5 * params.OS)) * params.BLOOM) / 100.0)) - ((lum * params.BLOOM) / 100.0);
    highp vec2 param_21 = texcoord;
    highp float param_22 = factor;
    highp float param_23 = factor;
    highp vec2 _952 = Overscan(param_21, param_22, param_23);
    texcoord = _952;
    highp vec2 param_24 = texcoord;
    highp float param_25 = (global.OriginalSize.x - global.overscanX) / global.OriginalSize.x;
    highp float param_26 = (global.OriginalSize.y - global.overscanY) / global.OriginalSize.y;
    highp vec2 _975 = Overscan(param_24, param_25, param_26);
    texcoord = _975;
    highp vec2 param_27 = texcoord;
    highp vec2 _979 = Warp(param_27);
    highp vec2 pos = _979;
    highp vec2 param_28 = vTex;
    highp vec2 _983 = Warp(param_28);
    highp vec2 pos0 = _983;
    highp vec2 coffset = vec2(0.5);
    highp vec2 ps = SourceSize.zw;
    highp vec2 OGL2Pos = (pos * SourceSize.xy) - coffset;
    highp vec2 fp = fract(OGL2Pos);
    highp vec2 dx = vec2(ps.x, 0.0);
    highp vec2 dy = vec2(0.0, ps.y);
    highp float f = fp.y;
    highp vec2 pC4 = (floor(OGL2Pos) * ps) + (ps * 0.5);
    pC4.x = pos.x;
    if ((global.intres == 0.5) && (prescalex < 1.5))
    {
        pC4.y = (floor(pC4.y * global.OriginalSize.y) * global.OriginalSize.w) + (0.5 * global.OriginalSize.w);
    }
    bool _1048;
    if (interb)
    {
        _1048 = params.no_scanlines < 0.02500000037252902984619140625;
    }
    else
    {
        _1048 = interb;
    }
    if (_1048 || hscan)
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
        highp vec3 luma = vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875);
        highp float ssub = params.ssharp * max(abs(scolor1.x - scolor2.x), abs(dot(color1, luma) - dot(color2, luma)));
        highp float shape1 = mix(params.scanline1, params.scanline2 + ((ssub * scolor1.x) * 35.0), f);
        highp float shape2 = mix(params.scanline1, params.scanline2 + ((ssub * scolor2.x) * 35.0), 1.0 - f);
        highp float param_29 = f;
        highp float wt1 = st(param_29);
        highp float param_30 = 1.0 - f;
        highp float wt2 = st(param_30);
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
            highp float param_31 = f1;
            highp float param_32 = creff1;
            highp float param_33 = shape1;
            highp vec3 param_34 = cref1;
            w1 = sw0(param_31, param_32, param_33, param_34);
            highp float param_35 = f2;
            highp float param_36 = creff2;
            highp float param_37 = shape2;
            highp vec3 param_38 = cref2;
            w2 = sw0(param_35, param_36, param_37, param_38);
        }
        else
        {
            if (params.gsl == 1.0)
            {
                highp float param_39 = f1;
                highp float param_40 = creff1;
                highp float param_41 = shape1;
                highp vec3 param_42 = cref1;
                highp vec3 _1416 = sw1(param_39, param_40, param_41, param_42);
                w1 = _1416;
                highp float param_43 = f2;
                highp float param_44 = creff2;
                highp float param_45 = shape2;
                highp vec3 param_46 = cref2;
                highp vec3 _1425 = sw1(param_43, param_44, param_45, param_46);
                w2 = _1425;
            }
            else
            {
                highp float param_47 = f1;
                highp float param_48 = creff1;
                highp float param_49 = shape1;
                highp vec3 param_50 = cref1;
                w1 = sw2(param_47, param_48, param_49, param_50);
                highp float param_51 = f2;
                highp float param_52 = creff2;
                highp float param_53 = shape2;
                highp vec3 param_54 = cref2;
                w2 = sw2(param_51, param_52, param_53, param_54);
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
            bvec3 _1483 = bvec3(params.clips > 0.0);
            one = vec3(_1483.x ? w1.x : vec3(1.0).x, _1483.y ? w1.y : vec3(1.0).y, _1483.z ? w1.z : vec3(1.0).z);
            highp float sat = 1.00010001659393310546875 - min(min(cref1.x, cref1.y), cref1.z);
            highp vec3 param_55 = pow(color1, vec3(0.699999988079071044921875) - vec3(0.324999988079071044921875 * sat));
            highp float param_56 = sy;
            color1 = mix(color1, plant(param_55, param_56), (one * pow(sat, 0.33329999446868896484375)) * abs(params.clips));
            sy = mc2;
            bvec3 _1525 = bvec3(params.clips > 0.0);
            one = vec3(_1525.x ? w2.x : vec3(1.0).x, _1525.y ? w2.y : vec3(1.0).y, _1525.z ? w2.z : vec3(1.0).z);
            sat = 1.00010001659393310546875 - min(min(cref2.x, cref2.y), cref2.z);
            highp vec3 param_57 = pow(color2, vec3(0.699999988079071044921875) - vec3(0.324999988079071044921875 * sat));
            highp float param_58 = sy;
            color2 = mix(color2, plant(param_57, param_58), (one * pow(sat, 0.33329999446868896484375)) * abs(params.clips));
        }
        highp vec3 param_59 = color1;
        highp vec3 param_60 = color2;
        color = (gc(param_59) * w1) + (gc(param_60) * w2);
        color = min(color, vec3(1.0));
    }
    if (interb)
    {
        highp vec3 param_61 = color1;
        color = gc(param_61);
    }
    highp float colmx = max(max(ctmp.x, ctmp.y), ctmp.z);
    if (!interb)
    {
        color = pow(color, vec3(gamma / global.scangamma));
    }
    FragColor = vec4(color, colmx) * vec4(cval);
}

