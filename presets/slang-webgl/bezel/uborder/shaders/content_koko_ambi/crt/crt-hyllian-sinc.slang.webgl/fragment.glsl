#version 300 es
precision highp float;
precision highp int;

const vec3 _988[3] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const vec3 _1006[3] = vec3[](vec3(0.0), vec3(1.0), vec3(0.0));
const vec3 _1029[4] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const vec3 _1048[4] = vec3[](vec3(0.0), vec3(0.0), vec3(1.0), vec3(1.0));
const vec3 _1066[4] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0));
const vec3 _1114[8] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0));
const vec3 _1142[8] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0));
const vec3 _1169[16] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0));
const vec3 _1198[24] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const vec3 _1225[24] = vec3[](vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0));
const vec3 _1253[32] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0));
const vec3 _1281[40] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0));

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
    highp float BEAM_MIN_WIDTH;
    highp float BEAM_MAX_WIDTH;
    highp float SCANLINES_STRENGTH;
    highp float BRIGHTBOOST;
    highp float SHARPNESS_HACK;
    highp float PHOSPHOR_LAYOUT;
    highp float MASK_STRENGTH;
    highp float MONITOR_SUBPIXELS;
    highp float InputGamma;
    highp float OutputGamma;
    highp float MaskGamma;
    highp float VSCANLINES;
    highp float CRT_ANTI_RINGING;
    highp float VIG_TOGGLE;
    highp float VIG_BASE;
    highp float VIG_EXP;
};

uniform Push param;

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
    highp vec2 param_1 = -blur;
    highp vec2 param_2 = blur;
    highp vec2 param_3 = shape;
    return fsmoothstep(param_1, param_2, param_3);
}

highp float fsmoothstep(highp float a, highp float b, highp float x)
{
    return clamp((x * (1.0 / (b - a))) - (a / (b - a)), 0.0, 1.0);
}

highp float h_corner(highp vec2 uv_1)
{
    highp vec2 d = abs(((uv_1 * 2.0) - vec2(1.0)) * aspect) - (aspect - vec2(cornersize));
    highp float borderline = (length(max(d, vec2(0.0))) + min(max(d.x, d.y), 0.0)) - cornersize;
    highp float param_1 = cornersmooth;
    highp float param_2 = -cornersmooth;
    highp float param_3 = borderline;
    return fsmoothstep(param_1, param_2, param_3);
}

highp float weight(inout highp float x)
{
    x = abs(x);
    if (x < 1.0)
    {
        return ((((x - 1.7999999523162841796875) * x) - 0.20000000298023223876953125) * x) + 1.0;
    }
    else
    {
        if ((x >= 1.0) && (x < 2.0))
        {
            return (((((-0.3333333432674407958984375) * (x - 1.0)) + 0.800000011920928955078125) * (x - 1.0)) - 0.4666666686534881591796875) * (x - 1.0);
        }
        else
        {
            return 0.0;
        }
    }
}

highp vec4 weight4(highp float x)
{
    highp float param_1 = x - 2.0;
    highp float _1341 = weight(param_1);
    highp float param_2 = x - 1.0;
    highp float _1345 = weight(param_2);
    highp float param_3 = x;
    highp float _1348 = weight(param_3);
    highp float param_4 = x + 1.0;
    highp float _1352 = weight(param_4);
    return vec4(_1341, _1345, _1348, _1352);
}

highp float wgt(inout highp float size)
{
    size = clamp(size, -1.0, 1.0);
    size = 1.0 - (size * size);
    return (size * size) * size;
}

highp float vignette(highp vec2 uv_1)
{
    highp float vignette_1 = ((uv_1.x * uv_1.y) * (1.0 - uv_1.x)) * (1.0 - uv_1.y);
    return clamp(pow(param.VIG_BASE * vignette_1, param.VIG_EXP), 0.0, 1.0);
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
        highp vec2 param_1 = coord;
        highp float param_2 = phosphor_layout;
        highp vec3 _944 = Mask(param_1, param_2);
        return _944;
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
                weights = _988[z];
                return weights;
            }
            else
            {
                if (phosphor_layout == 3.0)
                {
                    z = int(floor(mod(coord.x, 3.0)));
                    weights = _1006[z];
                    return weights;
                }
                else
                {
                    int w;
                    if (phosphor_layout == 4.0)
                    {
                        w = int(floor(mod(coord.x, 4.0)));
                        weights = _1029[w];
                        return weights;
                    }
                    else
                    {
                        if (phosphor_layout == 5.0)
                        {
                            z = int(floor(mod(coord.x, 4.0)));
                            weights = _1048[z];
                            return weights;
                        }
                        else
                        {
                            if (phosphor_layout == 6.0)
                            {
                                z = int(floor(mod(coord.x, 4.0)));
                                weights = _1066[z];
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
                                        weights = _1114[(w * 4) + z];
                                        return weights;
                                    }
                                    else
                                    {
                                        if (phosphor_layout == 9.0)
                                        {
                                            w = int(floor(mod(coord.y, 2.0)));
                                            z = int(floor(mod(coord.x, 4.0)));
                                            weights = _1142[(w * 4) + z];
                                            return weights;
                                        }
                                        else
                                        {
                                            if (phosphor_layout == 10.0)
                                            {
                                                w = int(floor(mod(coord.y, 4.0)));
                                                z = int(floor(mod(coord.x, 4.0)));
                                                weights = _1169[(w * 4) + z];
                                                return weights;
                                            }
                                            else
                                            {
                                                if (phosphor_layout == 11.0)
                                                {
                                                    w = int(floor(mod(coord.y, 4.0)));
                                                    z = int(floor(mod(coord.x, 6.0)));
                                                    weights = _1198[(w * 6) + z];
                                                    return weights;
                                                }
                                                else
                                                {
                                                    if (phosphor_layout == 12.0)
                                                    {
                                                        w = int(floor(mod(coord.y, 4.0)));
                                                        z = int(floor(mod(coord.x, 6.0)));
                                                        weights = _1225[(w * 6) + z];
                                                        return weights;
                                                    }
                                                    else
                                                    {
                                                        if (phosphor_layout == 13.0)
                                                        {
                                                            w = int(floor(mod(coord.y, 4.0)));
                                                            z = int(floor(mod(coord.x, 8.0)));
                                                            weights = _1253[(w * 8) + z];
                                                            return weights;
                                                        }
                                                        else
                                                        {
                                                            if (phosphor_layout == 14.0)
                                                            {
                                                                w = int(floor(mod(coord.y, 4.0)));
                                                                z = int(floor(mod(coord.x, 10.0)));
                                                                weights = _1281[(w * 10) + z];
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
    highp vec2 TextureSize = mix(vec2(global.SourceSize.x * param.SHARPNESS_HACK, global.SourceSize.y), vec2(global.SourceSize.x, global.SourceSize.y * param.SHARPNESS_HACK), vec2(param.VSCANLINES));
    highp vec2 dx = mix(vec2(1.0 / TextureSize.x, 0.0), vec2(0.0, 1.0 / TextureSize.y), vec2(param.VSCANLINES));
    highp vec2 dy = mix(vec2(0.0, 1.0 / TextureSize.y), vec2(1.0 / TextureSize.x, 0.0), vec2(param.VSCANLINES));
    highp vec2 pix_coord = (vTex * TextureSize) + vec2(-0.5, 0.5);
    highp vec2 tc = mix((floor(pix_coord) + vec2(0.5)) / TextureSize, (floor(pix_coord) + vec2(1.5, -0.5)) / TextureSize, vec2(param.VSCANLINES));
    highp vec2 fp = mix(fract(pix_coord), fract(pix_coord.yx), vec2(param.VSCANLINES));
    highp vec3 c00 = pow(texture(Source, (tc - dx) - dy).xyz, vec3(param.InputGamma, param.InputGamma, param.InputGamma));
    highp vec3 c01 = pow(texture(Source, tc - dy).xyz, vec3(param.InputGamma, param.InputGamma, param.InputGamma));
    highp vec3 c02 = pow(texture(Source, (tc + dx) - dy).xyz, vec3(param.InputGamma, param.InputGamma, param.InputGamma));
    highp vec3 c03 = pow(texture(Source, (tc + (dx * 2.0)) - dy).xyz, vec3(param.InputGamma, param.InputGamma, param.InputGamma));
    highp vec3 c10 = pow(texture(Source, tc - dx).xyz, vec3(param.InputGamma, param.InputGamma, param.InputGamma));
    highp vec3 c11 = pow(texture(Source, tc).xyz, vec3(param.InputGamma, param.InputGamma, param.InputGamma));
    highp vec3 c12 = pow(texture(Source, tc + dx).xyz, vec3(param.InputGamma, param.InputGamma, param.InputGamma));
    highp vec3 c13 = pow(texture(Source, tc + (dx * 2.0)).xyz, vec3(param.InputGamma, param.InputGamma, param.InputGamma));
    highp mat4x3 color_matrix0 = mat4x3(vec3(c00), vec3(c01), vec3(c02), vec3(c03));
    highp mat4x3 color_matrix1 = mat4x3(vec3(c10), vec3(c11), vec3(c12), vec3(c13));
    highp float param_1 = 1.0 - fp.x;
    highp vec4 weights = weight4(param_1);
    highp vec3 color0 = clamp((color_matrix0 * weights) / vec3(dot(weights, vec4(1.0))), vec3(0.0), vec3(1.0));
    highp vec3 color1 = clamp((color_matrix1 * weights) / vec3(dot(weights, vec4(1.0))), vec3(0.0), vec3(1.0));
    highp vec3 min_sample0 = min(c01, c02);
    highp vec3 max_sample0 = max(c01, c02);
    highp vec3 min_sample1 = min(c11, c12);
    highp vec3 max_sample1 = max(c11, c12);
    highp vec3 aux = color0;
    color0 = clamp(color0, min_sample0, max_sample0);
    color0 = mix(aux, color0, step(vec3(0.0), (c00 - c01) * (c02 - c03)) * param.CRT_ANTI_RINGING);
    aux = color1;
    color1 = clamp(color1, min_sample1, max_sample1);
    color1 = mix(aux, color1, step(vec3(0.0), (c10 - c11) * (c12 - c13)) * param.CRT_ANTI_RINGING);
    highp float pos0 = fp.y;
    highp float pos1 = 1.0 - fp.y;
    highp vec3 lum0 = mix(vec3(param.BEAM_MIN_WIDTH), vec3(param.BEAM_MAX_WIDTH), color0);
    highp vec3 lum1 = mix(vec3(param.BEAM_MIN_WIDTH), vec3(param.BEAM_MAX_WIDTH), color1);
    highp float bm0 = max(lum0.x, max(lum0.y, lum0.z));
    highp float bm1 = max(lum1.x, max(lum1.y, lum1.z));
    highp vec2 ddy = vec2(pos0, pos1) / (vec2(bm0, bm1) * (1.0 - (0.5 * param.SCANLINES_STRENGTH)));
    highp float param_2 = ddy.x;
    highp float _1803 = wgt(param_2);
    highp float param_3 = ddy.y;
    highp float _1807 = wgt(param_3);
    highp vec2 wy = vec2(_1803, _1807);
    highp vec3 color = ((color0 * wy.x) + (color1 * wy.y)) * param.BRIGHTBOOST;
    highp float _1825;
    if (param.VIG_TOGGLE > 0.5)
    {
        highp vec2 param_4 = vTex;
        _1825 = vignette(param_4);
    }
    else
    {
        _1825 = 1.0;
    }
    color *= _1825;
    color = pow(color, vec3(1.0 / param.OutputGamma, 1.0 / param.OutputGamma, 1.0 / param.OutputGamma));
    if (param.PHOSPHOR_LAYOUT > 0.5)
    {
        highp vec2 mask_coords = ((uv_1 * global.OutputSize.xy) * fr_scale) * 0.5;
        mask_coords = mix(mask_coords, mask_coords.yx, vec2(param.VSCANLINES));
        highp vec2 param_5 = mask_coords;
        highp float param_6 = param.PHOSPHOR_LAYOUT;
        highp vec3 mask = mask_weights(param_5, param_6);
        highp vec3 _1878;
        if (param.MONITOR_SUBPIXELS > 0.5)
        {
            _1878 = mask.zyx;
        }
        else
        {
            _1878 = mask;
        }
        mask = _1878;
        color = mask + ((vec3(1.0) - (mask * 2.0)) * pow(abs(mask - color), ((mask * param.MASK_STRENGTH) * (param.MaskGamma - 1.0)) + vec3(1.0)));
    }
    color = clamp(color, vec3(0.0), vec3(1.0));
    return color;
}

highp float RoundedRect(highp vec2 uv_1, highp vec2 size, inout highp float radius, highp vec2 blur)
{
    radius *= min(size.x, size.y);
    highp vec2 d = abs(uv_1) - (size - vec2(radius));
    highp float shape = (length(max(d, vec2(0.0))) + min(max(d.x, d.y), 0.0)) - radius;
    highp float param_1 = -blur.x;
    highp float param_2 = blur.y;
    highp float param_3 = shape;
    return fsmoothstep(param_1, param_2, param_3);
}

highp vec2 ReflectionCoords(highp vec2 uv_1, highp float r)
{
    highp vec2 size = vec2(1.0 - r);
    highp vec2 maxs = uv_1 - max(vec2(0.0), (uv_1 - size) * 2.0);
    highp vec2 mins = uv_1 - min(vec2(0.0), (uv_1 + size) * 2.0);
    highp float _689;
    if (uv_1.x >= 0.0)
    {
        _689 = maxs.x;
    }
    else
    {
        _689 = mins.x;
    }
    highp vec2 ref_coord;
    ref_coord.x = _689;
    highp float _702;
    if (uv_1.y >= 0.0)
    {
        _702 = maxs.y;
    }
    else
    {
        _702 = mins.y;
    }
    ref_coord.y = _702;
    return (ref_coord * 0.5) + vec2(0.5);
}

highp float rand(highp vec2 co)
{
    return fract(sin(dot(co, vec2(12.98980045318603515625, 78.233001708984375))) * 43758.546875);
}

void main()
{
    is_rotated = mod(float(global.Rotation), 2.0);
    highp vec2 param_1 = vec2(global.fr_center_x, global.fr_center_y) / vec2(100.0);
    uint param_2 = global.Rotation;
    fr_center = get_rotated_vector(param_1, param_2);
    all_zoom = global.all_zoom / 100.0;
    highp vec2 param_3 = global.OutputSize.xy;
    uint param_4 = global.Rotation;
    OutputRotSize = get_rotated_size(param_3, param_4);
    highp vec2 param_5 = global.OriginalSize.zw;
    uint param_6 = global.Rotation;
    OriginalRotInvSize = get_rotated_size(param_5, param_6);
    int_ar = vec2(global.fr_aspect_y / global.fr_aspect_x, 1.0);
    rot_ar = mix(int_ar, vec2(1.0) / int_ar.yx, vec2(is_rotated));
    int_scale_factor = max((floor(OutputRotSize.y * OriginalRotInvSize.y) + global.fr_i_scaling_fac) - is_rotated, 1.0);
    int_scale = ((OutputRotSize * OriginalRotInvSize.y) * rot_ar) / vec2(int_scale_factor);
    float_scale = vec2((OutputRotSize.x * global.fr_zoom) * all_zoom) / ((OutputRotSize * 100.0) * rot_ar);
    highp vec2 param_7 = vec2(global.h_overscan_x, global.h_overscan_y);
    uint param_8 = global.Rotation;
    overscan = vec2(100.0) / get_rotated_size(param_7, param_8);
    highp vec2 param_9 = vec2(global.h_angle_x, global.h_angle_y);
    uint param_10 = global.Rotation;
    content_position = get_rotated_vector(param_9, param_10) * 2.0;
    highp vec2 param_11 = mix(float_scale, vec2(1.0) / int_scale, vec2(global.fr_i_scaling));
    uint param_12 = global.Rotation;
    fr_scale = get_rotated_size(param_11, param_12);
    r2 = global.h_radius * global.h_radius;
    aspect = vec2(min(1.0, (OutputRotSize.x * fr_scale.x) / (fr_scale.y * OutputRotSize.y)));
    cornersize = global.h_cornersize * min(aspect.x, aspect.y);
    cornersmooth = global.h_cornersmooth / 100.0;
    highp vec2 param_13 = vec2(global.h_x_tilt, global.h_y_tilt);
    uint param_14 = global.Rotation;
    tilt = sin(get_rotated_vector(param_13, param_14)) * global.h_radius;
    bz_curv_rad = clamp(global.h_radius + global.bz_curve_radius, 1.7999999523162841796875, 10.0);
    rz = bz_curv_rad * bz_curv_rad;
    bz_in_curv_rad = clamp(global.h_radius + global.bz_in_curve_radius, 1.7999999523162841796875, 10.0);
    rz_in = bz_in_curv_rad * bz_in_curv_rad;
    highp vec2 param_15 = vec2(global.bz_center_x, global.bz_center_y) / vec2(100.0);
    uint param_16 = global.Rotation;
    bz_center = get_rotated_vector(param_15, param_16);
    shine_size = 1.0 - global.bz_shine_size;
    amb_size = 1.0 - global.bz_ambient_size;
    highp vec2 param_17 = vec2(0.0, 1.0);
    uint param_18 = global.Rotation;
    shine_position = get_rotated_vector(param_17, param_18);
    highp vec2 param_19 = vec2(0.0, -0.0599999986588954925537109375);
    uint param_20 = global.Rotation;
    bz_shadow = get_rotated_vector(param_19, param_20);
    BZ_COLOR = vec3(global.bz_red, global.bz_green, global.bz_blue) / vec3(255.0);
    highp vec2 param_21 = vec2(global.bz_inner_bezel_x, global.bz_inner_bezel_y);
    uint param_22 = global.Rotation;
    INN_BZ = get_rotated_size(param_21, param_22) + vec2(1.0);
    highp vec2 param_23 = vec2(global.bz_middle_bezel_x, global.bz_middle_bezel_y);
    uint param_24 = global.Rotation;
    MID_BZ = get_rotated_size(param_23, param_24) + INN_BZ;
    highp vec2 param_25 = vec2(global.bz_outer_bezel_x, global.bz_outer_bezel_y);
    uint param_26 = global.Rotation;
    OUT_BZ = get_rotated_size(param_25, param_26) + MID_BZ;
    cyl_shape = ((1.0 - global.bz_outer_curve) * global.h_shape) * global.h_curvature;
    mb_aspect = (MID_BZ.y - INN_BZ.y) / (MID_BZ.x - INN_BZ.x);
    border_pos = vec2(global.border_center_x, global.border_center_y);
    mask_size = (global.OutputSize.xy * fr_scale) * (1.0 - (0.5 * global.h_curvature));
    highp vec2 param_27 = uv;
    highp float param_28 = r2;
    highp vec2 param_29 = tilt;
    highp vec2 _1924 = h_warp(param_27, param_28, param_29);
    highp vec2 uvFC = mix(uv, _1924, vec2(global.h_curvature));
    highp vec2 param_30 = uv;
    highp float param_31 = rz_in;
    highp vec2 param_32 = vec2(0.0);
    highp vec2 _1936 = h_warp(param_30, param_31, param_32);
    highp vec2 uvIB = mix(uv, _1936, vec2(global.bz_inner_curve));
    highp vec2 param_33 = bezel_uv;
    highp float param_34 = rz;
    highp vec2 param_35 = vec2(0.0);
    highp vec2 _1950 = h_warp(param_33, param_34, param_35);
    highp vec2 uvMB = mix(bezel_uv, _1950, vec2(global.bz_outer_curve));
    highp vec2 uvOB = bezel_uv;
    uvFC = (uvFC * overscan) - content_position;
    highp vec4 param_36 = vec4(uvMB, uvOB);
    highp vec4 param_37 = vec4(MID_BZ, OUT_BZ);
    highp vec2 param_38 = vec2(global.bz_radius);
    highp vec2 param_39 = vec2(0.0040000001899898052215576171875, -0.0040000001899898052215576171875);
    highp vec2 _1988 = RoundedRectVec(param_36, param_37, param_38, param_39);
    highp vec2 area_out = _1988;
    highp vec2 b_uv = border_uv;
    highp vec4 border = texture(BORDER, b_uv);
    highp vec4 layer2 = texture(LAYER2, b_uv);
    if (global.bz_lights < 0.5)
    {
        highp vec4 _2011 = layer2;
        highp vec3 _2013 = _2011.xyz * global.layer2_dimming;
        layer2.x = _2013.x;
        layer2.y = _2013.y;
        layer2.z = _2013.z;
        highp vec4 _2023 = border;
        highp vec3 _2025 = _2023.xyz * global.border_dimming;
        border.x = _2025.x;
        border.y = _2025.y;
        border.z = _2025.z;
    }
    highp vec4 _2032 = border;
    highp vec3 _2039 = mix(_2032.xyz, layer2.xyz, vec3(layer2.w));
    border.x = _2039.x;
    border.y = _2039.y;
    border.z = _2039.z;
    highp vec3 ambi = texture(ambi_temporal_pass, b_uv).xyz;
    highp vec4 _2052 = border;
    highp vec3 _2060 = _2052.xyz * (ambi + vec3(global.border_weight));
    border.x = _2060.x;
    border.y = _2060.y;
    border.z = _2060.z;
    if (area_out.y < 1.0)
    {
        FragColor = vec4(border.xyz, 1.0);
        return;
    }
    highp vec2 fcTex = (uvFC * 0.5) + vec2(0.5);
    highp vec2 param_40 = fcTex;
    highp float cval = h_corner(param_40) * step(0.0, fract(fcTex.y));
    highp vec2 param_41 = fcTex;
    highp vec2 param_42 = uv;
    highp vec3 content = get_content(param_41, param_42) * vec3(cval);
    highp vec4 param_43 = vec4(uvIB, uvMB);
    highp vec4 param_44 = vec4(INN_BZ, MID_BZ);
    highp vec2 param_45 = vec2(global.bz_radius);
    highp vec2 param_46 = vec2(0.0040000001899898052215576171875, -0.0040000001899898052215576171875);
    highp vec2 _2126 = RoundedRectVec(param_43, param_44, param_45, param_46);
    highp vec2 area_inn = _2126;
    content = mix(content, mix(content, border.xyz, vec3(border.w)), vec3(global.ub_border_top));
    highp float ambient = global.bz_ambient;
    highp float ambient_out = (1.0 * global.bz_ambient) + (0.5 * global.bz_ambient_size);
    highp vec3 shine_content = vec3(0.0);
    highp vec3 ambient_content = vec3(0.0);
    if (global.bz_lights == 1.0)
    {
        highp vec4 param_47 = vec4(uvIB + bz_shadow, uvIB);
        highp vec4 param_48 = INN_BZ.xyxy;
        highp vec2 param_49 = vec2(global.bz_radius);
        highp vec2 param_50 = vec2(-0.00200000009499490261077880859375, -0.0040000001899898052215576171875);
        highp vec2 _2180 = RoundedRectVec(param_47, param_48, param_49, param_50);
        highp vec2 rct = _2180;
        shine_content += vec3(max(0.0, global.bz_shine - (shine_size * length(uvIB + shine_position))) * rct.x);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * rct.y);
    }
    else
    {
        highp vec2 param_51 = uvIB;
        highp vec2 param_52 = INN_BZ;
        highp float param_53 = global.bz_radius;
        highp vec2 param_54 = vec2(-0.0040000001899898052215576171875);
        highp float _2228 = RoundedRect(param_51, param_52, param_53, param_54);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * _2228);
    }
    highp vec3 frame_content = content + ((ambient_content * global.bz_ambient_enable) + (shine_content * global.bz_shine_enable));
    highp vec3 content_emphasis = clamp(((border.xyz * border.w) * global.border_alpha) + frame_content, vec3(0.0), vec3(1.0));
    highp vec3 baoc = mix(frame_content, border.xyz, vec3(global.border_alpha));
    frame_content = mix(baoc, content_emphasis, vec3(global.black_baoc));
    highp float bezel_inner_area = area_inn.x * area_inn.y;
    highp float bezel_outer_area = area_out.x * area_out.y;
    highp vec3 bezels = vec3(0.0);
    highp vec2 param_55 = uvIB;
    highp float param_56 = global.bz_ref_dist;
    highp vec2 uvR = ReflectionCoords(param_55, param_56);
    highp vec3 Blur = vec3(0.0);
    for (int i = 0; float(i) < clamp(global.bz_blur_iter, 5.0, 32.0); i++)
    {
        highp vec2 param_57 = uvR + vec2(float(i));
        highp vec2 param_58 = (uvR + vec2(float(i))) + vec2(0.0062500000931322574615478515625);
        Blur += texture(Source, uvR + ((vec2(rand(param_57), rand(param_58)) - vec2(0.5)) * 0.0199999995529651641845703125)).xyz;
    }
    Blur /= vec3(global.bz_blur_iter);
    Blur = sqrt(Blur);
    highp float param_59 = 0.800000011920928955078125;
    highp float param_60 = 1.0;
    highp float param_61 = abs(uvFC.x);
    highp float param_62 = 0.800000011920928955078125;
    highp float param_63 = 1.0;
    highp float param_64 = abs(uvFC.y);
    Blur *= ((1.0 - (fsmoothstep(param_59, param_60, param_61) * fsmoothstep(param_62, param_63, param_64))) * global.bz_ref_str);
    highp vec2 IB = abs(uvIB);
    IB = vec2(IB.x * mb_aspect, (IB.y - MID_BZ.y) + (mb_aspect * MID_BZ.x));
    highp float param_65 = -global.bz_radius;
    highp float param_66 = global.bz_radius;
    highp float param_67 = IB.y - mix(IB.x, (global.bz_ang * IB.x) + global.bz_pos, cyl_shape);
    highp float corner = fsmoothstep(param_65, param_66, param_67);
    BZ_COLOR *= (ambi + vec3(global.border_weight));
    ambient_out *= (1.0 + (0.0500000007450580596923828125 * dot(ambi, vec3(1.0))));
    if (global.bz_transparent > 0.5)
    {
        BZ_COLOR = border.xyz;
    }
    if (global.bz_lights == 1.0)
    {
        highp vec2 param_68 = uvIB;
        highp vec2 param_69 = uvIB + vec2(1.0);
        highp vec3 bz_color = clamp((BZ_COLOR + vec3(rand(param_68) * 0.012500000186264514923095703125)) - vec3(0.0062500000931322574615478515625), vec3(0.0), vec3(1.0)) + vec3((rand(param_69) * 0.0625) * cos(2.35619449615478515625 * uvIB.x));
        bezels += (((bz_color + Blur) * bezel_inner_area) * (0.25 * (1.0 + corner)));
        bezels += (mix(BZ_COLOR, border.xyz, vec3(global.bz_outer_transparent)) * bezel_outer_area);
    }
    else
    {
        highp vec2 param_70 = uvOB;
        highp vec2 param_71 = MID_BZ;
        highp float param_72 = global.bz_radius;
        highp vec2 param_73 = vec2(0.008000000379979610443115234375, -0.039999999105930328369140625);
        highp float _2510 = RoundedRect(param_70, param_71, param_72, param_73);
        highp vec2 param_74 = uvOB;
        highp vec2 param_75 = MID_BZ;
        highp float param_76 = global.bz_radius;
        highp vec2 param_77 = vec2(0.008000000379979610443115234375, -0.008000000379979610443115234375);
        highp float _2522 = RoundedRect(param_74, param_75, param_76, param_77);
        bezels -= ((BZ_COLOR * _2510) * _2522);
        bezels += (((BZ_COLOR + Blur) * bezel_inner_area) * (ambient_out * (0.5 + (0.25 * (1.0 - corner)))));
        bezels += (mix(BZ_COLOR * mix(ambient_out, 1.0, global.bz_transparent), border.xyz, vec3(global.bz_outer_transparent)) * bezel_outer_area);
    }
    bezels = mix(frame_content, bezels, vec3(area_inn.x));
    bezels = mix(bezels + ((border.xyz * bezel_inner_area) * global.bz_transparent), mix(bezels, border.xyz, vec3(border.w)), vec3(global.ub_border_top));
    FragColor = vec4(bezels, 1.0);
}

