#version 300 es
precision highp float;
precision highp int;

const float _2494[14] = float[](2.0, 3.0, 3.0, 6.0, 6.0, 2.400000095367431640625, 3.5, 2.400000095367431640625, 3.25, 3.5, 4.5, 4.25, 7.5, 6.25);

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float bloom;
    highp float halation;
    highp float slotms;
    highp float mask_gamma;
    highp float RETROTUBE_FIELD_9_gamma;
    highp float overscanX;
    highp float overscanY;
    highp float intres;
    highp float c_shape;
    highp float barspeed;
    highp float barintensity;
    highp float bardir;
    highp float sborder;
    highp float bloom_dist;
    highp float deconr;
    highp float decons;
    highp float addnoised;
    highp float noisetype;
    highp float noiseresd;
    highp float deconrr;
    highp float deconrg;
    highp float deconrb;
    highp float deconrry;
    highp float deconrgy;
    highp float deconrby;
    highp float dctypex;
    highp float dctypey;
    highp float post_br;
    highp float maskboost;
    highp float smoothmask;
    highp float gamma_c;
    highp float gamma_c2;
    highp float m_glow;
    highp float m_glow_low;
    highp float m_glow_high;
    highp float m_glow_dist;
    highp float m_glow_mask;
    highp float smask_mit;
    highp float mask_zoom;
    highp float no_scanlines;
    highp float bmask;
    highp float bmask1;
    highp float hmask1;
    highp float mzoom_sh;
    highp float mclip;
    highp float maskmid;
    highp float edgemask;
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
    highp float TATE;
    highp float IOS;
    highp float OS;
    highp float BLOOM;
    highp float brightboost;
    highp float brightboost1;
    highp float csize;
    highp float bsize1;
    highp float warpX;
    highp float warpY;
    highp float glow;
    highp float shadowMask;
    highp float masksize;
    highp float slotmask;
    highp float slotmask1;
    highp float slotwidth;
    highp float double_slot;
    highp float mcut;
    highp float maskDark;
    highp float maskLight;
    highp float maskstr;
    highp float mshift;
    highp float mask_layout;
    highp float mask_bloom;
    highp float hiscan;
    highp float pr_scan;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D BloomPass;
uniform highp sampler2D GlowPass;
uniform highp sampler2D AvgLumPass;
uniform highp sampler2D LinearizePass;
uniform highp sampler2D PrePass;
uniform highp sampler2D BORDER;
uniform highp sampler2D LAYER2;
uniform highp sampler2D ambi_temporal_pass;

in highp vec2 vTexCoord;
in highp vec2 vTexOri;
in highp vec2 uv;
in highp vec2 bezel_uv;
in highp vec2 border_uv;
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

void fetch_pixel(inout highp vec3 c, inout highp vec3 b, inout highp vec3 g, highp vec2 coord, highp vec2 bcoord)
{
    highp float stepx = global.OutputSize.z;
    highp float stepy = global.OutputSize.w;
    highp float ds = global.decons;
    highp vec2 dx = vec2(stepx, 0.0);
    highp vec2 dy = vec2(0.0, stepy);
    highp float posx = (2.0 * coord.x) - 1.0;
    highp float posy = (2.0 * coord.y) - 1.0;
    if (global.dctypex > 0.02500000037252902984619140625)
    {
        posx = sign(posx) * pow(abs(posx), 1.0499999523162841796875 - global.dctypex);
        dx *= posx;
    }
    if (global.dctypey > 0.02500000037252902984619140625)
    {
        posy = sign(posy) * pow(abs(posy), 1.0499999523162841796875 - global.dctypey);
        dy *= posy;
    }
    highp vec2 rc = (dx * global.deconrr) + (dy * global.deconrry);
    highp vec2 gc = (dx * global.deconrg) + (dy * global.deconrgy);
    highp vec2 bc = (dx * global.deconrb) + (dy * global.deconrby);
    highp float r1 = texture(Source, coord + rc).x;
    highp float g1 = texture(Source, coord + gc).y;
    highp float b1 = texture(Source, coord + bc).z;
    highp vec3 d = vec3(r1, g1, b1);
    c = clamp(mix(c, d, vec3(ds)), vec3(0.0), vec3(1.0));
    r1 = texture(BloomPass, bcoord + rc).x;
    g1 = texture(BloomPass, bcoord + gc).y;
    b1 = texture(BloomPass, bcoord + bc).z;
    d = vec3(r1, g1, b1);
    highp vec3 _2101 = mix(b, d, vec3(min(ds, 1.0)));
    g = _2101;
    b = _2101;
    r1 = texture(GlowPass, bcoord + rc).x;
    g1 = texture(GlowPass, bcoord + gc).y;
    b1 = texture(GlowPass, bcoord + bc).z;
    d = vec3(r1, g1, b1);
    g = mix(g, d, vec3(min(ds, 1.0)));
}

highp float igc(highp float mc)
{
    return pow(mc, global.gamma_c);
}

highp vec3 Mask(inout highp vec2 pos, highp float mx, highp float mb)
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
    if (params.mask_layout > 0.5)
    {
        mask = mask.xzy;
    }
    highp float maskmin = min(min(mask.x, mask.y), mask.z);
    return ((mask - vec3(maskmin)) * (1.0 + ((global.maskboost - 1.0) * mb))) + vec3(maskmin);
}

highp float SlotMask(inout highp vec2 pos, highp float m, highp float swidth)
{
    if ((params.slotmask + params.slotmask1) == 0.0)
    {
        return 1.0;
    }
    else
    {
        pos.y = floor(pos.y / global.slotms);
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

highp vec3 plant(highp vec3 tar, highp float r)
{
    highp float t = max(max(tar.x, tar.y), tar.z) + 9.9999997473787516355514526367188e-06;
    return (tar * r) / vec3(t);
}

highp vec3 gc2(highp vec3 c, highp float w3)
{
    highp float mc = max(max(c.x, c.y), c.z);
    highp float gp = 1.0 / (1.0 + ((global.gamma_c2 - 1.0) * mix(0.375, 1.0, w3)));
    highp float mg = pow(mc, gp);
    return (c * mg) / vec3(mc + 1.0000000133514319600180897396058e-10);
}

highp vec3 _noise(inout highp vec3 v)
{
    if (global.addnoised < 0.0)
    {
        v.z = -global.addnoised;
    }
    else
    {
        v.z = mod(v.z, 6001.0) / 1753.0;
    }
    v = (fract(v) + fract(v * 10000.0)) + fract(v * 9.9999997473787516355514526367188e-05);
    v += vec3(0.123450003564357757568359375, 0.6789000034332275390625, 0.3141590058803558349609375);
    v = fract((v * dot(v, v)) * 123.45600128173828125);
    v = fract((v * dot(v, v)) * 123.45600128173828125);
    v = fract((v * dot(v, v)) * 123.45600128173828125);
    v = fract((v * dot(v, v)) * 123.45600128173828125);
    return v;
}

highp float humbar(inout highp float pos)
{
    if (global.barintensity == 0.0)
    {
        return 1.0;
    }
    else
    {
        highp float _1683;
        if (global.barintensity >= 0.0)
        {
            _1683 = pos;
        }
        else
        {
            _1683 = 1.0 - pos;
        }
        pos = _1683;
        pos = fract(pos + (mod(float(global.FrameCount), global.barspeed) / (global.barspeed - 1.0)));
        highp float _1708;
        if (global.barintensity < 0.0)
        {
            _1708 = pos;
        }
        else
        {
            _1708 = 1.0 - pos;
        }
        pos = _1708;
        return (1.0 - global.barintensity) + (global.barintensity * pos);
    }
}

highp float corner(inout highp vec2 pos)
{
    pos = abs((pos - vec2(0.5)) * 2.0);
    highp vec2 aspect_1 = vec2(1.0, global.OutputSize.x / global.OutputSize.y);
    highp float b = (params.bsize1 * 0.0500000007450580596923828125) + 0.0005000000237487256526947021484375;
    pos.y += (b * (aspect_1.y - 1.0));
    highp vec2 crn = max(vec2(params.csize), vec2((2.0 * b) + 0.00150000001303851604461669921875));
    highp vec2 cp = max(pos - (vec2(1.0) - (crn * aspect_1)), vec2(0.0)) / aspect_1;
    highp float cd = sqrt(dot(cp, cp));
    pos = max(pos, (vec2(1.0) - crn) + vec2(cd));
    highp float res = mix(1.0, 0.0, smoothstep(1.0 - b, 1.0, sqrt(max(pos.x, pos.y))));
    return pow(res, global.sborder);
}

highp vec3 get_content(highp vec2 vTex, highp vec2 uv_1)
{
    highp vec4 SourceSize = global.OriginalSize;
    highp float lum = texture(AvgLumPass, vec2(0.5)).w;
    highp float gamma = 1.0 / texture(LinearizePass, vec2(0.25)).w;
    highp float intera = texture(LinearizePass, vec2(0.75, 0.25)).w;
    bool _2157 = intera < 0.3499999940395355224609375;
    bool _2165;
    if (!_2157)
    {
        _2165 = global.no_scanlines > 0.02500000037252902984619140625;
    }
    else
    {
        _2165 = _2157;
    }
    bool _2171;
    if (_2165)
    {
        _2171 = params.hiscan < 0.5;
    }
    else
    {
        _2171 = _2165;
    }
    bool interb = _2171;
    bool notate = params.TATE < 0.5;
    highp vec2 texcoord = vTex;
    if ((params.IOS > 0.0) && (!interb))
    {
        highp vec2 ofactor = global.OutputSize.xy / global.OriginalSize.xy;
        highp vec2 _2200;
        if (params.IOS < 2.5)
        {
            _2200 = floor(ofactor);
        }
        else
        {
            _2200 = ceil(ofactor);
        }
        highp vec2 intfactor = _2200;
        highp vec2 diff = ofactor / intfactor;
        highp float scan = mix(diff.y, diff.x, params.TATE);
        highp vec2 param = texcoord;
        highp float param_1 = scan;
        highp float param_2 = scan;
        highp vec2 _2227 = Overscan(param, param_1, param_2);
        texcoord = _2227;
        bool _2230 = params.IOS == 1.0;
        bool _2237;
        if (!_2230)
        {
            _2237 = params.IOS == 3.0;
        }
        else
        {
            _2237 = _2230;
        }
        if (_2237)
        {
            texcoord = mix(vec2(vTexCoord.x, texcoord.y), vec2(texcoord.x, vTexCoord.y), vec2(params.TATE));
        }
    }
    highp float factor = (1.0 + (((1.0 - (0.5 * params.OS)) * params.BLOOM) / 100.0)) - ((lum * params.BLOOM) / 100.0);
    highp vec2 param_3 = texcoord;
    highp float param_4 = factor;
    highp float param_5 = factor;
    highp vec2 _2279 = Overscan(param_3, param_4, param_5);
    texcoord = _2279;
    highp vec2 param_6 = texcoord;
    highp float param_7 = (global.OriginalSize.x - global.overscanX) / global.OriginalSize.x;
    highp float param_8 = (global.OriginalSize.y - global.overscanY) / global.OriginalSize.y;
    highp vec2 _2301 = Overscan(param_6, param_7, param_8);
    texcoord = _2301;
    highp vec2 pos1 = vTexOri;
    highp vec2 param_9 = texcoord;
    highp vec2 _2308 = Warp(param_9);
    highp vec2 pos = _2308;
    highp vec2 param_10 = vTexOri;
    highp vec2 _2312 = Warp(param_10);
    highp vec2 pos0 = _2312;
    highp vec3 color = texture(Source, pos1).xyz;
    highp vec3 Bloom = texture(BloomPass, pos).xyz;
    highp vec3 Glow = texture(GlowPass, pos).xyz;
    if ((((((abs(global.deconrr) + abs(global.deconrry)) + abs(global.deconrg)) + abs(global.deconrgy)) + abs(global.deconrb)) + abs(global.deconrby)) > 0.20000000298023223876953125)
    {
        highp vec3 param_11 = color;
        highp vec3 param_12 = Bloom;
        highp vec3 param_13 = Glow;
        highp vec2 param_14 = pos1;
        highp vec2 param_15 = pos;
        fetch_pixel(param_11, param_12, param_13, param_14, param_15);
        color = param_11;
        Bloom = param_12;
        Glow = param_13;
    }
    highp float param_16 = max(max(color.x, color.y), color.z);
    highp float cm = igc(param_16);
    highp float mx1 = texture(Source, pos1).w;
    highp float colmx = max(mx1, cm);
    highp float w3 = min((max((cm - 0.0005000000237487256526947021484375) * 1.0004999637603759765625, 0.0) + 9.9999997473787516355514526367188e-05) / (colmx + 0.0005000000237487256526947021484375), 1.0);
    if (interb)
    {
        w3 = 1.0;
    }
    highp vec2 dx = mix(vec2(0.001000000047497451305389404296875, 0.0), vec2(0.0, 0.001000000047497451305389404296875), vec2(params.TATE));
    highp float mx0 = texture(Source, pos1 - dx).w;
    highp float mx2 = texture(Source, pos1 + dx).w;
    highp float mxg = max(max(mx0, mx1), max(mx2, cm));
    highp float mx = pow(mxg, 1.39999997615814208984375 / gamma);
    highp float cx = pow(colmx, 1.39999997615814208984375 / gamma);
    dx = mix(vec2(global.OriginalSize.z, 0.0), vec2(0.0, global.OriginalSize.w), vec2(params.TATE)) * 0.25;
    mx0 = texture(Source, pos1 - dx).w;
    mx2 = texture(Source, pos1 + dx).w;
    highp float mb = 1.0 - min(abs(mx0 - mx2) / (0.5 + mx1), 1.0);
    highp vec3 one = vec3(1.0);
    highp vec3 orig1 = color;
    highp vec3 cmask = one;
    highp vec3 cmask1 = one;
    highp vec3 cmask2 = one;
    highp float mwidth = _2494[int(params.shadowMask)];
    highp float mask_compensate = fract(mwidth);
    if (params.shadowMask > (-0.5))
    {
        highp vec2 maskcoord = (vTexOri * global.OutputSize.xy).yx;
        if (notate)
        {
            maskcoord = maskcoord.yx;
        }
        highp vec2 scoord = maskcoord;
        mwidth = floor(mwidth) * params.masksize;
        highp float swidth = mwidth;
        bool zoomed = abs(global.mask_zoom) > 0.75;
        highp float mscale = 1.0;
        highp vec2 maskcoord0 = maskcoord;
        maskcoord.y = floor(maskcoord.y / params.masksize);
        highp float mwidth1 = max(mwidth + global.mask_zoom, 2.0);
        if (params.mshift > 0.25)
        {
            highp float stagg_lvl = 1.0;
            if (fract(params.mshift) > 0.25)
            {
                stagg_lvl = 2.0;
            }
            highp float next_line = float(floor(mod(maskcoord.y, 2.0 * stagg_lvl)) < stagg_lvl);
            maskcoord0.x += ((next_line * 0.5) * mwidth1);
        }
        maskcoord = maskcoord0 / vec2(params.masksize);
        if (!zoomed)
        {
            highp vec2 param_17 = floor(maskcoord);
            highp float param_18 = mx;
            highp float param_19 = mb;
            highp vec3 _2600 = Mask(param_17, param_18, param_19);
            cmask *= _2600;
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
            bool _2637 = params.shadowMask == 12.0;
            bool _2644;
            if (_2637)
            {
                _2644 = global.mask_zoom == (-2.0);
            }
            else
            {
                _2644 = _2637;
            }
            if (_2644)
            {
                mcoord = ceil(maskcoord.x / mscale);
            }
            highp vec2 param_20 = vec2(mcoord, maskcoord.y);
            highp float param_21 = mx;
            highp float param_22 = mb;
            highp vec3 _2661 = Mask(param_20, param_21, param_22);
            highp vec2 param_23 = vec2(mcoord + 1.0, maskcoord.y);
            highp float param_24 = mx;
            highp float param_25 = mb;
            highp vec3 _2672 = Mask(param_23, param_24, param_25);
            cmask *= mix(_2661, _2672, vec3(mlerp));
        }
        if (params.slotwidth > 0.5)
        {
            swidth = params.slotwidth;
        }
        highp float smask = 1.0;
        highp float sm_offset = 0.0;
        bool _2690 = params.shadowMask == 0.0;
        bool _2697;
        if (!_2690)
        {
            _2697 = params.shadowMask == 2.0;
        }
        else
        {
            _2697 = _2690;
        }
        bool _2704;
        if (!_2697)
        {
            _2704 = params.shadowMask == 5.0;
        }
        else
        {
            _2704 = _2697;
        }
        bool _2711;
        if (!_2704)
        {
            _2711 = params.shadowMask == 6.0;
        }
        else
        {
            _2711 = _2704;
        }
        bool _2718;
        if (!_2711)
        {
            _2718 = params.shadowMask == 8.0;
        }
        else
        {
            _2718 = _2711;
        }
        bool _2725;
        if (!_2718)
        {
            _2725 = params.shadowMask == 11.0;
        }
        else
        {
            _2725 = _2718;
        }
        bool bsm_offset = _2725;
        if (zoomed)
        {
            if ((params.mask_layout < 0.5) && bsm_offset)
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
        swidth = round(swidth * mscale);
        highp vec2 param_26 = scoord + vec2(sm_offset, 0.0);
        highp float param_27 = mx;
        highp float param_28 = swidth;
        highp float _2754 = SlotMask(param_26, param_27, param_28);
        smask = _2754;
        smask = clamp(smask + mix(global.smask_mit, 0.0, min(w3, pow(w3 * max(max(orig1.x, orig1.y), orig1.z), 0.3333300054073333740234375))), 0.0, 1.0);
        cmask2 = cmask;
        cmask *= smask;
        cmask1 = cmask;
        if (abs(params.mask_bloom) > 0.02500000037252902984619140625)
        {
            highp float maxbl = max(max(max(Bloom.x, Bloom.y), Bloom.z), mxg);
            maxbl *= max(mix(1.0, 2.0 - colmx, global.bloom_dist), 0.0);
            if (params.mask_bloom > 0.02500000037252902984619140625)
            {
                cmask = max(min(cmask + vec3(maxbl * params.mask_bloom), vec3(1.0)), cmask);
            }
            else
            {
                highp vec3 param_29 = pow(Bloom, vec3(0.3499999940395355224609375));
                highp float param_30 = maxbl;
                cmask = max(mix(cmask, (cmask * (1.0 - (0.5 * maxbl))) + plant(param_29, param_30), vec3(-params.mask_bloom)), cmask);
            }
        }
        color = pow(color, vec3(global.mask_gamma / gamma));
        color *= cmask;
        color = min(color, vec3(1.0));
        color = pow(color, vec3(gamma / global.mask_gamma));
        cmask = min(cmask, vec3(1.0));
        cmask1 = min(cmask1, vec3(1.0));
        highp float mm = max((((-2.75) * cx) * (cx - 1.0)) - mix(0.07500000298023223876953125, 0.16500000655651092529296875, cx), 0.0);
        color = max(color, (orig1 * global.maskmid) * mm);
    }
    highp float dark_compensate = mix(max((clamp(mix(params.mcut, params.maskstr, mx), 0.0, 1.0) - 1.0) + mask_compensate, 0.0) + 1.0, 1.0, mx);
    if (params.shadowMask < (-0.5))
    {
        dark_compensate = 1.0;
    }
    highp float bb = mix(params.brightboost, params.brightboost1, mx) * dark_compensate;
    color *= bb;
    highp vec3 Ref = texture(LinearizePass, pos).xyz;
    highp float maxb = texture(BloomPass, pos).w;
    highp float vig = texture(PrePass, clamp(pos, vec2(0.0) + (global.OriginalSize.zw * 0.5), vec2(1.0) - (global.OriginalSize.zw * 0.5))).w;
    highp vec3 Bloom1 = Bloom;
    highp vec3 bcmask = mix(one, cmask1, vec3(global.bmask1));
    highp vec3 hcmask = mix(one, cmask1, vec3(global.hmask1));
    if (abs(global.bloom) > 0.02500000037252902984619140625)
    {
        if (global.bloom < (-0.00999999977648258209228515625))
        {
            highp vec3 param_31 = Bloom;
            highp float param_32 = maxb;
            Bloom1 = plant(param_31, param_32);
        }
        Bloom1 = min(Bloom1 * (orig1 + color), max(((vec3(colmx) + orig1) - color) * 0.5, Bloom1 * 0.001000000047497451305389404296875));
        Bloom1 = (Bloom1 + mix(Bloom1, mix(orig1 * colmx, Bloom1, vec3(0.5)), vec3(1.0) - color)) * 0.5;
        Bloom1 = (bcmask * Bloom1) * max(mix(1.0, 2.0 - colmx, global.bloom_dist), 0.0);
        color = pow(pow(color, vec3(global.mask_gamma / gamma)) + (pow(Bloom1, vec3(global.mask_gamma / gamma)) * abs(global.bloom)), vec3(gamma / global.mask_gamma));
    }
    if (global.halation > 0.00999999977648258209228515625)
    {
        Bloom = (Bloom + (Bloom * Bloom)) * 0.5;
        highp float mbl = max(max(Bloom.x, Bloom.y), Bloom.z);
        highp float cmxh = 0.5 * (colmx + (colmx * colmx));
        mbl = mix(mix(cmxh, mix(cmxh, mbl, mbl), colmx), mbl, mb);
        highp vec3 param_33 = Bloom;
        highp float param_34 = mix(sqrt(mbl * cmxh), max(mbl - (0.1500000059604644775390625 * (1.0 - colmx)), 0.4000000059604644775390625 * cmxh), pow(colmx, 0.25));
        Bloom = plant(param_33, param_34) * mix(0.425000011920928955078125, 1.0, colmx);
        highp vec3 param_35 = vec3(0.324999988079071044921875) + (orig1 / vec3(w3));
        highp float param_36 = 0.5 * (1.0 + w3);
        Bloom = (((vec3(3.0 - colmx) - color) * plant(param_35, param_36)) * hcmask) * Bloom;
        color = pow(pow(color, vec3(global.mask_gamma / gamma)) + (pow(Bloom, vec3(global.mask_gamma / gamma)) * global.halation), vec3(gamma / global.mask_gamma));
    }
    else
    {
        if (global.halation < (-0.00999999977648258209228515625))
        {
            highp float mbl_1 = max(max(Bloom.x, Bloom.y), Bloom.z);
            highp vec3 param_37 = ((Bloom + Ref) + orig1) + ((Bloom * Bloom) * Bloom);
            highp float param_38 = min(mbl_1 * mbl_1, 0.75);
            Bloom = plant(param_37, param_38);
            color += (((hcmask * (2.0 * mix(1.0, w3, 0.5 * colmx))) * Bloom) * (-global.halation));
        }
    }
    color = min(color, vec3(1.0));
    highp vec3 param_39 = color;
    highp float param_40 = w3;
    color = gc2(param_39, param_40);
    if (global.smoothmask > 0.125)
    {
        highp float w4 = pow(w3, 0.425000011920928955078125 + (0.300000011920928955078125 * global.smoothmask));
        w4 = max(w4 - ((0.17499999701976776123046875 * colmx) * global.smoothmask), 0.20000000298023223876953125);
        highp vec3 param_41 = orig1;
        highp float param_42 = 1.0 + ((0.17499999701976776123046875 * colmx) * global.smoothmask);
        color = mix(min(color / vec3(w4), plant(param_41, param_42)) * w4, color, vec3(w4));
    }
    if (global.m_glow < 0.5)
    {
        Glow = mix(Glow, color * 0.25, vec3(colmx));
    }
    else
    {
        maxb = max(max(Glow.x, Glow.y), Glow.z);
        highp vec3 param_43 = orig1 + (Ref * 0.001000000047497451305389404296875);
        highp float param_44 = 1.0;
        highp vec3 orig2 = plant(param_43, param_44);
        highp vec3 param_45 = Glow;
        highp float param_46 = 1.0;
        Bloom = plant(param_45, param_46);
        Ref = abs(orig2 - Bloom);
        mx0 = max(max(orig2.x, orig2.y), orig2.z) - min(min(orig2.x, orig2.y), orig2.z);
        mx2 = max(max(Bloom.x, Bloom.y), Bloom.z) - min(min(Bloom.x, Bloom.y), Bloom.z);
        Bloom = mix(min(Bloom, orig2) * maxb, mix(mix(Glow, Glow * max(max(Ref.x, Ref.y), Ref.z), vec3(max(mx, mx0))), mix(color, Glow, vec3(mx2)), Ref * max(mx0, mx2)), vec3(min(sqrt((1.10000002384185791015625 - mx0) * (0.100000001490116119384765625 + mx2)), 1.0)));
        if (global.m_glow > 1.5)
        {
            Glow = mix((Glow * 0.5) * Glow, Bloom, Bloom);
        }
        Glow = mix(Glow * global.m_glow_low, Bloom * global.m_glow_high, vec3(pow(colmx, global.m_glow_dist / gamma)));
    }
    if (global.m_glow < 0.5)
    {
        if (params.glow >= 0.0)
        {
            color += ((Glow * 0.5) * params.glow);
        }
        else
        {
            color += ((min(cmask2 * cmask2, vec3(1.0)) * abs(params.glow)) * Glow);
        }
    }
    else
    {
        highp vec3 cmaskg = clamp(mix(one, cmask1, vec3(global.m_glow_mask)), vec3(0.0), vec3(1.0));
        color += ((cmaskg * abs(params.glow)) * Glow);
    }
    color = min(color, vec3(1.0));
    if (global.edgemask > 0.0500000007450580596923828125)
    {
        mx0 = texture(Source, pos1 - dx).w;
        mx0 = texture(Source, pos1 - (dx * (1.0 - (0.75 * sqrt(mx0))))).w;
        mx2 = texture(Source, pos1 + dx).w;
        mx2 = texture(Source, pos1 + (dx * (1.0 - (0.75 * sqrt(mx2))))).w;
        highp float mx3 = texture(Source, pos1 - (dx * 4.0)).w;
        highp float mx4 = texture(Source, pos1 + (dx * 4.0)).w;
        mx4 = max(pow(abs(mx3 - mx4), 0.550000011920928955078125 - (0.4000000059604644775390625 * cx)), min(max(mx3, mx4) / min(0.100000001490116119384765625 + cx, 1.0), 1.0));
        mb = 1.0 - abs(pow(mx0, 1.0 - (0.64999997615814208984375 * mx2)) - pow(mx2, 1.0 - (0.64999997615814208984375 * mx0)));
        mb = (mx4 * global.edgemask) * (1.00010001659393310546875 - (mb * mb));
        highp vec3 temp = mix(color, orig1, vec3(mb));
        color = max(temp + mix(mix(temp * 1.625, temp, vec3(cx)) * (3.5 * mb), vec3(0.0), pow(color, vec3(0.75) - vec3(0.5 * colmx))), color);
    }
    color *= mix(1.0, mix(0.5 * (1.0 + w3), w3, mx), params.pr_scan);
    color = min(color, max(orig1, color) * mix(one, cmask1, vec3(global.mclip)));
    color = pow(color, vec3(1.0 / global.RETROTUBE_FIELD_9_gamma));
    highp float rc = (0.60000002384185791015625 * sqrt(max(max(color.x, color.y), color.z))) + 0.4000000059604644775390625;
    if (abs(global.addnoised) > 0.00999999977648258209228515625)
    {
        highp vec3 param_47 = vec3(floor((global.OutputSize.xy * vTexCoord) / vec2(global.noiseresd)), float(global.FrameCount));
        highp vec3 _3656 = _noise(param_47);
        highp vec3 noise0 = _3656;
        if (global.noisetype < 0.5)
        {
            color = mix(color, noise0, vec3((0.25 * abs(global.addnoised)) * rc));
        }
        else
        {
            color = min(color * mix(1.0, 1.5 * noise0.x, 0.5 * abs(global.addnoised)), vec3(1.0));
        }
    }
    colmx = max(max(orig1.x, orig1.y), orig1.z);
    color += (mix(cmask2, color * (0.125 * (1.0 - colmx)), vec3(min(20.0 * colmx, 1.0))) * global.bmask);
    highp float param_48 = mix(pos.y, pos.x, global.bardir);
    highp float _3722 = humbar(param_48);
    highp vec2 param_49 = pos0;
    highp float _3730 = corner(param_49);
    return (((color * vig) * _3722) * global.post_br) * _3730;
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
    highp float _708;
    if (uv_1.x >= 0.0)
    {
        _708 = maxs.x;
    }
    else
    {
        _708 = mins.x;
    }
    highp vec2 ref_coord;
    ref_coord.x = _708;
    highp float _721;
    if (uv_1.y >= 0.0)
    {
        _721 = maxs.y;
    }
    else
    {
        _721 = mins.y;
    }
    ref_coord.y = _721;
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
    highp vec2 param_26 = uv;
    highp float param_27 = r2;
    highp vec2 param_28 = tilt;
    highp vec2 _3743 = h_warp(param_26, param_27, param_28);
    highp vec2 uvFC = mix(uv, _3743, vec2(global.h_curvature));
    highp vec2 param_29 = uv;
    highp float param_30 = rz_in;
    highp vec2 param_31 = vec2(0.0);
    highp vec2 _3755 = h_warp(param_29, param_30, param_31);
    highp vec2 uvIB = mix(uv, _3755, vec2(global.bz_inner_curve));
    highp vec2 param_32 = bezel_uv;
    highp float param_33 = rz;
    highp vec2 param_34 = vec2(0.0);
    highp vec2 _3769 = h_warp(param_32, param_33, param_34);
    highp vec2 uvMB = mix(bezel_uv, _3769, vec2(global.bz_outer_curve));
    highp vec2 uvOB = bezel_uv;
    uvFC = (uvFC * overscan) - content_position;
    highp vec4 param_35 = vec4(uvMB, uvOB);
    highp vec4 param_36 = vec4(MID_BZ, OUT_BZ);
    highp vec2 param_37 = vec2(global.bz_radius);
    highp vec2 param_38 = vec2(0.0040000001899898052215576171875, -0.0040000001899898052215576171875);
    highp vec2 _3807 = RoundedRectVec(param_35, param_36, param_37, param_38);
    highp vec2 area_out = _3807;
    highp vec2 b_uv = border_uv;
    highp vec4 border = texture(BORDER, b_uv);
    highp vec4 layer2 = texture(LAYER2, b_uv);
    if (global.bz_lights < 0.5)
    {
        highp vec4 _3830 = layer2;
        highp vec3 _3832 = _3830.xyz * global.layer2_dimming;
        layer2.x = _3832.x;
        layer2.y = _3832.y;
        layer2.z = _3832.z;
        highp vec4 _3842 = border;
        highp vec3 _3844 = _3842.xyz * global.border_dimming;
        border.x = _3844.x;
        border.y = _3844.y;
        border.z = _3844.z;
    }
    highp vec4 _3851 = border;
    highp vec3 _3858 = mix(_3851.xyz, layer2.xyz, vec3(layer2.w));
    border.x = _3858.x;
    border.y = _3858.y;
    border.z = _3858.z;
    highp vec3 ambi = texture(ambi_temporal_pass, b_uv).xyz;
    highp vec4 _3871 = border;
    highp vec3 _3879 = _3871.xyz * (ambi + vec3(global.border_weight));
    border.x = _3879.x;
    border.y = _3879.y;
    border.z = _3879.z;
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
    highp vec2 _3945 = RoundedRectVec(param_42, param_43, param_44, param_45);
    highp vec2 area_inn = _3945;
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
        highp vec2 _3999 = RoundedRectVec(param_46, param_47, param_48, param_49);
        highp vec2 rct = _3999;
        shine_content += vec3(max(0.0, global.bz_shine - (shine_size * length(uvIB + shine_position))) * rct.x);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * rct.y);
    }
    else
    {
        highp vec2 param_50 = uvIB;
        highp vec2 param_51 = INN_BZ;
        highp float param_52 = global.bz_radius;
        highp vec2 param_53 = vec2(-0.0040000001899898052215576171875);
        highp float _4047 = RoundedRect(param_50, param_51, param_52, param_53);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * _4047);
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
        Blur += texture(LinearizePass, uvR + ((vec2(rand(param_56), rand(param_57)) - vec2(0.5)) * 0.0199999995529651641845703125)).xyz;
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
    highp float corner_1 = fsmoothstep(param_64, param_65, param_66);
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
        bezels += (((bz_color + Blur) * bezel_inner_area) * (0.25 * (1.0 + corner_1)));
        bezels += (mix(BZ_COLOR, border.xyz, vec3(global.bz_outer_transparent)) * bezel_outer_area);
    }
    else
    {
        highp vec2 param_69 = uvOB;
        highp vec2 param_70 = MID_BZ;
        highp float param_71 = global.bz_radius;
        highp vec2 param_72 = vec2(0.008000000379979610443115234375, -0.039999999105930328369140625);
        highp float _4329 = RoundedRect(param_69, param_70, param_71, param_72);
        highp vec2 param_73 = uvOB;
        highp vec2 param_74 = MID_BZ;
        highp float param_75 = global.bz_radius;
        highp vec2 param_76 = vec2(0.008000000379979610443115234375, -0.008000000379979610443115234375);
        highp float _4341 = RoundedRect(param_73, param_74, param_75, param_76);
        bezels -= ((BZ_COLOR * _4329) * _4341);
        bezels += (((BZ_COLOR + Blur) * bezel_inner_area) * (ambient_out * (0.5 + (0.25 * (1.0 - corner_1)))));
        bezels += (mix(BZ_COLOR * mix(ambient_out, 1.0, global.bz_transparent), border.xyz, vec3(global.bz_outer_transparent)) * bezel_outer_area);
    }
    bezels = mix(frame_content, bezels, vec3(area_inn.x));
    bezels = mix(bezels + ((border.xyz * bezel_inner_area) * global.bz_transparent), mix(bezels, border.xyz, vec3(border.w)), vec3(global.ub_border_top));
    FragColor = vec4(bezels, 1.0);
}

