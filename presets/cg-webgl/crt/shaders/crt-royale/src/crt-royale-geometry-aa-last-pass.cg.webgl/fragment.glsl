// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-geometry-aa-last-pass.cg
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
//var float geom_mode_runtime :  : _geom_mode_runtime : -1 : 1
//var float geom_radius :  : _geom_radius : -1 : 1
//var float geom_view_dist :  : _geom_view_dist : -1 : 1
//var float border_size :  : _border_size : -1 : 1
//var float border_darkness :  : _border_darkness : -1 : 1
//var float border_compress :  : _border_compress : -1 : 1
//var float2 VAR.tex_uv : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VAR.video_and_texture_size_inv : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float2 VAR.output_size_inv : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float3 VAR.eye_pos_local : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VAR.geom_aspect_and_overscan : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float3 VAR.global_to_local_row0 : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float3 VAR.global_to_local_row1 : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
//var float3 VAR.global_to_local_row2 : $vin.TEXCOORD7 : TEXCOORD7 : 0 : 1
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
    vec2 _output_size_inv3;
    vec3 _eye_pos_local4;
    vec4 _geom_aspect_and_overscan;
    vec3 _global_to_local_row0;
    vec3 _global_to_local_row1;
    vec3 _global_to_local_row2;
};

vec4 _ret_0;
vec3 _TMP14;
float _TMP45;
float _TMP44;
float _TMP43;
float _TMP12;
float _TMP11;
float _TMP10;
vec2 _TMP9;
vec4 _TMP8;
float _TMP56;
float _TMP55;
float _TMP54;
float _TMP53;
float _TMP52;
float _TMP51;
float _TMP60;
float _TMP61;
float _TMP128;
float _TMP127;
float _TMP126;
float _TMP125;
float _TMP124;
float _TMP123;
float _TMP122;
vec2 _TMP50;
float _TMP121;
bool _TMP1;
float _TMP30;
vec3 _TMP29;
vec3 _TMP28;
vec3 _TMP27;
float _TMP17;
float _TMP16;
vec3 _TMP26;
vec3 _TMP25;
vec3 _TMP24;
vec3 _TMP23;
vec3 _TMP22;
vec3 _TMP21;
float _TMP20;
float _TMP19;
float _TMP18;
vec3 _TMP4;
vec2 _TMP15;
vec2 _TMP47;
vec2 _TMP48;
float _TMP67;
float _TMP66;
float _TMP63;
float _TMP65;
float _TMP64;
vec2 _TMP71;
vec2 _TMP70;
float _TMP69;
float _TMP68;
vec3 _TMP59;
vec2 _TMP46;
float _TMP62;
float _TMP72;
float _TMP58;
float _TMP57;
uniform sampler2D _input_texture1;
uniform input _IN1;
vec2 _view_uv0146;
vec3 _view_vec_global0146;
vec2 _video_uv0146;
vec3 _normal10146;
vec3 _r0148;
vec3 _intersection_pos_local0156;
vec2 _TMP159;
float _a0160;
float _b_over_20160;
float _c0160;
float _discriminant0168;
float _solution00168;
vec2 _TMP173;
vec3 _cylinder_top_vec0174;
vec3 _top_to_eye_vec0174;
vec3 _axis_x_view0174;
vec3 _axis_x_top_to_eye0174;
float _a0174;
float _b_over_20174;
float _c0174;
float _discriminant0186;
float _solution00186;
vec3 _image_center_pos_local0194;
float _cp_len0194;
float _dp0194;
float _arc_len0194;
vec2 _square_uv_unit0194;
vec2 _square_uv0194;
vec2 _video_uv0194;
float _t30202;
float _t10202;
float _t00202;
float _t40202;
vec2 _v0216;
vec2 _signed_arc_len0222;
vec2 _video_uv0222;
vec2 _t30224;
vec2 _t10224;
vec2 _y0224;
vec2 _t00224;
vec2 _t40224;
float _signed_arc_len0238;
vec2 _square_uv0238;
vec2 _video_uv0238;
float _t30240;
float _t10240;
float _t00240;
float _t40240;
vec3 _view_vec_right_global0260;
vec3 _view_vec_down_global0260;
vec3 _right_pos0260;
vec3 _down_pos0260;
vec3 _object_right_vec0260;
vec3 _object_down_vec0260;
vec3 _TMP1390260[3];
vec3 _r0262;
vec3 _r0270;
vec3 _a0278;
vec3 _cotangent_unscaled0284;
vec3 _cobitangent_unscaled0284;
vec3 _tangent10284;
vec3 _bitangent10284;
vec3 _computed_normal0284;
float _inv_determinant0284;
vec3 _cotangent0284;
vec3 _cobitangent0284;
vec3 _b0302;
vec3 _b0310;
vec3 _C0330[3];
vec2 _TMP1340332[2];
vec2 _scale0332;
bvec2 _a0338;
vec3 _TMP339;
vec4 _ssd_fai0342;
vec2 _xy_step0342;
vec2 _xy_start_offset0342;
vec2 _xy_offset00342;
vec2 _xy_offset10342;
vec2 _xy_offset20342;
vec2 _xy_offset30342;
vec2 _xy_offset40342;
vec2 _xy_offset50342;
vec3 _w00342;
vec3 _w10342;
vec3 _w20342;
vec3 _w30342;
vec3 _w40342;
vec3 _w50342;
vec3 _half_sum0342;
vec3 _w_sum0342;
vec3 _w_sum_inv0342;
vec3 _sample00342;
vec3 _sample10342;
vec3 _sample20342;
vec3 _sample30342;
vec3 _sample40342;
vec3 _sample50342;
vec3 _sample60342;
vec3 _sample70342;
vec3 _sample80342;
vec3 _sample90342;
vec3 _sample100342;
vec2 _subpixel_support_radius_raw0345;
vec2 _subpixel_support_radius10345;
vec2 _final_axis_importance20345;
vec2 _subpixel_support_diam20345;
vec2 _b0351;
vec2 _offset_g0353;
vec2 _offset_r0353;
vec2 _offset_b0353;
float _abs_dist0357;
float _abs_dist0361;
float _abs_dist0365;
float _abs_dist0369;
float _abs_dist0373;
float _abs_dist0377;
vec2 _offset_g0381;
vec2 _offset_r0381;
vec2 _offset_b0381;
float _abs_dist0385;
float _abs_dist0389;
float _abs_dist0393;
float _abs_dist0397;
float _abs_dist0401;
float _abs_dist0405;
vec2 _offset_g0409;
vec2 _offset_r0409;
vec2 _offset_b0409;
float _abs_dist0413;
float _abs_dist0417;
float _abs_dist0421;
float _abs_dist0425;
float _abs_dist0429;
float _abs_dist0433;
vec2 _offset_g0437;
vec2 _offset_r0437;
vec2 _offset_b0437;
float _abs_dist0441;
float _abs_dist0445;
float _abs_dist0449;
float _abs_dist0453;
float _abs_dist0457;
float _abs_dist0461;
vec2 _offset_g0465;
vec2 _offset_r0465;
vec2 _offset_b0465;
float _abs_dist0469;
float _abs_dist0473;
float _abs_dist0477;
float _abs_dist0481;
float _abs_dist0485;
float _abs_dist0489;
vec2 _offset_g0493;
vec2 _offset_r0493;
vec2 _offset_b0493;
float _abs_dist0497;
float _abs_dist0501;
float _abs_dist0505;
float _abs_dist0509;
float _abs_dist0513;
float _abs_dist0517;
vec2 _r0523;
vec2 _r0529;
vec2 _r0535;
vec2 _r0541;
vec2 _r0547;
vec2 _r0553;
vec2 _s0559;
vec2 _s0567;
vec2 _s0575;
vec2 _s0583;
vec2 _s0591;
vec2 _s0599;
vec2 _s0607;
vec2 _s0615;
vec2 _s0623;
vec2 _s0631;
vec2 _s0639;
vec2 _s0647;
float _TMP660;
vec2 _edge_dists0661;
vec2 _border_penetration0661;
float _penetration_ratio0661;
float _border_escape_ratio0661;
float _border_dim_factor0661;
vec2 _b0663;
vec2 _a0665;
float _a0669;
vec4 _color0677;
vec3 _b0685;
vec2 _TMP692;
vec2 _TMP693;
vec4 _TMP694;
vec4 _TMP695;
uniform float _lcd_gamma;
uniform float _aa_cubic_c;
uniform float _geom_mode_runtime;
uniform float _geom_radius;
uniform float _geom_view_dist;
uniform float _border_size;
uniform float _border_darkness;
uniform float _border_compress;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _flat_video_uv1;
    vec2 _pixel_to_video_uv[2];
    vec2 _video_uv_no_geom_overscan;
    vec2 _video_uv5;
    vec2 _tex_uv3;
    vec3 _color2;
    vec3 _final_color;
    vec2 _TMP135[2];

    _flat_video_uv1 = gl_TexCoord[0].xy*_IN1._texture_size*gl_TexCoord[1].xy;
    if (_geom_mode_runtime > 5.00000000E-01) { // if begin
        _view_uv0146 = (_flat_video_uv1 - vec2( 5.00000000E-01, 5.00000000E-01))*gl_TexCoord[4].xy;
        _view_vec_global0146 = vec3(_view_uv0146.x, -_view_uv0146.y, -_geom_view_dist);
        _r0148.x = dot(gl_TexCoord[5].xyz, _view_vec_global0146);
        _r0148.y = dot(gl_TexCoord[6].xyz, _view_vec_global0146);
        _r0148.z = dot(gl_TexCoord[7].xyz, _view_vec_global0146);
        if (_geom_mode_runtime < 2.50000000E+00) { // if begin
            _a0160 = dot(_r0148, _r0148);
            _b_over_20160 = dot(_r0148, gl_TexCoord[3].xyz);
            _TMP57 = dot(gl_TexCoord[3].xyz, gl_TexCoord[3].xyz);
            _c0160 = _TMP57 - _geom_radius*_geom_radius;
            _discriminant0168 = _b_over_20160*_b_over_20160 - _a0160*_c0160;
            _TMP72 = inversesqrt(_discriminant0168);
            _TMP62 = 1.00000000E+00/_TMP72;
            _solution00168 = _c0160/(-_b_over_20160 + _TMP62);
            _TMP159 = vec2(_solution00168, _discriminant0168);
            _TMP46 = _TMP159;
        } else {
            _cylinder_top_vec0174 = vec3(0.00000000E+00, _geom_radius, 0.00000000E+00);
            _top_to_eye_vec0174 = gl_TexCoord[3].xyz - _cylinder_top_vec0174;
            _axis_x_view0174 = vec3( 1.00000000E+00, 0.00000000E+00, 0.00000000E+00)*_r0148.zxy - vec3( 0.00000000E+00, 0.00000000E+00, 1.00000000E+00)*_r0148.yzx;
            _axis_x_top_to_eye0174 = vec3( 1.00000000E+00, 0.00000000E+00, 0.00000000E+00)*_top_to_eye_vec0174.zxy - vec3( 0.00000000E+00, 0.00000000E+00, 1.00000000E+00)*_top_to_eye_vec0174.yzx;
            _a0174 = dot(_axis_x_view0174, _axis_x_view0174);
            _b_over_20174 = dot(_axis_x_top_to_eye0174, _axis_x_view0174);
            _TMP58 = dot(_axis_x_top_to_eye0174, _axis_x_top_to_eye0174);
            _c0174 = _TMP58 - _geom_radius*_geom_radius;
            _discriminant0186 = _b_over_20174*_b_over_20174 - _a0174*_c0174;
            _TMP72 = inversesqrt(_discriminant0186);
            _TMP62 = 1.00000000E+00/_TMP72;
            _solution00186 = _c0174/(-_b_over_20174 + _TMP62);
            _TMP173 = vec2(_solution00186, _discriminant0186);
            _TMP46 = _TMP173;
        } // end if
        _intersection_pos_local0156 = gl_TexCoord[3].xyz + _r0148*_TMP46.x;
        if (_TMP46.y > 4.99999989E-03) { // if begin
            if (_geom_mode_runtime < 1.50000000E+00) { // if begin
                _image_center_pos_local0194 = vec3(0.00000000E+00, 0.00000000E+00, _geom_radius);
                _TMP59 = _intersection_pos_local0156.yzx*_image_center_pos_local0194.zxy - _intersection_pos_local0156.zxy*_image_center_pos_local0194.yzx;
                _cp_len0194 = length(_TMP59);
                _dp0194 = dot(_intersection_pos_local0156, _image_center_pos_local0194);
                _t30202 = abs(_dp0194);
                _t10202 = abs(_cp_len0194);
                _t00202 = max(_t30202, _t10202);
                _t10202 = min(_t30202, _t10202);
                _t30202 = 1.00000000E+00/_t00202;
                _t30202 = _t10202*_t30202;
                _t40202 = _t30202*_t30202;
                _t00202 = -1.34804696E-02*_t40202 + 5.74773103E-02;
                _t00202 = _t00202*_t40202 - 1.21239103E-01;
                _t00202 = _t00202*_t40202 + 1.95635900E-01;
                _t00202 = _t00202*_t40202 - 3.32994610E-01;
                _t00202 = _t00202*_t40202 + 9.99995589E-01;
                _t30202 = _t00202*_t30202;
                _TMP64 = abs(_cp_len0194);
                _TMP65 = abs(_dp0194);
                if (_TMP64 > _TMP65) { // if begin
                    _TMP63 = 1.57079601E+00 - _t30202;
                } else {
                    _TMP63 = _t30202;
                } // end if
                if (_dp0194 < 0.00000000E+00) { // if begin
                    _TMP66 = 3.14159298E+00 - _TMP63;
                } else {
                    _TMP66 = _TMP63;
                } // end if
                if (_cp_len0194 < 0.00000000E+00) { // if begin
                    _TMP67 = -_TMP66;
                } else {
                    _TMP67 = _TMP66;
                } // end if
                _arc_len0194 = _TMP67*_geom_radius;
                _v0216 = vec2(_intersection_pos_local0156.x, -_intersection_pos_local0156.y);
                _TMP68 = dot(_v0216, _v0216);
                _TMP69 = inversesqrt(_TMP68);
                _square_uv_unit0194 = _TMP69*_v0216;
                _square_uv0194 = _arc_len0194*_square_uv_unit0194;
                _video_uv0194 = _square_uv0194/gl_TexCoord[4].xy;
                _TMP47 = _video_uv0194;
            } else {
                if (_geom_mode_runtime < 2.50000000E+00) { // if begin
                    _y0224 = vec2(_intersection_pos_local0156.x, -_intersection_pos_local0156.y);
                    _t30224 = abs(_intersection_pos_local0156.zz);
                    _t10224 = abs(_y0224);
                    _t00224 = max(_t30224, _t10224);
                    _t10224 = min(_t30224, _t10224);
                    _t30224 = vec2( 1.00000000E+00, 1.00000000E+00)/_t00224;
                    _t30224 = _t10224*_t30224;
                    _t40224 = _t30224*_t30224;
                    _t00224 = vec2( -1.34804696E-02, -1.34804696E-02)*_t40224 + vec2( 5.74773103E-02, 5.74773103E-02);
                    _t00224 = _t00224*_t40224 - vec2( 1.21239103E-01, 1.21239103E-01);
                    _t00224 = _t00224*_t40224 + vec2( 1.95635900E-01, 1.95635900E-01);
                    _t00224 = _t00224*_t40224 - vec2( 3.32994610E-01, 3.32994610E-01);
                    _t00224 = _t00224*_t40224 + vec2( 9.99995589E-01, 9.99995589E-01);
                    _t30224 = _t00224*_t30224;
                    _TMP70 = abs(_y0224);
                    _TMP71 = abs(_intersection_pos_local0156.zz);
                    _t30224 = vec2(_TMP70.x > _TMP71.x ? (vec2( 1.57079601E+00, 1.57079601E+00) - _t30224).x : _t30224.x, _TMP70.y > _TMP71.y ? (vec2( 1.57079601E+00, 1.57079601E+00) - _t30224).y : _t30224.y);
                    _t30224 = vec2(_intersection_pos_local0156.z < 0.00000000E+00 ? (vec2( 3.14159298E+00, 3.14159298E+00) - _t30224).x : _t30224.x, _intersection_pos_local0156.z < 0.00000000E+00 ? (vec2( 3.14159298E+00, 3.14159298E+00) - _t30224).y : _t30224.y);
                    _t30224 = vec2(_y0224.x < 0.00000000E+00 ? (-_t30224).x : _t30224.x, _y0224.y < 0.00000000E+00 ? (-_t30224).y : _t30224.y);
                    _signed_arc_len0222 = _t30224*_geom_radius;
                    _video_uv0222 = _signed_arc_len0222/gl_TexCoord[4].xy;
                    _TMP48 = _video_uv0222;
                } else {
                    _t30240 = abs(_intersection_pos_local0156.z);
                    _t10240 = abs(_intersection_pos_local0156.x);
                    _t00240 = max(_t30240, _t10240);
                    _t10240 = min(_t30240, _t10240);
                    _t30240 = 1.00000000E+00/_t00240;
                    _t30240 = _t10240*_t30240;
                    _t40240 = _t30240*_t30240;
                    _t00240 = -1.34804696E-02*_t40240 + 5.74773103E-02;
                    _t00240 = _t00240*_t40240 - 1.21239103E-01;
                    _t00240 = _t00240*_t40240 + 1.95635900E-01;
                    _t00240 = _t00240*_t40240 - 3.32994610E-01;
                    _t00240 = _t00240*_t40240 + 9.99995589E-01;
                    _t30240 = _t00240*_t30240;
                    _TMP64 = abs(_intersection_pos_local0156.x);
                    _TMP65 = abs(_intersection_pos_local0156.z);
                    if (_TMP64 > _TMP65) { // if begin
                        _TMP63 = 1.57079601E+00 - _t30240;
                    } else {
                        _TMP63 = _t30240;
                    } // end if
                    if (_intersection_pos_local0156.z < 0.00000000E+00) { // if begin
                        _TMP66 = 3.14159298E+00 - _TMP63;
                    } else {
                        _TMP66 = _TMP63;
                    } // end if
                    if (_intersection_pos_local0156.x < 0.00000000E+00) { // if begin
                        _TMP67 = -_TMP66;
                    } else {
                        _TMP67 = _TMP66;
                    } // end if
                    _signed_arc_len0238 = _TMP67*_geom_radius;
                    _square_uv0238 = vec2(_signed_arc_len0238, -_intersection_pos_local0156.y);
                    _video_uv0238 = _square_uv0238/gl_TexCoord[4].xy;
                    _TMP48 = _video_uv0238;
                } // end if
                _TMP47 = _TMP48;
            } // end if
            _TMP15 = _TMP47;
        } else {
            _TMP15 = vec2( 1.00000000E+00, 1.00000000E+00);
        } // end if
        _video_uv0146 = _TMP15 + vec2( 5.00000000E-01, 5.00000000E-01);
        if (_geom_mode_runtime < 2.50000000E+00) { // if begin
            _TMP4 = _intersection_pos_local0156;
        } else {
            _TMP4 = vec3(_intersection_pos_local0156.x, 0.00000000E+00, _intersection_pos_local0156.z);
        } // end if
        _TMP16 = dot(_TMP4, _TMP4);
        _TMP17 = inversesqrt(_TMP16);
        _normal10146 = _TMP17*_TMP4;
        _view_vec_right_global0260 = _view_vec_global0146 + vec3(gl_TexCoord[2].x, 0.00000000E+00, 0.00000000E+00);
        _view_vec_down_global0260 = _view_vec_global0146 + vec3(0.00000000E+00, -gl_TexCoord[2].y, 0.00000000E+00);
        _r0262.x = dot(gl_TexCoord[5].xyz, _view_vec_right_global0260);
        _r0262.y = dot(gl_TexCoord[6].xyz, _view_vec_right_global0260);
        _r0262.z = dot(gl_TexCoord[7].xyz, _view_vec_right_global0260);
        _r0270.x = dot(gl_TexCoord[5].xyz, _view_vec_down_global0260);
        _r0270.y = dot(gl_TexCoord[6].xyz, _view_vec_down_global0260);
        _r0270.z = dot(gl_TexCoord[7].xyz, _view_vec_down_global0260);
        _a0278 = _intersection_pos_local0156 - gl_TexCoord[3].xyz;
        _TMP18 = dot(_a0278, _normal10146);
        _TMP19 = dot(_r0262, _normal10146);
        _right_pos0260 = gl_TexCoord[3].xyz + (vec3(_TMP18, _TMP18, _TMP18)/_TMP19)*_r0262;
        _TMP20 = dot(_r0270, _normal10146);
        _down_pos0260 = gl_TexCoord[3].xyz + (vec3(_TMP18, _TMP18, _TMP18)/_TMP20)*_r0270;
        _object_right_vec0260 = _right_pos0260 - _intersection_pos_local0156;
        _object_down_vec0260 = _down_pos0260 - _intersection_pos_local0156;
        _TMP1390260[0] = vec3(_object_right_vec0260.x, _object_down_vec0260.x, 0.00000000E+00);
        _TMP1390260[1] = vec3(_object_right_vec0260.y, _object_down_vec0260.y, 0.00000000E+00);
        _TMP1390260[2] = vec3(_object_right_vec0260.z, _object_down_vec0260.z, 0.00000000E+00);
        if (_geom_mode_runtime < 1.50000000E+00) { // if begin
            _TMP21 = vec3( 1.00000000E+00, 0.00000000E+00, 0.00000000E+00)*_intersection_pos_local0156.zxy - vec3( 0.00000000E+00, 0.00000000E+00, 1.00000000E+00)*_intersection_pos_local0156.yzx;
            _TMP16 = dot(_TMP21, _TMP21);
            _TMP17 = inversesqrt(_TMP16);
            _TMP22 = _TMP17*_TMP21;
            _cotangent_unscaled0284 = _TMP22*gl_TexCoord[4].y;
            _TMP23 = vec3( 0.00000000E+00, 0.00000000E+00, 1.00000000E+00)*_intersection_pos_local0156.zxy - vec3( 0.00000000E+00, 1.00000000E+00, 0.00000000E+00)*_intersection_pos_local0156.yzx;
            _TMP16 = dot(_TMP23, _TMP23);
            _TMP17 = inversesqrt(_TMP16);
            _TMP24 = _TMP17*_TMP23;
            _cobitangent_unscaled0284 = _TMP24*gl_TexCoord[4].x;
        } else {
            if (_geom_mode_runtime < 2.50000000E+00) { // if begin
                _b0302 = vec3(_intersection_pos_local0156.x, 0.00000000E+00, _intersection_pos_local0156.z);
                _TMP25 = vec3( 1.00000000E+00, 0.00000000E+00, 0.00000000E+00)*_b0302.zxy - vec3( 0.00000000E+00, 0.00000000E+00, 1.00000000E+00)*_b0302.yzx;
                _TMP16 = dot(_TMP25, _TMP25);
                _TMP17 = inversesqrt(_TMP16);
                _TMP26 = _TMP17*_TMP25;
                _tangent10284 = _TMP26*gl_TexCoord[4].x;
                _b0310 = vec3(0.00000000E+00, _intersection_pos_local0156.y, _intersection_pos_local0156.z);
                _TMP27 = vec3( 0.00000000E+00, 0.00000000E+00, 1.00000000E+00)*_b0310.zxy - vec3( 0.00000000E+00, 1.00000000E+00, 0.00000000E+00)*_b0310.yzx;
                _TMP16 = dot(_TMP27, _TMP27);
                _TMP17 = inversesqrt(_TMP16);
                _TMP28 = _TMP17*_TMP27;
                _bitangent10284 = _TMP28*gl_TexCoord[4].y;
                _cotangent_unscaled0284 = _normal10146.yzx*_bitangent10284.zxy - _normal10146.zxy*_bitangent10284.yzx;
                _cobitangent_unscaled0284 = _tangent10284.yzx*_normal10146.zxy - _tangent10284.zxy*_normal10146.yzx;
            } else {
                _TMP29 = vec3( 1.00000000E+00, 0.00000000E+00, 0.00000000E+00)*_normal10146.zxy - vec3( 0.00000000E+00, 0.00000000E+00, 1.00000000E+00)*_normal10146.yzx;
                _cotangent_unscaled0284 = _TMP29*gl_TexCoord[4].y;
                _cobitangent_unscaled0284 = vec3(0.00000000E+00, -gl_TexCoord[4].x, 0.00000000E+00);
            } // end if
        } // end if
        _computed_normal0284 = _cobitangent_unscaled0284.yzx*_cotangent_unscaled0284.zxy - _cobitangent_unscaled0284.zxy*_cotangent_unscaled0284.yzx;
        _TMP30 = dot(_computed_normal0284, _computed_normal0284);
        _inv_determinant0284 = inversesqrt(_TMP30);
        _cotangent0284 = _cotangent_unscaled0284*_inv_determinant0284;
        _cobitangent0284 = _cobitangent_unscaled0284*_inv_determinant0284;
        _C0330[0] = _cotangent0284.x*_TMP1390260[0] + _cotangent0284.y*_TMP1390260[1] + _cotangent0284.z*_TMP1390260[2];
        _C0330[1] = _cobitangent0284.x*_TMP1390260[0] + _cobitangent0284.y*_TMP1390260[1] + _cobitangent0284.z*_TMP1390260[2];
        _TMP692.x = _C0330[0].x;
        _TMP692.y = _C0330[0].y;
        _TMP693.x = _C0330[1].x;
        _TMP693.y = _C0330[1].y;
        _pixel_to_video_uv[0] = _TMP692;
        _pixel_to_video_uv[1] = _TMP693;
        _video_uv_no_geom_overscan = _video_uv0146;
    } else {
        _video_uv_no_geom_overscan = _flat_video_uv1;
        _TMP135[0] = vec2(gl_TexCoord[2].x, 0.00000000E+00);
        _TMP135[1] = vec2(0.00000000E+00, gl_TexCoord[2].y);
        _pixel_to_video_uv[0] = _TMP135[0];
        _pixel_to_video_uv[1] = _TMP135[1];
    } // end if
    _video_uv5 = (_video_uv_no_geom_overscan - vec2( 5.00000000E-01, 5.00000000E-01))/gl_TexCoord[4].zw + vec2( 5.00000000E-01, 5.00000000E-01);
    _tex_uv3 = _video_uv5*_IN1._video_size*gl_TexCoord[1].zw;
    _scale0332 = (_IN1._video_size*gl_TexCoord[1].zw)/gl_TexCoord[4].zw;
    _TMP694.x = _pixel_to_video_uv[0].x;
    _TMP694.y = _pixel_to_video_uv[0].y;
    _TMP694.z = _pixel_to_video_uv[1].x;
    _TMP694.w = _pixel_to_video_uv[1].y;
    _TMP1340332[0] = (_TMP694*_scale0332.xxyy).xy;
    _TMP695.x = _pixel_to_video_uv[0].x;
    _TMP695.y = _pixel_to_video_uv[0].y;
    _TMP695.z = _pixel_to_video_uv[1].x;
    _TMP695.w = _pixel_to_video_uv[1].y;
    _TMP1340332[1] = (_TMP695*_scale0332.xxyy).zw;
    _a0338 = bvec2(gl_TexCoord[4].z != 1.00000000E+00, gl_TexCoord[4].w != 1.00000000E+00);
    _TMP1 = _a0338.x || _a0338.y;
    if (_geom_mode_runtime > 5.00000000E-01 || _TMP1) { // if begin
        _TMP121 = 1.00000000E+00 - 2.00000000E+00*_aa_cubic_c;
        _TMP122 = (1.20000000E+01 - 9.00000000E+00*_TMP121) - 6.00000000E+00*_aa_cubic_c;
        _TMP123 = -1.80000000E+01 + 1.20000000E+01*_TMP121 + 6.00000000E+00*_aa_cubic_c;
        _TMP124 = 6.00000000E+00 - 2.00000000E+00*_TMP121;
        _TMP125 = -_TMP121 - 6.00000000E+00*_aa_cubic_c;
        _TMP126 = 6.00000000E+00*_TMP121 + 3.00000000E+01*_aa_cubic_c;
        _TMP127 = -1.20000000E+01*_TMP121 - 4.80000000E+01*_aa_cubic_c;
        _TMP128 = 8.00000000E+00*_TMP121 + 2.40000000E+01*_aa_cubic_c;
        _TMP50 = abs(vec2( -3.33333343E-01, 0.00000000E+00));
        _subpixel_support_radius_raw0345 = vec2( 2.00000000E+00, 2.00000000E+00) + _TMP50;
        _b0351 = _subpixel_support_radius_raw0345*vec2( 1.00000000E+00, 0.00000000E+00);
        _subpixel_support_radius10345 = max(vec2( 5.00000000E-01, 5.00000000E-01), _b0351);
        _final_axis_importance20345 = (vec2( 1.00000000E+00, 0.00000000E+00)*_subpixel_support_radius_raw0345)/_subpixel_support_radius10345;
        _subpixel_support_diam20345 = 2.00000000E+00*_subpixel_support_radius10345;
        _ssd_fai0342 = vec4(_subpixel_support_diam20345.x, _subpixel_support_diam20345.y, _final_axis_importance20345.x, _final_axis_importance20345.y);
        _xy_step0342 = vec2( 8.33333358E-02, 8.33333358E-02)*_ssd_fai0342.xy;
        _xy_start_offset0342 = vec2( -5.50000000E+00, -5.50000000E+00)*_xy_step0342;
        _xy_offset00342 = _xy_start_offset0342 + vec2( 3.00000000E+00, 0.00000000E+00)*_xy_step0342;
        _xy_offset10342 = _xy_start_offset0342 + vec2( 9.00000000E+00, 1.00000000E+00)*_xy_step0342;
        _xy_offset20342 = _xy_start_offset0342 + vec2( 6.00000000E+00, 2.00000000E+00)*_xy_step0342;
        _xy_offset30342 = _xy_start_offset0342 + vec2( 1.00000000E+00, 3.00000000E+00)*_xy_step0342;
        _xy_offset40342 = _xy_start_offset0342 + vec2( 1.10000000E+01, 4.00000000E+00)*_xy_step0342;
        _xy_offset50342 = _xy_start_offset0342 + vec2( 4.00000000E+00, 5.00000000E+00)*_xy_step0342;
        _offset_g0353 = _xy_offset00342*_ssd_fai0342.zw;
        _offset_r0353 = _offset_g0353 - vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0342.zw;
        _offset_b0353 = _offset_g0353 + vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0342.zw;
        _abs_dist0357 = abs(_offset_r0353.x);
        if (_abs_dist0357 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0357 + _TMP123)*_abs_dist0357*_abs_dist0357 + _TMP124;
        } else {
            if (_abs_dist0357 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0357 + _TMP126)*_abs_dist0357 + _TMP127)*_abs_dist0357 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP51 = _TMP60/6.00000000E+00;
        _abs_dist0361 = abs(_offset_r0353.y);
        if (_abs_dist0361 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0361 + _TMP123)*_abs_dist0361*_abs_dist0361 + _TMP124;
        } else {
            if (_abs_dist0361 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0361 + _TMP126)*_abs_dist0361 + _TMP127)*_abs_dist0361 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP52 = _TMP60/6.00000000E+00;
        _abs_dist0365 = abs(_offset_g0353.x);
        if (_abs_dist0365 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0365 + _TMP123)*_abs_dist0365*_abs_dist0365 + _TMP124;
        } else {
            if (_abs_dist0365 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0365 + _TMP126)*_abs_dist0365 + _TMP127)*_abs_dist0365 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP53 = _TMP60/6.00000000E+00;
        _abs_dist0369 = abs(_offset_g0353.y);
        if (_abs_dist0369 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0369 + _TMP123)*_abs_dist0369*_abs_dist0369 + _TMP124;
        } else {
            if (_abs_dist0369 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0369 + _TMP126)*_abs_dist0369 + _TMP127)*_abs_dist0369 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP54 = _TMP60/6.00000000E+00;
        _abs_dist0373 = abs(_offset_b0353.x);
        if (_abs_dist0373 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0373 + _TMP123)*_abs_dist0373*_abs_dist0373 + _TMP124;
        } else {
            if (_abs_dist0373 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0373 + _TMP126)*_abs_dist0373 + _TMP127)*_abs_dist0373 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP55 = _TMP60/6.00000000E+00;
        _abs_dist0377 = abs(_offset_b0353.y);
        if (_abs_dist0377 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0377 + _TMP123)*_abs_dist0377*_abs_dist0377 + _TMP124;
        } else {
            if (_abs_dist0377 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0377 + _TMP126)*_abs_dist0377 + _TMP127)*_abs_dist0377 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP56 = _TMP60/6.00000000E+00;
        _w00342 = vec3(_TMP51*_TMP52, _TMP53*_TMP54, _TMP55*_TMP56);
        _offset_g0381 = _xy_offset10342*_ssd_fai0342.zw;
        _offset_r0381 = _offset_g0381 - vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0342.zw;
        _offset_b0381 = _offset_g0381 + vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0342.zw;
        _abs_dist0385 = abs(_offset_r0381.x);
        if (_abs_dist0385 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0385 + _TMP123)*_abs_dist0385*_abs_dist0385 + _TMP124;
        } else {
            if (_abs_dist0385 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0385 + _TMP126)*_abs_dist0385 + _TMP127)*_abs_dist0385 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP51 = _TMP60/6.00000000E+00;
        _abs_dist0389 = abs(_offset_r0381.y);
        if (_abs_dist0389 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0389 + _TMP123)*_abs_dist0389*_abs_dist0389 + _TMP124;
        } else {
            if (_abs_dist0389 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0389 + _TMP126)*_abs_dist0389 + _TMP127)*_abs_dist0389 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP52 = _TMP60/6.00000000E+00;
        _abs_dist0393 = abs(_offset_g0381.x);
        if (_abs_dist0393 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0393 + _TMP123)*_abs_dist0393*_abs_dist0393 + _TMP124;
        } else {
            if (_abs_dist0393 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0393 + _TMP126)*_abs_dist0393 + _TMP127)*_abs_dist0393 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP53 = _TMP60/6.00000000E+00;
        _abs_dist0397 = abs(_offset_g0381.y);
        if (_abs_dist0397 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0397 + _TMP123)*_abs_dist0397*_abs_dist0397 + _TMP124;
        } else {
            if (_abs_dist0397 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0397 + _TMP126)*_abs_dist0397 + _TMP127)*_abs_dist0397 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP54 = _TMP60/6.00000000E+00;
        _abs_dist0401 = abs(_offset_b0381.x);
        if (_abs_dist0401 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0401 + _TMP123)*_abs_dist0401*_abs_dist0401 + _TMP124;
        } else {
            if (_abs_dist0401 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0401 + _TMP126)*_abs_dist0401 + _TMP127)*_abs_dist0401 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP55 = _TMP60/6.00000000E+00;
        _abs_dist0405 = abs(_offset_b0381.y);
        if (_abs_dist0405 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0405 + _TMP123)*_abs_dist0405*_abs_dist0405 + _TMP124;
        } else {
            if (_abs_dist0405 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0405 + _TMP126)*_abs_dist0405 + _TMP127)*_abs_dist0405 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP56 = _TMP60/6.00000000E+00;
        _w10342 = vec3(_TMP51*_TMP52, _TMP53*_TMP54, _TMP55*_TMP56);
        _offset_g0409 = _xy_offset20342*_ssd_fai0342.zw;
        _offset_r0409 = _offset_g0409 - vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0342.zw;
        _offset_b0409 = _offset_g0409 + vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0342.zw;
        _abs_dist0413 = abs(_offset_r0409.x);
        if (_abs_dist0413 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0413 + _TMP123)*_abs_dist0413*_abs_dist0413 + _TMP124;
        } else {
            if (_abs_dist0413 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0413 + _TMP126)*_abs_dist0413 + _TMP127)*_abs_dist0413 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP51 = _TMP60/6.00000000E+00;
        _abs_dist0417 = abs(_offset_r0409.y);
        if (_abs_dist0417 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0417 + _TMP123)*_abs_dist0417*_abs_dist0417 + _TMP124;
        } else {
            if (_abs_dist0417 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0417 + _TMP126)*_abs_dist0417 + _TMP127)*_abs_dist0417 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP52 = _TMP60/6.00000000E+00;
        _abs_dist0421 = abs(_offset_g0409.x);
        if (_abs_dist0421 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0421 + _TMP123)*_abs_dist0421*_abs_dist0421 + _TMP124;
        } else {
            if (_abs_dist0421 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0421 + _TMP126)*_abs_dist0421 + _TMP127)*_abs_dist0421 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP53 = _TMP60/6.00000000E+00;
        _abs_dist0425 = abs(_offset_g0409.y);
        if (_abs_dist0425 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0425 + _TMP123)*_abs_dist0425*_abs_dist0425 + _TMP124;
        } else {
            if (_abs_dist0425 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0425 + _TMP126)*_abs_dist0425 + _TMP127)*_abs_dist0425 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP54 = _TMP60/6.00000000E+00;
        _abs_dist0429 = abs(_offset_b0409.x);
        if (_abs_dist0429 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0429 + _TMP123)*_abs_dist0429*_abs_dist0429 + _TMP124;
        } else {
            if (_abs_dist0429 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0429 + _TMP126)*_abs_dist0429 + _TMP127)*_abs_dist0429 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP55 = _TMP60/6.00000000E+00;
        _abs_dist0433 = abs(_offset_b0409.y);
        if (_abs_dist0433 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0433 + _TMP123)*_abs_dist0433*_abs_dist0433 + _TMP124;
        } else {
            if (_abs_dist0433 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0433 + _TMP126)*_abs_dist0433 + _TMP127)*_abs_dist0433 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP56 = _TMP60/6.00000000E+00;
        _w20342 = vec3(_TMP51*_TMP52, _TMP53*_TMP54, _TMP55*_TMP56);
        _offset_g0437 = _xy_offset30342*_ssd_fai0342.zw;
        _offset_r0437 = _offset_g0437 - vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0342.zw;
        _offset_b0437 = _offset_g0437 + vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0342.zw;
        _abs_dist0441 = abs(_offset_r0437.x);
        if (_abs_dist0441 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0441 + _TMP123)*_abs_dist0441*_abs_dist0441 + _TMP124;
        } else {
            if (_abs_dist0441 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0441 + _TMP126)*_abs_dist0441 + _TMP127)*_abs_dist0441 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP51 = _TMP60/6.00000000E+00;
        _abs_dist0445 = abs(_offset_r0437.y);
        if (_abs_dist0445 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0445 + _TMP123)*_abs_dist0445*_abs_dist0445 + _TMP124;
        } else {
            if (_abs_dist0445 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0445 + _TMP126)*_abs_dist0445 + _TMP127)*_abs_dist0445 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP52 = _TMP60/6.00000000E+00;
        _abs_dist0449 = abs(_offset_g0437.x);
        if (_abs_dist0449 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0449 + _TMP123)*_abs_dist0449*_abs_dist0449 + _TMP124;
        } else {
            if (_abs_dist0449 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0449 + _TMP126)*_abs_dist0449 + _TMP127)*_abs_dist0449 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP53 = _TMP60/6.00000000E+00;
        _abs_dist0453 = abs(_offset_g0437.y);
        if (_abs_dist0453 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0453 + _TMP123)*_abs_dist0453*_abs_dist0453 + _TMP124;
        } else {
            if (_abs_dist0453 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0453 + _TMP126)*_abs_dist0453 + _TMP127)*_abs_dist0453 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP54 = _TMP60/6.00000000E+00;
        _abs_dist0457 = abs(_offset_b0437.x);
        if (_abs_dist0457 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0457 + _TMP123)*_abs_dist0457*_abs_dist0457 + _TMP124;
        } else {
            if (_abs_dist0457 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0457 + _TMP126)*_abs_dist0457 + _TMP127)*_abs_dist0457 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP55 = _TMP60/6.00000000E+00;
        _abs_dist0461 = abs(_offset_b0437.y);
        if (_abs_dist0461 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0461 + _TMP123)*_abs_dist0461*_abs_dist0461 + _TMP124;
        } else {
            if (_abs_dist0461 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0461 + _TMP126)*_abs_dist0461 + _TMP127)*_abs_dist0461 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP56 = _TMP60/6.00000000E+00;
        _w30342 = vec3(_TMP51*_TMP52, _TMP53*_TMP54, _TMP55*_TMP56);
        _offset_g0465 = _xy_offset40342*_ssd_fai0342.zw;
        _offset_r0465 = _offset_g0465 - vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0342.zw;
        _offset_b0465 = _offset_g0465 + vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0342.zw;
        _abs_dist0469 = abs(_offset_r0465.x);
        if (_abs_dist0469 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0469 + _TMP123)*_abs_dist0469*_abs_dist0469 + _TMP124;
        } else {
            if (_abs_dist0469 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0469 + _TMP126)*_abs_dist0469 + _TMP127)*_abs_dist0469 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP51 = _TMP60/6.00000000E+00;
        _abs_dist0473 = abs(_offset_r0465.y);
        if (_abs_dist0473 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0473 + _TMP123)*_abs_dist0473*_abs_dist0473 + _TMP124;
        } else {
            if (_abs_dist0473 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0473 + _TMP126)*_abs_dist0473 + _TMP127)*_abs_dist0473 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP52 = _TMP60/6.00000000E+00;
        _abs_dist0477 = abs(_offset_g0465.x);
        if (_abs_dist0477 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0477 + _TMP123)*_abs_dist0477*_abs_dist0477 + _TMP124;
        } else {
            if (_abs_dist0477 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0477 + _TMP126)*_abs_dist0477 + _TMP127)*_abs_dist0477 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP53 = _TMP60/6.00000000E+00;
        _abs_dist0481 = abs(_offset_g0465.y);
        if (_abs_dist0481 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0481 + _TMP123)*_abs_dist0481*_abs_dist0481 + _TMP124;
        } else {
            if (_abs_dist0481 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0481 + _TMP126)*_abs_dist0481 + _TMP127)*_abs_dist0481 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP54 = _TMP60/6.00000000E+00;
        _abs_dist0485 = abs(_offset_b0465.x);
        if (_abs_dist0485 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0485 + _TMP123)*_abs_dist0485*_abs_dist0485 + _TMP124;
        } else {
            if (_abs_dist0485 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0485 + _TMP126)*_abs_dist0485 + _TMP127)*_abs_dist0485 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP55 = _TMP60/6.00000000E+00;
        _abs_dist0489 = abs(_offset_b0465.y);
        if (_abs_dist0489 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0489 + _TMP123)*_abs_dist0489*_abs_dist0489 + _TMP124;
        } else {
            if (_abs_dist0489 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0489 + _TMP126)*_abs_dist0489 + _TMP127)*_abs_dist0489 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP56 = _TMP60/6.00000000E+00;
        _w40342 = vec3(_TMP51*_TMP52, _TMP53*_TMP54, _TMP55*_TMP56);
        _offset_g0493 = _xy_offset50342*_ssd_fai0342.zw;
        _offset_r0493 = _offset_g0493 - vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0342.zw;
        _offset_b0493 = _offset_g0493 + vec2( -3.33333343E-01, 0.00000000E+00)*_ssd_fai0342.zw;
        _abs_dist0497 = abs(_offset_r0493.x);
        if (_abs_dist0497 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0497 + _TMP123)*_abs_dist0497*_abs_dist0497 + _TMP124;
        } else {
            if (_abs_dist0497 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0497 + _TMP126)*_abs_dist0497 + _TMP127)*_abs_dist0497 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP51 = _TMP60/6.00000000E+00;
        _abs_dist0501 = abs(_offset_r0493.y);
        if (_abs_dist0501 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0501 + _TMP123)*_abs_dist0501*_abs_dist0501 + _TMP124;
        } else {
            if (_abs_dist0501 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0501 + _TMP126)*_abs_dist0501 + _TMP127)*_abs_dist0501 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP52 = _TMP60/6.00000000E+00;
        _abs_dist0505 = abs(_offset_g0493.x);
        if (_abs_dist0505 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0505 + _TMP123)*_abs_dist0505*_abs_dist0505 + _TMP124;
        } else {
            if (_abs_dist0505 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0505 + _TMP126)*_abs_dist0505 + _TMP127)*_abs_dist0505 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP53 = _TMP60/6.00000000E+00;
        _abs_dist0509 = abs(_offset_g0493.y);
        if (_abs_dist0509 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0509 + _TMP123)*_abs_dist0509*_abs_dist0509 + _TMP124;
        } else {
            if (_abs_dist0509 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0509 + _TMP126)*_abs_dist0509 + _TMP127)*_abs_dist0509 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP54 = _TMP60/6.00000000E+00;
        _abs_dist0513 = abs(_offset_b0493.x);
        if (_abs_dist0513 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0513 + _TMP123)*_abs_dist0513*_abs_dist0513 + _TMP124;
        } else {
            if (_abs_dist0513 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0513 + _TMP126)*_abs_dist0513 + _TMP127)*_abs_dist0513 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP55 = _TMP60/6.00000000E+00;
        _abs_dist0517 = abs(_offset_b0493.y);
        if (_abs_dist0517 < 1.00000000E+00) { // if begin
            _TMP60 = (_TMP122*_abs_dist0517 + _TMP123)*_abs_dist0517*_abs_dist0517 + _TMP124;
        } else {
            if (_abs_dist0517 < 2.00000000E+00) { // if begin
                _TMP61 = ((_TMP125*_abs_dist0517 + _TMP126)*_abs_dist0517 + _TMP127)*_abs_dist0517 + _TMP128;
            } else {
                _TMP61 = 0.00000000E+00;
            } // end if
            _TMP60 = _TMP61;
        } // end if
        _TMP56 = _TMP60/6.00000000E+00;
        _w50342 = vec3(_TMP51*_TMP52, _TMP53*_TMP54, _TMP55*_TMP56);
        _half_sum0342 = _w00342 + _w10342 + _w20342 + _w30342 + _w40342 + _w50342;
        _w_sum0342 = _half_sum0342 + _half_sum0342.zyx;
        _w_sum_inv0342 = vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00)/_w_sum0342;
        _r0523.x = dot(_TMP1340332[0], _xy_offset00342);
        _r0523.y = dot(_TMP1340332[1], _xy_offset00342);
        _r0529.x = dot(_TMP1340332[0], _xy_offset10342);
        _r0529.y = dot(_TMP1340332[1], _xy_offset10342);
        _r0535.x = dot(_TMP1340332[0], _xy_offset20342);
        _r0535.y = dot(_TMP1340332[1], _xy_offset20342);
        _r0541.x = dot(_TMP1340332[0], _xy_offset30342);
        _r0541.y = dot(_TMP1340332[1], _xy_offset30342);
        _r0547.x = dot(_TMP1340332[0], _xy_offset40342);
        _r0547.y = dot(_TMP1340332[1], _xy_offset40342);
        _r0553.x = dot(_TMP1340332[0], _xy_offset50342);
        _r0553.y = dot(_TMP1340332[1], _xy_offset50342);
        _s0559 = _tex_uv3 + _r0523;
        _TMP8 = texture2D(_input_texture1, _s0559);
        _sample00342 = _TMP8.xyz;
        _s0567 = _tex_uv3 + _r0529;
        _TMP8 = texture2D(_input_texture1, _s0567);
        _sample10342 = _TMP8.xyz;
        _s0575 = _tex_uv3 + _r0535;
        _TMP8 = texture2D(_input_texture1, _s0575);
        _sample20342 = _TMP8.xyz;
        _s0583 = _tex_uv3 + _r0541;
        _TMP8 = texture2D(_input_texture1, _s0583);
        _sample30342 = _TMP8.xyz;
        _s0591 = _tex_uv3 + _r0547;
        _TMP8 = texture2D(_input_texture1, _s0591);
        _sample40342 = _TMP8.xyz;
        _s0599 = _tex_uv3 + _r0553;
        _TMP8 = texture2D(_input_texture1, _s0599);
        _sample50342 = _TMP8.xyz;
        _s0607 = _tex_uv3 - _r0553;
        _TMP8 = texture2D(_input_texture1, _s0607);
        _sample60342 = _TMP8.xyz;
        _s0615 = _tex_uv3 - _r0547;
        _TMP8 = texture2D(_input_texture1, _s0615);
        _sample70342 = _TMP8.xyz;
        _s0623 = _tex_uv3 - _r0541;
        _TMP8 = texture2D(_input_texture1, _s0623);
        _sample80342 = _TMP8.xyz;
        _s0631 = _tex_uv3 - _r0535;
        _TMP8 = texture2D(_input_texture1, _s0631);
        _sample90342 = _TMP8.xyz;
        _s0639 = _tex_uv3 - _r0529;
        _TMP8 = texture2D(_input_texture1, _s0639);
        _sample100342 = _TMP8.xyz;
        _s0647 = _tex_uv3 - _r0523;
        _TMP8 = texture2D(_input_texture1, _s0647);
        _TMP339 = _w_sum_inv0342*(_w00342*_sample00342 + _w10342*_sample10342 + _w20342*_sample20342 + _w30342*_sample30342 + _w40342*_sample40342 + _w50342*_sample50342 + _w50342.zyx*_sample60342 + _w40342.zyx*_sample70342 + _w30342.zyx*_sample80342 + _w20342.zyx*_sample90342 + _w10342.zyx*_sample100342 + _w00342.zyx*_TMP8.xyz);
        _color2 = _TMP339;
    } else {
        _TMP8 = texture2D(_input_texture1, _tex_uv3);
        _color2 = _TMP8.xyz;
    } // end if
    _b0663 = vec2( 1.00000000E+00, 1.00000000E+00) - _video_uv5;
    _TMP9 = min(_video_uv5, _b0663);
    _edge_dists0661 = _TMP9*gl_TexCoord[4].xy;
    _a0665 = vec2(_border_size, _border_size) - _edge_dists0661;
    _border_penetration0661 = max(_a0665, vec2( 0.00000000E+00, 0.00000000E+00));
    _TMP10 = length(_border_penetration0661);
    _penetration_ratio0661 = _TMP10/_border_size;
    _a0669 = 1.00000000E+00 - _penetration_ratio0661;
    _border_escape_ratio0661 = max(_a0669, 0.00000000E+00);
    _TMP11 = pow(_border_escape_ratio0661, _border_darkness);
    _TMP12 = max(1.00000000E+00, _border_compress);
    _border_dim_factor0661 = _TMP11*_TMP12;
    _TMP660 = min(_border_dim_factor0661, 1.00000000E+00);
    _final_color = _color2*_TMP660;
    _color0677 = vec4(_final_color.x, _final_color.y, _final_color.z, 1.00000000E+00);
    _b0685 = vec3(1.00000000E+00/_lcd_gamma, 1.00000000E+00/_lcd_gamma, 1.00000000E+00/_lcd_gamma);
    _TMP43 = pow(_color0677.x, _b0685.x);
    _TMP44 = pow(_color0677.y, _b0685.y);
    _TMP45 = pow(_color0677.z, _b0685.z);
    _TMP14 = vec3(_TMP43, _TMP44, _TMP45);
    _ret_0 = vec4(_TMP14.x, _TMP14.y, _TMP14.z, _color0677.w);
    gl_FragColor = _ret_0;
    return;
} // main end
