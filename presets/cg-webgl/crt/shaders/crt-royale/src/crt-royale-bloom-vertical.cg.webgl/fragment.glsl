// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-bloom-vertical.cg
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
//var float2 VAR.tex_uv : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VAR.bloom_dxdy : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float VAR.bloom_sigma_runtime : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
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
    vec2 _tex_uv2;
    vec2 _bloom_dxdy;
    float _bloom_sigma_runtime1;
};

vec4 _TMP15;
uniform sampler2D _input_texture1;
vec3 _TMP85;
float _denom_inv0088;
float _w1_20088;
float _w3_40088;
float _w5_60088;
float _w7_80088;
float _w1_2_ratio0088;
float _w3_4_ratio0088;
float _w5_6_ratio0088;
float _w7_8_ratio0088;
vec3 _sum0088;
float _TMP89;
float _x0090;
float _TMP93;
float _x0094;
float _TMP97;
float _x0098;
float _TMP101;
float _x0102;
float _TMP105;
float _x0106;
float _TMP109;
float _x0110;
float _TMP113;
float _x0114;
float _TMP117;
float _x0118;
float _TMP121;
float _TMP123;
float _x0124;
float _TMP127;
float _b0132;
vec2 _tex_coords0134;
vec2 _tex_coords0140;
vec2 _tex_coords0146;
vec2 _tex_coords0152;
vec2 _tex_coords0164;
vec2 _tex_coords0170;
vec2 _tex_coords0176;
vec2 _tex_coords0182;
vec4 _color0188;

 // main procedure, the original name was main_fragment
void main()
{


    _denom_inv0088 = 5.00000000E-01/(gl_TexCoord[2].x*gl_TexCoord[2].x);
    _x0090 = -_denom_inv0088;
    _TMP89 = pow(2.71828198E+00, _x0090);
    _x0094 = -4.00000000E+00*_denom_inv0088;
    _TMP93 = pow(2.71828198E+00, _x0094);
    _x0098 = -9.00000000E+00*_denom_inv0088;
    _TMP97 = pow(2.71828198E+00, _x0098);
    _x0102 = -1.60000000E+01*_denom_inv0088;
    _TMP101 = pow(2.71828198E+00, _x0102);
    _x0106 = -2.50000000E+01*_denom_inv0088;
    _TMP105 = pow(2.71828198E+00, _x0106);
    _x0110 = -3.60000000E+01*_denom_inv0088;
    _TMP109 = pow(2.71828198E+00, _x0110);
    _x0114 = -4.90000000E+01*_denom_inv0088;
    _TMP113 = pow(2.71828198E+00, _x0114);
    _x0118 = -6.40000000E+01*_denom_inv0088;
    _TMP117 = pow(2.71828198E+00, _x0118);
    _x0124 = 3.48348409E-01/(gl_TexCoord[2].x - 8.60587284E-02);
    _TMP123 = pow(2.71828198E+00, _x0124);
    _TMP127 = pow(2.71828198E+00, _TMP123);
    _b0132 = 3.99334580E-01/gl_TexCoord[2].x;
    _TMP121 = min(_TMP127, _b0132);
    _w1_20088 = _TMP89 + _TMP93;
    _w3_40088 = _TMP97 + _TMP101;
    _w5_60088 = _TMP105 + _TMP109;
    _w7_80088 = _TMP113 + _TMP117;
    _w1_2_ratio0088 = _TMP93/_w1_20088;
    _w3_4_ratio0088 = _TMP101/_w3_40088;
    _w5_6_ratio0088 = _TMP109/_w5_60088;
    _w7_8_ratio0088 = _TMP117/_w7_80088;
    _tex_coords0134 = gl_TexCoord[0].xy - (7.00000000E+00 + _w7_8_ratio0088)*gl_TexCoord[1].xy;
    _TMP15 = texture2D(_input_texture1, _tex_coords0134);
    _sum0088 = _w7_80088*_TMP15.xyz;
    _tex_coords0140 = gl_TexCoord[0].xy - (5.00000000E+00 + _w5_6_ratio0088)*gl_TexCoord[1].xy;
    _TMP15 = texture2D(_input_texture1, _tex_coords0140);
    _sum0088 = _sum0088 + _w5_60088*_TMP15.xyz;
    _tex_coords0146 = gl_TexCoord[0].xy - (3.00000000E+00 + _w3_4_ratio0088)*gl_TexCoord[1].xy;
    _TMP15 = texture2D(_input_texture1, _tex_coords0146);
    _sum0088 = _sum0088 + _w3_40088*_TMP15.xyz;
    _tex_coords0152 = gl_TexCoord[0].xy - (1.00000000E+00 + _w1_2_ratio0088)*gl_TexCoord[1].xy;
    _TMP15 = texture2D(_input_texture1, _tex_coords0152);
    _sum0088 = _sum0088 + _w1_20088*_TMP15.xyz;
    _TMP15 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _sum0088 = _sum0088 + _TMP15.xyz;
    _tex_coords0164 = gl_TexCoord[0].xy + (1.00000000E+00 + _w1_2_ratio0088)*gl_TexCoord[1].xy;
    _TMP15 = texture2D(_input_texture1, _tex_coords0164);
    _sum0088 = _sum0088 + _w1_20088*_TMP15.xyz;
    _tex_coords0170 = gl_TexCoord[0].xy + (3.00000000E+00 + _w3_4_ratio0088)*gl_TexCoord[1].xy;
    _TMP15 = texture2D(_input_texture1, _tex_coords0170);
    _sum0088 = _sum0088 + _w3_40088*_TMP15.xyz;
    _tex_coords0176 = gl_TexCoord[0].xy + (5.00000000E+00 + _w5_6_ratio0088)*gl_TexCoord[1].xy;
    _TMP15 = texture2D(_input_texture1, _tex_coords0176);
    _sum0088 = _sum0088 + _w5_60088*_TMP15.xyz;
    _tex_coords0182 = gl_TexCoord[0].xy + (7.00000000E+00 + _w7_8_ratio0088)*gl_TexCoord[1].xy;
    _TMP15 = texture2D(_input_texture1, _tex_coords0182);
    _sum0088 = _sum0088 + _w7_80088*_TMP15.xyz;
    _TMP85 = _sum0088*_TMP121;
    _color0188 = vec4(_TMP85.x, _TMP85.y, _TMP85.z, 1.00000000E+00);
    gl_FragColor = _color0188;
    return;
} // main end
