// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-scanlines-vertical-interlacing.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.texture : TEXUNIT0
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
//var float2 IN.texture_size :  : _IN1._texture_size2 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  : _IN1._frame_count2 : 1 : 1
//var float IN.frame_direction :  :  : 1 : 0
//var float IN.frame_rotation :  :  : 1 : 0
//var sampler2D texture : TEXUNIT0 : _texture2 0 : 2 : 1
//var float beam_min_sigma :  : _beam_min_sigma : -1 : 1
//var float beam_max_sigma :  : _beam_max_sigma : -1 : 1
//var float beam_spot_power :  : _beam_spot_power : -1 : 1
//var float beam_min_shape :  : _beam_min_shape : -1 : 1
//var float beam_max_shape :  : _beam_max_shape : -1 : 1
//var float beam_shape_power :  : _beam_shape_power : -1 : 1
//var float convergence_offset_y_r :  : _convergence_offset_y_r : -1 : 1
//var float convergence_offset_y_g :  : _convergence_offset_y_g : -1 : 1
//var float convergence_offset_y_b :  : _convergence_offset_y_b : -1 : 1
//var float interlace_bff :  : _interlace_bff : -1 : 1
//var float2 VAR.tex_uv : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VAR.uv_step : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float2 VAR.il_step_multiple : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float VAR.pixel_height_in_scanlines : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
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
    float _frame_count2;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec2 _tex_uv1;
    vec2 _uv_step1;
    vec2 _il_step_multiple2;
    float _pixel_height_in_scanlines;
};

vec3 _TMP22;
float _TMP29;
float _TMP28;
float _TMP27;
vec3 _TMP21;
vec3 _TMP20;
vec3 _TMP19;
vec3 _TMP18;
vec3 _TMP17;
vec3 _TMP16;
vec3 _TMP26;
vec3 _TMP25;
vec3 _TMP15;
float _TMP14;
vec3 _TMP24;
float _TMP23;
vec3 _TMP5;
float _TMP4;
float _TMP3;
vec4 _TMP9;
vec4 _TMP1;
vec4 _TMP0;
float _TMP13;
float _TMP12;
float _TMP11;
float _TMP10;
float _TMP7;
uniform input _IN1;
uniform sampler2D _texture2;
float _field_offset0084;
vec2 _curr_texel0084;
vec2 _prev_texel_num0084;
vec2 _scanline_texel_num0084;
vec2 _scanline_texel0084;
vec2 _scanline_uv0084;
float _dist0084;
float _x0086;
float _a0088;
float _c0088;
float _a0090;
vec2 _x0096;
float _a0098;
float _c0098;
float _a0100;
vec2 _tex_coords0112;
float _TMP117;
float _x0120;
vec2 _a0122;
vec2 _b0122;
vec2 _tex_coords0124;
vec3 _TMP135;
vec3 _alpha0138;
vec3 _beta0138;
vec3 _alpha_inv0138;
vec3 _beta_inv0138;
vec3 _scale0138;
vec3 _sample_offset10138;
vec3 _dist210138;
vec3 _dist310138;
vec3 _sph0164;
vec3 _lanczos_sum0164;
vec3 _base0164;
vec3 _a0174;
vec3 _a0176;
vec3 _TMP185;
vec3 _x0186;
vec3 _a0196;
vec3 _TMP205;
vec3 _x0206;
vec3 _a0216;
vec3 _TMP225;
vec3 _x0226;
vec3 _a0236;
vec3 _TMP237;
vec3 _alpha0240;
vec3 _beta0240;
vec3 _alpha_inv0240;
vec3 _beta_inv0240;
vec3 _scale0240;
vec3 _sample_offset10240;
vec3 _dist210240;
vec3 _dist310240;
vec3 _sph0266;
vec3 _lanczos_sum0266;
vec3 _base0266;
vec3 _a0276;
vec3 _a0278;
vec3 _TMP287;
vec3 _x0288;
vec3 _a0298;
vec3 _TMP307;
vec3 _x0308;
vec3 _a0318;
vec3 _TMP327;
vec3 _x0328;
vec3 _a0338;
vec3 _b0338;
vec3 _TMP339;
vec3 _alpha0342;
vec3 _beta0342;
vec3 _alpha_inv0342;
vec3 _beta_inv0342;
vec3 _scale0342;
vec3 _sample_offset10342;
vec3 _dist210342;
vec3 _dist310342;
vec3 _sph0368;
vec3 _lanczos_sum0368;
vec3 _base0368;
vec3 _a0378;
vec3 _a0380;
vec3 _TMP389;
vec3 _x0390;
vec3 _a0400;
vec3 _TMP409;
vec3 _x0410;
vec3 _a0420;
vec3 _TMP429;
vec3 _x0430;
vec4 _color0440;
uniform float _beam_min_sigma;
uniform float _beam_max_sigma;
uniform float _beam_spot_power;
uniform float _beam_min_shape;
uniform float _beam_max_shape;
uniform float _beam_shape_power;
uniform float _convergence_offset_y_r;
uniform float _convergence_offset_y_g;
uniform float _convergence_offset_y_b;
uniform float _interlace_bff;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _texture_size_inv1;
    vec2 _v_step;
    vec2 _sample_1or4_uv_off1;
    vec3 _dist22;
    vec3 _convergence_offsets_vert_rgb1;
    float _sigma_range3;
    float _shape_range3;
    vec3 _scanline_intensity;
    vec3 _dist1or41;
    vec3 _TMP78;

    _texture_size_inv1 = 1.00000000E+00/_IN1._texture_size2;
    _x0086 = gl_TexCoord[2].y*7.50000000E-01;
    _TMP7 = floor(_x0086);
    _a0088 = _IN1._frame_count2 + _interlace_bff;
    _a0090 = _a0088/2.00000000E+00;
    _TMP10 = abs(_a0090);
    _TMP11 = fract(_TMP10);
    _TMP12 = abs(2.00000000E+00);
    _c0088 = _TMP11*_TMP12;
    if (_a0088 < 0.00000000E+00) { // if begin
        _TMP13 = -_c0088;
    } else {
        _TMP13 = _c0088;
    } // end if
    _field_offset0084 = _TMP7*_TMP13;
    _curr_texel0084 = gl_TexCoord[0].xy*_IN1._texture_size2;
    _x0096 = _curr_texel0084 - vec2( 4.99500006E-01, 4.99500006E-01);
    _prev_texel_num0084 = floor(_x0096);
    _a0098 = _prev_texel_num0084.y + _field_offset0084;
    _a0100 = _a0098/gl_TexCoord[2].y;
    _TMP10 = abs(_a0100);
    _TMP11 = fract(_TMP10);
    _TMP12 = abs(gl_TexCoord[2].y);
    _c0098 = _TMP11*_TMP12;
    if (_a0098 < 0.00000000E+00) { // if begin
        _TMP13 = -_c0098;
    } else {
        _TMP13 = _c0098;
    } // end if
    _scanline_texel_num0084 = _prev_texel_num0084 - vec2(0.00000000E+00, _TMP13);
    _scanline_texel0084 = _scanline_texel_num0084 + vec2( 5.00000000E-01, 5.00000000E-01);
    _scanline_uv0084 = _scanline_texel0084*_texture_size_inv1;
    _dist0084 = (_curr_texel0084.y - _scanline_texel0084.y)/gl_TexCoord[2].y;
    _v_step = vec2(0.00000000E+00, gl_TexCoord[1].y);
    _TMP9 = texture2D(_texture2, _scanline_uv0084);
    _TMP0 = _TMP9;
    _tex_coords0112 = _scanline_uv0084 + _v_step;
    _TMP9 = texture2D(_texture2, _tex_coords0112);
    _TMP1 = _TMP9;
    _x0120 = _dist0084 + 5.00000000E-01;
    _TMP117 = floor(_x0120);
    _a0122 = -_v_step;
    _b0122 = 2.00000000E+00*_v_step;
    _sample_1or4_uv_off1 = _a0122 + _TMP117*(_b0122 - _a0122);
    _tex_coords0124 = _scanline_uv0084 + _sample_1or4_uv_off1;
    _TMP9 = texture2D(_texture2, _tex_coords0124);
    _convergence_offsets_vert_rgb1 = vec3(_convergence_offset_y_r, _convergence_offset_y_g, _convergence_offset_y_b);
    _dist22 = vec3(_dist0084, _dist0084, _dist0084) - _convergence_offsets_vert_rgb1;
    _TMP3 = max(_beam_max_sigma, _beam_min_sigma);
    _sigma_range3 = _TMP3 - _beam_min_sigma;
    _TMP4 = max(_beam_max_shape, _beam_min_shape);
    _shape_range3 = _TMP4 - _beam_min_shape;
    _TMP23 = inversesqrt(2.00000000E+00);
    _TMP14 = 1.00000000E+00/_TMP23;
    _TMP27 = pow(_TMP0.x, _beam_spot_power);
    _TMP28 = pow(_TMP0.y, _beam_spot_power);
    _TMP29 = pow(_TMP0.z, _beam_spot_power);
    _TMP24 = vec3(_TMP27, _TMP28, _TMP29);
    _TMP15 = vec3(_beam_min_sigma, _beam_min_sigma, _beam_min_sigma) + _sigma_range3*_TMP24;
    _alpha0138 = _TMP14*_TMP15;
    _TMP27 = pow(_TMP0.x, _beam_shape_power);
    _TMP28 = pow(_TMP0.y, _beam_shape_power);
    _TMP29 = pow(_TMP0.z, _beam_shape_power);
    _TMP25 = vec3(_TMP27, _TMP28, _TMP29);
    _beta0138 = _beam_min_shape + _shape_range3*_TMP25;
    _alpha_inv0138 = vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00)/_alpha0138;
    _beta_inv0138 = vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00)/_beta0138;
    _sph0164 = _beta_inv0138 + vec3( 5.00000000E-01, 5.00000000E-01, 5.00000000E-01);
    _lanczos_sum0164 = vec3( 8.10911953E-01, 8.10911953E-01, 8.10911953E-01) + vec3( 4.80835468E-01, 4.80835468E-01, 4.80835468E-01)/(_beta_inv0138 + vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _base0164 = (_sph0164 + vec3( 1.12906826E+00, 1.12906826E+00, 1.12906826E+00))/vec3( 2.71828175E+00, 2.71828175E+00, 2.71828175E+00);
    _TMP27 = pow(_base0164.x, _sph0164.x);
    _TMP28 = pow(_base0164.y, _sph0164.y);
    _TMP29 = pow(_base0164.z, _sph0164.z);
    _TMP26 = vec3(_TMP27, _TMP28, _TMP29);
    _TMP16 = _TMP26*_lanczos_sum0164*_beta0138;
    _scale0138 = (((_TMP0.xyz*_beta0138)*5.00000000E-01)*_alpha_inv0138)/_TMP16;
    _sample_offset10138 = vec3(gl_TexCoord[3].x/3.00000000E+00, gl_TexCoord[3].x/3.00000000E+00, gl_TexCoord[3].x/3.00000000E+00);
    _dist210138 = _dist22 + _sample_offset10138;
    _a0174 = _dist22 - _sample_offset10138;
    _dist310138 = abs(_a0174);
    _a0176 = _dist22*_alpha_inv0138;
    _TMP17 = abs(_a0176);
    _TMP27 = pow(_TMP17.x, _beta0138.x);
    _TMP28 = pow(_TMP17.y, _beta0138.y);
    _TMP29 = pow(_TMP17.z, _beta0138.z);
    _TMP18 = vec3(_TMP27, _TMP28, _TMP29);
    _x0186 = -_TMP18;
    _TMP27 = pow(2.71828198E+00, _x0186.x);
    _TMP28 = pow(2.71828198E+00, _x0186.y);
    _TMP29 = pow(2.71828198E+00, _x0186.z);
    _TMP185 = vec3(_TMP27, _TMP28, _TMP29);
    _a0196 = _dist210138*_alpha_inv0138;
    _TMP19 = abs(_a0196);
    _TMP27 = pow(_TMP19.x, _beta0138.x);
    _TMP28 = pow(_TMP19.y, _beta0138.y);
    _TMP29 = pow(_TMP19.z, _beta0138.z);
    _TMP20 = vec3(_TMP27, _TMP28, _TMP29);
    _x0206 = -_TMP20;
    _TMP27 = pow(2.71828198E+00, _x0206.x);
    _TMP28 = pow(2.71828198E+00, _x0206.y);
    _TMP29 = pow(2.71828198E+00, _x0206.z);
    _TMP205 = vec3(_TMP27, _TMP28, _TMP29);
    _a0216 = _dist310138*_alpha_inv0138;
    _TMP21 = abs(_a0216);
    _TMP27 = pow(_TMP21.x, _beta0138.x);
    _TMP28 = pow(_TMP21.y, _beta0138.y);
    _TMP29 = pow(_TMP21.z, _beta0138.z);
    _TMP22 = vec3(_TMP27, _TMP28, _TMP29);
    _x0226 = -_TMP22;
    _TMP27 = pow(2.71828198E+00, _x0226.x);
    _TMP28 = pow(2.71828198E+00, _x0226.y);
    _TMP29 = pow(2.71828198E+00, _x0226.z);
    _TMP225 = vec3(_TMP27, _TMP28, _TMP29);
    _TMP135 = (_scale0138/3.00000000E+00)*(_TMP185 + _TMP205 + _TMP225);
    _a0236 = vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) - _dist22;
    _TMP5 = abs(_a0236);
    _TMP23 = inversesqrt(2.00000000E+00);
    _TMP14 = 1.00000000E+00/_TMP23;
    _TMP27 = pow(_TMP1.x, _beam_spot_power);
    _TMP28 = pow(_TMP1.y, _beam_spot_power);
    _TMP29 = pow(_TMP1.z, _beam_spot_power);
    _TMP24 = vec3(_TMP27, _TMP28, _TMP29);
    _TMP15 = vec3(_beam_min_sigma, _beam_min_sigma, _beam_min_sigma) + _sigma_range3*_TMP24;
    _alpha0240 = _TMP14*_TMP15;
    _TMP27 = pow(_TMP1.x, _beam_shape_power);
    _TMP28 = pow(_TMP1.y, _beam_shape_power);
    _TMP29 = pow(_TMP1.z, _beam_shape_power);
    _TMP25 = vec3(_TMP27, _TMP28, _TMP29);
    _beta0240 = _beam_min_shape + _shape_range3*_TMP25;
    _alpha_inv0240 = vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00)/_alpha0240;
    _beta_inv0240 = vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00)/_beta0240;
    _sph0266 = _beta_inv0240 + vec3( 5.00000000E-01, 5.00000000E-01, 5.00000000E-01);
    _lanczos_sum0266 = vec3( 8.10911953E-01, 8.10911953E-01, 8.10911953E-01) + vec3( 4.80835468E-01, 4.80835468E-01, 4.80835468E-01)/(_beta_inv0240 + vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _base0266 = (_sph0266 + vec3( 1.12906826E+00, 1.12906826E+00, 1.12906826E+00))/vec3( 2.71828175E+00, 2.71828175E+00, 2.71828175E+00);
    _TMP27 = pow(_base0266.x, _sph0266.x);
    _TMP28 = pow(_base0266.y, _sph0266.y);
    _TMP29 = pow(_base0266.z, _sph0266.z);
    _TMP26 = vec3(_TMP27, _TMP28, _TMP29);
    _TMP16 = _TMP26*_lanczos_sum0266*_beta0240;
    _scale0240 = (((_TMP1.xyz*_beta0240)*5.00000000E-01)*_alpha_inv0240)/_TMP16;
    _sample_offset10240 = vec3(gl_TexCoord[3].x/3.00000000E+00, gl_TexCoord[3].x/3.00000000E+00, gl_TexCoord[3].x/3.00000000E+00);
    _dist210240 = _TMP5 + _sample_offset10240;
    _a0276 = _TMP5 - _sample_offset10240;
    _dist310240 = abs(_a0276);
    _a0278 = _TMP5*_alpha_inv0240;
    _TMP17 = abs(_a0278);
    _TMP27 = pow(_TMP17.x, _beta0240.x);
    _TMP28 = pow(_TMP17.y, _beta0240.y);
    _TMP29 = pow(_TMP17.z, _beta0240.z);
    _TMP18 = vec3(_TMP27, _TMP28, _TMP29);
    _x0288 = -_TMP18;
    _TMP27 = pow(2.71828198E+00, _x0288.x);
    _TMP28 = pow(2.71828198E+00, _x0288.y);
    _TMP29 = pow(2.71828198E+00, _x0288.z);
    _TMP287 = vec3(_TMP27, _TMP28, _TMP29);
    _a0298 = _dist210240*_alpha_inv0240;
    _TMP19 = abs(_a0298);
    _TMP27 = pow(_TMP19.x, _beta0240.x);
    _TMP28 = pow(_TMP19.y, _beta0240.y);
    _TMP29 = pow(_TMP19.z, _beta0240.z);
    _TMP20 = vec3(_TMP27, _TMP28, _TMP29);
    _x0308 = -_TMP20;
    _TMP27 = pow(2.71828198E+00, _x0308.x);
    _TMP28 = pow(2.71828198E+00, _x0308.y);
    _TMP29 = pow(2.71828198E+00, _x0308.z);
    _TMP307 = vec3(_TMP27, _TMP28, _TMP29);
    _a0318 = _dist310240*_alpha_inv0240;
    _TMP21 = abs(_a0318);
    _TMP27 = pow(_TMP21.x, _beta0240.x);
    _TMP28 = pow(_TMP21.y, _beta0240.y);
    _TMP29 = pow(_TMP21.z, _beta0240.z);
    _TMP22 = vec3(_TMP27, _TMP28, _TMP29);
    _x0328 = -_TMP22;
    _TMP27 = pow(2.71828198E+00, _x0328.x);
    _TMP28 = pow(2.71828198E+00, _x0328.y);
    _TMP29 = pow(2.71828198E+00, _x0328.z);
    _TMP327 = vec3(_TMP27, _TMP28, _TMP29);
    _TMP237 = (_scale0240/3.00000000E+00)*(_TMP287 + _TMP307 + _TMP327);
    _scanline_intensity = _TMP135 + _TMP237;
    _a0338 = _dist22 + vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00);
    _b0338 = vec3( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00) - _dist22;
    _dist1or41 = _a0338 + _TMP117*(_b0338 - _a0338);
    _TMP23 = inversesqrt(2.00000000E+00);
    _TMP14 = 1.00000000E+00/_TMP23;
    _TMP27 = pow(_TMP9.x, _beam_spot_power);
    _TMP28 = pow(_TMP9.y, _beam_spot_power);
    _TMP29 = pow(_TMP9.z, _beam_spot_power);
    _TMP24 = vec3(_TMP27, _TMP28, _TMP29);
    _TMP15 = vec3(_beam_min_sigma, _beam_min_sigma, _beam_min_sigma) + _sigma_range3*_TMP24;
    _alpha0342 = _TMP14*_TMP15;
    _TMP27 = pow(_TMP9.x, _beam_shape_power);
    _TMP28 = pow(_TMP9.y, _beam_shape_power);
    _TMP29 = pow(_TMP9.z, _beam_shape_power);
    _TMP25 = vec3(_TMP27, _TMP28, _TMP29);
    _beta0342 = _beam_min_shape + _shape_range3*_TMP25;
    _alpha_inv0342 = vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00)/_alpha0342;
    _beta_inv0342 = vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00)/_beta0342;
    _sph0368 = _beta_inv0342 + vec3( 5.00000000E-01, 5.00000000E-01, 5.00000000E-01);
    _lanczos_sum0368 = vec3( 8.10911953E-01, 8.10911953E-01, 8.10911953E-01) + vec3( 4.80835468E-01, 4.80835468E-01, 4.80835468E-01)/(_beta_inv0342 + vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _base0368 = (_sph0368 + vec3( 1.12906826E+00, 1.12906826E+00, 1.12906826E+00))/vec3( 2.71828175E+00, 2.71828175E+00, 2.71828175E+00);
    _TMP27 = pow(_base0368.x, _sph0368.x);
    _TMP28 = pow(_base0368.y, _sph0368.y);
    _TMP29 = pow(_base0368.z, _sph0368.z);
    _TMP26 = vec3(_TMP27, _TMP28, _TMP29);
    _TMP16 = _TMP26*_lanczos_sum0368*_beta0342;
    _scale0342 = (((_TMP9.xyz*_beta0342)*5.00000000E-01)*_alpha_inv0342)/_TMP16;
    _sample_offset10342 = vec3(gl_TexCoord[3].x/3.00000000E+00, gl_TexCoord[3].x/3.00000000E+00, gl_TexCoord[3].x/3.00000000E+00);
    _dist210342 = _dist1or41 + _sample_offset10342;
    _a0378 = _dist1or41 - _sample_offset10342;
    _dist310342 = abs(_a0378);
    _a0380 = _dist1or41*_alpha_inv0342;
    _TMP17 = abs(_a0380);
    _TMP27 = pow(_TMP17.x, _beta0342.x);
    _TMP28 = pow(_TMP17.y, _beta0342.y);
    _TMP29 = pow(_TMP17.z, _beta0342.z);
    _TMP18 = vec3(_TMP27, _TMP28, _TMP29);
    _x0390 = -_TMP18;
    _TMP27 = pow(2.71828198E+00, _x0390.x);
    _TMP28 = pow(2.71828198E+00, _x0390.y);
    _TMP29 = pow(2.71828198E+00, _x0390.z);
    _TMP389 = vec3(_TMP27, _TMP28, _TMP29);
    _a0400 = _dist210342*_alpha_inv0342;
    _TMP19 = abs(_a0400);
    _TMP27 = pow(_TMP19.x, _beta0342.x);
    _TMP28 = pow(_TMP19.y, _beta0342.y);
    _TMP29 = pow(_TMP19.z, _beta0342.z);
    _TMP20 = vec3(_TMP27, _TMP28, _TMP29);
    _x0410 = -_TMP20;
    _TMP27 = pow(2.71828198E+00, _x0410.x);
    _TMP28 = pow(2.71828198E+00, _x0410.y);
    _TMP29 = pow(2.71828198E+00, _x0410.z);
    _TMP409 = vec3(_TMP27, _TMP28, _TMP29);
    _a0420 = _dist310342*_alpha_inv0342;
    _TMP21 = abs(_a0420);
    _TMP27 = pow(_TMP21.x, _beta0342.x);
    _TMP28 = pow(_TMP21.y, _beta0342.y);
    _TMP29 = pow(_TMP21.z, _beta0342.z);
    _TMP22 = vec3(_TMP27, _TMP28, _TMP29);
    _x0430 = -_TMP22;
    _TMP27 = pow(2.71828198E+00, _x0430.x);
    _TMP28 = pow(2.71828198E+00, _x0430.y);
    _TMP29 = pow(2.71828198E+00, _x0430.z);
    _TMP429 = vec3(_TMP27, _TMP28, _TMP29);
    _TMP339 = (_scale0342/3.00000000E+00)*(_TMP389 + _TMP409 + _TMP429);
    _scanline_intensity = _scanline_intensity + _TMP339;
    _TMP78 = _scanline_intensity*5.00000000E-01;
    _color0440 = vec4(_TMP78.x, _TMP78.y, _TMP78.z, 1.00000000E+00);
    gl_FragColor = _color0440;
    return;
} // main end
