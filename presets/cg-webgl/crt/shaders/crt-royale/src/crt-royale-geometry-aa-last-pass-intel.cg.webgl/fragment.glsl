// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-geometry-aa-last-pass-intel.cg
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
//semantic aa_cubic_b
//semantic cubic_branch1_x3_coeff
//semantic cubic_branch1_x2_coeff
//semantic cubic_branch1_x0_coeff
//semantic cubic_branch2_x3_coeff
//semantic cubic_branch2_x2_coeff
//semantic cubic_branch2_x1_coeff
//semantic cubic_branch2_x0_coeff
//var sampler2D input_texture : TEXUNIT0 : _input_texture1 0 : 1 : 1
//var float2 IN.video_size :  : _IN1._video_size : 2 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float lcd_gamma :  : _lcd_gamma : -1 : 1
//var float aa_cubic_c :  : _aa_cubic_c : -1 : 1
//var float border_size :  : _border_size : -1 : 1
//var float border_darkness :  : _border_darkness : -1 : 1
//var float border_compress :  : _border_compress : -1 : 1
//var float2 VAR.tex_uv : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VAR.video_and_texture_size_inv : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float2 VAR.output_size_inv : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float3 VAR.eye_pos_local : $vin.TEXCOORD3 :  : 0 : 0
//var float4 VAR.geom_aspect_and_overscan : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float3 VAR.global_to_local_row0 : $vin.TEXCOORD5 :  : 0 : 0
//var float3 VAR.global_to_local_row1 : $vin.TEXCOORD6 :  : 0 : 0
//var float3 VAR.global_to_local_row2 : $vin.TEXCOORD7 :  : 0 : 0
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
    vec2 _tex_uv4;
    vec4 _video_and_texture_size_inv;
    vec2 _output_size_inv1;
    vec3 _eye_pos_local;
    vec4 _geom_aspect_and_overscan;
    vec3 _global_to_local_row0;
    vec3 _global_to_local_row1;
    vec3 _global_to_local_row2;
};

vec4 _ret_0;
vec3 _TMP12;
float _TMP27;
float _TMP26;
float _TMP25;
float _TMP10;
float _TMP9;
float _TMP8;
vec2 _TMP7;
vec4 _TMP6;
float _TMP35;
float _TMP34;
float _TMP33;
float _TMP32;
float _TMP31;
float _TMP30;
float _TMP36;
float _TMP37;
float _TMP93;
float _TMP92;
float _TMP91;
float _TMP90;
float _TMP89;
float _TMP88;
float _TMP87;
vec2 _TMP29;
float _TMP86;
uniform sampler2D _input_texture1;
uniform input _IN1;
vec2 _TMP990107[2];
vec2 _scale0107;
vec3 _TMP112;
vec4 _ssd_fai0115;
vec2 _xy_step0115;
vec2 _xy_start_offset0115;
vec2 _xy_offset00115;
vec2 _xy_offset10115;
vec2 _xy_offset20115;
vec2 _xy_offset30115;
vec2 _xy_offset40115;
vec2 _xy_offset50115;
vec3 _w00115;
vec3 _w10115;
vec3 _w20115;
vec3 _w30115;
vec3 _w40115;
vec3 _w50115;
vec3 _half_sum0115;
vec3 _w_sum0115;
vec3 _w_sum_inv0115;
vec3 _sample00115;
vec3 _sample10115;
vec3 _sample20115;
vec3 _sample30115;
vec3 _sample40115;
vec3 _sample50115;
vec3 _sample60115;
vec3 _sample70115;
vec3 _sample80115;
vec3 _sample90115;
vec3 _sample100115;
vec2 _subpixel_support_radius_raw0118;
vec2 _subpixel_support_radius10118;
vec2 _final_axis_importance20118;
vec2 _subpixel_support_diam20118;
vec2 _b0124;
vec2 _offset_g0126;
vec2 _offset_r0126;
vec2 _offset_b0126;
float _abs_dist0130;
float _abs_dist0134;
float _abs_dist0138;
float _abs_dist0142;
float _abs_dist0146;
float _abs_dist0150;
vec2 _offset_g0154;
vec2 _offset_r0154;
vec2 _offset_b0154;
float _abs_dist0158;
float _abs_dist0162;
float _abs_dist0166;
float _abs_dist0170;
float _abs_dist0174;
float _abs_dist0178;
vec2 _offset_g0182;
vec2 _offset_r0182;
vec2 _offset_b0182;
float _abs_dist0186;
float _abs_dist0190;
float _abs_dist0194;
float _abs_dist0198;
float _abs_dist0202;
float _abs_dist0206;
vec2 _offset_g0210;
vec2 _offset_r0210;
vec2 _offset_b0210;
float _abs_dist0214;
float _abs_dist0218;
float _abs_dist0222;
float _abs_dist0226;
float _abs_dist0230;
float _abs_dist0234;
vec2 _offset_g0238;
vec2 _offset_r0238;
vec2 _offset_b0238;
float _abs_dist0242;
float _abs_dist0246;
float _abs_dist0250;
float _abs_dist0254;
float _abs_dist0258;
float _abs_dist0262;
vec2 _offset_g0266;
vec2 _offset_r0266;
vec2 _offset_b0266;
float _abs_dist0270;
float _abs_dist0274;
float _abs_dist0278;
float _abs_dist0282;
float _abs_dist0286;
float _abs_dist0290;
vec2 _r0296;
vec2 _r0302;
vec2 _r0308;
vec2 _r0314;
vec2 _r0320;
vec2 _r0326;
vec2 _s0332;
vec2 _s0340;
vec2 _s0348;
vec2 _s0356;
vec2 _s0364;
vec2 _s0372;
vec2 _s0380;
vec2 _s0388;
vec2 _s0396;
vec2 _s0404;
vec2 _s0412;
vec2 _s0420;
bvec2 _a0434;
float _TMP435;
vec2 _edge_dists0436;
vec2 _border_penetration0436;
float _penetration_ratio0436;
float _border_escape_ratio0436;
float _border_dim_factor0436;
vec2 _b0438;
vec2 _a0440;
float _a0444;
vec4 _color0452;
vec3 _b0460;
vec4 _TMP467;
vec4 _TMP468;
uniform float _lcd_gamma;
uniform float _aa_cubic_c;
uniform float _border_size;
uniform float _border_darkness;
uniform float _border_compress;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _flat_video_uv;
    vec2 _video_uv1;
    vec2 _tex_uv3;
    vec3 _color2;
    vec3 _final_color;
    vec2 _TMP100[2];

    _flat_video_uv = gl_TexCoord[0].xy*_IN1._texture_size*gl_TexCoord[1].xy;
    _TMP100[0] = vec2(gl_TexCoord[2].x, 0.00000000E+00);
    _TMP100[1] = vec2(0.00000000E+00, gl_TexCoord[2].y);
    _video_uv1 = (_flat_video_uv - vec2( 5.00000000E-01, 5.00000000E-01))/gl_TexCoord[4].zw + vec2( 5.00000000E-01, 5.00000000E-01);
    _tex_uv3 = _video_uv1*_IN1._video_size*gl_TexCoord[1].zw;
    _scale0107 = (_IN1._video_size*gl_TexCoord[1].zw)/gl_TexCoord[4].zw;
    _TMP467.x = _TMP100[0].x;
    _TMP467.y = _TMP100[0].y;
    _TMP467.z = _TMP100[1].x;
    _TMP467.w = _TMP100[1].y;
    _TMP990107[0] = (_TMP467*_scale0107.xxyy).xy;
    _TMP468.x = _TMP100[0].x;
    _TMP468.y = _TMP100[0].y;
    _TMP468.z = _TMP100[1].x;
    _TMP468.w = _TMP100[1].y;
    _TMP990107[1] = (_TMP468*_scale0107.xxyy).zw;
    _a0434 = bvec2(gl_TexCoord[4].z != 1.00000000E+00, gl_TexCoord[4].w != 1.00000000E+00);
    if (_a0434.x || _a0434.y) { // if begin
        _TMP86 = 1.00000000E+00 - 2.00000000E+00*_aa_cubic_c;
        _TMP87 = (1.20000000E+01 - 9.00000000E+00*_TMP86) - 6.00000000E+00*_aa_cubic_c;
        _TMP88 = -1.80000000E+01 + 1.20000000E+01*_TMP86 + 6.00000000E+00*_aa_cubic_c;
        _TMP89 = 6.00000000E+00 - 2.00000000E+00*_TMP86;
        _TMP90 = -_TMP86 - 6.00000000E+00*_aa_cubic_c;
        _TMP91 = 6.00000000E+00*_TMP86 + 3.00000000E+01*_aa_cubic_c;
        _TMP92 = -1.20000000E+01*_TMP86 - 4.80000000E+01*_aa_cubic_c;
        _TMP93 = 8.00000000E+00*_TMP86 + 2.40000000E+01*_aa_cubic_c;
        _TMP29 = abs(vec2( -3.33333343E-01, 0.00000000E+00));
        _subpixel_support_radius_raw0118 = vec2( 2.00000000E+00, 2.00000000E+00) + _TMP29;
        _b0124 = _subpixel_support_radius_raw0118*vec2( 1.00000000E+00, 0.00000000E+00);
        _subpixel_support_radius10118 = max(vec2( 5.00000000E-01, 5.00000000E-01), _b0124);
        _final_axis_importance20118 = (vec2( 1.00000000E+00, 0.00000000E+00)*_subpixel_support_radius_raw0118)/_subpixel_support_radius10118;
        _subpixel_support_diam20118 = 2.00000000E+00*_subpixel_support_radius10118;
        _ssd_fai0115 = vec4(_subpixel_support_diam20118.x, _subpixel_support_diam20118.y, _final_axis_importance20118.x, _final_axis_importance20118.y);
        _xy_step0115 = vec2( 8.33333358E-02, 8.33333358E-02)*_ssd_fai0115.xy;
        _xy_start_offset0115 = vec2( -5.50000000E+00, -5.50000000E+00)*_xy_step0115;
        _xy_offset00115 = _xy_start_offset0115 + vec2( 3.00000000E+00, 0.00000000E+00)*_xy_step0115;
        _xy_offset10115 = _xy_start_offset0115 + vec2( 9.00000000E+00, 1.00000000E+00)*_xy_step0115;
        _xy_offset20115 = _xy_start_offset0115 + vec2( 6.00000000E+00, 2.00000000E+00)*_xy_step0115;
        _xy_offset30115 = _xy_start_offset0115 + vec2( 1.00000000E+00, 3.00000000E+00)*_xy_step0115;
        _xy_offset40115 = _xy_start_offset0115 + vec2( 1.10000000E+01, 4.00000000E+00)*_xy_step0115;
        _xy_offset50115 = _xy_start_offset0115 + vec2( 4.00000000E+00, 5.00000000E+00)*_xy_step0115;
        _offset_g0126 = _xy_offset00115*_ssd_fai0115.zw;
        _offset_r0126 = _offset_g0126 - vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0115.zw;
        _offset_b0126 = _offset_g0126 + vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0115.zw;
        _abs_dist0130 = abs(_offset_r0126.x);
        if (_abs_dist0130 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0130 + _TMP88)*_abs_dist0130*_abs_dist0130 + _TMP89;
        } else {
            if (_abs_dist0130 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0130 + _TMP91)*_abs_dist0130 + _TMP92)*_abs_dist0130 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP30 = _TMP36/6.00000000E+00;
        _abs_dist0134 = abs(_offset_r0126.y);
        if (_abs_dist0134 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0134 + _TMP88)*_abs_dist0134*_abs_dist0134 + _TMP89;
        } else {
            if (_abs_dist0134 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0134 + _TMP91)*_abs_dist0134 + _TMP92)*_abs_dist0134 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP31 = _TMP36/6.00000000E+00;
        _abs_dist0138 = abs(_offset_g0126.x);
        if (_abs_dist0138 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0138 + _TMP88)*_abs_dist0138*_abs_dist0138 + _TMP89;
        } else {
            if (_abs_dist0138 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0138 + _TMP91)*_abs_dist0138 + _TMP92)*_abs_dist0138 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP32 = _TMP36/6.00000000E+00;
        _abs_dist0142 = abs(_offset_g0126.y);
        if (_abs_dist0142 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0142 + _TMP88)*_abs_dist0142*_abs_dist0142 + _TMP89;
        } else {
            if (_abs_dist0142 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0142 + _TMP91)*_abs_dist0142 + _TMP92)*_abs_dist0142 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP33 = _TMP36/6.00000000E+00;
        _abs_dist0146 = abs(_offset_b0126.x);
        if (_abs_dist0146 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0146 + _TMP88)*_abs_dist0146*_abs_dist0146 + _TMP89;
        } else {
            if (_abs_dist0146 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0146 + _TMP91)*_abs_dist0146 + _TMP92)*_abs_dist0146 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP34 = _TMP36/6.00000000E+00;
        _abs_dist0150 = abs(_offset_b0126.y);
        if (_abs_dist0150 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0150 + _TMP88)*_abs_dist0150*_abs_dist0150 + _TMP89;
        } else {
            if (_abs_dist0150 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0150 + _TMP91)*_abs_dist0150 + _TMP92)*_abs_dist0150 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP35 = _TMP36/6.00000000E+00;
        _w00115 = vec3(_TMP30*_TMP31, _TMP32*_TMP33, _TMP34*_TMP35);
        _offset_g0154 = _xy_offset10115*_ssd_fai0115.zw;
        _offset_r0154 = _offset_g0154 - vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0115.zw;
        _offset_b0154 = _offset_g0154 + vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0115.zw;
        _abs_dist0158 = abs(_offset_r0154.x);
        if (_abs_dist0158 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0158 + _TMP88)*_abs_dist0158*_abs_dist0158 + _TMP89;
        } else {
            if (_abs_dist0158 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0158 + _TMP91)*_abs_dist0158 + _TMP92)*_abs_dist0158 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP30 = _TMP36/6.00000000E+00;
        _abs_dist0162 = abs(_offset_r0154.y);
        if (_abs_dist0162 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0162 + _TMP88)*_abs_dist0162*_abs_dist0162 + _TMP89;
        } else {
            if (_abs_dist0162 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0162 + _TMP91)*_abs_dist0162 + _TMP92)*_abs_dist0162 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP31 = _TMP36/6.00000000E+00;
        _abs_dist0166 = abs(_offset_g0154.x);
        if (_abs_dist0166 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0166 + _TMP88)*_abs_dist0166*_abs_dist0166 + _TMP89;
        } else {
            if (_abs_dist0166 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0166 + _TMP91)*_abs_dist0166 + _TMP92)*_abs_dist0166 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP32 = _TMP36/6.00000000E+00;
        _abs_dist0170 = abs(_offset_g0154.y);
        if (_abs_dist0170 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0170 + _TMP88)*_abs_dist0170*_abs_dist0170 + _TMP89;
        } else {
            if (_abs_dist0170 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0170 + _TMP91)*_abs_dist0170 + _TMP92)*_abs_dist0170 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP33 = _TMP36/6.00000000E+00;
        _abs_dist0174 = abs(_offset_b0154.x);
        if (_abs_dist0174 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0174 + _TMP88)*_abs_dist0174*_abs_dist0174 + _TMP89;
        } else {
            if (_abs_dist0174 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0174 + _TMP91)*_abs_dist0174 + _TMP92)*_abs_dist0174 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP34 = _TMP36/6.00000000E+00;
        _abs_dist0178 = abs(_offset_b0154.y);
        if (_abs_dist0178 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0178 + _TMP88)*_abs_dist0178*_abs_dist0178 + _TMP89;
        } else {
            if (_abs_dist0178 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0178 + _TMP91)*_abs_dist0178 + _TMP92)*_abs_dist0178 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP35 = _TMP36/6.00000000E+00;
        _w10115 = vec3(_TMP30*_TMP31, _TMP32*_TMP33, _TMP34*_TMP35);
        _offset_g0182 = _xy_offset20115*_ssd_fai0115.zw;
        _offset_r0182 = _offset_g0182 - vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0115.zw;
        _offset_b0182 = _offset_g0182 + vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0115.zw;
        _abs_dist0186 = abs(_offset_r0182.x);
        if (_abs_dist0186 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0186 + _TMP88)*_abs_dist0186*_abs_dist0186 + _TMP89;
        } else {
            if (_abs_dist0186 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0186 + _TMP91)*_abs_dist0186 + _TMP92)*_abs_dist0186 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP30 = _TMP36/6.00000000E+00;
        _abs_dist0190 = abs(_offset_r0182.y);
        if (_abs_dist0190 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0190 + _TMP88)*_abs_dist0190*_abs_dist0190 + _TMP89;
        } else {
            if (_abs_dist0190 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0190 + _TMP91)*_abs_dist0190 + _TMP92)*_abs_dist0190 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP31 = _TMP36/6.00000000E+00;
        _abs_dist0194 = abs(_offset_g0182.x);
        if (_abs_dist0194 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0194 + _TMP88)*_abs_dist0194*_abs_dist0194 + _TMP89;
        } else {
            if (_abs_dist0194 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0194 + _TMP91)*_abs_dist0194 + _TMP92)*_abs_dist0194 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP32 = _TMP36/6.00000000E+00;
        _abs_dist0198 = abs(_offset_g0182.y);
        if (_abs_dist0198 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0198 + _TMP88)*_abs_dist0198*_abs_dist0198 + _TMP89;
        } else {
            if (_abs_dist0198 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0198 + _TMP91)*_abs_dist0198 + _TMP92)*_abs_dist0198 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP33 = _TMP36/6.00000000E+00;
        _abs_dist0202 = abs(_offset_b0182.x);
        if (_abs_dist0202 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0202 + _TMP88)*_abs_dist0202*_abs_dist0202 + _TMP89;
        } else {
            if (_abs_dist0202 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0202 + _TMP91)*_abs_dist0202 + _TMP92)*_abs_dist0202 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP34 = _TMP36/6.00000000E+00;
        _abs_dist0206 = abs(_offset_b0182.y);
        if (_abs_dist0206 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0206 + _TMP88)*_abs_dist0206*_abs_dist0206 + _TMP89;
        } else {
            if (_abs_dist0206 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0206 + _TMP91)*_abs_dist0206 + _TMP92)*_abs_dist0206 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP35 = _TMP36/6.00000000E+00;
        _w20115 = vec3(_TMP30*_TMP31, _TMP32*_TMP33, _TMP34*_TMP35);
        _offset_g0210 = _xy_offset30115*_ssd_fai0115.zw;
        _offset_r0210 = _offset_g0210 - vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0115.zw;
        _offset_b0210 = _offset_g0210 + vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0115.zw;
        _abs_dist0214 = abs(_offset_r0210.x);
        if (_abs_dist0214 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0214 + _TMP88)*_abs_dist0214*_abs_dist0214 + _TMP89;
        } else {
            if (_abs_dist0214 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0214 + _TMP91)*_abs_dist0214 + _TMP92)*_abs_dist0214 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP30 = _TMP36/6.00000000E+00;
        _abs_dist0218 = abs(_offset_r0210.y);
        if (_abs_dist0218 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0218 + _TMP88)*_abs_dist0218*_abs_dist0218 + _TMP89;
        } else {
            if (_abs_dist0218 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0218 + _TMP91)*_abs_dist0218 + _TMP92)*_abs_dist0218 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP31 = _TMP36/6.00000000E+00;
        _abs_dist0222 = abs(_offset_g0210.x);
        if (_abs_dist0222 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0222 + _TMP88)*_abs_dist0222*_abs_dist0222 + _TMP89;
        } else {
            if (_abs_dist0222 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0222 + _TMP91)*_abs_dist0222 + _TMP92)*_abs_dist0222 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP32 = _TMP36/6.00000000E+00;
        _abs_dist0226 = abs(_offset_g0210.y);
        if (_abs_dist0226 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0226 + _TMP88)*_abs_dist0226*_abs_dist0226 + _TMP89;
        } else {
            if (_abs_dist0226 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0226 + _TMP91)*_abs_dist0226 + _TMP92)*_abs_dist0226 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP33 = _TMP36/6.00000000E+00;
        _abs_dist0230 = abs(_offset_b0210.x);
        if (_abs_dist0230 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0230 + _TMP88)*_abs_dist0230*_abs_dist0230 + _TMP89;
        } else {
            if (_abs_dist0230 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0230 + _TMP91)*_abs_dist0230 + _TMP92)*_abs_dist0230 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP34 = _TMP36/6.00000000E+00;
        _abs_dist0234 = abs(_offset_b0210.y);
        if (_abs_dist0234 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0234 + _TMP88)*_abs_dist0234*_abs_dist0234 + _TMP89;
        } else {
            if (_abs_dist0234 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0234 + _TMP91)*_abs_dist0234 + _TMP92)*_abs_dist0234 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP35 = _TMP36/6.00000000E+00;
        _w30115 = vec3(_TMP30*_TMP31, _TMP32*_TMP33, _TMP34*_TMP35);
        _offset_g0238 = _xy_offset40115*_ssd_fai0115.zw;
        _offset_r0238 = _offset_g0238 - vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0115.zw;
        _offset_b0238 = _offset_g0238 + vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0115.zw;
        _abs_dist0242 = abs(_offset_r0238.x);
        if (_abs_dist0242 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0242 + _TMP88)*_abs_dist0242*_abs_dist0242 + _TMP89;
        } else {
            if (_abs_dist0242 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0242 + _TMP91)*_abs_dist0242 + _TMP92)*_abs_dist0242 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP30 = _TMP36/6.00000000E+00;
        _abs_dist0246 = abs(_offset_r0238.y);
        if (_abs_dist0246 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0246 + _TMP88)*_abs_dist0246*_abs_dist0246 + _TMP89;
        } else {
            if (_abs_dist0246 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0246 + _TMP91)*_abs_dist0246 + _TMP92)*_abs_dist0246 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP31 = _TMP36/6.00000000E+00;
        _abs_dist0250 = abs(_offset_g0238.x);
        if (_abs_dist0250 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0250 + _TMP88)*_abs_dist0250*_abs_dist0250 + _TMP89;
        } else {
            if (_abs_dist0250 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0250 + _TMP91)*_abs_dist0250 + _TMP92)*_abs_dist0250 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP32 = _TMP36/6.00000000E+00;
        _abs_dist0254 = abs(_offset_g0238.y);
        if (_abs_dist0254 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0254 + _TMP88)*_abs_dist0254*_abs_dist0254 + _TMP89;
        } else {
            if (_abs_dist0254 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0254 + _TMP91)*_abs_dist0254 + _TMP92)*_abs_dist0254 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP33 = _TMP36/6.00000000E+00;
        _abs_dist0258 = abs(_offset_b0238.x);
        if (_abs_dist0258 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0258 + _TMP88)*_abs_dist0258*_abs_dist0258 + _TMP89;
        } else {
            if (_abs_dist0258 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0258 + _TMP91)*_abs_dist0258 + _TMP92)*_abs_dist0258 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP34 = _TMP36/6.00000000E+00;
        _abs_dist0262 = abs(_offset_b0238.y);
        if (_abs_dist0262 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0262 + _TMP88)*_abs_dist0262*_abs_dist0262 + _TMP89;
        } else {
            if (_abs_dist0262 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0262 + _TMP91)*_abs_dist0262 + _TMP92)*_abs_dist0262 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP35 = _TMP36/6.00000000E+00;
        _w40115 = vec3(_TMP30*_TMP31, _TMP32*_TMP33, _TMP34*_TMP35);
        _offset_g0266 = _xy_offset50115*_ssd_fai0115.zw;
        _offset_r0266 = _offset_g0266 - vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0115.zw;
        _offset_b0266 = _offset_g0266 + vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0115.zw;
        _abs_dist0270 = abs(_offset_r0266.x);
        if (_abs_dist0270 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0270 + _TMP88)*_abs_dist0270*_abs_dist0270 + _TMP89;
        } else {
            if (_abs_dist0270 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0270 + _TMP91)*_abs_dist0270 + _TMP92)*_abs_dist0270 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP30 = _TMP36/6.00000000E+00;
        _abs_dist0274 = abs(_offset_r0266.y);
        if (_abs_dist0274 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0274 + _TMP88)*_abs_dist0274*_abs_dist0274 + _TMP89;
        } else {
            if (_abs_dist0274 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0274 + _TMP91)*_abs_dist0274 + _TMP92)*_abs_dist0274 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP31 = _TMP36/6.00000000E+00;
        _abs_dist0278 = abs(_offset_g0266.x);
        if (_abs_dist0278 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0278 + _TMP88)*_abs_dist0278*_abs_dist0278 + _TMP89;
        } else {
            if (_abs_dist0278 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0278 + _TMP91)*_abs_dist0278 + _TMP92)*_abs_dist0278 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP32 = _TMP36/6.00000000E+00;
        _abs_dist0282 = abs(_offset_g0266.y);
        if (_abs_dist0282 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0282 + _TMP88)*_abs_dist0282*_abs_dist0282 + _TMP89;
        } else {
            if (_abs_dist0282 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0282 + _TMP91)*_abs_dist0282 + _TMP92)*_abs_dist0282 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP33 = _TMP36/6.00000000E+00;
        _abs_dist0286 = abs(_offset_b0266.x);
        if (_abs_dist0286 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0286 + _TMP88)*_abs_dist0286*_abs_dist0286 + _TMP89;
        } else {
            if (_abs_dist0286 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0286 + _TMP91)*_abs_dist0286 + _TMP92)*_abs_dist0286 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP34 = _TMP36/6.00000000E+00;
        _abs_dist0290 = abs(_offset_b0266.y);
        if (_abs_dist0290 < 1.00000000E+00) { // if begin
            _TMP36 = (_TMP87*_abs_dist0290 + _TMP88)*_abs_dist0290*_abs_dist0290 + _TMP89;
        } else {
            if (_abs_dist0290 < 2.00000000E+00) { // if begin
                _TMP37 = ((_TMP90*_abs_dist0290 + _TMP91)*_abs_dist0290 + _TMP92)*_abs_dist0290 + _TMP93;
            } else {
                _TMP37 = 0.00000000E+00;
            } // end if
            _TMP36 = _TMP37;
        } // end if
        _TMP35 = _TMP36/6.00000000E+00;
        _w50115 = vec3(_TMP30*_TMP31, _TMP32*_TMP33, _TMP34*_TMP35);
        _half_sum0115 = _w00115 + _w10115 + _w20115 + _w30115 + _w40115 + _w50115;
        _w_sum0115 = _half_sum0115 + _half_sum0115.zyx;
        _w_sum_inv0115 = vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00)/_w_sum0115;
        _r0296.x = dot(_TMP990107[0], _xy_offset00115);
        _r0296.y = dot(_TMP990107[1], _xy_offset00115);
        _r0302.x = dot(_TMP990107[0], _xy_offset10115);
        _r0302.y = dot(_TMP990107[1], _xy_offset10115);
        _r0308.x = dot(_TMP990107[0], _xy_offset20115);
        _r0308.y = dot(_TMP990107[1], _xy_offset20115);
        _r0314.x = dot(_TMP990107[0], _xy_offset30115);
        _r0314.y = dot(_TMP990107[1], _xy_offset30115);
        _r0320.x = dot(_TMP990107[0], _xy_offset40115);
        _r0320.y = dot(_TMP990107[1], _xy_offset40115);
        _r0326.x = dot(_TMP990107[0], _xy_offset50115);
        _r0326.y = dot(_TMP990107[1], _xy_offset50115);
        _s0332 = _tex_uv3 + _r0296;
        _TMP6 = texture2D(_input_texture1, _s0332);
        _sample00115 = _TMP6.xyz;
        _s0340 = _tex_uv3 + _r0302;
        _TMP6 = texture2D(_input_texture1, _s0340);
        _sample10115 = _TMP6.xyz;
        _s0348 = _tex_uv3 + _r0308;
        _TMP6 = texture2D(_input_texture1, _s0348);
        _sample20115 = _TMP6.xyz;
        _s0356 = _tex_uv3 + _r0314;
        _TMP6 = texture2D(_input_texture1, _s0356);
        _sample30115 = _TMP6.xyz;
        _s0364 = _tex_uv3 + _r0320;
        _TMP6 = texture2D(_input_texture1, _s0364);
        _sample40115 = _TMP6.xyz;
        _s0372 = _tex_uv3 + _r0326;
        _TMP6 = texture2D(_input_texture1, _s0372);
        _sample50115 = _TMP6.xyz;
        _s0380 = _tex_uv3 - _r0326;
        _TMP6 = texture2D(_input_texture1, _s0380);
        _sample60115 = _TMP6.xyz;
        _s0388 = _tex_uv3 - _r0320;
        _TMP6 = texture2D(_input_texture1, _s0388);
        _sample70115 = _TMP6.xyz;
        _s0396 = _tex_uv3 - _r0314;
        _TMP6 = texture2D(_input_texture1, _s0396);
        _sample80115 = _TMP6.xyz;
        _s0404 = _tex_uv3 - _r0308;
        _TMP6 = texture2D(_input_texture1, _s0404);
        _sample90115 = _TMP6.xyz;
        _s0412 = _tex_uv3 - _r0302;
        _TMP6 = texture2D(_input_texture1, _s0412);
        _sample100115 = _TMP6.xyz;
        _s0420 = _tex_uv3 - _r0296;
        _TMP6 = texture2D(_input_texture1, _s0420);
        _TMP112 = _w_sum_inv0115*(_w00115*_sample00115 + _w10115*_sample10115 + _w20115*_sample20115 + _w30115*_sample30115 + _w40115*_sample40115 + _w50115*_sample50115 + _w50115.zyx*_sample60115 + _w40115.zyx*_sample70115 + _w30115.zyx*_sample80115 + _w20115.zyx*_sample90115 + _w10115.zyx*_sample100115 + _w00115.zyx*_TMP6.xyz);
        _color2 = _TMP112;
    } else {
        _TMP6 = texture2D(_input_texture1, _tex_uv3);
        _color2 = _TMP6.xyz;
    } // end if
    _b0438 = vec2( 1.00000000E+00, 1.00000000E+00) - _video_uv1;
    _TMP7 = min(_video_uv1, _b0438);
    _edge_dists0436 = _TMP7*gl_TexCoord[4].xy;
    _a0440 = vec2(_border_size, _border_size) - _edge_dists0436;
    _border_penetration0436 = max(_a0440, vec2( 0.00000000E+00, 0.00000000E+00));
    _TMP8 = length(_border_penetration0436);
    _penetration_ratio0436 = _TMP8/_border_size;
    _a0444 = 1.00000000E+00 - _penetration_ratio0436;
    _border_escape_ratio0436 = max(_a0444, 0.00000000E+00);
    _TMP9 = pow(_border_escape_ratio0436, _border_darkness);
    _TMP10 = max(1.00000000E+00, _border_compress);
    _border_dim_factor0436 = _TMP9*_TMP10;
    _TMP435 = min(_border_dim_factor0436, 1.00000000E+00);
    _final_color = _color2*_TMP435;
    _color0452 = vec4(_final_color.x, _final_color.y, _final_color.z, 1.00000000E+00);
    _b0460 = vec3(1.00000000E+00/_lcd_gamma, 1.00000000E+00/_lcd_gamma, 1.00000000E+00/_lcd_gamma);
    _TMP25 = pow(_color0452.x, _b0460.x);
    _TMP26 = pow(_color0452.y, _b0460.y);
    _TMP27 = pow(_color0452.z, _b0460.z);
    _TMP12 = vec3(_TMP25, _TMP26, _TMP27);
    _ret_0 = vec4(_TMP12.x, _TMP12.y, _TMP12.z, _color0452.w);
    gl_FragColor = _ret_0;
    return;
} // main end
