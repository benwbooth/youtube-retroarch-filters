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
    highp float ssharp;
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
highp float invsqrsigma;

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
    highp float _815 = ceil(2.0 * FPR);
    highp float _818 = -_815;
    highp float LOOPSIZE = _815;
    highp float n = _818;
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
    highp float _532;
    if (params.gsl > (-0.5))
    {
        _532 = ex * ex;
    }
    else
    {
        _532 = mix(ex * ex, (ex * ex) * ex, 0.4000000059604644775390625);
    }
    ex = _532;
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
    invsqrsigma = 1.0 / ((((((2.0 * params.SIGMA_VER) * params.SIGMA_VER) * global.internal_res) * (1.0 / (1.0 + params.hiscan))) * global.internal_res) * (1.0 / (1.0 + params.hiscan)));
    highp vec2 prescalex = vec2(textureSize(LinearizePass, 0)) / global.OriginalSize.xy;
    highp vec4 SourceSize = vec4(global.SourceSize.x, global.OriginalSize.y, global.SourceSize.z, global.OriginalSize.w);
    highp float gamma_in = 1.0 / texture(LinearizePass, vec2(0.25)).w;
    highp float intera = texture(LinearizePass, vec2(0.75, 0.25)).w;
    bool hscan = params.hiscan > 0.5;
    bool _967 = intera < 0.3499999940395355224609375;
    bool _976;
    if (!_967)
    {
        _976 = params.no_scanlines > 0.02500000037252902984619140625;
    }
    else
    {
        _976 = _967;
    }
    bool interb = _976 && (!hscan);
    bool _985 = abs(intera - 0.5) < 0.0500000007450580596923828125;
    bool _991;
    if (_985)
    {
        _991 = params.no_scanlines == 0.0;
    }
    else
    {
        _991 = _985;
    }
    bool vgascan = _991;
    highp float SourceY = SourceSize.y;
    highp float sy = 1.0;
    if (global.intres == 1.0)
    {
        sy = max(round(SourceY / 224.0), 1.0);
    }
    bool _1009 = global.intres > 0.25;
    bool _1015;
    if (_1009)
    {
        _1015 = global.intres != 1.0;
    }
    else
    {
        _1015 = _1009;
    }
    if (_1015)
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
    SourceSize *= vec4(1.0, 1.0 / sy, 1.0, sy);
    highp vec2 param_14 = uv;
    highp float param_15 = r2;
    highp vec2 param_16 = tilt;
    highp vec2 _1046 = h_warp(param_14, param_15, param_16);
    highp vec2 uvFC = mix(uv, _1046, vec2(global.h_curvature));
    uvFC = (uvFC * overscan) - (vec2(global.h_angle_x, global.h_angle_y) * 2.0);
    highp vec2 vTex = (uvFC * 0.5) + vec2(0.5);
    highp vec2 param_17 = vTex;
    highp float cval = h_corner(param_17) * step(0.0, fract(vTex.y));
    highp vec2 texcoord = vTex;
    if ((params.IOS > 0.0) && (!interb))
    {
        highp vec2 ofactor = global.OutputSize.xy / global.OriginalSize.xy;
        highp vec2 _1098;
        if (params.IOS < 2.5)
        {
            _1098 = floor(ofactor);
        }
        else
        {
            _1098 = ceil(ofactor);
        }
        highp vec2 intfactor = _1098;
        highp vec2 diff = ofactor / intfactor;
        highp float scan = diff.y;
        highp vec2 param_18 = texcoord;
        highp float param_19 = scan;
        highp float param_20 = scan;
        highp vec2 _1120 = Overscan(param_18, param_19, param_20);
        texcoord = _1120;
        bool _1123 = params.IOS == 1.0;
        bool _1131;
        if (!_1123)
        {
            _1131 = params.IOS == 3.0;
        }
        else
        {
            _1131 = _1123;
        }
        if (_1131)
        {
            texcoord = vec2(vTexCoord.x, texcoord.y);
        }
    }
    highp vec2 param_21 = texcoord;
    highp float param_22 = (global.OriginalSize.x - global.overscanX) / global.OriginalSize.x;
    highp float param_23 = (global.OriginalSize.y - global.overscanY) / global.OriginalSize.y;
    highp vec2 _1163 = Overscan(param_21, param_22, param_23);
    texcoord = _1163;
    highp vec2 param_24 = texcoord;
    highp vec2 _1167 = Warp(param_24);
    highp vec2 pos = _1167;
    highp float coffset = 0.5;
    highp vec2 ps = SourceSize.zw;
    highp float OGL2Pos = (pos.y * SourceSize.y) - coffset;
    highp float f = fract(OGL2Pos);
    highp vec2 dx = vec2(ps.x, 0.0);
    highp vec2 dy = vec2(0.0, ps.y);
    highp vec2 pC4;
    pC4.y = (floor(OGL2Pos) * ps.y) + (0.5 * ps.y);
    pC4.x = pos.x;
    bool _1207 = global.intres == 0.5;
    bool _1213;
    if (_1207)
    {
        _1213 = prescalex.y < 1.5;
    }
    else
    {
        _1213 = _1207;
    }
    if (_1213 || vgascan)
    {
        pC4.y = (floor(pC4.y * global.OriginalSize.y) * global.OriginalSize.w) + (0.5 * global.OriginalSize.w);
    }
    bool _1238;
    if (interb)
    {
        _1238 = params.no_scanlines > 0.02500000037252902984619140625;
    }
    else
    {
        _1238 = interb;
    }
    if (_1238)
    {
        pC4.y += (smoothstep(0.4000000059604644775390625 - (0.5 * params.no_scanlines), 0.60000002384185791015625 + (0.5 * params.no_scanlines), f) * SourceSize.w);
    }
    highp vec3 color1 = texture(Pass1, pC4).xyz;
    highp vec3 scolor1 = texture(Pass1, pC4).www;
    highp float prescaley = float(textureSize(LinearizePass, 0).y) / global.OriginalSize.y;
    bool _1283;
    if (interb)
    {
        _1283 = params.no_scanlines < 0.0500000007450580596923828125;
    }
    else
    {
        _1283 = interb;
    }
    bool _1290;
    if (!_1283)
    {
        _1290 = hscan && vgascan;
    }
    else
    {
        _1290 = _1283;
    }
    if (_1290 || hscan)
    {
        highp vec2 param_25 = pos;
        highp vec4 param_26 = SourceSize * vec4(1.0, prescaley, 1.0, 1.0 / prescaley);
        color1 = v_resample(param_25, param_26);
    }
    color1 = pow(color1, vec3(global.scangamma / gamma_in));
    pC4 += dy;
    bool _1318 = global.intres == 0.5;
    bool _1324;
    if (_1318)
    {
        _1324 = prescalex.y < 1.5;
    }
    else
    {
        _1324 = _1318;
    }
    if (_1324 || vgascan)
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
        highp vec3 luma = vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875);
        highp float ssub = params.ssharp * max(abs(scolor1.x - scolor2.x), abs(dot(color1, luma) - dot(color2, luma)));
        highp float shape1 = mix(params.scanline1, params.scanline2 + ((ssub * scolor1.x) * 35.0), f);
        highp float shape2 = mix(params.scanline1, params.scanline2 + ((ssub * scolor2.x) * 35.0), 1.0 - f);
        highp float param_27 = f;
        highp float wt1 = st(param_27);
        highp float param_28 = 1.0 - f;
        highp float wt2 = st(param_28);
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
            highp float param_29 = f1;
            highp float param_30 = creff1;
            highp float param_31 = shape1;
            highp vec3 param_32 = cref1;
            w1 = sw0(param_29, param_30, param_31, param_32);
            highp float param_33 = f2;
            highp float param_34 = creff2;
            highp float param_35 = shape2;
            highp vec3 param_36 = cref2;
            w2 = sw0(param_33, param_34, param_35, param_36);
        }
        else
        {
            if (params.gsl == 1.0)
            {
                highp float param_37 = f1;
                highp float param_38 = creff1;
                highp float param_39 = shape1;
                highp vec3 param_40 = cref1;
                highp vec3 _1629 = sw1(param_37, param_38, param_39, param_40);
                w1 = _1629;
                highp float param_41 = f2;
                highp float param_42 = creff2;
                highp float param_43 = shape2;
                highp vec3 param_44 = cref2;
                highp vec3 _1638 = sw1(param_41, param_42, param_43, param_44);
                w2 = _1638;
            }
            else
            {
                highp float param_45 = f1;
                highp float param_46 = creff1;
                highp float param_47 = shape1;
                highp vec3 param_48 = cref1;
                w1 = sw2(param_45, param_46, param_47, param_48);
                highp float param_49 = f2;
                highp float param_50 = creff2;
                highp float param_51 = shape2;
                highp vec3 param_52 = cref2;
                w2 = sw2(param_49, param_50, param_51, param_52);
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
            bvec3 _1695 = bvec3(params.clips > 0.0);
            one = vec3(_1695.x ? w1.x : vec3(1.0).x, _1695.y ? w1.y : vec3(1.0).y, _1695.z ? w1.z : vec3(1.0).z);
            highp float sat = 1.00010001659393310546875 - min(min(cref1.x, cref1.y), cref1.z);
            highp vec3 param_53 = pow(color1, vec3(0.699999988079071044921875) - vec3(0.324999988079071044921875 * sat));
            highp float param_54 = sy;
            color1 = mix(color1, plant(param_53, param_54), (one * pow(sat, 0.33329999446868896484375)) * abs(params.clips));
            sy = mc2;
            bvec3 _1737 = bvec3(params.clips > 0.0);
            one = vec3(_1737.x ? w2.x : vec3(1.0).x, _1737.y ? w2.y : vec3(1.0).y, _1737.z ? w2.z : vec3(1.0).z);
            sat = 1.00010001659393310546875 - min(min(cref2.x, cref2.y), cref2.z);
            highp vec3 param_55 = pow(color2, vec3(0.699999988079071044921875) - vec3(0.324999988079071044921875 * sat));
            highp float param_56 = sy;
            color2 = mix(color2, plant(param_55, param_56), (one * pow(sat, 0.33329999446868896484375)) * abs(params.clips));
        }
        highp vec3 param_57 = color1;
        highp vec3 param_58 = color2;
        color = (gc(param_57) * w1) + (gc(param_58) * w2);
        color = min(color, vec3(1.0));
    }
    if (interb)
    {
        highp vec3 param_59 = color1;
        color = gc(param_59);
    }
    highp float colmx = max(max(ctmp.x, ctmp.y), ctmp.z);
    color = pow(color, vec3(gamma_in / global.scangamma));
    FragColor = vec4(color, colmx) * vec4(cval);
}

