// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-scanlines-horizontal-apply-mask.cg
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
//var float2 HALATION_BLUR.tex_coord :  :  : 8 : 0
//var float2 HALATION_BLUR.video_size :  :  : 8 : 0
//var float2 HALATION_BLUR.texture_size :  : _HALATION_BLUR1._texture_size3 : 8 : 0
//var float2 HALATION_BLUR.output_size :  :  : 8 : 0
//var sampler2D HALATION_BLUR.texture :  : _HALATION_BLUR1._texture5 : 8 : 1
//var float halation_weight :  : _halation_weight : -1 : 1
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
//var float2 VAR.blur3x3_tex_uv : $vin.TEXCOORD2 :  : 0 : 0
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

float _TMP7;
vec4 _TMP11;
vec2 _TMP10;
vec3 _TMP32;
vec3 _TMP31;
vec3 _TMP30;
vec3 _TMP29;
float _TMP36;
float _TMP35;
float _TMP34;
vec4 _TMP24;
vec4 _TMP23;
vec4 _TMP22;
vec4 _TMP21;
float _TMP16;
vec4 _TMP15;
vec4 _TMP14;
float _TMP20;
float _TMP19;
float _TMP18;
float _TMP17;
vec4 _TMP13;
float _TMP28;
float _TMP27;
float _TMP26;
float _TMP25;
vec2 _TMP12;
uniform orig _MASK_RESIZE1;
uniform sampler2D _mask_grille_texture_large1;
uniform sampler2D _mask_slot_texture_large1;
uniform sampler2D _mask_shadow_texture_large1;
uniform orig _VERTICAL_SCANLINES1;
uniform orig _HALATION_BLUR1;
vec3 _convergence_offsets_rgb10106;
vec3 _offset_u_rgb10106;
vec2 _scanline_uv_r10106;
vec2 _scanline_uv_g10106;
vec2 _scanline_uv_b10106;
vec2 _curr_texel0110;
vec2 _prev_texel0110;
vec2 _prev_texel_hor0110;
vec2 _prev_texel_hor_uv0110;
float _prev_dist0110;
vec4 _sample_dists0110;
float _w210110;
vec4 _weights0110;
float _inner_denom_inv10110;
vec4 _final_weights0110;
vec2 _uv_step_x0110;
vec2 _x0112;
vec4 _TMP113;
vec4 _x0114;
vec4 _a0126;
vec4 _TMP127;
vec4 _x0142;
vec3 _color00154;
vec3 _color30154;
vec2 _c0158;
vec2 _c0160;
vec2 _c0162;
vec3 _TMP163;
vec3 _r0170;
vec3 _TMP171;
vec3 _r0210;
vec3 _TMP211;
vec2 _curr_texel0218;
vec2 _prev_texel0218;
vec2 _prev_texel_hor0218;
vec2 _prev_texel_hor_uv0218;
float _prev_dist0218;
vec4 _sample_dists0218;
float _w210218;
vec4 _weights0218;
float _inner_denom_inv10218;
vec4 _final_weights0218;
vec2 _uv_step_x0218;
vec2 _x0220;
vec4 _TMP221;
vec4 _x0222;
vec4 _a0234;
vec4 _TMP235;
vec4 _x0250;
vec3 _color00262;
vec3 _color30262;
vec2 _c0266;
vec2 _c0268;
vec2 _c0270;
vec3 _TMP271;
vec3 _r0278;
vec3 _TMP279;
vec3 _r0318;
vec3 _TMP319;
vec2 _curr_texel0326;
vec2 _prev_texel0326;
vec2 _prev_texel_hor0326;
vec2 _prev_texel_hor_uv0326;
float _prev_dist0326;
vec4 _sample_dists0326;
float _w210326;
vec4 _weights0326;
float _inner_denom_inv10326;
vec4 _final_weights0326;
vec2 _uv_step_x0326;
vec2 _x0328;
vec4 _TMP329;
vec4 _x0330;
vec4 _a0342;
vec4 _TMP343;
vec4 _x0358;
vec3 _color00370;
vec3 _color30370;
vec2 _c0374;
vec2 _c0376;
vec2 _c0378;
vec3 _TMP379;
vec3 _r0386;
vec3 _TMP387;
vec3 _r0426;
vec3 _TMP427;
vec2 _TMP433;
vec2 _tile_uv10434;
vec2 _mask_tex_uv10434;
vec2 _x0438;
vec4 _color0478;
uniform float _halation_weight;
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

    _convergence_offsets_rgb10106 = vec3(_convergence_offset_x_r, _convergence_offset_x_g, _convergence_offset_x_b);
    _offset_u_rgb10106 = _convergence_offsets_rgb10106*gl_TexCoord[4].xxx;
    _scanline_uv_r10106 = gl_TexCoord[1].xy - vec2(_offset_u_rgb10106.x, 0.00000000E+00);
    _scanline_uv_g10106 = gl_TexCoord[1].xy - vec2(_offset_u_rgb10106.y, 0.00000000E+00);
    _scanline_uv_b10106 = gl_TexCoord[1].xy - vec2(_offset_u_rgb10106.z, 0.00000000E+00);
    _curr_texel0110 = _scanline_uv_r10106*_VERTICAL_SCANLINES1._texture_size3;
    _x0112 = _curr_texel0110 - vec2( 4.99500006E-01, 4.99500006E-01);
    _TMP12 = floor(_x0112);
    _prev_texel0110 = _TMP12 + vec2( 5.00000000E-01, 5.00000000E-01);
    _prev_texel_hor0110 = vec2(_prev_texel0110.x, _curr_texel0110.y);
    _prev_texel_hor_uv0110 = _prev_texel_hor0110*gl_TexCoord[4].xy;
    _prev_dist0110 = _curr_texel0110.x - _prev_texel_hor0110.x;
    _sample_dists0110 = vec4(1.00000000E+00 + _prev_dist0110, _prev_dist0110, 1.00000000E+00 - _prev_dist0110, 2.00000000E+00 - _prev_dist0110);
    if (_beam_horiz_filter < 5.00000000E-01) { // if begin
        _w210110 = _sample_dists0110.y*_sample_dists0110.y*_sample_dists0110.y*(_sample_dists0110.y*(_sample_dists0110.y*6.00000000E+00 - 1.50000000E+01) + 1.00000000E+01);
        _weights0110 = vec4(0.00000000E+00, 1.00000000E+00 - _w210110, _w210110, 0.00000000E+00);
    } else {
        if (_beam_horiz_filter < 1.50000000E+00) { // if begin
            _inner_denom_inv10110 = 1.00000000E+00/(2.00000000E+00*_beam_horiz_sigma*_beam_horiz_sigma);
            _x0114 = -(_sample_dists0110*_sample_dists0110)*_inner_denom_inv10110;
            _TMP25 = pow(2.71828198E+00, _x0114.x);
            _TMP26 = pow(2.71828198E+00, _x0114.y);
            _TMP27 = pow(2.71828198E+00, _x0114.z);
            _TMP28 = pow(2.71828198E+00, _x0114.w);
            _TMP113 = vec4(_TMP25, _TMP26, _TMP27, _TMP28);
            _weights0110 = _TMP113;
        } else {
            _a0126 = _sample_dists0110*3.14159274E+00;
            _TMP13 = abs(_a0126);
            _TMP127 = max(_TMP13, vec4( 1.52587891E-05, 1.52587891E-05, 1.52587891E-05, 1.52587891E-05));
            _TMP17 = sin(_TMP127.x);
            _TMP18 = sin(_TMP127.y);
            _TMP19 = sin(_TMP127.z);
            _TMP20 = sin(_TMP127.w);
            _TMP14 = vec4(_TMP17, _TMP18, _TMP19, _TMP20);
            _x0142 = _TMP127*5.00000000E-01;
            _TMP17 = sin(_x0142.x);
            _TMP18 = sin(_x0142.y);
            _TMP19 = sin(_x0142.z);
            _TMP20 = sin(_x0142.w);
            _TMP15 = vec4(_TMP17, _TMP18, _TMP19, _TMP20);
            _weights0110 = ((2.00000000E+00*_TMP14)*_TMP15)/(_TMP127*_TMP127);
        } // end if
    } // end if
    _TMP16 = dot(_weights0110, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _final_weights0110 = _weights0110/_TMP16;
    _uv_step_x0110 = vec2(gl_TexCoord[4].x, 0.00000000E+00);
    _TMP21 = texture2D(_VERTICAL_SCANLINES1._texture5, _prev_texel_hor_uv0110);
    _c0158 = _prev_texel_hor_uv0110 + _uv_step_x0110;
    _TMP22 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0158);
    _color00154 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _color30154 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    if (_beam_horiz_filter > 5.00000000E-01) { // if begin
        _c0160 = _prev_texel_hor_uv0110 - _uv_step_x0110;
        _TMP23 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0160);
        _color00154 = _TMP23.xyz;
        _c0162 = _prev_texel_hor_uv0110 + 2.00000000E+00*_uv_step_x0110;
        _TMP24 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0162);
        _color30154 = _TMP24.xyz;
    } // end if
    _r0170 = _final_weights0110.x*_color00154;
    _r0170 = _r0170 + _final_weights0110.y*_TMP21.xyz;
    _r0170 = _r0170 + _final_weights0110.z*_TMP22.xyz;
    _r0170 = _r0170 + _final_weights0110.w*_color30154;
    _TMP171 = max(_r0170, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP34 = pow(_color00154.x, 4.54545438E-01);
    _TMP35 = pow(_color00154.y, 4.54545438E-01);
    _TMP36 = pow(_color00154.z, 4.54545438E-01);
    _TMP29 = vec3(_TMP34, _TMP35, _TMP36);
    _TMP34 = pow(_TMP21.x, 4.54545438E-01);
    _TMP35 = pow(_TMP21.y, 4.54545438E-01);
    _TMP36 = pow(_TMP21.z, 4.54545438E-01);
    _TMP30 = vec3(_TMP34, _TMP35, _TMP36);
    _TMP34 = pow(_TMP22.x, 4.54545438E-01);
    _TMP35 = pow(_TMP22.y, 4.54545438E-01);
    _TMP36 = pow(_TMP22.z, 4.54545438E-01);
    _TMP31 = vec3(_TMP34, _TMP35, _TMP36);
    _TMP34 = pow(_color30154.x, 4.54545438E-01);
    _TMP35 = pow(_color30154.y, 4.54545438E-01);
    _TMP36 = pow(_color30154.z, 4.54545438E-01);
    _TMP32 = vec3(_TMP34, _TMP35, _TMP36);
    _r0210 = _final_weights0110.x*_TMP29;
    _r0210 = _r0210 + _final_weights0110.y*_TMP30;
    _r0210 = _r0210 + _final_weights0110.z*_TMP31;
    _r0210 = _r0210 + _final_weights0110.w*_TMP32;
    _TMP211 = max(_r0210, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP163 = _TMP211 + _beam_horiz_linear_rgb_weight*(_TMP171 - _TMP211);
    _curr_texel0218 = _scanline_uv_g10106*_VERTICAL_SCANLINES1._texture_size3;
    _x0220 = _curr_texel0218 - vec2( 4.99500006E-01, 4.99500006E-01);
    _TMP12 = floor(_x0220);
    _prev_texel0218 = _TMP12 + vec2( 5.00000000E-01, 5.00000000E-01);
    _prev_texel_hor0218 = vec2(_prev_texel0218.x, _curr_texel0218.y);
    _prev_texel_hor_uv0218 = _prev_texel_hor0218*gl_TexCoord[4].xy;
    _prev_dist0218 = _curr_texel0218.x - _prev_texel_hor0218.x;
    _sample_dists0218 = vec4(1.00000000E+00 + _prev_dist0218, _prev_dist0218, 1.00000000E+00 - _prev_dist0218, 2.00000000E+00 - _prev_dist0218);
    if (_beam_horiz_filter < 5.00000000E-01) { // if begin
        _w210218 = _sample_dists0218.y*_sample_dists0218.y*_sample_dists0218.y*(_sample_dists0218.y*(_sample_dists0218.y*6.00000000E+00 - 1.50000000E+01) + 1.00000000E+01);
        _weights0218 = vec4(0.00000000E+00, 1.00000000E+00 - _w210218, _w210218, 0.00000000E+00);
    } else {
        if (_beam_horiz_filter < 1.50000000E+00) { // if begin
            _inner_denom_inv10218 = 1.00000000E+00/(2.00000000E+00*_beam_horiz_sigma*_beam_horiz_sigma);
            _x0222 = -(_sample_dists0218*_sample_dists0218)*_inner_denom_inv10218;
            _TMP25 = pow(2.71828198E+00, _x0222.x);
            _TMP26 = pow(2.71828198E+00, _x0222.y);
            _TMP27 = pow(2.71828198E+00, _x0222.z);
            _TMP28 = pow(2.71828198E+00, _x0222.w);
            _TMP221 = vec4(_TMP25, _TMP26, _TMP27, _TMP28);
            _weights0218 = _TMP221;
        } else {
            _a0234 = _sample_dists0218*3.14159274E+00;
            _TMP13 = abs(_a0234);
            _TMP235 = max(_TMP13, vec4( 1.52587891E-05, 1.52587891E-05, 1.52587891E-05, 1.52587891E-05));
            _TMP17 = sin(_TMP235.x);
            _TMP18 = sin(_TMP235.y);
            _TMP19 = sin(_TMP235.z);
            _TMP20 = sin(_TMP235.w);
            _TMP14 = vec4(_TMP17, _TMP18, _TMP19, _TMP20);
            _x0250 = _TMP235*5.00000000E-01;
            _TMP17 = sin(_x0250.x);
            _TMP18 = sin(_x0250.y);
            _TMP19 = sin(_x0250.z);
            _TMP20 = sin(_x0250.w);
            _TMP15 = vec4(_TMP17, _TMP18, _TMP19, _TMP20);
            _weights0218 = ((2.00000000E+00*_TMP14)*_TMP15)/(_TMP235*_TMP235);
        } // end if
    } // end if
    _TMP16 = dot(_weights0218, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _final_weights0218 = _weights0218/_TMP16;
    _uv_step_x0218 = vec2(gl_TexCoord[4].x, 0.00000000E+00);
    _TMP21 = texture2D(_VERTICAL_SCANLINES1._texture5, _prev_texel_hor_uv0218);
    _c0266 = _prev_texel_hor_uv0218 + _uv_step_x0218;
    _TMP22 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0266);
    _color00262 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _color30262 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    if (_beam_horiz_filter > 5.00000000E-01) { // if begin
        _c0268 = _prev_texel_hor_uv0218 - _uv_step_x0218;
        _TMP23 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0268);
        _color00262 = _TMP23.xyz;
        _c0270 = _prev_texel_hor_uv0218 + 2.00000000E+00*_uv_step_x0218;
        _TMP24 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0270);
        _color30262 = _TMP24.xyz;
    } // end if
    _r0278 = _final_weights0218.x*_color00262;
    _r0278 = _r0278 + _final_weights0218.y*_TMP21.xyz;
    _r0278 = _r0278 + _final_weights0218.z*_TMP22.xyz;
    _r0278 = _r0278 + _final_weights0218.w*_color30262;
    _TMP279 = max(_r0278, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP34 = pow(_color00262.x, 4.54545438E-01);
    _TMP35 = pow(_color00262.y, 4.54545438E-01);
    _TMP36 = pow(_color00262.z, 4.54545438E-01);
    _TMP29 = vec3(_TMP34, _TMP35, _TMP36);
    _TMP34 = pow(_TMP21.x, 4.54545438E-01);
    _TMP35 = pow(_TMP21.y, 4.54545438E-01);
    _TMP36 = pow(_TMP21.z, 4.54545438E-01);
    _TMP30 = vec3(_TMP34, _TMP35, _TMP36);
    _TMP34 = pow(_TMP22.x, 4.54545438E-01);
    _TMP35 = pow(_TMP22.y, 4.54545438E-01);
    _TMP36 = pow(_TMP22.z, 4.54545438E-01);
    _TMP31 = vec3(_TMP34, _TMP35, _TMP36);
    _TMP34 = pow(_color30262.x, 4.54545438E-01);
    _TMP35 = pow(_color30262.y, 4.54545438E-01);
    _TMP36 = pow(_color30262.z, 4.54545438E-01);
    _TMP32 = vec3(_TMP34, _TMP35, _TMP36);
    _r0318 = _final_weights0218.x*_TMP29;
    _r0318 = _r0318 + _final_weights0218.y*_TMP30;
    _r0318 = _r0318 + _final_weights0218.z*_TMP31;
    _r0318 = _r0318 + _final_weights0218.w*_TMP32;
    _TMP319 = max(_r0318, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP271 = _TMP319 + _beam_horiz_linear_rgb_weight*(_TMP279 - _TMP319);
    _curr_texel0326 = _scanline_uv_b10106*_VERTICAL_SCANLINES1._texture_size3;
    _x0328 = _curr_texel0326 - vec2( 4.99500006E-01, 4.99500006E-01);
    _TMP12 = floor(_x0328);
    _prev_texel0326 = _TMP12 + vec2( 5.00000000E-01, 5.00000000E-01);
    _prev_texel_hor0326 = vec2(_prev_texel0326.x, _curr_texel0326.y);
    _prev_texel_hor_uv0326 = _prev_texel_hor0326*gl_TexCoord[4].xy;
    _prev_dist0326 = _curr_texel0326.x - _prev_texel_hor0326.x;
    _sample_dists0326 = vec4(1.00000000E+00 + _prev_dist0326, _prev_dist0326, 1.00000000E+00 - _prev_dist0326, 2.00000000E+00 - _prev_dist0326);
    if (_beam_horiz_filter < 5.00000000E-01) { // if begin
        _w210326 = _sample_dists0326.y*_sample_dists0326.y*_sample_dists0326.y*(_sample_dists0326.y*(_sample_dists0326.y*6.00000000E+00 - 1.50000000E+01) + 1.00000000E+01);
        _weights0326 = vec4(0.00000000E+00, 1.00000000E+00 - _w210326, _w210326, 0.00000000E+00);
    } else {
        if (_beam_horiz_filter < 1.50000000E+00) { // if begin
            _inner_denom_inv10326 = 1.00000000E+00/(2.00000000E+00*_beam_horiz_sigma*_beam_horiz_sigma);
            _x0330 = -(_sample_dists0326*_sample_dists0326)*_inner_denom_inv10326;
            _TMP25 = pow(2.71828198E+00, _x0330.x);
            _TMP26 = pow(2.71828198E+00, _x0330.y);
            _TMP27 = pow(2.71828198E+00, _x0330.z);
            _TMP28 = pow(2.71828198E+00, _x0330.w);
            _TMP329 = vec4(_TMP25, _TMP26, _TMP27, _TMP28);
            _weights0326 = _TMP329;
        } else {
            _a0342 = _sample_dists0326*3.14159274E+00;
            _TMP13 = abs(_a0342);
            _TMP343 = max(_TMP13, vec4( 1.52587891E-05, 1.52587891E-05, 1.52587891E-05, 1.52587891E-05));
            _TMP17 = sin(_TMP343.x);
            _TMP18 = sin(_TMP343.y);
            _TMP19 = sin(_TMP343.z);
            _TMP20 = sin(_TMP343.w);
            _TMP14 = vec4(_TMP17, _TMP18, _TMP19, _TMP20);
            _x0358 = _TMP343*5.00000000E-01;
            _TMP17 = sin(_x0358.x);
            _TMP18 = sin(_x0358.y);
            _TMP19 = sin(_x0358.z);
            _TMP20 = sin(_x0358.w);
            _TMP15 = vec4(_TMP17, _TMP18, _TMP19, _TMP20);
            _weights0326 = ((2.00000000E+00*_TMP14)*_TMP15)/(_TMP343*_TMP343);
        } // end if
    } // end if
    _TMP16 = dot(_weights0326, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _final_weights0326 = _weights0326/_TMP16;
    _uv_step_x0326 = vec2(gl_TexCoord[4].x, 0.00000000E+00);
    _TMP21 = texture2D(_VERTICAL_SCANLINES1._texture5, _prev_texel_hor_uv0326);
    _c0374 = _prev_texel_hor_uv0326 + _uv_step_x0326;
    _TMP22 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0374);
    _color00370 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _color30370 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    if (_beam_horiz_filter > 5.00000000E-01) { // if begin
        _c0376 = _prev_texel_hor_uv0326 - _uv_step_x0326;
        _TMP23 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0376);
        _color00370 = _TMP23.xyz;
        _c0378 = _prev_texel_hor_uv0326 + 2.00000000E+00*_uv_step_x0326;
        _TMP24 = texture2D(_VERTICAL_SCANLINES1._texture5, _c0378);
        _color30370 = _TMP24.xyz;
    } // end if
    _r0386 = _final_weights0326.x*_color00370;
    _r0386 = _r0386 + _final_weights0326.y*_TMP21.xyz;
    _r0386 = _r0386 + _final_weights0326.z*_TMP22.xyz;
    _r0386 = _r0386 + _final_weights0326.w*_color30370;
    _TMP387 = max(_r0386, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP34 = pow(_color00370.x, 4.54545438E-01);
    _TMP35 = pow(_color00370.y, 4.54545438E-01);
    _TMP36 = pow(_color00370.z, 4.54545438E-01);
    _TMP29 = vec3(_TMP34, _TMP35, _TMP36);
    _TMP34 = pow(_TMP21.x, 4.54545438E-01);
    _TMP35 = pow(_TMP21.y, 4.54545438E-01);
    _TMP36 = pow(_TMP21.z, 4.54545438E-01);
    _TMP30 = vec3(_TMP34, _TMP35, _TMP36);
    _TMP34 = pow(_TMP22.x, 4.54545438E-01);
    _TMP35 = pow(_TMP22.y, 4.54545438E-01);
    _TMP36 = pow(_TMP22.z, 4.54545438E-01);
    _TMP31 = vec3(_TMP34, _TMP35, _TMP36);
    _TMP34 = pow(_color30370.x, 4.54545438E-01);
    _TMP35 = pow(_color30370.y, 4.54545438E-01);
    _TMP36 = pow(_color30370.z, 4.54545438E-01);
    _TMP32 = vec3(_TMP34, _TMP35, _TMP36);
    _r0426 = _final_weights0326.x*_TMP29;
    _r0426 = _r0426 + _final_weights0326.y*_TMP30;
    _r0426 = _r0426 + _final_weights0326.z*_TMP31;
    _r0426 = _r0426 + _final_weights0326.w*_TMP32;
    _TMP427 = max(_r0426, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP379 = _TMP427 + _beam_horiz_linear_rgb_weight*(_TMP387 - _TMP427);
    _scanline_color_dim = vec3(_TMP163.x, _TMP271.y, _TMP379.z);
    _tile_uv_wrap1 = gl_TexCoord[0].xy*gl_TexCoord[6].xy;
    if (_mask_sample_mode_desired < 5.00000000E-01) { // if begin
        _x0438 = _tile_uv_wrap1*5.00000000E-01;
        _TMP10 = fract(_x0438);
        _tile_uv10434 = _TMP10*2.00000000E+00;
        _mask_tex_uv10434 = gl_TexCoord[5].xy + _tile_uv10434*gl_TexCoord[5].zw;
        _TMP433 = _mask_tex_uv10434;
    } else {
        _TMP433 = _tile_uv_wrap1;
    } // end if
    _sample_orig_luts = _mask_sample_mode_desired > 5.00000000E-01;
    if (_sample_orig_luts) { // if begin
        if (_mask_type < 5.00000000E-01) { // if begin
            _TMP11 = texture2D(_mask_grille_texture_large1, _TMP433);
            _phosphor_mask_sample = _TMP11.xyz;
        } else {
            if (_mask_type < 1.50000000E+00) { // if begin
                _TMP11 = texture2D(_mask_slot_texture_large1, _TMP433);
                _phosphor_mask_sample = _TMP11.xyz;
            } else {
                _TMP11 = texture2D(_mask_shadow_texture_large1, _TMP433);
                _phosphor_mask_sample = _TMP11.xyz;
            } // end if
        } // end if
    } else {
        _TMP11 = texture2D(_MASK_RESIZE1._texture5, _TMP433);
        _phosphor_mask_sample = _TMP11.xyz;
    } // end if
    _TMP11 = texture2D(_HALATION_BLUR1._texture5, gl_TexCoord[3].xy);
    _TMP7 = dot(_TMP11.xyz, vec3( 1.66666672E-01, 1.66666672E-01, 1.66666672E-01));
    _electron_intensity_dim = _scanline_color_dim + _halation_weight*(vec3(_TMP7, _TMP7, _TMP7) - _scanline_color_dim);
    _phosphor_emission_dim = _electron_intensity_dim*_phosphor_mask_sample;
    _color0478 = vec4(_phosphor_emission_dim.x, _phosphor_emission_dim.y, _phosphor_emission_dim.z, 1.00000000E+00);
    gl_FragColor = _color0478;
    return;
} // main end
