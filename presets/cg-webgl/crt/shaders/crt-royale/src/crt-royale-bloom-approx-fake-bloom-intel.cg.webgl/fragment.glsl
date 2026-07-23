// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-bloom-approx-fake-bloom-intel.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.ORIG_LINEARIZED
//semantic crt_gamma
//semantic lcd_gamma
//semantic levels_contrast
//semantic halation_weight
//semantic diffusion_weight
//semantic bloom_underestimate_levels
//semantic bloom_excess
//semantic beam_min_sigma
//semantic beam_max_sigma
//semantic beam_spot_power
//semantic beam_min_shape
//semantic beam_max_shape
//semantic beam_shape_power
//semantic beam_horiz_sigma
//semantic beam_horiz_filter
//semantic beam_horiz_linear_rgb_weight
//semantic convergence_offset_x_r
//semantic convergence_offset_x_g
//semantic convergence_offset_x_b
//semantic convergence_offset_y_r
//semantic convergence_offset_y_g
//semantic convergence_offset_y_b
//semantic mask_type
//semantic mask_sample_mode_desired
//semantic mask_specify_num_triads
//semantic mask_triad_size_desired
//semantic mask_num_triads_desired
//semantic aa_subpixel_r_offset_x_runtime
//semantic aa_subpixel_r_offset_y_runtime
//semantic aa_cubic_c
//semantic aa_gauss_sigma
//semantic geom_mode_runtime
//semantic geom_radius
//semantic geom_view_dist
//semantic geom_tilt_angle_x
//semantic geom_tilt_angle_y
//semantic geom_aspect_ratio_x
//semantic geom_aspect_ratio_y
//semantic geom_overscan_x
//semantic geom_overscan_y
//semantic border_size
//semantic border_darkness
//semantic border_compress
//semantic interlace_bff
//semantic interlace_1080i
//var float2 ORIG_LINEARIZED.tex_coord :  :  : 2 : 0
//var float2 ORIG_LINEARIZED.video_size :  :  : 2 : 0
//var float2 ORIG_LINEARIZED.texture_size :  :  : 2 : 0
//var float2 ORIG_LINEARIZED.output_size :  :  : 2 : 0
//var sampler2D ORIG_LINEARIZED.texture :  : _ORIG_LINEARIZED1._texture2 : 2 : 1
//var float convergence_offset_x_r :  : _convergence_offset_x_r : -1 : 1
//var float convergence_offset_x_g :  : _convergence_offset_x_g : -1 : 1
//var float convergence_offset_x_b :  : _convergence_offset_x_b : -1 : 1
//var float convergence_offset_y_r :  : _convergence_offset_y_r : -1 : 1
//var float convergence_offset_y_g :  : _convergence_offset_y_g : -1 : 1
//var float convergence_offset_y_b :  : _convergence_offset_y_b : -1 : 1
//var float2 VAR.tex_uv : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VAR.blur_dxdy : $vin.TEXCOORD1 :  : 0 : 0
//var float2 VAR.uv_scanline_step : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float VAR.estimated_viewport_size_x : $vin.TEXCOORD3 :  : 0 : 0
//var float2 VAR.texture_size_inv : $vin.TEXCOORD4 :  : 0 : 0
//var float2 VAR.tex_uv_to_pixel_scale : $vin.TEXCOORD5 :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct orig {
    vec2 _tex_coord;
    vec2 _video_size1;
    vec2 _texture_size2;
    vec2 _output_size1;
    sampler2D _texture2;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec2 _tex_uv1;
    vec2 _blur_dxdy1;
    vec2 _uv_scanline_step;
    float _estimated_viewport_size_x1;
    vec2 _texture_size_inv1;
    vec2 _tex_uv_to_pixel_scale1;
};

vec4 _TMP5;
vec4 _TMP1;
vec4 _TMP0;
uniform orig _ORIG_LINEARIZED1;
vec4 _color0102;
uniform float _convergence_offset_x_r;
uniform float _convergence_offset_x_g;
uniform float _convergence_offset_x_b;
uniform float _convergence_offset_y_r;
uniform float _convergence_offset_y_g;
uniform float _convergence_offset_y_b;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _tex_uv_r;
    vec2 _tex_uv_g;
    vec2 _tex_uv_b;
    vec2 _convergence_offsets_r1;
    vec2 _convergence_offsets_g1;
    vec2 _convergence_offsets_b1;
    vec3 _color2;

    _convergence_offsets_r1 = vec2(_convergence_offset_x_r, _convergence_offset_y_r);
    _convergence_offsets_g1 = vec2(_convergence_offset_x_g, _convergence_offset_y_g);
    _convergence_offsets_b1 = vec2(_convergence_offset_x_b, _convergence_offset_y_b);
    _tex_uv_r = gl_TexCoord[0].xy - _convergence_offsets_r1*gl_TexCoord[2].xy;
    _tex_uv_g = gl_TexCoord[0].xy - _convergence_offsets_g1*gl_TexCoord[2].xy;
    _tex_uv_b = gl_TexCoord[0].xy - _convergence_offsets_b1*gl_TexCoord[2].xy;
    _TMP5 = texture2D(_ORIG_LINEARIZED1._texture2, _tex_uv_r);
    _TMP0 = _TMP5;
    _TMP5 = texture2D(_ORIG_LINEARIZED1._texture2, _tex_uv_g);
    _TMP1 = _TMP5;
    _TMP5 = texture2D(_ORIG_LINEARIZED1._texture2, _tex_uv_b);
    _color2 = vec3(_TMP0.x, _TMP1.y, _TMP5.z);
    _color0102 = vec4(_color2.x, _color2.y, _color2.z, 1.00000000E+00);
    gl_FragColor = _color0102;
    return;
} // main end
