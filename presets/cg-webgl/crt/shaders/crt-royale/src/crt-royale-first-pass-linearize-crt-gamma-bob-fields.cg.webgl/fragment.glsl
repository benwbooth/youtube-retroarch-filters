// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-first-pass-linearize-crt-gamma-bob-fields.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.input_texture : TEXUNIT0
//semantic main_fragment.IN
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
//var sampler2D input_texture : TEXUNIT0 : _input_texture1 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  : _IN1._frame_count : 2 : 1
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float crt_gamma :  : _crt_gamma : -1 : 1
//var float interlace_bff :  : _interlace_bff : -1 : 1
//var float2 VAR.tex_uv : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VAR.uv_step : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float VAR.interlaced : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec2 _tex_uv;
    vec2 _uv_step;
    float _interlaced;
};

float _TMP8;
float _TMP7;
float _TMP6;
float _TMP5;
vec4 _TMP4;
vec3 _TMP10;
float _TMP13;
float _TMP12;
float _TMP11;
uniform sampler2D _input_texture1;
uniform input _IN1;
vec4 _TMP68;
vec4 _TMP88;
vec2 _tex_coords0089;
vec4 _TMP108;
vec2 _tex_coords0109;
float _a0129;
float _c0129;
float _a0131;
float _x0137;
float _a0139;
float _c0139;
float _a0141;
vec4 _color0149;
uniform float _crt_gamma;
uniform float _interlace_bff;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _v_step1;
    vec3 _interpolated_line1;
    float _modulus1;
    float _curr_line_texel1;
    float _line_num_last1;
    vec3 _color11;

    _v_step1 = vec2(0.00000000E+00, gl_TexCoord[1].y);
    _TMP4 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _TMP11 = pow(_TMP4.x, _crt_gamma);
    _TMP12 = pow(_TMP4.y, _crt_gamma);
    _TMP13 = pow(_TMP4.z, _crt_gamma);
    _TMP10 = vec3(_TMP11, _TMP12, _TMP13);
    _TMP68 = vec4(_TMP10.x, _TMP10.y, _TMP10.z, _TMP4.w);
    _tex_coords0089 = gl_TexCoord[0].xy - _v_step1;
    _TMP4 = texture2D(_input_texture1, _tex_coords0089);
    _TMP11 = pow(_TMP4.x, _crt_gamma);
    _TMP12 = pow(_TMP4.y, _crt_gamma);
    _TMP13 = pow(_TMP4.z, _crt_gamma);
    _TMP10 = vec3(_TMP11, _TMP12, _TMP13);
    _TMP88 = vec4(_TMP10.x, _TMP10.y, _TMP10.z, _TMP4.w);
    _tex_coords0109 = gl_TexCoord[0].xy + _v_step1;
    _TMP4 = texture2D(_input_texture1, _tex_coords0109);
    _TMP11 = pow(_TMP4.x, _crt_gamma);
    _TMP12 = pow(_TMP4.y, _crt_gamma);
    _TMP13 = pow(_TMP4.z, _crt_gamma);
    _TMP10 = vec3(_TMP11, _TMP12, _TMP13);
    _TMP108 = vec4(_TMP10.x, _TMP10.y, _TMP10.z, _TMP4.w);
    _interpolated_line1 = 5.00000000E-01*(_TMP88.xyz + _TMP108.xyz);
    _modulus1 = gl_TexCoord[2].x + 1.00000000E+00;
    _a0129 = _IN1._frame_count + _interlace_bff;
    _a0131 = _a0129/_modulus1;
    _TMP5 = abs(_a0131);
    _TMP6 = fract(_TMP5);
    _TMP7 = abs(_modulus1);
    _c0129 = _TMP6*_TMP7;
    if (_a0129 < 0.00000000E+00) { // if begin
        _TMP8 = -_c0129;
    } else {
        _TMP8 = _c0129;
    } // end if
    _curr_line_texel1 = gl_TexCoord[0].y*_IN1._texture_size.y;
    _x0137 = _curr_line_texel1 - 4.99500006E-01;
    _line_num_last1 = floor(_x0137);
    _a0139 = _line_num_last1 + _TMP8;
    _a0141 = _a0139/_modulus1;
    _TMP5 = abs(_a0141);
    _TMP6 = fract(_TMP5);
    _TMP7 = abs(_modulus1);
    _c0139 = _TMP6*_TMP7;
    if (_a0139 < 0.00000000E+00) { // if begin
        _TMP8 = -_c0139;
    } else {
        _TMP8 = _c0139;
    } // end if
    _color11 = _TMP68.xyz + _TMP8*(_interpolated_line1 - _TMP68.xyz);
    _color0149 = vec4(_color11.x, _color11.y, _color11.z, 1.00000000E+00);
    gl_FragColor = _color0149;
    return;
} // main end
