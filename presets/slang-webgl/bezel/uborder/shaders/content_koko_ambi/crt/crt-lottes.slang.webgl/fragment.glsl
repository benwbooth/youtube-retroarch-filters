#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    uint FrameCount;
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
    highp float bz_shine_enable;
    highp float bz_shine;
    highp float bz_shine_size;
    highp float bz_ambient_enable;
    highp float bz_ambient;
    highp float bz_ambient_size;
    highp float bz_blur_iter;
    highp float bz_ref_str;
    highp float bz_lights;
    highp float bz_outer_transparent;
    highp float bz_transparent;
    highp float bz_inner_bezel_x;
    highp float bz_inner_bezel_y;
    highp float bz_middle_bezel_x;
    highp float bz_middle_bezel_y;
    highp float bz_outer_bezel_x;
    highp float bz_outer_bezel_y;
    highp float bz_outer_curve;
    highp float bz_curve_radius;
    highp float bz_inner_curve;
    highp float bz_in_curve_radius;
    highp float bz_ref_dist;
    highp float bz_radius;
    highp float bz_center_x;
    highp float bz_center_y;
    highp float bz_red;
    highp float bz_green;
    highp float bz_blue;
    highp float bz_ang;
    highp float bz_pos;
    highp float border_scale;
    highp float border_center_x;
    highp float border_center_y;
    highp float border_mirror_y;
    highp float border_allow_rot;
    highp float ub_border_top;
    highp float border_alpha;
    highp float black_baoc;
    highp float border_weight;
    highp float border_dimming;
    highp float layer2_dimming;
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

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D BORDER;
uniform highp sampler2D LAYER2;
uniform highp sampler2D ambi_temporal_pass;

in highp vec2 uv;
in highp vec2 bezel_uv;
in highp vec2 border_uv;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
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
highp float bz_curv_rad;
highp float rz;
highp float bz_in_curv_rad;
highp float rz_in;
highp vec2 bz_center;
highp float shine_size;
highp float amb_size;
highp vec2 shine_position;
highp vec2 bz_shadow;
highp vec3 BZ_COLOR;
highp vec2 INN_BZ;
highp vec2 MID_BZ;
highp vec2 OUT_BZ;
highp float cyl_shape;
highp float mb_aspect;
highp vec2 border_pos;
highp vec2 mask_size;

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

highp vec2 fsmoothstep(highp vec2 a, highp vec2 b, highp vec2 x)
{
    return clamp((x * (vec2(1.0) / (b - a))) - (a / (b - a)), vec2(0.0), vec2(1.0));
}

highp vec2 RoundedRectVec(highp vec4 uv_1, highp vec4 size, inout highp vec2 radius, highp vec2 blur)
{
    radius *= min(size.xz, size.yw);
    highp vec4 d = abs(uv_1) - (size - radius.xxyy);
    highp vec4 d4 = max(d, vec4(0.0));
    highp vec2 shape = (vec2(length(d4.xy), length(d4.zw)) + min(max(d.xz, d.yw), vec2(0.0))) - radius;
    highp vec2 param = -blur;
    highp vec2 param_1 = blur;
    highp vec2 param_2 = shape;
    return fsmoothstep(param, param_1, param_2);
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

highp vec2 Warp(inout highp vec2 pos)
{
    pos = (pos * 2.0) - vec2(1.0);
    pos *= vec2(1.0 + ((pos.y * pos.y) * params.warpX), 1.0 + ((pos.x * pos.x) * params.warpY));
    return (pos * 0.5) + vec2(0.5);
}

highp float ToLinear1(highp float c)
{
    if (params.scaleInLinearGamma == 0.0)
    {
        return c;
    }
    highp float _862;
    if (c <= 0.040449999272823333740234375)
    {
        _862 = c / 12.9200000762939453125;
    }
    else
    {
        _862 = pow((c + 0.054999999701976776123046875) / 1.05499994754791259765625, 2.400000095367431640625);
    }
    return _862;
}

highp vec3 ToLinear(highp vec3 c)
{
    if (params.scaleInLinearGamma == 0.0)
    {
        return c;
    }
    highp float param = c.x;
    highp float param_1 = c.y;
    highp float param_2 = c.z;
    return vec3(ToLinear1(param), ToLinear1(param_1), ToLinear1(param_2));
}

highp vec3 Fetch(inout highp vec2 pos, highp vec2 off)
{
    pos = (floor((pos * global.SourceSize.xy) + off) + vec2(0.5)) / global.SourceSize.xy;
    highp vec3 param = texture(Source, pos).xyz * params.brightBoost;
    return ToLinear(param);
}

highp vec2 Dist(inout highp vec2 pos)
{
    pos *= global.SourceSize.xy;
    return -((pos - floor(pos)) - vec2(0.5));
}

highp float Gaus(highp float pos, highp float scale)
{
    return exp2(scale * pow(abs(pos), params.shape));
}

highp vec3 Horz3(highp vec2 pos, highp float off)
{
    highp vec2 param = pos;
    highp vec2 param_1 = vec2(-1.0, off);
    highp vec3 _1007 = Fetch(param, param_1);
    highp vec3 b = _1007;
    highp vec2 param_2 = pos;
    highp vec2 param_3 = vec2(0.0, off);
    highp vec3 _1014 = Fetch(param_2, param_3);
    highp vec3 c = _1014;
    highp vec2 param_4 = pos;
    highp vec2 param_5 = vec2(1.0, off);
    highp vec3 _1021 = Fetch(param_4, param_5);
    highp vec3 d = _1021;
    highp vec2 param_6 = pos;
    highp vec2 _1025 = Dist(param_6);
    highp float dst = _1025.x;
    highp float scale = params.hardPix;
    highp float param_7 = dst - 1.0;
    highp float param_8 = scale;
    highp float wb = Gaus(param_7, param_8);
    highp float param_9 = dst + 0.0;
    highp float param_10 = scale;
    highp float wc = Gaus(param_9, param_10);
    highp float param_11 = dst + 1.0;
    highp float param_12 = scale;
    highp float wd = Gaus(param_11, param_12);
    return (((b * wb) + (c * wc)) + (d * wd)) / vec3((wb + wc) + wd);
}

highp vec3 Horz5(highp vec2 pos, highp float off)
{
    highp vec2 param = pos;
    highp vec2 param_1 = vec2(-2.0, off);
    highp vec3 _1078 = Fetch(param, param_1);
    highp vec3 a = _1078;
    highp vec2 param_2 = pos;
    highp vec2 param_3 = vec2(-1.0, off);
    highp vec3 _1085 = Fetch(param_2, param_3);
    highp vec3 b = _1085;
    highp vec2 param_4 = pos;
    highp vec2 param_5 = vec2(0.0, off);
    highp vec3 _1092 = Fetch(param_4, param_5);
    highp vec3 c = _1092;
    highp vec2 param_6 = pos;
    highp vec2 param_7 = vec2(1.0, off);
    highp vec3 _1099 = Fetch(param_6, param_7);
    highp vec3 d = _1099;
    highp vec2 param_8 = pos;
    highp vec2 param_9 = vec2(2.0, off);
    highp vec3 _1106 = Fetch(param_8, param_9);
    highp vec3 e = _1106;
    highp vec2 param_10 = pos;
    highp vec2 _1110 = Dist(param_10);
    highp float dst = _1110.x;
    highp float scale = params.hardPix;
    highp float param_11 = dst - 2.0;
    highp float param_12 = scale;
    highp float wa = Gaus(param_11, param_12);
    highp float param_13 = dst - 1.0;
    highp float param_14 = scale;
    highp float wb = Gaus(param_13, param_14);
    highp float param_15 = dst + 0.0;
    highp float param_16 = scale;
    highp float wc = Gaus(param_15, param_16);
    highp float param_17 = dst + 1.0;
    highp float param_18 = scale;
    highp float wd = Gaus(param_17, param_18);
    highp float param_19 = dst + 2.0;
    highp float param_20 = scale;
    highp float we = Gaus(param_19, param_20);
    return (((((a * wa) + (b * wb)) + (c * wc)) + (d * wd)) + (e * we)) / vec3((((wa + wb) + wc) + wd) + we);
}

highp float Scan(highp vec2 pos, highp float off)
{
    highp vec2 param = pos;
    highp vec2 _1337 = Dist(param);
    highp float dst = _1337.y;
    highp float param_1 = dst + off;
    highp float param_2 = params.hardScan;
    return Gaus(param_1, param_2);
}

highp vec3 Tri(highp vec2 pos)
{
    highp vec2 param = pos;
    highp float param_1 = -1.0;
    highp vec3 a = Horz3(param, param_1);
    highp vec2 param_2 = pos;
    highp float param_3 = 0.0;
    highp vec3 b = Horz5(param_2, param_3);
    highp vec2 param_4 = pos;
    highp float param_5 = 1.0;
    highp vec3 c = Horz3(param_4, param_5);
    highp vec2 param_6 = pos;
    highp float param_7 = -1.0;
    highp float wa = Scan(param_6, param_7);
    highp vec2 param_8 = pos;
    highp float param_9 = 0.0;
    highp float wb = Scan(param_8, param_9);
    highp vec2 param_10 = pos;
    highp float param_11 = 1.0;
    highp float wc = Scan(param_10, param_11);
    return ((a * wa) + (b * wb)) + (c * wc);
}

highp vec3 Horz7(highp vec2 pos, highp float off)
{
    highp vec2 param = pos;
    highp vec2 param_1 = vec2(-3.0, off);
    highp vec3 _1189 = Fetch(param, param_1);
    highp vec3 a = _1189;
    highp vec2 param_2 = pos;
    highp vec2 param_3 = vec2(-2.0, off);
    highp vec3 _1196 = Fetch(param_2, param_3);
    highp vec3 b = _1196;
    highp vec2 param_4 = pos;
    highp vec2 param_5 = vec2(-1.0, off);
    highp vec3 _1203 = Fetch(param_4, param_5);
    highp vec3 c = _1203;
    highp vec2 param_6 = pos;
    highp vec2 param_7 = vec2(0.0, off);
    highp vec3 _1210 = Fetch(param_6, param_7);
    highp vec3 d = _1210;
    highp vec2 param_8 = pos;
    highp vec2 param_9 = vec2(1.0, off);
    highp vec3 _1217 = Fetch(param_8, param_9);
    highp vec3 e = _1217;
    highp vec2 param_10 = pos;
    highp vec2 param_11 = vec2(2.0, off);
    highp vec3 _1224 = Fetch(param_10, param_11);
    highp vec3 f = _1224;
    highp vec2 param_12 = pos;
    highp vec2 param_13 = vec2(3.0, off);
    highp vec3 _1232 = Fetch(param_12, param_13);
    highp vec3 g = _1232;
    highp vec2 param_14 = pos;
    highp vec2 _1236 = Dist(param_14);
    highp float dst = _1236.x;
    highp float scale = params.hardBloomPix;
    highp float param_15 = dst - 3.0;
    highp float param_16 = scale;
    highp float wa = Gaus(param_15, param_16);
    highp float param_17 = dst - 2.0;
    highp float param_18 = scale;
    highp float wb = Gaus(param_17, param_18);
    highp float param_19 = dst - 1.0;
    highp float param_20 = scale;
    highp float wc = Gaus(param_19, param_20);
    highp float param_21 = dst + 0.0;
    highp float param_22 = scale;
    highp float wd = Gaus(param_21, param_22);
    highp float param_23 = dst + 1.0;
    highp float param_24 = scale;
    highp float we = Gaus(param_23, param_24);
    highp float param_25 = dst + 2.0;
    highp float param_26 = scale;
    highp float wf = Gaus(param_25, param_26);
    highp float param_27 = dst + 3.0;
    highp float param_28 = scale;
    highp float wg = Gaus(param_27, param_28);
    return (((((((a * wa) + (b * wb)) + (c * wc)) + (d * wd)) + (e * we)) + (f * wf)) + (g * wg)) / vec3((((((wa + wb) + wc) + wd) + we) + wf) + wg);
}

highp float BloomScan(highp vec2 pos, highp float off)
{
    highp vec2 param = pos;
    highp vec2 _1353 = Dist(param);
    highp float dst = _1353.y;
    highp float param_1 = dst + off;
    highp float param_2 = params.hardBloomScan;
    return Gaus(param_1, param_2);
}

highp vec3 Bloom(highp vec2 pos)
{
    highp vec2 param = pos;
    highp float param_1 = -2.0;
    highp vec3 a = Horz5(param, param_1);
    highp vec2 param_2 = pos;
    highp float param_3 = -1.0;
    highp vec3 b = Horz7(param_2, param_3);
    highp vec2 param_4 = pos;
    highp float param_5 = 0.0;
    highp vec3 c = Horz7(param_4, param_5);
    highp vec2 param_6 = pos;
    highp float param_7 = 1.0;
    highp vec3 d = Horz7(param_6, param_7);
    highp vec2 param_8 = pos;
    highp float param_9 = 2.0;
    highp vec3 e = Horz5(param_8, param_9);
    highp vec2 param_10 = pos;
    highp float param_11 = -2.0;
    highp float wa = BloomScan(param_10, param_11);
    highp vec2 param_12 = pos;
    highp float param_13 = -1.0;
    highp float wb = BloomScan(param_12, param_13);
    highp vec2 param_14 = pos;
    highp float param_15 = 0.0;
    highp float wc = BloomScan(param_14, param_15);
    highp vec2 param_16 = pos;
    highp float param_17 = 1.0;
    highp float wd = BloomScan(param_16, param_17);
    highp vec2 param_18 = pos;
    highp float param_19 = 2.0;
    highp float we = BloomScan(param_18, param_19);
    return ((((a * wa) + (b * wb)) + (c * wc)) + (d * wd)) + (e * we);
}

highp vec3 Mask(inout highp vec2 pos)
{
    highp vec3 mask = vec3(params.maskDark, params.maskDark, params.maskDark);
    if (params.shadowMask == 1.0)
    {
        highp float line = params.maskLight;
        highp float odd = 0.0;
        if (fract(pos.x * 0.16666667163372039794921875) < 0.5)
        {
            odd = 1.0;
        }
        if (fract((pos.y + odd) * 0.5) < 0.5)
        {
            line = params.maskDark;
        }
        pos.x = fract(pos.x * 0.3333333432674407958984375);
        if (pos.x < 0.333000004291534423828125)
        {
            mask.x = params.maskLight;
        }
        else
        {
            if (pos.x < 0.66600000858306884765625)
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
            pos.x = fract(pos.x * 0.3333333432674407958984375);
            if (pos.x < 0.333000004291534423828125)
            {
                mask.x = params.maskLight;
            }
            else
            {
                if (pos.x < 0.66600000858306884765625)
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
                pos.x = fract(pos.x * 0.16666667163372039794921875);
                if (pos.x < 0.333000004291534423828125)
                {
                    mask.x = params.maskLight;
                }
                else
                {
                    if (pos.x < 0.66600000858306884765625)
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
                    pos.x = fract(pos.x * 0.16666667163372039794921875);
                    if (pos.x < 0.333000004291534423828125)
                    {
                        mask.x = params.maskLight;
                    }
                    else
                    {
                        if (pos.x < 0.66600000858306884765625)
                        {
                            mask.y = params.maskLight;
                        }
                        else
                        {
                            mask.z = params.maskLight;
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
    if (params.scaleInLinearGamma == 0.0)
    {
        return c;
    }
    highp float _911;
    if (c < 0.003130800090730190277099609375)
    {
        _911 = c * 12.9200000762939453125;
    }
    else
    {
        _911 = (1.05499994754791259765625 * pow(c, 0.416660010814666748046875)) - 0.054999999701976776123046875;
    }
    return _911;
}

highp vec3 ToSrgb(highp vec3 c)
{
    if (params.scaleInLinearGamma == 0.0)
    {
        return c;
    }
    highp float param = c.x;
    highp float param_1 = c.y;
    highp float param_2 = c.z;
    return vec3(ToSrgb1(param), ToSrgb1(param_1), ToSrgb1(param_2));
}

highp vec3 get_content(highp vec2 vTex, highp vec2 uv_1)
{
    highp vec2 param = vTex;
    highp vec2 _1700 = Warp(param);
    highp vec2 pos = _1700;
    highp vec2 param_1 = pos;
    highp vec3 outColor = Tri(param_1);
    highp vec2 param_2 = pos;
    outColor += (Bloom(param_2) * params.bloomAmount);
    if (params.shadowMask > 0.0)
    {
        highp vec2 param_3 = mix(vTex, uv_1, vec2(global.h_curvature)) * mask_size;
        highp vec3 _1727 = Mask(param_3);
        outColor *= _1727;
    }
    highp vec3 param_4 = outColor;
    return ToSrgb(param_4);
}

highp float RoundedRect(highp vec2 uv_1, highp vec2 size, inout highp float radius, highp vec2 blur)
{
    radius *= min(size.x, size.y);
    highp vec2 d = abs(uv_1) - (size - vec2(radius));
    highp float shape = (length(max(d, vec2(0.0))) + min(max(d.x, d.y), 0.0)) - radius;
    highp float param = -blur.x;
    highp float param_1 = blur.y;
    highp float param_2 = shape;
    return fsmoothstep(param, param_1, param_2);
}

highp vec2 ReflectionCoords(highp vec2 uv_1, highp float r)
{
    highp vec2 size = vec2(1.0 - r);
    highp vec2 maxs = uv_1 - max(vec2(0.0), (uv_1 - size) * 2.0);
    highp vec2 mins = uv_1 - min(vec2(0.0), (uv_1 + size) * 2.0);
    highp float _729;
    if (uv_1.x >= 0.0)
    {
        _729 = maxs.x;
    }
    else
    {
        _729 = mins.x;
    }
    highp vec2 ref_coord;
    ref_coord.x = _729;
    highp float _742;
    if (uv_1.y >= 0.0)
    {
        _742 = maxs.y;
    }
    else
    {
        _742 = mins.y;
    }
    ref_coord.y = _742;
    return (ref_coord * 0.5) + vec2(0.5);
}

highp float rand(highp vec2 co)
{
    return fract(sin(dot(co, vec2(12.98980045318603515625, 78.233001708984375))) * 43758.546875);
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
    bz_curv_rad = clamp(global.h_radius + global.bz_curve_radius, 1.7999999523162841796875, 10.0);
    rz = bz_curv_rad * bz_curv_rad;
    bz_in_curv_rad = clamp(global.h_radius + global.bz_in_curve_radius, 1.7999999523162841796875, 10.0);
    rz_in = bz_in_curv_rad * bz_in_curv_rad;
    highp vec2 param_14 = vec2(global.bz_center_x, global.bz_center_y) / vec2(100.0);
    uint param_15 = global.Rotation;
    bz_center = get_rotated_vector(param_14, param_15);
    shine_size = 1.0 - global.bz_shine_size;
    amb_size = 1.0 - global.bz_ambient_size;
    highp vec2 param_16 = vec2(0.0, 1.0);
    uint param_17 = global.Rotation;
    shine_position = get_rotated_vector(param_16, param_17);
    highp vec2 param_18 = vec2(0.0, -0.0599999986588954925537109375);
    uint param_19 = global.Rotation;
    bz_shadow = get_rotated_vector(param_18, param_19);
    BZ_COLOR = vec3(global.bz_red, global.bz_green, global.bz_blue) / vec3(255.0);
    highp vec2 param_20 = vec2(global.bz_inner_bezel_x, global.bz_inner_bezel_y);
    uint param_21 = global.Rotation;
    INN_BZ = get_rotated_size(param_20, param_21) + vec2(1.0);
    highp vec2 param_22 = vec2(global.bz_middle_bezel_x, global.bz_middle_bezel_y);
    uint param_23 = global.Rotation;
    MID_BZ = get_rotated_size(param_22, param_23) + INN_BZ;
    highp vec2 param_24 = vec2(global.bz_outer_bezel_x, global.bz_outer_bezel_y);
    uint param_25 = global.Rotation;
    OUT_BZ = get_rotated_size(param_24, param_25) + MID_BZ;
    cyl_shape = ((1.0 - global.bz_outer_curve) * global.h_shape) * global.h_curvature;
    mb_aspect = (MID_BZ.y - INN_BZ.y) / (MID_BZ.x - INN_BZ.x);
    border_pos = vec2(global.border_center_x, global.border_center_y);
    mask_size = (global.OutputSize.xy * fr_scale) * (1.0 - (0.5 * global.h_curvature));
    highp vec2 param_26 = uv;
    highp float param_27 = r2;
    highp vec2 param_28 = tilt;
    highp vec2 _1745 = h_warp(param_26, param_27, param_28);
    highp vec2 uvFC = mix(uv, _1745, vec2(global.h_curvature));
    highp vec2 param_29 = uv;
    highp float param_30 = rz_in;
    highp vec2 param_31 = vec2(0.0);
    highp vec2 _1757 = h_warp(param_29, param_30, param_31);
    highp vec2 uvIB = mix(uv, _1757, vec2(global.bz_inner_curve));
    highp vec2 param_32 = bezel_uv;
    highp float param_33 = rz;
    highp vec2 param_34 = vec2(0.0);
    highp vec2 _1771 = h_warp(param_32, param_33, param_34);
    highp vec2 uvMB = mix(bezel_uv, _1771, vec2(global.bz_outer_curve));
    highp vec2 uvOB = bezel_uv;
    uvFC = (uvFC * overscan) - content_position;
    highp vec4 param_35 = vec4(uvMB, uvOB);
    highp vec4 param_36 = vec4(MID_BZ, OUT_BZ);
    highp vec2 param_37 = vec2(global.bz_radius);
    highp vec2 param_38 = vec2(0.0040000001899898052215576171875, -0.0040000001899898052215576171875);
    highp vec2 _1809 = RoundedRectVec(param_35, param_36, param_37, param_38);
    highp vec2 area_out = _1809;
    highp vec2 b_uv = border_uv;
    highp vec4 border = texture(BORDER, b_uv);
    highp vec4 layer2 = texture(LAYER2, b_uv);
    if (global.bz_lights < 0.5)
    {
        highp vec4 _1832 = layer2;
        highp vec3 _1834 = _1832.xyz * global.layer2_dimming;
        layer2.x = _1834.x;
        layer2.y = _1834.y;
        layer2.z = _1834.z;
        highp vec4 _1844 = border;
        highp vec3 _1846 = _1844.xyz * global.border_dimming;
        border.x = _1846.x;
        border.y = _1846.y;
        border.z = _1846.z;
    }
    highp vec4 _1853 = border;
    highp vec3 _1861 = mix(_1853.xyz, layer2.xyz, vec3(layer2.w));
    border.x = _1861.x;
    border.y = _1861.y;
    border.z = _1861.z;
    highp vec3 ambi = texture(ambi_temporal_pass, b_uv).xyz;
    highp vec4 _1874 = border;
    highp vec3 _1882 = _1874.xyz * (ambi + vec3(global.border_weight));
    border.x = _1882.x;
    border.y = _1882.y;
    border.z = _1882.z;
    if (area_out.y < 1.0)
    {
        FragColor = vec4(border.xyz, 1.0);
        return;
    }
    highp vec2 fcTex = (uvFC * 0.5) + vec2(0.5);
    highp vec2 param_39 = fcTex;
    highp float cval = h_corner(param_39) * step(0.0, fract(fcTex.y));
    highp vec2 param_40 = fcTex;
    highp vec2 param_41 = uv;
    highp vec3 content = get_content(param_40, param_41) * vec3(cval);
    highp vec4 param_42 = vec4(uvIB, uvMB);
    highp vec4 param_43 = vec4(INN_BZ, MID_BZ);
    highp vec2 param_44 = vec2(global.bz_radius);
    highp vec2 param_45 = vec2(0.0040000001899898052215576171875, -0.0040000001899898052215576171875);
    highp vec2 _1948 = RoundedRectVec(param_42, param_43, param_44, param_45);
    highp vec2 area_inn = _1948;
    content = mix(content, mix(content, border.xyz, vec3(border.w)), vec3(global.ub_border_top));
    highp float ambient = global.bz_ambient;
    highp float ambient_out = (1.0 * global.bz_ambient) + (0.5 * global.bz_ambient_size);
    highp vec3 shine_content = vec3(0.0);
    highp vec3 ambient_content = vec3(0.0);
    if (global.bz_lights == 1.0)
    {
        highp vec4 param_46 = vec4(uvIB + bz_shadow, uvIB);
        highp vec4 param_47 = INN_BZ.xyxy;
        highp vec2 param_48 = vec2(global.bz_radius);
        highp vec2 param_49 = vec2(-0.00200000009499490261077880859375, -0.0040000001899898052215576171875);
        highp vec2 _2003 = RoundedRectVec(param_46, param_47, param_48, param_49);
        highp vec2 rct = _2003;
        shine_content += vec3(max(0.0, global.bz_shine - (shine_size * length(uvIB + shine_position))) * rct.x);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * rct.y);
    }
    else
    {
        highp vec2 param_50 = uvIB;
        highp vec2 param_51 = INN_BZ;
        highp float param_52 = global.bz_radius;
        highp vec2 param_53 = vec2(-0.0040000001899898052215576171875);
        highp float _2051 = RoundedRect(param_50, param_51, param_52, param_53);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * _2051);
    }
    highp vec3 frame_content = content + ((ambient_content * global.bz_ambient_enable) + (shine_content * global.bz_shine_enable));
    highp vec3 content_emphasis = clamp(((border.xyz * border.w) * global.border_alpha) + frame_content, vec3(0.0), vec3(1.0));
    highp vec3 baoc = mix(frame_content, border.xyz, vec3(global.border_alpha));
    frame_content = mix(baoc, content_emphasis, vec3(global.black_baoc));
    highp float bezel_inner_area = area_inn.x * area_inn.y;
    highp float bezel_outer_area = area_out.x * area_out.y;
    highp vec3 bezels = vec3(0.0);
    highp vec2 param_54 = uvIB;
    highp float param_55 = global.bz_ref_dist;
    highp vec2 uvR = ReflectionCoords(param_54, param_55);
    highp vec3 Blur = vec3(0.0);
    for (int i = 0; float(i) < clamp(global.bz_blur_iter, 5.0, 32.0); i++)
    {
        highp vec2 param_56 = uvR + vec2(float(i));
        highp vec2 param_57 = (uvR + vec2(float(i))) + vec2(0.0062500000931322574615478515625);
        Blur += texture(Source, uvR + ((vec2(rand(param_56), rand(param_57)) - vec2(0.5)) * 0.0199999995529651641845703125)).xyz;
    }
    Blur /= vec3(global.bz_blur_iter);
    Blur = sqrt(Blur);
    highp float param_58 = 0.800000011920928955078125;
    highp float param_59 = 1.0;
    highp float param_60 = abs(uvFC.x);
    highp float param_61 = 0.800000011920928955078125;
    highp float param_62 = 1.0;
    highp float param_63 = abs(uvFC.y);
    Blur *= ((1.0 - (fsmoothstep(param_58, param_59, param_60) * fsmoothstep(param_61, param_62, param_63))) * global.bz_ref_str);
    highp vec2 IB = abs(uvIB);
    IB = vec2(IB.x * mb_aspect, (IB.y - MID_BZ.y) + (mb_aspect * MID_BZ.x));
    highp float param_64 = -global.bz_radius;
    highp float param_65 = global.bz_radius;
    highp float param_66 = IB.y - mix(IB.x, (global.bz_ang * IB.x) + global.bz_pos, cyl_shape);
    highp float corner = fsmoothstep(param_64, param_65, param_66);
    BZ_COLOR *= (ambi + vec3(global.border_weight));
    ambient_out *= (1.0 + (0.0500000007450580596923828125 * dot(ambi, vec3(1.0))));
    if (global.bz_transparent > 0.5)
    {
        BZ_COLOR = border.xyz;
    }
    if (global.bz_lights == 1.0)
    {
        highp vec2 param_67 = uvIB;
        highp vec2 param_68 = uvIB + vec2(1.0);
        highp vec3 bz_color = clamp((BZ_COLOR + vec3(rand(param_67) * 0.012500000186264514923095703125)) - vec3(0.0062500000931322574615478515625), vec3(0.0), vec3(1.0)) + vec3((rand(param_68) * 0.0625) * cos(2.35619449615478515625 * uvIB.x));
        bezels += (((bz_color + Blur) * bezel_inner_area) * (0.25 * (1.0 + corner)));
        bezels += (mix(BZ_COLOR, border.xyz, vec3(global.bz_outer_transparent)) * bezel_outer_area);
    }
    else
    {
        highp vec2 param_69 = uvOB;
        highp vec2 param_70 = MID_BZ;
        highp float param_71 = global.bz_radius;
        highp vec2 param_72 = vec2(0.008000000379979610443115234375, -0.039999999105930328369140625);
        highp float _2337 = RoundedRect(param_69, param_70, param_71, param_72);
        highp vec2 param_73 = uvOB;
        highp vec2 param_74 = MID_BZ;
        highp float param_75 = global.bz_radius;
        highp vec2 param_76 = vec2(0.008000000379979610443115234375, -0.008000000379979610443115234375);
        highp float _2349 = RoundedRect(param_73, param_74, param_75, param_76);
        bezels -= ((BZ_COLOR * _2337) * _2349);
        bezels += (((BZ_COLOR + Blur) * bezel_inner_area) * (ambient_out * (0.5 + (0.25 * (1.0 - corner)))));
        bezels += (mix(BZ_COLOR * mix(ambient_out, 1.0, global.bz_transparent), border.xyz, vec3(global.bz_outer_transparent)) * bezel_outer_area);
    }
    bezels = mix(frame_content, bezels, vec3(area_inn.x));
    bezels = mix(bezels + ((border.xyz * bezel_inner_area) * global.bz_transparent), mix(bezels, border.xyz, vec3(border.w)), vec3(global.ub_border_top));
    FragColor = vec4(bezels, 1.0);
}

