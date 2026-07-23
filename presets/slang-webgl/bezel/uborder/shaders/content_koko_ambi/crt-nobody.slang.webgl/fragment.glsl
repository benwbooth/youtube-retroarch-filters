#version 300 es
precision highp float;
precision highp int;

const vec3 _998[3] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const vec3 _1016[3] = vec3[](vec3(0.0), vec3(1.0), vec3(0.0));
const vec3 _1039[4] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const vec3 _1058[4] = vec3[](vec3(0.0), vec3(0.0), vec3(1.0), vec3(1.0));
const vec3 _1076[4] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0));
const vec3 _1124[8] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0));
const vec3 _1152[8] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0));
const vec3 _1179[16] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0));
const vec3 _1208[24] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const vec3 _1235[24] = vec3[](vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0));
const vec3 _1263[32] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0));
const vec3 _1291[40] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0));

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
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
    highp float CN_VSCANLINES;
    highp float CN_BEAM_MIN_WIDTH;
    highp float CN_BEAM_MAX_WIDTH;
    highp float CN_SCAN_SIZE;
    highp float CN_BRIGHTBOOST;
    highp float CN_VIG_TOGGLE;
    highp float CN_VIG_BASE;
    highp float CN_VIG_EXP;
    highp float CN_PHOSPHOR_LAYOUT;
    highp float CN_MASK_STRENGTH;
    highp float CN_MONITOR_SUBPIXELS;
    highp float CN_InputGamma;
    highp float CN_OutputGamma;
    highp float CN_MaskGamma;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D BORDER;
uniform highp sampler2D LAYER2;
uniform highp sampler2D ambi_temporal_pass;

in highp vec4 intl_profile;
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
highp float pix_sizex;
highp float scan_sizey;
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

highp vec2 wgt(inout highp vec2 size)
{
    size = clamp(size, vec2(-1.0), vec2(1.0));
    size = vec2(1.0) - (size * size);
    return (size * size) * size;
}

highp float vignette(highp vec2 uv_1)
{
    highp float vignette_1 = ((uv_1.x * uv_1.y) * (1.0 - uv_1.x)) * (1.0 - uv_1.y);
    return clamp(pow(params.CN_VIG_BASE * vignette_1, params.CN_VIG_EXP), 0.0, 1.0);
}

highp vec3 Mask(inout highp vec2 pos, highp float shadowMask)
{
    highp vec3 mask = vec3(0.0);
    if (shadowMask == 15.0)
    {
        highp float line = 1.0;
        highp float odd = 0.0;
        if (fract(pos.x * 0.16666667163372039794921875) < 0.5)
        {
            odd = 1.0;
        }
        if (fract((pos.y + odd) * 0.5) < 0.5)
        {
            line = 0.0;
        }
        pos.x = fract(pos.x * 0.3333333432674407958984375);
        if (pos.x < 0.333000004291534423828125)
        {
            mask.z = 1.0;
        }
        else
        {
            if (pos.x < 0.66600000858306884765625)
            {
                mask.y = 1.0;
            }
            else
            {
                mask.x = 1.0;
            }
        }
        mask *= line;
    }
    else
    {
        if (shadowMask == 16.0)
        {
            pos.x += (pos.y * 3.0);
            pos.x = fract(pos.x * 0.16666667163372039794921875);
            if (pos.x < 0.333000004291534423828125)
            {
                mask.z = 1.0;
            }
            else
            {
                if (pos.x < 0.66600000858306884765625)
                {
                    mask.y = 1.0;
                }
                else
                {
                    mask.x = 1.0;
                }
            }
        }
        else
        {
            if (shadowMask == 17.0)
            {
                pos = floor(pos * vec2(1.0, 0.5));
                pos.x += (pos.y * 3.0);
                pos.x = fract(pos.x * 0.16666667163372039794921875);
                if (pos.x < 0.333000004291534423828125)
                {
                    mask.z = 1.0;
                }
                else
                {
                    if (pos.x < 0.66600000858306884765625)
                    {
                        mask.y = 1.0;
                    }
                    else
                    {
                        mask.x = 1.0;
                    }
                }
            }
        }
    }
    return mask;
}

highp vec3 mask_weights(highp vec2 coord, highp float phosphor_layout)
{
    if (phosphor_layout > 14.0)
    {
        highp vec2 param = coord;
        highp float param_1 = phosphor_layout;
        highp vec3 _955 = Mask(param, param_1);
        return _955;
    }
    highp vec3 weights = vec3(1.0);
    int z = 0;
    highp vec3 aperture_classic = mix(vec3(1.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(floor(mod(coord.x, 2.0))));
    if (phosphor_layout == 0.0)
    {
        return weights;
    }
    else
    {
        if (phosphor_layout == 1.0)
        {
            weights = aperture_classic;
            return weights;
        }
        else
        {
            if (phosphor_layout == 2.0)
            {
                z = int(floor(mod(coord.x, 3.0)));
                weights = _998[z];
                return weights;
            }
            else
            {
                if (phosphor_layout == 3.0)
                {
                    z = int(floor(mod(coord.x, 3.0)));
                    weights = _1016[z];
                    return weights;
                }
                else
                {
                    int w;
                    if (phosphor_layout == 4.0)
                    {
                        w = int(floor(mod(coord.x, 4.0)));
                        weights = _1039[w];
                        return weights;
                    }
                    else
                    {
                        if (phosphor_layout == 5.0)
                        {
                            z = int(floor(mod(coord.x, 4.0)));
                            weights = _1058[z];
                            return weights;
                        }
                        else
                        {
                            if (phosphor_layout == 6.0)
                            {
                                z = int(floor(mod(coord.x, 4.0)));
                                weights = _1076[z];
                                return weights;
                            }
                            else
                            {
                                if (phosphor_layout == 7.0)
                                {
                                    highp vec3 inverse_aperture = mix(vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 1.0), vec3(floor(mod(coord.x, 2.0))));
                                    weights = mix(aperture_classic, inverse_aperture, vec3(floor(mod(coord.y, 2.0))));
                                    return weights;
                                }
                                else
                                {
                                    if (phosphor_layout == 8.0)
                                    {
                                        w = int(floor(mod(coord.y, 2.0)));
                                        z = int(floor(mod(coord.x, 4.0)));
                                        weights = _1124[(w * 4) + z];
                                        return weights;
                                    }
                                    else
                                    {
                                        if (phosphor_layout == 9.0)
                                        {
                                            w = int(floor(mod(coord.y, 2.0)));
                                            z = int(floor(mod(coord.x, 4.0)));
                                            weights = _1152[(w * 4) + z];
                                            return weights;
                                        }
                                        else
                                        {
                                            if (phosphor_layout == 10.0)
                                            {
                                                w = int(floor(mod(coord.y, 4.0)));
                                                z = int(floor(mod(coord.x, 4.0)));
                                                weights = _1179[(w * 4) + z];
                                                return weights;
                                            }
                                            else
                                            {
                                                if (phosphor_layout == 11.0)
                                                {
                                                    w = int(floor(mod(coord.y, 4.0)));
                                                    z = int(floor(mod(coord.x, 6.0)));
                                                    weights = _1208[(w * 6) + z];
                                                    return weights;
                                                }
                                                else
                                                {
                                                    if (phosphor_layout == 12.0)
                                                    {
                                                        w = int(floor(mod(coord.y, 4.0)));
                                                        z = int(floor(mod(coord.x, 6.0)));
                                                        weights = _1235[(w * 6) + z];
                                                        return weights;
                                                    }
                                                    else
                                                    {
                                                        if (phosphor_layout == 13.0)
                                                        {
                                                            w = int(floor(mod(coord.y, 4.0)));
                                                            z = int(floor(mod(coord.x, 8.0)));
                                                            weights = _1263[(w * 8) + z];
                                                            return weights;
                                                        }
                                                        else
                                                        {
                                                            if (phosphor_layout == 14.0)
                                                            {
                                                                w = int(floor(mod(coord.y, 4.0)));
                                                                z = int(floor(mod(coord.x, 10.0)));
                                                                weights = _1291[(w * 10) + z];
                                                                return weights;
                                                            }
                                                            else
                                                            {
                                                                return weights;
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
    }
}

highp vec3 get_content(highp vec2 vTex, highp vec2 uv_1)
{
    highp vec4 TextureSize = vec4(global.SourceSize.x, intl_profile.x, global.SourceSize.z, intl_profile.y);
    highp vec2 cn_offset = vec2(0.5, intl_profile.z);
    highp vec2 scan_off = vec2(0.0, intl_profile.w);
    highp vec2 pix_coord = (vTex * TextureSize.xy) - scan_off;
    highp vec2 tc = (floor(pix_coord) + cn_offset) * TextureSize.zw;
    highp vec2 pos = fract(pix_coord) - cn_offset;
    highp vec2 dir = sign(pos);
    pos = abs(pos);
    highp vec4 ps = vec4(pos, vec2(1.0) - pos);
    highp vec2 g1 = dir * vec2(TextureSize.z, 0.0);
    highp vec2 g2 = dir * vec2(0.0, TextureSize.w);
    highp vec3 A = pow(texture(Source, tc).xyz, vec3(params.CN_InputGamma)) * params.CN_BRIGHTBOOST;
    highp vec3 B = pow(texture(Source, tc + g1).xyz, vec3(params.CN_InputGamma)) * params.CN_BRIGHTBOOST;
    highp vec3 C = pow(texture(Source, tc + g2).xyz, vec3(params.CN_InputGamma)) * params.CN_BRIGHTBOOST;
    highp vec3 D = pow(texture(Source, (tc + g1) + g2).xyz, vec3(params.CN_InputGamma)) * params.CN_BRIGHTBOOST;
    highp vec2 param = ps.xz / vec2(pix_sizex);
    highp vec2 _1482 = wgt(param);
    highp vec2 wx = _1482;
    highp vec3 cc0 = (A * wx.x) + (B * wx.y);
    highp vec3 cc1 = (C * wx.x) + (D * wx.y);
    highp float c0max = max(cc0.x, max(cc0.y, cc0.z));
    highp float c1max = max(cc1.x, max(cc1.y, cc1.z));
    highp float lum0 = mix(params.CN_BEAM_MIN_WIDTH, params.CN_BEAM_MAX_WIDTH, c0max);
    highp float lum1 = mix(params.CN_BEAM_MIN_WIDTH, params.CN_BEAM_MAX_WIDTH, c1max);
    highp vec2 ssy = vec2(scan_sizey);
    ssy.x *= ((params.CN_VSCANLINES > 0.5) ? 1.0 : lum0);
    ssy.y *= ((params.CN_VSCANLINES > 0.5) ? 1.0 : lum1);
    highp vec2 param_1 = ps.yw / ssy;
    highp vec2 _1562 = wgt(param_1);
    highp vec2 wy = _1562;
    highp float _1567;
    if (params.CN_VIG_TOGGLE > 0.5)
    {
        highp vec2 param_2 = vTex;
        _1567 = vignette(param_2);
    }
    else
    {
        _1567 = 1.0;
    }
    highp float vig = _1567;
    highp vec3 content = ((cc0 * wy.x) + (cc1 * wy.y)) * vig;
    content = pow(content, vec3(1.0 / params.CN_OutputGamma));
    if (params.CN_PHOSPHOR_LAYOUT > 0.5)
    {
        highp vec2 mask_coords = ((uv_1 * global.OutputSize.xy) * fr_scale) * 0.5;
        mask_coords = mix(mask_coords, mask_coords.yx, vec2(params.CN_VSCANLINES));
        highp vec2 param_3 = mask_coords;
        highp float param_4 = params.CN_PHOSPHOR_LAYOUT;
        highp vec3 mask = mask_weights(param_3, param_4);
        highp vec3 _1624;
        if (params.CN_MONITOR_SUBPIXELS > 0.5)
        {
            _1624 = mask.zyx;
        }
        else
        {
            _1624 = mask;
        }
        mask = _1624;
        content = mask + ((vec3(1.0) - (mask * 2.0)) * pow(abs(mask - content), ((mask * params.CN_MASK_STRENGTH) * (params.CN_MaskGamma - 1.0)) + vec3(1.0)));
    }
    content = clamp(content, vec3(0.0), vec3(1.0));
    return content;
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
    highp float _700;
    if (uv_1.x >= 0.0)
    {
        _700 = maxs.x;
    }
    else
    {
        _700 = mins.x;
    }
    highp vec2 ref_coord;
    ref_coord.x = _700;
    highp float _713;
    if (uv_1.y >= 0.0)
    {
        _713 = maxs.y;
    }
    else
    {
        _713 = mins.y;
    }
    ref_coord.y = _713;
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
    pix_sizex = mix(1.11111104488372802734375, params.CN_SCAN_SIZE, params.CN_VSCANLINES);
    scan_sizey = mix(params.CN_SCAN_SIZE, 1.11111104488372802734375, params.CN_VSCANLINES);
    mask_size = (global.OutputSize.xy * fr_scale) * (1.0 - (0.5 * global.h_curvature));
    highp vec2 param_26 = uv;
    highp float param_27 = r2;
    highp vec2 param_28 = tilt;
    highp vec2 _1670 = h_warp(param_26, param_27, param_28);
    highp vec2 uvFC = mix(uv, _1670, vec2(global.h_curvature));
    highp vec2 param_29 = uv;
    highp float param_30 = rz_in;
    highp vec2 param_31 = vec2(0.0);
    highp vec2 _1682 = h_warp(param_29, param_30, param_31);
    highp vec2 uvIB = mix(uv, _1682, vec2(global.bz_inner_curve));
    highp vec2 param_32 = bezel_uv;
    highp float param_33 = rz;
    highp vec2 param_34 = vec2(0.0);
    highp vec2 _1696 = h_warp(param_32, param_33, param_34);
    highp vec2 uvMB = mix(bezel_uv, _1696, vec2(global.bz_outer_curve));
    highp vec2 uvOB = bezel_uv;
    uvFC = (uvFC * overscan) - content_position;
    highp vec4 param_35 = vec4(uvMB, uvOB);
    highp vec4 param_36 = vec4(MID_BZ, OUT_BZ);
    highp vec2 param_37 = vec2(global.bz_radius);
    highp vec2 param_38 = vec2(0.0040000001899898052215576171875, -0.0040000001899898052215576171875);
    highp vec2 _1734 = RoundedRectVec(param_35, param_36, param_37, param_38);
    highp vec2 area_out = _1734;
    highp vec2 b_uv = border_uv;
    highp vec4 border = texture(BORDER, b_uv);
    highp vec4 layer2 = texture(LAYER2, b_uv);
    if (global.bz_lights < 0.5)
    {
        highp vec4 _1757 = layer2;
        highp vec3 _1759 = _1757.xyz * global.layer2_dimming;
        layer2.x = _1759.x;
        layer2.y = _1759.y;
        layer2.z = _1759.z;
        highp vec4 _1769 = border;
        highp vec3 _1771 = _1769.xyz * global.border_dimming;
        border.x = _1771.x;
        border.y = _1771.y;
        border.z = _1771.z;
    }
    highp vec4 _1778 = border;
    highp vec3 _1785 = mix(_1778.xyz, layer2.xyz, vec3(layer2.w));
    border.x = _1785.x;
    border.y = _1785.y;
    border.z = _1785.z;
    highp vec3 ambi = texture(ambi_temporal_pass, b_uv).xyz;
    highp vec4 _1798 = border;
    highp vec3 _1806 = _1798.xyz * (ambi + vec3(global.border_weight));
    border.x = _1806.x;
    border.y = _1806.y;
    border.z = _1806.z;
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
    highp vec2 _1872 = RoundedRectVec(param_42, param_43, param_44, param_45);
    highp vec2 area_inn = _1872;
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
        highp vec2 _1926 = RoundedRectVec(param_46, param_47, param_48, param_49);
        highp vec2 rct = _1926;
        shine_content += vec3(max(0.0, global.bz_shine - (shine_size * length(uvIB + shine_position))) * rct.x);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * rct.y);
    }
    else
    {
        highp vec2 param_50 = uvIB;
        highp vec2 param_51 = INN_BZ;
        highp float param_52 = global.bz_radius;
        highp vec2 param_53 = vec2(-0.0040000001899898052215576171875);
        highp float _1974 = RoundedRect(param_50, param_51, param_52, param_53);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * _1974);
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
        highp float _2257 = RoundedRect(param_69, param_70, param_71, param_72);
        highp vec2 param_73 = uvOB;
        highp vec2 param_74 = MID_BZ;
        highp float param_75 = global.bz_radius;
        highp vec2 param_76 = vec2(0.008000000379979610443115234375, -0.008000000379979610443115234375);
        highp float _2269 = RoundedRect(param_73, param_74, param_75, param_76);
        bezels -= ((BZ_COLOR * _2257) * _2269);
        bezels += (((BZ_COLOR + Blur) * bezel_inner_area) * (ambient_out * (0.5 + (0.25 * (1.0 - corner)))));
        bezels += (mix(BZ_COLOR * mix(ambient_out, 1.0, global.bz_transparent), border.xyz, vec3(global.bz_outer_transparent)) * bezel_outer_area);
    }
    bezels = mix(frame_content, bezels, vec3(area_inn.x));
    bezels = mix(bezels + ((border.xyz * bezel_inner_area) * global.bz_transparent), mix(bezels, border.xyz, vec3(border.w)), vec3(global.ub_border_top));
    FragColor = vec4(bezels, 1.0);
}

