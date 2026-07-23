#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp float crt_gamma;
    highp float lcd_gamma;
    highp float levels_contrast;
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
    highp float mask_num_triads_desired;
    highp float mask_triad_size_desired;
    highp float mask_specify_num_triads;
    highp float aa_subpixel_r_offset_x_runtime;
    highp float aa_subpixel_r_offset_y_runtime;
    highp float aa_cubic_c;
    highp float aa_gauss_sigma;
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
    highp vec4 VERTICAL_SCANLINESSize;
    highp vec4 MASK_RESIZESize;
    highp float geom_d;
    highp float geom_R;
    highp float geom_cornersize;
    highp float geom_cornersmooth;
    highp float geom_x_tilt;
    highp float geom_y_tilt;
    highp float geom_overscanx;
    highp float geom_overscany;
    highp float geom_center_x;
    highp float geom_center_y;
    highp float geom_curvature;
    highp float geom_invert_aspect;
};

uniform Push params;

uniform highp sampler2D VERTICAL_SCANLINES;
uniform highp sampler2D MASK_RESIZE;
uniform highp sampler2D Source;

in highp vec2 sinangle;
in highp vec2 cosangle;
in highp vec3 stretch;
in highp vec2 video_uv;
in highp float d2;
in highp float R_d_cx_cy;
in highp vec2 scanline_texture_size_inv;
in highp vec2 mask_tiles_per_screen;
in highp vec4 mask_tile_start_uv_and_size;
layout(location = 0) out highp vec4 FragColor;
highp float bloom_approx_scale_x;
highp float max_viewport_size_x;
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
highp float mask_triads_per_tile;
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
highp float mask_min_allowed_tile_size;
highp float mask_min_expected_tile_size;
highp float pi_over_lobes;
highp float max_sinc_resize_samples_float;
highp float max_sinc_resize_samples_m4;
highp vec2 aspect;
highp vec2 overscan;

highp float intersect(highp vec2 xy, highp float d2_1, highp float R_d_cx_cy_1)
{
    highp float A = dot(xy, xy) + d2_1;
    highp float B = 2.0 * (((params.geom_R * dot(xy, sinangle)) - R_d_cx_cy_1) - d2_1);
    highp float C = d2_1 + (2.0 * R_d_cx_cy_1);
    return ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
}

highp vec2 bkwtrans(highp vec2 xy, highp float d2_1, highp float R_d_cx_cy_1)
{
    highp vec2 param = xy;
    highp float param_1 = d2_1;
    highp float param_2 = R_d_cx_cy_1;
    highp float c = intersect(param, param_1, param_2);
    highp vec2 point = ((vec2(c) * xy) - (vec2(-params.geom_R, -params.geom_R) * sinangle)) / vec2(params.geom_R, params.geom_R);
    highp vec2 poc = point / cosangle;
    highp vec2 tang = sinangle / cosangle;
    highp float A = dot(tang, tang) + 1.0;
    highp float B = (-2.0) * dot(poc, tang);
    highp float C = dot(poc, poc) - 1.0;
    highp float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    highp vec2 uv = (point - (sinangle * a)) / cosangle;
    highp float r = max(abs(params.geom_R * acos(a)), 9.9999997473787516355514526367188e-06);
    return (uv * r) / vec2(sin(r / params.geom_R));
}

highp vec2 transform(inout highp vec2 coord, highp float d2_1, highp float R_d_cx_cy_1)
{
    coord = (((coord - vec2(0.5)) * aspect) * stretch.z) + stretch.xy;
    highp vec2 param = coord;
    highp float param_1 = d2_1;
    highp float param_2 = R_d_cx_cy_1;
    return ((bkwtrans(param, param_1, param_2) / vec2(params.geom_overscanx / 100.0, params.geom_overscany / 100.0)) / aspect) + vec2(0.5);
}

highp float corner(inout highp vec2 coord)
{
    coord = ((coord - vec2(0.5)) * vec2(params.geom_overscanx / 100.0, params.geom_overscany / 100.0)) + vec2(0.5);
    coord = min(coord, vec2(1.0) - coord) * aspect;
    highp vec2 cdist = vec2(params.geom_cornersize);
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    return clamp((cdist.x - dist) * params.geom_cornersmooth, 0.0, 1.0);
}

highp vec3 get_convergence_offsets_x_vector()
{
    return vec3(global.convergence_offset_x_r, global.convergence_offset_x_g, global.convergence_offset_x_b);
}

highp vec3 get_raw_interpolated_color(highp vec3 color0, highp vec3 color1, highp vec3 color2, highp vec3 color3, highp vec4 weights)
{
    return max(mat4x3(vec3(color0), vec3(color1), vec3(color2), vec3(color3)) * weights, vec3(0.0));
}

highp vec3 get_interpolated_linear_color(highp vec3 color0, highp vec3 color1, highp vec3 color2, highp vec3 color3, highp vec4 weights)
{
    highp float intermediate_gamma = global.lcd_gamma;
    highp vec3 param = color0;
    highp vec3 param_1 = color1;
    highp vec3 param_2 = color2;
    highp vec3 param_3 = color3;
    highp vec4 param_4 = weights;
    highp vec3 linear_mixed_color = get_raw_interpolated_color(param, param_1, param_2, param_3, param_4);
    highp vec3 param_5 = pow(color0, vec3(1.0 / intermediate_gamma));
    highp vec3 param_6 = pow(color1, vec3(1.0 / intermediate_gamma));
    highp vec3 param_7 = pow(color2, vec3(1.0 / intermediate_gamma));
    highp vec3 param_8 = pow(color3, vec3(1.0 / intermediate_gamma));
    highp vec4 param_9 = weights;
    highp vec3 gamma_mixed_color = get_raw_interpolated_color(param_5, param_6, param_7, param_8, param_9);
    return mix(gamma_mixed_color, linear_mixed_color, vec3(global.beam_horiz_linear_rgb_weight));
}

highp vec3 get_scanline_color(highp sampler2D tex, highp vec2 scanline_uv, highp vec2 uv_step_x, highp vec4 weights)
{
    highp vec3 color1 = texture(tex, scanline_uv).xyz;
    highp vec3 color2 = texture(tex, scanline_uv + uv_step_x).xyz;
    highp vec3 color0 = vec3(0.0);
    highp vec3 color3 = vec3(0.0);
    if (global.beam_horiz_filter > 0.5)
    {
        color0 = texture(tex, scanline_uv - uv_step_x).xyz;
        color3 = texture(tex, scanline_uv + (uv_step_x * 2.0)).xyz;
    }
    highp vec3 param = color0;
    highp vec3 param_1 = color1;
    highp vec3 param_2 = color2;
    highp vec3 param_3 = color3;
    highp vec4 param_4 = weights;
    return get_interpolated_linear_color(param, param_1, param_2, param_3, param_4);
}

highp vec3 sample_single_scanline_horizontal(highp sampler2D tex, highp vec2 tex_uv, highp vec2 tex_size, highp vec2 texture_size_inv)
{
    highp vec2 curr_texel = tex_uv * tex_size;
    highp vec2 prev_texel = floor(curr_texel - vec2(under_half)) + vec2(0.5);
    highp vec2 prev_texel_hor = vec2(prev_texel.x, curr_texel.y);
    highp vec2 prev_texel_hor_uv = prev_texel_hor * texture_size_inv;
    highp float prev_dist = curr_texel.x - prev_texel_hor.x;
    highp vec4 sample_dists = vec4(1.0 + prev_dist, prev_dist, 1.0 - prev_dist, 2.0 - prev_dist);
    highp vec4 weights;
    if (global.beam_horiz_filter < 0.5)
    {
        highp float x = sample_dists.y;
        highp float w2 = ((x * x) * x) * ((x * ((x * 6.0) - 15.0)) + 10.0);
        weights = vec4(0.0, 1.0 - w2, w2, 0.0);
    }
    else
    {
        if (global.beam_horiz_filter < 1.5)
        {
            highp float inner_denom_inv = 1.0 / ((2.0 * global.beam_horiz_sigma) * global.beam_horiz_sigma);
            weights = exp((-(sample_dists * sample_dists)) * inner_denom_inv);
        }
        else
        {
            if (global.beam_horiz_filter < 2.5)
            {
                highp vec4 pi_dists = max(abs(sample_dists * pi), vec4(1.52587890625e-05));
                weights = ((sin(pi_dists) * 2.0) * sin(pi_dists * 0.5)) / (pi_dists * pi_dists);
            }
            else
            {
                highp float x_1 = sample_dists.y;
                weights = vec4(0.0, 1.0 - x_1, x_1, 0.0);
            }
        }
    }
    highp vec4 final_weights = weights / vec4(dot(weights, vec4(1.0)));
    highp vec2 uv_step_x = vec2(texture_size_inv.x, 0.0);
    highp vec2 param = prev_texel_hor_uv;
    highp vec2 param_1 = uv_step_x;
    highp vec4 param_2 = final_weights;
    return get_scanline_color(tex, param, param_1, param_2);
}

highp vec3 sample_rgb_scanline_horizontal(highp sampler2D tex, highp vec2 tex_uv, highp vec2 tex_size, highp vec2 texture_size_inv)
{
    if (beam_misconvergence)
    {
        highp vec3 convergence_offsets_rgb = get_convergence_offsets_x_vector();
        highp vec3 offset_u_rgb = convergence_offsets_rgb * texture_size_inv.xxx;
        highp vec2 scanline_uv_r = tex_uv - vec2(offset_u_rgb.x, 0.0);
        highp vec2 scanline_uv_g = tex_uv - vec2(offset_u_rgb.y, 0.0);
        highp vec2 scanline_uv_b = tex_uv - vec2(offset_u_rgb.z, 0.0);
        highp vec2 param = scanline_uv_r;
        highp vec2 param_1 = tex_size;
        highp vec2 param_2 = texture_size_inv;
        highp vec3 sample_r = sample_single_scanline_horizontal(tex, param, param_1, param_2);
        highp vec2 param_3 = scanline_uv_g;
        highp vec2 param_4 = tex_size;
        highp vec2 param_5 = texture_size_inv;
        highp vec3 sample_g = sample_single_scanline_horizontal(tex, param_3, param_4, param_5);
        highp vec2 param_6 = scanline_uv_b;
        highp vec2 param_7 = tex_size;
        highp vec2 param_8 = texture_size_inv;
        highp vec3 sample_b = sample_single_scanline_horizontal(tex, param_6, param_7, param_8);
        return vec3(sample_r.x, sample_g.y, sample_b.z);
    }
    else
    {
        highp vec2 param_9 = tex_uv;
        highp vec2 param_10 = tex_size;
        highp vec2 param_11 = texture_size_inv;
        return sample_single_scanline_horizontal(tex, param_9, param_10, param_11);
    }
}

highp vec2 convert_phosphor_tile_uv_wrap_to_tex_uv(highp vec2 tile_uv_wrap, highp vec4 mask_tile_start_uv_and_size_1)
{
    highp vec2 tile_uv = fract(tile_uv_wrap);
    highp vec2 mask_tex_uv = mask_tile_start_uv_and_size_1.xy + (tile_uv * mask_tile_start_uv_and_size_1.zw);
    return mask_tex_uv;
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
    highp float _289;
    if (params.geom_invert_aspect > 0.5)
    {
        _289 = 1.0;
    }
    else
    {
        _289 = 0.75;
    }
    aspect = vec2(_289);
    overscan = vec2(1.0099999904632568359375);
    highp vec2 uv = video_uv;
    highp float cval = 1.0;
    if (params.geom_curvature > 0.5)
    {
        highp vec2 param = video_uv;
        highp float param_1 = d2;
        highp float param_2 = R_d_cx_cy;
        highp vec2 _900 = transform(param, param_1, param_2);
        uv = _900;
        highp vec2 param_3 = uv;
        highp float _903 = corner(param_3);
        cval = _903;
    }
    highp vec2 param_4 = uv;
    highp vec2 param_5 = params.VERTICAL_SCANLINESSize.xy;
    highp vec2 param_6 = scanline_texture_size_inv;
    highp vec3 scanline_color_dim = sample_rgb_scanline_horizontal(VERTICAL_SCANLINES, param_4, param_5, param_6);
    highp vec2 tile_uv_wrap = video_uv * mask_tiles_per_screen;
    highp vec2 param_7 = tile_uv_wrap;
    highp vec4 param_8 = mask_tile_start_uv_and_size;
    highp vec2 mask_tex_uv = convert_phosphor_tile_uv_wrap_to_tex_uv(param_7, param_8);
    highp vec3 phosphor_mask_sample = texture(MASK_RESIZE, mask_tex_uv).xyz;
    highp vec3 phosphor_emission_dim = (scanline_color_dim * phosphor_mask_sample) * vec3(cval);
    phosphor_emission_dim *= step(0.0, fract(uv.y));
    FragColor = vec4(phosphor_emission_dim, 1.0);
}

