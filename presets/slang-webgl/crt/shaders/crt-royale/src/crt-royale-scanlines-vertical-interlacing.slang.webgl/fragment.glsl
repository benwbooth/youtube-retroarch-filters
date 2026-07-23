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
};

uniform Push params;

uniform highp sampler2D Source;

in highp float pixel_height_in_scanlines;
in highp vec2 tex_uv;
in highp vec2 il_step_multiple;
in highp vec2 uv_step;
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

highp vec2 get_last_scanline_uv(highp vec2 tex_uv_1, highp vec2 tex_size, highp vec2 texture_size_inv, highp vec2 il_step_multiple_1, highp float FrameCount, out highp float dist)
{
    highp float field_offset = floor(il_step_multiple_1.y * 0.75) * mod(FrameCount + global.interlace_bff, 2.0);
    highp vec2 curr_texel = tex_uv_1 * tex_size;
    highp vec2 prev_texel_num = floor(curr_texel - vec2(under_half));
    highp float wrong_field = mod(prev_texel_num.y + field_offset, il_step_multiple_1.y);
    highp vec2 scanline_texel_num = prev_texel_num - vec2(0.0, wrong_field);
    highp vec2 scanline_texel = scanline_texel_num + vec2(0.5);
    highp vec2 scanline_uv = scanline_texel * texture_size_inv;
    dist = (curr_texel.y - scanline_texel.y) / il_step_multiple_1.y;
    return scanline_uv;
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

highp vec3 get_convergence_offsets_y_vector()
{
    return vec3(global.convergence_offset_y_r, global.convergence_offset_y_g, global.convergence_offset_y_b);
}

highp vec3 get_gaussian_sigma(highp vec3 color, highp float sigma_range)
{
    if (beam_spot_shape_function < 0.5)
    {
        return vec3(global.beam_min_sigma) + (pow(color, vec3(global.beam_spot_power)) * sigma_range);
    }
    else
    {
        highp vec3 color_minus_1 = color - vec3(1.0);
        return vec3(global.beam_min_sigma) + (sqrt(vec3(1.0) - (color_minus_1 * color_minus_1)) * sigma_range);
    }
}

highp vec3 get_generalized_gaussian_beta(highp vec3 color, highp float shape_range)
{
    return vec3(global.beam_min_shape) + (pow(color, vec3(global.beam_shape_power)) * shape_range);
}

highp vec3 gamma_impl(highp vec3 s, highp vec3 s_inv)
{
    highp vec3 g = vec3(1.12906825542449951171875);
    highp vec3 c0 = vec3(0.810911953449249267578125);
    highp vec3 c1 = vec3(0.4808354675769805908203125);
    highp vec3 e = vec3(2.71828174591064453125);
    highp vec3 sph = s + vec3(0.5);
    highp vec3 lanczos_sum = c0 + (c1 / (s + vec3(1.0)));
    highp vec3 base = (sph + g) / e;
    return (pow(base, sph) * lanczos_sum) * s_inv;
}

highp vec3 uigamma_large_z_impl(highp vec3 s, highp vec3 z)
{
    highp vec3 numerator = pow(z, s) * exp(-z);
    highp vec3 denom = (vec3(7.0) + z) - s;
    denom = ((vec3(5.0) + z) - s) + (((s * 3.0) - vec3(9.0)) / denom);
    denom = ((vec3(3.0) + z) - s) + (((s * 2.0) - vec3(4.0)) / denom);
    denom = ((vec3(1.0) + z) - s) + ((s - vec3(1.0)) / denom);
    return numerator / denom;
}

highp vec3 ligamma_small_z_impl(highp vec3 s, highp vec3 z, highp vec3 s_inv)
{
    highp vec3 scale = pow(z, s);
    highp vec3 sum = s_inv;
    highp vec3 z_sq = z * z;
    highp vec3 denom1 = s + vec3(1.0);
    highp vec3 denom2 = (s * 2.0) + vec3(4.0);
    highp vec3 denom3 = (s * 6.0) + vec3(18.0);
    sum -= (z / denom1);
    sum += (z_sq / denom2);
    sum -= ((z * z_sq) / denom3);
    return scale * sum;
}

highp vec3 normalized_ligamma_impl(highp vec3 s, highp vec3 z, highp vec3 s_inv, highp vec3 gamma_s_inv)
{
    highp vec3 thresh = vec3(0.775075018405914306640625);
    bvec3 z_is_large;
    z_is_large.x = z.x > thresh.x;
    z_is_large.y = z.y > thresh.y;
    z_is_large.z = z.z > thresh.z;
    highp vec3 param = s;
    highp vec3 param_1 = z;
    highp vec3 large_z = vec3(1.0) - (uigamma_large_z_impl(param, param_1) * gamma_s_inv);
    highp vec3 param_2 = s;
    highp vec3 param_3 = z;
    highp vec3 param_4 = s_inv;
    highp vec3 small_z = ligamma_small_z_impl(param_2, param_3, param_4) * gamma_s_inv;
    bvec3 inverse_z_is_large = not(z_is_large);
    return (large_z * vec3(z_is_large)) + (small_z * vec3(inverse_z_is_large));
}

highp vec3 scanline_generalized_gaussian_integral_contrib(highp vec3 dist, highp vec3 color, highp float pixel_height, highp float sigma_range, highp float shape_range)
{
    highp vec3 param = color;
    highp float param_1 = sigma_range;
    highp vec3 alpha = get_gaussian_sigma(param, param_1) * 1.41421353816986083984375;
    highp vec3 param_2 = color;
    highp float param_3 = shape_range;
    highp vec3 beta = get_generalized_gaussian_beta(param_2, param_3);
    highp vec3 alpha_inv = vec3(1.0) / alpha;
    highp vec3 s = vec3(1.0) / beta;
    highp vec3 ph_offset = vec3(pixel_height * 0.5);
    highp vec3 param_4 = s;
    highp vec3 param_5 = beta;
    highp vec3 gamma_s_inv = vec3(1.0) / gamma_impl(param_4, param_5);
    highp vec3 dist1 = dist + ph_offset;
    highp vec3 dist0 = dist - ph_offset;
    highp vec3 param_6 = s;
    highp vec3 param_7 = pow(abs(dist1) * alpha_inv, beta);
    highp vec3 param_8 = beta;
    highp vec3 param_9 = gamma_s_inv;
    highp vec3 integral_high = sign(dist1) * normalized_ligamma_impl(param_6, param_7, param_8, param_9);
    highp vec3 param_10 = s;
    highp vec3 param_11 = pow(abs(dist0) * alpha_inv, beta);
    highp vec3 param_12 = beta;
    highp vec3 param_13 = gamma_s_inv;
    highp vec3 integral_low = sign(dist0) * normalized_ligamma_impl(param_10, param_11, param_12, param_13);
    return ((color * 0.5) * (integral_high - integral_low)) / vec3(pixel_height);
}

highp vec3 scanline_generalized_gaussian_sampled_contrib(highp vec3 dist, highp vec3 color, highp float pixel_height, highp float sigma_range, highp float shape_range)
{
    highp vec3 param = color;
    highp float param_1 = sigma_range;
    highp vec3 alpha = get_gaussian_sigma(param, param_1) * 1.41421353816986083984375;
    highp vec3 param_2 = color;
    highp float param_3 = shape_range;
    highp vec3 beta = get_generalized_gaussian_beta(param_2, param_3);
    highp vec3 alpha_inv = vec3(1.0) / alpha;
    highp vec3 beta_inv = vec3(1.0) / beta;
    highp vec3 param_4 = beta_inv;
    highp vec3 param_5 = beta;
    highp vec3 scale = (((color * beta) * 0.5) * alpha_inv) / gamma_impl(param_4, param_5);
    if (beam_antialias_level > 0.5)
    {
        highp vec3 sample_offset = vec3(pixel_height / 3.0);
        highp vec3 dist2 = dist + sample_offset;
        highp vec3 dist3 = abs(dist - sample_offset);
        highp vec3 weight1 = exp(-pow(abs(dist * alpha_inv), beta));
        highp vec3 weight2 = exp(-pow(abs(dist2 * alpha_inv), beta));
        highp vec3 weight3 = exp(-pow(abs(dist3 * alpha_inv), beta));
        return (scale / vec3(3.0)) * ((weight1 + weight2) + weight3);
    }
    else
    {
        return scale * exp(-pow(abs(dist * alpha_inv), beta));
    }
}

highp vec3 erf6(highp vec3 x)
{
    highp vec3 one = vec3(1.0);
    highp vec3 sign_x = sign(x);
    highp vec3 t = one / (one + (abs(x) * 0.470470011234283447265625));
    highp vec3 result = one - ((t * (vec3(0.348024189472198486328125) + (t * (vec3(-0.095879800617694854736328125) + (t * 0.747855603694915771484375))))) * exp(-(x * x)));
    return result * sign_x;
}

highp vec3 erf(highp vec3 x)
{
    highp vec3 param = x;
    return erf6(param);
}

highp vec3 scanline_gaussian_integral_contrib(highp vec3 dist, highp vec3 color, highp float pixel_height, highp float sigma_range)
{
    highp vec3 param = color;
    highp float param_1 = sigma_range;
    highp vec3 sigma = get_gaussian_sigma(param, param_1);
    highp vec3 ph_offset = vec3(pixel_height * 0.5);
    highp vec3 denom_inv = vec3(1.0) / (sigma * 1.41421353816986083984375);
    highp vec3 param_2 = (dist + ph_offset) * denom_inv;
    highp vec3 integral_high = erf(param_2);
    highp vec3 param_3 = (dist - ph_offset) * denom_inv;
    highp vec3 integral_low = erf(param_3);
    return ((color * 0.5) * (integral_high - integral_low)) / vec3(pixel_height);
}

highp vec3 scanline_gaussian_sampled_contrib(highp vec3 dist, highp vec3 color, highp float pixel_height, highp float sigma_range)
{
    highp vec3 param = color;
    highp float param_1 = sigma_range;
    highp vec3 sigma = get_gaussian_sigma(param, param_1);
    highp vec3 sigma_inv = vec3(1.0) / sigma;
    highp vec3 inner_denom_inv = (sigma_inv * 0.5) * sigma_inv;
    highp vec3 outer_denom_inv = sigma_inv / vec3(sqrt(2.0 * pi));
    if (beam_antialias_level > 0.5)
    {
        highp vec3 sample_offset = vec3(pixel_height / 3.0);
        highp vec3 dist2 = dist + sample_offset;
        highp vec3 dist3 = abs(dist - sample_offset);
        highp vec3 scale = (color / vec3(3.0)) * outer_denom_inv;
        highp vec3 weight1 = exp((-(dist * dist)) * inner_denom_inv);
        highp vec3 weight2 = exp((-(dist2 * dist2)) * inner_denom_inv);
        highp vec3 weight3 = exp((-(dist3 * dist3)) * inner_denom_inv);
        return scale * ((weight1 + weight2) + weight3);
    }
    else
    {
        return (color * exp((-(dist * dist)) * inner_denom_inv)) * outer_denom_inv;
    }
}

highp vec3 scanline_contrib(highp vec3 dist, highp vec3 color, highp float pixel_height, highp float sigma_range, highp float shape_range)
{
    if (beam_generalized_gaussian)
    {
        if (beam_antialias_level > 1.5)
        {
            highp vec3 param = dist;
            highp vec3 param_1 = color;
            highp float param_2 = pixel_height;
            highp float param_3 = sigma_range;
            highp float param_4 = shape_range;
            return scanline_generalized_gaussian_integral_contrib(param, param_1, param_2, param_3, param_4);
        }
        else
        {
            highp vec3 param_5 = dist;
            highp vec3 param_6 = color;
            highp float param_7 = pixel_height;
            highp float param_8 = sigma_range;
            highp float param_9 = shape_range;
            return scanline_generalized_gaussian_sampled_contrib(param_5, param_6, param_7, param_8, param_9);
        }
    }
    else
    {
        if (beam_antialias_level > 1.5)
        {
            highp vec3 param_10 = dist;
            highp vec3 param_11 = color;
            highp float param_12 = pixel_height;
            highp float param_13 = sigma_range;
            return scanline_gaussian_integral_contrib(param_10, param_11, param_12, param_13);
        }
        else
        {
            highp vec3 param_14 = dist;
            highp vec3 param_15 = color;
            highp float param_16 = pixel_height;
            highp float param_17 = sigma_range;
            return scanline_gaussian_sampled_contrib(param_14, param_15, param_16, param_17);
        }
    }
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
    highp vec2 texture_size_ = params.SourceSize.xy;
    highp vec2 texture_size_inv = vec2(1.0) / texture_size_;
    highp float FrameCount = float(params.FrameCount);
    highp float ph = pixel_height_in_scanlines;
    highp vec2 param = tex_uv;
    highp vec2 param_1 = texture_size_;
    highp vec2 param_2 = texture_size_inv;
    highp vec2 param_3 = il_step_multiple;
    highp float param_4 = FrameCount;
    highp float param_5;
    highp vec2 _1157 = get_last_scanline_uv(param, param_1, param_2, param_3, param_4, param_5);
    highp float dist = param_5;
    highp vec2 scanline_uv = _1157;
    highp vec2 v_step = vec2(0.0, uv_step.y);
    highp vec2 param_6 = scanline_uv;
    highp vec3 scanline2_color = tex2D_linearize(Source, param_6).xyz;
    highp vec2 param_7 = scanline_uv + v_step;
    highp vec3 scanline3_color = tex2D_linearize(Source, param_7).xyz;
    highp vec3 scanline1_color;
    highp vec3 scanline4_color;
    highp vec3 scanline0_color;
    highp vec3 scanline5_color;
    highp float dist_round;
    highp vec3 scanline_outside_color;
    if (beam_num_scanlines > 5.5)
    {
        highp vec2 param_8 = scanline_uv - v_step;
        scanline1_color = tex2D_linearize(Source, param_8).xyz;
        highp vec2 param_9 = scanline_uv + (v_step * 2.0);
        scanline4_color = tex2D_linearize(Source, param_9).xyz;
        highp vec2 param_10 = scanline_uv - (v_step * 2.0);
        scanline0_color = tex2D_linearize(Source, param_10).xyz;
        highp vec2 param_11 = scanline_uv + (v_step * 3.0);
        scanline5_color = tex2D_linearize(Source, param_11).xyz;
    }
    else
    {
        if (beam_num_scanlines > 4.5)
        {
            highp vec2 param_12 = scanline_uv - v_step;
            scanline1_color = tex2D_linearize(Source, param_12).xyz;
            highp vec2 param_13 = scanline_uv + (v_step * 2.0);
            scanline4_color = tex2D_linearize(Source, param_13).xyz;
            dist_round = round(dist);
            highp vec2 sample_0_or_5_uv_off = mix(v_step * (-2.0), v_step * 3.0, vec2(dist_round));
            highp vec2 param_14 = scanline_uv + sample_0_or_5_uv_off;
            scanline_outside_color = tex2D_linearize(Source, param_14).xyz;
        }
        else
        {
            if (beam_num_scanlines > 3.5)
            {
                highp vec2 param_15 = scanline_uv - v_step;
                scanline1_color = tex2D_linearize(Source, param_15).xyz;
                highp vec2 param_16 = scanline_uv + (v_step * 2.0);
                scanline4_color = tex2D_linearize(Source, param_16).xyz;
            }
            else
            {
                if (beam_num_scanlines > 2.5)
                {
                    dist_round = round(dist);
                    highp vec2 sample_1or4_uv_off = mix(-v_step, v_step * 2.0, vec2(dist_round));
                    highp vec2 param_17 = scanline_uv + sample_1or4_uv_off;
                    scanline_outside_color = tex2D_linearize(Source, param_17).xyz;
                }
            }
        }
    }
    highp vec3 dist2 = vec3(dist);
    if (beam_misconvergence)
    {
        highp vec3 convergence_offsets_vert_rgb = get_convergence_offsets_y_vector();
        dist2 = vec3(dist) - convergence_offsets_vert_rgb;
    }
    highp float sigma_range = max(global.beam_max_sigma, global.beam_min_sigma) - global.beam_min_sigma;
    highp float shape_range = max(global.beam_max_shape, global.beam_min_shape) - global.beam_min_shape;
    highp vec3 param_18 = dist2;
    highp vec3 param_19 = scanline2_color;
    highp float param_20 = ph;
    highp float param_21 = sigma_range;
    highp float param_22 = shape_range;
    highp vec3 scanline2_contrib = scanline_contrib(param_18, param_19, param_20, param_21, param_22);
    highp vec3 param_23 = abs(vec3(1.0) - dist2);
    highp vec3 param_24 = scanline3_color;
    highp float param_25 = ph;
    highp float param_26 = sigma_range;
    highp float param_27 = shape_range;
    highp vec3 scanline3_contrib = scanline_contrib(param_23, param_24, param_25, param_26, param_27);
    highp vec3 scanline_intensity = scanline2_contrib + scanline3_contrib;
    if (beam_num_scanlines > 5.5)
    {
        highp vec3 param_28 = dist2 + vec3(2.0);
        highp vec3 param_29 = scanline0_color;
        highp float param_30 = ph;
        highp float param_31 = sigma_range;
        highp float param_32 = shape_range;
        highp vec3 scanline0_contrib = scanline_contrib(param_28, param_29, param_30, param_31, param_32);
        highp vec3 param_33 = dist2 + vec3(1.0);
        highp vec3 param_34 = scanline1_color;
        highp float param_35 = ph;
        highp float param_36 = sigma_range;
        highp float param_37 = shape_range;
        highp vec3 scanline1_contrib = scanline_contrib(param_33, param_34, param_35, param_36, param_37);
        highp vec3 param_38 = abs(vec3(2.0) - dist2);
        highp vec3 param_39 = scanline4_color;
        highp float param_40 = ph;
        highp float param_41 = sigma_range;
        highp float param_42 = shape_range;
        highp vec3 scanline4_contrib = scanline_contrib(param_38, param_39, param_40, param_41, param_42);
        highp vec3 param_43 = abs(vec3(3.0) - dist2);
        highp vec3 param_44 = scanline5_color;
        highp float param_45 = ph;
        highp float param_46 = sigma_range;
        highp float param_47 = shape_range;
        highp vec3 scanline5_contrib = scanline_contrib(param_43, param_44, param_45, param_46, param_47);
        scanline_intensity += (((scanline0_contrib + scanline1_contrib) + scanline4_contrib) + scanline5_contrib);
    }
    else
    {
        if (beam_num_scanlines > 4.5)
        {
            highp vec3 param_48 = dist2 + vec3(1.0);
            highp vec3 param_49 = scanline1_color;
            highp float param_50 = ph;
            highp float param_51 = sigma_range;
            highp float param_52 = shape_range;
            highp vec3 scanline1_contrib_1 = scanline_contrib(param_48, param_49, param_50, param_51, param_52);
            highp vec3 param_53 = abs(vec3(2.0) - dist2);
            highp vec3 param_54 = scanline4_color;
            highp float param_55 = ph;
            highp float param_56 = sigma_range;
            highp float param_57 = shape_range;
            highp vec3 scanline4_contrib_1 = scanline_contrib(param_53, param_54, param_55, param_56, param_57);
            highp vec3 dist0or5 = mix(dist2 + vec3(2.0), vec3(3.0) - dist2, vec3(dist_round));
            highp vec3 param_58 = dist0or5;
            highp vec3 param_59 = scanline_outside_color;
            highp float param_60 = ph;
            highp float param_61 = sigma_range;
            highp float param_62 = shape_range;
            highp vec3 scanline0or5_contrib = scanline_contrib(param_58, param_59, param_60, param_61, param_62);
            scanline_intensity += ((scanline1_contrib_1 + scanline4_contrib_1) + scanline0or5_contrib);
        }
        else
        {
            if (beam_num_scanlines > 3.5)
            {
                highp vec3 param_63 = dist2 + vec3(1.0);
                highp vec3 param_64 = scanline1_color;
                highp float param_65 = ph;
                highp float param_66 = sigma_range;
                highp float param_67 = shape_range;
                highp vec3 scanline1_contrib_2 = scanline_contrib(param_63, param_64, param_65, param_66, param_67);
                highp vec3 param_68 = abs(vec3(2.0) - dist2);
                highp vec3 param_69 = scanline4_color;
                highp float param_70 = ph;
                highp float param_71 = sigma_range;
                highp float param_72 = shape_range;
                highp vec3 scanline4_contrib_2 = scanline_contrib(param_68, param_69, param_70, param_71, param_72);
                scanline_intensity += (scanline1_contrib_2 + scanline4_contrib_2);
            }
            else
            {
                if (beam_num_scanlines > 2.5)
                {
                    highp vec3 dist1or4 = mix(dist2 + vec3(1.0), vec3(2.0) - dist2, vec3(dist_round));
                    highp vec3 param_73 = dist1or4;
                    highp vec3 param_74 = scanline_outside_color;
                    highp float param_75 = ph;
                    highp float param_76 = sigma_range;
                    highp float param_77 = shape_range;
                    highp vec3 scanline1or4_contrib = scanline_contrib(param_73, param_74, param_75, param_76, param_77);
                    scanline_intensity += scanline1or4_contrib;
                }
            }
        }
    }
    highp vec4 param_78 = vec4(scanline_intensity * levels_autodim_temp, 1.0);
    FragColor = encode_output(param_78);
}

