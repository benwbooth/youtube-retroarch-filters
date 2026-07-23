// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-bloom-horizontal-reconstitute.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.MASKED_SCANLINES
//semantic main_fragment.HALATION_BLUR
//semantic main_fragment.BRIGHTPASS
//semantic main_fragment.bloom_texture : TEXUNIT0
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
//var sampler2D MASKED_SCANLINES.texture :  : _MASKED_SCANLINES1._texture3 : 2 : 1
//var float2 HALATION_BLUR.tex_coord :  :  : 3 : 0
//var float2 HALATION_BLUR.video_size :  :  : 3 : 0
//var float2 HALATION_BLUR.texture_size :  :  : 3 : 0
//var float2 HALATION_BLUR.output_size :  :  : 3 : 0
//var sampler2D HALATION_BLUR.texture :  : _HALATION_BLUR1._texture3 : 3 : 1
//var float2 BRIGHTPASS.tex_coord :  :  : 4 : 0
//var float2 BRIGHTPASS.video_size :  :  : 4 : 0
//var float2 BRIGHTPASS.texture_size :  :  : 4 : 0
//var float2 BRIGHTPASS.output_size :  :  : 4 : 0
//var sampler2D BRIGHTPASS.texture :  : _BRIGHTPASS1._texture3 : 4 : 1
//var sampler2D bloom_texture : TEXUNIT0 : _bloom_texture1 0 : 5 : 1
//var float levels_contrast :  : _levels_contrast : -1 : 1
//var float diffusion_weight :  : _diffusion_weight : -1 : 1
//var float mask_type :  : _mask_type : -1 : 1
//var float2 VAR.video_uv : $vin.TEXCOORD0 :  : 0 : 0
//var float2 VAR.scanline_tex_uv : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float2 VAR.halation_tex_uv : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float2 VAR.brightpass_tex_uv : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float2 VAR.bloom_tex_uv : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float2 VAR.bloom_dxdy : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float VAR.bloom_sigma_runtime : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct orig {
    vec2 _tex_coord;
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    sampler2D _texture3;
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
    vec2 _halation_tex_uv;
    vec2 _brightpass_tex_uv;
    vec2 _bloom_tex_uv;
    vec2 _bloom_dxdy;
    float _bloom_sigma_runtime1;
};

vec4 _TMP5;
float _TMP6;
float _TMP7;
vec4 _TMP1;
uniform orig _MASKED_SCANLINES1;
uniform orig _HALATION_BLUR1;
uniform orig _BRIGHTPASS1;
uniform sampler2D _bloom_texture1;
vec3 _TMP93;
float _denom_inv0096;
float _w1_20096;
float _w3_40096;
float _w5_60096;
float _w7_80096;
float _w1_2_ratio0096;
float _w3_4_ratio0096;
float _w5_6_ratio0096;
float _w7_8_ratio0096;
vec3 _sum0096;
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
float _x0122;
float _TMP125;
float _x0126;
float _TMP129;
float _TMP131;
float _x0132;
float _TMP135;
float _b0140;
vec2 _tex_coords0142;
vec2 _tex_coords0148;
vec2 _tex_coords0154;
vec2 _tex_coords0160;
vec2 _tex_coords0172;
vec2 _tex_coords0178;
vec2 _tex_coords0184;
vec2 _tex_coords0190;
vec4 _color0218;
uniform float _levels_contrast;
uniform float _diffusion_weight;
uniform float _mask_type;

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _dimpass;
    vec3 _phosphor_bloom;
    vec3 _diffusion_color;
    vec3 _final_bloom;

    _denom_inv0096 = 5.00000000E-01/(gl_TexCoord[6].x*gl_TexCoord[6].x);
    _x0098 = -_denom_inv0096;
    _TMP97 = pow(2.71828198E+00, _x0098);
    _x0102 = -4.00000000E+00*_denom_inv0096;
    _TMP101 = pow(2.71828198E+00, _x0102);
    _x0106 = -9.00000000E+00*_denom_inv0096;
    _TMP105 = pow(2.71828198E+00, _x0106);
    _x0110 = -1.60000000E+01*_denom_inv0096;
    _TMP109 = pow(2.71828198E+00, _x0110);
    _x0114 = -2.50000000E+01*_denom_inv0096;
    _TMP113 = pow(2.71828198E+00, _x0114);
    _x0118 = -3.60000000E+01*_denom_inv0096;
    _TMP117 = pow(2.71828198E+00, _x0118);
    _x0122 = -4.90000000E+01*_denom_inv0096;
    _TMP121 = pow(2.71828198E+00, _x0122);
    _x0126 = -6.40000000E+01*_denom_inv0096;
    _TMP125 = pow(2.71828198E+00, _x0126);
    _x0132 = 3.48348409E-01/(gl_TexCoord[6].x - 8.60587284E-02);
    _TMP131 = pow(2.71828198E+00, _x0132);
    _TMP135 = pow(2.71828198E+00, _TMP131);
    _b0140 = 3.99334580E-01/gl_TexCoord[6].x;
    _TMP129 = min(_TMP135, _b0140);
    _w1_20096 = _TMP97 + _TMP101;
    _w3_40096 = _TMP105 + _TMP109;
    _w5_60096 = _TMP113 + _TMP117;
    _w7_80096 = _TMP121 + _TMP125;
    _w1_2_ratio0096 = _TMP101/_w1_20096;
    _w3_4_ratio0096 = _TMP109/_w3_40096;
    _w5_6_ratio0096 = _TMP117/_w5_60096;
    _w7_8_ratio0096 = _TMP125/_w7_80096;
    _tex_coords0142 = gl_TexCoord[4].xy - (7.00000000E+00 + _w7_8_ratio0096)*gl_TexCoord[5].xy;
    _TMP5 = texture2D(_bloom_texture1, _tex_coords0142);
    _sum0096 = _w7_80096*_TMP5.xyz;
    _tex_coords0148 = gl_TexCoord[4].xy - (5.00000000E+00 + _w5_6_ratio0096)*gl_TexCoord[5].xy;
    _TMP5 = texture2D(_bloom_texture1, _tex_coords0148);
    _sum0096 = _sum0096 + _w5_60096*_TMP5.xyz;
    _tex_coords0154 = gl_TexCoord[4].xy - (3.00000000E+00 + _w3_4_ratio0096)*gl_TexCoord[5].xy;
    _TMP5 = texture2D(_bloom_texture1, _tex_coords0154);
    _sum0096 = _sum0096 + _w3_40096*_TMP5.xyz;
    _tex_coords0160 = gl_TexCoord[4].xy - (1.00000000E+00 + _w1_2_ratio0096)*gl_TexCoord[5].xy;
    _TMP5 = texture2D(_bloom_texture1, _tex_coords0160);
    _sum0096 = _sum0096 + _w1_20096*_TMP5.xyz;
    _TMP5 = texture2D(_bloom_texture1, gl_TexCoord[4].xy);
    _sum0096 = _sum0096 + _TMP5.xyz;
    _tex_coords0172 = gl_TexCoord[4].xy + (1.00000000E+00 + _w1_2_ratio0096)*gl_TexCoord[5].xy;
    _TMP5 = texture2D(_bloom_texture1, _tex_coords0172);
    _sum0096 = _sum0096 + _w1_20096*_TMP5.xyz;
    _tex_coords0178 = gl_TexCoord[4].xy + (3.00000000E+00 + _w3_4_ratio0096)*gl_TexCoord[5].xy;
    _TMP5 = texture2D(_bloom_texture1, _tex_coords0178);
    _sum0096 = _sum0096 + _w3_40096*_TMP5.xyz;
    _tex_coords0184 = gl_TexCoord[4].xy + (5.00000000E+00 + _w5_6_ratio0096)*gl_TexCoord[5].xy;
    _TMP5 = texture2D(_bloom_texture1, _tex_coords0184);
    _sum0096 = _sum0096 + _w5_60096*_TMP5.xyz;
    _tex_coords0190 = gl_TexCoord[4].xy + (7.00000000E+00 + _w7_8_ratio0096)*gl_TexCoord[5].xy;
    _TMP5 = texture2D(_bloom_texture1, _tex_coords0190);
    _sum0096 = _sum0096 + _w7_80096*_TMP5.xyz;
    _TMP93 = _sum0096*_TMP129;
    _TMP5 = texture2D(_MASKED_SCANLINES1._texture3, gl_TexCoord[1].xy);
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
    _TMP5 = texture2D(_BRIGHTPASS1._texture3, gl_TexCoord[3].xy);
    _dimpass = _TMP1.xyz - _TMP5.xyz;
    _phosphor_bloom = (_dimpass + _TMP93)*_TMP6*2.00000000E+00*_levels_contrast;
    _TMP5 = texture2D(_HALATION_BLUR1._texture3, gl_TexCoord[2].xy);
    _diffusion_color = _levels_contrast*_TMP5.xyz;
    _final_bloom = _phosphor_bloom + _diffusion_weight*(_diffusion_color - _phosphor_bloom);
    _color0218 = vec4(_final_bloom.x, _final_bloom.y, _final_bloom.z, 1.00000000E+00);
    gl_FragColor = _color0218;
    return;
} // main end
