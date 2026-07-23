// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-scanlines-horizontal-apply-mask-intel.cg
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
//var float2 HALATION_BLUR.tex_coord :  :  : 7 : 0
//var float2 HALATION_BLUR.video_size :  :  : 7 : 0
//var float2 HALATION_BLUR.texture_size :  : _HALATION_BLUR1._texture_size3 : 7 : 0
//var float2 HALATION_BLUR.output_size :  :  : 7 : 0
//var sampler2D HALATION_BLUR.texture :  : _HALATION_BLUR1._texture4 : 7 : 1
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

float _TMP5;
vec4 _TMP9;
vec2 _TMP8;
float _TMP23;
vec3 _TMP31;
vec3 _TMP30;
vec3 _TMP29;
vec3 _TMP28;
float _TMP35;
float _TMP34;
float _TMP33;
vec4 _TMP22;
vec4 _TMP21;
vec4 _TMP20;
vec4 _TMP19;
float _TMP14;
vec4 _TMP13;
vec4 _TMP12;
float _TMP18;
float _TMP17;
float _TMP16;
float _TMP15;
vec4 _TMP11;
float _TMP27;
float _TMP26;
float _TMP25;
float _TMP24;
vec2 _TMP10;
uniform sampler2D _mask_grille_texture_large1;
uniform sampler2D _mask_slot_texture_large1;
uniform sampler2D _mask_shadow_texture_large1;
uniform orig _VERTICAL_SCANLINES1;
uniform orig _HALATION_BLUR1;
vec3 _convergence_offsets_rgb10104;
vec3 _offset_u_rgb10104;
vec2 _scanline_uv_r10104;
vec2 _scanline_uv_g10104;
vec2 _scanline_uv_b10104;
vec2 _curr_texel0108;
vec2 _prev_texel0108;
vec2 _prev_texel_hor0108;
vec2 _prev_texel_hor_uv0108;
float _prev_dist0108;
vec4 _sample_dists0108;
float _w210108;
vec4 _weights0108;
float _inner_denom_inv10108;
vec4 _final_weights0108;
vec2 _uv_step_x0108;
vec2 _x0110;
vec4 _TMP111;
vec4 _x0112;
vec4 _a0124;
vec4 _TMP125;
vec4 _x0140;
vec3 _color00152;
vec3 _color30152;
vec2 _c0156;
vec2 _c0158;
vec2 _c0160;
vec3 _TMP161;
vec3 _r0168;
vec3 _TMP169;
vec3 _r0208;
vec3 _TMP209;
vec2 _curr_texel0216;
vec2 _prev_texel0216;
vec2 _prev_texel_hor0216;
vec2 _prev_texel_hor_uv0216;
float _prev_dist0216;
vec4 _sample_dists0216;
float _w210216;
vec4 _weights0216;
float _inner_denom_inv10216;
vec4 _final_weights0216;
vec2 _uv_step_x0216;
vec2 _x0218;
vec4 _TMP219;
vec4 _x0220;
vec4 _a0232;
vec4 _TMP233;
vec4 _x0248;
vec3 _color00260;
vec3 _color30260;
vec2 _c0264;
vec2 _c0266;
vec2 _c0268;
vec3 _TMP269;
vec3 _r0276;
vec3 _TMP277;
vec3 _r0316;
vec3 _TMP317;
vec2 _curr_texel0324;
vec2 _prev_texel0324;
vec2 _prev_texel_hor0324;
vec2 _prev_texel_hor_uv0324;
float _prev_dist0324;
vec4 _sample_dists0324;
float _w210324;
vec4 _weights0324;
float _inner_denom_inv10324;
vec4 _final_weights0324;
vec2 _uv_step_x0324;
vec2 _x0326;
vec4 _TMP327;
vec4 _x0328;
vec4 _a0340;
vec4 _TMP341;
vec4 _x0356;
vec3 _color00368;
vec3 _color30368;
vec2 _c0372;
vec2 _c0374;
vec2 _c0376;
vec3 _TMP377;
vec3 _r0384;
vec3 _TMP385;
vec3 _r0424;
vec3 _TMP425;
vec2 _TMP431;
vec2 _tile_uv10432;
vec2 _mask_tex_uv10432;
float _TMP435;
vec2 _x0442;
vec4 _color0472;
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
    vec3 _electron_intensity_dim;
    vec3 _phosphor_emission_dim;

    _convergence_offsets_rgb10104 = vec3(_convergence_offset_x_r, _convergence_offset_x_g, _convergence_offset_x_b);
    _offset_u_rgb10104 = _convergence_offsets_rgb10104*gl_TexCoord[4].xxx;
    _scanline_uv_r10104 = gl_TexCoord[1].xy - vec2(_offset_u_rgb10104.x, 0.00000000E+00);
    _scanline_uv_g10104 = gl_TexCoord[1].xy - vec2(_offset_u_rgb10104.y, 0.00000000E+00);
    _scanline_uv_b10104 = gl_TexCoord[1].xy - vec2(_offset_u_rgb10104.z, 0.00000000E+00);
    _curr_texel0108 = _scanline_uv_r10104*_VERTICAL_SCANLINES1._texture_size3;
    _x0110 = _curr_texel0108 - vec2( 4.99500006E-01, 4.99500006E-01);
    _TMP10 = floor(_x0110);
    _prev_texel0108 = _TMP10 + vec2( 5.00000000E-01, 5.00000000E-01);
    _prev_texel_hor0108 = vec2(_prev_texel0108.x, _curr_texel0108.y);
    _prev_texel_hor_uv0108 = _prev_texel_hor0108*gl_TexCoord[4].xy;
    _prev_dist0108 = _curr_texel0108.x - _prev_texel_hor0108.x;
    _sample_dists0108 = vec4(1.00000000E+00 + _prev_dist0108, _prev_dist0108, 1.00000000E+00 - _prev_dist0108, 2.00000000E+00 - _prev_dist0108);
    if (_beam_horiz_filter < 5.00000000E-01) { // if begin
        _w210108 = _sample_dists0108.y*_sample_dists0108.y*_sample_dists0108.y*(_sample_dists0108.y*(_sample_dists0108.y*6.00000000E+00 - 1.50000000E+01) + 1.00000000E+01);
        _weights0108 = vec4(0.00000000E+00, 1.00000000E+00 - _w210108, _w210108, 0.00000000E+00);
    } else {
        if (_beam_horiz_filter < 1.50000000E+00) { // if begin
            _inner_denom_inv10108 = 1.00000000E+00/(2.00000000E+00*_beam_horiz_sigma*_beam_horiz_sigma);
            _x0112 = -(_sample_dists0108*_sample_dists0108)*_inner_denom_inv10108;
            _TMP24 = pow(2.71828198E+00, _x0112.x);
            _TMP25 = pow(2.71828198E+00, _x0112.y);
            _TMP26 = pow(2.71828198E+00, _x0112.z);
            _TMP27 = pow(2.71828198E+00, _x0112.w);
            _TMP111 = vec4(_TMP24, _TMP25, _TMP26, _TMP27);
            _weights0108 = _TMP111;
        } else {
            _a0124 = _sample_dists0108*3.14159274E+00;
            _TMP11 = abs(_a0124);
            _TMP125 = max(_TMP11, vec4( 1.52587891E-05, 1.52587891E-05, 1.52587891E-05, 1.52587891E-05));
            _TMP15 = sin(_TMP125.x);
            _TMP16 = sin(_TMP125.y);
            _TMP17 = sin(_TMP125.z);
            _TMP18 = sin(_TMP125.w);
            _TMP12 = vec4(_TMP15, _TMP16, _TMP17, _TMP18);
            _x0140 = _TMP125*5.00000000E-01;
            _TMP15 = sin(_x0140.x);
            _TMP16 = sin(_x0140.y);
            _TMP17 = sin(_x0140.z);
            _TMP18 = sin(_x0140.w);
            _TMP13 = vec4(_TMP15, _TMP16, _TMP17, _TMP18);
            _weights0108 = ((2.00000000E+00*_TMP12)*_TMP13)/(_TMP125*_TMP125);
        } // end if
    } // end if
    _TMP14 = dot(_weights0108, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _final_weights0108 = _weights0108/_TMP14;
    _uv_step_x0108 = vec2(gl_TexCoord[4].x, 0.00000000E+00);
    _TMP19 = texture2D(_VERTICAL_SCANLINES1._texture4, _prev_texel_hor_uv0108);
    _c0156 = _prev_texel_hor_uv0108 + _uv_step_x0108;
    _TMP20 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0156);
    _color00152 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _color30152 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    if (_beam_horiz_filter > 5.00000000E-01) { // if begin
        _c0158 = _prev_texel_hor_uv0108 - _uv_step_x0108;
        _TMP21 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0158);
        _color00152 = _TMP21.xyz;
        _c0160 = _prev_texel_hor_uv0108 + 2.00000000E+00*_uv_step_x0108;
        _TMP22 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0160);
        _color30152 = _TMP22.xyz;
    } // end if
    _r0168 = _final_weights0108.x*_color00152;
    _r0168 = _r0168 + _final_weights0108.y*_TMP19.xyz;
    _r0168 = _r0168 + _final_weights0108.z*_TMP20.xyz;
    _r0168 = _r0168 + _final_weights0108.w*_color30152;
    _TMP169 = max(_r0168, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP33 = pow(_color00152.x, 4.54545438E-01);
    _TMP34 = pow(_color00152.y, 4.54545438E-01);
    _TMP35 = pow(_color00152.z, 4.54545438E-01);
    _TMP28 = vec3(_TMP33, _TMP34, _TMP35);
    _TMP33 = pow(_TMP19.x, 4.54545438E-01);
    _TMP34 = pow(_TMP19.y, 4.54545438E-01);
    _TMP35 = pow(_TMP19.z, 4.54545438E-01);
    _TMP29 = vec3(_TMP33, _TMP34, _TMP35);
    _TMP33 = pow(_TMP20.x, 4.54545438E-01);
    _TMP34 = pow(_TMP20.y, 4.54545438E-01);
    _TMP35 = pow(_TMP20.z, 4.54545438E-01);
    _TMP30 = vec3(_TMP33, _TMP34, _TMP35);
    _TMP33 = pow(_color30152.x, 4.54545438E-01);
    _TMP34 = pow(_color30152.y, 4.54545438E-01);
    _TMP35 = pow(_color30152.z, 4.54545438E-01);
    _TMP31 = vec3(_TMP33, _TMP34, _TMP35);
    _r0208 = _final_weights0108.x*_TMP28;
    _r0208 = _r0208 + _final_weights0108.y*_TMP29;
    _r0208 = _r0208 + _final_weights0108.z*_TMP30;
    _r0208 = _r0208 + _final_weights0108.w*_TMP31;
    _TMP209 = max(_r0208, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP161 = _TMP209 + _beam_horiz_linear_rgb_weight*(_TMP169 - _TMP209);
    _curr_texel0216 = _scanline_uv_g10104*_VERTICAL_SCANLINES1._texture_size3;
    _x0218 = _curr_texel0216 - vec2( 4.99500006E-01, 4.99500006E-01);
    _TMP10 = floor(_x0218);
    _prev_texel0216 = _TMP10 + vec2( 5.00000000E-01, 5.00000000E-01);
    _prev_texel_hor0216 = vec2(_prev_texel0216.x, _curr_texel0216.y);
    _prev_texel_hor_uv0216 = _prev_texel_hor0216*gl_TexCoord[4].xy;
    _prev_dist0216 = _curr_texel0216.x - _prev_texel_hor0216.x;
    _sample_dists0216 = vec4(1.00000000E+00 + _prev_dist0216, _prev_dist0216, 1.00000000E+00 - _prev_dist0216, 2.00000000E+00 - _prev_dist0216);
    if (_beam_horiz_filter < 5.00000000E-01) { // if begin
        _w210216 = _sample_dists0216.y*_sample_dists0216.y*_sample_dists0216.y*(_sample_dists0216.y*(_sample_dists0216.y*6.00000000E+00 - 1.50000000E+01) + 1.00000000E+01);
        _weights0216 = vec4(0.00000000E+00, 1.00000000E+00 - _w210216, _w210216, 0.00000000E+00);
    } else {
        if (_beam_horiz_filter < 1.50000000E+00) { // if begin
            _inner_denom_inv10216 = 1.00000000E+00/(2.00000000E+00*_beam_horiz_sigma*_beam_horiz_sigma);
            _x0220 = -(_sample_dists0216*_sample_dists0216)*_inner_denom_inv10216;
            _TMP24 = pow(2.71828198E+00, _x0220.x);
            _TMP25 = pow(2.71828198E+00, _x0220.y);
            _TMP26 = pow(2.71828198E+00, _x0220.z);
            _TMP27 = pow(2.71828198E+00, _x0220.w);
            _TMP219 = vec4(_TMP24, _TMP25, _TMP26, _TMP27);
            _weights0216 = _TMP219;
        } else {
            _a0232 = _sample_dists0216*3.14159274E+00;
            _TMP11 = abs(_a0232);
            _TMP233 = max(_TMP11, vec4( 1.52587891E-05, 1.52587891E-05, 1.52587891E-05, 1.52587891E-05));
            _TMP15 = sin(_TMP233.x);
            _TMP16 = sin(_TMP233.y);
            _TMP17 = sin(_TMP233.z);
            _TMP18 = sin(_TMP233.w);
            _TMP12 = vec4(_TMP15, _TMP16, _TMP17, _TMP18);
            _x0248 = _TMP233*5.00000000E-01;
            _TMP15 = sin(_x0248.x);
            _TMP16 = sin(_x0248.y);
            _TMP17 = sin(_x0248.z);
            _TMP18 = sin(_x0248.w);
            _TMP13 = vec4(_TMP15, _TMP16, _TMP17, _TMP18);
            _weights0216 = ((2.00000000E+00*_TMP12)*_TMP13)/(_TMP233*_TMP233);
        } // end if
    } // end if
    _TMP14 = dot(_weights0216, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _final_weights0216 = _weights0216/_TMP14;
    _uv_step_x0216 = vec2(gl_TexCoord[4].x, 0.00000000E+00);
    _TMP19 = texture2D(_VERTICAL_SCANLINES1._texture4, _prev_texel_hor_uv0216);
    _c0264 = _prev_texel_hor_uv0216 + _uv_step_x0216;
    _TMP20 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0264);
    _color00260 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _color30260 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    if (_beam_horiz_filter > 5.00000000E-01) { // if begin
        _c0266 = _prev_texel_hor_uv0216 - _uv_step_x0216;
        _TMP21 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0266);
        _color00260 = _TMP21.xyz;
        _c0268 = _prev_texel_hor_uv0216 + 2.00000000E+00*_uv_step_x0216;
        _TMP22 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0268);
        _color30260 = _TMP22.xyz;
    } // end if
    _r0276 = _final_weights0216.x*_color00260;
    _r0276 = _r0276 + _final_weights0216.y*_TMP19.xyz;
    _r0276 = _r0276 + _final_weights0216.z*_TMP20.xyz;
    _r0276 = _r0276 + _final_weights0216.w*_color30260;
    _TMP277 = max(_r0276, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP33 = pow(_color00260.x, 4.54545438E-01);
    _TMP34 = pow(_color00260.y, 4.54545438E-01);
    _TMP35 = pow(_color00260.z, 4.54545438E-01);
    _TMP28 = vec3(_TMP33, _TMP34, _TMP35);
    _TMP33 = pow(_TMP19.x, 4.54545438E-01);
    _TMP34 = pow(_TMP19.y, 4.54545438E-01);
    _TMP35 = pow(_TMP19.z, 4.54545438E-01);
    _TMP29 = vec3(_TMP33, _TMP34, _TMP35);
    _TMP33 = pow(_TMP20.x, 4.54545438E-01);
    _TMP34 = pow(_TMP20.y, 4.54545438E-01);
    _TMP35 = pow(_TMP20.z, 4.54545438E-01);
    _TMP30 = vec3(_TMP33, _TMP34, _TMP35);
    _TMP33 = pow(_color30260.x, 4.54545438E-01);
    _TMP34 = pow(_color30260.y, 4.54545438E-01);
    _TMP35 = pow(_color30260.z, 4.54545438E-01);
    _TMP31 = vec3(_TMP33, _TMP34, _TMP35);
    _r0316 = _final_weights0216.x*_TMP28;
    _r0316 = _r0316 + _final_weights0216.y*_TMP29;
    _r0316 = _r0316 + _final_weights0216.z*_TMP30;
    _r0316 = _r0316 + _final_weights0216.w*_TMP31;
    _TMP317 = max(_r0316, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP269 = _TMP317 + _beam_horiz_linear_rgb_weight*(_TMP277 - _TMP317);
    _curr_texel0324 = _scanline_uv_b10104*_VERTICAL_SCANLINES1._texture_size3;
    _x0326 = _curr_texel0324 - vec2( 4.99500006E-01, 4.99500006E-01);
    _TMP10 = floor(_x0326);
    _prev_texel0324 = _TMP10 + vec2( 5.00000000E-01, 5.00000000E-01);
    _prev_texel_hor0324 = vec2(_prev_texel0324.x, _curr_texel0324.y);
    _prev_texel_hor_uv0324 = _prev_texel_hor0324*gl_TexCoord[4].xy;
    _prev_dist0324 = _curr_texel0324.x - _prev_texel_hor0324.x;
    _sample_dists0324 = vec4(1.00000000E+00 + _prev_dist0324, _prev_dist0324, 1.00000000E+00 - _prev_dist0324, 2.00000000E+00 - _prev_dist0324);
    if (_beam_horiz_filter < 5.00000000E-01) { // if begin
        _w210324 = _sample_dists0324.y*_sample_dists0324.y*_sample_dists0324.y*(_sample_dists0324.y*(_sample_dists0324.y*6.00000000E+00 - 1.50000000E+01) + 1.00000000E+01);
        _weights0324 = vec4(0.00000000E+00, 1.00000000E+00 - _w210324, _w210324, 0.00000000E+00);
    } else {
        if (_beam_horiz_filter < 1.50000000E+00) { // if begin
            _inner_denom_inv10324 = 1.00000000E+00/(2.00000000E+00*_beam_horiz_sigma*_beam_horiz_sigma);
            _x0328 = -(_sample_dists0324*_sample_dists0324)*_inner_denom_inv10324;
            _TMP24 = pow(2.71828198E+00, _x0328.x);
            _TMP25 = pow(2.71828198E+00, _x0328.y);
            _TMP26 = pow(2.71828198E+00, _x0328.z);
            _TMP27 = pow(2.71828198E+00, _x0328.w);
            _TMP327 = vec4(_TMP24, _TMP25, _TMP26, _TMP27);
            _weights0324 = _TMP327;
        } else {
            _a0340 = _sample_dists0324*3.14159274E+00;
            _TMP11 = abs(_a0340);
            _TMP341 = max(_TMP11, vec4( 1.52587891E-05, 1.52587891E-05, 1.52587891E-05, 1.52587891E-05));
            _TMP15 = sin(_TMP341.x);
            _TMP16 = sin(_TMP341.y);
            _TMP17 = sin(_TMP341.z);
            _TMP18 = sin(_TMP341.w);
            _TMP12 = vec4(_TMP15, _TMP16, _TMP17, _TMP18);
            _x0356 = _TMP341*5.00000000E-01;
            _TMP15 = sin(_x0356.x);
            _TMP16 = sin(_x0356.y);
            _TMP17 = sin(_x0356.z);
            _TMP18 = sin(_x0356.w);
            _TMP13 = vec4(_TMP15, _TMP16, _TMP17, _TMP18);
            _weights0324 = ((2.00000000E+00*_TMP12)*_TMP13)/(_TMP341*_TMP341);
        } // end if
    } // end if
    _TMP14 = dot(_weights0324, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _final_weights0324 = _weights0324/_TMP14;
    _uv_step_x0324 = vec2(gl_TexCoord[4].x, 0.00000000E+00);
    _TMP19 = texture2D(_VERTICAL_SCANLINES1._texture4, _prev_texel_hor_uv0324);
    _c0372 = _prev_texel_hor_uv0324 + _uv_step_x0324;
    _TMP20 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0372);
    _color00368 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _color30368 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    if (_beam_horiz_filter > 5.00000000E-01) { // if begin
        _c0374 = _prev_texel_hor_uv0324 - _uv_step_x0324;
        _TMP21 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0374);
        _color00368 = _TMP21.xyz;
        _c0376 = _prev_texel_hor_uv0324 + 2.00000000E+00*_uv_step_x0324;
        _TMP22 = texture2D(_VERTICAL_SCANLINES1._texture4, _c0376);
        _color30368 = _TMP22.xyz;
    } // end if
    _r0384 = _final_weights0324.x*_color00368;
    _r0384 = _r0384 + _final_weights0324.y*_TMP19.xyz;
    _r0384 = _r0384 + _final_weights0324.z*_TMP20.xyz;
    _r0384 = _r0384 + _final_weights0324.w*_color30368;
    _TMP385 = max(_r0384, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP33 = pow(_color00368.x, 4.54545438E-01);
    _TMP34 = pow(_color00368.y, 4.54545438E-01);
    _TMP35 = pow(_color00368.z, 4.54545438E-01);
    _TMP28 = vec3(_TMP33, _TMP34, _TMP35);
    _TMP33 = pow(_TMP19.x, 4.54545438E-01);
    _TMP34 = pow(_TMP19.y, 4.54545438E-01);
    _TMP35 = pow(_TMP19.z, 4.54545438E-01);
    _TMP29 = vec3(_TMP33, _TMP34, _TMP35);
    _TMP33 = pow(_TMP20.x, 4.54545438E-01);
    _TMP34 = pow(_TMP20.y, 4.54545438E-01);
    _TMP35 = pow(_TMP20.z, 4.54545438E-01);
    _TMP30 = vec3(_TMP33, _TMP34, _TMP35);
    _TMP33 = pow(_color30368.x, 4.54545438E-01);
    _TMP34 = pow(_color30368.y, 4.54545438E-01);
    _TMP35 = pow(_color30368.z, 4.54545438E-01);
    _TMP31 = vec3(_TMP33, _TMP34, _TMP35);
    _r0424 = _final_weights0324.x*_TMP28;
    _r0424 = _r0424 + _final_weights0324.y*_TMP29;
    _r0424 = _r0424 + _final_weights0324.z*_TMP30;
    _r0424 = _r0424 + _final_weights0324.w*_TMP31;
    _TMP425 = max(_r0424, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _TMP377 = _TMP425 + _beam_horiz_linear_rgb_weight*(_TMP385 - _TMP425);
    _scanline_color_dim = vec3(_TMP161.x, _TMP269.y, _TMP377.z);
    _tile_uv_wrap1 = gl_TexCoord[0].xy*gl_TexCoord[6].xy;
    _TMP23 = min(2.00000000E+00, _mask_sample_mode_desired);
    _TMP435 = max(1.00000000E+00, _TMP23);
    if (_TMP435 < 5.00000000E-01) { // if begin
        _x0442 = _tile_uv_wrap1*5.00000000E-01;
        _TMP8 = fract(_x0442);
        _tile_uv10432 = _TMP8*2.00000000E+00;
        _mask_tex_uv10432 = gl_TexCoord[5].xy + _tile_uv10432*gl_TexCoord[5].zw;
        _TMP431 = _mask_tex_uv10432;
    } else {
        _TMP431 = _tile_uv_wrap1;
    } // end if
    if (_mask_type < 5.00000000E-01) { // if begin
        _TMP9 = texture2D(_mask_grille_texture_large1, _TMP431);
        _phosphor_mask_sample = _TMP9.xyz;
    } else {
        if (_mask_type < 1.50000000E+00) { // if begin
            _TMP9 = texture2D(_mask_slot_texture_large1, _TMP431);
            _phosphor_mask_sample = _TMP9.xyz;
        } else {
            _TMP9 = texture2D(_mask_shadow_texture_large1, _TMP431);
            _phosphor_mask_sample = _TMP9.xyz;
        } // end if
    } // end if
    _TMP9 = texture2D(_HALATION_BLUR1._texture4, gl_TexCoord[3].xy);
    _TMP5 = dot(_TMP9.xyz, vec3( 1.66666672E-01, 1.66666672E-01, 1.66666672E-01));
    _electron_intensity_dim = _scanline_color_dim + _halation_weight*(vec3(_TMP5, _TMP5, _TMP5) - _scanline_color_dim);
    _phosphor_emission_dim = _electron_intensity_dim*_phosphor_mask_sample;
    _color0472 = vec4(_phosphor_emission_dim.x, _phosphor_emission_dim.y, _phosphor_emission_dim.z, 1.00000000E+00);
    gl_FragColor = _color0472;
    return;
} // main end
