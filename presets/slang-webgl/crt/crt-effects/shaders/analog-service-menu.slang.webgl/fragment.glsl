#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float scurveStrengthY;
    highp float inflectionY;
    highp float pinPhaseStrengthX;
    highp float pinPhaseStrengthY;
    highp float pinCushionStrengthX;
    highp float pinCushionStrengthY;
    highp float vAngleStrengthX;
    highp float vAngleStrengthY;
    highp float vCenter;
    highp float hCenter;
    highp float hSize;
    highp float vSize;
    highp float scurveStrengthX;
    highp float inflectionX;
    highp float dummy1;
    highp float dummy2;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp vec2 vAngleStrength;
highp vec2 pinPhaseStrength;
highp vec2 pinCushionStrength;
highp float aa_level;
highp float aa_filter;
bool aa_temporal;
highp float aa_pixel_diameter;
highp float aa_lanczos_lobes;
highp float aa_gauss_support;
highp float aa_tent_support;
highp vec2 aa_xy_axis_importance;
highp float aa_cubic_c;
highp float aa_gauss_sigma;
highp float ntsc_gamma;
highp float pal_gamma;
highp float crt_reference_gamma_high;
highp float crt_reference_gamma_low;
highp float lcd_reference_gamma;
highp float crt_office_gamma;
highp float lcd_office_gamma;
bool assume_opaque_alpha;
bool linearize_input;
bool gamma_encode_output;
bool gamma_aware_bilinear;
highp float aa_box_support;
highp float aa_cubic_support;

highp vec2 applyPinPhase(inout highp vec2 uv, highp vec2 strength)
{
    highp float directionY = sign(strength.y);
    highp float directionX = sign(strength.x);
    highp float y = uv.y;
    highp float x = uv.x;
    highp float _381;
    if (directionY > 0.0)
    {
        _381 = y;
    }
    else
    {
        _381 = 1.0 - y;
    }
    highp float distanceFromPivotY = _381;
    highp float _392;
    if (directionX > 0.0)
    {
        _392 = x;
    }
    else
    {
        _392 = 1.0 - x;
    }
    highp float distanceFromPivotX = _392;
    uv.x += (((uv.x - 0.5) * abs(strength.y)) * distanceFromPivotY);
    uv.y += (((uv.y - 0.5) * abs(strength.x)) * distanceFromPivotX);
    return uv;
}

highp vec2 pincushionWarp(inout highp vec2 uv, highp vec2 strength)
{
    highp float x = uv.x;
    highp float y = uv.y;
    highp float yc = (y * 2.0) - 1.0;
    highp float xc = (x * 2.0) - 1.0;
    highp float warpY = 1.0 - (yc * yc);
    highp float warpX = 1.0 - (xc * xc);
    uv.x += (((uv.x - 0.5) * warpY) * strength.y);
    uv.y += (((uv.y - 0.5) * warpX) * strength.x);
    return uv;
}

highp vec2 applyVAngle(inout highp vec2 uv, highp vec2 strength)
{
    highp float offsetY = uv.y - 0.5;
    highp float offsetX = uv.x - 0.5;
    uv.y += (offsetX * strength.x);
    uv.x += (offsetY * strength.y);
    return uv;
}

highp float sCorrection(inout highp float y, highp float strength, highp float inflection)
{
    y = clamp(y, 0.0, 1.0);
    if (inflection != 0.5)
    {
        if (y < inflection)
        {
            y = (0.5 * y) / inflection;
        }
        else
        {
            y = 0.5 + ((0.5 * (y - inflection)) / (1.0 - inflection));
        }
    }
    highp float t = y;
    highp float smoothie = (t * t) * (3.0 - (2.0 * t));
    highp float curved = mix(t, smoothie, strength);
    if (inflection != 0.5)
    {
        if (curved < 0.5)
        {
            curved = (inflection * curved) / 0.5;
        }
        else
        {
            curved = inflection + (((1.0 - inflection) * (curved - 0.5)) / 0.5);
        }
    }
    return curved;
}

highp mat2 mul_scale(highp vec2 scale, highp mat2 matrix)
{
    highp vec4 temp_matrix = vec4(matrix[0].x, matrix[0].y, matrix[1].x, matrix[1].y) * scale.xxyy;
    return mat2(vec2(temp_matrix.x, temp_matrix.y), vec2(temp_matrix.z, temp_matrix.w));
}

highp float get_pass_input_gamma()
{
    return 1.0;
}

highp vec4 decode_input(highp vec4 color)
{
    if (linearize_input)
    {
        if (assume_opaque_alpha)
        {
            return vec4(pow(color.xyz, vec3(get_pass_input_gamma())), 1.0);
        }
        else
        {
            return vec4(pow(color.xyz, vec3(get_pass_input_gamma())), color.w);
        }
    }
    else
    {
        return color;
    }
}

highp vec4 tex2D_linearize(highp sampler2D tex, highp vec2 tex_coords)
{
    highp vec4 param = texture(tex, tex_coords);
    return decode_input(param);
}

highp vec2 get_aa_subpixel_r_offset()
{
    return vec2(0.0);
}

highp vec3 tex2Daa_subpixel_weights_only(highp sampler2D tex, highp vec2 tex_uv, highp mat2 pixel_to_tex_uv)
{
    highp vec2 aa_r_offset = get_aa_subpixel_r_offset();
    highp vec2 aa_r_offset_uv_offset = aa_r_offset * pixel_to_tex_uv;
    highp vec2 param = tex_uv;
    highp float color_g = tex2D_linearize(tex, param).y;
    highp vec2 param_1 = tex_uv + aa_r_offset_uv_offset;
    highp float color_r = tex2D_linearize(tex, param_1).x;
    highp vec2 param_2 = tex_uv - aa_r_offset_uv_offset;
    highp float color_b = tex2D_linearize(tex, param_2).z;
    return vec3(color_r, color_g, color_b);
}

void assign_aa_cubic_constants()
{
}

highp vec4 get_subpixel_support_diam_and_final_axis_importance()
{
    highp float _557;
    if (aa_filter < 1.5)
    {
        _557 = aa_box_support;
    }
    else
    {
        highp float _565;
        if (aa_filter < 3.5)
        {
            _565 = aa_tent_support;
        }
        else
        {
            highp float _572;
            if (aa_filter < 5.5)
            {
                _572 = aa_gauss_support;
            }
            else
            {
                highp float _580;
                if (aa_filter < 7.5)
                {
                    _580 = aa_cubic_support;
                }
                else
                {
                    _580 = (aa_filter < 9.5) ? aa_lanczos_lobes : aa_box_support;
                }
                _572 = _580;
            }
            _565 = _572;
        }
        _557 = _565;
    }
    highp float base_support_radius = _557;
    highp vec2 subpixel_support_radius_raw = vec2(base_support_radius) + abs(get_aa_subpixel_r_offset());
    if (aa_filter < 1.5)
    {
        highp vec2 subpixel_support_diam = subpixel_support_radius_raw * 2.0;
        highp vec2 final_axis_importance = vec2(1.0);
        return vec4(subpixel_support_diam, final_axis_importance);
    }
    else
    {
        highp vec2 subpixel_support_radius = max(vec2(aa_box_support), subpixel_support_radius_raw * aa_xy_axis_importance);
        highp vec2 final_axis_importance_1 = (aa_xy_axis_importance * subpixel_support_radius_raw) / subpixel_support_radius;
        highp vec2 subpixel_support_diam_1 = subpixel_support_radius * 2.0;
        return vec4(subpixel_support_diam_1, final_axis_importance_1);
    }
}

highp float eval_separable_box_filter(highp vec2 offset)
{
    return float(all(bvec2(abs(offset.x) <= aa_box_support, abs(offset.y) <= aa_box_support)));
}

highp float eval_box_filter(highp float dist)
{
    return float(abs(dist) <= aa_box_support);
}

highp float eval_tent_filter(highp float dist)
{
    return clamp((aa_tent_support - dist) / aa_tent_support, 0.0, 1.0);
}

highp float eval_gaussian_filter(highp float dist)
{
    return exp((-(dist * dist)) / ((2.0 * aa_gauss_sigma) * aa_gauss_sigma));
}

highp float eval_cubic_filter(highp float dist)
{
    highp float aa_cubic_b = 1.0 - (2.0 * aa_cubic_c);
    highp float cubic_branch1_x3_coeff = (12.0 - (9.0 * aa_cubic_b)) - (6.0 * aa_cubic_c);
    highp float cubic_branch1_x2_coeff = ((-18.0) + (12.0 * aa_cubic_b)) + (6.0 * aa_cubic_c);
    highp float cubic_branch1_x0_coeff = 6.0 - (2.0 * aa_cubic_b);
    highp float cubic_branch2_x3_coeff = (-aa_cubic_b) - (6.0 * aa_cubic_c);
    highp float cubic_branch2_x2_coeff = (6.0 * aa_cubic_b) + (30.0 * aa_cubic_c);
    highp float cubic_branch2_x1_coeff = ((-12.0) * aa_cubic_b) - (48.0 * aa_cubic_c);
    highp float cubic_branch2_x0_coeff = (8.0 * aa_cubic_b) + (24.0 * aa_cubic_c);
    highp float abs_dist = abs(dist);
    highp float _744;
    if (abs_dist < 1.0)
    {
        _744 = ((((cubic_branch1_x3_coeff * abs_dist) + cubic_branch1_x2_coeff) * abs_dist) * abs_dist) + cubic_branch1_x0_coeff;
    }
    else
    {
        highp float _761;
        if (abs_dist < 2.0)
        {
            _761 = (((((cubic_branch2_x3_coeff * abs_dist) + cubic_branch2_x2_coeff) * abs_dist) + cubic_branch2_x1_coeff) * abs_dist) + cubic_branch2_x0_coeff;
        }
        else
        {
            _761 = 0.0;
        }
        _744 = _761;
    }
    return _744 / 6.0;
}

highp vec2 eval_sinc_filter(highp vec2 offset)
{
    highp vec2 pi_offset = offset * 3.1415927410125732421875;
    return sin(pi_offset) / pi_offset;
}

highp float eval_separable_lanczos_sinc_filter(highp vec2 offset_unsafe)
{
    highp vec2 offset = max(abs(offset_unsafe), vec2(1.52587890625e-05));
    highp vec2 param = offset;
    highp vec2 param_1 = offset / vec2(aa_lanczos_lobes);
    highp vec2 xy_weights = eval_sinc_filter(param) * eval_sinc_filter(param_1);
    return xy_weights.x * xy_weights.y;
}

highp float eval_jinc_filter_unorm(highp float x)
{
    highp float point3845_x = 0.384485661983489990234375 * x;
    highp float exp_term = exp(-(point3845_x * point3845_x));
    highp float point8154_plus_x = 0.81536233425140380859375 + x;
    highp float cos_term = cos(point8154_plus_x);
    return (((0.02647273242473602294921875 * min(x, 6.831349849700927734375)) + (0.6808235645294189453125 * exp_term)) + ((((-0.05972559750080108642578125) * min(7.41043186187744140625, x)) * cos_term) / ((point8154_plus_x + (0.06460745632648468017578125 * (x * x))) + (cos(x) * max(exp_term, cos(x) + cos_term))))) - 0.18083749711513519287109375;
}

highp float eval_jinc_filter(highp float dist)
{
    highp float param = 3.1415927410125732421875 * dist;
    return eval_jinc_filter_unorm(param);
}

highp float eval_lanczos_jinc_filter(highp float dist)
{
    highp float param = dist;
    highp float param_1 = dist / aa_lanczos_lobes;
    return eval_jinc_filter(param) * eval_jinc_filter(param_1);
}

highp vec3 eval_unorm_rgb_weights(highp vec2 offset, highp vec2 final_axis_importance)
{
    highp vec2 offset_g = offset * final_axis_importance;
    highp vec2 aa_r_offset = get_aa_subpixel_r_offset();
    highp vec2 offset_r = offset_g - (aa_r_offset * final_axis_importance);
    highp vec2 offset_b = offset_g + (aa_r_offset * final_axis_importance);
    if (aa_filter < 0.5)
    {
        highp vec2 param = offset_r;
        highp vec2 param_1 = offset_g;
        highp vec2 param_2 = offset_b;
        return vec3(eval_separable_box_filter(param), eval_separable_box_filter(param_1), eval_separable_box_filter(param_2));
    }
    else
    {
        if (aa_filter < 1.5)
        {
            highp float param_3 = length(offset_r);
            highp float param_4 = length(offset_g);
            highp float param_5 = length(offset_b);
            return vec3(eval_box_filter(param_3), eval_box_filter(param_4), eval_box_filter(param_5));
        }
        else
        {
            if (aa_filter < 2.5)
            {
                highp float param_6 = offset_r.x;
                highp float param_7 = offset_r.y;
                highp float param_8 = offset_g.x;
                highp float param_9 = offset_g.y;
                highp float param_10 = offset_b.x;
                highp float param_11 = offset_b.y;
                return vec3(eval_tent_filter(param_6) * eval_tent_filter(param_7), eval_tent_filter(param_8) * eval_tent_filter(param_9), eval_tent_filter(param_10) * eval_tent_filter(param_11));
            }
            else
            {
                if (aa_filter < 3.5)
                {
                    highp float param_12 = length(offset_r);
                    highp float param_13 = length(offset_g);
                    highp float param_14 = length(offset_b);
                    return vec3(eval_tent_filter(param_12), eval_tent_filter(param_13), eval_tent_filter(param_14));
                }
                else
                {
                    if (aa_filter < 4.5)
                    {
                        highp float param_15 = offset_r.x;
                        highp float param_16 = offset_r.y;
                        highp float param_17 = offset_g.x;
                        highp float param_18 = offset_g.y;
                        highp float param_19 = offset_b.x;
                        highp float param_20 = offset_b.y;
                        return vec3(eval_gaussian_filter(param_15) * eval_gaussian_filter(param_16), eval_gaussian_filter(param_17) * eval_gaussian_filter(param_18), eval_gaussian_filter(param_19) * eval_gaussian_filter(param_20));
                    }
                    else
                    {
                        if (aa_filter < 5.5)
                        {
                            highp float param_21 = length(offset_r);
                            highp float param_22 = length(offset_g);
                            highp float param_23 = length(offset_b);
                            return vec3(eval_gaussian_filter(param_21), eval_gaussian_filter(param_22), eval_gaussian_filter(param_23));
                        }
                        else
                        {
                            if (aa_filter < 6.5)
                            {
                                highp float param_24 = offset_r.x;
                                highp float param_25 = offset_r.y;
                                highp float param_26 = offset_g.x;
                                highp float param_27 = offset_g.y;
                                highp float param_28 = offset_b.x;
                                highp float param_29 = offset_b.y;
                                return vec3(eval_cubic_filter(param_24) * eval_cubic_filter(param_25), eval_cubic_filter(param_26) * eval_cubic_filter(param_27), eval_cubic_filter(param_28) * eval_cubic_filter(param_29));
                            }
                            else
                            {
                                if (aa_filter < 7.5)
                                {
                                    highp float param_30 = length(offset_r);
                                    highp float param_31 = length(offset_g);
                                    highp float param_32 = length(offset_b);
                                    return vec3(eval_cubic_filter(param_30), eval_cubic_filter(param_31), eval_cubic_filter(param_32));
                                }
                                else
                                {
                                    if (aa_filter < 8.5)
                                    {
                                        highp vec2 param_33 = offset_r;
                                        highp vec2 param_34 = offset_g;
                                        highp vec2 param_35 = offset_b;
                                        return vec3(eval_separable_lanczos_sinc_filter(param_33), eval_separable_lanczos_sinc_filter(param_34), eval_separable_lanczos_sinc_filter(param_35));
                                    }
                                    else
                                    {
                                        if (aa_filter < 9.5)
                                        {
                                            highp float param_36 = length(offset_r);
                                            highp float param_37 = length(offset_g);
                                            highp float param_38 = length(offset_b);
                                            return vec3(eval_lanczos_jinc_filter(param_36), eval_lanczos_jinc_filter(param_37), eval_lanczos_jinc_filter(param_38));
                                        }
                                        else
                                        {
                                            highp vec2 param_39 = offset_r;
                                            highp vec2 param_40 = offset_g;
                                            highp vec2 param_41 = offset_b;
                                            return vec3(eval_separable_box_filter(param_39), eval_separable_box_filter(param_40), eval_separable_box_filter(param_41));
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

highp vec2 get_frame_sign(highp float frame)
{
    if (aa_temporal)
    {
        highp float frame_odd = float(mod(frame, 2.0) > 0.5);
        highp vec2 aa_r_offset = get_aa_subpixel_r_offset();
        highp vec2 mirror = -vec2(float(abs(aa_r_offset.x) < 1.52587890625e-05), float(abs(aa_r_offset.y) < 1.52587890625e-05));
        return mirror;
    }
    else
    {
        return vec2(1.0);
    }
}

highp vec4 tex2Daa_tiled_linearize(highp sampler2D samp, highp vec2 s)
{
    highp vec2 param = s;
    return tex2D_linearize(samp, param);
}

highp vec3 tex2Daa4x(highp sampler2D tex, highp vec2 tex_uv, highp mat2 pixel_to_tex_uv, highp float frame)
{
    highp float grid_size = 4.0;
    assign_aa_cubic_constants();
    highp vec4 ssd_fai = get_subpixel_support_diam_and_final_axis_importance();
    highp vec2 subpixel_support_diameter = ssd_fai.xy;
    highp vec2 final_axis_importance = ssd_fai.zw;
    highp vec2 xy_step = (vec2(1.0) / vec2(grid_size)) * subpixel_support_diameter;
    highp vec2 xy_start_offset = vec2(0.5 - (grid_size * 0.5), 0.5 - (grid_size * 0.5)) * xy_step;
    highp vec2 xy_offset0 = xy_start_offset + (vec2(2.0, 0.0) * xy_step);
    highp vec2 xy_offset1 = xy_start_offset + (vec2(0.0, 1.0) * xy_step);
    highp vec2 param = xy_offset0;
    highp vec2 param_1 = final_axis_importance;
    highp vec3 w0 = eval_unorm_rgb_weights(param, param_1);
    highp vec2 param_2 = xy_offset1;
    highp vec2 param_3 = final_axis_importance;
    highp vec3 w1 = eval_unorm_rgb_weights(param_2, param_3);
    highp vec3 w2 = w1.zyx;
    highp vec3 w3 = w0.zyx;
    highp vec3 half_sum = w0 + w1;
    highp vec3 w_sum = half_sum + half_sum.zyx;
    highp vec3 w_sum_inv = vec3(1.0) / w_sum;
    highp mat2 _1290 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_1290[0], _1290[1]);
    highp float param_4 = frame;
    highp vec2 frame_sign = get_frame_sign(param_4);
    highp vec2 uv_offset0 = (xy_offset0 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset1 = (xy_offset1 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 param_5 = tex_uv + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_5).xyz;
    highp vec2 param_6 = tex_uv + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_6).xyz;
    highp vec2 param_7 = tex_uv - uv_offset1;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_7).xyz;
    highp vec2 param_8 = tex_uv - uv_offset0;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_8).xyz;
    return w_sum_inv * ((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3));
}

highp vec3 tex2Daa5x(highp sampler2D tex, highp vec2 tex_uv, highp mat2 pixel_to_tex_uv, highp float frame)
{
    highp float grid_size = 5.0;
    assign_aa_cubic_constants();
    highp vec4 ssd_fai = get_subpixel_support_diam_and_final_axis_importance();
    highp vec2 subpixel_support_diameter = ssd_fai.xy;
    highp vec2 final_axis_importance = ssd_fai.zw;
    highp vec2 xy_step = (vec2(1.0) / vec2(grid_size)) * subpixel_support_diameter;
    highp vec2 xy_start_offset = vec2(0.5 - (grid_size * 0.5)) * xy_step;
    highp vec2 xy_offset0 = xy_start_offset + (vec2(1.0, 0.0) * xy_step);
    highp vec2 xy_offset1 = xy_start_offset + (vec2(4.0, 1.0) * xy_step);
    highp vec2 xy_offset2 = xy_start_offset + (vec2(2.0) * xy_step);
    highp vec2 param = xy_offset0;
    highp vec2 param_1 = final_axis_importance;
    highp vec3 w0 = eval_unorm_rgb_weights(param, param_1);
    highp vec2 param_2 = xy_offset1;
    highp vec2 param_3 = final_axis_importance;
    highp vec3 w1 = eval_unorm_rgb_weights(param_2, param_3);
    highp vec2 param_4 = xy_offset2;
    highp vec2 param_5 = final_axis_importance;
    highp vec3 w2 = eval_unorm_rgb_weights(param_4, param_5);
    highp vec3 w3 = w1.zyx;
    highp vec3 w4 = w0.zyx;
    highp vec3 w_sum_inv = vec3(1.0) / ((((w0 + w1) + w2) + w3) + w4);
    highp mat2 _1436 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_1436[0], _1436[1]);
    highp float param_6 = frame;
    highp vec2 frame_sign = get_frame_sign(param_6);
    highp vec2 uv_offset0 = (xy_offset0 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset1 = (xy_offset1 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 param_7 = tex_uv + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_7).xyz;
    highp vec2 param_8 = tex_uv + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_8).xyz;
    highp vec2 param_9 = tex_uv;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_9).xyz;
    highp vec2 param_10 = tex_uv - uv_offset1;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_10).xyz;
    highp vec2 param_11 = tex_uv - uv_offset0;
    highp vec3 sample4 = tex2Daa_tiled_linearize(tex, param_11).xyz;
    return w_sum_inv * (((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3)) + (w4 * sample4));
}

highp vec3 tex2Daa6x(highp sampler2D tex, highp vec2 tex_uv, highp mat2 pixel_to_tex_uv, highp float frame)
{
    highp float grid_size = 6.0;
    assign_aa_cubic_constants();
    highp vec4 ssd_fai = get_subpixel_support_diam_and_final_axis_importance();
    highp vec2 subpixel_support_diameter = ssd_fai.xy;
    highp vec2 final_axis_importance = ssd_fai.zw;
    highp vec2 xy_step = (vec2(1.0) / vec2(grid_size)) * subpixel_support_diameter;
    highp vec2 xy_start_offset = vec2(0.5 - (grid_size * 0.5)) * xy_step;
    highp vec2 xy_offset0 = xy_start_offset + (vec2(4.0, 0.0) * xy_step);
    highp vec2 xy_offset1 = xy_start_offset + (vec2(2.0, 1.0) * xy_step);
    highp vec2 xy_offset2 = xy_start_offset + (vec2(0.0, 2.0) * xy_step);
    highp vec2 param = xy_offset0;
    highp vec2 param_1 = final_axis_importance;
    highp vec3 w0 = eval_unorm_rgb_weights(param, param_1);
    highp vec2 param_2 = xy_offset1;
    highp vec2 param_3 = final_axis_importance;
    highp vec3 w1 = eval_unorm_rgb_weights(param_2, param_3);
    highp vec2 param_4 = xy_offset2;
    highp vec2 param_5 = final_axis_importance;
    highp vec3 w2 = eval_unorm_rgb_weights(param_4, param_5);
    highp vec3 w3 = w2.zyx;
    highp vec3 w4 = w1.zyx;
    highp vec3 w5 = w0.zyx;
    highp vec3 half_sum = (w0 + w1) + w2;
    highp vec3 w_sum = half_sum + half_sum.zyx;
    highp vec3 w_sum_inv = vec3(1.0) / w_sum;
    highp mat2 _1597 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_1597[0], _1597[1]);
    highp float param_6 = frame;
    highp vec2 frame_sign = get_frame_sign(param_6);
    highp vec2 uv_offset0 = (xy_offset0 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset1 = (xy_offset1 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset2 = (xy_offset2 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 param_7 = tex_uv + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_7).xyz;
    highp vec2 param_8 = tex_uv + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_8).xyz;
    highp vec2 param_9 = tex_uv + uv_offset2;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_9).xyz;
    highp vec2 param_10 = tex_uv - uv_offset2;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_10).xyz;
    highp vec2 param_11 = tex_uv - uv_offset1;
    highp vec3 sample4 = tex2Daa_tiled_linearize(tex, param_11).xyz;
    highp vec2 param_12 = tex_uv - uv_offset0;
    highp vec3 sample5 = tex2Daa_tiled_linearize(tex, param_12).xyz;
    return w_sum_inv * ((((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3)) + (w4 * sample4)) + (w5 * sample5));
}

highp vec3 tex2Daa7x(highp sampler2D tex, highp vec2 tex_uv, highp mat2 pixel_to_tex_uv, highp float frame)
{
    highp float grid_size = 7.0;
    assign_aa_cubic_constants();
    highp vec4 ssd_fai = get_subpixel_support_diam_and_final_axis_importance();
    highp vec2 subpixel_support_diameter = ssd_fai.xy;
    highp vec2 final_axis_importance = ssd_fai.zw;
    highp vec2 xy_step = (vec2(1.0) / vec2(grid_size)) * subpixel_support_diameter;
    highp vec2 xy_start_offset = vec2(0.5 - (grid_size * 0.5)) * xy_step;
    highp vec2 xy_offset0 = xy_start_offset + (vec2(1.0, 0.0) * xy_step);
    highp vec2 xy_offset1 = xy_start_offset + (vec2(4.0, 1.0) * xy_step);
    highp vec2 xy_offset2 = xy_start_offset + (vec2(0.0, 2.0) * xy_step);
    highp vec2 xy_offset3 = xy_start_offset + (vec2(3.0) * xy_step);
    highp vec2 param = xy_offset0;
    highp vec2 param_1 = final_axis_importance;
    highp vec3 w0 = eval_unorm_rgb_weights(param, param_1);
    highp vec2 param_2 = xy_offset1;
    highp vec2 param_3 = final_axis_importance;
    highp vec3 w1 = eval_unorm_rgb_weights(param_2, param_3);
    highp vec2 param_4 = xy_offset2;
    highp vec2 param_5 = final_axis_importance;
    highp vec3 w2 = eval_unorm_rgb_weights(param_4, param_5);
    highp vec2 param_6 = xy_offset3;
    highp vec2 param_7 = final_axis_importance;
    highp vec3 w3 = eval_unorm_rgb_weights(param_6, param_7);
    highp vec3 w4 = w2.zyx;
    highp vec3 w5 = w1.zyx;
    highp vec3 w6 = w0.zyx;
    highp vec3 half_sum = (w0 + w1) + w2;
    highp vec3 w_sum = (half_sum + half_sum.zyx) + w3;
    highp vec3 w_sum_inv = vec3(1.0) / w_sum;
    highp mat2 _1789 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_1789[0], _1789[1]);
    highp float param_8 = frame;
    highp vec2 frame_sign = get_frame_sign(param_8);
    highp vec2 uv_offset0 = (xy_offset0 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset1 = (xy_offset1 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset2 = (xy_offset2 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 param_9 = tex_uv + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_9).xyz;
    highp vec2 param_10 = tex_uv + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_10).xyz;
    highp vec2 param_11 = tex_uv + uv_offset2;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_11).xyz;
    highp vec2 param_12 = tex_uv;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_12).xyz;
    highp vec2 param_13 = tex_uv - uv_offset2;
    highp vec3 sample4 = tex2Daa_tiled_linearize(tex, param_13).xyz;
    highp vec2 param_14 = tex_uv - uv_offset1;
    highp vec3 sample5 = tex2Daa_tiled_linearize(tex, param_14).xyz;
    highp vec2 param_15 = tex_uv - uv_offset0;
    highp vec3 sample6 = tex2Daa_tiled_linearize(tex, param_15).xyz;
    return w_sum_inv * (((((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3)) + (w4 * sample4)) + (w5 * sample5)) + (w6 * sample6));
}

highp vec3 tex2Daa8x(highp sampler2D tex, highp vec2 tex_uv, highp mat2 pixel_to_tex_uv, highp float frame)
{
    highp float grid_size = 8.0;
    assign_aa_cubic_constants();
    highp vec4 ssd_fai = get_subpixel_support_diam_and_final_axis_importance();
    highp vec2 subpixel_support_diameter = ssd_fai.xy;
    highp vec2 final_axis_importance = ssd_fai.zw;
    highp vec2 xy_step = (vec2(1.0) / vec2(grid_size)) * subpixel_support_diameter;
    highp vec2 xy_start_offset = vec2(0.5 - (grid_size * 0.5)) * xy_step;
    highp vec2 xy_offset0 = xy_start_offset + (vec2(2.0, 0.0) * xy_step);
    highp vec2 xy_offset1 = xy_start_offset + (vec2(4.0, 1.0) * xy_step);
    highp vec2 xy_offset2 = xy_start_offset + (vec2(1.0, 2.0) * xy_step);
    highp vec2 xy_offset3 = xy_start_offset + (vec2(7.0, 3.0) * xy_step);
    highp vec2 param = xy_offset0;
    highp vec2 param_1 = final_axis_importance;
    highp vec3 w0 = eval_unorm_rgb_weights(param, param_1);
    highp vec2 param_2 = xy_offset1;
    highp vec2 param_3 = final_axis_importance;
    highp vec3 w1 = eval_unorm_rgb_weights(param_2, param_3);
    highp vec2 param_4 = xy_offset2;
    highp vec2 param_5 = final_axis_importance;
    highp vec3 w2 = eval_unorm_rgb_weights(param_4, param_5);
    highp vec2 param_6 = xy_offset3;
    highp vec2 param_7 = final_axis_importance;
    highp vec3 w3 = eval_unorm_rgb_weights(param_6, param_7);
    highp vec3 w4 = w3.zyx;
    highp vec3 w5 = w2.zyx;
    highp vec3 w6 = w1.zyx;
    highp vec3 w7 = w0.zyx;
    highp vec3 half_sum = ((w0 + w1) + w2) + w3;
    highp vec3 w_sum = half_sum + half_sum.zyx;
    highp vec3 w_sum_inv = vec3(1.0) / w_sum;
    highp mat2 _1993 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_1993[0], _1993[1]);
    highp float param_8 = frame;
    highp vec2 frame_sign = get_frame_sign(param_8);
    highp vec2 uv_offset0 = (xy_offset0 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset1 = (xy_offset1 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset2 = (xy_offset2 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset3 = (xy_offset3 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 param_9 = tex_uv + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_9).xyz;
    highp vec2 param_10 = tex_uv + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_10).xyz;
    highp vec2 param_11 = tex_uv + uv_offset2;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_11).xyz;
    highp vec2 param_12 = tex_uv + uv_offset3;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_12).xyz;
    highp vec2 param_13 = tex_uv - uv_offset3;
    highp vec3 sample4 = tex2Daa_tiled_linearize(tex, param_13).xyz;
    highp vec2 param_14 = tex_uv - uv_offset2;
    highp vec3 sample5 = tex2Daa_tiled_linearize(tex, param_14).xyz;
    highp vec2 param_15 = tex_uv - uv_offset1;
    highp vec3 sample6 = tex2Daa_tiled_linearize(tex, param_15).xyz;
    highp vec2 param_16 = tex_uv - uv_offset0;
    highp vec3 sample7 = tex2Daa_tiled_linearize(tex, param_16).xyz;
    return w_sum_inv * ((((((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3)) + (w4 * sample4)) + (w5 * sample5)) + (w6 * sample6)) + (w7 * sample7));
}

highp vec3 tex2Daa12x(highp sampler2D tex, highp vec2 tex_uv, highp mat2 pixel_to_tex_uv, highp float frame)
{
    highp float grid_size = 12.0;
    assign_aa_cubic_constants();
    highp vec4 ssd_fai = get_subpixel_support_diam_and_final_axis_importance();
    highp vec2 subpixel_support_diameter = ssd_fai.xy;
    highp vec2 final_axis_importance = ssd_fai.zw;
    highp vec2 xy_step = (vec2(1.0) / vec2(grid_size)) * subpixel_support_diameter;
    highp vec2 xy_start_offset = vec2(0.5 - (grid_size * 0.5)) * xy_step;
    highp vec2 xy_offset0 = xy_start_offset + (vec2(3.0, 0.0) * xy_step);
    highp vec2 xy_offset1 = xy_start_offset + (vec2(9.0, 1.0) * xy_step);
    highp vec2 xy_offset2 = xy_start_offset + (vec2(6.0, 2.0) * xy_step);
    highp vec2 xy_offset3 = xy_start_offset + (vec2(1.0, 3.0) * xy_step);
    highp vec2 xy_offset4 = xy_start_offset + (vec2(11.0, 4.0) * xy_step);
    highp vec2 xy_offset5 = xy_start_offset + (vec2(4.0, 5.0) * xy_step);
    highp vec2 param = xy_offset0;
    highp vec2 param_1 = final_axis_importance;
    highp vec3 w0 = eval_unorm_rgb_weights(param, param_1);
    highp vec2 param_2 = xy_offset1;
    highp vec2 param_3 = final_axis_importance;
    highp vec3 w1 = eval_unorm_rgb_weights(param_2, param_3);
    highp vec2 param_4 = xy_offset2;
    highp vec2 param_5 = final_axis_importance;
    highp vec3 w2 = eval_unorm_rgb_weights(param_4, param_5);
    highp vec2 param_6 = xy_offset3;
    highp vec2 param_7 = final_axis_importance;
    highp vec3 w3 = eval_unorm_rgb_weights(param_6, param_7);
    highp vec2 param_8 = xy_offset4;
    highp vec2 param_9 = final_axis_importance;
    highp vec3 w4 = eval_unorm_rgb_weights(param_8, param_9);
    highp vec2 param_10 = xy_offset5;
    highp vec2 param_11 = final_axis_importance;
    highp vec3 w5 = eval_unorm_rgb_weights(param_10, param_11);
    highp vec3 w6 = w5.zyx;
    highp vec3 w7 = w4.zyx;
    highp vec3 w8 = w3.zyx;
    highp vec3 w9 = w2.zyx;
    highp vec3 w10 = w1.zyx;
    highp vec3 w11 = w0.zyx;
    highp vec3 half_sum = ((((w0 + w1) + w2) + w3) + w4) + w5;
    highp vec3 w_sum = half_sum + half_sum.zyx;
    highp vec3 w_sum_inv = vec3(1.0) / w_sum;
    highp mat2 _2253 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_2253[0], _2253[1]);
    highp float param_12 = frame;
    highp vec2 frame_sign = get_frame_sign(param_12);
    highp vec2 uv_offset0 = (xy_offset0 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset1 = (xy_offset1 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset2 = (xy_offset2 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset3 = (xy_offset3 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset4 = (xy_offset4 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset5 = (xy_offset5 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 param_13 = tex_uv + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_13).xyz;
    highp vec2 param_14 = tex_uv + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_14).xyz;
    highp vec2 param_15 = tex_uv + uv_offset2;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_15).xyz;
    highp vec2 param_16 = tex_uv + uv_offset3;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_16).xyz;
    highp vec2 param_17 = tex_uv + uv_offset4;
    highp vec3 sample4 = tex2Daa_tiled_linearize(tex, param_17).xyz;
    highp vec2 param_18 = tex_uv + uv_offset5;
    highp vec3 sample5 = tex2Daa_tiled_linearize(tex, param_18).xyz;
    highp vec2 param_19 = tex_uv - uv_offset5;
    highp vec3 sample6 = tex2Daa_tiled_linearize(tex, param_19).xyz;
    highp vec2 param_20 = tex_uv - uv_offset4;
    highp vec3 sample7 = tex2Daa_tiled_linearize(tex, param_20).xyz;
    highp vec2 param_21 = tex_uv - uv_offset3;
    highp vec3 sample8 = tex2Daa_tiled_linearize(tex, param_21).xyz;
    highp vec2 param_22 = tex_uv - uv_offset2;
    highp vec3 sample9 = tex2Daa_tiled_linearize(tex, param_22).xyz;
    highp vec2 param_23 = tex_uv - uv_offset1;
    highp vec3 sample10 = tex2Daa_tiled_linearize(tex, param_23).xyz;
    highp vec2 param_24 = tex_uv - uv_offset0;
    highp vec3 sample11 = tex2Daa_tiled_linearize(tex, param_24).xyz;
    return w_sum_inv * ((((((((((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3)) + (w4 * sample4)) + (w5 * sample5)) + (w6 * sample6)) + (w7 * sample7)) + (w8 * sample8)) + (w9 * sample9)) + (w10 * sample10)) + (w11 * sample11));
}

highp vec3 tex2Daa16x(highp sampler2D tex, highp vec2 tex_uv, highp mat2 pixel_to_tex_uv, highp float frame)
{
    highp float grid_size = 16.0;
    assign_aa_cubic_constants();
    highp vec4 ssd_fai = get_subpixel_support_diam_and_final_axis_importance();
    highp vec2 subpixel_support_diameter = ssd_fai.xy;
    highp vec2 final_axis_importance = ssd_fai.zw;
    highp vec2 xy_step = (vec2(1.0) / vec2(grid_size)) * subpixel_support_diameter;
    highp vec2 xy_start_offset = vec2(0.5 - (grid_size * 0.5)) * xy_step;
    highp vec2 xy_offset0 = xy_start_offset + (vec2(2.0, 0.0) * xy_step);
    highp vec2 xy_offset1 = xy_start_offset + (vec2(9.0, 1.0) * xy_step);
    highp vec2 xy_offset2 = xy_start_offset + (vec2(12.0, 2.0) * xy_step);
    highp vec2 xy_offset3 = xy_start_offset + (vec2(4.0, 3.0) * xy_step);
    highp vec2 xy_offset4 = xy_start_offset + (vec2(8.0, 4.0) * xy_step);
    highp vec2 xy_offset5 = xy_start_offset + (vec2(14.0, 5.0) * xy_step);
    highp vec2 xy_offset6 = xy_start_offset + (vec2(0.0, 6.0) * xy_step);
    highp vec2 xy_offset7 = xy_start_offset + (vec2(10.0, 7.0) * xy_step);
    highp vec2 param = xy_offset0;
    highp vec2 param_1 = final_axis_importance;
    highp vec3 w0 = eval_unorm_rgb_weights(param, param_1);
    highp vec2 param_2 = xy_offset1;
    highp vec2 param_3 = final_axis_importance;
    highp vec3 w1 = eval_unorm_rgb_weights(param_2, param_3);
    highp vec2 param_4 = xy_offset2;
    highp vec2 param_5 = final_axis_importance;
    highp vec3 w2 = eval_unorm_rgb_weights(param_4, param_5);
    highp vec2 param_6 = xy_offset3;
    highp vec2 param_7 = final_axis_importance;
    highp vec3 w3 = eval_unorm_rgb_weights(param_6, param_7);
    highp vec2 param_8 = xy_offset4;
    highp vec2 param_9 = final_axis_importance;
    highp vec3 w4 = eval_unorm_rgb_weights(param_8, param_9);
    highp vec2 param_10 = xy_offset5;
    highp vec2 param_11 = final_axis_importance;
    highp vec3 w5 = eval_unorm_rgb_weights(param_10, param_11);
    highp vec2 param_12 = xy_offset6;
    highp vec2 param_13 = final_axis_importance;
    highp vec3 w6 = eval_unorm_rgb_weights(param_12, param_13);
    highp vec2 param_14 = xy_offset7;
    highp vec2 param_15 = final_axis_importance;
    highp vec3 w7 = eval_unorm_rgb_weights(param_14, param_15);
    highp vec3 w8 = w7.zyx;
    highp vec3 w9 = w6.zyx;
    highp vec3 w10 = w5.zyx;
    highp vec3 w11 = w4.zyx;
    highp vec3 w12 = w3.zyx;
    highp vec3 w13 = w2.zyx;
    highp vec3 w14 = w1.zyx;
    highp vec3 w15 = w0.zyx;
    highp vec3 half_sum = ((((((w0 + w1) + w2) + w3) + w4) + w5) + w6) + w7;
    highp vec3 w_sum = half_sum + half_sum.zyx;
    highp vec3 w_sum_inv = vec3(1.0) / w_sum;
    highp mat2 _2603 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_2603[0], _2603[1]);
    highp float param_16 = frame;
    highp vec2 frame_sign = get_frame_sign(param_16);
    highp vec2 uv_offset0 = (xy_offset0 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset1 = (xy_offset1 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset2 = (xy_offset2 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset3 = (xy_offset3 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset4 = (xy_offset4 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset5 = (xy_offset5 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset6 = (xy_offset6 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset7 = (xy_offset7 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 param_17 = tex_uv + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_17).xyz;
    highp vec2 param_18 = tex_uv + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_18).xyz;
    highp vec2 param_19 = tex_uv + uv_offset2;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_19).xyz;
    highp vec2 param_20 = tex_uv + uv_offset3;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_20).xyz;
    highp vec2 param_21 = tex_uv + uv_offset4;
    highp vec3 sample4 = tex2Daa_tiled_linearize(tex, param_21).xyz;
    highp vec2 param_22 = tex_uv + uv_offset5;
    highp vec3 sample5 = tex2Daa_tiled_linearize(tex, param_22).xyz;
    highp vec2 param_23 = tex_uv + uv_offset6;
    highp vec3 sample6 = tex2Daa_tiled_linearize(tex, param_23).xyz;
    highp vec2 param_24 = tex_uv + uv_offset7;
    highp vec3 sample7 = tex2Daa_tiled_linearize(tex, param_24).xyz;
    highp vec2 param_25 = tex_uv - uv_offset7;
    highp vec3 sample8 = tex2Daa_tiled_linearize(tex, param_25).xyz;
    highp vec2 param_26 = tex_uv - uv_offset6;
    highp vec3 sample9 = tex2Daa_tiled_linearize(tex, param_26).xyz;
    highp vec2 param_27 = tex_uv - uv_offset5;
    highp vec3 sample10 = tex2Daa_tiled_linearize(tex, param_27).xyz;
    highp vec2 param_28 = tex_uv - uv_offset4;
    highp vec3 sample11 = tex2Daa_tiled_linearize(tex, param_28).xyz;
    highp vec2 param_29 = tex_uv - uv_offset3;
    highp vec3 sample12 = tex2Daa_tiled_linearize(tex, param_29).xyz;
    highp vec2 param_30 = tex_uv - uv_offset2;
    highp vec3 sample13 = tex2Daa_tiled_linearize(tex, param_30).xyz;
    highp vec2 param_31 = tex_uv - uv_offset1;
    highp vec3 sample14 = tex2Daa_tiled_linearize(tex, param_31).xyz;
    highp vec2 param_32 = tex_uv - uv_offset0;
    highp vec3 sample15 = tex2Daa_tiled_linearize(tex, param_32).xyz;
    return w_sum_inv * ((((((((((((((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3)) + (w4 * sample4)) + (w5 * sample5)) + (w6 * sample6)) + (w7 * sample7)) + (w8 * sample8)) + (w9 * sample9)) + (w10 * sample10)) + (w11 * sample11)) + (w12 * sample12)) + (w13 * sample13)) + (w14 * sample14)) + (w15 * sample15));
}

highp vec3 tex2Daa20x(highp sampler2D tex, highp vec2 tex_uv, highp mat2 pixel_to_tex_uv, highp float frame)
{
    highp float grid_size = 20.0;
    assign_aa_cubic_constants();
    highp vec4 ssd_fai = get_subpixel_support_diam_and_final_axis_importance();
    highp vec2 subpixel_support_diameter = ssd_fai.xy;
    highp vec2 final_axis_importance = ssd_fai.zw;
    highp vec2 xy_step = (vec2(1.0) / vec2(grid_size)) * subpixel_support_diameter;
    highp vec2 xy_start_offset = vec2(0.5 - (grid_size * 0.5)) * xy_step;
    highp vec2 xy_offset0 = xy_start_offset + (vec2(7.0, 0.0) * xy_step);
    highp vec2 xy_offset1 = xy_start_offset + (vec2(16.0, 1.0) * xy_step);
    highp vec2 xy_offset2 = xy_start_offset + (vec2(11.0, 2.0) * xy_step);
    highp vec2 xy_offset3 = xy_start_offset + (vec2(1.0, 3.0) * xy_step);
    highp vec2 xy_offset4 = xy_start_offset + (vec2(5.0, 4.0) * xy_step);
    highp vec2 xy_offset5 = xy_start_offset + (vec2(15.0, 5.0) * xy_step);
    highp vec2 xy_offset6 = xy_start_offset + (vec2(10.0, 6.0) * xy_step);
    highp vec2 xy_offset7 = xy_start_offset + (vec2(19.0, 7.0) * xy_step);
    highp vec2 xy_offset8 = xy_start_offset + (vec2(2.0, 8.0) * xy_step);
    highp vec2 xy_offset9 = xy_start_offset + (vec2(6.0, 9.0) * xy_step);
    highp vec2 param = xy_offset0;
    highp vec2 param_1 = final_axis_importance;
    highp vec3 w0 = eval_unorm_rgb_weights(param, param_1);
    highp vec2 param_2 = xy_offset1;
    highp vec2 param_3 = final_axis_importance;
    highp vec3 w1 = eval_unorm_rgb_weights(param_2, param_3);
    highp vec2 param_4 = xy_offset2;
    highp vec2 param_5 = final_axis_importance;
    highp vec3 w2 = eval_unorm_rgb_weights(param_4, param_5);
    highp vec2 param_6 = xy_offset3;
    highp vec2 param_7 = final_axis_importance;
    highp vec3 w3 = eval_unorm_rgb_weights(param_6, param_7);
    highp vec2 param_8 = xy_offset4;
    highp vec2 param_9 = final_axis_importance;
    highp vec3 w4 = eval_unorm_rgb_weights(param_8, param_9);
    highp vec2 param_10 = xy_offset5;
    highp vec2 param_11 = final_axis_importance;
    highp vec3 w5 = eval_unorm_rgb_weights(param_10, param_11);
    highp vec2 param_12 = xy_offset6;
    highp vec2 param_13 = final_axis_importance;
    highp vec3 w6 = eval_unorm_rgb_weights(param_12, param_13);
    highp vec2 param_14 = xy_offset7;
    highp vec2 param_15 = final_axis_importance;
    highp vec3 w7 = eval_unorm_rgb_weights(param_14, param_15);
    highp vec2 param_16 = xy_offset8;
    highp vec2 param_17 = final_axis_importance;
    highp vec3 w8 = eval_unorm_rgb_weights(param_16, param_17);
    highp vec2 param_18 = xy_offset9;
    highp vec2 param_19 = final_axis_importance;
    highp vec3 w9 = eval_unorm_rgb_weights(param_18, param_19);
    highp vec3 w10 = w9.zyx;
    highp vec3 w11 = w8.zyx;
    highp vec3 w12 = w7.zyx;
    highp vec3 w13 = w6.zyx;
    highp vec3 w14 = w5.zyx;
    highp vec3 w15 = w4.zyx;
    highp vec3 w16 = w3.zyx;
    highp vec3 w17 = w2.zyx;
    highp vec3 w18 = w1.zyx;
    highp vec3 w19 = w0.zyx;
    highp vec3 half_sum = ((((((((w0 + w1) + w2) + w3) + w4) + w5) + w6) + w7) + w8) + w9;
    highp vec3 w_sum = half_sum + half_sum.zyx;
    highp vec3 w_sum_inv = vec3(1.0) / w_sum;
    highp mat2 _3044 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_3044[0], _3044[1]);
    highp float param_20 = frame;
    highp vec2 frame_sign = get_frame_sign(param_20);
    highp vec2 uv_offset0 = (xy_offset0 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset1 = (xy_offset1 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset2 = (xy_offset2 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset3 = (xy_offset3 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset4 = (xy_offset4 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset5 = (xy_offset5 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset6 = (xy_offset6 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset7 = (xy_offset7 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset8 = (xy_offset8 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset9 = (xy_offset9 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 param_21 = tex_uv + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_21).xyz;
    highp vec2 param_22 = tex_uv + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_22).xyz;
    highp vec2 param_23 = tex_uv + uv_offset2;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_23).xyz;
    highp vec2 param_24 = tex_uv + uv_offset3;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_24).xyz;
    highp vec2 param_25 = tex_uv + uv_offset4;
    highp vec3 sample4 = tex2Daa_tiled_linearize(tex, param_25).xyz;
    highp vec2 param_26 = tex_uv + uv_offset5;
    highp vec3 sample5 = tex2Daa_tiled_linearize(tex, param_26).xyz;
    highp vec2 param_27 = tex_uv + uv_offset6;
    highp vec3 sample6 = tex2Daa_tiled_linearize(tex, param_27).xyz;
    highp vec2 param_28 = tex_uv + uv_offset7;
    highp vec3 sample7 = tex2Daa_tiled_linearize(tex, param_28).xyz;
    highp vec2 param_29 = tex_uv + uv_offset8;
    highp vec3 sample8 = tex2Daa_tiled_linearize(tex, param_29).xyz;
    highp vec2 param_30 = tex_uv + uv_offset9;
    highp vec3 sample9 = tex2Daa_tiled_linearize(tex, param_30).xyz;
    highp vec2 param_31 = tex_uv - uv_offset9;
    highp vec3 sample10 = tex2Daa_tiled_linearize(tex, param_31).xyz;
    highp vec2 param_32 = tex_uv - uv_offset8;
    highp vec3 sample11 = tex2Daa_tiled_linearize(tex, param_32).xyz;
    highp vec2 param_33 = tex_uv - uv_offset7;
    highp vec3 sample12 = tex2Daa_tiled_linearize(tex, param_33).xyz;
    highp vec2 param_34 = tex_uv - uv_offset6;
    highp vec3 sample13 = tex2Daa_tiled_linearize(tex, param_34).xyz;
    highp vec2 param_35 = tex_uv - uv_offset5;
    highp vec3 sample14 = tex2Daa_tiled_linearize(tex, param_35).xyz;
    highp vec2 param_36 = tex_uv - uv_offset4;
    highp vec3 sample15 = tex2Daa_tiled_linearize(tex, param_36).xyz;
    highp vec2 param_37 = tex_uv - uv_offset3;
    highp vec3 sample16 = tex2Daa_tiled_linearize(tex, param_37).xyz;
    highp vec2 param_38 = tex_uv - uv_offset2;
    highp vec3 sample17 = tex2Daa_tiled_linearize(tex, param_38).xyz;
    highp vec2 param_39 = tex_uv - uv_offset1;
    highp vec3 sample18 = tex2Daa_tiled_linearize(tex, param_39).xyz;
    highp vec2 param_40 = tex_uv - uv_offset0;
    highp vec3 sample19 = tex2Daa_tiled_linearize(tex, param_40).xyz;
    highp vec3 _3323 = (((((((((((((((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3)) + (w4 * sample4)) + (w5 * sample5)) + (w6 * sample6)) + (w7 * sample7)) + (w8 * sample8)) + (w9 * sample9)) + (w10 * sample10)) + (w11 * sample11)) + (w12 * sample12)) + (w13 * sample13)) + (w14 * sample14)) + (w15 * sample15)) + (w16 * sample16)) + (w17 * sample17);
    return w_sum_inv * ((_3323 + (w18 * sample18)) + (w19 * sample19));
}

highp vec3 tex2Daa24x(highp sampler2D tex, highp vec2 tex_uv, highp mat2 pixel_to_tex_uv, highp float frame)
{
    highp float grid_size = 24.0;
    assign_aa_cubic_constants();
    highp vec4 ssd_fai = get_subpixel_support_diam_and_final_axis_importance();
    highp vec2 subpixel_support_diameter = ssd_fai.xy;
    highp vec2 final_axis_importance = ssd_fai.zw;
    highp vec2 xy_step = (vec2(1.0) / vec2(grid_size)) * subpixel_support_diameter;
    highp vec2 xy_start_offset = vec2(0.5 - (grid_size * 0.5)) * xy_step;
    highp vec2 xy_offset0 = xy_start_offset + (vec2(6.0, 0.0) * xy_step);
    highp vec2 xy_offset1 = xy_start_offset + (vec2(16.0, 1.0) * xy_step);
    highp vec2 xy_offset2 = xy_start_offset + (vec2(10.0, 2.0) * xy_step);
    highp vec2 xy_offset3 = xy_start_offset + (vec2(21.0, 3.0) * xy_step);
    highp vec2 xy_offset4 = xy_start_offset + (vec2(5.0, 4.0) * xy_step);
    highp vec2 xy_offset5 = xy_start_offset + (vec2(15.0, 5.0) * xy_step);
    highp vec2 xy_offset6 = xy_start_offset + (vec2(1.0, 6.0) * xy_step);
    highp vec2 xy_offset7 = xy_start_offset + (vec2(11.0, 7.0) * xy_step);
    highp vec2 xy_offset8 = xy_start_offset + (vec2(19.0, 8.0) * xy_step);
    highp vec2 xy_offset9 = xy_start_offset + (vec2(23.0, 9.0) * xy_step);
    highp vec2 xy_offset10 = xy_start_offset + (vec2(3.0, 10.0) * xy_step);
    highp vec2 xy_offset11 = xy_start_offset + (vec2(14.0, 11.0) * xy_step);
    highp vec2 param = xy_offset0;
    highp vec2 param_1 = final_axis_importance;
    highp vec3 w0 = eval_unorm_rgb_weights(param, param_1);
    highp vec2 param_2 = xy_offset1;
    highp vec2 param_3 = final_axis_importance;
    highp vec3 w1 = eval_unorm_rgb_weights(param_2, param_3);
    highp vec2 param_4 = xy_offset2;
    highp vec2 param_5 = final_axis_importance;
    highp vec3 w2 = eval_unorm_rgb_weights(param_4, param_5);
    highp vec2 param_6 = xy_offset3;
    highp vec2 param_7 = final_axis_importance;
    highp vec3 w3 = eval_unorm_rgb_weights(param_6, param_7);
    highp vec2 param_8 = xy_offset4;
    highp vec2 param_9 = final_axis_importance;
    highp vec3 w4 = eval_unorm_rgb_weights(param_8, param_9);
    highp vec2 param_10 = xy_offset5;
    highp vec2 param_11 = final_axis_importance;
    highp vec3 w5 = eval_unorm_rgb_weights(param_10, param_11);
    highp vec2 param_12 = xy_offset6;
    highp vec2 param_13 = final_axis_importance;
    highp vec3 w6 = eval_unorm_rgb_weights(param_12, param_13);
    highp vec2 param_14 = xy_offset7;
    highp vec2 param_15 = final_axis_importance;
    highp vec3 w7 = eval_unorm_rgb_weights(param_14, param_15);
    highp vec2 param_16 = xy_offset8;
    highp vec2 param_17 = final_axis_importance;
    highp vec3 w8 = eval_unorm_rgb_weights(param_16, param_17);
    highp vec2 param_18 = xy_offset9;
    highp vec2 param_19 = final_axis_importance;
    highp vec3 w9 = eval_unorm_rgb_weights(param_18, param_19);
    highp vec2 param_20 = xy_offset10;
    highp vec2 param_21 = final_axis_importance;
    highp vec3 w10 = eval_unorm_rgb_weights(param_20, param_21);
    highp vec2 param_22 = xy_offset11;
    highp vec2 param_23 = final_axis_importance;
    highp vec3 w11 = eval_unorm_rgb_weights(param_22, param_23);
    highp vec3 w12 = w11.zyx;
    highp vec3 w13 = w10.zyx;
    highp vec3 w14 = w9.zyx;
    highp vec3 w15 = w8.zyx;
    highp vec3 w16 = w7.zyx;
    highp vec3 w17 = w6.zyx;
    highp vec3 w18 = w5.zyx;
    highp vec3 w19 = w4.zyx;
    highp vec3 w20 = w3.zyx;
    highp vec3 w21 = w2.zyx;
    highp vec3 w22 = w1.zyx;
    highp vec3 w23 = w0.zyx;
    highp vec3 half_sum = ((((((((((w0 + w1) + w2) + w3) + w4) + w5) + w6) + w7) + w8) + w9) + w10) + w11;
    highp vec3 w_sum = half_sum + half_sum.zyx;
    highp vec3 w_sum_inv = vec3(1.0) / w_sum;
    highp mat2 _3572 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_3572[0], _3572[1]);
    highp float param_24 = frame;
    highp vec2 frame_sign = get_frame_sign(param_24);
    highp vec2 uv_offset0 = (xy_offset0 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset1 = (xy_offset1 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset2 = (xy_offset2 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset3 = (xy_offset3 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset4 = (xy_offset4 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset5 = (xy_offset5 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset6 = (xy_offset6 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset7 = (xy_offset7 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset8 = (xy_offset8 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset9 = (xy_offset9 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset10 = (xy_offset10 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset11 = (xy_offset11 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 param_25 = tex_uv + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_25).xyz;
    highp vec2 param_26 = tex_uv + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_26).xyz;
    highp vec2 param_27 = tex_uv + uv_offset2;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_27).xyz;
    highp vec2 param_28 = tex_uv + uv_offset3;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_28).xyz;
    highp vec2 param_29 = tex_uv + uv_offset4;
    highp vec3 sample4 = tex2Daa_tiled_linearize(tex, param_29).xyz;
    highp vec2 param_30 = tex_uv + uv_offset5;
    highp vec3 sample5 = tex2Daa_tiled_linearize(tex, param_30).xyz;
    highp vec2 param_31 = tex_uv + uv_offset6;
    highp vec3 sample6 = tex2Daa_tiled_linearize(tex, param_31).xyz;
    highp vec2 param_32 = tex_uv + uv_offset7;
    highp vec3 sample7 = tex2Daa_tiled_linearize(tex, param_32).xyz;
    highp vec2 param_33 = tex_uv + uv_offset8;
    highp vec3 sample8 = tex2Daa_tiled_linearize(tex, param_33).xyz;
    highp vec2 param_34 = tex_uv + uv_offset9;
    highp vec3 sample9 = tex2Daa_tiled_linearize(tex, param_34).xyz;
    highp vec2 param_35 = tex_uv + uv_offset10;
    highp vec3 sample10 = tex2Daa_tiled_linearize(tex, param_35).xyz;
    highp vec2 param_36 = tex_uv + uv_offset11;
    highp vec3 sample11 = tex2Daa_tiled_linearize(tex, param_36).xyz;
    highp vec2 param_37 = tex_uv - uv_offset11;
    highp vec3 sample12 = tex2Daa_tiled_linearize(tex, param_37).xyz;
    highp vec2 param_38 = tex_uv - uv_offset10;
    highp vec3 sample13 = tex2Daa_tiled_linearize(tex, param_38).xyz;
    highp vec2 param_39 = tex_uv - uv_offset9;
    highp vec3 sample14 = tex2Daa_tiled_linearize(tex, param_39).xyz;
    highp vec2 param_40 = tex_uv - uv_offset8;
    highp vec3 sample15 = tex2Daa_tiled_linearize(tex, param_40).xyz;
    highp vec2 param_41 = tex_uv - uv_offset7;
    highp vec3 sample16 = tex2Daa_tiled_linearize(tex, param_41).xyz;
    highp vec2 param_42 = tex_uv - uv_offset6;
    highp vec3 sample17 = tex2Daa_tiled_linearize(tex, param_42).xyz;
    highp vec2 param_43 = tex_uv - uv_offset5;
    highp vec3 sample18 = tex2Daa_tiled_linearize(tex, param_43).xyz;
    highp vec2 param_44 = tex_uv - uv_offset4;
    highp vec3 sample19 = tex2Daa_tiled_linearize(tex, param_44).xyz;
    highp vec2 param_45 = tex_uv - uv_offset3;
    highp vec3 sample20 = tex2Daa_tiled_linearize(tex, param_45).xyz;
    highp vec2 param_46 = tex_uv - uv_offset2;
    highp vec3 sample21 = tex2Daa_tiled_linearize(tex, param_46).xyz;
    highp vec2 param_47 = tex_uv - uv_offset1;
    highp vec3 sample22 = tex2Daa_tiled_linearize(tex, param_47).xyz;
    highp vec2 param_48 = tex_uv - uv_offset0;
    highp vec3 sample23 = tex2Daa_tiled_linearize(tex, param_48).xyz;
    highp vec3 _3891 = (((((((((((((((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3)) + (w4 * sample4)) + (w5 * sample5)) + (w6 * sample6)) + (w7 * sample7)) + (w8 * sample8)) + (w9 * sample9)) + (w10 * sample10)) + (w11 * sample11)) + (w12 * sample12)) + (w13 * sample13)) + (w14 * sample14)) + (w15 * sample15)) + (w16 * sample16)) + (w17 * sample17);
    return w_sum_inv * ((((((_3891 + (w18 * sample18)) + (w19 * sample19)) + (w20 * sample20)) + (w21 * sample21)) + (w22 * sample22)) + (w23 * sample23));
}

highp vec3 tex2Daa_debug_16x_regular(highp sampler2D tex, highp vec2 tex_uv, highp mat2 pixel_to_tex_uv, highp float frame)
{
    highp float grid_size = 4.0;
    assign_aa_cubic_constants();
    highp vec4 ssd_fai = get_subpixel_support_diam_and_final_axis_importance();
    highp vec2 subpixel_support_diameter = ssd_fai.xy;
    highp vec2 final_axis_importance = ssd_fai.zw;
    highp vec2 xy_step = (vec2(1.0) / vec2(grid_size)) * subpixel_support_diameter;
    highp vec2 xy_start_offset = vec2(0.5 - (grid_size * 0.5)) * xy_step;
    highp vec2 xy_offset0 = xy_start_offset + (vec2(0.0) * xy_step);
    highp vec2 xy_offset1 = xy_start_offset + (vec2(1.0, 0.0) * xy_step);
    highp vec2 xy_offset2 = xy_start_offset + (vec2(2.0, 0.0) * xy_step);
    highp vec2 xy_offset3 = xy_start_offset + (vec2(3.0, 0.0) * xy_step);
    highp vec2 xy_offset4 = xy_start_offset + (vec2(0.0, 1.0) * xy_step);
    highp vec2 xy_offset5 = xy_start_offset + (vec2(1.0) * xy_step);
    highp vec2 xy_offset6 = xy_start_offset + (vec2(2.0, 1.0) * xy_step);
    highp vec2 xy_offset7 = xy_start_offset + (vec2(3.0, 1.0) * xy_step);
    highp vec2 param = xy_offset0;
    highp vec2 param_1 = final_axis_importance;
    highp vec3 w0 = eval_unorm_rgb_weights(param, param_1);
    highp vec2 param_2 = xy_offset1;
    highp vec2 param_3 = final_axis_importance;
    highp vec3 w1 = eval_unorm_rgb_weights(param_2, param_3);
    highp vec2 param_4 = xy_offset2;
    highp vec2 param_5 = final_axis_importance;
    highp vec3 w2 = eval_unorm_rgb_weights(param_4, param_5);
    highp vec2 param_6 = xy_offset3;
    highp vec2 param_7 = final_axis_importance;
    highp vec3 w3 = eval_unorm_rgb_weights(param_6, param_7);
    highp vec2 param_8 = xy_offset4;
    highp vec2 param_9 = final_axis_importance;
    highp vec3 w4 = eval_unorm_rgb_weights(param_8, param_9);
    highp vec2 param_10 = xy_offset5;
    highp vec2 param_11 = final_axis_importance;
    highp vec3 w5 = eval_unorm_rgb_weights(param_10, param_11);
    highp vec2 param_12 = xy_offset6;
    highp vec2 param_13 = final_axis_importance;
    highp vec3 w6 = eval_unorm_rgb_weights(param_12, param_13);
    highp vec2 param_14 = xy_offset7;
    highp vec2 param_15 = final_axis_importance;
    highp vec3 w7 = eval_unorm_rgb_weights(param_14, param_15);
    highp vec3 w8 = w7.zyx;
    highp vec3 w9 = w6.zyx;
    highp vec3 w10 = w5.zyx;
    highp vec3 w11 = w4.zyx;
    highp vec3 w12 = w3.zyx;
    highp vec3 w13 = w2.zyx;
    highp vec3 w14 = w1.zyx;
    highp vec3 w15 = w0.zyx;
    highp vec3 half_sum = ((((((w0 + w1) + w2) + w3) + w4) + w5) + w6) + w7;
    highp vec3 w_sum = half_sum + half_sum.zyx;
    highp vec3 w_sum_inv = vec3(1.0) / w_sum;
    highp mat2 _4082 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_4082[0], _4082[1]);
    highp vec2 uv_step_x = vec2(xy_step.x, 0.0) * true_pixel_to_tex_uv;
    highp vec2 uv_step_y = vec2(0.0, xy_step.y) * true_pixel_to_tex_uv;
    highp vec2 uv_offset0 = (uv_step_x + uv_step_y) * (-1.5);
    highp vec2 sample0_uv = tex_uv + uv_offset0;
    highp vec2 sample4_uv = sample0_uv + uv_step_y;
    highp vec2 sample8_uv = sample0_uv + (uv_step_y * 2.0);
    highp vec2 sample12_uv = sample0_uv + (uv_step_y * 3.0);
    highp vec2 param_16 = sample0_uv;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_16).xyz;
    highp vec2 param_17 = sample0_uv + uv_step_x;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_17).xyz;
    highp vec2 param_18 = sample0_uv + (uv_step_x * 2.0);
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_18).xyz;
    highp vec2 param_19 = sample0_uv + (uv_step_x * 3.0);
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_19).xyz;
    highp vec2 param_20 = sample4_uv;
    highp vec3 sample4 = tex2Daa_tiled_linearize(tex, param_20).xyz;
    highp vec2 param_21 = sample4_uv + uv_step_x;
    highp vec3 sample5 = tex2Daa_tiled_linearize(tex, param_21).xyz;
    highp vec2 param_22 = sample4_uv + (uv_step_x * 2.0);
    highp vec3 sample6 = tex2Daa_tiled_linearize(tex, param_22).xyz;
    highp vec2 param_23 = sample4_uv + (uv_step_x * 3.0);
    highp vec3 sample7 = tex2Daa_tiled_linearize(tex, param_23).xyz;
    highp vec2 param_24 = sample8_uv;
    highp vec3 sample8 = tex2Daa_tiled_linearize(tex, param_24).xyz;
    highp vec2 param_25 = sample8_uv + uv_step_x;
    highp vec3 sample9 = tex2Daa_tiled_linearize(tex, param_25).xyz;
    highp vec2 param_26 = sample8_uv + (uv_step_x * 2.0);
    highp vec3 sample10 = tex2Daa_tiled_linearize(tex, param_26).xyz;
    highp vec2 param_27 = sample8_uv + (uv_step_x * 3.0);
    highp vec3 sample11 = tex2Daa_tiled_linearize(tex, param_27).xyz;
    highp vec2 param_28 = sample12_uv;
    highp vec3 sample12 = tex2Daa_tiled_linearize(tex, param_28).xyz;
    highp vec2 param_29 = sample12_uv + uv_step_x;
    highp vec3 sample13 = tex2Daa_tiled_linearize(tex, param_29).xyz;
    highp vec2 param_30 = sample12_uv + (uv_step_x * 2.0);
    highp vec3 sample14 = tex2Daa_tiled_linearize(tex, param_30).xyz;
    highp vec2 param_31 = sample12_uv + (uv_step_x * 3.0);
    highp vec3 sample15 = tex2Daa_tiled_linearize(tex, param_31).xyz;
    return w_sum_inv * ((((((((((((((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3)) + (w4 * sample4)) + (w5 * sample5)) + (w6 * sample6)) + (w7 * sample7)) + (w8 * sample8)) + (w9 * sample9)) + (w10 * sample10)) + (w11 * sample11)) + (w12 * sample12)) + (w13 * sample13)) + (w14 * sample14)) + (w15 * sample15));
}

highp vec3 tex2Daa_debug_dynamic(highp sampler2D tex, highp vec2 tex_uv, highp mat2 pixel_to_tex_uv, highp float frame)
{
    int grid_size = 8;
    assign_aa_cubic_constants();
    highp vec4 ssd_fai = get_subpixel_support_diam_and_final_axis_importance();
    highp vec2 subpixel_support_diameter = ssd_fai.xy;
    highp vec2 final_axis_importance = ssd_fai.zw;
    highp float grid_radius_in_samples = (float(grid_size) - 1.0) / 2.0;
    highp vec2 filter_space_offset_step = subpixel_support_diameter / vec2(float(grid_size));
    highp vec2 sample0_filter_space_offset = filter_space_offset_step * (-grid_radius_in_samples);
    highp vec3 weight_sum = vec3(0.0);
    highp vec3 weights[64];
    for (int i = 0; i < grid_size; i++)
    {
        for (int j = 0; j < grid_size; j++)
        {
            highp vec2 offset = sample0_filter_space_offset + (vec2(float(j), float(i)) * filter_space_offset_step);
            highp vec2 param = offset;
            highp vec2 param_1 = final_axis_importance;
            highp vec3 weight = eval_unorm_rgb_weights(param, param_1);
            weights[(i * grid_size) + j] = weight;
            weight_sum += weight;
        }
    }
    highp mat2 _4387 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_4387[0], _4387[1]);
    highp vec2 uv_offset_step_x = vec2(filter_space_offset_step.x, 0.0) * true_pixel_to_tex_uv;
    highp vec2 uv_offset_step_y = vec2(0.0, filter_space_offset_step.y) * true_pixel_to_tex_uv;
    highp vec2 sample0_uv_offset = (uv_offset_step_x + uv_offset_step_y) * (-grid_radius_in_samples);
    highp vec2 sample0_uv = tex_uv + sample0_uv_offset;
    highp vec3 sum = vec3(0.0);
    highp vec3 weight_sum_inv = vec3(1.0) / weight_sum;
    for (int i_1 = 0; i_1 < grid_size; i_1++)
    {
        highp vec2 row_i_first_sample_uv = sample0_uv + (uv_offset_step_y * float(i_1));
        for (int j_1 = 0; j_1 < grid_size; j_1++)
        {
            highp vec2 sample_uv = row_i_first_sample_uv + (uv_offset_step_x * float(j_1));
            highp vec2 param_2 = sample_uv;
            sum += (weights[(i_1 * grid_size) + j_1] * tex2Daa_tiled_linearize(tex, param_2).xyz);
        }
    }
    return sum * weight_sum_inv;
}

highp vec3 tex2Daa(highp sampler2D tex, highp vec2 tex_uv, highp mat2 pixel_to_tex_uv, highp float frame)
{
    highp vec3 _4475;
    if (aa_level < 0.5)
    {
        highp vec2 param = tex_uv;
        _4475 = tex2D_linearize(tex, param).xyz;
    }
    else
    {
        highp vec3 _4485;
        if (aa_level < 3.5)
        {
            highp vec2 param_1 = tex_uv;
            highp mat2 param_2 = pixel_to_tex_uv;
            _4485 = tex2Daa_subpixel_weights_only(tex, param_1, param_2);
        }
        else
        {
            highp vec3 _4496;
            if (aa_level < 4.5)
            {
                highp vec2 param_3 = tex_uv;
                highp mat2 param_4 = pixel_to_tex_uv;
                highp float param_5 = frame;
                _4496 = tex2Daa4x(tex, param_3, param_4, param_5);
            }
            else
            {
                highp vec3 _4509;
                if (aa_level < 5.5)
                {
                    highp vec2 param_6 = tex_uv;
                    highp mat2 param_7 = pixel_to_tex_uv;
                    highp float param_8 = frame;
                    _4509 = tex2Daa5x(tex, param_6, param_7, param_8);
                }
                else
                {
                    highp vec3 _4522;
                    if (aa_level < 6.5)
                    {
                        highp vec2 param_9 = tex_uv;
                        highp mat2 param_10 = pixel_to_tex_uv;
                        highp float param_11 = frame;
                        _4522 = tex2Daa6x(tex, param_9, param_10, param_11);
                    }
                    else
                    {
                        highp vec3 _4535;
                        if (aa_level < 7.5)
                        {
                            highp vec2 param_12 = tex_uv;
                            highp mat2 param_13 = pixel_to_tex_uv;
                            highp float param_14 = frame;
                            _4535 = tex2Daa7x(tex, param_12, param_13, param_14);
                        }
                        else
                        {
                            highp vec3 _4549;
                            if (aa_level < 11.5)
                            {
                                highp vec2 param_15 = tex_uv;
                                highp mat2 param_16 = pixel_to_tex_uv;
                                highp float param_17 = frame;
                                _4549 = tex2Daa8x(tex, param_15, param_16, param_17);
                            }
                            else
                            {
                                highp vec3 _4563;
                                if (aa_level < 15.5)
                                {
                                    highp vec2 param_18 = tex_uv;
                                    highp mat2 param_19 = pixel_to_tex_uv;
                                    highp float param_20 = frame;
                                    _4563 = tex2Daa12x(tex, param_18, param_19, param_20);
                                }
                                else
                                {
                                    highp vec3 _4577;
                                    if (aa_level < 19.5)
                                    {
                                        highp vec2 param_21 = tex_uv;
                                        highp mat2 param_22 = pixel_to_tex_uv;
                                        highp float param_23 = frame;
                                        _4577 = tex2Daa16x(tex, param_21, param_22, param_23);
                                    }
                                    else
                                    {
                                        highp vec3 _4591;
                                        if (aa_level < 23.5)
                                        {
                                            highp vec2 param_24 = tex_uv;
                                            highp mat2 param_25 = pixel_to_tex_uv;
                                            highp float param_26 = frame;
                                            _4591 = tex2Daa20x(tex, param_24, param_25, param_26);
                                        }
                                        else
                                        {
                                            highp vec3 _4605;
                                            if (aa_level < 253.5)
                                            {
                                                highp vec2 param_27 = tex_uv;
                                                highp mat2 param_28 = pixel_to_tex_uv;
                                                highp float param_29 = frame;
                                                _4605 = tex2Daa24x(tex, param_27, param_28, param_29);
                                            }
                                            else
                                            {
                                                highp vec3 _4619;
                                                if (aa_level < 254.5)
                                                {
                                                    highp vec2 param_30 = tex_uv;
                                                    highp mat2 param_31 = pixel_to_tex_uv;
                                                    highp float param_32 = frame;
                                                    _4619 = tex2Daa_debug_16x_regular(tex, param_30, param_31, param_32);
                                                }
                                                else
                                                {
                                                    highp vec2 param_33 = tex_uv;
                                                    highp mat2 param_34 = pixel_to_tex_uv;
                                                    highp float param_35 = frame;
                                                    _4619 = tex2Daa_debug_dynamic(tex, param_33, param_34, param_35);
                                                }
                                                _4605 = _4619;
                                            }
                                            _4591 = _4605;
                                        }
                                        _4577 = _4591;
                                    }
                                    _4563 = _4577;
                                }
                                _4549 = _4563;
                            }
                            _4535 = _4549;
                        }
                        _4522 = _4535;
                    }
                    _4509 = _4522;
                }
                _4496 = _4509;
            }
            _4485 = _4496;
        }
        _4475 = _4485;
    }
    return _4475;
}

highp vec4 royaleAASampler(highp sampler2D tex, highp vec2 coord, highp vec2 inputSize, highp vec2 outputSize)
{
    highp vec2 invOutputSize = vec2(1.0) / outputSize;
    highp vec2 invInputSize = vec2(1.0) / inputSize;
    highp mat2 pixel_to_video_uv = mat2(vec2(invOutputSize.x, 0.0), vec2(0.0, invOutputSize.y));
    highp vec2 param = (inputSize * invInputSize) / vec2(1.0);
    highp mat2 param_1 = pixel_to_video_uv;
    highp mat2 pixel_to_tex_uv = mul_scale(param, param_1);
    highp vec2 param_2 = coord;
    highp mat2 param_3 = pixel_to_tex_uv;
    highp float param_4 = 1.0;
    return vec4(tex2Daa(tex, param_2, param_3, param_4), 1.0);
}

void main()
{
    vAngleStrength = vec2(params.vAngleStrengthX, params.vAngleStrengthY);
    pinPhaseStrength = vec2(params.pinPhaseStrengthX, params.pinPhaseStrengthY);
    pinCushionStrength = vec2(params.pinCushionStrengthX, params.pinCushionStrengthY);
    aa_level = 12.0;
    aa_filter = 0.0;
    aa_temporal = false;
    aa_pixel_diameter = 1.0;
    aa_lanczos_lobes = 3.0;
    aa_gauss_support = 1.0 / aa_pixel_diameter;
    aa_tent_support = 1.0 / aa_pixel_diameter;
    highp vec2 _248;
    if (aa_filter < 5.5)
    {
        _248 = vec2(1.0);
    }
    else
    {
        highp vec2 _256;
        if (aa_filter < 8.5)
        {
            _256 = vec2(1.0, 0.0);
        }
        else
        {
            highp vec2 _264;
            if (aa_filter < 9.5)
            {
                _264 = vec2(1.0, 1.0 / aa_lanczos_lobes);
            }
            else
            {
                _264 = vec2(1.0);
            }
            _256 = _264;
        }
        _248 = _256;
    }
    aa_xy_axis_importance = _248;
    aa_cubic_c = 0.5;
    aa_gauss_sigma = 0.5 / aa_pixel_diameter;
    ntsc_gamma = 2.2000000476837158203125;
    pal_gamma = 2.7999999523162841796875;
    crt_reference_gamma_high = 2.5;
    crt_reference_gamma_low = 2.349999904632568359375;
    lcd_reference_gamma = 2.5;
    crt_office_gamma = 2.2000000476837158203125;
    lcd_office_gamma = 2.2000000476837158203125;
    assume_opaque_alpha = false;
    linearize_input = false;
    gamma_encode_output = false;
    gamma_aware_bilinear = !linearize_input;
    aa_box_support = 0.5;
    aa_cubic_support = 2.0;
    highp vec2 uv = vTexCoord;
    highp vec2 param = uv;
    highp vec2 param_1 = pinPhaseStrength;
    highp vec2 _4722 = applyPinPhase(param, param_1);
    uv = _4722;
    highp vec2 param_2 = uv;
    highp vec2 param_3 = pinCushionStrength;
    highp vec2 _4727 = pincushionWarp(param_2, param_3);
    uv = _4727;
    highp vec2 param_4 = uv;
    highp vec2 param_5 = vAngleStrength;
    highp vec2 _4732 = applyVAngle(param_4, param_5);
    uv = _4732;
    highp vec2 hold = uv;
    highp float param_6 = uv.y;
    highp float param_7 = params.scurveStrengthY;
    highp float param_8 = params.inflectionY;
    highp float _4746 = sCorrection(param_6, param_7, param_8);
    uv.y = _4746;
    highp float param_9 = uv.x;
    highp float param_10 = params.scurveStrengthX;
    highp float param_11 = params.inflectionX;
    highp float _4759 = sCorrection(param_9, param_10, param_11);
    uv.x = _4759;
    highp vec2 param_12 = uv;
    highp vec2 param_13 = params.SourceSize.xy;
    highp vec2 param_14 = params.OutputSize.xy;
    FragColor = vec4(royaleAASampler(Source, param_12, param_13, param_14).xyz, 1.0);
    bool _4784 = hold.y > 1.0;
    bool _4791;
    if (!_4784)
    {
        _4791 = hold.y < 0.0;
    }
    else
    {
        _4791 = _4784;
    }
    FragColor *= (_4791 ? 0.0 : 1.0);
    bool _4797 = hold.x > 1.0;
    bool _4804;
    if (!_4797)
    {
        _4804 = hold.x < 0.0;
    }
    else
    {
        _4804 = _4797;
    }
    FragColor *= (_4804 ? 0.0 : 1.0);
}

