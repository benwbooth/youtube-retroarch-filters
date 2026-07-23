#version 300 es

struct UBO
{
    mat4 MVP;
    float crt_gamma;
    float lcd_gamma;
    float levels_contrast;
    float bloom_underestimate_levels;
    float bloom_excess;
    float beam_min_sigma;
    float beam_max_sigma;
    float beam_spot_power;
    float beam_min_shape;
    float beam_max_shape;
    float beam_shape_power;
    float beam_horiz_filter;
    float beam_horiz_sigma;
    float beam_horiz_linear_rgb_weight;
    float convergence_offset_x_r;
    float convergence_offset_x_g;
    float convergence_offset_x_b;
    float convergence_offset_y_r;
    float convergence_offset_y_g;
    float convergence_offset_y_b;
    float mask_type;
    float mask_num_triads_desired;
    float mask_triad_size_desired;
    float mask_specify_num_triads;
    float aa_subpixel_r_offset_x_runtime;
    float aa_subpixel_r_offset_y_runtime;
    float aa_cubic_c;
    float aa_gauss_sigma;
    float interlace_bff;
    float interlace_1080i;
    float interlace_detect_toggle;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    vec4 VERTICAL_SCANLINESSize;
    vec4 MASK_RESIZESize;
    float geom_d;
    float geom_R;
    float geom_cornersize;
    float geom_cornersmooth;
    float geom_x_tilt;
    float geom_y_tilt;
    float geom_overscanx;
    float geom_overscany;
    float geom_center_x;
    float geom_center_y;
    float geom_curvature;
    float geom_invert_aspect;
};

uniform Push params;

out vec2 sinangle;
out vec2 cosangle;
layout(location = 0) in vec4 Position;
out vec2 video_uv;
layout(location = 1) in vec2 TexCoord;
out vec3 stretch;
out float d2;
out float R_d_cx_cy;
out vec2 scanline_texture_size_inv;
out vec4 mask_tile_start_uv_and_size;
out vec2 mask_tiles_per_screen;
float bloom_approx_scale_x;
float max_viewport_size_x;
float crt_gamma_static;
float lcd_gamma_static;
float levels_contrast_static;
float levels_autodim_temp;
float halation_weight_static;
float diffusion_weight_static;
float bloom_underestimate_levels_static;
float bloom_excess_static;
float bloom_approx_filter_static;
float beam_num_scanlines;
bool beam_generalized_gaussian;
float beam_antialias_level;
float beam_min_sigma_static;
float beam_max_sigma_static;
float beam_spot_shape_function;
float beam_spot_power_static;
float beam_min_shape_static;
float beam_max_shape_static;
float beam_shape_power_static;
float beam_horiz_filter_static;
float beam_horiz_sigma_static;
float beam_horiz_linear_rgb_weight_static;
bool beam_misconvergence;
vec2 convergence_offsets_r_static;
vec2 convergence_offsets_g_static;
vec2 convergence_offsets_b_static;
bool interlace_detect_static;
bool interlace_1080i_static;
bool interlace_bff_static;
float aa_level;
float aa_filter;
bool aa_temporal;
vec2 aa_subpixel_r_offset_static;
float aa_cubic_c_static;
float aa_gauss_sigma_static;
float mask_type_static;
float mask_sample_mode_static;
float mask_specify_num_triads_static;
float mask_triad_size_desired_static;
float mask_num_triads_desired_static;
float mask_sinc_lobes;
float mask_min_allowed_triad_size;
float geom_mode_static;
float geom_radius_static;
float geom_view_dist_static;
vec2 geom_tilt_angle_static;
float geom_aspect_ratio_static;
vec2 geom_overscan_static;
bool geom_force_correct_tangent_matrix;
float border_size_static;
float border_darkness_static;
float border_compress_static;
float bloom_approx_size_x;
float bloom_approx_size_x_for_fake;
vec2 mask_resize_viewport_scale;
float geom_max_aspect_ratio;
vec2 mask_texture_small_size;
float mask_triads_per_tile;
float mask_grille15_avg_color;
float mask_slot_avg_color;
float mask_shadow_avg_color;
float mask_grille_avg_color;
float bloom_approx_filter;
vec2 mask_resize_src_lut_size;
float max_aa_base_pixel_border;
float max_aniso_pixel_border;
float max_tiled_pixel_border;
float max_mask_texel_border;
float max_mask_tile_border;
float mask_resize_num_tiles;
float mask_start_texels;
float mask_resize_num_triads;
vec2 min_allowed_viewport_triads;
float pi;
float under_half;
float gba_gamma;
bool interlace_detect;
float mask_min_allowed_tile_size;
float mask_min_expected_tile_size;
float pi_over_lobes;
float max_sinc_resize_samples_float;
float max_sinc_resize_samples_m4;
vec2 aspect;
vec2 overscan;

float intersect(vec2 xy)
{
    float A = dot(xy, xy) + (params.geom_d * params.geom_d);
    float B = 2.0 * ((params.geom_R * (dot(xy, sinangle) - ((params.geom_d * cosangle.x) * cosangle.y))) - (params.geom_d * params.geom_d));
    float C = (params.geom_d * params.geom_d) + ((((2.0 * params.geom_R) * params.geom_d) * cosangle.x) * cosangle.y);
    return ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
}

vec2 bkwtrans(vec2 xy)
{
    vec2 param = xy;
    float c = intersect(param);
    vec2 point = ((vec2(c) * xy) - (vec2(-params.geom_R, -params.geom_R) * sinangle)) / vec2(params.geom_R, params.geom_R);
    vec2 poc = point / cosangle;
    vec2 tang = sinangle / cosangle;
    float A = dot(tang, tang) + 1.0;
    float B = (-2.0) * dot(poc, tang);
    float C = dot(poc, poc) - 1.0;
    float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    vec2 uv = (point - (sinangle * a)) / cosangle;
    float r = max(abs(params.geom_R * acos(a)), 9.9999997473787516355514526367188e-06);
    return (uv * r) / vec2(sin(r / params.geom_R));
}

vec2 fwtrans(inout vec2 uv)
{
    float r = max(abs(sqrt(dot(uv, uv))), 9.9999997473787516355514526367188e-06);
    uv *= (sin(r / params.geom_R) / r);
    float x = 1.0 - cos(r / params.geom_R);
    float D = ((params.geom_d / params.geom_R) + ((x * cosangle.x) * cosangle.y)) + dot(uv, sinangle);
    return (((uv * cosangle) - (sinangle * x)) * params.geom_d) / vec2(D);
}

vec3 maxscale()
{
    vec2 param = (sinangle * (-params.geom_R)) / vec2(1.0 + (((params.geom_R / params.geom_d) * cosangle.x) * cosangle.y));
    vec2 c = bkwtrans(param);
    vec2 a = vec2(0.5) * aspect;
    vec2 param_1 = vec2(-a.x, c.y);
    vec2 _634 = fwtrans(param_1);
    vec2 param_2 = vec2(c.x, -a.y);
    vec2 _643 = fwtrans(param_2);
    vec2 lo = vec2(_634.x, _643.y) / aspect;
    vec2 param_3 = vec2(a.x, c.y);
    vec2 _655 = fwtrans(param_3);
    vec2 param_4 = vec2(c.x, a.y);
    vec2 _663 = fwtrans(param_4);
    vec2 hi = vec2(_655.x, _663.y) / aspect;
    return vec3(((hi + lo) * aspect) * 0.5, max(hi.x - lo.x, hi.y - lo.y));
}

vec2 get_resized_mask_tile_size(vec2 estimated_viewport_size, vec2 estimated_mask_resize_output_size, bool solemnly_swear_same_inputs_for_every_pass)
{
    float tile_aspect_ratio_inv = mask_resize_src_lut_size.y / mask_resize_src_lut_size.x;
    float tile_aspect_ratio = 1.0 / tile_aspect_ratio_inv;
    vec2 tile_aspect = vec2(1.0, tile_aspect_ratio_inv);
    float desired_tile_size_x = mask_triads_per_tile * mix(global.mask_triad_size_desired, estimated_viewport_size.x / global.mask_num_triads_desired, global.mask_specify_num_triads);
    float temp_tile_size_x = min(desired_tile_size_x, mask_resize_src_lut_size.x);
    vec2 temp_tile_size = tile_aspect * temp_tile_size_x;
    vec2 min_tile_size = tile_aspect * mask_min_allowed_tile_size;
    vec2 max_tile_size = estimated_mask_resize_output_size / vec2(mask_resize_num_tiles);
    vec2 clamped_tile_size = clamp(temp_tile_size, min_tile_size, max_tile_size);
    float x_tile_size_from_y = clamped_tile_size.y * tile_aspect_ratio;
    float y_tile_size_from_x = mix(clamped_tile_size.y, clamped_tile_size.x * tile_aspect_ratio_inv, float(solemnly_swear_same_inputs_for_every_pass));
    vec2 reclamped_tile_size = vec2(min(clamped_tile_size.x, x_tile_size_from_y), min(clamped_tile_size.y, y_tile_size_from_x));
    vec2 final_resized_tile_size = floor(reclamped_tile_size + vec2(1.52587890625e-05));
    return final_resized_tile_size;
}

vec4 get_mask_sampling_parameters(vec2 mask_resize_texture_size, vec2 mask_resize_video_size, vec2 true_viewport_size, out vec2 mask_tiles_per_screen_1)
{
    vec2 param = true_viewport_size;
    vec2 param_1 = mask_resize_video_size;
    bool param_2 = false;
    vec2 mask_resize_tile_size = get_resized_mask_tile_size(param, param_1, param_2);
    vec2 mask_tile_uv_size = mask_resize_tile_size / mask_resize_texture_size;
    vec2 skipped_tiles = vec2(mask_start_texels) / mask_resize_tile_size;
    vec2 mask_tile_start_uv = skipped_tiles * mask_tile_uv_size;
    mask_tiles_per_screen_1 = true_viewport_size / mask_resize_tile_size;
    return vec4(mask_tile_start_uv, mask_tile_uv_size);
}

void main()
{
    bloom_approx_scale_x = params.OutputSize.x / params.SourceSize.y;
    max_viewport_size_x = 1474560.0;
    crt_gamma_static = 2.5;
    lcd_gamma_static = 2.2000000476837158203125;
    levels_contrast_static = 1.0;
    levels_autodim_temp = 0.5;
    halation_weight_static = 0.0;
    diffusion_weight_static = 0.07500000298023223876953125;
    bloom_underestimate_levels_static = 0.800000011920928955078125;
    bloom_excess_static = 0.0;
    bloom_approx_filter_static = 0.0;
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
    mask_triads_per_tile = 8.0;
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
    mask_resize_num_tiles = 1.0 + (2.0 * max_mask_tile_border);
    mask_start_texels = max_mask_texel_border;
    mask_resize_num_triads = mask_resize_num_tiles * mask_triads_per_tile;
    min_allowed_viewport_triads = vec2(mask_resize_num_triads) / mask_resize_viewport_scale;
    pi = 3.1415927410125732421875;
    under_half = 0.4995000064373016357421875;
    gba_gamma = 3.5;
    interlace_detect = global.interlace_detect_toggle != 0.0;
    mask_min_allowed_tile_size = ceil(mask_min_allowed_triad_size * mask_triads_per_tile);
    mask_min_expected_tile_size = mask_min_allowed_tile_size;
    pi_over_lobes = pi / mask_sinc_lobes;
    max_sinc_resize_samples_float = ((2.0 * mask_sinc_lobes) * mask_resize_src_lut_size.x) / mask_min_expected_tile_size;
    max_sinc_resize_samples_m4 = ceil(max_sinc_resize_samples_float * 0.25) * 4.0;
    float _248;
    if (params.geom_invert_aspect > 0.5)
    {
        _248 = 1.0;
    }
    else
    {
        _248 = 0.75;
    }
    aspect = vec2(_248);
    overscan = vec2(1.0099999904632568359375);
    gl_Position = global.MVP * Position;
    video_uv = (TexCoord * vec2(1.00010001659393310546875)) - vec2(params.geom_center_x, params.geom_center_y);
    sinangle = sin(vec2(params.geom_x_tilt, params.geom_y_tilt));
    cosangle = cos(vec2(params.geom_x_tilt, params.geom_y_tilt));
    stretch = maxscale();
    d2 = params.geom_d * params.geom_d;
    R_d_cx_cy = ((params.geom_R * params.geom_d) * cosangle.x) * cosangle.y;
    scanline_texture_size_inv = vec2(1.0) / params.VERTICAL_SCANLINESSize.xy;
    vec2 mask_resize_texture_size = params.MASK_RESIZESize.xy;
    vec2 mask_resize_video_size = params.MASK_RESIZESize.xy;
    vec2 param = mask_resize_texture_size;
    vec2 param_1 = mask_resize_video_size;
    vec2 param_2 = params.OutputSize.xy;
    vec2 param_3;
    vec4 _780 = get_mask_sampling_parameters(param, param_1, param_2, param_3);
    mask_tiles_per_screen = param_3;
    mask_tile_start_uv_and_size = _780;
}

