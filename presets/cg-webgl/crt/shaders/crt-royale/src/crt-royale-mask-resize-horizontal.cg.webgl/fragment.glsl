// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-mask-resize-horizontal.cg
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
//var float2 IN.texture_size :  : _IN1._texture_size2 : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float mask_sample_mode_desired :  : _mask_sample_mode_desired : -1 : 1
//var float2 VAR.src_tex_uv_wrap : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VAR.tile_uv_wrap : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float2 VAR.resize_magnification_scale : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float2 VAR.src_dxdy : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float2 VAR.tile_size_uv : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float2 VAR.input_tiles_per_texture : $vin.TEXCOORD5 :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size2;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec2 _src_tex_uv_wrap;
    vec2 _tile_uv_wrap1;
    vec2 _resize_magnification_scale;
    vec2 _src_dxdy;
    vec2 _tile_size_uv;
    vec2 _input_tiles_per_texture;
};

vec4 _ret_0;
vec4 _TMP10;
vec4 _TMP9;
float _TMP17;
float _TMP16;
float _TMP15;
float _TMP14;
vec4 _TMP8;
vec2 _TMP12;
vec2 _TMP11;
float _TMP2;
float _TMP0;
float _TMP3;
uniform sampler2D _input_texture1;
uniform input _IN1;
float _v0076;
float _x0078;
int _samples0086;
float _input_tiles_per_texture_r0086;
float _tile_dr0086;
vec4 _weight_sum0086;
vec3 _pixel_color0086;
int _i10086;
vec4 _true_i10086;
vec4 _tile_uv_r10086;
vec4 _tex_uv_r10086;
vec4 _dist10086;
vec4 _pi_dist10086;
vec4 _pi_dist_over_lobes10086;
vec4 _weights10086;
vec2 _weight_sum_reduce0086;
vec3 _scalar_weight_sum0086;
vec2 _curr_texel0088;
vec2 _prev_texel0088;
vec2 _first_texel0088;
float _samples0088;
vec2 _first_texel_uv_wrap_2D0088;
vec2 _first_texel_dist_2D0088;
vec2 _first_texel_tile_uv_wrap_2D0088;
vec2 _coord_negative0088;
vec2 _first_texel_tile_uv_2D0088;
vec2 _tile_u_and_dist0088;
vec2 _x0090;
vec4 _x0094;
vec4 _TMP95;
vec2 _tex_uv0096;
vec4 _TMP99;
vec2 _tex_uv0100;
vec4 _TMP103;
vec2 _tex_uv0104;
vec4 _TMP107;
vec2 _tex_uv0108;
vec4 _a0112;
vec4 _a0134;
uniform float _mask_sample_mode_desired;
float _mask_min_allowed_tile_size;
float _max_sinc_resize_samples_float;
float _max_sinc_resize_samples_m4;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _src_tex_uv1;
    vec3 _pixel_color1;

    _TMP3 = floor(-1.60000000E+01);
    _mask_min_allowed_tile_size = -_TMP3;
    _max_sinc_resize_samples_float = 3.84000000E+02/_mask_min_allowed_tile_size;
    _v0076 = _max_sinc_resize_samples_float*2.50000000E-01;
    _x0078 = -_v0076;
    _TMP3 = floor(_x0078);
    _TMP0 = -_TMP3;
    _max_sinc_resize_samples_m4 = _TMP0*4.00000000E+00;
    _TMP2 = max(gl_TexCoord[1].x, gl_TexCoord[1].y);
    if (_mask_sample_mode_desired < 5.00000000E-01 && _TMP2 <= 2.00000000E+00) { // if begin
        _src_tex_uv1 = fract(gl_TexCoord[0].xy);
        _samples0086 = int(_max_sinc_resize_samples_m4);
        _input_tiles_per_texture_r0086 = 1.00000000E+00/gl_TexCoord[4].x;
        _samples0088 = float(_samples0086);
        _curr_texel0088 = _src_tex_uv1*_IN1._texture_size2;
        _x0090 = _curr_texel0088 - vec2( 4.99500006E-01, 4.99500006E-01);
        _TMP11 = floor(_x0090);
        _prev_texel0088 = _TMP11 + vec2( 5.00000000E-01, 5.00000000E-01);
        _first_texel0088 = _prev_texel0088 - vec2(_samples0088/2.00000000E+00 - 1.00000000E+00, _samples0088/2.00000000E+00 - 1.00000000E+00);
        _first_texel_uv_wrap_2D0088 = _first_texel0088*gl_TexCoord[3].x;
        _first_texel_dist_2D0088 = _curr_texel0088 - _first_texel0088;
        _first_texel_tile_uv_wrap_2D0088 = _first_texel_uv_wrap_2D0088*_input_tiles_per_texture_r0086;
        _coord_negative0088 = vec2(float((_first_texel_tile_uv_wrap_2D0088.x < 0.00000000E+00)), float((_first_texel_tile_uv_wrap_2D0088.y < 0.00000000E+00)));
        _TMP12 = fract(_first_texel_tile_uv_wrap_2D0088);
        _first_texel_tile_uv_2D0088 = _TMP12 + _coord_negative0088;
        _tile_u_and_dist0088 = vec2(_first_texel_tile_uv_2D0088.x, _first_texel_dist_2D0088.x);
        _tile_dr0086 = gl_TexCoord[3].x*_input_tiles_per_texture_r0086;
        _weight_sum0086 = vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
        _pixel_color0086 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
        _i10086 = 0;
        for (; _i10086 < _samples0086; _i10086 = _i10086 + 4) { // for begin
            _true_i10086 = vec4(float(_i10086), float(_i10086), float(_i10086), float(_i10086)) + vec4( 0.00000000E+00, 1.00000000E+00, 2.00000000E+00, 3.00000000E+00);
            _x0094 = _tile_u_and_dist0088.xxxx + _true_i10086*_tile_dr0086;
            _tile_uv_r10086 = fract(_x0094);
            _tex_uv_r10086 = _tile_uv_r10086*gl_TexCoord[4].x;
            _tex_uv0096 = vec2(_tex_uv_r10086.x, _src_tex_uv1.y);
            _TMP95 = texture2D(_input_texture1, _tex_uv0096);
            _tex_uv0100 = vec2(_tex_uv_r10086.y, _src_tex_uv1.y);
            _TMP99 = texture2D(_input_texture1, _tex_uv0100);
            _tex_uv0104 = vec2(_tex_uv_r10086.z, _src_tex_uv1.y);
            _TMP103 = texture2D(_input_texture1, _tex_uv0104);
            _tex_uv0108 = vec2(_tex_uv_r10086.w, _src_tex_uv1.y);
            _TMP107 = texture2D(_input_texture1, _tex_uv0108);
            _a0112 = _tile_u_and_dist0088.yyyy - _true_i10086;
            _TMP8 = abs(_a0112);
            _dist10086 = gl_TexCoord[2].x*_TMP8;
            _pi_dist10086 = 3.14159274E+00*_dist10086;
            _pi_dist_over_lobes10086 = 1.04719758E+00*_dist10086;
            _TMP14 = sin(_pi_dist10086.x);
            _TMP15 = sin(_pi_dist10086.y);
            _TMP16 = sin(_pi_dist10086.z);
            _TMP17 = sin(_pi_dist10086.w);
            _TMP9 = vec4(_TMP14, _TMP15, _TMP16, _TMP17);
            _TMP14 = sin(_pi_dist_over_lobes10086.x);
            _TMP15 = sin(_pi_dist_over_lobes10086.y);
            _TMP16 = sin(_pi_dist_over_lobes10086.z);
            _TMP17 = sin(_pi_dist_over_lobes10086.w);
            _TMP10 = vec4(_TMP14, _TMP15, _TMP16, _TMP17);
            _a0134 = (_TMP9*_TMP10)/(_pi_dist10086*_pi_dist_over_lobes10086);
            _weights10086 = min(_a0134, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
            _pixel_color0086 = _pixel_color0086 + _TMP95.xyz*_weights10086.xxx;
            _pixel_color0086 = _pixel_color0086 + _TMP99.xyz*_weights10086.yyy;
            _pixel_color0086 = _pixel_color0086 + _TMP103.xyz*_weights10086.zzz;
            _pixel_color0086 = _pixel_color0086 + _TMP107.xyz*_weights10086.www;
            _weight_sum0086 = _weight_sum0086 + _weights10086;
        } // end for
        _weight_sum_reduce0086 = _weight_sum0086.xy + _weight_sum0086.zw;
        _scalar_weight_sum0086 = vec3(_weight_sum_reduce0086.x + _weight_sum_reduce0086.y, _weight_sum_reduce0086.x + _weight_sum_reduce0086.y, _weight_sum_reduce0086.x + _weight_sum_reduce0086.y);
        _pixel_color1 = _pixel_color0086/_scalar_weight_sum0086;
        _ret_0 = vec4(_pixel_color1.x, _pixel_color1.y, _pixel_color1.z, 1.00000000E+00);
        gl_FragColor = _ret_0;
        return;
    } else {
        discard;
    } // end if
    gl_FragColor = _ret_0;
} // main end
