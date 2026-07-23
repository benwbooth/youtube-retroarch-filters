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
    highp vec4 MASKED_SCANLINESSize;
    highp vec4 HALATION_BLURSize;
    highp vec4 BRIGHTPASSSize;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D MASKED_SCANLINES;
uniform highp sampler2D BRIGHTPASS;
uniform highp sampler2D HALATION_BLUR;

in highp float bloom_sigma_runtime;
in highp vec2 bloom_tex_uv;
in highp vec2 bloom_dxdy;
in highp vec2 scanline_tex_uv;
in highp vec2 brightpass_tex_uv;
in highp vec2 halation_tex_uv;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 video_uv;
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
highp float mask_min_allowed_tile_size;
highp float mask_min_expected_tile_size;
highp float pi_over_lobes;
highp float max_sinc_resize_samples_float;
highp float max_sinc_resize_samples_m4;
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

highp float get_min_sigma_to_blur_triad(highp float triad_size, highp float thresh)
{
    return ((-0.0516799986362457275390625) + (0.611299991607666015625 * triad_size)) - ((1.1219999790191650390625 * triad_size) * sqrt(0.00041599999531172215938568115234375 + thresh));
}

highp float get_final_bloom_sigma(highp float bloom_sigma_runtime_1)
{
    highp float param = mask_triad_size_desired_static;
    highp float param_1 = bloom_diff_thresh;
    highp float bloom_sigma_optimistic = get_min_sigma_to_blur_triad(param, param_1);
    return bloom_sigma_runtime_1;
}

highp float get_fast_gaussian_weight_sum_inv(highp float sigma)
{
    return min(exp(exp(0.3483484089374542236328125 / (sigma - 0.086058728396892547607421875))), 0.3993345797061920166015625 / sigma);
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

highp vec3 tex2Dblur17fast(highp sampler2D tex, highp vec2 tex_uv, highp vec2 dxdy, highp float sigma)
{
    highp float denom_inv = 0.5 / (sigma * sigma);
    highp float w0 = 1.0;
    highp float w1 = exp((-1.0) * denom_inv);
    highp float w2 = exp((-4.0) * denom_inv);
    highp float w3 = exp((-9.0) * denom_inv);
    highp float w4 = exp((-16.0) * denom_inv);
    highp float w5 = exp((-25.0) * denom_inv);
    highp float w6 = exp((-36.0) * denom_inv);
    highp float w7 = exp((-49.0) * denom_inv);
    highp float w8 = exp((-64.0) * denom_inv);
    highp float param = sigma;
    highp float weight_sum_inv = get_fast_gaussian_weight_sum_inv(param);
    highp float w1_2 = w1 + w2;
    highp float w3_4 = w3 + w4;
    highp float w5_6 = w5 + w6;
    highp float w7_8 = w7 + w8;
    highp float w1_2_ratio = w2 / w1_2;
    highp float w3_4_ratio = w4 / w3_4;
    highp float w5_6_ratio = w6 / w5_6;
    highp float w7_8_ratio = w8 / w7_8;
    highp vec3 sum = vec3(0.0);
    highp vec2 param_1 = tex_uv - (dxdy * (7.0 + w7_8_ratio));
    sum += (tex2D_linearize(tex, param_1).xyz * w7_8);
    highp vec2 param_2 = tex_uv - (dxdy * (5.0 + w5_6_ratio));
    sum += (tex2D_linearize(tex, param_2).xyz * w5_6);
    highp vec2 param_3 = tex_uv - (dxdy * (3.0 + w3_4_ratio));
    sum += (tex2D_linearize(tex, param_3).xyz * w3_4);
    highp vec2 param_4 = tex_uv - (dxdy * (1.0 + w1_2_ratio));
    sum += (tex2D_linearize(tex, param_4).xyz * w1_2);
    highp vec2 param_5 = tex_uv;
    sum += (tex2D_linearize(tex, param_5).xyz * w0);
    highp vec2 param_6 = tex_uv + (dxdy * (1.0 + w1_2_ratio));
    sum += (tex2D_linearize(tex, param_6).xyz * w1_2);
    highp vec2 param_7 = tex_uv + (dxdy * (3.0 + w3_4_ratio));
    sum += (tex2D_linearize(tex, param_7).xyz * w3_4);
    highp vec2 param_8 = tex_uv + (dxdy * (5.0 + w5_6_ratio));
    sum += (tex2D_linearize(tex, param_8).xyz * w5_6);
    highp vec2 param_9 = tex_uv + (dxdy * (7.0 + w7_8_ratio));
    sum += (tex2D_linearize(tex, param_9).xyz * w7_8);
    return sum * weight_sum_inv;
}

highp vec3 tex2DblurNfast(highp sampler2D _texture, highp vec2 tex_uv, highp vec2 dxdy, highp float sigma)
{
    highp vec2 param = tex_uv;
    highp vec2 param_1 = dxdy;
    highp float param_2 = sigma;
    return tex2Dblur17fast(_texture, param, param_1, param_2);
}

highp float get_mask_amplify()
{
    highp float mask_grille_amplify = 1.0 / mask_grille_avg_color;
    highp float mask_slot_amplify = 1.0 / mask_slot_avg_color;
    highp float mask_shadow_amplify = 1.0 / mask_shadow_avg_color;
    highp float _321;
    if (global.mask_type < 0.5)
    {
        _321 = mask_grille_amplify;
    }
    else
    {
        _321 = (global.mask_type < 1.5) ? mask_slot_amplify : mask_shadow_amplify;
    }
    return _321;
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
    mask_min_allowed_tile_size = ceil(mask_min_allowed_triad_size * mask_triads_per_tile);
    mask_min_expected_tile_size = mask_min_allowed_tile_size;
    pi_over_lobes = pi / mask_sinc_lobes;
    max_sinc_resize_samples_float = ((2.0 * mask_sinc_lobes) * mask_resize_src_lut_size.x) / mask_min_expected_tile_size;
    max_sinc_resize_samples_m4 = ceil(max_sinc_resize_samples_float * 0.25) * 4.0;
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
    highp float param = bloom_sigma_runtime;
    highp float bloom_sigma = get_final_bloom_sigma(param);
    highp vec2 param_1 = bloom_tex_uv;
    highp vec2 param_2 = bloom_dxdy;
    highp float param_3 = bloom_sigma;
    highp vec3 blurred_brightpass = tex2DblurNfast(Source, param_1, param_2, param_3);
    highp vec2 param_4 = scanline_tex_uv;
    highp vec3 intensity_dim = tex2D_linearize(MASKED_SCANLINES, param_4).xyz;
    highp float auto_dim_factor = levels_autodim_temp;
    highp float undim_factor = 1.0 / auto_dim_factor;
    highp float mask_amplify = get_mask_amplify();
    highp vec2 param_5 = brightpass_tex_uv;
    highp vec3 brightpass = tex2D_linearize(BRIGHTPASS, param_5).xyz;
    highp vec3 dimpass = intensity_dim - brightpass;
    highp vec3 phosphor_bloom = (((dimpass + blurred_brightpass) * mask_amplify) * undim_factor) * global.levels_contrast;
    highp vec2 param_6 = halation_tex_uv;
    highp vec3 diffusion_color = tex2D_linearize(HALATION_BLUR, param_6).xyz * global.levels_contrast;
    highp vec3 final_bloom = mix(phosphor_bloom, diffusion_color, vec3(global.diffusion_weight));
    highp vec4 param_7 = vec4(final_bloom, 1.0);
    FragColor = encode_output(param_7);
}

