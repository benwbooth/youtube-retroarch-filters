// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-scanlines-horizontal-apply-mask-fake-bloom.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.MASK_RESIZE
//semantic main_fragment.mask_grille_texture_large
//semantic main_fragment.mask_slot_texture_large
//semantic main_fragment.mask_shadow_texture_large
//semantic main_fragment.VERTICAL_SCANLINES
//semantic main_fragment.BLOOM_APPROX
//semantic main_fragment.HALATION_BLUR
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
//var float2 MASK_RESIZE.tex_coord :  :  : 2 : 0
//var float2 MASK_RESIZE.video_size :  :  : 2 : 0
//var float2 MASK_RESIZE.texture_size :  : _MASK_RESIZE1._texture_size3 : 2 : 0
//var float2 MASK_RESIZE.output_size :  :  : 2 : 0
//var sampler2D MASK_RESIZE.texture :  : _MASK_RESIZE1._texture5 : 2 : 1
//var sampler2D mask_grille_texture_large :  : _mask_grille_texture_large1 : 3 : 1
//var sampler2D mask_slot_texture_large :  : _mask_slot_texture_large1 : 4 : 1
//var sampler2D mask_shadow_texture_large :  : _mask_shadow_texture_large1 : 5 : 1
//var float2 VERTICAL_SCANLINES.tex_coord :  :  : 6 : 0
//var float2 VERTICAL_SCANLINES.video_size :  :  : 6 : 0
//var float2 VERTICAL_SCANLINES.texture_size :  : _VERTICAL_SCANLINES1._texture_size3 : 6 : 1
//var float2 VERTICAL_SCANLINES.output_size :  :  : 6 : 0
//var sampler2D VERTICAL_SCANLINES.texture :  : _VERTICAL_SCANLINES1._texture5 : 6 : 1
//var float2 BLOOM_APPROX.tex_coord :  :  : 7 : 0
//var float2 BLOOM_APPROX.video_size :  :  : 7 : 0
//var float2 BLOOM_APPROX.texture_size :  : _BLOOM_APPROX1._texture_size3 : 7 : 0
//var float2 BLOOM_APPROX.output_size :  :  : 7 : 0
//var sampler2D BLOOM_APPROX.texture :  : _BLOOM_APPROX1._texture5 : 7 : 1
//var float2 HALATION_BLUR.tex_coord :  :  : 8 : 0
//var float2 HALATION_BLUR.video_size :  :  : 8 : 0
//var float2 HALATION_BLUR.texture_size :  : _HALATION_BLUR1._texture_size3 : 8 : 0
//var float2 HALATION_BLUR.output_size :  :  : 8 : 0
//var sampler2D HALATION_BLUR.texture :  : _HALATION_BLUR1._texture5 : 8 : 1
//var float halation_weight :  : _halation_weight : -1 : 1
//var float diffusion_weight :  : _diffusion_weight : -1 : 1
//var float bloom_underestimate_levels :  : _bloom_underestimate_levels : -1 : 1
//var float bloom_excess :  : _bloom_excess : -1 : 1
//var float beam_horiz_sigma :  : _beam_horiz_sigma : -1 : 1
//var float beam_horiz_filter :  : _beam_horiz_filter : -1 : 1
//var float beam_horiz_linear_rgb_weight :  : _beam_horiz_linear_rgb_weight : -1 : 1
//var float convergence_offset_x_r :  : _convergence_offset_x_r : -1 : 1
//var float convergence_offset_x_g :  : _convergence_offset_x_g : -1 : 1
//var float convergence_offset_x_b :  : _convergence_offset_x_b : -1 : 1
//var float mask_type :  : _mask_type : -1 : 1
//var float mask_sample_mode_desired :  : _mask_sample_mode_desired : -1 : 1
//var float2 VAR.video_uv : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VAR.scanline_tex_uv : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float2 VAR.blur3x3_tex_uv : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float2 VAR.halation_tex_uv : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float2 VAR.scanline_texture_size_inv : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VAR.mask_tile_start_uv_and_size : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float2 VAR.mask_tiles_per_screen : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct orig {
    vec2 _tex_coord;
    vec2 _video_size1;
    vec2 _texture_size3;
    vec2 _output_size1;
    sampler2D _texture5;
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
    vec2 _video_uv;
    vec2 _scanline_tex_uv;
    vec2 _blur3x3_tex_uv;
    vec2 _halation_tex_uv;
    vec2 _scanline_texture_size_inv;
    vec4 _mask_tile_start_uv_and_size1;
    vec2 _mask_tiles_per_screen;
};

vec3 _TMP17;
vec3 _TMP9;
vec4 _TMP14;
float _TMP15;
float _TMP16;
float _TMP7;
vec4 _TMP6;
vec2 _TMP13;
vec3 _TMP38;
vec3 _TMP37;
vec3 _TMP36;
vec3 _TMP35;
float _TMP42;
float _TMP41;
float _TMP40;
vec4 _TMP30;
vec4 _TMP29;
vec4 _TMP28;
vec4 _TMP27;
float _TMP22;
vec4 _TMP21;
vec4 _TMP20;
float _TMP26;
float _TMP25;
float _TMP24;
float _TMP23;
vec4 _TMP19;
float _TMP34;
float _TMP33;
float _TMP32;
float _TMP31;
vec2 _TMP18;
uniform orig _MASK_RESIZE1;
uniform sampler2D _mask_grille_texture_large1;
uniform sampler2D _mask_slot_texture_large1;
uniform sampler2D _mask_shadow_texture_large1;
uniform orig _VERTICAL_SCANLINES1;
uniform orig _BLOOM_APPROX1;
uniform orig _HALATION_BLUR1;
vec3 _convergence_offsets_rgb10112;
vec3 _offset_u_rgb10112;
vec2 _scanline_uv_r10112;
vec2 _scanline_uv_g10112;
vec2 _scanline_uv_b10112;
vec2 _curr_texel0116;
vec2 _prev_texel0116;
vec2 _prev_texel_hor0116;
vec2 _prev_texel_hor_uv0116;
float _prev_dist0116;
vec4 _sample_dists0116;
float _w210116;
vec4 _weights0116;
float _inner_denom_inv10116;
vec4 _final_weights0116;
vec2 _uv_step_x0116;
vec2 _x0118;
vec4 _TMP119;
vec4 _x0120;
vec4 _a0132;
vec4 _TMP133;
vec4 _x0148;
vec3 _color00160;
vec3 _color30160;
vec2 _c0164;
vec2 _c0166;
vec2 _c0168;
vec3 _TMP169;
vec3 _r0176;
vec3 _TMP177;
vec3 _r0216;
vec3 _TMP217;
vec2 _curr_texel0224;
vec2 _prev_texel0224;
vec2 _prev_texel_hor0224;
vec2 _prev_texel_hor_uv0224;
float _prev_dist0224;
vec4 _sample_dists0224;
float _w210224;
vec4 _weights0224;
float _inner_denom_inv10224;
vec4 _final_weights0224;
vec2 _uv_step_x0224;
vec2 _x0226;
vec4 _TMP227;
vec4 _x0228;
vec4 _a0240;
vec4 _TMP241;
vec4 _x0256;
vec3 _color00268;
vec3 _color30268;
vec2 _c0272;
vec2 _c0274;
vec2 _c0276;
vec3 _TMP277;
vec3 _r0284;
vec3 _TMP285;
vec3 _r0324;
vec3 _TMP325;
vec2 _curr_texel0332;
vec2 _prev_texel0332;
vec2 _prev_texel_hor0332;
vec2 _prev_texel_hor_uv0332;
float _prev_dist0332;
vec4 _sample_dists0332;
float _w210332;
vec4 _weights0332;
float _inner_denom_inv10332;
vec4 _final_weights0332;
vec2 _uv_step_x0332;
vec2 _x0334;
vec4 _TMP335;
vec4 _x0336;
vec4 _a0348;
vec4 _TMP349;
vec4 _x0364;
vec3 _color00376;
vec3 _color30376;
vec2 _c0380;
vec2 _c0382;
vec2 _c0384;
vec3 _TMP385;
vec3 _r0392;
vec3 _TMP393;
vec3 _r0432;
vec3 _TMP433;
vec2 _TMP439;
vec2 _tile_uv10440;
vec2 _mask_tex_uv10440;
vec2 _x0444;
vec3 _TMP493;
vec3 _TMP499;
vec4 _color0510;
uniform float _halation_weight;
uniform float _diffusion_weight;
uniform float _bloom_underestimate_levels;
uniform float _bloom_excess;
uniform float _beam_horiz_sigma;
uniform float _beam_horiz_filter;
uniform float _beam_horiz_linear_rgb_weight;
uniform float _convergence_offset_x_r;
uniform float _convergence_offset_x_g;
uniform float _convergence_offset_x_b;
uniform float _mask_type;
uniform float _mask_sample_mode_desired;

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _scanline_color_dim;
    vec2 _tile_uv_wrap1;
    vec3 _phosphor_mask_sample;
    bool _sample_orig_luts;
    vec3 _electron_intensity_dim;
    vec3 _phosphor_emission_dim;
    vec3 _phosphor_emission;
    vec3 _electron_intensity;
    vec3 _phosphor_blur_approx;
    vec3 _phosphor_blur_underestimate;
    vec3 _area_max_underestimate;
    vec3 _blend_ratio_temp;
    vec3 _blend_ratio;
    vec3 _phosphor_emission_unclipped;
    vec3 _pixel_color;

    _convergence_offsets_rgb10112 = vec3(_convergence_offset_x_r, _convergence_offset_x_g, _convergence_offset_x_b);
    _offset_u_rgb10112 = _convergence_offsets_rgb10112*gl_TexCoord[4].xxx;
    _scanline_uv_r10112 = gl_TexCoord[1].xy - vec2(_offset_u_rgb10112.x, 0.00000000E+00);
    _scanline_uv_g10112 = gl_TexCoord[1].xy - vec2(_offset_u_rgb10112.y, 0.00000000E+00);
    _scanline_uv_b10112 = gl_TexCoord[1].xy - vec2(_offset_u_rgb10112.z, 0.00000000E+00);
    _curr_texel0116 = _scanline_uv_r10112*_VERTICAL_SCANLINES1._texture_size3;
    _x0118 = _curr_texel0116 - vec2( 4.99500006E-01, 4.99500006E-01);
    _TMP18 = floor(_x0118);
    _prev_texel0116 = _TMP18 + vec2( 5.00000000E-01, 5.00000000E-01);
    _prev_texel_hor0116 = vec2(_prev_texel0116.x, _curr_texel0116.y);
    _prev_texel_hor_uv0116 = _prev_texel_hor0116*gl_TexCoord[4].xy;
    _prev_dist0116 = _curr_texel0116.x - _prev_texel_hor0116.x;
    _sample_dists0116 = vec4(1.00000000E+00 + _prev_dist0116, _prev_dist0116, 1.00000000E+00 - _prev_dist0116, 2.00000000E+00 - _prev_dist0116);
    if (_beam_horiz_filter < 5.00000000E-01) { // if begin
        _w210116 = _sample_dists0116.y*_sample_dists0116.y*_sample_dists0116.y*(_sample_dists0116.y*(_sample_dists0116.y*6.00000000E+00 - 1.50000000E+01) + 1.00000000E+01);
        _weights0116 = vec4(0.00000000E+00, 1.00000000E+00 - _w210116, _w210116, 0.00000000E+00);
    } else {
        if (_beam_horiz_filter < 1.50000000E+00) { // if begin
            _inner_denom_inv10116 = 1.00000000E+00/(2.00000000E+00*_beam_horiz_sigma*_beam_horiz_sigma);
            _x0120 = -(_sample_dists0116*_sample_dists0116)*_inner_denom_inv10116;
            _TMP31 = pow(2.71828198E+00, _x0120.x);
            _TMP32 = pow(2.71828198E+00, _x0120.y);
            _TMP33 = pow(2.71828198E+00, _x0120.z);
            _TMP34 = pow(2.71828198E+00, _x0120.w);
            _TMP119 = vec4(_TMP31, _TMP32, _TMP33, _TMP34);
            _weights0116 = _TMP119;
        } else {
            _a0132 = _sample_dists0116*3.14159274E+00;
            _TMP19 = abs(_a0132);
            _TMP133 = max(_TMP19, vec4( 1.52587891E-05, 1.52587891E-05, 1.52587891E-05, 1.52587891E-05));
            _TMP23 = sin(_TMP133.x);
            _TMP24 = sin(_TMP133.y);
            _TMP25 = sin(_TMP133.z);
            _TMP26 = sin(_TMP133.w);
            _TMP20 = vec4(_TMP23, _TMP24, _TMP25, _TMP26);
            _x0148 = _TMP133*5.00000000E-01;
            _TMP23 = sin(_x0148.x);
            _TMP24 = sin(_x0148.y);
            _TMP25 = sin(_x0148.z);
            _TMP26 = sin(_x0148.w);
            _TMP21 = vec4(_TMP23, _TMP24, _TMP25, _TMP26);
            _weights0116 = ((2.00000000E+00*_TMP20)*_TMP21)/(_TMP133*_TMP133);
        } // end if
    } // end if
    _TMP22 = dot(_weights0116, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _final_weights0116 = _weights0116/_TMP22;
    _uv_step_x0116 = vec2(gl_TexCoord[4].x, 0.00000000E+00);
    _TMP27 = texture2D(_VERTICAL_SCANLINES1._texture5, _prev_texel_hor_uv0116);
    _c0164 = _prev_texel_hor_uv0116 + _uv_step_x0116;
    _TMP28 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0164);
    _color00160 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _color30160 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    if (_beam_horiz_filter > 5.00000000E-01) { // if begin
        _c0166 = _prev_texel_hor_uv0116 - _uv_step_x0116;
        _TMP29 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0166);
        _color00160 = _TMP29.xyz;
        _c0168 = _prev_texel_hor_uv0116 + 2.00000000E+00*_uv_step_x0116;
        _TMP30 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0168);
        _color30160 = _TMP30.xyz;
    } // end if
    _r0176 = _final_weights0116.x*_color00160;
    _r0176 = _r0176 + _final_weights0116.y*_TMP27.xyz;
    _r0176 = _r0176 + _final_weights0116.z*_TMP28.xyz;
    _r0176 = _r0176 + _final_weights0116.w*_color30160;
    _TMP177 = max(_r0176, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP40 = pow(_color00160.x, 4.54545438E-01);
    _TMP41 = pow(_color00160.y, 4.54545438E-01);
    _TMP42 = pow(_color00160.z, 4.54545438E-01);
    _TMP35 = vec3(_TMP40, _TMP41, _TMP42);
    _TMP40 = pow(_TMP27.x, 4.54545438E-01);
    _TMP41 = pow(_TMP27.y, 4.54545438E-01);
    _TMP42 = pow(_TMP27.z, 4.54545438E-01);
    _TMP36 = vec3(_TMP40, _TMP41, _TMP42);
    _TMP40 = pow(_TMP28.x, 4.54545438E-01);
    _TMP41 = pow(_TMP28.y, 4.54545438E-01);
    _TMP42 = pow(_TMP28.z, 4.54545438E-01);
    _TMP37 = vec3(_TMP40, _TMP41, _TMP42);
    _TMP40 = pow(_color30160.x, 4.54545438E-01);
    _TMP41 = pow(_color30160.y, 4.54545438E-01);
    _TMP42 = pow(_color30160.z, 4.54545438E-01);
    _TMP38 = vec3(_TMP40, _TMP41, _TMP42);
    _r0216 = _final_weights0116.x*_TMP35;
    _r0216 = _r0216 + _final_weights0116.y*_TMP36;
    _r0216 = _r0216 + _final_weights0116.z*_TMP37;
    _r0216 = _r0216 + _final_weights0116.w*_TMP38;
    _TMP217 = max(_r0216, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP169 = _TMP217 + _beam_horiz_linear_rgb_weight*(_TMP177 - _TMP217);
    _curr_texel0224 = _scanline_uv_g10112*_VERTICAL_SCANLINES1._texture_size3;
    _x0226 = _curr_texel0224 - vec2( 4.99500006E-01, 4.99500006E-01);
    _TMP18 = floor(_x0226);
    _prev_texel0224 = _TMP18 + vec2( 5.00000000E-01, 5.00000000E-01);
    _prev_texel_hor0224 = vec2(_prev_texel0224.x, _curr_texel0224.y);
    _prev_texel_hor_uv0224 = _prev_texel_hor0224*gl_TexCoord[4].xy;
    _prev_dist0224 = _curr_texel0224.x - _prev_texel_hor0224.x;
    _sample_dists0224 = vec4(1.00000000E+00 + _prev_dist0224, _prev_dist0224, 1.00000000E+00 - _prev_dist0224, 2.00000000E+00 - _prev_dist0224);
    if (_beam_horiz_filter < 5.00000000E-01) { // if begin
        _w210224 = _sample_dists0224.y*_sample_dists0224.y*_sample_dists0224.y*(_sample_dists0224.y*(_sample_dists0224.y*6.00000000E+00 - 1.50000000E+01) + 1.00000000E+01);
        _weights0224 = vec4(0.00000000E+00, 1.00000000E+00 - _w210224, _w210224, 0.00000000E+00);
    } else {
        if (_beam_horiz_filter < 1.50000000E+00) { // if begin
            _inner_denom_inv10224 = 1.00000000E+00/(2.00000000E+00*_beam_horiz_sigma*_beam_horiz_sigma);
            _x0228 = -(_sample_dists0224*_sample_dists0224)*_inner_denom_inv10224;
            _TMP31 = pow(2.71828198E+00, _x0228.x);
            _TMP32 = pow(2.71828198E+00, _x0228.y);
            _TMP33 = pow(2.71828198E+00, _x0228.z);
            _TMP34 = pow(2.71828198E+00, _x0228.w);
            _TMP227 = vec4(_TMP31, _TMP32, _TMP33, _TMP34);
            _weights0224 = _TMP227;
        } else {
            _a0240 = _sample_dists0224*3.14159274E+00;
            _TMP19 = abs(_a0240);
            _TMP241 = max(_TMP19, vec4( 1.52587891E-05, 1.52587891E-05, 1.52587891E-05, 1.52587891E-05));
            _TMP23 = sin(_TMP241.x);
            _TMP24 = sin(_TMP241.y);
            _TMP25 = sin(_TMP241.z);
            _TMP26 = sin(_TMP241.w);
            _TMP20 = vec4(_TMP23, _TMP24, _TMP25, _TMP26);
            _x0256 = _TMP241*5.00000000E-01;
            _TMP23 = sin(_x0256.x);
            _TMP24 = sin(_x0256.y);
            _TMP25 = sin(_x0256.z);
            _TMP26 = sin(_x0256.w);
            _TMP21 = vec4(_TMP23, _TMP24, _TMP25, _TMP26);
            _weights0224 = ((2.00000000E+00*_TMP20)*_TMP21)/(_TMP241*_TMP241);
        } // end if
    } // end if
    _TMP22 = dot(_weights0224, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _final_weights0224 = _weights0224/_TMP22;
    _uv_step_x0224 = vec2(gl_TexCoord[4].x, 0.00000000E+00);
    _TMP27 = texture2D(_VERTICAL_SCANLINES1._texture5, _prev_texel_hor_uv0224);
    _c0272 = _prev_texel_hor_uv0224 + _uv_step_x0224;
    _TMP28 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0272);
    _color00268 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _color30268 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    if (_beam_horiz_filter > 5.00000000E-01) { // if begin
        _c0274 = _prev_texel_hor_uv0224 - _uv_step_x0224;
        _TMP29 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0274);
        _color00268 = _TMP29.xyz;
        _c0276 = _prev_texel_hor_uv0224 + 2.00000000E+00*_uv_step_x0224;
        _TMP30 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0276);
        _color30268 = _TMP30.xyz;
    } // end if
    _r0284 = _final_weights0224.x*_color00268;
    _r0284 = _r0284 + _final_weights0224.y*_TMP27.xyz;
    _r0284 = _r0284 + _final_weights0224.z*_TMP28.xyz;
    _r0284 = _r0284 + _final_weights0224.w*_color30268;
    _TMP285 = max(_r0284, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP40 = pow(_color00268.x, 4.54545438E-01);
    _TMP41 = pow(_color00268.y, 4.54545438E-01);
    _TMP42 = pow(_color00268.z, 4.54545438E-01);
    _TMP35 = vec3(_TMP40, _TMP41, _TMP42);
    _TMP40 = pow(_TMP27.x, 4.54545438E-01);
    _TMP41 = pow(_TMP27.y, 4.54545438E-01);
    _TMP42 = pow(_TMP27.z, 4.54545438E-01);
    _TMP36 = vec3(_TMP40, _TMP41, _TMP42);
    _TMP40 = pow(_TMP28.x, 4.54545438E-01);
    _TMP41 = pow(_TMP28.y, 4.54545438E-01);
    _TMP42 = pow(_TMP28.z, 4.54545438E-01);
    _TMP37 = vec3(_TMP40, _TMP41, _TMP42);
    _TMP40 = pow(_color30268.x, 4.54545438E-01);
    _TMP41 = pow(_color30268.y, 4.54545438E-01);
    _TMP42 = pow(_color30268.z, 4.54545438E-01);
    _TMP38 = vec3(_TMP40, _TMP41, _TMP42);
    _r0324 = _final_weights0224.x*_TMP35;
    _r0324 = _r0324 + _final_weights0224.y*_TMP36;
    _r0324 = _r0324 + _final_weights0224.z*_TMP37;
    _r0324 = _r0324 + _final_weights0224.w*_TMP38;
    _TMP325 = max(_r0324, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP277 = _TMP325 + _beam_horiz_linear_rgb_weight*(_TMP285 - _TMP325);
    _curr_texel0332 = _scanline_uv_b10112*_VERTICAL_SCANLINES1._texture_size3;
    _x0334 = _curr_texel0332 - vec2( 4.99500006E-01, 4.99500006E-01);
    _TMP18 = floor(_x0334);
    _prev_texel0332 = _TMP18 + vec2( 5.00000000E-01, 5.00000000E-01);
    _prev_texel_hor0332 = vec2(_prev_texel0332.x, _curr_texel0332.y);
    _prev_texel_hor_uv0332 = _prev_texel_hor0332*gl_TexCoord[4].xy;
    _prev_dist0332 = _curr_texel0332.x - _prev_texel_hor0332.x;
    _sample_dists0332 = vec4(1.00000000E+00 + _prev_dist0332, _prev_dist0332, 1.00000000E+00 - _prev_dist0332, 2.00000000E+00 - _prev_dist0332);
    if (_beam_horiz_filter < 5.00000000E-01) { // if begin
        _w210332 = _sample_dists0332.y*_sample_dists0332.y*_sample_dists0332.y*(_sample_dists0332.y*(_sample_dists0332.y*6.00000000E+00 - 1.50000000E+01) + 1.00000000E+01);
        _weights0332 = vec4(0.00000000E+00, 1.00000000E+00 - _w210332, _w210332, 0.00000000E+00);
    } else {
        if (_beam_horiz_filter < 1.50000000E+00) { // if begin
            _inner_denom_inv10332 = 1.00000000E+00/(2.00000000E+00*_beam_horiz_sigma*_beam_horiz_sigma);
            _x0336 = -(_sample_dists0332*_sample_dists0332)*_inner_denom_inv10332;
            _TMP31 = pow(2.71828198E+00, _x0336.x);
            _TMP32 = pow(2.71828198E+00, _x0336.y);
            _TMP33 = pow(2.71828198E+00, _x0336.z);
            _TMP34 = pow(2.71828198E+00, _x0336.w);
            _TMP335 = vec4(_TMP31, _TMP32, _TMP33, _TMP34);
            _weights0332 = _TMP335;
        } else {
            _a0348 = _sample_dists0332*3.14159274E+00;
            _TMP19 = abs(_a0348);
            _TMP349 = max(_TMP19, vec4( 1.52587891E-05, 1.52587891E-05, 1.52587891E-05, 1.52587891E-05));
            _TMP23 = sin(_TMP349.x);
            _TMP24 = sin(_TMP349.y);
            _TMP25 = sin(_TMP349.z);
            _TMP26 = sin(_TMP349.w);
            _TMP20 = vec4(_TMP23, _TMP24, _TMP25, _TMP26);
            _x0364 = _TMP349*5.00000000E-01;
            _TMP23 = sin(_x0364.x);
            _TMP24 = sin(_x0364.y);
            _TMP25 = sin(_x0364.z);
            _TMP26 = sin(_x0364.w);
            _TMP21 = vec4(_TMP23, _TMP24, _TMP25, _TMP26);
            _weights0332 = ((2.00000000E+00*_TMP20)*_TMP21)/(_TMP349*_TMP349);
        } // end if
    } // end if
    _TMP22 = dot(_weights0332, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _final_weights0332 = _weights0332/_TMP22;
    _uv_step_x0332 = vec2(gl_TexCoord[4].x, 0.00000000E+00);
    _TMP27 = texture2D(_VERTICAL_SCANLINES1._texture5, _prev_texel_hor_uv0332);
    _c0380 = _prev_texel_hor_uv0332 + _uv_step_x0332;
    _TMP28 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0380);
    _color00376 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _color30376 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    if (_beam_horiz_filter > 5.00000000E-01) { // if begin
        _c0382 = _prev_texel_hor_uv0332 - _uv_step_x0332;
        _TMP29 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0382);
        _color00376 = _TMP29.xyz;
        _c0384 = _prev_texel_hor_uv0332 + 2.00000000E+00*_uv_step_x0332;
        _TMP30 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0384);
        _color30376 = _TMP30.xyz;
    } // end if
    _r0392 = _final_weights0332.x*_color00376;
    _r0392 = _r0392 + _final_weights0332.y*_TMP27.xyz;
    _r0392 = _r0392 + _final_weights0332.z*_TMP28.xyz;
    _r0392 = _r0392 + _final_weights0332.w*_color30376;
    _TMP393 = max(_r0392, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP40 = pow(_color00376.x, 4.54545438E-01);
    _TMP41 = pow(_color00376.y, 4.54545438E-01);
    _TMP42 = pow(_color00376.z, 4.54545438E-01);
    _TMP35 = vec3(_TMP40, _TMP41, _TMP42);
    _TMP40 = pow(_TMP27.x, 4.54545438E-01);
    _TMP41 = pow(_TMP27.y, 4.54545438E-01);
    _TMP42 = pow(_TMP27.z, 4.54545438E-01);
    _TMP36 = vec3(_TMP40, _TMP41, _TMP42);
    _TMP40 = pow(_TMP28.x, 4.54545438E-01);
    _TMP41 = pow(_TMP28.y, 4.54545438E-01);
    _TMP42 = pow(_TMP28.z, 4.54545438E-01);
    _TMP37 = vec3(_TMP40, _TMP41, _TMP42);
    _TMP40 = pow(_color30376.x, 4.54545438E-01);
    _TMP41 = pow(_color30376.y, 4.54545438E-01);
    _TMP42 = pow(_color30376.z, 4.54545438E-01);
    _TMP38 = vec3(_TMP40, _TMP41, _TMP42);
    _r0432 = _final_weights0332.x*_TMP35;
    _r0432 = _r0432 + _final_weights0332.y*_TMP36;
    _r0432 = _r0432 + _final_weights0332.z*_TMP37;
    _r0432 = _r0432 + _final_weights0332.w*_TMP38;
    _TMP433 = max(_r0432, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP385 = _TMP433 + _beam_horiz_linear_rgb_weight*(_TMP393 - _TMP433);
    _scanline_color_dim = vec3(_TMP169.x, _TMP277.y, _TMP385.z);
    _tile_uv_wrap1 = gl_TexCoord[0].xy*gl_TexCoord[6].xy;
    if (_mask_sample_mode_desired < 5.00000000E-01) { // if begin
        _x0444 = _tile_uv_wrap1*5.00000000E-01;
        _TMP13 = fract(_x0444);
        _tile_uv10440 = _TMP13*2.00000000E+00;
        _mask_tex_uv10440 = gl_TexCoord[5].xy + _tile_uv10440*gl_TexCoord[5].zw;
        _TMP439 = _mask_tex_uv10440;
    } else {
        _TMP439 = _tile_uv_wrap1;
    } // end if
    _sample_orig_luts = _mask_sample_mode_desired > 5.00000000E-01;
    if (_sample_orig_luts) { // if begin
        if (_mask_type < 5.00000000E-01) { // if begin
            _TMP14 = texture2D(_mask_grille_texture_large1, _TMP439);
            _phosphor_mask_sample = _TMP14.xyz;
        } else {
            if (_mask_type < 1.50000000E+00) { // if begin
                _TMP14 = texture2D(_mask_slot_texture_large1, _TMP439);
                _phosphor_mask_sample = _TMP14.xyz;
            } else {
                _TMP14 = texture2D(_mask_shadow_texture_large1, _TMP439);
                _phosphor_mask_sample = _TMP14.xyz;
            } // end if
        } // end if
    } else {
        _TMP14 = texture2D(_MASK_RESIZE1._texture5, _TMP439);
        _phosphor_mask_sample = _TMP14.xyz;
    } // end if
    _TMP14 = texture2D(_HALATION_BLUR1._texture5, gl_TexCoord[3].xy);
    _TMP6 = _TMP14;
    _TMP7 = dot(_TMP14.xyz, vec3( 1.66666672E-01, 1.66666672E-01, 1.66666672E-01));
    _electron_intensity_dim = _scanline_color_dim + _halation_weight*(vec3(_TMP7, _TMP7, _TMP7) - _scanline_color_dim);
    _phosphor_emission_dim = _electron_intensity_dim*_phosphor_mask_sample;
    if (_mask_type < 5.00000000E-01) { // if begin
        _TMP15 = 4.81132078E+00;
    } else {
        if (_mask_type < 1.50000000E+00) { // if begin
            _TMP16 = 5.54347801E+00;
        } else {
            _TMP16 = 6.21951199E+00;
        } // end if
        _TMP15 = _TMP16;
    } // end if
    _phosphor_emission = _phosphor_emission_dim*2.00000000E+00*_TMP15;
    _electron_intensity = _electron_intensity_dim*2.00000000E+00;
    _TMP14 = texture2D(_BLOOM_APPROX1._texture5, gl_TexCoord[2].xy);
    _TMP9 = _TMP14.xyz + 1.00000001E-01*(_electron_intensity - _TMP14.xyz);
    _phosphor_blur_approx = _TMP9*1.04999995E+00;
    _phosphor_blur_underestimate = _phosphor_blur_approx*_bloom_underestimate_levels;
    _area_max_underestimate = _phosphor_blur_underestimate*_TMP15;
    _blend_ratio_temp = (_area_max_underestimate - vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00))/(_area_max_underestimate - _phosphor_blur_underestimate);
    _TMP17 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _blend_ratio_temp);
    _TMP493 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP17);
    _TMP499 = max(_TMP493, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _blend_ratio = _TMP499 + _bloom_excess*(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) - _TMP499);
    _phosphor_emission_unclipped = _phosphor_emission + _blend_ratio*(_phosphor_blur_approx - _phosphor_emission);
    _pixel_color = _phosphor_emission_unclipped + _diffusion_weight*(_TMP6.xyz - _phosphor_emission_unclipped);
    _color0510 = vec4(_pixel_color.x, _pixel_color.y, _pixel_color.z, 1.00000000E+00);
    gl_FragColor = _color0510;
    return;
} // main end
