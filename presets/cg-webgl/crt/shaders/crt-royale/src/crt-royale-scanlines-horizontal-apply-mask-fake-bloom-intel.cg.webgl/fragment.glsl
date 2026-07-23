// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-scanlines-horizontal-apply-mask-fake-bloom-intel.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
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
//var sampler2D mask_grille_texture_large :  : _mask_grille_texture_large1 : 2 : 1
//var sampler2D mask_slot_texture_large :  : _mask_slot_texture_large1 : 3 : 1
//var sampler2D mask_shadow_texture_large :  : _mask_shadow_texture_large1 : 4 : 1
//var float2 VERTICAL_SCANLINES.tex_coord :  :  : 5 : 0
//var float2 VERTICAL_SCANLINES.video_size :  :  : 5 : 0
//var float2 VERTICAL_SCANLINES.texture_size :  : _VERTICAL_SCANLINES1._texture_size3 : 5 : 1
//var float2 VERTICAL_SCANLINES.output_size :  :  : 5 : 0
//var sampler2D VERTICAL_SCANLINES.texture :  : _VERTICAL_SCANLINES1._texture4 : 5 : 1
//var float2 BLOOM_APPROX.tex_coord :  :  : 6 : 0
//var float2 BLOOM_APPROX.video_size :  :  : 6 : 0
//var float2 BLOOM_APPROX.texture_size :  : _BLOOM_APPROX1._texture_size3 : 6 : 0
//var float2 BLOOM_APPROX.output_size :  :  : 6 : 0
//var sampler2D BLOOM_APPROX.texture :  : _BLOOM_APPROX1._texture4 : 6 : 1
//var float2 HALATION_BLUR.tex_coord :  :  : 7 : 0
//var float2 HALATION_BLUR.video_size :  :  : 7 : 0
//var float2 HALATION_BLUR.texture_size :  : _HALATION_BLUR1._texture_size3 : 7 : 0
//var float2 HALATION_BLUR.output_size :  :  : 7 : 0
//var sampler2D HALATION_BLUR.texture :  : _HALATION_BLUR1._texture4 : 7 : 1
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
    sampler2D _texture4;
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

vec3 _TMP15;
vec3 _TMP7;
vec4 _TMP12;
float _TMP13;
float _TMP14;
float _TMP5;
vec4 _TMP4;
vec2 _TMP11;
float _TMP29;
vec3 _TMP37;
vec3 _TMP36;
vec3 _TMP35;
vec3 _TMP34;
float _TMP41;
float _TMP40;
float _TMP39;
vec4 _TMP28;
vec4 _TMP27;
vec4 _TMP26;
vec4 _TMP25;
float _TMP20;
vec4 _TMP19;
vec4 _TMP18;
float _TMP24;
float _TMP23;
float _TMP22;
float _TMP21;
vec4 _TMP17;
float _TMP33;
float _TMP32;
float _TMP31;
float _TMP30;
vec2 _TMP16;
uniform sampler2D _mask_grille_texture_large1;
uniform sampler2D _mask_slot_texture_large1;
uniform sampler2D _mask_shadow_texture_large1;
uniform orig _VERTICAL_SCANLINES1;
uniform orig _BLOOM_APPROX1;
uniform orig _HALATION_BLUR1;
vec3 _convergence_offsets_rgb10110;
vec3 _offset_u_rgb10110;
vec2 _scanline_uv_r10110;
vec2 _scanline_uv_g10110;
vec2 _scanline_uv_b10110;
vec2 _curr_texel0114;
vec2 _prev_texel0114;
vec2 _prev_texel_hor0114;
vec2 _prev_texel_hor_uv0114;
float _prev_dist0114;
vec4 _sample_dists0114;
float _w210114;
vec4 _weights0114;
float _inner_denom_inv10114;
vec4 _final_weights0114;
vec2 _uv_step_x0114;
vec2 _x0116;
vec4 _TMP117;
vec4 _x0118;
vec4 _a0130;
vec4 _TMP131;
vec4 _x0146;
vec3 _color00158;
vec3 _color30158;
vec2 _c0162;
vec2 _c0164;
vec2 _c0166;
vec3 _TMP167;
vec3 _r0174;
vec3 _TMP175;
vec3 _r0214;
vec3 _TMP215;
vec2 _curr_texel0222;
vec2 _prev_texel0222;
vec2 _prev_texel_hor0222;
vec2 _prev_texel_hor_uv0222;
float _prev_dist0222;
vec4 _sample_dists0222;
float _w210222;
vec4 _weights0222;
float _inner_denom_inv10222;
vec4 _final_weights0222;
vec2 _uv_step_x0222;
vec2 _x0224;
vec4 _TMP225;
vec4 _x0226;
vec4 _a0238;
vec4 _TMP239;
vec4 _x0254;
vec3 _color00266;
vec3 _color30266;
vec2 _c0270;
vec2 _c0272;
vec2 _c0274;
vec3 _TMP275;
vec3 _r0282;
vec3 _TMP283;
vec3 _r0322;
vec3 _TMP323;
vec2 _curr_texel0330;
vec2 _prev_texel0330;
vec2 _prev_texel_hor0330;
vec2 _prev_texel_hor_uv0330;
float _prev_dist0330;
vec4 _sample_dists0330;
float _w210330;
vec4 _weights0330;
float _inner_denom_inv10330;
vec4 _final_weights0330;
vec2 _uv_step_x0330;
vec2 _x0332;
vec4 _TMP333;
vec4 _x0334;
vec4 _a0346;
vec4 _TMP347;
vec4 _x0362;
vec3 _color00374;
vec3 _color30374;
vec2 _c0378;
vec2 _c0380;
vec2 _c0382;
vec3 _TMP383;
vec3 _r0390;
vec3 _TMP391;
vec3 _r0430;
vec3 _TMP431;
vec2 _TMP437;
vec2 _tile_uv10438;
vec2 _mask_tex_uv10438;
float _TMP441;
vec2 _x0448;
vec3 _TMP487;
vec3 _TMP493;
vec4 _color0504;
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

    _convergence_offsets_rgb10110 = vec3(_convergence_offset_x_r, _convergence_offset_x_g, _convergence_offset_x_b);
    _offset_u_rgb10110 = _convergence_offsets_rgb10110*gl_TexCoord[4].xxx;
    _scanline_uv_r10110 = gl_TexCoord[1].xy - vec2(_offset_u_rgb10110.x, 0.00000000E+00);
    _scanline_uv_g10110 = gl_TexCoord[1].xy - vec2(_offset_u_rgb10110.y, 0.00000000E+00);
    _scanline_uv_b10110 = gl_TexCoord[1].xy - vec2(_offset_u_rgb10110.z, 0.00000000E+00);
    _curr_texel0114 = _scanline_uv_r10110*_VERTICAL_SCANLINES1._texture_size3;
    _x0116 = _curr_texel0114 - vec2( 4.99500006E-01, 4.99500006E-01);
    _TMP16 = floor(_x0116);
    _prev_texel0114 = _TMP16 + vec2( 5.00000000E-01, 5.00000000E-01);
    _prev_texel_hor0114 = vec2(_prev_texel0114.x, _curr_texel0114.y);
    _prev_texel_hor_uv0114 = _prev_texel_hor0114*gl_TexCoord[4].xy;
    _prev_dist0114 = _curr_texel0114.x - _prev_texel_hor0114.x;
    _sample_dists0114 = vec4(1.00000000E+00 + _prev_dist0114, _prev_dist0114, 1.00000000E+00 - _prev_dist0114, 2.00000000E+00 - _prev_dist0114);
    if (_beam_horiz_filter < 5.00000000E-01) { // if begin
        _w210114 = _sample_dists0114.y*_sample_dists0114.y*_sample_dists0114.y*(_sample_dists0114.y*(_sample_dists0114.y*6.00000000E+00 - 1.50000000E+01) + 1.00000000E+01);
        _weights0114 = vec4(0.00000000E+00, 1.00000000E+00 - _w210114, _w210114, 0.00000000E+00);
    } else {
        if (_beam_horiz_filter < 1.50000000E+00) { // if begin
            _inner_denom_inv10114 = 1.00000000E+00/(2.00000000E+00*_beam_horiz_sigma*_beam_horiz_sigma);
            _x0118 = -(_sample_dists0114*_sample_dists0114)*_inner_denom_inv10114;
            _TMP30 = pow(2.71828198E+00, _x0118.x);
            _TMP31 = pow(2.71828198E+00, _x0118.y);
            _TMP32 = pow(2.71828198E+00, _x0118.z);
            _TMP33 = pow(2.71828198E+00, _x0118.w);
            _TMP117 = vec4(_TMP30, _TMP31, _TMP32, _TMP33);
            _weights0114 = _TMP117;
        } else {
            _a0130 = _sample_dists0114*3.14159274E+00;
            _TMP17 = abs(_a0130);
            _TMP131 = max(_TMP17, vec4( 1.52587891E-05, 1.52587891E-05, 1.52587891E-05, 1.52587891E-05));
            _TMP21 = sin(_TMP131.x);
            _TMP22 = sin(_TMP131.y);
            _TMP23 = sin(_TMP131.z);
            _TMP24 = sin(_TMP131.w);
            _TMP18 = vec4(_TMP21, _TMP22, _TMP23, _TMP24);
            _x0146 = _TMP131*5.00000000E-01;
            _TMP21 = sin(_x0146.x);
            _TMP22 = sin(_x0146.y);
            _TMP23 = sin(_x0146.z);
            _TMP24 = sin(_x0146.w);
            _TMP19 = vec4(_TMP21, _TMP22, _TMP23, _TMP24);
            _weights0114 = ((2.00000000E+00*_TMP18)*_TMP19)/(_TMP131*_TMP131);
        } // end if
    } // end if
    _TMP20 = dot(_weights0114, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _final_weights0114 = _weights0114/_TMP20;
    _uv_step_x0114 = vec2(gl_TexCoord[4].x, 0.00000000E+00);
    _TMP25 = texture2D(_VERTICAL_SCANLINES1._texture4, _prev_texel_hor_uv0114);
    _c0162 = _prev_texel_hor_uv0114 + _uv_step_x0114;
    _TMP26 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0162);
    _color00158 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _color30158 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    if (_beam_horiz_filter > 5.00000000E-01) { // if begin
        _c0164 = _prev_texel_hor_uv0114 - _uv_step_x0114;
        _TMP27 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0164);
        _color00158 = _TMP27.xyz;
        _c0166 = _prev_texel_hor_uv0114 + 2.00000000E+00*_uv_step_x0114;
        _TMP28 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0166);
        _color30158 = _TMP28.xyz;
    } // end if
    _r0174 = _final_weights0114.x*_color00158;
    _r0174 = _r0174 + _final_weights0114.y*_TMP25.xyz;
    _r0174 = _r0174 + _final_weights0114.z*_TMP26.xyz;
    _r0174 = _r0174 + _final_weights0114.w*_color30158;
    _TMP175 = max(_r0174, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP39 = pow(_color00158.x, 4.54545438E-01);
    _TMP40 = pow(_color00158.y, 4.54545438E-01);
    _TMP41 = pow(_color00158.z, 4.54545438E-01);
    _TMP34 = vec3(_TMP39, _TMP40, _TMP41);
    _TMP39 = pow(_TMP25.x, 4.54545438E-01);
    _TMP40 = pow(_TMP25.y, 4.54545438E-01);
    _TMP41 = pow(_TMP25.z, 4.54545438E-01);
    _TMP35 = vec3(_TMP39, _TMP40, _TMP41);
    _TMP39 = pow(_TMP26.x, 4.54545438E-01);
    _TMP40 = pow(_TMP26.y, 4.54545438E-01);
    _TMP41 = pow(_TMP26.z, 4.54545438E-01);
    _TMP36 = vec3(_TMP39, _TMP40, _TMP41);
    _TMP39 = pow(_color30158.x, 4.54545438E-01);
    _TMP40 = pow(_color30158.y, 4.54545438E-01);
    _TMP41 = pow(_color30158.z, 4.54545438E-01);
    _TMP37 = vec3(_TMP39, _TMP40, _TMP41);
    _r0214 = _final_weights0114.x*_TMP34;
    _r0214 = _r0214 + _final_weights0114.y*_TMP35;
    _r0214 = _r0214 + _final_weights0114.z*_TMP36;
    _r0214 = _r0214 + _final_weights0114.w*_TMP37;
    _TMP215 = max(_r0214, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP167 = _TMP215 + _beam_horiz_linear_rgb_weight*(_TMP175 - _TMP215);
    _curr_texel0222 = _scanline_uv_g10110*_VERTICAL_SCANLINES1._texture_size3;
    _x0224 = _curr_texel0222 - vec2( 4.99500006E-01, 4.99500006E-01);
    _TMP16 = floor(_x0224);
    _prev_texel0222 = _TMP16 + vec2( 5.00000000E-01, 5.00000000E-01);
    _prev_texel_hor0222 = vec2(_prev_texel0222.x, _curr_texel0222.y);
    _prev_texel_hor_uv0222 = _prev_texel_hor0222*gl_TexCoord[4].xy;
    _prev_dist0222 = _curr_texel0222.x - _prev_texel_hor0222.x;
    _sample_dists0222 = vec4(1.00000000E+00 + _prev_dist0222, _prev_dist0222, 1.00000000E+00 - _prev_dist0222, 2.00000000E+00 - _prev_dist0222);
    if (_beam_horiz_filter < 5.00000000E-01) { // if begin
        _w210222 = _sample_dists0222.y*_sample_dists0222.y*_sample_dists0222.y*(_sample_dists0222.y*(_sample_dists0222.y*6.00000000E+00 - 1.50000000E+01) + 1.00000000E+01);
        _weights0222 = vec4(0.00000000E+00, 1.00000000E+00 - _w210222, _w210222, 0.00000000E+00);
    } else {
        if (_beam_horiz_filter < 1.50000000E+00) { // if begin
            _inner_denom_inv10222 = 1.00000000E+00/(2.00000000E+00*_beam_horiz_sigma*_beam_horiz_sigma);
            _x0226 = -(_sample_dists0222*_sample_dists0222)*_inner_denom_inv10222;
            _TMP30 = pow(2.71828198E+00, _x0226.x);
            _TMP31 = pow(2.71828198E+00, _x0226.y);
            _TMP32 = pow(2.71828198E+00, _x0226.z);
            _TMP33 = pow(2.71828198E+00, _x0226.w);
            _TMP225 = vec4(_TMP30, _TMP31, _TMP32, _TMP33);
            _weights0222 = _TMP225;
        } else {
            _a0238 = _sample_dists0222*3.14159274E+00;
            _TMP17 = abs(_a0238);
            _TMP239 = max(_TMP17, vec4( 1.52587891E-05, 1.52587891E-05, 1.52587891E-05, 1.52587891E-05));
            _TMP21 = sin(_TMP239.x);
            _TMP22 = sin(_TMP239.y);
            _TMP23 = sin(_TMP239.z);
            _TMP24 = sin(_TMP239.w);
            _TMP18 = vec4(_TMP21, _TMP22, _TMP23, _TMP24);
            _x0254 = _TMP239*5.00000000E-01;
            _TMP21 = sin(_x0254.x);
            _TMP22 = sin(_x0254.y);
            _TMP23 = sin(_x0254.z);
            _TMP24 = sin(_x0254.w);
            _TMP19 = vec4(_TMP21, _TMP22, _TMP23, _TMP24);
            _weights0222 = ((2.00000000E+00*_TMP18)*_TMP19)/(_TMP239*_TMP239);
        } // end if
    } // end if
    _TMP20 = dot(_weights0222, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _final_weights0222 = _weights0222/_TMP20;
    _uv_step_x0222 = vec2(gl_TexCoord[4].x, 0.00000000E+00);
    _TMP25 = texture2D(_VERTICAL_SCANLINES1._texture4, _prev_texel_hor_uv0222);
    _c0270 = _prev_texel_hor_uv0222 + _uv_step_x0222;
    _TMP26 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0270);
    _color00266 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _color30266 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    if (_beam_horiz_filter > 5.00000000E-01) { // if begin
        _c0272 = _prev_texel_hor_uv0222 - _uv_step_x0222;
        _TMP27 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0272);
        _color00266 = _TMP27.xyz;
        _c0274 = _prev_texel_hor_uv0222 + 2.00000000E+00*_uv_step_x0222;
        _TMP28 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0274);
        _color30266 = _TMP28.xyz;
    } // end if
    _r0282 = _final_weights0222.x*_color00266;
    _r0282 = _r0282 + _final_weights0222.y*_TMP25.xyz;
    _r0282 = _r0282 + _final_weights0222.z*_TMP26.xyz;
    _r0282 = _r0282 + _final_weights0222.w*_color30266;
    _TMP283 = max(_r0282, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP39 = pow(_color00266.x, 4.54545438E-01);
    _TMP40 = pow(_color00266.y, 4.54545438E-01);
    _TMP41 = pow(_color00266.z, 4.54545438E-01);
    _TMP34 = vec3(_TMP39, _TMP40, _TMP41);
    _TMP39 = pow(_TMP25.x, 4.54545438E-01);
    _TMP40 = pow(_TMP25.y, 4.54545438E-01);
    _TMP41 = pow(_TMP25.z, 4.54545438E-01);
    _TMP35 = vec3(_TMP39, _TMP40, _TMP41);
    _TMP39 = pow(_TMP26.x, 4.54545438E-01);
    _TMP40 = pow(_TMP26.y, 4.54545438E-01);
    _TMP41 = pow(_TMP26.z, 4.54545438E-01);
    _TMP36 = vec3(_TMP39, _TMP40, _TMP41);
    _TMP39 = pow(_color30266.x, 4.54545438E-01);
    _TMP40 = pow(_color30266.y, 4.54545438E-01);
    _TMP41 = pow(_color30266.z, 4.54545438E-01);
    _TMP37 = vec3(_TMP39, _TMP40, _TMP41);
    _r0322 = _final_weights0222.x*_TMP34;
    _r0322 = _r0322 + _final_weights0222.y*_TMP35;
    _r0322 = _r0322 + _final_weights0222.z*_TMP36;
    _r0322 = _r0322 + _final_weights0222.w*_TMP37;
    _TMP323 = max(_r0322, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP275 = _TMP323 + _beam_horiz_linear_rgb_weight*(_TMP283 - _TMP323);
    _curr_texel0330 = _scanline_uv_b10110*_VERTICAL_SCANLINES1._texture_size3;
    _x0332 = _curr_texel0330 - vec2( 4.99500006E-01, 4.99500006E-01);
    _TMP16 = floor(_x0332);
    _prev_texel0330 = _TMP16 + vec2( 5.00000000E-01, 5.00000000E-01);
    _prev_texel_hor0330 = vec2(_prev_texel0330.x, _curr_texel0330.y);
    _prev_texel_hor_uv0330 = _prev_texel_hor0330*gl_TexCoord[4].xy;
    _prev_dist0330 = _curr_texel0330.x - _prev_texel_hor0330.x;
    _sample_dists0330 = vec4(1.00000000E+00 + _prev_dist0330, _prev_dist0330, 1.00000000E+00 - _prev_dist0330, 2.00000000E+00 - _prev_dist0330);
    if (_beam_horiz_filter < 5.00000000E-01) { // if begin
        _w210330 = _sample_dists0330.y*_sample_dists0330.y*_sample_dists0330.y*(_sample_dists0330.y*(_sample_dists0330.y*6.00000000E+00 - 1.50000000E+01) + 1.00000000E+01);
        _weights0330 = vec4(0.00000000E+00, 1.00000000E+00 - _w210330, _w210330, 0.00000000E+00);
    } else {
        if (_beam_horiz_filter < 1.50000000E+00) { // if begin
            _inner_denom_inv10330 = 1.00000000E+00/(2.00000000E+00*_beam_horiz_sigma*_beam_horiz_sigma);
            _x0334 = -(_sample_dists0330*_sample_dists0330)*_inner_denom_inv10330;
            _TMP30 = pow(2.71828198E+00, _x0334.x);
            _TMP31 = pow(2.71828198E+00, _x0334.y);
            _TMP32 = pow(2.71828198E+00, _x0334.z);
            _TMP33 = pow(2.71828198E+00, _x0334.w);
            _TMP333 = vec4(_TMP30, _TMP31, _TMP32, _TMP33);
            _weights0330 = _TMP333;
        } else {
            _a0346 = _sample_dists0330*3.14159274E+00;
            _TMP17 = abs(_a0346);
            _TMP347 = max(_TMP17, vec4( 1.52587891E-05, 1.52587891E-05, 1.52587891E-05, 1.52587891E-05));
            _TMP21 = sin(_TMP347.x);
            _TMP22 = sin(_TMP347.y);
            _TMP23 = sin(_TMP347.z);
            _TMP24 = sin(_TMP347.w);
            _TMP18 = vec4(_TMP21, _TMP22, _TMP23, _TMP24);
            _x0362 = _TMP347*5.00000000E-01;
            _TMP21 = sin(_x0362.x);
            _TMP22 = sin(_x0362.y);
            _TMP23 = sin(_x0362.z);
            _TMP24 = sin(_x0362.w);
            _TMP19 = vec4(_TMP21, _TMP22, _TMP23, _TMP24);
            _weights0330 = ((2.00000000E+00*_TMP18)*_TMP19)/(_TMP347*_TMP347);
        } // end if
    } // end if
    _TMP20 = dot(_weights0330, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _final_weights0330 = _weights0330/_TMP20;
    _uv_step_x0330 = vec2(gl_TexCoord[4].x, 0.00000000E+00);
    _TMP25 = texture2D(_VERTICAL_SCANLINES1._texture4, _prev_texel_hor_uv0330);
    _c0378 = _prev_texel_hor_uv0330 + _uv_step_x0330;
    _TMP26 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0378);
    _color00374 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _color30374 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    if (_beam_horiz_filter > 5.00000000E-01) { // if begin
        _c0380 = _prev_texel_hor_uv0330 - _uv_step_x0330;
        _TMP27 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0380);
        _color00374 = _TMP27.xyz;
        _c0382 = _prev_texel_hor_uv0330 + 2.00000000E+00*_uv_step_x0330;
        _TMP28 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0382);
        _color30374 = _TMP28.xyz;
    } // end if
    _r0390 = _final_weights0330.x*_color00374;
    _r0390 = _r0390 + _final_weights0330.y*_TMP25.xyz;
    _r0390 = _r0390 + _final_weights0330.z*_TMP26.xyz;
    _r0390 = _r0390 + _final_weights0330.w*_color30374;
    _TMP391 = max(_r0390, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP39 = pow(_color00374.x, 4.54545438E-01);
    _TMP40 = pow(_color00374.y, 4.54545438E-01);
    _TMP41 = pow(_color00374.z, 4.54545438E-01);
    _TMP34 = vec3(_TMP39, _TMP40, _TMP41);
    _TMP39 = pow(_TMP25.x, 4.54545438E-01);
    _TMP40 = pow(_TMP25.y, 4.54545438E-01);
    _TMP41 = pow(_TMP25.z, 4.54545438E-01);
    _TMP35 = vec3(_TMP39, _TMP40, _TMP41);
    _TMP39 = pow(_TMP26.x, 4.54545438E-01);
    _TMP40 = pow(_TMP26.y, 4.54545438E-01);
    _TMP41 = pow(_TMP26.z, 4.54545438E-01);
    _TMP36 = vec3(_TMP39, _TMP40, _TMP41);
    _TMP39 = pow(_color30374.x, 4.54545438E-01);
    _TMP40 = pow(_color30374.y, 4.54545438E-01);
    _TMP41 = pow(_color30374.z, 4.54545438E-01);
    _TMP37 = vec3(_TMP39, _TMP40, _TMP41);
    _r0430 = _final_weights0330.x*_TMP34;
    _r0430 = _r0430 + _final_weights0330.y*_TMP35;
    _r0430 = _r0430 + _final_weights0330.z*_TMP36;
    _r0430 = _r0430 + _final_weights0330.w*_TMP37;
    _TMP431 = max(_r0430, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP383 = _TMP431 + _beam_horiz_linear_rgb_weight*(_TMP391 - _TMP431);
    _scanline_color_dim = vec3(_TMP167.x, _TMP275.y, _TMP383.z);
    _tile_uv_wrap1 = gl_TexCoord[0].xy*gl_TexCoord[6].xy;
    _TMP29 = min(2.00000000E+00, _mask_sample_mode_desired);
    _TMP441 = max(1.00000000E+00, _TMP29);
    if (_TMP441 < 5.00000000E-01) { // if begin
        _x0448 = _tile_uv_wrap1*5.00000000E-01;
        _TMP11 = fract(_x0448);
        _tile_uv10438 = _TMP11*2.00000000E+00;
        _mask_tex_uv10438 = gl_TexCoord[5].xy + _tile_uv10438*gl_TexCoord[5].zw;
        _TMP437 = _mask_tex_uv10438;
    } else {
        _TMP437 = _tile_uv_wrap1;
    } // end if
    if (_mask_type < 5.00000000E-01) { // if begin
        _TMP12 = texture2D(_mask_grille_texture_large1, _TMP437);
        _phosphor_mask_sample = _TMP12.xyz;
    } else {
        if (_mask_type < 1.50000000E+00) { // if begin
            _TMP12 = texture2D(_mask_slot_texture_large1, _TMP437);
            _phosphor_mask_sample = _TMP12.xyz;
        } else {
            _TMP12 = texture2D(_mask_shadow_texture_large1, _TMP437);
            _phosphor_mask_sample = _TMP12.xyz;
        } // end if
    } // end if
    _TMP12 = texture2D(_HALATION_BLUR1._texture4, gl_TexCoord[3].xy);
    _TMP4 = _TMP12;
    _TMP5 = dot(_TMP12.xyz, vec3( 1.66666672E-01, 1.66666672E-01, 1.66666672E-01));
    _electron_intensity_dim = _scanline_color_dim + _halation_weight*(vec3(_TMP5, _TMP5, _TMP5) - _scanline_color_dim);
    _phosphor_emission_dim = _electron_intensity_dim*_phosphor_mask_sample;
    if (_mask_type < 5.00000000E-01) { // if begin
        _TMP13 = 4.81132078E+00;
    } else {
        if (_mask_type < 1.50000000E+00) { // if begin
            _TMP14 = 5.54347801E+00;
        } else {
            _TMP14 = 6.21951199E+00;
        } // end if
        _TMP13 = _TMP14;
    } // end if
    _phosphor_emission = _phosphor_emission_dim*2.00000000E+00*_TMP13;
    _electron_intensity = _electron_intensity_dim*2.00000000E+00;
    _TMP12 = texture2D(_BLOOM_APPROX1._texture4, gl_TexCoord[2].xy);
    _TMP7 = _TMP12.xyz + 1.00000001E-01*(_electron_intensity - _TMP12.xyz);
    _phosphor_blur_approx = _TMP7*1.04999995E+00;
    _phosphor_blur_underestimate = _phosphor_blur_approx*_bloom_underestimate_levels;
    _area_max_underestimate = _phosphor_blur_underestimate*_TMP13;
    _blend_ratio_temp = (_area_max_underestimate - vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00))/(_area_max_underestimate - _phosphor_blur_underestimate);
    _TMP15 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _blend_ratio_temp);
    _TMP487 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP15);
    _TMP493 = max(_TMP487, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _blend_ratio = _TMP493 + _bloom_excess*(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) - _TMP493);
    _phosphor_emission_unclipped = _phosphor_emission + _blend_ratio*(_phosphor_blur_approx - _phosphor_emission);
    _pixel_color = _phosphor_emission_unclipped + _diffusion_weight*(_TMP4.xyz - _phosphor_emission_unclipped);
    _color0504 = vec4(_pixel_color.x, _pixel_color.y, _pixel_color.z, 1.00000000E+00);
    gl_FragColor = _color0504;
    return;
} // main end
