#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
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
    highp float mask_num_triads_desired;
    highp float mask_triad_size_desired;
    highp float mask_specify_num_triads;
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
    highp float interlace_bff;
    highp float interlace_1080i;
    highp float interlace_detect_toggle;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp vec4 ORIG_LINEARIZEDSize;
};

uniform Push params;

uniform highp sampler2D ORIG_LINEARIZED;
uniform highp sampler2D Source;
uniform highp sampler2D Original;

in highp vec2 uv_scanline_step;
in highp vec2 tex_uv;
in highp float estimated_viewport_size_x;
in highp vec2 blur_dxdy;
in highp vec2 texture_size_inv;
in highp vec2 tex_uv_to_pixel_scale;
layout(location = 0) out highp vec4 FragColor;
highp float bloom_approx_scale_x;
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
highp float aa_level;
highp float aa_filter;
bool aa_temporal;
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
highp float gba_gamma;
bool interlace_detect;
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
highp float blur3_std_dev;
highp float blur4_std_dev;
highp float blur5_std_dev;
highp float blur6_std_dev;
highp float blur7_std_dev;
highp float blur8_std_dev;
highp float blur9_std_dev;
highp float blur10_std_dev;
highp float blur11_std_dev;
highp float blur12_std_dev;
highp float blur17_std_dev;
highp float blur25_std_dev;
highp float blur31_std_dev;
highp float blur43_std_dev;
highp float error_blurring;
highp float bloom_diff_thresh;

highp vec2 get_convergence_offsets_r_vector()
{
    return vec2(global.convergence_offset_x_r, global.convergence_offset_y_r);
}

highp vec2 get_convergence_offsets_g_vector()
{
    return vec2(global.convergence_offset_x_g, global.convergence_offset_y_g);
}

highp vec2 get_convergence_offsets_b_vector()
{
    return vec2(global.convergence_offset_x_b, global.convergence_offset_y_b);
}

highp float get_min_sigma_to_blur_triad(highp float triad_size, highp float thresh)
{
    return ((-0.0516799986362457275390625) + (0.611299991607666015625 * triad_size)) - ((1.1219999790191650390625 * triad_size) * sqrt(0.00041599999531172215938568115234375 + thresh));
}

highp float get_bloom_approx_sigma(highp float output_size_x_runtime, highp float estimated_viewport_size_x_1)
{
    highp float mask_num_triads_static = max(min_allowed_viewport_triads.x, mask_num_triads_desired_static);
    highp float mask_num_triads_from_size = estimated_viewport_size_x_1 / global.mask_triad_size_desired;
    highp float mask_num_triads_runtime = max(min_allowed_viewport_triads.x, mix(mask_num_triads_from_size, global.mask_num_triads_desired, global.mask_specify_num_triads));
    highp float max_viewport_size_x = 1474560.0;
    if (bloom_approx_filter > 1.5)
    {
        highp float asymptotic_triad_size = max_viewport_size_x / mask_num_triads_runtime;
        highp float param = asymptotic_triad_size;
        highp float param_1 = bloom_diff_thresh;
        highp float asymptotic_sigma = get_min_sigma_to_blur_triad(param, param_1);
        highp float bloom_approx_sigma = (asymptotic_sigma * output_size_x_runtime) / max_viewport_size_x;
        return length(vec2(bloom_approx_sigma, global.beam_max_sigma));
    }
    else
    {
        highp float output_size_x_static = bloom_approx_size_x_for_fake;
        highp float asymptotic_triad_size_1 = max_viewport_size_x / mask_num_triads_static;
        highp float param_2 = asymptotic_triad_size_1;
        highp float param_3 = bloom_diff_thresh;
        highp float asymptotic_sigma_1 = get_min_sigma_to_blur_triad(param_2, param_3);
        highp float bloom_approx_sigma_1 = (asymptotic_sigma_1 * output_size_x_static) / max_viewport_size_x;
        return length(vec2(bloom_approx_sigma_1, beam_max_sigma_static));
    }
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

highp vec3 tex2Dresize_gaussian4x4(highp sampler2D tex, highp vec2 tex_uv_1, highp vec2 dxdy, highp vec2 tex_size, highp vec2 texture_size_inv_1, highp vec2 tex_uv_to_pixel_scale_1, highp float sigma)
{
    highp float denom_inv = 0.5 / (sigma * sigma);
    highp vec2 curr_texel = tex_uv_1 * tex_size;
    highp vec2 prev_texel = floor(curr_texel - vec2(under_half)) + vec2(0.5);
    highp vec2 prev_texel_uv = prev_texel * texture_size_inv_1;
    highp vec2 snap = vec2(float(dxdy.x <= texture_size_inv_1.x), float(dxdy.y <= texture_size_inv_1.y));
    highp vec2 sample5_downsize_uv = tex_uv_1 - (dxdy * 0.5);
    highp vec2 sample5_uv = mix(sample5_downsize_uv, prev_texel_uv, snap);
    highp vec2 dx = vec2(dxdy.x, 0.0);
    highp vec2 sample0_uv = sample5_uv - dxdy;
    highp vec2 sample10_uv = sample5_uv + dxdy;
    highp vec2 sample15_uv = sample5_uv + (dxdy * 2.0);
    highp vec2 sample1_uv = sample0_uv + dx;
    highp vec2 sample2_uv = sample0_uv + (dx * 2.0);
    highp vec2 sample3_uv = sample0_uv + (dx * 3.0);
    highp vec2 sample4_uv = sample5_uv - dx;
    highp vec2 sample6_uv = sample5_uv + dx;
    highp vec2 sample7_uv = sample5_uv + (dx * 2.0);
    highp vec2 sample8_uv = sample10_uv - (dx * 2.0);
    highp vec2 sample9_uv = sample10_uv - dx;
    highp vec2 sample11_uv = sample10_uv + dx;
    highp vec2 sample12_uv = sample15_uv - (dx * 3.0);
    highp vec2 sample13_uv = sample15_uv - (dx * 2.0);
    highp vec2 sample14_uv = sample15_uv - dx;
    highp vec2 param = sample0_uv;
    highp vec3 sample0 = tex2D_linearize(tex, param).xyz;
    highp vec2 param_1 = sample1_uv;
    highp vec3 sample1 = tex2D_linearize(tex, param_1).xyz;
    highp vec2 param_2 = dx;
    highp vec3 sample2 = tex2D_linearize(tex, param_2).xyz;
    highp vec2 param_3 = sample3_uv;
    highp vec3 sample3 = tex2D_linearize(tex, param_3).xyz;
    highp vec2 param_4 = sample4_uv;
    highp vec3 sample4 = tex2D_linearize(tex, param_4).xyz;
    highp vec2 param_5 = sample5_uv;
    highp vec3 sample5 = tex2D_linearize(tex, param_5).xyz;
    highp vec2 param_6 = sample6_uv;
    highp vec3 sample6 = tex2D_linearize(tex, param_6).xyz;
    highp vec2 param_7 = sample7_uv;
    highp vec3 sample7 = tex2D_linearize(tex, param_7).xyz;
    highp vec2 param_8 = sample8_uv;
    highp vec3 sample8 = tex2D_linearize(tex, param_8).xyz;
    highp vec2 param_9 = sample9_uv;
    highp vec3 sample9 = tex2D_linearize(tex, param_9).xyz;
    highp vec2 param_10 = sample10_uv;
    highp vec3 sample10 = tex2D_linearize(tex, param_10).xyz;
    highp vec2 param_11 = sample11_uv;
    highp vec3 sample11 = tex2D_linearize(tex, param_11).xyz;
    highp vec2 param_12 = sample12_uv;
    highp vec3 sample12 = tex2D_linearize(tex, param_12).xyz;
    highp vec2 param_13 = sample13_uv;
    highp vec3 sample13 = tex2D_linearize(tex, param_13).xyz;
    highp vec2 param_14 = sample14_uv;
    highp vec3 sample14 = tex2D_linearize(tex, param_14).xyz;
    highp vec2 param_15 = sample15_uv;
    highp vec3 sample15 = tex2D_linearize(tex, param_15).xyz;
    highp vec2 dest_pixel = tex_uv_1 * tex_uv_to_pixel_scale_1;
    highp vec2 sample0_offset = (sample0_uv * tex_uv_to_pixel_scale_1) - dest_pixel;
    highp vec2 sample1_offset = (sample1_uv * tex_uv_to_pixel_scale_1) - dest_pixel;
    highp vec2 sample2_offset = (sample2_uv * tex_uv_to_pixel_scale_1) - dest_pixel;
    highp vec2 sample3_offset = (sample3_uv * tex_uv_to_pixel_scale_1) - dest_pixel;
    highp vec2 sample4_offset = (sample4_uv * tex_uv_to_pixel_scale_1) - dest_pixel;
    highp vec2 sample5_offset = (sample5_uv * tex_uv_to_pixel_scale_1) - dest_pixel;
    highp vec2 sample6_offset = (sample6_uv * tex_uv_to_pixel_scale_1) - dest_pixel;
    highp vec2 sample7_offset = (sample7_uv * tex_uv_to_pixel_scale_1) - dest_pixel;
    highp vec2 sample8_offset = (sample8_uv * tex_uv_to_pixel_scale_1) - dest_pixel;
    highp vec2 sample9_offset = (sample9_uv * tex_uv_to_pixel_scale_1) - dest_pixel;
    highp vec2 sample10_offset = (sample10_uv * tex_uv_to_pixel_scale_1) - dest_pixel;
    highp vec2 sample11_offset = (sample11_uv * tex_uv_to_pixel_scale_1) - dest_pixel;
    highp vec2 sample12_offset = (sample12_uv * tex_uv_to_pixel_scale_1) - dest_pixel;
    highp vec2 sample13_offset = (sample13_uv * tex_uv_to_pixel_scale_1) - dest_pixel;
    highp vec2 sample14_offset = (sample14_uv * tex_uv_to_pixel_scale_1) - dest_pixel;
    highp vec2 sample15_offset = (sample15_uv * tex_uv_to_pixel_scale_1) - dest_pixel;
    highp float w0 = exp((-dot(sample0_offset, sample0_offset)) * denom_inv);
    highp float w1 = exp((-dot(sample1_offset, sample1_offset)) * denom_inv);
    highp float w2 = exp((-dot(sample2_offset, sample2_offset)) * denom_inv);
    highp float w3 = exp((-dot(sample3_offset, sample3_offset)) * denom_inv);
    highp float w4 = exp((-dot(sample4_offset, sample4_offset)) * denom_inv);
    highp float w5 = exp((-dot(sample5_offset, sample5_offset)) * denom_inv);
    highp float w6 = exp((-dot(sample6_offset, sample6_offset)) * denom_inv);
    highp float w7 = exp((-dot(sample7_offset, sample7_offset)) * denom_inv);
    highp float w8 = exp((-dot(sample8_offset, sample8_offset)) * denom_inv);
    highp float w9 = exp((-dot(sample9_offset, sample9_offset)) * denom_inv);
    highp float w10 = exp((-dot(sample10_offset, sample10_offset)) * denom_inv);
    highp float w11 = exp((-dot(sample11_offset, sample11_offset)) * denom_inv);
    highp float w12 = exp((-dot(sample12_offset, sample12_offset)) * denom_inv);
    highp float w13 = exp((-dot(sample13_offset, sample13_offset)) * denom_inv);
    highp float w14 = exp((-dot(sample14_offset, sample14_offset)) * denom_inv);
    highp float w15 = exp((-dot(sample15_offset, sample15_offset)) * denom_inv);
    highp float weight_sum_inv = 1.0 / (((((((((((((((w0 + w1) + w2) + w3) + w4) + w5) + w6) + w7) + w8) + w9) + w10) + w11) + w12) + w13) + w14) + w15);
    highp vec3 sum = (((((((((((((((sample0 * w0) + (sample1 * w1)) + (sample2 * w2)) + (sample3 * w3)) + (sample4 * w4)) + (sample5 * w5)) + (sample6 * w6)) + (sample7 * w7)) + (sample8 * w8)) + (sample9 * w9)) + (sample10 * w10)) + (sample11 * w11)) + (sample12 * w12)) + (sample13 * w13)) + (sample14 * w14)) + (sample15 * w15);
    return sum * weight_sum_inv;
}

highp vec3 tex2Dblur3x3resize(highp sampler2D tex, highp vec2 tex_uv_1, highp vec2 dxdy, highp float sigma)
{
    highp float denom_inv = 0.5 / (sigma * sigma);
    highp vec2 sample4_uv = tex_uv_1;
    highp vec2 dx = vec2(dxdy.x, 0.0);
    highp vec2 dy = vec2(0.0, dxdy.y);
    highp vec2 sample1_uv = sample4_uv - dy;
    highp vec2 sample7_uv = sample4_uv + dy;
    highp vec2 param = sample1_uv - dx;
    highp vec3 sample0 = tex2D_linearize(tex, param).xyz;
    highp vec2 param_1 = sample1_uv;
    highp vec3 sample1 = tex2D_linearize(tex, param_1).xyz;
    highp vec2 param_2 = sample1_uv + dx;
    highp vec3 sample2 = tex2D_linearize(tex, param_2).xyz;
    highp vec2 param_3 = sample4_uv - dx;
    highp vec3 sample3 = tex2D_linearize(tex, param_3).xyz;
    highp vec2 param_4 = sample4_uv;
    highp vec3 sample4 = tex2D_linearize(tex, param_4).xyz;
    highp vec2 param_5 = sample4_uv + dx;
    highp vec3 sample5 = tex2D_linearize(tex, param_5).xyz;
    highp vec2 param_6 = sample7_uv - dx;
    highp vec3 sample6 = tex2D_linearize(tex, param_6).xyz;
    highp vec2 param_7 = sample7_uv;
    highp vec3 sample7 = tex2D_linearize(tex, param_7).xyz;
    highp vec2 param_8 = sample7_uv + dx;
    highp vec3 sample8 = tex2D_linearize(tex, param_8).xyz;
    highp float w4 = 1.0;
    highp float w1_3_5_7 = exp((-1.0) * denom_inv);
    highp float w0_2_6_8 = exp((-2.0) * denom_inv);
    highp float weight_sum_inv = 1.0 / (w4 + (4.0 * (w1_3_5_7 + w0_2_6_8)));
    highp vec3 sum = ((sample4 * w4) + ((((sample1 + sample3) + sample5) + sample7) * w1_3_5_7)) + ((((sample0 + sample2) + sample6) + sample8) * w0_2_6_8);
    return sum * weight_sum_inv;
}

highp vec3 tex2Dblur3x3resize(highp sampler2D tex, highp vec2 tex_uv_1, highp vec2 dxdy)
{
    highp vec2 param = tex_uv_1;
    highp vec2 param_1 = dxdy;
    highp float param_2 = blur3_std_dev;
    return tex2Dblur3x3resize(tex, param, param_1, param_2);
}

highp float get_pass_output_gamma()
{
    return 1.0;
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
    bloom_approx_scale_x = params.OutputSize.x / params.SourceSize.y;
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
    aa_level = 12.0;
    aa_filter = 6.0;
    aa_temporal = false;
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
    bloom_approx_filter = (bloom_approx_filter_static > 1.5) ? 0.0 : bloom_approx_filter_static;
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
    gba_gamma = 3.5;
    interlace_detect = global.interlace_detect_toggle != 0.0;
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
    blur3_std_dev = 0.626660168170928955078125;
    blur4_std_dev = 0.66171872615814208984375;
    blur5_std_dev = 0.984570324420928955078125;
    blur6_std_dev = 1.02626955509185791015625;
    blur7_std_dev = 1.3610351085662841796875;
    blur8_std_dev = 1.4080078601837158203125;
    blur9_std_dev = 1.75332033634185791015625;
    blur10_std_dev = 1.80478513240814208984375;
    blur11_std_dev = 2.1598632335662841796875;
    blur12_std_dev = 2.215234279632568359375;
    blur17_std_dev = 3.4553558826446533203125;
    blur25_std_dev = 5.3409576416015625;
    blur31_std_dev = 6.86488056182861328125;
    blur43_std_dev = 10.1852054595947265625;
    error_blurring = 0.5;
    bloom_diff_thresh = 0.00390625;
    highp vec2 texture_size_ = params.SourceSize.xy;
    highp vec2 tex_uv_r;
    highp vec2 tex_uv_g;
    highp vec2 tex_uv_b;
    if (beam_misconvergence)
    {
        highp vec2 uv_scanline_step_1 = uv_scanline_step;
        highp vec2 convergence_offsets_r = get_convergence_offsets_r_vector();
        highp vec2 convergence_offsets_g = get_convergence_offsets_g_vector();
        highp vec2 convergence_offsets_b = get_convergence_offsets_b_vector();
        tex_uv_r = tex_uv - (convergence_offsets_r * uv_scanline_step_1);
        tex_uv_g = tex_uv - (convergence_offsets_g * uv_scanline_step_1);
        tex_uv_b = tex_uv - (convergence_offsets_b * uv_scanline_step_1);
    }
    highp float param = params.OutputSize.x;
    highp float param_1 = estimated_viewport_size_x;
    highp float bloom_approx_sigma = get_bloom_approx_sigma(param, param_1);
    highp vec3 color_r;
    highp vec3 color_g;
    highp vec3 color_b;
    highp vec3 color;
    if (bloom_approx_filter > 1.5)
    {
        if (beam_misconvergence)
        {
            highp vec2 param_2 = tex_uv_r;
            highp vec2 param_3 = blur_dxdy;
            highp vec2 param_4 = texture_size_;
            highp vec2 param_5 = texture_size_inv;
            highp vec2 param_6 = tex_uv_to_pixel_scale;
            highp float param_7 = bloom_approx_sigma;
            color_r = tex2Dresize_gaussian4x4(ORIG_LINEARIZED, param_2, param_3, param_4, param_5, param_6, param_7);
            highp vec2 param_8 = tex_uv_g;
            highp vec2 param_9 = blur_dxdy;
            highp vec2 param_10 = texture_size_;
            highp vec2 param_11 = texture_size_inv;
            highp vec2 param_12 = tex_uv_to_pixel_scale;
            highp float param_13 = bloom_approx_sigma;
            color_g = tex2Dresize_gaussian4x4(ORIG_LINEARIZED, param_8, param_9, param_10, param_11, param_12, param_13);
            highp vec2 param_14 = tex_uv_b;
            highp vec2 param_15 = blur_dxdy;
            highp vec2 param_16 = texture_size_;
            highp vec2 param_17 = texture_size_inv;
            highp vec2 param_18 = tex_uv_to_pixel_scale;
            highp float param_19 = bloom_approx_sigma;
            color_b = tex2Dresize_gaussian4x4(ORIG_LINEARIZED, param_14, param_15, param_16, param_17, param_18, param_19);
        }
        else
        {
            highp vec2 param_20 = tex_uv;
            highp vec2 param_21 = blur_dxdy;
            highp vec2 param_22 = texture_size_;
            highp vec2 param_23 = texture_size_inv;
            highp vec2 param_24 = tex_uv_to_pixel_scale;
            highp float param_25 = bloom_approx_sigma;
            color = tex2Dresize_gaussian4x4(ORIG_LINEARIZED, param_20, param_21, param_22, param_23, param_24, param_25);
        }
    }
    else
    {
        if (bloom_approx_filter > 0.5)
        {
            if (beam_misconvergence)
            {
                highp vec2 param_26 = tex_uv_r;
                highp vec2 param_27 = blur_dxdy;
                highp float param_28 = bloom_approx_sigma;
                color_r = tex2Dblur3x3resize(ORIG_LINEARIZED, param_26, param_27, param_28);
                highp vec2 param_29 = tex_uv_g;
                highp vec2 param_30 = blur_dxdy;
                highp float param_31 = bloom_approx_sigma;
                color_g = tex2Dblur3x3resize(ORIG_LINEARIZED, param_29, param_30, param_31);
                highp vec2 param_32 = tex_uv_b;
                highp vec2 param_33 = blur_dxdy;
                highp float param_34 = bloom_approx_sigma;
                color_b = tex2Dblur3x3resize(ORIG_LINEARIZED, param_32, param_33, param_34);
            }
            else
            {
                highp vec2 param_35 = tex_uv;
                highp vec2 param_36 = blur_dxdy;
                color = tex2Dblur3x3resize(ORIG_LINEARIZED, param_35, param_36);
            }
        }
        else
        {
            if (beam_misconvergence)
            {
                highp vec2 param_37 = tex_uv_r;
                color_r = tex2D_linearize(ORIG_LINEARIZED, param_37).xyz;
                highp vec2 param_38 = tex_uv_g;
                color_g = tex2D_linearize(ORIG_LINEARIZED, param_38).xyz;
                highp vec2 param_39 = tex_uv_b;
                color_b = tex2D_linearize(ORIG_LINEARIZED, param_39).xyz;
            }
            else
            {
                highp vec2 param_40 = tex_uv;
                color = tex2D_linearize(ORIG_LINEARIZED, param_40).xyz;
            }
        }
    }
    if (beam_misconvergence)
    {
        color = vec3(color_r.x, color_g.y, color_b.z);
    }
    highp vec4 param_41 = vec4(color, 1.0);
    FragColor = encode_output(param_41);
}

