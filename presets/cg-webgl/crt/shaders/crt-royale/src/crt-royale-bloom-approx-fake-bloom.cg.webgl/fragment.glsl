// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-bloom-approx-fake-bloom.cg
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
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  :  : 1 : 0
//var float2 IN.output_size :  : _IN1._output_size : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float IN.frame_rotation :  :  : 1 : 0
//var float2 ORIG_LINEARIZED.tex_coord :  :  : 2 : 0
//var float2 ORIG_LINEARIZED.video_size :  :  : 2 : 0
//var float2 ORIG_LINEARIZED.texture_size :  : _ORIG_LINEARIZED1._texture_size3 : 2 : 1
//var float2 ORIG_LINEARIZED.output_size :  :  : 2 : 0
//var sampler2D ORIG_LINEARIZED.texture :  : _ORIG_LINEARIZED1._texture3 : 2 : 1
//var float beam_max_sigma :  : _beam_max_sigma : -1 : 1
//var float convergence_offset_x_r :  : _convergence_offset_x_r : -1 : 1
//var float convergence_offset_x_g :  : _convergence_offset_x_g : -1 : 1
//var float convergence_offset_x_b :  : _convergence_offset_x_b : -1 : 1
//var float convergence_offset_y_r :  : _convergence_offset_y_r : -1 : 1
//var float convergence_offset_y_g :  : _convergence_offset_y_g : -1 : 1
//var float convergence_offset_y_b :  : _convergence_offset_y_b : -1 : 1
//var float mask_specify_num_triads :  : _mask_specify_num_triads : -1 : 1
//var float mask_triad_size_desired :  : _mask_triad_size_desired : -1 : 1
//var float mask_num_triads_desired :  : _mask_num_triads_desired : -1 : 1
//var float2 VAR.tex_uv : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VAR.blur_dxdy : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float2 VAR.uv_scanline_step : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float VAR.estimated_viewport_size_x : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float2 VAR.texture_size_inv : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float2 VAR.tex_uv_to_pixel_scale : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct orig {
    vec2 _tex_coord;
    vec2 _video_size1;
    vec2 _texture_size3;
    vec2 _output_size1;
    sampler2D _texture3;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size2;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec2 _tex_uv2;
    vec2 _blur_dxdy1;
    vec2 _uv_scanline_step;
    float _estimated_viewport_size_x1;
    vec2 _texture_size_inv2;
    vec2 _tex_uv_to_pixel_scale2;
};

float _TMP34;
float _TMP33;
float _TMP32;
float _TMP31;
float _TMP30;
float _TMP29;
float _TMP28;
float _TMP27;
float _TMP26;
float _TMP25;
float _TMP24;
float _TMP23;
float _TMP22;
float _TMP21;
float _TMP20;
float _TMP19;
vec4 _TMP36;
vec2 _TMP2;
float _TMP35;
float _TMP37;
float _TMP1;
uniform input _IN1;
uniform orig _ORIG_LINEARIZED1;
float _TMP97;
float _mask_num_triads_from_size0098;
float _mask_num_triads_runtime0098;
float _asymptotic_triad_size10098;
float _asymptotic_sigma10098;
float _bloom_approx_sigma10098;
vec2 _a0112;
float _denom_inv0114;
vec2 _curr_texel0114;
vec2 _prev_texel0114;
vec2 _prev_texel_uv0114;
vec2 _snap0114;
vec2 _sample5_downsize_uv0114;
vec2 _sample5_uv0114;
vec2 _dx0114;
vec2 _sample0_uv0114;
vec2 _sample10_uv0114;
vec2 _sample15_uv0114;
vec2 _sample1_uv0114;
vec2 _sample2_uv0114;
vec2 _sample3_uv0114;
vec2 _sample4_uv0114;
vec2 _sample6_uv0114;
vec2 _sample7_uv0114;
vec2 _sample8_uv0114;
vec2 _sample9_uv0114;
vec2 _sample11_uv0114;
vec2 _sample12_uv0114;
vec2 _sample13_uv0114;
vec2 _sample14_uv0114;
vec3 _sample00114;
vec3 _sample10114;
vec3 _sample20114;
vec3 _sample30114;
vec3 _sample40114;
vec3 _sample50114;
vec3 _sample60114;
vec3 _sample70114;
vec3 _sample80114;
vec3 _sample90114;
vec3 _sample100114;
vec3 _sample110114;
vec3 _sample120114;
vec3 _sample130114;
vec3 _sample140114;
vec2 _dest_pixel0114;
vec2 _sample0_offset0114;
vec2 _sample1_offset0114;
vec2 _sample2_offset0114;
vec2 _sample3_offset0114;
vec2 _sample4_offset0114;
vec2 _sample5_offset0114;
vec2 _sample6_offset0114;
vec2 _sample7_offset0114;
vec2 _sample8_offset0114;
vec2 _sample9_offset0114;
vec2 _sample10_offset0114;
vec2 _sample11_offset0114;
vec2 _sample12_offset0114;
vec2 _sample13_offset0114;
vec2 _sample14_offset0114;
vec2 _sample15_offset0114;
float _weight_sum_inv0114;
vec3 _sum0114;
vec2 _x0116;
float _TMP217;
float _x0218;
float _TMP223;
float _x0224;
float _TMP229;
float _x0230;
float _TMP235;
float _x0236;
float _TMP241;
float _x0242;
float _TMP247;
float _x0248;
float _TMP253;
float _x0254;
float _TMP259;
float _x0260;
float _TMP265;
float _x0266;
float _TMP271;
float _x0272;
float _TMP277;
float _x0278;
float _TMP283;
float _x0284;
float _TMP289;
float _x0290;
float _TMP295;
float _x0296;
float _TMP301;
float _x0302;
float _TMP307;
float _x0308;
float _denom_inv0312;
vec2 _curr_texel0312;
vec2 _prev_texel0312;
vec2 _prev_texel_uv0312;
vec2 _snap0312;
vec2 _sample5_downsize_uv0312;
vec2 _sample5_uv0312;
vec2 _dx0312;
vec2 _sample0_uv0312;
vec2 _sample10_uv0312;
vec2 _sample15_uv0312;
vec2 _sample1_uv0312;
vec2 _sample2_uv0312;
vec2 _sample3_uv0312;
vec2 _sample4_uv0312;
vec2 _sample6_uv0312;
vec2 _sample7_uv0312;
vec2 _sample8_uv0312;
vec2 _sample9_uv0312;
vec2 _sample11_uv0312;
vec2 _sample12_uv0312;
vec2 _sample13_uv0312;
vec2 _sample14_uv0312;
vec3 _sample00312;
vec3 _sample10312;
vec3 _sample20312;
vec3 _sample30312;
vec3 _sample40312;
vec3 _sample50312;
vec3 _sample60312;
vec3 _sample70312;
vec3 _sample80312;
vec3 _sample90312;
vec3 _sample100312;
vec3 _sample110312;
vec3 _sample120312;
vec3 _sample130312;
vec3 _sample140312;
vec2 _dest_pixel0312;
vec2 _sample0_offset0312;
vec2 _sample1_offset0312;
vec2 _sample2_offset0312;
vec2 _sample3_offset0312;
vec2 _sample4_offset0312;
vec2 _sample5_offset0312;
vec2 _sample6_offset0312;
vec2 _sample7_offset0312;
vec2 _sample8_offset0312;
vec2 _sample9_offset0312;
vec2 _sample10_offset0312;
vec2 _sample11_offset0312;
vec2 _sample12_offset0312;
vec2 _sample13_offset0312;
vec2 _sample14_offset0312;
vec2 _sample15_offset0312;
float _weight_sum_inv0312;
vec3 _sum0312;
vec2 _x0314;
float _TMP415;
float _x0416;
float _TMP421;
float _x0422;
float _TMP427;
float _x0428;
float _TMP433;
float _x0434;
float _TMP439;
float _x0440;
float _TMP445;
float _x0446;
float _TMP451;
float _x0452;
float _TMP457;
float _x0458;
float _TMP463;
float _x0464;
float _TMP469;
float _x0470;
float _TMP475;
float _x0476;
float _TMP481;
float _x0482;
float _TMP487;
float _x0488;
float _TMP493;
float _x0494;
float _TMP499;
float _x0500;
float _TMP505;
float _x0506;
float _denom_inv0510;
vec2 _curr_texel0510;
vec2 _prev_texel0510;
vec2 _prev_texel_uv0510;
vec2 _snap0510;
vec2 _sample5_downsize_uv0510;
vec2 _sample5_uv0510;
vec2 _dx0510;
vec2 _sample0_uv0510;
vec2 _sample10_uv0510;
vec2 _sample15_uv0510;
vec2 _sample1_uv0510;
vec2 _sample2_uv0510;
vec2 _sample3_uv0510;
vec2 _sample4_uv0510;
vec2 _sample6_uv0510;
vec2 _sample7_uv0510;
vec2 _sample8_uv0510;
vec2 _sample9_uv0510;
vec2 _sample11_uv0510;
vec2 _sample12_uv0510;
vec2 _sample13_uv0510;
vec2 _sample14_uv0510;
vec3 _sample00510;
vec3 _sample10510;
vec3 _sample20510;
vec3 _sample30510;
vec3 _sample40510;
vec3 _sample50510;
vec3 _sample60510;
vec3 _sample70510;
vec3 _sample80510;
vec3 _sample90510;
vec3 _sample100510;
vec3 _sample110510;
vec3 _sample120510;
vec3 _sample130510;
vec3 _sample140510;
vec2 _dest_pixel0510;
vec2 _sample0_offset0510;
vec2 _sample1_offset0510;
vec2 _sample2_offset0510;
vec2 _sample3_offset0510;
vec2 _sample4_offset0510;
vec2 _sample5_offset0510;
vec2 _sample6_offset0510;
vec2 _sample7_offset0510;
vec2 _sample8_offset0510;
vec2 _sample9_offset0510;
vec2 _sample10_offset0510;
vec2 _sample11_offset0510;
vec2 _sample12_offset0510;
vec2 _sample13_offset0510;
vec2 _sample14_offset0510;
vec2 _sample15_offset0510;
float _weight_sum_inv0510;
vec3 _sum0510;
vec2 _x0512;
float _TMP613;
float _x0614;
float _TMP619;
float _x0620;
float _TMP625;
float _x0626;
float _TMP631;
float _x0632;
float _TMP637;
float _x0638;
float _TMP643;
float _x0644;
float _TMP649;
float _x0650;
float _TMP655;
float _x0656;
float _TMP661;
float _x0662;
float _TMP667;
float _x0668;
float _TMP673;
float _x0674;
float _TMP679;
float _x0680;
float _TMP685;
float _x0686;
float _TMP691;
float _x0692;
float _TMP697;
float _x0698;
float _TMP703;
float _x0704;
vec4 _color0708;
uniform float _beam_max_sigma;
uniform float _convergence_offset_x_r;
uniform float _convergence_offset_x_g;
uniform float _convergence_offset_x_b;
uniform float _convergence_offset_y_r;
uniform float _convergence_offset_y_g;
uniform float _convergence_offset_y_b;
uniform float _mask_specify_num_triads;
uniform float _mask_triad_size_desired;
uniform float _mask_num_triads_desired;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _tex_uv_r;
    vec2 _tex_uv_g;
    vec2 _tex_uv_b;
    vec2 _convergence_offsets_r1;
    vec2 _convergence_offsets_g1;
    vec2 _convergence_offsets_b1;
    vec3 _color_r;
    vec3 _color_g;
    vec3 _color_b;
    vec3 _color2;

    _convergence_offsets_r1 = vec2(_convergence_offset_x_r, _convergence_offset_y_r);
    _convergence_offsets_g1 = vec2(_convergence_offset_x_g, _convergence_offset_y_g);
    _convergence_offsets_b1 = vec2(_convergence_offset_x_b, _convergence_offset_y_b);
    _tex_uv_r = gl_TexCoord[0].xy - _convergence_offsets_r1*gl_TexCoord[2].xy;
    _tex_uv_g = gl_TexCoord[0].xy - _convergence_offsets_g1*gl_TexCoord[2].xy;
    _tex_uv_b = gl_TexCoord[0].xy - _convergence_offsets_b1*gl_TexCoord[2].xy;
    _mask_num_triads_from_size0098 = gl_TexCoord[3].x/_mask_triad_size_desired;
    _TMP1 = _mask_num_triads_from_size0098 + _mask_specify_num_triads*(_mask_num_triads_desired - _mask_num_triads_from_size0098);
    _mask_num_triads_runtime0098 = max(2.56000000E+02, _TMP1);
    _asymptotic_triad_size10098 = 1.47456000E+06/_mask_num_triads_runtime0098;
    _TMP37 = inversesqrt(4.32224991E-03);
    _TMP35 = 1.00000000E+00/_TMP37;
    _asymptotic_sigma10098 = (-5.16799986E-02 + 6.11299992E-01*_asymptotic_triad_size10098) - 1.12199998E+00*_asymptotic_triad_size10098*_TMP35;
    _bloom_approx_sigma10098 = (_asymptotic_sigma10098*_IN1._output_size.x)/1.47456000E+06;
    _a0112 = vec2(_bloom_approx_sigma10098, _beam_max_sigma);
    _TMP97 = length(_a0112);
    _denom_inv0114 = 5.00000000E-01/(_TMP97*_TMP97);
    _curr_texel0114 = _tex_uv_r*_ORIG_LINEARIZED1._texture_size3;
    _x0116 = _curr_texel0114 - vec2( 4.99500006E-01, 4.99500006E-01);
    _TMP2 = floor(_x0116);
    _prev_texel0114 = _TMP2 + vec2( 5.00000000E-01, 5.00000000E-01);
    _prev_texel_uv0114 = _prev_texel0114*gl_TexCoord[4].xy;
    _snap0114 = vec2(float((gl_TexCoord[1].x <= gl_TexCoord[4].x)), float((gl_TexCoord[1].y <= gl_TexCoord[4].y)));
    _sample5_downsize_uv0114 = _tex_uv_r - 5.00000000E-01*gl_TexCoord[1].xy;
    _sample5_uv0114 = _sample5_downsize_uv0114 + _snap0114*(_prev_texel_uv0114 - _sample5_downsize_uv0114);
    _dx0114 = vec2(gl_TexCoord[1].x, 0.00000000E+00);
    _sample0_uv0114 = _sample5_uv0114 - gl_TexCoord[1].xy;
    _sample10_uv0114 = _sample5_uv0114 + gl_TexCoord[1].xy;
    _sample15_uv0114 = _sample5_uv0114 + 2.00000000E+00*gl_TexCoord[1].xy;
    _sample1_uv0114 = _sample0_uv0114 + _dx0114;
    _sample2_uv0114 = _sample0_uv0114 + 2.00000000E+00*_dx0114;
    _sample3_uv0114 = _sample0_uv0114 + 3.00000000E+00*_dx0114;
    _sample4_uv0114 = _sample5_uv0114 - _dx0114;
    _sample6_uv0114 = _sample5_uv0114 + _dx0114;
    _sample7_uv0114 = _sample5_uv0114 + 2.00000000E+00*_dx0114;
    _sample8_uv0114 = _sample10_uv0114 - 2.00000000E+00*_dx0114;
    _sample9_uv0114 = _sample10_uv0114 - _dx0114;
    _sample11_uv0114 = _sample10_uv0114 + _dx0114;
    _sample12_uv0114 = _sample15_uv0114 - 3.00000000E+00*_dx0114;
    _sample13_uv0114 = _sample15_uv0114 - 2.00000000E+00*_dx0114;
    _sample14_uv0114 = _sample15_uv0114 - _dx0114;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample0_uv0114);
    _sample00114 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample1_uv0114);
    _sample10114 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample2_uv0114);
    _sample20114 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample3_uv0114);
    _sample30114 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample4_uv0114);
    _sample40114 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample5_uv0114);
    _sample50114 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample6_uv0114);
    _sample60114 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample7_uv0114);
    _sample70114 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample8_uv0114);
    _sample80114 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample9_uv0114);
    _sample90114 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample10_uv0114);
    _sample100114 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample11_uv0114);
    _sample110114 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample12_uv0114);
    _sample120114 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample13_uv0114);
    _sample130114 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample14_uv0114);
    _sample140114 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample15_uv0114);
    _dest_pixel0114 = _tex_uv_r*gl_TexCoord[5].xy;
    _sample0_offset0114 = _sample0_uv0114*gl_TexCoord[5].xy - _dest_pixel0114;
    _sample1_offset0114 = _sample1_uv0114*gl_TexCoord[5].xy - _dest_pixel0114;
    _sample2_offset0114 = _sample2_uv0114*gl_TexCoord[5].xy - _dest_pixel0114;
    _sample3_offset0114 = _sample3_uv0114*gl_TexCoord[5].xy - _dest_pixel0114;
    _sample4_offset0114 = _sample4_uv0114*gl_TexCoord[5].xy - _dest_pixel0114;
    _sample5_offset0114 = _sample5_uv0114*gl_TexCoord[5].xy - _dest_pixel0114;
    _sample6_offset0114 = _sample6_uv0114*gl_TexCoord[5].xy - _dest_pixel0114;
    _sample7_offset0114 = _sample7_uv0114*gl_TexCoord[5].xy - _dest_pixel0114;
    _sample8_offset0114 = _sample8_uv0114*gl_TexCoord[5].xy - _dest_pixel0114;
    _sample9_offset0114 = _sample9_uv0114*gl_TexCoord[5].xy - _dest_pixel0114;
    _sample10_offset0114 = _sample10_uv0114*gl_TexCoord[5].xy - _dest_pixel0114;
    _sample11_offset0114 = _sample11_uv0114*gl_TexCoord[5].xy - _dest_pixel0114;
    _sample12_offset0114 = _sample12_uv0114*gl_TexCoord[5].xy - _dest_pixel0114;
    _sample13_offset0114 = _sample13_uv0114*gl_TexCoord[5].xy - _dest_pixel0114;
    _sample14_offset0114 = _sample14_uv0114*gl_TexCoord[5].xy - _dest_pixel0114;
    _sample15_offset0114 = _sample15_uv0114*gl_TexCoord[5].xy - _dest_pixel0114;
    _TMP19 = dot(_sample0_offset0114, _sample0_offset0114);
    _x0218 = -_TMP19*_denom_inv0114;
    _TMP217 = pow(2.71828198E+00, _x0218);
    _TMP20 = dot(_sample1_offset0114, _sample1_offset0114);
    _x0224 = -_TMP20*_denom_inv0114;
    _TMP223 = pow(2.71828198E+00, _x0224);
    _TMP21 = dot(_sample2_offset0114, _sample2_offset0114);
    _x0230 = -_TMP21*_denom_inv0114;
    _TMP229 = pow(2.71828198E+00, _x0230);
    _TMP22 = dot(_sample3_offset0114, _sample3_offset0114);
    _x0236 = -_TMP22*_denom_inv0114;
    _TMP235 = pow(2.71828198E+00, _x0236);
    _TMP23 = dot(_sample4_offset0114, _sample4_offset0114);
    _x0242 = -_TMP23*_denom_inv0114;
    _TMP241 = pow(2.71828198E+00, _x0242);
    _TMP24 = dot(_sample5_offset0114, _sample5_offset0114);
    _x0248 = -_TMP24*_denom_inv0114;
    _TMP247 = pow(2.71828198E+00, _x0248);
    _TMP25 = dot(_sample6_offset0114, _sample6_offset0114);
    _x0254 = -_TMP25*_denom_inv0114;
    _TMP253 = pow(2.71828198E+00, _x0254);
    _TMP26 = dot(_sample7_offset0114, _sample7_offset0114);
    _x0260 = -_TMP26*_denom_inv0114;
    _TMP259 = pow(2.71828198E+00, _x0260);
    _TMP27 = dot(_sample8_offset0114, _sample8_offset0114);
    _x0266 = -_TMP27*_denom_inv0114;
    _TMP265 = pow(2.71828198E+00, _x0266);
    _TMP28 = dot(_sample9_offset0114, _sample9_offset0114);
    _x0272 = -_TMP28*_denom_inv0114;
    _TMP271 = pow(2.71828198E+00, _x0272);
    _TMP29 = dot(_sample10_offset0114, _sample10_offset0114);
    _x0278 = -_TMP29*_denom_inv0114;
    _TMP277 = pow(2.71828198E+00, _x0278);
    _TMP30 = dot(_sample11_offset0114, _sample11_offset0114);
    _x0284 = -_TMP30*_denom_inv0114;
    _TMP283 = pow(2.71828198E+00, _x0284);
    _TMP31 = dot(_sample12_offset0114, _sample12_offset0114);
    _x0290 = -_TMP31*_denom_inv0114;
    _TMP289 = pow(2.71828198E+00, _x0290);
    _TMP32 = dot(_sample13_offset0114, _sample13_offset0114);
    _x0296 = -_TMP32*_denom_inv0114;
    _TMP295 = pow(2.71828198E+00, _x0296);
    _TMP33 = dot(_sample14_offset0114, _sample14_offset0114);
    _x0302 = -_TMP33*_denom_inv0114;
    _TMP301 = pow(2.71828198E+00, _x0302);
    _TMP34 = dot(_sample15_offset0114, _sample15_offset0114);
    _x0308 = -_TMP34*_denom_inv0114;
    _TMP307 = pow(2.71828198E+00, _x0308);
    _weight_sum_inv0114 = 1.00000000E+00/(_TMP217 + _TMP223 + _TMP229 + _TMP235 + _TMP241 + _TMP247 + _TMP253 + _TMP259 + _TMP265 + _TMP271 + _TMP277 + _TMP283 + _TMP289 + _TMP295 + _TMP301 + _TMP307);
    _sum0114 = _TMP217*_sample00114 + _TMP223*_sample10114 + _TMP229*_sample20114 + _TMP235*_sample30114 + _TMP241*_sample40114 + _TMP247*_sample50114 + _TMP253*_sample60114 + _TMP259*_sample70114 + _TMP265*_sample80114 + _TMP271*_sample90114 + _TMP277*_sample100114 + _TMP283*_sample110114 + _TMP289*_sample120114 + _TMP295*_sample130114 + _TMP301*_sample140114 + _TMP307*_TMP36.xyz;
    _color_r = _sum0114*_weight_sum_inv0114;
    _denom_inv0312 = 5.00000000E-01/(_TMP97*_TMP97);
    _curr_texel0312 = _tex_uv_g*_ORIG_LINEARIZED1._texture_size3;
    _x0314 = _curr_texel0312 - vec2( 4.99500006E-01, 4.99500006E-01);
    _TMP2 = floor(_x0314);
    _prev_texel0312 = _TMP2 + vec2( 5.00000000E-01, 5.00000000E-01);
    _prev_texel_uv0312 = _prev_texel0312*gl_TexCoord[4].xy;
    _snap0312 = vec2(float((gl_TexCoord[1].x <= gl_TexCoord[4].x)), float((gl_TexCoord[1].y <= gl_TexCoord[4].y)));
    _sample5_downsize_uv0312 = _tex_uv_g - 5.00000000E-01*gl_TexCoord[1].xy;
    _sample5_uv0312 = _sample5_downsize_uv0312 + _snap0312*(_prev_texel_uv0312 - _sample5_downsize_uv0312);
    _dx0312 = vec2(gl_TexCoord[1].x, 0.00000000E+00);
    _sample0_uv0312 = _sample5_uv0312 - gl_TexCoord[1].xy;
    _sample10_uv0312 = _sample5_uv0312 + gl_TexCoord[1].xy;
    _sample15_uv0312 = _sample5_uv0312 + 2.00000000E+00*gl_TexCoord[1].xy;
    _sample1_uv0312 = _sample0_uv0312 + _dx0312;
    _sample2_uv0312 = _sample0_uv0312 + 2.00000000E+00*_dx0312;
    _sample3_uv0312 = _sample0_uv0312 + 3.00000000E+00*_dx0312;
    _sample4_uv0312 = _sample5_uv0312 - _dx0312;
    _sample6_uv0312 = _sample5_uv0312 + _dx0312;
    _sample7_uv0312 = _sample5_uv0312 + 2.00000000E+00*_dx0312;
    _sample8_uv0312 = _sample10_uv0312 - 2.00000000E+00*_dx0312;
    _sample9_uv0312 = _sample10_uv0312 - _dx0312;
    _sample11_uv0312 = _sample10_uv0312 + _dx0312;
    _sample12_uv0312 = _sample15_uv0312 - 3.00000000E+00*_dx0312;
    _sample13_uv0312 = _sample15_uv0312 - 2.00000000E+00*_dx0312;
    _sample14_uv0312 = _sample15_uv0312 - _dx0312;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample0_uv0312);
    _sample00312 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample1_uv0312);
    _sample10312 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample2_uv0312);
    _sample20312 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample3_uv0312);
    _sample30312 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample4_uv0312);
    _sample40312 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample5_uv0312);
    _sample50312 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample6_uv0312);
    _sample60312 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample7_uv0312);
    _sample70312 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample8_uv0312);
    _sample80312 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample9_uv0312);
    _sample90312 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample10_uv0312);
    _sample100312 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample11_uv0312);
    _sample110312 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample12_uv0312);
    _sample120312 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample13_uv0312);
    _sample130312 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample14_uv0312);
    _sample140312 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample15_uv0312);
    _dest_pixel0312 = _tex_uv_g*gl_TexCoord[5].xy;
    _sample0_offset0312 = _sample0_uv0312*gl_TexCoord[5].xy - _dest_pixel0312;
    _sample1_offset0312 = _sample1_uv0312*gl_TexCoord[5].xy - _dest_pixel0312;
    _sample2_offset0312 = _sample2_uv0312*gl_TexCoord[5].xy - _dest_pixel0312;
    _sample3_offset0312 = _sample3_uv0312*gl_TexCoord[5].xy - _dest_pixel0312;
    _sample4_offset0312 = _sample4_uv0312*gl_TexCoord[5].xy - _dest_pixel0312;
    _sample5_offset0312 = _sample5_uv0312*gl_TexCoord[5].xy - _dest_pixel0312;
    _sample6_offset0312 = _sample6_uv0312*gl_TexCoord[5].xy - _dest_pixel0312;
    _sample7_offset0312 = _sample7_uv0312*gl_TexCoord[5].xy - _dest_pixel0312;
    _sample8_offset0312 = _sample8_uv0312*gl_TexCoord[5].xy - _dest_pixel0312;
    _sample9_offset0312 = _sample9_uv0312*gl_TexCoord[5].xy - _dest_pixel0312;
    _sample10_offset0312 = _sample10_uv0312*gl_TexCoord[5].xy - _dest_pixel0312;
    _sample11_offset0312 = _sample11_uv0312*gl_TexCoord[5].xy - _dest_pixel0312;
    _sample12_offset0312 = _sample12_uv0312*gl_TexCoord[5].xy - _dest_pixel0312;
    _sample13_offset0312 = _sample13_uv0312*gl_TexCoord[5].xy - _dest_pixel0312;
    _sample14_offset0312 = _sample14_uv0312*gl_TexCoord[5].xy - _dest_pixel0312;
    _sample15_offset0312 = _sample15_uv0312*gl_TexCoord[5].xy - _dest_pixel0312;
    _TMP19 = dot(_sample0_offset0312, _sample0_offset0312);
    _x0416 = -_TMP19*_denom_inv0312;
    _TMP415 = pow(2.71828198E+00, _x0416);
    _TMP20 = dot(_sample1_offset0312, _sample1_offset0312);
    _x0422 = -_TMP20*_denom_inv0312;
    _TMP421 = pow(2.71828198E+00, _x0422);
    _TMP21 = dot(_sample2_offset0312, _sample2_offset0312);
    _x0428 = -_TMP21*_denom_inv0312;
    _TMP427 = pow(2.71828198E+00, _x0428);
    _TMP22 = dot(_sample3_offset0312, _sample3_offset0312);
    _x0434 = -_TMP22*_denom_inv0312;
    _TMP433 = pow(2.71828198E+00, _x0434);
    _TMP23 = dot(_sample4_offset0312, _sample4_offset0312);
    _x0440 = -_TMP23*_denom_inv0312;
    _TMP439 = pow(2.71828198E+00, _x0440);
    _TMP24 = dot(_sample5_offset0312, _sample5_offset0312);
    _x0446 = -_TMP24*_denom_inv0312;
    _TMP445 = pow(2.71828198E+00, _x0446);
    _TMP25 = dot(_sample6_offset0312, _sample6_offset0312);
    _x0452 = -_TMP25*_denom_inv0312;
    _TMP451 = pow(2.71828198E+00, _x0452);
    _TMP26 = dot(_sample7_offset0312, _sample7_offset0312);
    _x0458 = -_TMP26*_denom_inv0312;
    _TMP457 = pow(2.71828198E+00, _x0458);
    _TMP27 = dot(_sample8_offset0312, _sample8_offset0312);
    _x0464 = -_TMP27*_denom_inv0312;
    _TMP463 = pow(2.71828198E+00, _x0464);
    _TMP28 = dot(_sample9_offset0312, _sample9_offset0312);
    _x0470 = -_TMP28*_denom_inv0312;
    _TMP469 = pow(2.71828198E+00, _x0470);
    _TMP29 = dot(_sample10_offset0312, _sample10_offset0312);
    _x0476 = -_TMP29*_denom_inv0312;
    _TMP475 = pow(2.71828198E+00, _x0476);
    _TMP30 = dot(_sample11_offset0312, _sample11_offset0312);
    _x0482 = -_TMP30*_denom_inv0312;
    _TMP481 = pow(2.71828198E+00, _x0482);
    _TMP31 = dot(_sample12_offset0312, _sample12_offset0312);
    _x0488 = -_TMP31*_denom_inv0312;
    _TMP487 = pow(2.71828198E+00, _x0488);
    _TMP32 = dot(_sample13_offset0312, _sample13_offset0312);
    _x0494 = -_TMP32*_denom_inv0312;
    _TMP493 = pow(2.71828198E+00, _x0494);
    _TMP33 = dot(_sample14_offset0312, _sample14_offset0312);
    _x0500 = -_TMP33*_denom_inv0312;
    _TMP499 = pow(2.71828198E+00, _x0500);
    _TMP34 = dot(_sample15_offset0312, _sample15_offset0312);
    _x0506 = -_TMP34*_denom_inv0312;
    _TMP505 = pow(2.71828198E+00, _x0506);
    _weight_sum_inv0312 = 1.00000000E+00/(_TMP415 + _TMP421 + _TMP427 + _TMP433 + _TMP439 + _TMP445 + _TMP451 + _TMP457 + _TMP463 + _TMP469 + _TMP475 + _TMP481 + _TMP487 + _TMP493 + _TMP499 + _TMP505);
    _sum0312 = _TMP415*_sample00312 + _TMP421*_sample10312 + _TMP427*_sample20312 + _TMP433*_sample30312 + _TMP439*_sample40312 + _TMP445*_sample50312 + _TMP451*_sample60312 + _TMP457*_sample70312 + _TMP463*_sample80312 + _TMP469*_sample90312 + _TMP475*_sample100312 + _TMP481*_sample110312 + _TMP487*_sample120312 + _TMP493*_sample130312 + _TMP499*_sample140312 + _TMP505*_TMP36.xyz;
    _color_g = _sum0312*_weight_sum_inv0312;
    _denom_inv0510 = 5.00000000E-01/(_TMP97*_TMP97);
    _curr_texel0510 = _tex_uv_b*_ORIG_LINEARIZED1._texture_size3;
    _x0512 = _curr_texel0510 - vec2( 4.99500006E-01, 4.99500006E-01);
    _TMP2 = floor(_x0512);
    _prev_texel0510 = _TMP2 + vec2( 5.00000000E-01, 5.00000000E-01);
    _prev_texel_uv0510 = _prev_texel0510*gl_TexCoord[4].xy;
    _snap0510 = vec2(float((gl_TexCoord[1].x <= gl_TexCoord[4].x)), float((gl_TexCoord[1].y <= gl_TexCoord[4].y)));
    _sample5_downsize_uv0510 = _tex_uv_b - 5.00000000E-01*gl_TexCoord[1].xy;
    _sample5_uv0510 = _sample5_downsize_uv0510 + _snap0510*(_prev_texel_uv0510 - _sample5_downsize_uv0510);
    _dx0510 = vec2(gl_TexCoord[1].x, 0.00000000E+00);
    _sample0_uv0510 = _sample5_uv0510 - gl_TexCoord[1].xy;
    _sample10_uv0510 = _sample5_uv0510 + gl_TexCoord[1].xy;
    _sample15_uv0510 = _sample5_uv0510 + 2.00000000E+00*gl_TexCoord[1].xy;
    _sample1_uv0510 = _sample0_uv0510 + _dx0510;
    _sample2_uv0510 = _sample0_uv0510 + 2.00000000E+00*_dx0510;
    _sample3_uv0510 = _sample0_uv0510 + 3.00000000E+00*_dx0510;
    _sample4_uv0510 = _sample5_uv0510 - _dx0510;
    _sample6_uv0510 = _sample5_uv0510 + _dx0510;
    _sample7_uv0510 = _sample5_uv0510 + 2.00000000E+00*_dx0510;
    _sample8_uv0510 = _sample10_uv0510 - 2.00000000E+00*_dx0510;
    _sample9_uv0510 = _sample10_uv0510 - _dx0510;
    _sample11_uv0510 = _sample10_uv0510 + _dx0510;
    _sample12_uv0510 = _sample15_uv0510 - 3.00000000E+00*_dx0510;
    _sample13_uv0510 = _sample15_uv0510 - 2.00000000E+00*_dx0510;
    _sample14_uv0510 = _sample15_uv0510 - _dx0510;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample0_uv0510);
    _sample00510 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample1_uv0510);
    _sample10510 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample2_uv0510);
    _sample20510 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample3_uv0510);
    _sample30510 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample4_uv0510);
    _sample40510 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample5_uv0510);
    _sample50510 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample6_uv0510);
    _sample60510 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample7_uv0510);
    _sample70510 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample8_uv0510);
    _sample80510 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample9_uv0510);
    _sample90510 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample10_uv0510);
    _sample100510 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample11_uv0510);
    _sample110510 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample12_uv0510);
    _sample120510 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample13_uv0510);
    _sample130510 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample14_uv0510);
    _sample140510 = _TMP36.xyz;
    _TMP36 = texture2D(_ORIG_LINEARIZED1._texture3, _sample15_uv0510);
    _dest_pixel0510 = _tex_uv_b*gl_TexCoord[5].xy;
    _sample0_offset0510 = _sample0_uv0510*gl_TexCoord[5].xy - _dest_pixel0510;
    _sample1_offset0510 = _sample1_uv0510*gl_TexCoord[5].xy - _dest_pixel0510;
    _sample2_offset0510 = _sample2_uv0510*gl_TexCoord[5].xy - _dest_pixel0510;
    _sample3_offset0510 = _sample3_uv0510*gl_TexCoord[5].xy - _dest_pixel0510;
    _sample4_offset0510 = _sample4_uv0510*gl_TexCoord[5].xy - _dest_pixel0510;
    _sample5_offset0510 = _sample5_uv0510*gl_TexCoord[5].xy - _dest_pixel0510;
    _sample6_offset0510 = _sample6_uv0510*gl_TexCoord[5].xy - _dest_pixel0510;
    _sample7_offset0510 = _sample7_uv0510*gl_TexCoord[5].xy - _dest_pixel0510;
    _sample8_offset0510 = _sample8_uv0510*gl_TexCoord[5].xy - _dest_pixel0510;
    _sample9_offset0510 = _sample9_uv0510*gl_TexCoord[5].xy - _dest_pixel0510;
    _sample10_offset0510 = _sample10_uv0510*gl_TexCoord[5].xy - _dest_pixel0510;
    _sample11_offset0510 = _sample11_uv0510*gl_TexCoord[5].xy - _dest_pixel0510;
    _sample12_offset0510 = _sample12_uv0510*gl_TexCoord[5].xy - _dest_pixel0510;
    _sample13_offset0510 = _sample13_uv0510*gl_TexCoord[5].xy - _dest_pixel0510;
    _sample14_offset0510 = _sample14_uv0510*gl_TexCoord[5].xy - _dest_pixel0510;
    _sample15_offset0510 = _sample15_uv0510*gl_TexCoord[5].xy - _dest_pixel0510;
    _TMP19 = dot(_sample0_offset0510, _sample0_offset0510);
    _x0614 = -_TMP19*_denom_inv0510;
    _TMP613 = pow(2.71828198E+00, _x0614);
    _TMP20 = dot(_sample1_offset0510, _sample1_offset0510);
    _x0620 = -_TMP20*_denom_inv0510;
    _TMP619 = pow(2.71828198E+00, _x0620);
    _TMP21 = dot(_sample2_offset0510, _sample2_offset0510);
    _x0626 = -_TMP21*_denom_inv0510;
    _TMP625 = pow(2.71828198E+00, _x0626);
    _TMP22 = dot(_sample3_offset0510, _sample3_offset0510);
    _x0632 = -_TMP22*_denom_inv0510;
    _TMP631 = pow(2.71828198E+00, _x0632);
    _TMP23 = dot(_sample4_offset0510, _sample4_offset0510);
    _x0638 = -_TMP23*_denom_inv0510;
    _TMP637 = pow(2.71828198E+00, _x0638);
    _TMP24 = dot(_sample5_offset0510, _sample5_offset0510);
    _x0644 = -_TMP24*_denom_inv0510;
    _TMP643 = pow(2.71828198E+00, _x0644);
    _TMP25 = dot(_sample6_offset0510, _sample6_offset0510);
    _x0650 = -_TMP25*_denom_inv0510;
    _TMP649 = pow(2.71828198E+00, _x0650);
    _TMP26 = dot(_sample7_offset0510, _sample7_offset0510);
    _x0656 = -_TMP26*_denom_inv0510;
    _TMP655 = pow(2.71828198E+00, _x0656);
    _TMP27 = dot(_sample8_offset0510, _sample8_offset0510);
    _x0662 = -_TMP27*_denom_inv0510;
    _TMP661 = pow(2.71828198E+00, _x0662);
    _TMP28 = dot(_sample9_offset0510, _sample9_offset0510);
    _x0668 = -_TMP28*_denom_inv0510;
    _TMP667 = pow(2.71828198E+00, _x0668);
    _TMP29 = dot(_sample10_offset0510, _sample10_offset0510);
    _x0674 = -_TMP29*_denom_inv0510;
    _TMP673 = pow(2.71828198E+00, _x0674);
    _TMP30 = dot(_sample11_offset0510, _sample11_offset0510);
    _x0680 = -_TMP30*_denom_inv0510;
    _TMP679 = pow(2.71828198E+00, _x0680);
    _TMP31 = dot(_sample12_offset0510, _sample12_offset0510);
    _x0686 = -_TMP31*_denom_inv0510;
    _TMP685 = pow(2.71828198E+00, _x0686);
    _TMP32 = dot(_sample13_offset0510, _sample13_offset0510);
    _x0692 = -_TMP32*_denom_inv0510;
    _TMP691 = pow(2.71828198E+00, _x0692);
    _TMP33 = dot(_sample14_offset0510, _sample14_offset0510);
    _x0698 = -_TMP33*_denom_inv0510;
    _TMP697 = pow(2.71828198E+00, _x0698);
    _TMP34 = dot(_sample15_offset0510, _sample15_offset0510);
    _x0704 = -_TMP34*_denom_inv0510;
    _TMP703 = pow(2.71828198E+00, _x0704);
    _weight_sum_inv0510 = 1.00000000E+00/(_TMP613 + _TMP619 + _TMP625 + _TMP631 + _TMP637 + _TMP643 + _TMP649 + _TMP655 + _TMP661 + _TMP667 + _TMP673 + _TMP679 + _TMP685 + _TMP691 + _TMP697 + _TMP703);
    _sum0510 = _TMP613*_sample00510 + _TMP619*_sample10510 + _TMP625*_sample20510 + _TMP631*_sample30510 + _TMP637*_sample40510 + _TMP643*_sample50510 + _TMP649*_sample60510 + _TMP655*_sample70510 + _TMP661*_sample80510 + _TMP667*_sample90510 + _TMP673*_sample100510 + _TMP679*_sample110510 + _TMP685*_sample120510 + _TMP691*_sample130510 + _TMP697*_sample140510 + _TMP703*_TMP36.xyz;
    _color_b = _sum0510*_weight_sum_inv0510;
    _color2 = vec3(_color_r.x, _color_g.y, _color_b.z);
    _color0708 = vec4(_color2.x, _color2.y, _color2.z, 1.00000000E+00);
    gl_FragColor = _color0708;
    return;
} // main end
