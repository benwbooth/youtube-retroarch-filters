#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp float aa_subpixel_r_offset_x_runtime;
    highp float aa_subpixel_r_offset_y_runtime;
    highp float aa_cubic_c;
    highp float aa_gauss_sigma;
    highp float geom_mode_runtime;
    highp float geom_radius;
    highp float geom_view_dist;
    highp float geom_tilt_angle_x;
    highp float geom_tilt_angle_y;
    highp float geom_aspect_ratio_x;
    highp float geom_aspect_ratio_y;
    highp float geom_overscan_x;
    highp float geom_overscan_y;
    highp float border_size;
    highp float border_darkness;
    highp float border_compress;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp vec4 MASKED_SCANLINESSize;
    highp vec4 HALATION_BLURSize;
    highp vec4 BRIGHTPASSSize;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec4 geom_aspect_and_overscan;
in highp vec4 video_and_texture_size_inv;
in highp vec3 global_to_local_row0;
in highp vec3 global_to_local_row1;
in highp vec3 global_to_local_row2;
in highp vec2 tex_uv;
in highp vec3 eye_pos_local;
in highp vec2 output_size_inv;
layout(location = 0) out highp vec4 FragColor;
highp float crt_gamma_static;
highp float lcd_gamma_static;
highp float levels_contrast_static;
highp float levels_autodim_temp;
highp float halation_weight_static;
highp float diffusion_weight_static;
highp float bloom_underestimate_levels_static;
highp float bloom_excess_static;
highp float bloom_approx_filter_static;
highp float beam_num_scanlines;
bool beam_generalized_gaussian;
highp float beam_antialias_level;
highp float beam_min_sigma_static;
highp float beam_max_sigma_static;
highp float beam_spot_shape_function;
highp float beam_spot_power_static;
highp float beam_min_shape_static;
highp float beam_max_shape_static;
highp float beam_shape_power_static;
highp float beam_horiz_filter_static;
highp float beam_horiz_sigma_static;
highp float beam_horiz_linear_rgb_weight_static;
bool beam_misconvergence;
highp vec2 convergence_offsets_r_static;
highp vec2 convergence_offsets_g_static;
highp vec2 convergence_offsets_b_static;
bool interlace_detect_static;
bool interlace_1080i_static;
bool interlace_bff_static;
highp vec2 aa_subpixel_r_offset_static;
highp float aa_cubic_c_static;
highp float aa_gauss_sigma_static;
highp float mask_type_static;
highp float mask_sample_mode_static;
highp float mask_specify_num_triads_static;
highp float mask_triad_size_desired_static;
highp float mask_num_triads_desired_static;
highp float mask_sinc_lobes;
highp float mask_min_allowed_triad_size;
highp float geom_mode_static;
highp float geom_radius_static;
highp float geom_view_dist_static;
highp vec2 geom_tilt_angle_static;
highp float geom_aspect_ratio_static;
highp vec2 geom_overscan_static;
bool geom_force_correct_tangent_matrix;
highp float border_size_static;
highp float border_darkness_static;
highp float border_compress_static;
highp float bloom_approx_size_x;
highp float bloom_approx_size_x_for_fake;
highp vec2 mask_resize_viewport_scale;
highp float geom_max_aspect_ratio;
highp vec2 mask_texture_small_size;
highp vec2 mask_texture_large_size;
highp float mask_triads_per_tile;
highp float mask_grille14_avg_color;
highp float mask_grille15_avg_color;
highp float mask_slot_avg_color;
highp float mask_shadow_avg_color;
highp float mask_grille_avg_color;
highp float bloom_approx_filter;
highp vec2 mask_resize_src_lut_size;
highp float max_aa_base_pixel_border;
highp float max_aniso_pixel_border;
highp float max_tiled_pixel_border;
highp float max_mask_texel_border;
highp float max_mask_tile_border;
highp float mask_resize_num_tiles;
highp float mask_start_texels;
highp float mask_resize_num_triads;
highp vec2 min_allowed_viewport_triads;
highp float pi;
highp float under_half;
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
highp float aa_box_support;
highp float aa_cubic_support;
highp float gba_gamma;
highp float crt_gamma;
highp float lcd_gamma;
highp float levels_contrast;
highp float halation_weight;
highp float diffusion_weight;
highp float bloom_underestimate_levels;
highp float bloom_excess;
highp float beam_min_sigma;
highp float beam_max_sigma;
highp float beam_spot_power;
highp float beam_min_shape;
highp float beam_max_shape;
highp float beam_shape_power;
highp float beam_horiz_filter;
highp float beam_horiz_sigma;
highp float beam_horiz_linear_rgb_weight;
highp float convergence_offset_x_r;
highp float convergence_offset_x_g;
highp float convergence_offset_x_b;
highp float convergence_offset_y_r;
highp float convergence_offset_y_g;
highp float convergence_offset_y_b;
highp float mask_type;
highp float mask_sample_mode_desired;
highp float mask_specify_num_triads;
highp float mask_triad_size_desired;
highp float mask_num_triads_desired;
highp float border_size;
highp float border_darkness;
highp float border_compress;
bool interlace_detect;
bool interlace_bff;
bool interlace_1080i;
highp float aa_cubic_b;
highp float cubic_branch1_x3_coeff;
highp float cubic_branch1_x2_coeff;
highp float cubic_branch1_x0_coeff;
highp float cubic_branch2_x3_coeff;
highp float cubic_branch2_x2_coeff;
highp float cubic_branch2_x1_coeff;
highp float cubic_branch2_x0_coeff;

highp vec2 quadratic_solve(highp float a, highp float b_over_2, highp float c)
{
    highp float discriminant = (b_over_2 * b_over_2) - (a * c);
    highp float solution0 = c / ((-b_over_2) + sqrt(discriminant));
    return vec2(solution0, discriminant);
}

highp vec2 intersect_sphere(highp vec3 view_vec, highp vec3 eye_pos_vec)
{
    highp float a = dot(view_vec, view_vec);
    highp float b_over_2 = dot(view_vec, eye_pos_vec);
    highp float c = dot(eye_pos_vec, eye_pos_vec) - (global.geom_radius * global.geom_radius);
    highp float param = a;
    highp float param_1 = b_over_2;
    highp float param_2 = c;
    return quadratic_solve(param, param_1, param_2);
}

highp vec2 intersect_cylinder(highp vec3 view_vec, highp vec3 eye_pos_vec)
{
    highp vec3 cylinder_top_vec = vec3(0.0, global.geom_radius, 0.0);
    highp vec3 cylinder_axis_vec = vec3(0.0, 1.0, 0.0);
    highp vec3 top_to_eye_vec = eye_pos_vec - cylinder_top_vec;
    highp vec3 axis_x_view = cross(cylinder_axis_vec, view_vec);
    highp vec3 axis_x_top_to_eye = cross(cylinder_axis_vec, top_to_eye_vec);
    highp float a = dot(axis_x_view, axis_x_view);
    highp float b_over_2 = dot(axis_x_top_to_eye, axis_x_view);
    highp float c = dot(axis_x_top_to_eye, axis_x_top_to_eye) - (global.geom_radius * global.geom_radius);
    highp float param = a;
    highp float param_1 = b_over_2;
    highp float param_2 = c;
    return quadratic_solve(param, param_1, param_2);
}

highp vec2 intersect(highp vec3 view_vec_local, highp vec3 eye_pos_local_1, highp float geom_mode)
{
    highp vec2 _4960;
    if (geom_mode < 2.5)
    {
        highp vec3 param = view_vec_local;
        highp vec3 param_1 = eye_pos_local_1;
        _4960 = intersect_sphere(param, param_1);
    }
    else
    {
        highp vec3 param_2 = view_vec_local;
        highp vec3 param_3 = eye_pos_local_1;
        _4960 = intersect_cylinder(param_2, param_3);
    }
    return _4960;
}

highp vec2 sphere_xyz_to_uv(highp vec3 intersection_pos_local, highp vec2 geom_aspect)
{
    highp vec3 image_center_pos_local = vec3(0.0, 0.0, global.geom_radius);
    highp float cp_len = length(cross(intersection_pos_local, image_center_pos_local));
    highp float dp = dot(intersection_pos_local, image_center_pos_local);
    highp float angle_from_image_center = atan(cp_len, dp);
    highp float arc_len = angle_from_image_center * global.geom_radius;
    highp vec2 square_uv_unit = normalize(vec2(intersection_pos_local.x, -intersection_pos_local.y));
    highp vec2 square_uv = square_uv_unit * arc_len;
    highp vec2 video_uv = square_uv / geom_aspect;
    return video_uv;
}

highp vec2 sphere_alt_xyz_to_uv(highp vec3 intersection_pos_local, highp vec2 geom_aspect)
{
    highp vec2 angle_from_image_center = atan(vec2(intersection_pos_local.x, -intersection_pos_local.y), intersection_pos_local.zz);
    highp vec2 signed_arc_len = angle_from_image_center * global.geom_radius;
    highp vec2 video_uv = signed_arc_len / geom_aspect;
    return video_uv;
}

highp vec2 cylinder_xyz_to_uv(highp vec3 intersection_pos_local, highp vec2 geom_aspect)
{
    highp float angle_from_image_center = atan(intersection_pos_local.x, intersection_pos_local.z);
    highp float signed_arc_len = angle_from_image_center * global.geom_radius;
    highp vec2 square_uv = vec2(signed_arc_len, -intersection_pos_local.y);
    highp vec2 video_uv = square_uv / geom_aspect;
    return video_uv;
}

highp vec2 xyz_to_uv(highp vec3 intersection_pos_local, highp vec2 geom_aspect, highp float geom_mode)
{
    highp vec2 _4979;
    if (geom_mode < 1.5)
    {
        highp vec3 param = intersection_pos_local;
        highp vec2 param_1 = geom_aspect;
        _4979 = sphere_xyz_to_uv(param, param_1);
    }
    else
    {
        highp vec2 _4990;
        if (geom_mode < 2.5)
        {
            highp vec3 param_2 = intersection_pos_local;
            highp vec2 param_3 = geom_aspect;
            _4990 = sphere_alt_xyz_to_uv(param_2, param_3);
        }
        else
        {
            highp vec3 param_4 = intersection_pos_local;
            highp vec2 param_5 = geom_aspect;
            _4990 = cylinder_xyz_to_uv(param_4, param_5);
        }
        _4979 = _4990;
    }
    return _4979;
}

highp vec2 view_vec_to_uv(highp vec3 view_vec_local, highp vec3 eye_pos_local_1, highp vec2 geom_aspect, highp float geom_mode, out highp vec3 intersection_pos)
{
    highp vec3 param = view_vec_local;
    highp vec3 param_1 = eye_pos_local_1;
    highp float param_2 = geom_mode;
    highp vec2 intersect_dist_and_discriminant = intersect(param, param_1, param_2);
    highp vec3 intersection_pos_local = eye_pos_local_1 + (view_vec_local * intersect_dist_and_discriminant.x);
    intersection_pos = intersection_pos_local;
    highp vec2 _5028;
    if (intersect_dist_and_discriminant.y > 0.004999999888241291046142578125)
    {
        highp vec3 param_3 = intersection_pos_local;
        highp vec2 param_4 = geom_aspect;
        highp float param_5 = geom_mode;
        _5028 = xyz_to_uv(param_3, param_4, param_5);
    }
    else
    {
        _5028 = vec2(1.0);
    }
    return _5028;
}

highp mat3 get_pixel_to_object_matrix(highp mat3 global_to_local, highp vec3 eye_pos_local_1, highp vec3 view_vec_global, highp vec3 intersection_pos_local, highp vec3 normal, highp vec2 output_size_inv_1)
{
    highp vec3 pos = intersection_pos_local;
    highp vec3 eye_pos = eye_pos_local_1;
    highp vec3 view_vec_right_global = view_vec_global + vec3(output_size_inv_1.x, 0.0, 0.0);
    highp vec3 view_vec_down_global = view_vec_global + vec3(0.0, -output_size_inv_1.y, 0.0);
    highp vec3 view_vec_right_local = view_vec_right_global * global_to_local;
    highp vec3 view_vec_down_local = view_vec_down_global * global_to_local;
    highp vec3 intersection_vec_dot_normal = vec3(dot(pos - eye_pos, normal), dot(pos - eye_pos, normal), dot(pos - eye_pos, normal));
    highp vec3 right_pos = eye_pos + ((intersection_vec_dot_normal / vec3(dot(view_vec_right_local, normal))) * view_vec_right_local);
    highp vec3 down_pos = eye_pos + ((intersection_vec_dot_normal / vec3(dot(view_vec_down_local, normal))) * view_vec_down_local);
    highp vec3 object_right_vec = right_pos - pos;
    highp vec3 object_down_vec = down_pos - pos;
    highp mat3 pixel_to_object = mat3(vec3(object_right_vec.x, object_down_vec.x, 0.0), vec3(object_right_vec.y, object_down_vec.y, 0.0), vec3(object_right_vec.z, object_down_vec.z, 0.0));
    return pixel_to_object;
}

highp mat3 get_object_to_tangent_matrix(highp vec3 intersection_pos_local, highp vec3 normal, highp vec2 geom_aspect, highp float geom_mode)
{
    highp vec3 pos = intersection_pos_local;
    highp vec3 x_vec = vec3(1.0, 0.0, 0.0);
    highp vec3 y_vec = vec3(0.0, 1.0, 0.0);
    highp vec3 cotangent_unscaled;
    highp vec3 cobitangent_unscaled;
    if (geom_mode < 1.5)
    {
        cotangent_unscaled = normalize(cross(y_vec, pos)) * geom_aspect.y;
        cobitangent_unscaled = normalize(cross(x_vec, pos)) * geom_aspect.x;
    }
    else
    {
        if (geom_mode < 2.5)
        {
            highp vec3 tangent = normalize(cross(y_vec, vec3(pos.x, 0.0, pos.z))) * geom_aspect.x;
            highp vec3 bitangent = normalize(cross(x_vec, vec3(0.0, pos.yz))) * geom_aspect.y;
            cotangent_unscaled = cross(normal, bitangent);
            cobitangent_unscaled = cross(tangent, normal);
        }
        else
        {
            cotangent_unscaled = cross(y_vec, normal) * geom_aspect.y;
            cobitangent_unscaled = vec3(0.0, -geom_aspect.x, 0.0);
        }
    }
    highp vec3 computed_normal = cross(cobitangent_unscaled, cotangent_unscaled);
    highp float inv_determinant = inversesqrt(dot(computed_normal, computed_normal));
    highp vec3 cotangent = cotangent_unscaled * inv_determinant;
    highp vec3 cobitangent = cobitangent_unscaled * inv_determinant;
    highp mat3 object_to_tangent = mat3(vec3(cotangent), vec3(cobitangent), vec3(normal));
    return object_to_tangent;
}

highp vec2 get_curved_video_uv_coords_and_tangent_matrix(highp vec2 flat_video_uv, highp vec3 eye_pos_local_1, highp vec2 output_size_inv_1, highp vec2 geom_aspect, highp float geom_mode, highp mat3 global_to_local, out highp mat2 pixel_to_tangent_video_uv)
{
    highp vec2 view_uv = (flat_video_uv - vec2(0.5)) * geom_aspect;
    highp vec3 view_vec_global = vec3(view_uv.x, -view_uv.y, -global.geom_view_dist);
    highp vec3 view_vec_local = view_vec_global * global_to_local;
    highp vec3 param = view_vec_local;
    highp vec3 param_1 = eye_pos_local_1;
    highp vec2 param_2 = geom_aspect;
    highp float param_3 = geom_mode;
    highp vec3 param_4;
    highp vec2 _5274 = view_vec_to_uv(param, param_1, param_2, param_3, param_4);
    highp vec3 pos = param_4;
    highp vec2 centered_uv = _5274;
    highp vec2 video_uv = centered_uv + vec2(0.5);
    if (geom_force_correct_tangent_matrix)
    {
        highp vec3 _5285;
        if (geom_mode < 2.5)
        {
            _5285 = pos;
        }
        else
        {
            _5285 = vec3(pos.x, 0.0, pos.z);
        }
        highp vec3 normal_base = _5285;
        highp vec3 normal = normalize(normal_base);
        highp mat3 param_5 = global_to_local;
        highp vec3 param_6 = eye_pos_local_1;
        highp vec3 param_7 = view_vec_global;
        highp vec3 param_8 = pos;
        highp vec3 param_9 = normal;
        highp vec2 param_10 = output_size_inv_1;
        highp mat3 pixel_to_object = get_pixel_to_object_matrix(param_5, param_6, param_7, param_8, param_9, param_10);
        highp vec3 param_11 = pos;
        highp vec3 param_12 = normal;
        highp vec2 param_13 = geom_aspect;
        highp float param_14 = geom_mode;
        highp mat3 object_to_tangent = get_object_to_tangent_matrix(param_11, param_12, param_13, param_14);
        highp mat3 pixel_to_tangent3x3 = pixel_to_object * object_to_tangent;
        pixel_to_tangent_video_uv = mat2(vec2(pixel_to_tangent3x3[0].x, pixel_to_tangent3x3[0].y), vec2(pixel_to_tangent3x3[1].x, pixel_to_tangent3x3[1].y));
    }
    else
    {
        pixel_to_tangent_video_uv = mat2(vec2(output_size_inv_1.x, 0.0), vec2(0.0, output_size_inv_1.y));
    }
    return video_uv;
}

highp mat2 mul_scale(highp vec2 scale, highp mat2 matrix)
{
    highp vec4 temp_matrix = vec4(matrix[0].x, matrix[0].y, matrix[1].x, matrix[1].y) * scale.xxyy;
    return mat2(vec2(temp_matrix.x, temp_matrix.y), vec2(temp_matrix.z, temp_matrix.w));
}

highp vec2 get_aa_subpixel_r_offset()
{
    return vec2(0.0);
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

highp vec3 tex2Daa_subpixel_weights_only(highp sampler2D tex, highp vec2 tex_uv_1, highp mat2 pixel_to_tex_uv)
{
    highp vec2 aa_r_offset = get_aa_subpixel_r_offset();
    highp vec2 aa_r_offset_uv_offset = aa_r_offset * pixel_to_tex_uv;
    highp vec2 param = tex_uv_1;
    highp float color_g = tex2D_linearize(tex, param).y;
    highp vec2 param_1 = tex_uv_1 + aa_r_offset_uv_offset;
    highp float color_r = tex2D_linearize(tex, param_1).x;
    highp vec2 param_2 = tex_uv_1 - aa_r_offset_uv_offset;
    highp float color_b = tex2D_linearize(tex, param_2).z;
    return vec3(color_r, color_g, color_b);
}

void assign_aa_cubic_constants()
{
    if ((aa_filter > 5.5) && (aa_filter < 7.5))
    {
        aa_cubic_b = 1.0 - (2.0 * aa_cubic_c);
        cubic_branch1_x3_coeff = (12.0 - (9.0 * aa_cubic_b)) - (6.0 * aa_cubic_c);
        cubic_branch1_x2_coeff = ((-18.0) + (12.0 * aa_cubic_b)) + (6.0 * aa_cubic_c);
        cubic_branch1_x0_coeff = 6.0 - (2.0 * aa_cubic_b);
        cubic_branch2_x3_coeff = (-aa_cubic_b) - (6.0 * aa_cubic_c);
        cubic_branch2_x2_coeff = (6.0 * aa_cubic_b) + (30.0 * aa_cubic_c);
        cubic_branch2_x1_coeff = ((-12.0) * aa_cubic_b) - (48.0 * aa_cubic_c);
        cubic_branch2_x0_coeff = (8.0 * aa_cubic_b) + (24.0 * aa_cubic_c);
    }
}

highp vec4 get_subpixel_support_diam_and_final_axis_importance()
{
    highp float _734;
    if (aa_filter < 1.5)
    {
        _734 = aa_box_support;
    }
    else
    {
        highp float _741;
        if (aa_filter < 3.5)
        {
            _741 = aa_tent_support;
        }
        else
        {
            highp float _748;
            if (aa_filter < 5.5)
            {
                _748 = aa_gauss_support;
            }
            else
            {
                highp float _755;
                if (aa_filter < 7.5)
                {
                    _755 = aa_cubic_support;
                }
                else
                {
                    _755 = (aa_filter < 9.5) ? aa_lanczos_lobes : aa_box_support;
                }
                _748 = _755;
            }
            _741 = _748;
        }
        _734 = _741;
    }
    highp float base_support_radius = _734;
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
    highp float abs_dist = abs(dist);
    highp float _865;
    if (abs_dist < 1.0)
    {
        _865 = ((((cubic_branch1_x3_coeff * abs_dist) + cubic_branch1_x2_coeff) * abs_dist) * abs_dist) + cubic_branch1_x0_coeff;
    }
    else
    {
        highp float _882;
        if (abs_dist < 2.0)
        {
            _882 = (((((cubic_branch2_x3_coeff * abs_dist) + cubic_branch2_x2_coeff) * abs_dist) + cubic_branch2_x1_coeff) * abs_dist) + cubic_branch2_x0_coeff;
        }
        else
        {
            _882 = 0.0;
        }
        _865 = _882;
    }
    return _865 / 6.0;
}

highp vec2 eval_sinc_filter(highp vec2 offset)
{
    highp vec2 pi_offset = offset * pi;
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
    highp float param = pi * dist;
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

highp vec3 tex2Daa4x(highp sampler2D tex, highp vec2 tex_uv_1, highp mat2 pixel_to_tex_uv, highp float frame)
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
    highp mat2 _1409 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_1409[0], _1409[1]);
    highp float param_4 = frame;
    highp vec2 frame_sign = get_frame_sign(param_4);
    highp vec2 uv_offset0 = (xy_offset0 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset1 = (xy_offset1 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 param_5 = tex_uv_1 + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_5).xyz;
    highp vec2 param_6 = tex_uv_1 + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_6).xyz;
    highp vec2 param_7 = tex_uv_1 - uv_offset1;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_7).xyz;
    highp vec2 param_8 = tex_uv_1 - uv_offset0;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_8).xyz;
    return w_sum_inv * ((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3));
}

highp vec3 tex2Daa5x(highp sampler2D tex, highp vec2 tex_uv_1, highp mat2 pixel_to_tex_uv, highp float frame)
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
    highp mat2 _1555 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_1555[0], _1555[1]);
    highp float param_6 = frame;
    highp vec2 frame_sign = get_frame_sign(param_6);
    highp vec2 uv_offset0 = (xy_offset0 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset1 = (xy_offset1 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 param_7 = tex_uv_1 + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_7).xyz;
    highp vec2 param_8 = tex_uv_1 + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_8).xyz;
    highp vec2 param_9 = tex_uv_1;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_9).xyz;
    highp vec2 param_10 = tex_uv_1 - uv_offset1;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_10).xyz;
    highp vec2 param_11 = tex_uv_1 - uv_offset0;
    highp vec3 sample4 = tex2Daa_tiled_linearize(tex, param_11).xyz;
    return w_sum_inv * (((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3)) + (w4 * sample4));
}

highp vec3 tex2Daa6x(highp sampler2D tex, highp vec2 tex_uv_1, highp mat2 pixel_to_tex_uv, highp float frame)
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
    highp mat2 _1716 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_1716[0], _1716[1]);
    highp float param_6 = frame;
    highp vec2 frame_sign = get_frame_sign(param_6);
    highp vec2 uv_offset0 = (xy_offset0 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset1 = (xy_offset1 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset2 = (xy_offset2 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 param_7 = tex_uv_1 + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_7).xyz;
    highp vec2 param_8 = tex_uv_1 + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_8).xyz;
    highp vec2 param_9 = tex_uv_1 + uv_offset2;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_9).xyz;
    highp vec2 param_10 = tex_uv_1 - uv_offset2;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_10).xyz;
    highp vec2 param_11 = tex_uv_1 - uv_offset1;
    highp vec3 sample4 = tex2Daa_tiled_linearize(tex, param_11).xyz;
    highp vec2 param_12 = tex_uv_1 - uv_offset0;
    highp vec3 sample5 = tex2Daa_tiled_linearize(tex, param_12).xyz;
    return w_sum_inv * ((((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3)) + (w4 * sample4)) + (w5 * sample5));
}

highp vec3 tex2Daa7x(highp sampler2D tex, highp vec2 tex_uv_1, highp mat2 pixel_to_tex_uv, highp float frame)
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
    highp mat2 _1908 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_1908[0], _1908[1]);
    highp float param_8 = frame;
    highp vec2 frame_sign = get_frame_sign(param_8);
    highp vec2 uv_offset0 = (xy_offset0 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset1 = (xy_offset1 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset2 = (xy_offset2 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 param_9 = tex_uv_1 + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_9).xyz;
    highp vec2 param_10 = tex_uv_1 + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_10).xyz;
    highp vec2 param_11 = tex_uv_1 + uv_offset2;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_11).xyz;
    highp vec2 param_12 = tex_uv_1;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_12).xyz;
    highp vec2 param_13 = tex_uv_1 - uv_offset2;
    highp vec3 sample4 = tex2Daa_tiled_linearize(tex, param_13).xyz;
    highp vec2 param_14 = tex_uv_1 - uv_offset1;
    highp vec3 sample5 = tex2Daa_tiled_linearize(tex, param_14).xyz;
    highp vec2 param_15 = tex_uv_1 - uv_offset0;
    highp vec3 sample6 = tex2Daa_tiled_linearize(tex, param_15).xyz;
    return w_sum_inv * (((((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3)) + (w4 * sample4)) + (w5 * sample5)) + (w6 * sample6));
}

highp vec3 tex2Daa8x(highp sampler2D tex, highp vec2 tex_uv_1, highp mat2 pixel_to_tex_uv, highp float frame)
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
    highp mat2 _2112 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_2112[0], _2112[1]);
    highp float param_8 = frame;
    highp vec2 frame_sign = get_frame_sign(param_8);
    highp vec2 uv_offset0 = (xy_offset0 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset1 = (xy_offset1 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset2 = (xy_offset2 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset3 = (xy_offset3 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 param_9 = tex_uv_1 + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_9).xyz;
    highp vec2 param_10 = tex_uv_1 + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_10).xyz;
    highp vec2 param_11 = tex_uv_1 + uv_offset2;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_11).xyz;
    highp vec2 param_12 = tex_uv_1 + uv_offset3;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_12).xyz;
    highp vec2 param_13 = tex_uv_1 - uv_offset3;
    highp vec3 sample4 = tex2Daa_tiled_linearize(tex, param_13).xyz;
    highp vec2 param_14 = tex_uv_1 - uv_offset2;
    highp vec3 sample5 = tex2Daa_tiled_linearize(tex, param_14).xyz;
    highp vec2 param_15 = tex_uv_1 - uv_offset1;
    highp vec3 sample6 = tex2Daa_tiled_linearize(tex, param_15).xyz;
    highp vec2 param_16 = tex_uv_1 - uv_offset0;
    highp vec3 sample7 = tex2Daa_tiled_linearize(tex, param_16).xyz;
    return w_sum_inv * ((((((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3)) + (w4 * sample4)) + (w5 * sample5)) + (w6 * sample6)) + (w7 * sample7));
}

highp vec3 tex2Daa12x(highp sampler2D tex, highp vec2 tex_uv_1, highp mat2 pixel_to_tex_uv, highp float frame)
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
    highp mat2 _2372 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_2372[0], _2372[1]);
    highp float param_12 = frame;
    highp vec2 frame_sign = get_frame_sign(param_12);
    highp vec2 uv_offset0 = (xy_offset0 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset1 = (xy_offset1 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset2 = (xy_offset2 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset3 = (xy_offset3 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset4 = (xy_offset4 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 uv_offset5 = (xy_offset5 * frame_sign) * true_pixel_to_tex_uv;
    highp vec2 param_13 = tex_uv_1 + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_13).xyz;
    highp vec2 param_14 = tex_uv_1 + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_14).xyz;
    highp vec2 param_15 = tex_uv_1 + uv_offset2;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_15).xyz;
    highp vec2 param_16 = tex_uv_1 + uv_offset3;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_16).xyz;
    highp vec2 param_17 = tex_uv_1 + uv_offset4;
    highp vec3 sample4 = tex2Daa_tiled_linearize(tex, param_17).xyz;
    highp vec2 param_18 = tex_uv_1 + uv_offset5;
    highp vec3 sample5 = tex2Daa_tiled_linearize(tex, param_18).xyz;
    highp vec2 param_19 = tex_uv_1 - uv_offset5;
    highp vec3 sample6 = tex2Daa_tiled_linearize(tex, param_19).xyz;
    highp vec2 param_20 = tex_uv_1 - uv_offset4;
    highp vec3 sample7 = tex2Daa_tiled_linearize(tex, param_20).xyz;
    highp vec2 param_21 = tex_uv_1 - uv_offset3;
    highp vec3 sample8 = tex2Daa_tiled_linearize(tex, param_21).xyz;
    highp vec2 param_22 = tex_uv_1 - uv_offset2;
    highp vec3 sample9 = tex2Daa_tiled_linearize(tex, param_22).xyz;
    highp vec2 param_23 = tex_uv_1 - uv_offset1;
    highp vec3 sample10 = tex2Daa_tiled_linearize(tex, param_23).xyz;
    highp vec2 param_24 = tex_uv_1 - uv_offset0;
    highp vec3 sample11 = tex2Daa_tiled_linearize(tex, param_24).xyz;
    return w_sum_inv * ((((((((((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3)) + (w4 * sample4)) + (w5 * sample5)) + (w6 * sample6)) + (w7 * sample7)) + (w8 * sample8)) + (w9 * sample9)) + (w10 * sample10)) + (w11 * sample11));
}

highp vec3 tex2Daa16x(highp sampler2D tex, highp vec2 tex_uv_1, highp mat2 pixel_to_tex_uv, highp float frame)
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
    highp mat2 _2722 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_2722[0], _2722[1]);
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
    highp vec2 param_17 = tex_uv_1 + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_17).xyz;
    highp vec2 param_18 = tex_uv_1 + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_18).xyz;
    highp vec2 param_19 = tex_uv_1 + uv_offset2;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_19).xyz;
    highp vec2 param_20 = tex_uv_1 + uv_offset3;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_20).xyz;
    highp vec2 param_21 = tex_uv_1 + uv_offset4;
    highp vec3 sample4 = tex2Daa_tiled_linearize(tex, param_21).xyz;
    highp vec2 param_22 = tex_uv_1 + uv_offset5;
    highp vec3 sample5 = tex2Daa_tiled_linearize(tex, param_22).xyz;
    highp vec2 param_23 = tex_uv_1 + uv_offset6;
    highp vec3 sample6 = tex2Daa_tiled_linearize(tex, param_23).xyz;
    highp vec2 param_24 = tex_uv_1 + uv_offset7;
    highp vec3 sample7 = tex2Daa_tiled_linearize(tex, param_24).xyz;
    highp vec2 param_25 = tex_uv_1 - uv_offset7;
    highp vec3 sample8 = tex2Daa_tiled_linearize(tex, param_25).xyz;
    highp vec2 param_26 = tex_uv_1 - uv_offset6;
    highp vec3 sample9 = tex2Daa_tiled_linearize(tex, param_26).xyz;
    highp vec2 param_27 = tex_uv_1 - uv_offset5;
    highp vec3 sample10 = tex2Daa_tiled_linearize(tex, param_27).xyz;
    highp vec2 param_28 = tex_uv_1 - uv_offset4;
    highp vec3 sample11 = tex2Daa_tiled_linearize(tex, param_28).xyz;
    highp vec2 param_29 = tex_uv_1 - uv_offset3;
    highp vec3 sample12 = tex2Daa_tiled_linearize(tex, param_29).xyz;
    highp vec2 param_30 = tex_uv_1 - uv_offset2;
    highp vec3 sample13 = tex2Daa_tiled_linearize(tex, param_30).xyz;
    highp vec2 param_31 = tex_uv_1 - uv_offset1;
    highp vec3 sample14 = tex2Daa_tiled_linearize(tex, param_31).xyz;
    highp vec2 param_32 = tex_uv_1 - uv_offset0;
    highp vec3 sample15 = tex2Daa_tiled_linearize(tex, param_32).xyz;
    return w_sum_inv * ((((((((((((((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3)) + (w4 * sample4)) + (w5 * sample5)) + (w6 * sample6)) + (w7 * sample7)) + (w8 * sample8)) + (w9 * sample9)) + (w10 * sample10)) + (w11 * sample11)) + (w12 * sample12)) + (w13 * sample13)) + (w14 * sample14)) + (w15 * sample15));
}

highp vec3 tex2Daa20x(highp sampler2D tex, highp vec2 tex_uv_1, highp mat2 pixel_to_tex_uv, highp float frame)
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
    highp mat2 _3163 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_3163[0], _3163[1]);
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
    highp vec2 param_21 = tex_uv_1 + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_21).xyz;
    highp vec2 param_22 = tex_uv_1 + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_22).xyz;
    highp vec2 param_23 = tex_uv_1 + uv_offset2;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_23).xyz;
    highp vec2 param_24 = tex_uv_1 + uv_offset3;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_24).xyz;
    highp vec2 param_25 = tex_uv_1 + uv_offset4;
    highp vec3 sample4 = tex2Daa_tiled_linearize(tex, param_25).xyz;
    highp vec2 param_26 = tex_uv_1 + uv_offset5;
    highp vec3 sample5 = tex2Daa_tiled_linearize(tex, param_26).xyz;
    highp vec2 param_27 = tex_uv_1 + uv_offset6;
    highp vec3 sample6 = tex2Daa_tiled_linearize(tex, param_27).xyz;
    highp vec2 param_28 = tex_uv_1 + uv_offset7;
    highp vec3 sample7 = tex2Daa_tiled_linearize(tex, param_28).xyz;
    highp vec2 param_29 = tex_uv_1 + uv_offset8;
    highp vec3 sample8 = tex2Daa_tiled_linearize(tex, param_29).xyz;
    highp vec2 param_30 = tex_uv_1 + uv_offset9;
    highp vec3 sample9 = tex2Daa_tiled_linearize(tex, param_30).xyz;
    highp vec2 param_31 = tex_uv_1 - uv_offset9;
    highp vec3 sample10 = tex2Daa_tiled_linearize(tex, param_31).xyz;
    highp vec2 param_32 = tex_uv_1 - uv_offset8;
    highp vec3 sample11 = tex2Daa_tiled_linearize(tex, param_32).xyz;
    highp vec2 param_33 = tex_uv_1 - uv_offset7;
    highp vec3 sample12 = tex2Daa_tiled_linearize(tex, param_33).xyz;
    highp vec2 param_34 = tex_uv_1 - uv_offset6;
    highp vec3 sample13 = tex2Daa_tiled_linearize(tex, param_34).xyz;
    highp vec2 param_35 = tex_uv_1 - uv_offset5;
    highp vec3 sample14 = tex2Daa_tiled_linearize(tex, param_35).xyz;
    highp vec2 param_36 = tex_uv_1 - uv_offset4;
    highp vec3 sample15 = tex2Daa_tiled_linearize(tex, param_36).xyz;
    highp vec2 param_37 = tex_uv_1 - uv_offset3;
    highp vec3 sample16 = tex2Daa_tiled_linearize(tex, param_37).xyz;
    highp vec2 param_38 = tex_uv_1 - uv_offset2;
    highp vec3 sample17 = tex2Daa_tiled_linearize(tex, param_38).xyz;
    highp vec2 param_39 = tex_uv_1 - uv_offset1;
    highp vec3 sample18 = tex2Daa_tiled_linearize(tex, param_39).xyz;
    highp vec2 param_40 = tex_uv_1 - uv_offset0;
    highp vec3 sample19 = tex2Daa_tiled_linearize(tex, param_40).xyz;
    highp vec3 _3442 = (((((((((((((((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3)) + (w4 * sample4)) + (w5 * sample5)) + (w6 * sample6)) + (w7 * sample7)) + (w8 * sample8)) + (w9 * sample9)) + (w10 * sample10)) + (w11 * sample11)) + (w12 * sample12)) + (w13 * sample13)) + (w14 * sample14)) + (w15 * sample15)) + (w16 * sample16)) + (w17 * sample17);
    return w_sum_inv * ((_3442 + (w18 * sample18)) + (w19 * sample19));
}

highp vec3 tex2Daa24x(highp sampler2D tex, highp vec2 tex_uv_1, highp mat2 pixel_to_tex_uv, highp float frame)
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
    highp mat2 _3691 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_3691[0], _3691[1]);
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
    highp vec2 param_25 = tex_uv_1 + uv_offset0;
    highp vec3 sample0 = tex2Daa_tiled_linearize(tex, param_25).xyz;
    highp vec2 param_26 = tex_uv_1 + uv_offset1;
    highp vec3 sample1 = tex2Daa_tiled_linearize(tex, param_26).xyz;
    highp vec2 param_27 = tex_uv_1 + uv_offset2;
    highp vec3 sample2 = tex2Daa_tiled_linearize(tex, param_27).xyz;
    highp vec2 param_28 = tex_uv_1 + uv_offset3;
    highp vec3 sample3 = tex2Daa_tiled_linearize(tex, param_28).xyz;
    highp vec2 param_29 = tex_uv_1 + uv_offset4;
    highp vec3 sample4 = tex2Daa_tiled_linearize(tex, param_29).xyz;
    highp vec2 param_30 = tex_uv_1 + uv_offset5;
    highp vec3 sample5 = tex2Daa_tiled_linearize(tex, param_30).xyz;
    highp vec2 param_31 = tex_uv_1 + uv_offset6;
    highp vec3 sample6 = tex2Daa_tiled_linearize(tex, param_31).xyz;
    highp vec2 param_32 = tex_uv_1 + uv_offset7;
    highp vec3 sample7 = tex2Daa_tiled_linearize(tex, param_32).xyz;
    highp vec2 param_33 = tex_uv_1 + uv_offset8;
    highp vec3 sample8 = tex2Daa_tiled_linearize(tex, param_33).xyz;
    highp vec2 param_34 = tex_uv_1 + uv_offset9;
    highp vec3 sample9 = tex2Daa_tiled_linearize(tex, param_34).xyz;
    highp vec2 param_35 = tex_uv_1 + uv_offset10;
    highp vec3 sample10 = tex2Daa_tiled_linearize(tex, param_35).xyz;
    highp vec2 param_36 = tex_uv_1 + uv_offset11;
    highp vec3 sample11 = tex2Daa_tiled_linearize(tex, param_36).xyz;
    highp vec2 param_37 = tex_uv_1 - uv_offset11;
    highp vec3 sample12 = tex2Daa_tiled_linearize(tex, param_37).xyz;
    highp vec2 param_38 = tex_uv_1 - uv_offset10;
    highp vec3 sample13 = tex2Daa_tiled_linearize(tex, param_38).xyz;
    highp vec2 param_39 = tex_uv_1 - uv_offset9;
    highp vec3 sample14 = tex2Daa_tiled_linearize(tex, param_39).xyz;
    highp vec2 param_40 = tex_uv_1 - uv_offset8;
    highp vec3 sample15 = tex2Daa_tiled_linearize(tex, param_40).xyz;
    highp vec2 param_41 = tex_uv_1 - uv_offset7;
    highp vec3 sample16 = tex2Daa_tiled_linearize(tex, param_41).xyz;
    highp vec2 param_42 = tex_uv_1 - uv_offset6;
    highp vec3 sample17 = tex2Daa_tiled_linearize(tex, param_42).xyz;
    highp vec2 param_43 = tex_uv_1 - uv_offset5;
    highp vec3 sample18 = tex2Daa_tiled_linearize(tex, param_43).xyz;
    highp vec2 param_44 = tex_uv_1 - uv_offset4;
    highp vec3 sample19 = tex2Daa_tiled_linearize(tex, param_44).xyz;
    highp vec2 param_45 = tex_uv_1 - uv_offset3;
    highp vec3 sample20 = tex2Daa_tiled_linearize(tex, param_45).xyz;
    highp vec2 param_46 = tex_uv_1 - uv_offset2;
    highp vec3 sample21 = tex2Daa_tiled_linearize(tex, param_46).xyz;
    highp vec2 param_47 = tex_uv_1 - uv_offset1;
    highp vec3 sample22 = tex2Daa_tiled_linearize(tex, param_47).xyz;
    highp vec2 param_48 = tex_uv_1 - uv_offset0;
    highp vec3 sample23 = tex2Daa_tiled_linearize(tex, param_48).xyz;
    highp vec3 _4010 = (((((((((((((((((w0 * sample0) + (w1 * sample1)) + (w2 * sample2)) + (w3 * sample3)) + (w4 * sample4)) + (w5 * sample5)) + (w6 * sample6)) + (w7 * sample7)) + (w8 * sample8)) + (w9 * sample9)) + (w10 * sample10)) + (w11 * sample11)) + (w12 * sample12)) + (w13 * sample13)) + (w14 * sample14)) + (w15 * sample15)) + (w16 * sample16)) + (w17 * sample17);
    return w_sum_inv * ((((((_4010 + (w18 * sample18)) + (w19 * sample19)) + (w20 * sample20)) + (w21 * sample21)) + (w22 * sample22)) + (w23 * sample23));
}

highp vec3 tex2Daa_debug_16x_regular(highp sampler2D tex, highp vec2 tex_uv_1, highp mat2 pixel_to_tex_uv, highp float frame)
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
    highp mat2 _4201 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_4201[0], _4201[1]);
    highp vec2 uv_step_x = vec2(xy_step.x, 0.0) * true_pixel_to_tex_uv;
    highp vec2 uv_step_y = vec2(0.0, xy_step.y) * true_pixel_to_tex_uv;
    highp vec2 uv_offset0 = (uv_step_x + uv_step_y) * (-1.5);
    highp vec2 sample0_uv = tex_uv_1 + uv_offset0;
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

highp vec3 tex2Daa_debug_dynamic(highp sampler2D tex, highp vec2 tex_uv_1, highp mat2 pixel_to_tex_uv, highp float frame)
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
    highp mat2 _4508 = pixel_to_tex_uv * aa_pixel_diameter;
    highp mat2 true_pixel_to_tex_uv = mat2(_4508[0], _4508[1]);
    highp vec2 uv_offset_step_x = vec2(filter_space_offset_step.x, 0.0) * true_pixel_to_tex_uv;
    highp vec2 uv_offset_step_y = vec2(0.0, filter_space_offset_step.y) * true_pixel_to_tex_uv;
    highp vec2 sample0_uv_offset = (uv_offset_step_x + uv_offset_step_y) * (-grid_radius_in_samples);
    highp vec2 sample0_uv = tex_uv_1 + sample0_uv_offset;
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

highp vec3 tex2Daa(highp sampler2D tex, highp vec2 tex_uv_1, highp mat2 pixel_to_tex_uv, highp float frame)
{
    highp vec3 _4596;
    if (aa_level < 0.5)
    {
        highp vec2 param = tex_uv_1;
        _4596 = tex2D_linearize(tex, param).xyz;
    }
    else
    {
        highp vec3 _4606;
        if (aa_level < 3.5)
        {
            highp vec2 param_1 = tex_uv_1;
            highp mat2 param_2 = pixel_to_tex_uv;
            _4606 = tex2Daa_subpixel_weights_only(tex, param_1, param_2);
        }
        else
        {
            highp vec3 _4617;
            if (aa_level < 4.5)
            {
                highp vec2 param_3 = tex_uv_1;
                highp mat2 param_4 = pixel_to_tex_uv;
                highp float param_5 = frame;
                highp vec3 _4626 = tex2Daa4x(tex, param_3, param_4, param_5);
                _4617 = _4626;
            }
            else
            {
                highp vec3 _4630;
                if (aa_level < 5.5)
                {
                    highp vec2 param_6 = tex_uv_1;
                    highp mat2 param_7 = pixel_to_tex_uv;
                    highp float param_8 = frame;
                    highp vec3 _4639 = tex2Daa5x(tex, param_6, param_7, param_8);
                    _4630 = _4639;
                }
                else
                {
                    highp vec3 _4643;
                    if (aa_level < 6.5)
                    {
                        highp vec2 param_9 = tex_uv_1;
                        highp mat2 param_10 = pixel_to_tex_uv;
                        highp float param_11 = frame;
                        highp vec3 _4652 = tex2Daa6x(tex, param_9, param_10, param_11);
                        _4643 = _4652;
                    }
                    else
                    {
                        highp vec3 _4656;
                        if (aa_level < 7.5)
                        {
                            highp vec2 param_12 = tex_uv_1;
                            highp mat2 param_13 = pixel_to_tex_uv;
                            highp float param_14 = frame;
                            highp vec3 _4665 = tex2Daa7x(tex, param_12, param_13, param_14);
                            _4656 = _4665;
                        }
                        else
                        {
                            highp vec3 _4670;
                            if (aa_level < 11.5)
                            {
                                highp vec2 param_15 = tex_uv_1;
                                highp mat2 param_16 = pixel_to_tex_uv;
                                highp float param_17 = frame;
                                highp vec3 _4679 = tex2Daa8x(tex, param_15, param_16, param_17);
                                _4670 = _4679;
                            }
                            else
                            {
                                highp vec3 _4684;
                                if (aa_level < 15.5)
                                {
                                    highp vec2 param_18 = tex_uv_1;
                                    highp mat2 param_19 = pixel_to_tex_uv;
                                    highp float param_20 = frame;
                                    highp vec3 _4693 = tex2Daa12x(tex, param_18, param_19, param_20);
                                    _4684 = _4693;
                                }
                                else
                                {
                                    highp vec3 _4698;
                                    if (aa_level < 19.5)
                                    {
                                        highp vec2 param_21 = tex_uv_1;
                                        highp mat2 param_22 = pixel_to_tex_uv;
                                        highp float param_23 = frame;
                                        highp vec3 _4707 = tex2Daa16x(tex, param_21, param_22, param_23);
                                        _4698 = _4707;
                                    }
                                    else
                                    {
                                        highp vec3 _4712;
                                        if (aa_level < 23.5)
                                        {
                                            highp vec2 param_24 = tex_uv_1;
                                            highp mat2 param_25 = pixel_to_tex_uv;
                                            highp float param_26 = frame;
                                            highp vec3 _4721 = tex2Daa20x(tex, param_24, param_25, param_26);
                                            _4712 = _4721;
                                        }
                                        else
                                        {
                                            highp vec3 _4726;
                                            if (aa_level < 253.5)
                                            {
                                                highp vec2 param_27 = tex_uv_1;
                                                highp mat2 param_28 = pixel_to_tex_uv;
                                                highp float param_29 = frame;
                                                highp vec3 _4735 = tex2Daa24x(tex, param_27, param_28, param_29);
                                                _4726 = _4735;
                                            }
                                            else
                                            {
                                                highp vec3 _4740;
                                                if (aa_level < 254.5)
                                                {
                                                    highp vec2 param_30 = tex_uv_1;
                                                    highp mat2 param_31 = pixel_to_tex_uv;
                                                    highp float param_32 = frame;
                                                    highp vec3 _4749 = tex2Daa_debug_16x_regular(tex, param_30, param_31, param_32);
                                                    _4740 = _4749;
                                                }
                                                else
                                                {
                                                    highp vec2 param_33 = tex_uv_1;
                                                    highp mat2 param_34 = pixel_to_tex_uv;
                                                    highp float param_35 = frame;
                                                    highp vec3 _4757 = tex2Daa_debug_dynamic(tex, param_33, param_34, param_35);
                                                    _4740 = _4757;
                                                }
                                                _4726 = _4740;
                                            }
                                            _4712 = _4726;
                                        }
                                        _4698 = _4712;
                                    }
                                    _4684 = _4698;
                                }
                                _4670 = _4684;
                            }
                            _4656 = _4670;
                        }
                        _4643 = _4656;
                    }
                    _4630 = _4643;
                }
                _4617 = _4630;
            }
            _4606 = _4617;
        }
        _4596 = _4606;
    }
    return _4596;
}

highp float get_border_dim_factor(highp vec2 video_uv, highp vec2 geom_aspect)
{
    highp vec2 edge_dists = min(video_uv, vec2(1.0) - video_uv) * geom_aspect;
    highp vec2 border_penetration = max(vec2(global.border_size) - edge_dists, vec2(0.0));
    highp float penetration_ratio = length(border_penetration) / global.border_size;
    if (global.border_size == 0.0)
    {
        penetration_ratio = 0.0;
    }
    highp float border_escape_ratio = max(1.0 - penetration_ratio, 0.0);
    highp float border_dim_factor = pow(border_escape_ratio, global.border_darkness) * max(1.0, global.border_compress);
    return min(border_dim_factor, 1.0);
}

highp float get_lcd_gamma()
{
    return lcd_office_gamma;
}

highp float get_output_gamma()
{
    return get_lcd_gamma();
}

highp float get_pass_output_gamma()
{
    return get_output_gamma();
}

highp vec4 encode_output(highp vec4 color)
{
    if (gamma_encode_output)
    {
        if (assume_opaque_alpha)
        {
            return vec4(pow(color.xyz, vec3(1.0 / get_pass_output_gamma())), 1.0);
        }
        else
        {
            return vec4(pow(color.xyz, vec3(1.0 / get_pass_output_gamma())), color.w);
        }
    }
    else
    {
        return color;
    }
}

void main()
{
    crt_gamma_static = 2.5;
    lcd_gamma_static = 2.2000000476837158203125;
    levels_contrast_static = 1.0;
    levels_autodim_temp = 0.5;
    halation_weight_static = 0.0;
    diffusion_weight_static = 0.07500000298023223876953125;
    bloom_underestimate_levels_static = 0.800000011920928955078125;
    bloom_excess_static = 0.0;
    bloom_approx_filter_static = 2.0;
    beam_num_scanlines = 3.0;
    beam_generalized_gaussian = true;
    beam_antialias_level = 1.0;
    beam_min_sigma_static = 0.0199999995529651641845703125;
    beam_max_sigma_static = 0.300000011920928955078125;
    beam_spot_shape_function = 0.0;
    beam_spot_power_static = 0.3333333432674407958984375;
    beam_min_shape_static = 2.0;
    beam_max_shape_static = 4.0;
    beam_shape_power_static = 0.25;
    beam_horiz_filter_static = 0.0;
    beam_horiz_sigma_static = 0.3499999940395355224609375;
    beam_horiz_linear_rgb_weight_static = 1.0;
    beam_misconvergence = true;
    convergence_offsets_r_static = vec2(0.100000001490116119384765625, 0.20000000298023223876953125);
    convergence_offsets_g_static = vec2(0.300000011920928955078125, 0.4000000059604644775390625);
    convergence_offsets_b_static = vec2(0.5, 0.60000002384185791015625);
    interlace_detect_static = true;
    interlace_1080i_static = false;
    interlace_bff_static = false;
    aa_subpixel_r_offset_static = vec2(-0.3333333432674407958984375, 0.0);
    aa_cubic_c_static = 0.5;
    aa_gauss_sigma_static = 0.5;
    mask_type_static = 1.0;
    mask_sample_mode_static = 0.0;
    mask_specify_num_triads_static = 0.0;
    mask_triad_size_desired_static = 3.0;
    mask_num_triads_desired_static = 480.0;
    mask_sinc_lobes = 3.0;
    mask_min_allowed_triad_size = 2.0;
    geom_mode_static = 0.0;
    geom_radius_static = 2.0;
    geom_view_dist_static = 2.0;
    geom_tilt_angle_static = vec2(0.0);
    geom_aspect_ratio_static = 1.31306993961334228515625;
    geom_overscan_static = vec2(1.0);
    geom_force_correct_tangent_matrix = true;
    border_size_static = 0.014999999664723873138427734375;
    border_darkness_static = 2.0;
    border_compress_static = 2.5;
    bloom_approx_size_x = 320.0;
    bloom_approx_size_x_for_fake = 400.0;
    mask_resize_viewport_scale = vec2(0.0625);
    geom_max_aspect_ratio = 1.33333337306976318359375;
    mask_texture_small_size = vec2(64.0);
    mask_texture_large_size = vec2(512.0);
    mask_triads_per_tile = 8.0;
    mask_grille14_avg_color = 0.19869281351566314697265625;
    mask_grille15_avg_color = 0.20784313976764678955078125;
    mask_slot_avg_color = 0.18039216101169586181640625;
    mask_shadow_avg_color = 0.16078431904315948486328125;
    mask_grille_avg_color = mask_grille15_avg_color;
    bloom_approx_filter = bloom_approx_filter_static;
    mask_resize_src_lut_size = mask_texture_small_size;
    max_aa_base_pixel_border = 0.0;
    max_aniso_pixel_border = max_aa_base_pixel_border + 0.5;
    max_tiled_pixel_border = max_aniso_pixel_border;
    max_mask_texel_border = ceil(max_tiled_pixel_border);
    max_mask_tile_border = max_mask_texel_border / (mask_min_allowed_triad_size * mask_triads_per_tile);
    mask_resize_num_tiles = 2.0;
    mask_start_texels = 0.0;
    mask_resize_num_triads = mask_resize_num_tiles * mask_triads_per_tile;
    min_allowed_viewport_triads = vec2(mask_resize_num_triads) / mask_resize_viewport_scale;
    pi = 3.1415927410125732421875;
    under_half = 0.4995000064373016357421875;
    ntsc_gamma = 2.2000000476837158203125;
    pal_gamma = 2.7999999523162841796875;
    crt_reference_gamma_high = 2.5;
    crt_reference_gamma_low = 2.349999904632568359375;
    lcd_reference_gamma = 2.5;
    crt_office_gamma = 2.2000000476837158203125;
    lcd_office_gamma = 2.2000000476837158203125;
    assume_opaque_alpha = false;
    linearize_input = false;
    gamma_encode_output = true;
    gamma_aware_bilinear = !linearize_input;
    aa_level = 12.0;
    aa_filter = 0.0;
    aa_temporal = false;
    aa_pixel_diameter = 1.0;
    aa_lanczos_lobes = 3.0;
    aa_gauss_support = 1.0 / aa_pixel_diameter;
    aa_tent_support = 1.0 / aa_pixel_diameter;
    highp vec2 _435;
    if (aa_filter < 5.5)
    {
        _435 = vec2(1.0);
    }
    else
    {
        highp vec2 _442;
        if (aa_filter < 8.5)
        {
            _442 = vec2(1.0, 0.0);
        }
        else
        {
            highp vec2 _450;
            if (aa_filter < 9.5)
            {
                _450 = vec2(1.0, 1.0 / aa_lanczos_lobes);
            }
            else
            {
                _450 = vec2(1.0);
            }
            _442 = _450;
        }
        _435 = _442;
    }
    aa_xy_axis_importance = _435;
    aa_cubic_c = 0.5;
    aa_gauss_sigma = 0.5 / aa_pixel_diameter;
    aa_box_support = 0.5;
    aa_cubic_support = 2.0;
    gba_gamma = 3.5;
    crt_gamma = max(0.0, crt_gamma_static);
    lcd_gamma = max(0.0, lcd_gamma_static);
    levels_contrast = clamp(levels_contrast_static, 0.0, 4.0);
    halation_weight = clamp(halation_weight_static, 0.0, 1.0);
    diffusion_weight = clamp(diffusion_weight_static, 0.0, 1.0);
    bloom_underestimate_levels = max(1.52587890625e-05, bloom_underestimate_levels_static);
    bloom_excess = clamp(bloom_excess_static, 0.0, 1.0);
    beam_min_sigma = max(1.52587890625e-05, beam_min_sigma_static);
    beam_max_sigma = max(beam_min_sigma, beam_max_sigma_static);
    beam_spot_power = max(beam_spot_power_static, 0.0);
    beam_min_shape = max(2.0, beam_min_shape_static);
    beam_max_shape = max(beam_min_shape, beam_max_shape_static);
    beam_shape_power = max(0.0, beam_shape_power_static);
    beam_horiz_filter = clamp(beam_horiz_filter_static, 0.0, 2.0);
    beam_horiz_sigma = max(1.52587890625e-05, beam_horiz_sigma_static);
    beam_horiz_linear_rgb_weight = clamp(beam_horiz_linear_rgb_weight_static, 0.0, 1.0);
    convergence_offset_x_r = clamp(convergence_offsets_r_static.x, -4.0, 4.0);
    convergence_offset_x_g = clamp(convergence_offsets_g_static.x, -4.0, 4.0);
    convergence_offset_x_b = clamp(convergence_offsets_b_static.x, -4.0, 4.0);
    convergence_offset_y_r = clamp(convergence_offsets_r_static.y, -4.0, 4.0);
    convergence_offset_y_g = clamp(convergence_offsets_g_static.y, -4.0, 4.0);
    convergence_offset_y_b = clamp(convergence_offsets_b_static.y, -4.0, 4.0);
    mask_type = clamp(mask_type_static, 0.0, 2.0);
    mask_sample_mode_desired = clamp(mask_sample_mode_static, 0.0, 2.0);
    mask_specify_num_triads = clamp(mask_specify_num_triads_static, 0.0, 1.0);
    mask_triad_size_desired = clamp(mask_triad_size_desired_static, 1.0, 18.0);
    mask_num_triads_desired = clamp(mask_num_triads_desired_static, 342.0, 1920.0);
    border_size = clamp(border_size_static, 0.0, 0.5);
    border_darkness = max(0.0, border_darkness_static);
    border_compress = max(1.0, border_compress_static);
    interlace_detect = interlace_detect_static;
    interlace_bff = interlace_bff_static;
    interlace_1080i = interlace_1080i_static;
    highp vec2 geom_aspect = geom_aspect_and_overscan.xy;
    highp vec2 geom_overscan = geom_aspect_and_overscan.zw;
    highp vec2 video_size_inv = video_and_texture_size_inv.xy;
    highp vec2 texture_size_inv = video_and_texture_size_inv.zw;
    highp mat3 global_to_local = mat3(vec3(global_to_local_row0), vec3(global_to_local_row1), vec3(global_to_local_row2));
    highp float geom_mode = global.geom_mode_runtime;
    highp vec2 flat_video_uv = tex_uv * (params.SourceSize.xy * video_size_inv);
    highp vec2 video_uv_no_geom_overscan;
    highp mat2 pixel_to_video_uv;
    if (geom_mode > 0.5)
    {
        highp vec2 param = flat_video_uv;
        highp vec3 param_1 = eye_pos_local;
        highp vec2 param_2 = output_size_inv;
        highp vec2 param_3 = geom_aspect;
        highp float param_4 = geom_mode;
        highp mat3 param_5 = global_to_local;
        highp mat2 param_6;
        highp vec2 _5495 = get_curved_video_uv_coords_and_tangent_matrix(param, param_1, param_2, param_3, param_4, param_5, param_6);
        pixel_to_video_uv = param_6;
        video_uv_no_geom_overscan = _5495;
    }
    else
    {
        video_uv_no_geom_overscan = flat_video_uv;
        pixel_to_video_uv = mat2(vec2(output_size_inv.x, 0.0), vec2(0.0, output_size_inv.y));
    }
    highp vec2 video_uv = ((video_uv_no_geom_overscan - vec2(0.5)) / geom_overscan) + vec2(0.5);
    highp vec2 tex_uv_1 = video_uv * (params.SourceSize.xy * texture_size_inv);
    highp vec2 param_7 = (params.SourceSize.xy * texture_size_inv) / geom_aspect_and_overscan.zw;
    highp mat2 param_8 = pixel_to_video_uv;
    highp mat2 pixel_to_tex_uv = mul_scale(param_7, param_8);
    highp vec2 abs_aa_r_offset = abs(get_aa_subpixel_r_offset());
    bool need_subpixel_aa = false;
    bool _5540 = aa_level > 0.5;
    bool _5557;
    if (_5540)
    {
        bool _5544 = geom_mode > 0.5;
        bool _5556;
        if (!_5544)
        {
            _5556 = any(bvec2(geom_overscan.x != 1.0, geom_overscan.y != 1.0));
        }
        else
        {
            _5556 = _5544;
        }
        _5557 = _5556;
    }
    else
    {
        _5557 = _5540;
    }
    highp vec3 color;
    if (_5557)
    {
        highp vec2 param_9 = tex_uv_1;
        highp mat2 param_10 = pixel_to_tex_uv;
        highp float param_11 = float(params.FrameCount);
        highp vec3 _5572 = tex2Daa(Source, param_9, param_10, param_11);
        color = _5572;
    }
    else
    {
        if ((aa_level > 0.5) && need_subpixel_aa)
        {
            highp vec2 param_12 = tex_uv_1;
            highp mat2 param_13 = pixel_to_tex_uv;
            color = tex2Daa_subpixel_weights_only(Source, param_12, param_13);
        }
        else
        {
            highp vec2 param_14 = tex_uv_1;
            color = tex2D_linearize(Source, param_14).xyz;
        }
    }
    highp vec2 param_15 = video_uv;
    highp vec2 param_16 = geom_aspect;
    highp float border_dim_factor = get_border_dim_factor(param_15, param_16);
    highp vec3 final_color = color * border_dim_factor;
    highp vec4 param_17 = vec4(final_color, 1.0);
    FragColor = encode_output(param_17);
}

