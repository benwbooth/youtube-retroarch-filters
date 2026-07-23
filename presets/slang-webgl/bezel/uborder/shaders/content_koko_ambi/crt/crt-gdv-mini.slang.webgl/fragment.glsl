#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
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
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    highp float brightboost;
    highp float sat;
    highp float scanline;
    highp float beam_min;
    highp float beam_max;
    highp float h_sharp;
    highp float shadowMask;
    highp float masksize;
    highp float mcut;
    highp float maskDark;
    highp float maskLight;
    highp float CGWG;
    highp float csize;
    highp float warpX;
    highp float warpY;
    highp float gamma_out;
    highp float vignette;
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

highp float sw(highp float y, highp float l, highp float v)
{
    highp float scan = mix(params.scanline - 2.0, params.scanline, y);
    highp float tmp = mix(params.beam_min + v, params.beam_max + v, l);
    highp float ex = y * tmp;
    return exp2(((-scan) * ex) * ex);
}

highp vec3 Mask(inout highp vec2 pos, highp vec3 c)
{
    pos = floor(pos / vec2(params.masksize));
    highp vec3 mask = vec3(params.maskDark, params.maskDark, params.maskDark);
    if (params.shadowMask == (-1.0))
    {
        mask = vec3(1.0);
    }
    else
    {
        if (params.shadowMask == 0.0)
        {
            pos.x = fract(pos.x * 0.5);
            highp float mc = 1.0 - params.CGWG;
            if (pos.x < 0.5)
            {
                mask.x = 1.10000002384185791015625;
                mask.y = mc;
                mask.z = 1.10000002384185791015625;
            }
            else
            {
                mask.x = mc;
                mask.y = 1.10000002384185791015625;
                mask.z = mc;
            }
        }
        else
        {
            if (params.shadowMask == 1.0)
            {
                highp float line = params.maskLight;
                highp float odd = 0.0;
                if (fract(pos.x / 6.0) < 0.5)
                {
                    odd = 1.0;
                }
                if (fract((pos.y + odd) / 2.0) < 0.5)
                {
                    line = params.maskDark;
                }
                pos.x = fract(pos.x / 3.0);
                if (pos.x < 0.333000004291534423828125)
                {
                    mask.z = params.maskLight;
                }
                else
                {
                    if (pos.x < 0.66600000858306884765625)
                    {
                        mask.y = params.maskLight;
                    }
                    else
                    {
                        mask.x = params.maskLight;
                    }
                }
                mask *= line;
            }
            else
            {
                if (params.shadowMask == 2.0)
                {
                    pos.x = fract(pos.x / 3.0);
                    if (pos.x < 0.333000004291534423828125)
                    {
                        mask.z = params.maskLight;
                    }
                    else
                    {
                        if (pos.x < 0.66600000858306884765625)
                        {
                            mask.y = params.maskLight;
                        }
                        else
                        {
                            mask.x = params.maskLight;
                        }
                    }
                }
                else
                {
                    if (params.shadowMask == 3.0)
                    {
                        pos.x += (pos.y * 3.0);
                        pos.x = fract(pos.x / 6.0);
                        if (pos.x < 0.333000004291534423828125)
                        {
                            mask.z = params.maskLight;
                        }
                        else
                        {
                            if (pos.x < 0.66600000858306884765625)
                            {
                                mask.y = params.maskLight;
                            }
                            else
                            {
                                mask.x = params.maskLight;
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
                            if (pos.x < 0.333000004291534423828125)
                            {
                                mask.z = params.maskLight;
                            }
                            else
                            {
                                if (pos.x < 0.66600000858306884765625)
                                {
                                    mask.y = params.maskLight;
                                }
                                else
                                {
                                    mask.x = params.maskLight;
                                }
                            }
                        }
                        else
                        {
                            if (params.shadowMask == 5.0)
                            {
                                highp float mx = max(max(c.x, c.y), c.z);
                                highp vec3 maskTmp = vec3(min((1.25 * max(mx - params.mcut, 0.0)) / (1.0 - params.mcut), params.maskDark + ((0.20000000298023223876953125 * (1.0 - params.maskDark)) * mx)));
                                highp float adj = ((0.800000011920928955078125 * params.maskLight) - ((0.5 * ((0.800000011920928955078125 * params.maskLight) - 1.0)) * mx)) + (0.75 * (1.0 - mx));
                                mask = maskTmp;
                                pos.x = fract(pos.x / 2.0);
                                if (pos.x < 0.5)
                                {
                                    mask.x = adj;
                                    mask.z = adj;
                                }
                                else
                                {
                                    mask.y = adj;
                                }
                            }
                            else
                            {
                                if (params.shadowMask == 6.0)
                                {
                                    highp float mx_1 = max(max(c.x, c.y), c.z);
                                    highp vec3 maskTmp_1 = vec3(min((1.33000004291534423828125 * max(mx_1 - params.mcut, 0.0)) / (1.0 - params.mcut), params.maskDark + ((0.2249999940395355224609375 * (1.0 - params.maskDark)) * mx_1)));
                                    highp float adj_1 = ((0.800000011920928955078125 * params.maskLight) - ((0.5 * ((0.800000011920928955078125 * params.maskLight) - 1.0)) * mx_1)) + (0.75 * (1.0 - mx_1));
                                    mask = maskTmp_1;
                                    pos.x = fract(pos.x / 3.0);
                                    if (pos.x < 0.333000004291534423828125)
                                    {
                                        mask.x = adj_1;
                                    }
                                    else
                                    {
                                        if (pos.x < 0.66600000858306884765625)
                                        {
                                            mask.y = adj_1;
                                        }
                                        else
                                        {
                                            mask.z = adj_1;
                                        }
                                    }
                                }
                                else
                                {
                                    if (params.shadowMask == 7.0)
                                    {
                                        highp float mc_1 = 1.0 - params.CGWG;
                                        highp float mx_2 = max(max(c.x, c.y), c.z);
                                        highp float maskTmp_2 = min((1.60000002384185791015625 * max(mx_2 - params.mcut, 0.0)) / (1.0 - params.mcut), mc_1);
                                        mask = vec3(maskTmp_2);
                                        pos.x = fract(pos.x / 2.0);
                                        if (pos.x < 0.5)
                                        {
                                            mask = vec3(1.0 + (0.60000002384185791015625 * (1.0 - mx_2)));
                                        }
                                    }
                                    else
                                    {
                                        if (params.shadowMask == 8.0)
                                        {
                                            highp float line_1 = params.maskLight;
                                            highp float odd_1 = 0.0;
                                            if (fract(pos.x / 4.0) < 0.5)
                                            {
                                                odd_1 = 1.0;
                                            }
                                            if (fract((pos.y + odd_1) / 2.0) < 0.5)
                                            {
                                                line_1 = params.maskDark;
                                            }
                                            pos.x = fract(pos.x / 2.0);
                                            if (pos.x < 0.5)
                                            {
                                                mask.x = params.maskLight;
                                                mask.z = params.maskLight;
                                            }
                                            else
                                            {
                                                mask.y = params.maskLight;
                                            }
                                            mask *= line_1;
                                        }
                                        else
                                        {
                                            if (params.shadowMask == 9.0)
                                            {
                                                highp vec3 Mask_1 = vec3(params.maskDark);
                                                highp float bright = params.maskLight;
                                                highp float left = 0.0;
                                                if (fract(pos.x / 6.0) < 0.5)
                                                {
                                                    left = 1.0;
                                                }
                                                highp float m = fract(pos.x / 3.0);
                                                if (m < 0.33329999446868896484375)
                                                {
                                                    Mask_1.z = 0.89999997615814208984375;
                                                }
                                                else
                                                {
                                                    if (m < 0.6665999889373779296875)
                                                    {
                                                        Mask_1.y = 0.89999997615814208984375;
                                                    }
                                                    else
                                                    {
                                                        Mask_1.x = 0.89999997615814208984375;
                                                    }
                                                }
                                                bool _1370 = (mod(pos.y, 2.0) == 1.0) && (left == 1.0);
                                                bool _1381;
                                                if (!_1370)
                                                {
                                                    _1381 = (mod(pos.y, 2.0) == 0.0) && (left == 0.0);
                                                }
                                                else
                                                {
                                                    _1381 = _1370;
                                                }
                                                if (_1381)
                                                {
                                                    Mask_1 *= bright;
                                                }
                                                return Mask_1;
                                            }
                                            else
                                            {
                                                if (params.shadowMask == 10.0)
                                                {
                                                    highp vec3 Mask_2 = vec3(params.maskDark);
                                                    highp float line_2 = params.maskLight;
                                                    highp float odd_2 = 0.0;
                                                    if (fract(pos.x / 6.0) < 0.5)
                                                    {
                                                        odd_2 = 1.0;
                                                    }
                                                    if (fract((pos.y + odd_2) / 2.0) < 0.5)
                                                    {
                                                        line_2 = 1.0;
                                                    }
                                                    highp float m_1 = fract(pos.x / 3.0);
                                                    highp float y = fract(pos.y / 2.0);
                                                    if (m_1 > 0.33329999446868896484375)
                                                    {
                                                        Mask_2.x = 1.0;
                                                        Mask_2.z = 1.0;
                                                    }
                                                    else
                                                    {
                                                        if (m_1 > 0.6665999889373779296875)
                                                        {
                                                            Mask_2.y = 1.0;
                                                        }
                                                        else
                                                        {
                                                            Mask_2 = vec3(params.mcut);
                                                        }
                                                    }
                                                    if (m_1 > 0.333000004291534423828125)
                                                    {
                                                        Mask_2 *= line_2;
                                                    }
                                                    return Mask_2;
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
    return mask;
}

highp vec3 get_content(highp vec2 vTex, highp vec2 uv_1)
{
    highp vec2 param = vTex;
    highp vec2 _1491 = Warp(param);
    highp vec2 pos = _1491;
    highp vec2 OGL2Pos = pos * params.SourceSize.xy;
    highp vec2 fp = fract(OGL2Pos);
    highp vec2 ps = params.SourceSize.zw;
    highp vec2 dx = vec2(ps.x, 0.0);
    highp vec2 dy = vec2(0.0, ps.y);
    highp vec2 pC4 = (floor(OGL2Pos) * ps) + (ps * 0.5);
    highp float f = fp.y;
    if (params.SourceSize.y > 400.0)
    {
        f = 1.0;
    }
    highp vec3 ul = texture(Source, pC4).xyz;
    highp vec3 ur = texture(Source, pC4 - dx).xyz;
    highp vec3 dl = texture(Source, pC4 + dy).xyz;
    highp vec3 dr = texture(Source, pC4 + vec2(-ps.x, ps.y)).xyz;
    highp float lx = fp.x;
    lx = pow(lx, params.h_sharp);
    highp float rx = 1.0 - fp.x;
    rx = pow(rx, params.h_sharp);
    highp vec3 color1 = ((ur * rx) + (ul * lx)) / vec3(lx + rx);
    highp vec3 color2 = ((dr * rx) + (dl * lx)) / vec3(lx + rx);
    color1 *= color1;
    color2 *= color2;
    highp float lum = dot(color1, vec3(0.300000011920928955078125, 0.60000002384185791015625, 0.100000001490116119384765625));
    highp float lum2 = dot(color2, vec3(0.300000011920928955078125, 0.60000002384185791015625, 0.100000001490116119384765625));
    highp float v = 0.0;
    if (params.vignette > 0.0)
    {
        v = vTex.x - 0.5;
        v *= v;
    }
    highp float param_1 = f;
    highp float param_2 = lum;
    highp float param_3 = v;
    highp float param_4 = 1.0 - f;
    highp float param_5 = lum2;
    highp float param_6 = v;
    highp vec3 color = (color1 * sw(param_1, param_2, param_3)) + (color2 * sw(param_4, param_5, param_6));
    highp vec2 param_7 = mix(vTex, uv_1, vec2(global.h_curvature)) * mask_size;
    highp vec3 param_8 = color;
    highp vec3 _1667 = Mask(param_7, param_8);
    color *= _1667;
    color = pow(color, vec3(params.gamma_out));
    highp float s = dot(vec3(0.300000011920928955078125, 0.60000002384185791015625, 0.100000001490116119384765625), color);
    color *= mix(1.0, params.brightboost, lum);
    color = mix(vec3(s), color, vec3(params.sat));
    return color;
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
    highp float _682;
    if (uv_1.x >= 0.0)
    {
        _682 = maxs.x;
    }
    else
    {
        _682 = mins.x;
    }
    highp vec2 ref_coord;
    ref_coord.x = _682;
    highp float _695;
    if (uv_1.y >= 0.0)
    {
        _695 = maxs.y;
    }
    else
    {
        _695 = mins.y;
    }
    ref_coord.y = _695;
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
    highp vec2 param_2 = params.OutputSize.xy;
    uint param_3 = global.Rotation;
    OutputRotSize = get_rotated_size(param_2, param_3);
    highp vec2 param_4 = params.OriginalSize.zw;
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
    mask_size = (params.OutputSize.xy * fr_scale) * (1.0 - (0.5 * global.h_curvature));
    highp vec2 param_26 = uv;
    highp float param_27 = r2;
    highp vec2 param_28 = tilt;
    highp vec2 _1703 = h_warp(param_26, param_27, param_28);
    highp vec2 uvFC = mix(uv, _1703, vec2(global.h_curvature));
    highp vec2 param_29 = uv;
    highp float param_30 = rz_in;
    highp vec2 param_31 = vec2(0.0);
    highp vec2 _1715 = h_warp(param_29, param_30, param_31);
    highp vec2 uvIB = mix(uv, _1715, vec2(global.bz_inner_curve));
    highp vec2 param_32 = bezel_uv;
    highp float param_33 = rz;
    highp vec2 param_34 = vec2(0.0);
    highp vec2 _1729 = h_warp(param_32, param_33, param_34);
    highp vec2 uvMB = mix(bezel_uv, _1729, vec2(global.bz_outer_curve));
    highp vec2 uvOB = bezel_uv;
    uvFC = (uvFC * overscan) - content_position;
    highp vec4 param_35 = vec4(uvMB, uvOB);
    highp vec4 param_36 = vec4(MID_BZ, OUT_BZ);
    highp vec2 param_37 = vec2(global.bz_radius);
    highp vec2 param_38 = vec2(0.0040000001899898052215576171875, -0.0040000001899898052215576171875);
    highp vec2 _1767 = RoundedRectVec(param_35, param_36, param_37, param_38);
    highp vec2 area_out = _1767;
    highp vec2 b_uv = border_uv;
    highp vec4 border = texture(BORDER, b_uv);
    highp vec4 layer2 = texture(LAYER2, b_uv);
    if (global.bz_lights < 0.5)
    {
        highp vec4 _1790 = layer2;
        highp vec3 _1792 = _1790.xyz * global.layer2_dimming;
        layer2.x = _1792.x;
        layer2.y = _1792.y;
        layer2.z = _1792.z;
        highp vec4 _1802 = border;
        highp vec3 _1804 = _1802.xyz * global.border_dimming;
        border.x = _1804.x;
        border.y = _1804.y;
        border.z = _1804.z;
    }
    highp vec4 _1811 = border;
    highp vec3 _1819 = mix(_1811.xyz, layer2.xyz, vec3(layer2.w));
    border.x = _1819.x;
    border.y = _1819.y;
    border.z = _1819.z;
    highp vec3 ambi = texture(ambi_temporal_pass, b_uv).xyz;
    highp vec4 _1832 = border;
    highp vec3 _1840 = _1832.xyz * (ambi + vec3(global.border_weight));
    border.x = _1840.x;
    border.y = _1840.y;
    border.z = _1840.z;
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
    highp vec2 _1906 = RoundedRectVec(param_42, param_43, param_44, param_45);
    highp vec2 area_inn = _1906;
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
        highp vec2 _1961 = RoundedRectVec(param_46, param_47, param_48, param_49);
        highp vec2 rct = _1961;
        shine_content += vec3(max(0.0, global.bz_shine - (shine_size * length(uvIB + shine_position))) * rct.x);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * rct.y);
    }
    else
    {
        highp vec2 param_50 = uvIB;
        highp vec2 param_51 = INN_BZ;
        highp float param_52 = global.bz_radius;
        highp vec2 param_53 = vec2(-0.0040000001899898052215576171875);
        highp float _2009 = RoundedRect(param_50, param_51, param_52, param_53);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * _2009);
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
        highp float _2292 = RoundedRect(param_69, param_70, param_71, param_72);
        highp vec2 param_73 = uvOB;
        highp vec2 param_74 = MID_BZ;
        highp float param_75 = global.bz_radius;
        highp vec2 param_76 = vec2(0.008000000379979610443115234375, -0.008000000379979610443115234375);
        highp float _2304 = RoundedRect(param_73, param_74, param_75, param_76);
        bezels -= ((BZ_COLOR * _2292) * _2304);
        bezels += (((BZ_COLOR + Blur) * bezel_inner_area) * (ambient_out * (0.5 + (0.25 * (1.0 - corner)))));
        bezels += (mix(BZ_COLOR * mix(ambient_out, 1.0, global.bz_transparent), border.xyz, vec3(global.bz_outer_transparent)) * bezel_outer_area);
    }
    bezels = mix(frame_content, bezels, vec3(area_inn.x));
    bezels = mix(bezels + ((border.xyz * bezel_inner_area) * global.bz_transparent), mix(bezels, border.xyz, vec3(border.w)), vec3(global.ub_border_top));
    FragColor = vec4(bezels, 1.0);
}

