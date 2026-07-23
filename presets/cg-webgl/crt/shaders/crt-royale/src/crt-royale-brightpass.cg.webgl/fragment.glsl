// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-brightpass.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.MASKED_SCANLINES
//semantic main_fragment.BLOOM_APPROX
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
//var float2 MASKED_SCANLINES.tex_coord :  :  : 2 : 0
//var float2 MASKED_SCANLINES.video_size :  :  : 2 : 0
//var float2 MASKED_SCANLINES.texture_size :  :  : 2 : 0
//var float2 MASKED_SCANLINES.output_size :  :  : 2 : 0
//var sampler2D MASKED_SCANLINES.texture :  : _MASKED_SCANLINES1._texture1 : 2 : 1
//var float2 BLOOM_APPROX.tex_coord :  :  : 3 : 0
//var float2 BLOOM_APPROX.video_size :  :  : 3 : 0
//var float2 BLOOM_APPROX.texture_size :  :  : 3 : 0
//var float2 BLOOM_APPROX.output_size :  :  : 3 : 0
//var sampler2D BLOOM_APPROX.texture :  : _BLOOM_APPROX1._texture1 : 3 : 1
//var float levels_contrast :  : _levels_contrast : -1 : 1
//var float bloom_underestimate_levels :  : _bloom_underestimate_levels : -1 : 1
//var float bloom_excess :  : _bloom_excess : -1 : 1
//var float mask_type :  : _mask_type : -1 : 1
//var float2 VAR.video_uv : $vin.TEXCOORD0 :  : 0 : 0
//var float2 VAR.scanline_tex_uv : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float2 VAR.blur3x3_tex_uv : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float VAR.bloom_sigma_runtime : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct orig {
    vec2 _tex_coord;
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    sampler2D _texture1;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec2 _video_uv;
    vec2 _scanline_tex_uv;
    vec2 _blur3x3_tex_uv;
    float _bloom_sigma_runtime1;
};

vec3 _TMP3;
vec3 _TMP8;
vec4 _TMP5;
float _TMP6;
float _TMP7;
vec4 _TMP1;
uniform orig _MASKED_SCANLINES1;
uniform orig _BLOOM_APPROX1;
float _TMP99;
float _TMP101;
float _x0102;
float _TMP105;
float _b0110;
vec3 _b0112;
vec3 _TMP113;
vec4 _color0122;
uniform float _levels_contrast;
uniform float _bloom_underestimate_levels;
uniform float _bloom_excess;
uniform float _mask_type;

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _intensity;
    vec3 _phosphor_blur_approx;
    vec3 _max_area_contribution_approx;
    vec3 _area_contrib_underestimate;
    vec3 _intensity_underestimate;
    vec3 _blur_ratio_temp;
    vec3 _brightpass;

    _TMP5 = texture2D(_MASKED_SCANLINES1._texture1, gl_TexCoord[1].xy);
    _TMP1 = _TMP5;
    if (_mask_type < 5.00000000E-01) { // if begin
        _TMP6 = 4.81132078E+00;
    } else {
        if (_mask_type < 1.50000000E+00) { // if begin
            _TMP7 = 5.54347801E+00;
        } else {
            _TMP7 = 6.21951199E+00;
        } // end if
        _TMP6 = _TMP7;
    } // end if
    _intensity = _TMP5.xyz*2.00000000E+00*_TMP6*_levels_contrast;
    _TMP5 = texture2D(_BLOOM_APPROX1._texture1, gl_TexCoord[2].xy);
    _phosphor_blur_approx = _levels_contrast*_TMP5.xyz;
    _x0102 = 3.48348409E-01/(gl_TexCoord[3].x - 8.60587284E-02);
    _TMP101 = pow(2.71828198E+00, _x0102);
    _TMP105 = pow(2.71828198E+00, _TMP101);
    _b0110 = 3.99334580E-01/gl_TexCoord[3].x;
    _TMP99 = min(_TMP105, _b0110);
    _b0112 = _phosphor_blur_approx - _TMP99*_intensity;
    _max_area_contribution_approx = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _b0112);
    _area_contrib_underestimate = _bloom_underestimate_levels*_max_area_contribution_approx;
    _intensity_underestimate = _bloom_underestimate_levels*_intensity;
    _blur_ratio_temp = ((vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) - _area_contrib_underestimate)/_intensity_underestimate - vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00))/(_TMP99 - 1.00000000E+00);
    _TMP8 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _blur_ratio_temp);
    _TMP113 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP8);
    _TMP3 = _TMP113 + _bloom_excess*(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) - _TMP113);
    _brightpass = _TMP1.xyz*_TMP3;
    _color0122 = vec4(_brightpass.x, _brightpass.y, _brightpass.z, 1.00000000E+00);
    gl_FragColor = _color0122;
    return;
} // main end
