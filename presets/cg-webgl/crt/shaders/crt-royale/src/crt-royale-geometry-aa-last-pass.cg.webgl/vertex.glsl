// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-geometry-aa-last-pass.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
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
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float2 IN.video_size :  : _IN1._video_size : 4 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 4 : 1
//var float2 IN.output_size :  : _IN1._output_size : 4 : 1
//var float IN.frame_count :  :  : 4 : 0
//var float IN.frame_direction :  :  : 4 : 0
//var float IN.frame_rotation :  :  : 4 : 0
//var float geom_mode_runtime :  : _geom_mode_runtime : -1 : 1
//var float geom_radius :  : _geom_radius : -1 : 1
//var float geom_view_dist :  : _geom_view_dist : -1 : 1
//var float geom_tilt_angle_x :  : _geom_tilt_angle_x : -1 : 1
//var float geom_tilt_angle_y :  : _geom_tilt_angle_y : -1 : 1
//var float geom_overscan_x :  : _geom_overscan_x : -1 : 1
//var float geom_overscan_y :  : _geom_overscan_y : -1 : 1
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 color : $vin.COLOR :  : 1 : 0
//var float2 tex_uv : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float2 main_vertex.tex_uv : $vout.TEXCOORD0 : TEX0 : -1 : 1
//var float4 main_vertex.video_and_texture_size_inv : $vout.TEXCOORD1 : TEX1 : -1 : 1
//var float2 main_vertex.output_size_inv : $vout.TEXCOORD2 : TEX2 : -1 : 1
//var float3 main_vertex.eye_pos_local : $vout.TEXCOORD3 : TEX3 : -1 : 1
//var float4 main_vertex.geom_aspect_and_overscan : $vout.TEXCOORD4 : TEX4 : -1 : 1
//var float3 main_vertex.global_to_local_row0 : $vout.TEXCOORD5 : TEX5 : -1 : 1
//var float3 main_vertex.global_to_local_row1 : $vout.TEXCOORD6 : TEX6 : -1 : 1
//var float3 main_vertex.global_to_local_row2 : $vout.TEXCOORD7 : TEX7 : -1 : 1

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
    vec4 _position2;
    vec2 _tex_uv2;
    vec4 _video_and_texture_size_inv;
    vec2 _output_size_inv;
    vec3 _eye_pos_local;
    vec4 _geom_aspect_and_overscan;
    vec3 _global_to_local_row0;
    vec3 _global_to_local_row1;
    vec3 _global_to_local_row2;
};

vec3 _TMP25;
float _TMP34;
float _TMP33;
float _TMP32;
float _TMP31;
vec3 _TMP29;
vec3 _TMP30;
float _TMP41;
float _TMP40;
float _TMP39;
float _TMP35;
vec2 _TMP38;
float _TMP8;
float _TMP7;
float _TMP37;
float _TMP36;
float _TMP27;
float _TMP26;
vec3 _TMP14;
float _TMP15;
float _TMP13;
float _TMP12;
float _TMP11;
float _TMP28;
float _TMP10;
float _TMP9;
uniform vec4 _modelViewProj1[4];
uniform input _IN1;
vec4 _r0109;
float _geom_clamped_aspect_ratio0119;
vec2 _geom_aspect0119;
vec2 _v0123;
vec3 _high_view0147;
vec3 _low_view0147;
float _len_sq0147;
float _fov0147;
float _eye_z_spherical0147;
float _num_negative_z_coords0147;
float _negate0153;
float _x0153;
float _ret0153;
float _a0157;
float _a0163;
float _arc_len0169;
float _angle_from_image_center0169;
float _z_pos0169;
vec3 _intersection_pos_local0169;
vec2 _angle_from_image_center0181;
vec2 _xy_pos0181;
float _z_pos0181;
float _a0191;
float _angle_from_image_center0195;
float _x_pos0195;
float _z_pos0195;
vec3 _intersection_pos_local0195;
vec3 _r0201;
vec2 _square_uv0211;
vec2 _square_uv_unit0211;
float _arc_len0211;
float _angle_from_image_center0211;
float _xy_dist_from_sphere_center0211;
vec2 _xy_pos0211;
float _z_pos0211;
vec3 _intersection_pos_local0211;
vec2 _square_uv0223;
vec2 _angle_from_image_center0223;
vec2 _xy_pos0223;
float _z_pos0223;
float _a0233;
vec2 _square_uv0237;
float _angle_from_image_center0237;
float _x_pos0237;
float _z_pos0237;
vec3 _intersection_pos_local0237;
vec3 _r0243;
vec2 _square_uv0253;
vec2 _square_uv_unit0253;
float _arc_len0253;
float _angle_from_image_center0253;
float _xy_dist_from_sphere_center0253;
vec2 _xy_pos0253;
float _z_pos0253;
vec3 _intersection_pos_local0253;
vec2 _square_uv0265;
vec2 _angle_from_image_center0265;
vec2 _xy_pos0265;
float _z_pos0265;
float _a0275;
vec2 _square_uv0279;
float _angle_from_image_center0279;
float _x_pos0279;
float _z_pos0279;
vec3 _intersection_pos_local0279;
vec3 _r0285;
vec2 _square_uv0295;
vec2 _square_uv_unit0295;
float _arc_len0295;
float _angle_from_image_center0295;
float _xy_dist_from_sphere_center0295;
vec2 _xy_pos0295;
float _z_pos0295;
vec3 _intersection_pos_local0295;
vec2 _square_uv0307;
vec2 _angle_from_image_center0307;
vec2 _xy_pos0307;
float _z_pos0307;
float _a0317;
vec2 _square_uv0321;
float _angle_from_image_center0321;
float _x_pos0321;
float _z_pos0321;
vec3 _intersection_pos_local0321;
vec3 _r0327;
vec2 _square_uv0337;
vec2 _square_uv_unit0337;
float _arc_len0337;
float _angle_from_image_center0337;
float _xy_dist_from_sphere_center0337;
vec2 _xy_pos0337;
float _z_pos0337;
vec3 _intersection_pos_local0337;
vec2 _square_uv0349;
vec2 _angle_from_image_center0349;
vec2 _xy_pos0349;
float _z_pos0349;
float _a0359;
vec2 _square_uv0363;
float _angle_from_image_center0363;
float _x_pos0363;
float _z_pos0363;
vec3 _intersection_pos_local0363;
vec3 _r0369;
vec2 _square_uv0379;
vec2 _square_uv_unit0379;
float _arc_len0379;
float _angle_from_image_center0379;
float _xy_dist_from_sphere_center0379;
vec2 _xy_pos0379;
float _z_pos0379;
vec3 _intersection_pos_local0379;
vec2 _square_uv0391;
vec2 _angle_from_image_center0391;
vec2 _xy_pos0391;
float _z_pos0391;
float _a0401;
vec2 _square_uv0405;
float _angle_from_image_center0405;
float _x_pos0405;
float _z_pos0405;
vec3 _intersection_pos_local0405;
vec3 _r0411;
vec2 _square_uv0421;
vec2 _square_uv_unit0421;
float _arc_len0421;
float _angle_from_image_center0421;
float _xy_dist_from_sphere_center0421;
vec2 _xy_pos0421;
float _z_pos0421;
vec3 _intersection_pos_local0421;
vec2 _square_uv0433;
vec2 _angle_from_image_center0433;
vec2 _xy_pos0433;
float _z_pos0433;
float _a0443;
vec2 _square_uv0447;
float _angle_from_image_center0447;
float _x_pos0447;
float _z_pos0447;
vec3 _intersection_pos_local0447;
vec3 _r0453;
vec2 _square_uv0463;
vec2 _square_uv_unit0463;
float _arc_len0463;
float _angle_from_image_center0463;
float _xy_dist_from_sphere_center0463;
vec2 _xy_pos0463;
float _z_pos0463;
vec3 _intersection_pos_local0463;
vec2 _square_uv0475;
vec2 _angle_from_image_center0475;
vec2 _xy_pos0475;
float _z_pos0475;
float _a0485;
vec2 _square_uv0489;
float _angle_from_image_center0489;
float _x_pos0489;
float _z_pos0489;
vec3 _intersection_pos_local0489;
vec3 _r0495;
vec2 _square_uv0505;
vec2 _square_uv_unit0505;
float _arc_len0505;
float _angle_from_image_center0505;
float _xy_dist_from_sphere_center0505;
vec2 _xy_pos0505;
float _z_pos0505;
vec3 _intersection_pos_local0505;
vec2 _square_uv0517;
vec2 _angle_from_image_center0517;
vec2 _xy_pos0517;
float _z_pos0517;
float _a0527;
vec2 _square_uv0531;
float _angle_from_image_center0531;
float _x_pos0531;
float _z_pos0531;
vec3 _intersection_pos_local0531;
vec3 _r0537;
vec3 _eyespace_coords10545[9];
vec3 _eye_pos0545;
float _abs_radius10545;
vec2 _offset_dr_min10545;
vec2 _offset_ul_max10545;
vec2 _offset_dr10545;
vec2 _offset_ul10545;
vec2 _center_offset10545;
float _offset_z_max10545;
vec3 _eyespace_xyz_flipy10545;
vec4 _offset_zzzz10545;
vec3 _r0563;
vec3 _TMP570;
vec3 _TMP571;
vec3 _TMP572;
vec3 _TMP573;
vec3 _TMP574;
vec3 _TMP575;
uniform float _geom_mode_runtime;
uniform float _geom_radius;
uniform float _geom_view_dist;
uniform float _geom_tilt_angle_x;
uniform float _geom_tilt_angle_y;
uniform float _geom_overscan_x;
uniform float _geom_overscan_y;

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    float _viewport_aspect_ratio;
    vec2 _geom_overscan;
    vec2 _geom_tilt_angle;
    vec2 _sin_tilt;
    vec2 _cos_tilt;
    vec3 _TMP99[3];

    _r0109.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0109.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0109.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0109.w = dot(_modelViewProj1[3], gl_Vertex);
    _OUT._video_and_texture_size_inv = vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00)/vec4(_IN1._video_size.x, _IN1._video_size.y, _IN1._texture_size.x, _IN1._texture_size.y);
    _OUT._output_size_inv = vec2( 1.00000000E+00, 1.00000000E+00)/_IN1._output_size;
    _viewport_aspect_ratio = _IN1._output_size.x/_IN1._output_size.y;
    _geom_clamped_aspect_ratio0119 = min(_viewport_aspect_ratio, 1.33333337E+00);
    _v0123 = vec2(_geom_clamped_aspect_ratio0119, 1.00000000E+00);
    _TMP26 = dot(_v0123, _v0123);
    _TMP27 = inversesqrt(_TMP26);
    _geom_aspect0119 = _TMP27*_v0123;
    _geom_overscan = vec2(_geom_overscan_x, _geom_overscan_y);
    _OUT._geom_aspect_and_overscan = vec4(_geom_aspect0119.x, _geom_aspect0119.y, _geom_overscan.x, _geom_overscan.y);
    _geom_tilt_angle = vec2(_geom_tilt_angle_x, _geom_tilt_angle_y);
    _TMP7 = sin(_geom_tilt_angle.x);
    _TMP8 = sin(_geom_tilt_angle.y);
    _sin_tilt = vec2(_TMP7, _TMP8);
    _TMP9 = cos(_geom_tilt_angle.x);
    _TMP10 = cos(_geom_tilt_angle.y);
    _cos_tilt = vec2(_TMP9, _TMP10);
    _TMP99[0] = vec3(_cos_tilt.x, _sin_tilt.y*_sin_tilt.x, _cos_tilt.y*_sin_tilt.x);
    _TMP99[1] = vec3(0.00000000E+00, _cos_tilt.y, -_sin_tilt.y);
    _TMP99[2] = vec3(-_sin_tilt.x, _sin_tilt.y*_cos_tilt.x, _cos_tilt.y*_cos_tilt.x);
    _high_view0147 = vec3(0.00000000E+00, _geom_aspect0119.y, -_geom_view_dist);
    _low_view0147 = _high_view0147*vec3( 1.00000000E+00, -1.00000000E+00, 1.00000000E+00);
    _len_sq0147 = dot(_high_view0147, _high_view0147);
    _TMP11 = dot(_high_view0147, _low_view0147);
    _x0153 = _TMP11/_len_sq0147;
    _negate0153 = float((_x0153 < 0.00000000E+00));
    _x0153 = abs(_x0153);
    _ret0153 = -1.87292993E-02*_x0153;
    _ret0153 = _ret0153 + 7.42610022E-02;
    _ret0153 = _ret0153*_x0153;
    _ret0153 = _ret0153 - 2.12114394E-01;
    _ret0153 = _ret0153*_x0153;
    _ret0153 = _ret0153 + 1.57072902E+00;
    _a0157 = 1.00000000E+00 - _x0153;
    _TMP35 = inversesqrt(_a0157);
    _TMP28 = 1.00000000E+00/_TMP35;
    _ret0153 = _ret0153*_TMP28;
    _ret0153 = _ret0153 - 2.00000000E+00*_negate0153*_ret0153;
    _TMP12 = _negate0153*3.14159298E+00 + _ret0153;
    _fov0147 = abs(_TMP12);
    _a0163 = _fov0147*5.00000000E-01;
    _TMP13 = sin(_a0163);
    _eye_z_spherical0147 = _geom_radius/_TMP13;
    if (_geom_mode_runtime < 2.50000000E+00) { // if begin
        _TMP14 = vec3(0.00000000E+00, 0.00000000E+00, _eye_z_spherical0147);
    } else {
        _TMP15 = max(_geom_view_dist, _eye_z_spherical0147);
        _TMP14 = vec3(0.00000000E+00, 0.00000000E+00, _TMP15);
    } // end if
    if (_geom_mode_runtime < 1.50000000E+00) { // if begin
        _arc_len0169 = 0.00000000E+00/0.00000000E+00;
        _angle_from_image_center0169 = _arc_len0169/_geom_radius;
        _TMP37 = cos(_angle_from_image_center0169);
        _z_pos0169 = _TMP37*_geom_radius;
        _intersection_pos_local0169 = vec3(0.00000000E+00, -0.00000000E+00, _z_pos0169);
        _TMP29 = _intersection_pos_local0169;
    } else {
        if (_geom_mode_runtime < 2.50000000E+00) { // if begin
            _angle_from_image_center0181 = vec2( 0.00000000E+00, 0.00000000E+00)/_geom_radius;
            _TMP7 = sin(_angle_from_image_center0181.x);
            _TMP8 = sin(_angle_from_image_center0181.y);
            _TMP38 = vec2(_TMP7, _TMP8);
            _xy_pos0181 = _TMP38*_geom_radius;
            _TMP39 = dot(_xy_pos0181, _xy_pos0181);
            _a0191 = _geom_radius*_geom_radius - _TMP39;
            _TMP35 = inversesqrt(_a0191);
            _z_pos0181 = 1.00000000E+00/_TMP35;
            _TMP30 = vec3(_xy_pos0181.x, -_xy_pos0181.y, _z_pos0181);
        } else {
            _angle_from_image_center0195 = 0.00000000E+00/_geom_radius;
            _TMP40 = sin(_angle_from_image_center0195);
            _x_pos0195 = _TMP40*_geom_radius;
            _TMP41 = cos(_angle_from_image_center0195);
            _z_pos0195 = _TMP41*_geom_radius;
            _intersection_pos_local0195 = vec3(_x_pos0195, -0.00000000E+00, _z_pos0195);
            _TMP30 = _intersection_pos_local0195;
        } // end if
        _TMP29 = _TMP30;
    } // end if
    _r0201.x = dot(_TMP99[0], _TMP29);
    _r0201.y = dot(_TMP99[1], _TMP29);
    _r0201.z = dot(_TMP99[2], _TMP29);
    if (_geom_mode_runtime < 1.50000000E+00) { // if begin
        _square_uv0211 = vec2( 0.00000000E+00, -5.00000000E-01)*_geom_aspect0119;
        _TMP26 = dot(_square_uv0211, _square_uv0211);
        _TMP27 = inversesqrt(_TMP26);
        _square_uv_unit0211 = _TMP27*_square_uv0211;
        _arc_len0211 = _square_uv0211.y/_square_uv_unit0211.y;
        _angle_from_image_center0211 = _arc_len0211/_geom_radius;
        _TMP36 = sin(_angle_from_image_center0211);
        _xy_dist_from_sphere_center0211 = _TMP36*_geom_radius;
        _xy_pos0211 = _xy_dist_from_sphere_center0211*_square_uv_unit0211;
        _TMP37 = cos(_angle_from_image_center0211);
        _z_pos0211 = _TMP37*_geom_radius;
        _intersection_pos_local0211 = vec3(_xy_pos0211.x, -_xy_pos0211.y, _z_pos0211);
        _TMP29 = _intersection_pos_local0211;
    } else {
        if (_geom_mode_runtime < 2.50000000E+00) { // if begin
            _square_uv0223 = vec2( 0.00000000E+00, -5.00000000E-01)*_geom_aspect0119;
            _angle_from_image_center0223 = _square_uv0223/_geom_radius;
            _TMP7 = sin(_angle_from_image_center0223.x);
            _TMP8 = sin(_angle_from_image_center0223.y);
            _TMP38 = vec2(_TMP7, _TMP8);
            _xy_pos0223 = _TMP38*_geom_radius;
            _TMP39 = dot(_xy_pos0223, _xy_pos0223);
            _a0233 = _geom_radius*_geom_radius - _TMP39;
            _TMP35 = inversesqrt(_a0233);
            _z_pos0223 = 1.00000000E+00/_TMP35;
            _TMP30 = vec3(_xy_pos0223.x, -_xy_pos0223.y, _z_pos0223);
        } else {
            _square_uv0237 = vec2( 0.00000000E+00, -5.00000000E-01)*_geom_aspect0119;
            _angle_from_image_center0237 = _square_uv0237.x/_geom_radius;
            _TMP40 = sin(_angle_from_image_center0237);
            _x_pos0237 = _TMP40*_geom_radius;
            _TMP41 = cos(_angle_from_image_center0237);
            _z_pos0237 = _TMP41*_geom_radius;
            _intersection_pos_local0237 = vec3(_x_pos0237, -_square_uv0237.y, _z_pos0237);
            _TMP30 = _intersection_pos_local0237;
        } // end if
        _TMP29 = _TMP30;
    } // end if
    _r0243.x = dot(_TMP99[0], _TMP29);
    _r0243.y = dot(_TMP99[1], _TMP29);
    _r0243.z = dot(_TMP99[2], _TMP29);
    if (_geom_mode_runtime < 1.50000000E+00) { // if begin
        _square_uv0253 = vec2( 0.00000000E+00, 5.00000000E-01)*_geom_aspect0119;
        _TMP26 = dot(_square_uv0253, _square_uv0253);
        _TMP27 = inversesqrt(_TMP26);
        _square_uv_unit0253 = _TMP27*_square_uv0253;
        _arc_len0253 = _square_uv0253.y/_square_uv_unit0253.y;
        _angle_from_image_center0253 = _arc_len0253/_geom_radius;
        _TMP36 = sin(_angle_from_image_center0253);
        _xy_dist_from_sphere_center0253 = _TMP36*_geom_radius;
        _xy_pos0253 = _xy_dist_from_sphere_center0253*_square_uv_unit0253;
        _TMP37 = cos(_angle_from_image_center0253);
        _z_pos0253 = _TMP37*_geom_radius;
        _intersection_pos_local0253 = vec3(_xy_pos0253.x, -_xy_pos0253.y, _z_pos0253);
        _TMP29 = _intersection_pos_local0253;
    } else {
        if (_geom_mode_runtime < 2.50000000E+00) { // if begin
            _square_uv0265 = vec2( 0.00000000E+00, 5.00000000E-01)*_geom_aspect0119;
            _angle_from_image_center0265 = _square_uv0265/_geom_radius;
            _TMP7 = sin(_angle_from_image_center0265.x);
            _TMP8 = sin(_angle_from_image_center0265.y);
            _TMP38 = vec2(_TMP7, _TMP8);
            _xy_pos0265 = _TMP38*_geom_radius;
            _TMP39 = dot(_xy_pos0265, _xy_pos0265);
            _a0275 = _geom_radius*_geom_radius - _TMP39;
            _TMP35 = inversesqrt(_a0275);
            _z_pos0265 = 1.00000000E+00/_TMP35;
            _TMP30 = vec3(_xy_pos0265.x, -_xy_pos0265.y, _z_pos0265);
        } else {
            _square_uv0279 = vec2( 0.00000000E+00, 5.00000000E-01)*_geom_aspect0119;
            _angle_from_image_center0279 = _square_uv0279.x/_geom_radius;
            _TMP40 = sin(_angle_from_image_center0279);
            _x_pos0279 = _TMP40*_geom_radius;
            _TMP41 = cos(_angle_from_image_center0279);
            _z_pos0279 = _TMP41*_geom_radius;
            _intersection_pos_local0279 = vec3(_x_pos0279, -_square_uv0279.y, _z_pos0279);
            _TMP30 = _intersection_pos_local0279;
        } // end if
        _TMP29 = _TMP30;
    } // end if
    _r0285.x = dot(_TMP99[0], _TMP29);
    _r0285.y = dot(_TMP99[1], _TMP29);
    _r0285.z = dot(_TMP99[2], _TMP29);
    if (_geom_mode_runtime < 1.50000000E+00) { // if begin
        _square_uv0295 = vec2( -5.00000000E-01, 0.00000000E+00)*_geom_aspect0119;
        _TMP26 = dot(_square_uv0295, _square_uv0295);
        _TMP27 = inversesqrt(_TMP26);
        _square_uv_unit0295 = _TMP27*_square_uv0295;
        _arc_len0295 = _square_uv0295.y/_square_uv_unit0295.y;
        _angle_from_image_center0295 = _arc_len0295/_geom_radius;
        _TMP36 = sin(_angle_from_image_center0295);
        _xy_dist_from_sphere_center0295 = _TMP36*_geom_radius;
        _xy_pos0295 = _xy_dist_from_sphere_center0295*_square_uv_unit0295;
        _TMP37 = cos(_angle_from_image_center0295);
        _z_pos0295 = _TMP37*_geom_radius;
        _intersection_pos_local0295 = vec3(_xy_pos0295.x, -_xy_pos0295.y, _z_pos0295);
        _TMP29 = _intersection_pos_local0295;
    } else {
        if (_geom_mode_runtime < 2.50000000E+00) { // if begin
            _square_uv0307 = vec2( -5.00000000E-01, 0.00000000E+00)*_geom_aspect0119;
            _angle_from_image_center0307 = _square_uv0307/_geom_radius;
            _TMP7 = sin(_angle_from_image_center0307.x);
            _TMP8 = sin(_angle_from_image_center0307.y);
            _TMP38 = vec2(_TMP7, _TMP8);
            _xy_pos0307 = _TMP38*_geom_radius;
            _TMP39 = dot(_xy_pos0307, _xy_pos0307);
            _a0317 = _geom_radius*_geom_radius - _TMP39;
            _TMP35 = inversesqrt(_a0317);
            _z_pos0307 = 1.00000000E+00/_TMP35;
            _TMP30 = vec3(_xy_pos0307.x, -_xy_pos0307.y, _z_pos0307);
        } else {
            _square_uv0321 = vec2( -5.00000000E-01, 0.00000000E+00)*_geom_aspect0119;
            _angle_from_image_center0321 = _square_uv0321.x/_geom_radius;
            _TMP40 = sin(_angle_from_image_center0321);
            _x_pos0321 = _TMP40*_geom_radius;
            _TMP41 = cos(_angle_from_image_center0321);
            _z_pos0321 = _TMP41*_geom_radius;
            _intersection_pos_local0321 = vec3(_x_pos0321, -_square_uv0321.y, _z_pos0321);
            _TMP30 = _intersection_pos_local0321;
        } // end if
        _TMP29 = _TMP30;
    } // end if
    _r0327.x = dot(_TMP99[0], _TMP29);
    _r0327.y = dot(_TMP99[1], _TMP29);
    _r0327.z = dot(_TMP99[2], _TMP29);
    if (_geom_mode_runtime < 1.50000000E+00) { // if begin
        _square_uv0337 = vec2( 5.00000000E-01, 0.00000000E+00)*_geom_aspect0119;
        _TMP26 = dot(_square_uv0337, _square_uv0337);
        _TMP27 = inversesqrt(_TMP26);
        _square_uv_unit0337 = _TMP27*_square_uv0337;
        _arc_len0337 = _square_uv0337.y/_square_uv_unit0337.y;
        _angle_from_image_center0337 = _arc_len0337/_geom_radius;
        _TMP36 = sin(_angle_from_image_center0337);
        _xy_dist_from_sphere_center0337 = _TMP36*_geom_radius;
        _xy_pos0337 = _xy_dist_from_sphere_center0337*_square_uv_unit0337;
        _TMP37 = cos(_angle_from_image_center0337);
        _z_pos0337 = _TMP37*_geom_radius;
        _intersection_pos_local0337 = vec3(_xy_pos0337.x, -_xy_pos0337.y, _z_pos0337);
        _TMP29 = _intersection_pos_local0337;
    } else {
        if (_geom_mode_runtime < 2.50000000E+00) { // if begin
            _square_uv0349 = vec2( 5.00000000E-01, 0.00000000E+00)*_geom_aspect0119;
            _angle_from_image_center0349 = _square_uv0349/_geom_radius;
            _TMP7 = sin(_angle_from_image_center0349.x);
            _TMP8 = sin(_angle_from_image_center0349.y);
            _TMP38 = vec2(_TMP7, _TMP8);
            _xy_pos0349 = _TMP38*_geom_radius;
            _TMP39 = dot(_xy_pos0349, _xy_pos0349);
            _a0359 = _geom_radius*_geom_radius - _TMP39;
            _TMP35 = inversesqrt(_a0359);
            _z_pos0349 = 1.00000000E+00/_TMP35;
            _TMP30 = vec3(_xy_pos0349.x, -_xy_pos0349.y, _z_pos0349);
        } else {
            _square_uv0363 = vec2( 5.00000000E-01, 0.00000000E+00)*_geom_aspect0119;
            _angle_from_image_center0363 = _square_uv0363.x/_geom_radius;
            _TMP40 = sin(_angle_from_image_center0363);
            _x_pos0363 = _TMP40*_geom_radius;
            _TMP41 = cos(_angle_from_image_center0363);
            _z_pos0363 = _TMP41*_geom_radius;
            _intersection_pos_local0363 = vec3(_x_pos0363, -_square_uv0363.y, _z_pos0363);
            _TMP30 = _intersection_pos_local0363;
        } // end if
        _TMP29 = _TMP30;
    } // end if
    _r0369.x = dot(_TMP99[0], _TMP29);
    _r0369.y = dot(_TMP99[1], _TMP29);
    _r0369.z = dot(_TMP99[2], _TMP29);
    if (_geom_mode_runtime < 1.50000000E+00) { // if begin
        _square_uv0379 = vec2( -5.00000000E-01, -5.00000000E-01)*_geom_aspect0119;
        _TMP26 = dot(_square_uv0379, _square_uv0379);
        _TMP27 = inversesqrt(_TMP26);
        _square_uv_unit0379 = _TMP27*_square_uv0379;
        _arc_len0379 = _square_uv0379.y/_square_uv_unit0379.y;
        _angle_from_image_center0379 = _arc_len0379/_geom_radius;
        _TMP36 = sin(_angle_from_image_center0379);
        _xy_dist_from_sphere_center0379 = _TMP36*_geom_radius;
        _xy_pos0379 = _xy_dist_from_sphere_center0379*_square_uv_unit0379;
        _TMP37 = cos(_angle_from_image_center0379);
        _z_pos0379 = _TMP37*_geom_radius;
        _intersection_pos_local0379 = vec3(_xy_pos0379.x, -_xy_pos0379.y, _z_pos0379);
        _TMP29 = _intersection_pos_local0379;
    } else {
        if (_geom_mode_runtime < 2.50000000E+00) { // if begin
            _square_uv0391 = vec2( -5.00000000E-01, -5.00000000E-01)*_geom_aspect0119;
            _angle_from_image_center0391 = _square_uv0391/_geom_radius;
            _TMP7 = sin(_angle_from_image_center0391.x);
            _TMP8 = sin(_angle_from_image_center0391.y);
            _TMP38 = vec2(_TMP7, _TMP8);
            _xy_pos0391 = _TMP38*_geom_radius;
            _TMP39 = dot(_xy_pos0391, _xy_pos0391);
            _a0401 = _geom_radius*_geom_radius - _TMP39;
            _TMP35 = inversesqrt(_a0401);
            _z_pos0391 = 1.00000000E+00/_TMP35;
            _TMP30 = vec3(_xy_pos0391.x, -_xy_pos0391.y, _z_pos0391);
        } else {
            _square_uv0405 = vec2( -5.00000000E-01, -5.00000000E-01)*_geom_aspect0119;
            _angle_from_image_center0405 = _square_uv0405.x/_geom_radius;
            _TMP40 = sin(_angle_from_image_center0405);
            _x_pos0405 = _TMP40*_geom_radius;
            _TMP41 = cos(_angle_from_image_center0405);
            _z_pos0405 = _TMP41*_geom_radius;
            _intersection_pos_local0405 = vec3(_x_pos0405, -_square_uv0405.y, _z_pos0405);
            _TMP30 = _intersection_pos_local0405;
        } // end if
        _TMP29 = _TMP30;
    } // end if
    _r0411.x = dot(_TMP99[0], _TMP29);
    _r0411.y = dot(_TMP99[1], _TMP29);
    _r0411.z = dot(_TMP99[2], _TMP29);
    if (_geom_mode_runtime < 1.50000000E+00) { // if begin
        _square_uv0421 = vec2( 5.00000000E-01, -5.00000000E-01)*_geom_aspect0119;
        _TMP26 = dot(_square_uv0421, _square_uv0421);
        _TMP27 = inversesqrt(_TMP26);
        _square_uv_unit0421 = _TMP27*_square_uv0421;
        _arc_len0421 = _square_uv0421.y/_square_uv_unit0421.y;
        _angle_from_image_center0421 = _arc_len0421/_geom_radius;
        _TMP36 = sin(_angle_from_image_center0421);
        _xy_dist_from_sphere_center0421 = _TMP36*_geom_radius;
        _xy_pos0421 = _xy_dist_from_sphere_center0421*_square_uv_unit0421;
        _TMP37 = cos(_angle_from_image_center0421);
        _z_pos0421 = _TMP37*_geom_radius;
        _intersection_pos_local0421 = vec3(_xy_pos0421.x, -_xy_pos0421.y, _z_pos0421);
        _TMP29 = _intersection_pos_local0421;
    } else {
        if (_geom_mode_runtime < 2.50000000E+00) { // if begin
            _square_uv0433 = vec2( 5.00000000E-01, -5.00000000E-01)*_geom_aspect0119;
            _angle_from_image_center0433 = _square_uv0433/_geom_radius;
            _TMP7 = sin(_angle_from_image_center0433.x);
            _TMP8 = sin(_angle_from_image_center0433.y);
            _TMP38 = vec2(_TMP7, _TMP8);
            _xy_pos0433 = _TMP38*_geom_radius;
            _TMP39 = dot(_xy_pos0433, _xy_pos0433);
            _a0443 = _geom_radius*_geom_radius - _TMP39;
            _TMP35 = inversesqrt(_a0443);
            _z_pos0433 = 1.00000000E+00/_TMP35;
            _TMP30 = vec3(_xy_pos0433.x, -_xy_pos0433.y, _z_pos0433);
        } else {
            _square_uv0447 = vec2( 5.00000000E-01, -5.00000000E-01)*_geom_aspect0119;
            _angle_from_image_center0447 = _square_uv0447.x/_geom_radius;
            _TMP40 = sin(_angle_from_image_center0447);
            _x_pos0447 = _TMP40*_geom_radius;
            _TMP41 = cos(_angle_from_image_center0447);
            _z_pos0447 = _TMP41*_geom_radius;
            _intersection_pos_local0447 = vec3(_x_pos0447, -_square_uv0447.y, _z_pos0447);
            _TMP30 = _intersection_pos_local0447;
        } // end if
        _TMP29 = _TMP30;
    } // end if
    _r0453.x = dot(_TMP99[0], _TMP29);
    _r0453.y = dot(_TMP99[1], _TMP29);
    _r0453.z = dot(_TMP99[2], _TMP29);
    if (_geom_mode_runtime < 1.50000000E+00) { // if begin
        _square_uv0463 = vec2( -5.00000000E-01, 5.00000000E-01)*_geom_aspect0119;
        _TMP26 = dot(_square_uv0463, _square_uv0463);
        _TMP27 = inversesqrt(_TMP26);
        _square_uv_unit0463 = _TMP27*_square_uv0463;
        _arc_len0463 = _square_uv0463.y/_square_uv_unit0463.y;
        _angle_from_image_center0463 = _arc_len0463/_geom_radius;
        _TMP36 = sin(_angle_from_image_center0463);
        _xy_dist_from_sphere_center0463 = _TMP36*_geom_radius;
        _xy_pos0463 = _xy_dist_from_sphere_center0463*_square_uv_unit0463;
        _TMP37 = cos(_angle_from_image_center0463);
        _z_pos0463 = _TMP37*_geom_radius;
        _intersection_pos_local0463 = vec3(_xy_pos0463.x, -_xy_pos0463.y, _z_pos0463);
        _TMP29 = _intersection_pos_local0463;
    } else {
        if (_geom_mode_runtime < 2.50000000E+00) { // if begin
            _square_uv0475 = vec2( -5.00000000E-01, 5.00000000E-01)*_geom_aspect0119;
            _angle_from_image_center0475 = _square_uv0475/_geom_radius;
            _TMP7 = sin(_angle_from_image_center0475.x);
            _TMP8 = sin(_angle_from_image_center0475.y);
            _TMP38 = vec2(_TMP7, _TMP8);
            _xy_pos0475 = _TMP38*_geom_radius;
            _TMP39 = dot(_xy_pos0475, _xy_pos0475);
            _a0485 = _geom_radius*_geom_radius - _TMP39;
            _TMP35 = inversesqrt(_a0485);
            _z_pos0475 = 1.00000000E+00/_TMP35;
            _TMP30 = vec3(_xy_pos0475.x, -_xy_pos0475.y, _z_pos0475);
        } else {
            _square_uv0489 = vec2( -5.00000000E-01, 5.00000000E-01)*_geom_aspect0119;
            _angle_from_image_center0489 = _square_uv0489.x/_geom_radius;
            _TMP40 = sin(_angle_from_image_center0489);
            _x_pos0489 = _TMP40*_geom_radius;
            _TMP41 = cos(_angle_from_image_center0489);
            _z_pos0489 = _TMP41*_geom_radius;
            _intersection_pos_local0489 = vec3(_x_pos0489, -_square_uv0489.y, _z_pos0489);
            _TMP30 = _intersection_pos_local0489;
        } // end if
        _TMP29 = _TMP30;
    } // end if
    _r0495.x = dot(_TMP99[0], _TMP29);
    _r0495.y = dot(_TMP99[1], _TMP29);
    _r0495.z = dot(_TMP99[2], _TMP29);
    if (_geom_mode_runtime < 1.50000000E+00) { // if begin
        _square_uv0505 = vec2( 5.00000000E-01, 5.00000000E-01)*_geom_aspect0119;
        _TMP26 = dot(_square_uv0505, _square_uv0505);
        _TMP27 = inversesqrt(_TMP26);
        _square_uv_unit0505 = _TMP27*_square_uv0505;
        _arc_len0505 = _square_uv0505.y/_square_uv_unit0505.y;
        _angle_from_image_center0505 = _arc_len0505/_geom_radius;
        _TMP36 = sin(_angle_from_image_center0505);
        _xy_dist_from_sphere_center0505 = _TMP36*_geom_radius;
        _xy_pos0505 = _xy_dist_from_sphere_center0505*_square_uv_unit0505;
        _TMP37 = cos(_angle_from_image_center0505);
        _z_pos0505 = _TMP37*_geom_radius;
        _intersection_pos_local0505 = vec3(_xy_pos0505.x, -_xy_pos0505.y, _z_pos0505);
        _TMP29 = _intersection_pos_local0505;
    } else {
        if (_geom_mode_runtime < 2.50000000E+00) { // if begin
            _square_uv0517 = vec2( 5.00000000E-01, 5.00000000E-01)*_geom_aspect0119;
            _angle_from_image_center0517 = _square_uv0517/_geom_radius;
            _TMP7 = sin(_angle_from_image_center0517.x);
            _TMP8 = sin(_angle_from_image_center0517.y);
            _TMP38 = vec2(_TMP7, _TMP8);
            _xy_pos0517 = _TMP38*_geom_radius;
            _TMP39 = dot(_xy_pos0517, _xy_pos0517);
            _a0527 = _geom_radius*_geom_radius - _TMP39;
            _TMP35 = inversesqrt(_a0527);
            _z_pos0517 = 1.00000000E+00/_TMP35;
            _TMP30 = vec3(_xy_pos0517.x, -_xy_pos0517.y, _z_pos0517);
        } else {
            _square_uv0531 = vec2( 5.00000000E-01, 5.00000000E-01)*_geom_aspect0119;
            _angle_from_image_center0531 = _square_uv0531.x/_geom_radius;
            _TMP40 = sin(_angle_from_image_center0531);
            _x_pos0531 = _TMP40*_geom_radius;
            _TMP41 = cos(_angle_from_image_center0531);
            _z_pos0531 = _TMP41*_geom_radius;
            _intersection_pos_local0531 = vec3(_x_pos0531, -_square_uv0531.y, _z_pos0531);
            _TMP30 = _intersection_pos_local0531;
        } // end if
        _TMP29 = _TMP30;
    } // end if
    _r0537.x = dot(_TMP99[0], _TMP29);
    _r0537.y = dot(_TMP99[1], _TMP29);
    _r0537.z = dot(_TMP99[2], _TMP29);
    _num_negative_z_coords0147 = float((_r0201.z < 0.00000000E+00));
    _num_negative_z_coords0147 = _num_negative_z_coords0147 + float((_r0201.z < 0.00000000E+00));
    _num_negative_z_coords0147 = _num_negative_z_coords0147 + float((_r0201.z < 0.00000000E+00));
    _num_negative_z_coords0147 = _num_negative_z_coords0147 + float((_r0201.z < 0.00000000E+00));
    _num_negative_z_coords0147 = _num_negative_z_coords0147 + float((_r0201.z < 0.00000000E+00));
    _num_negative_z_coords0147 = _num_negative_z_coords0147 + float((_r0201.z < 0.00000000E+00));
    _num_negative_z_coords0147 = _num_negative_z_coords0147 + float((_r0201.z < 0.00000000E+00));
    _num_negative_z_coords0147 = _num_negative_z_coords0147 + float((_r0201.z < 0.00000000E+00));
    _num_negative_z_coords0147 = _num_negative_z_coords0147 + float((_r0201.z < 0.00000000E+00));
    if (_num_negative_z_coords0147 > 5.00000000E-01) { // if begin
        _TMP25 = _TMP14;
    } else {
        _eye_pos0545 = _TMP14;
        _eyespace_coords10545[0] = _r0201 - _TMP14;
        _eyespace_coords10545[1] = _r0243 - _TMP14;
        _eyespace_coords10545[2] = _r0285 - _TMP14;
        _eyespace_coords10545[3] = _r0327 - _TMP14;
        _eyespace_coords10545[4] = _r0369 - _TMP14;
        _eyespace_coords10545[5] = _r0411 - _TMP14;
        _eyespace_coords10545[6] = _r0453 - _TMP14;
        _eyespace_coords10545[7] = _r0495 - _TMP14;
        _eyespace_coords10545[8] = _r0537 - _TMP14;
        _abs_radius10545 = abs(_geom_radius);
        _offset_dr_min10545 = vec2(1.00000000E+01*_abs_radius10545, 1.00000000E+01*_abs_radius10545);
        _offset_ul_max10545 = vec2(-1.00000000E+01*_abs_radius10545, -1.00000000E+01*_abs_radius10545);
        _offset_dr10545 = _eyespace_coords10545[0].xy - (vec2( -5.00000000E-01, -5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[0].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_ul10545 = _eyespace_coords10545[0].xy - (vec2( 5.00000000E-01, 5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[0].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_dr_min10545 = min(_offset_dr_min10545, _offset_dr10545);
        _offset_ul_max10545 = max(_offset_ul_max10545, _offset_ul10545);
        _offset_dr10545 = _eyespace_coords10545[1].xy - (vec2( -5.00000000E-01, -5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[1].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_ul10545 = _eyespace_coords10545[1].xy - (vec2( 5.00000000E-01, 5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[1].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_dr_min10545 = min(_offset_dr_min10545, _offset_dr10545);
        _offset_ul_max10545 = max(_offset_ul_max10545, _offset_ul10545);
        _offset_dr10545 = _eyespace_coords10545[2].xy - (vec2( -5.00000000E-01, -5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[2].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_ul10545 = _eyespace_coords10545[2].xy - (vec2( 5.00000000E-01, 5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[2].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_dr_min10545 = min(_offset_dr_min10545, _offset_dr10545);
        _offset_ul_max10545 = max(_offset_ul_max10545, _offset_ul10545);
        _offset_dr10545 = _eyespace_coords10545[3].xy - (vec2( -5.00000000E-01, -5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[3].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_ul10545 = _eyespace_coords10545[3].xy - (vec2( 5.00000000E-01, 5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[3].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_dr_min10545 = min(_offset_dr_min10545, _offset_dr10545);
        _offset_ul_max10545 = max(_offset_ul_max10545, _offset_ul10545);
        _offset_dr10545 = _eyespace_coords10545[4].xy - (vec2( -5.00000000E-01, -5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[4].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_ul10545 = _eyespace_coords10545[4].xy - (vec2( 5.00000000E-01, 5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[4].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_dr_min10545 = min(_offset_dr_min10545, _offset_dr10545);
        _offset_ul_max10545 = max(_offset_ul_max10545, _offset_ul10545);
        _offset_dr10545 = _eyespace_coords10545[5].xy - (vec2( -5.00000000E-01, -5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[5].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_ul10545 = _eyespace_coords10545[5].xy - (vec2( 5.00000000E-01, 5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[5].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_dr_min10545 = min(_offset_dr_min10545, _offset_dr10545);
        _offset_ul_max10545 = max(_offset_ul_max10545, _offset_ul10545);
        _offset_dr10545 = _eyespace_coords10545[6].xy - (vec2( -5.00000000E-01, -5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[6].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_ul10545 = _eyespace_coords10545[6].xy - (vec2( 5.00000000E-01, 5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[6].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_dr_min10545 = min(_offset_dr_min10545, _offset_dr10545);
        _offset_ul_max10545 = max(_offset_ul_max10545, _offset_ul10545);
        _offset_dr10545 = _eyespace_coords10545[7].xy - (vec2( -5.00000000E-01, -5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[7].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_ul10545 = _eyespace_coords10545[7].xy - (vec2( 5.00000000E-01, 5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[7].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_dr_min10545 = min(_offset_dr_min10545, _offset_dr10545);
        _offset_ul_max10545 = max(_offset_ul_max10545, _offset_ul10545);
        _offset_dr10545 = _eyespace_coords10545[8].xy - (vec2( -5.00000000E-01, -5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[8].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_ul10545 = _eyespace_coords10545[8].xy - (vec2( 5.00000000E-01, 5.00000000E-01)*(_geom_aspect0119*-_eyespace_coords10545[8].z))/(_geom_view_dist*vec2( 1.00000000E+00, -1.00000000E+00));
        _offset_dr_min10545 = min(_offset_dr_min10545, _offset_dr10545);
        _offset_ul_max10545 = max(_offset_ul_max10545, _offset_ul10545);
        _center_offset10545 = 5.00000000E-01*(_offset_ul_max10545 + _offset_dr_min10545);
        _eye_pos0545.xy = _TMP14.xy + _center_offset10545;
        _eyespace_coords10545[0] = _r0201 - _eye_pos0545;
        _eyespace_coords10545[1] = _r0243 - _eye_pos0545;
        _eyespace_coords10545[2] = _r0285 - _eye_pos0545;
        _eyespace_coords10545[3] = _r0327 - _eye_pos0545;
        _eyespace_coords10545[4] = _r0369 - _eye_pos0545;
        _eyespace_coords10545[5] = _r0411 - _eye_pos0545;
        _eyespace_coords10545[6] = _r0453 - _eye_pos0545;
        _eyespace_coords10545[7] = _r0495 - _eye_pos0545;
        _eyespace_coords10545[8] = _r0537 - _eye_pos0545;
        _offset_z_max10545 = -1.00000000E+01*_geom_radius*_geom_view_dist;
        _eyespace_xyz_flipy10545 = _eyespace_coords10545[0]*vec3( 1.00000000E+00, -1.00000000E+00, 1.00000000E+00);
        _offset_zzzz10545 = _eyespace_xyz_flipy10545.zzzz + (_eyespace_xyz_flipy10545.xyxy*_geom_view_dist)/(vec4( -5.00000000E-01, -5.00000000E-01, 5.00000000E-01, 5.00000000E-01)*vec4(_geom_aspect0119.x, _geom_aspect0119.y, _geom_aspect0119.x, _geom_aspect0119.y));
        if (_eyespace_xyz_flipy10545.x < 0.00000000E+00) { // if begin
            _TMP31 = max(_offset_z_max10545, _offset_zzzz10545.x);
        } else {
            _TMP31 = _offset_z_max10545;
        } // end if
        if (_eyespace_xyz_flipy10545.y < 0.00000000E+00) { // if begin
            _TMP32 = max(_TMP31, _offset_zzzz10545.y);
        } else {
            _TMP32 = _TMP31;
        } // end if
        if (_eyespace_xyz_flipy10545.x > 0.00000000E+00) { // if begin
            _TMP33 = max(_TMP32, _offset_zzzz10545.z);
        } else {
            _TMP33 = _TMP32;
        } // end if
        if (_eyespace_xyz_flipy10545.y > 0.00000000E+00) { // if begin
            _TMP34 = max(_TMP33, _offset_zzzz10545.w);
        } else {
            _TMP34 = _TMP33;
        } // end if
        _offset_z_max10545 = max(_TMP34, _eyespace_xyz_flipy10545.z);
        _eyespace_xyz_flipy10545 = _eyespace_coords10545[1]*vec3( 1.00000000E+00, -1.00000000E+00, 1.00000000E+00);
        _offset_zzzz10545 = _eyespace_xyz_flipy10545.zzzz + (_eyespace_xyz_flipy10545.xyxy*_geom_view_dist)/(vec4( -5.00000000E-01, -5.00000000E-01, 5.00000000E-01, 5.00000000E-01)*vec4(_geom_aspect0119.x, _geom_aspect0119.y, _geom_aspect0119.x, _geom_aspect0119.y));
        if (_eyespace_xyz_flipy10545.x < 0.00000000E+00) { // if begin
            _TMP31 = max(_offset_z_max10545, _offset_zzzz10545.x);
        } else {
            _TMP31 = _offset_z_max10545;
        } // end if
        if (_eyespace_xyz_flipy10545.y < 0.00000000E+00) { // if begin
            _TMP32 = max(_TMP31, _offset_zzzz10545.y);
        } else {
            _TMP32 = _TMP31;
        } // end if
        if (_eyespace_xyz_flipy10545.x > 0.00000000E+00) { // if begin
            _TMP33 = max(_TMP32, _offset_zzzz10545.z);
        } else {
            _TMP33 = _TMP32;
        } // end if
        if (_eyespace_xyz_flipy10545.y > 0.00000000E+00) { // if begin
            _TMP34 = max(_TMP33, _offset_zzzz10545.w);
        } else {
            _TMP34 = _TMP33;
        } // end if
        _offset_z_max10545 = max(_TMP34, _eyespace_xyz_flipy10545.z);
        _eyespace_xyz_flipy10545 = _eyespace_coords10545[2]*vec3( 1.00000000E+00, -1.00000000E+00, 1.00000000E+00);
        _offset_zzzz10545 = _eyespace_xyz_flipy10545.zzzz + (_eyespace_xyz_flipy10545.xyxy*_geom_view_dist)/(vec4( -5.00000000E-01, -5.00000000E-01, 5.00000000E-01, 5.00000000E-01)*vec4(_geom_aspect0119.x, _geom_aspect0119.y, _geom_aspect0119.x, _geom_aspect0119.y));
        if (_eyespace_xyz_flipy10545.x < 0.00000000E+00) { // if begin
            _TMP31 = max(_offset_z_max10545, _offset_zzzz10545.x);
        } else {
            _TMP31 = _offset_z_max10545;
        } // end if
        if (_eyespace_xyz_flipy10545.y < 0.00000000E+00) { // if begin
            _TMP32 = max(_TMP31, _offset_zzzz10545.y);
        } else {
            _TMP32 = _TMP31;
        } // end if
        if (_eyespace_xyz_flipy10545.x > 0.00000000E+00) { // if begin
            _TMP33 = max(_TMP32, _offset_zzzz10545.z);
        } else {
            _TMP33 = _TMP32;
        } // end if
        if (_eyespace_xyz_flipy10545.y > 0.00000000E+00) { // if begin
            _TMP34 = max(_TMP33, _offset_zzzz10545.w);
        } else {
            _TMP34 = _TMP33;
        } // end if
        _offset_z_max10545 = max(_TMP34, _eyespace_xyz_flipy10545.z);
        _eyespace_xyz_flipy10545 = _eyespace_coords10545[3]*vec3( 1.00000000E+00, -1.00000000E+00, 1.00000000E+00);
        _offset_zzzz10545 = _eyespace_xyz_flipy10545.zzzz + (_eyespace_xyz_flipy10545.xyxy*_geom_view_dist)/(vec4( -5.00000000E-01, -5.00000000E-01, 5.00000000E-01, 5.00000000E-01)*vec4(_geom_aspect0119.x, _geom_aspect0119.y, _geom_aspect0119.x, _geom_aspect0119.y));
        if (_eyespace_xyz_flipy10545.x < 0.00000000E+00) { // if begin
            _TMP31 = max(_offset_z_max10545, _offset_zzzz10545.x);
        } else {
            _TMP31 = _offset_z_max10545;
        } // end if
        if (_eyespace_xyz_flipy10545.y < 0.00000000E+00) { // if begin
            _TMP32 = max(_TMP31, _offset_zzzz10545.y);
        } else {
            _TMP32 = _TMP31;
        } // end if
        if (_eyespace_xyz_flipy10545.x > 0.00000000E+00) { // if begin
            _TMP33 = max(_TMP32, _offset_zzzz10545.z);
        } else {
            _TMP33 = _TMP32;
        } // end if
        if (_eyespace_xyz_flipy10545.y > 0.00000000E+00) { // if begin
            _TMP34 = max(_TMP33, _offset_zzzz10545.w);
        } else {
            _TMP34 = _TMP33;
        } // end if
        _offset_z_max10545 = max(_TMP34, _eyespace_xyz_flipy10545.z);
        _eyespace_xyz_flipy10545 = _eyespace_coords10545[4]*vec3( 1.00000000E+00, -1.00000000E+00, 1.00000000E+00);
        _offset_zzzz10545 = _eyespace_xyz_flipy10545.zzzz + (_eyespace_xyz_flipy10545.xyxy*_geom_view_dist)/(vec4( -5.00000000E-01, -5.00000000E-01, 5.00000000E-01, 5.00000000E-01)*vec4(_geom_aspect0119.x, _geom_aspect0119.y, _geom_aspect0119.x, _geom_aspect0119.y));
        if (_eyespace_xyz_flipy10545.x < 0.00000000E+00) { // if begin
            _TMP31 = max(_offset_z_max10545, _offset_zzzz10545.x);
        } else {
            _TMP31 = _offset_z_max10545;
        } // end if
        if (_eyespace_xyz_flipy10545.y < 0.00000000E+00) { // if begin
            _TMP32 = max(_TMP31, _offset_zzzz10545.y);
        } else {
            _TMP32 = _TMP31;
        } // end if
        if (_eyespace_xyz_flipy10545.x > 0.00000000E+00) { // if begin
            _TMP33 = max(_TMP32, _offset_zzzz10545.z);
        } else {
            _TMP33 = _TMP32;
        } // end if
        if (_eyespace_xyz_flipy10545.y > 0.00000000E+00) { // if begin
            _TMP34 = max(_TMP33, _offset_zzzz10545.w);
        } else {
            _TMP34 = _TMP33;
        } // end if
        _offset_z_max10545 = max(_TMP34, _eyespace_xyz_flipy10545.z);
        _eyespace_xyz_flipy10545 = _eyespace_coords10545[5]*vec3( 1.00000000E+00, -1.00000000E+00, 1.00000000E+00);
        _offset_zzzz10545 = _eyespace_xyz_flipy10545.zzzz + (_eyespace_xyz_flipy10545.xyxy*_geom_view_dist)/(vec4( -5.00000000E-01, -5.00000000E-01, 5.00000000E-01, 5.00000000E-01)*vec4(_geom_aspect0119.x, _geom_aspect0119.y, _geom_aspect0119.x, _geom_aspect0119.y));
        if (_eyespace_xyz_flipy10545.x < 0.00000000E+00) { // if begin
            _TMP31 = max(_offset_z_max10545, _offset_zzzz10545.x);
        } else {
            _TMP31 = _offset_z_max10545;
        } // end if
        if (_eyespace_xyz_flipy10545.y < 0.00000000E+00) { // if begin
            _TMP32 = max(_TMP31, _offset_zzzz10545.y);
        } else {
            _TMP32 = _TMP31;
        } // end if
        if (_eyespace_xyz_flipy10545.x > 0.00000000E+00) { // if begin
            _TMP33 = max(_TMP32, _offset_zzzz10545.z);
        } else {
            _TMP33 = _TMP32;
        } // end if
        if (_eyespace_xyz_flipy10545.y > 0.00000000E+00) { // if begin
            _TMP34 = max(_TMP33, _offset_zzzz10545.w);
        } else {
            _TMP34 = _TMP33;
        } // end if
        _offset_z_max10545 = max(_TMP34, _eyespace_xyz_flipy10545.z);
        _eyespace_xyz_flipy10545 = _eyespace_coords10545[6]*vec3( 1.00000000E+00, -1.00000000E+00, 1.00000000E+00);
        _offset_zzzz10545 = _eyespace_xyz_flipy10545.zzzz + (_eyespace_xyz_flipy10545.xyxy*_geom_view_dist)/(vec4( -5.00000000E-01, -5.00000000E-01, 5.00000000E-01, 5.00000000E-01)*vec4(_geom_aspect0119.x, _geom_aspect0119.y, _geom_aspect0119.x, _geom_aspect0119.y));
        if (_eyespace_xyz_flipy10545.x < 0.00000000E+00) { // if begin
            _TMP31 = max(_offset_z_max10545, _offset_zzzz10545.x);
        } else {
            _TMP31 = _offset_z_max10545;
        } // end if
        if (_eyespace_xyz_flipy10545.y < 0.00000000E+00) { // if begin
            _TMP32 = max(_TMP31, _offset_zzzz10545.y);
        } else {
            _TMP32 = _TMP31;
        } // end if
        if (_eyespace_xyz_flipy10545.x > 0.00000000E+00) { // if begin
            _TMP33 = max(_TMP32, _offset_zzzz10545.z);
        } else {
            _TMP33 = _TMP32;
        } // end if
        if (_eyespace_xyz_flipy10545.y > 0.00000000E+00) { // if begin
            _TMP34 = max(_TMP33, _offset_zzzz10545.w);
        } else {
            _TMP34 = _TMP33;
        } // end if
        _offset_z_max10545 = max(_TMP34, _eyespace_xyz_flipy10545.z);
        _eyespace_xyz_flipy10545 = _eyespace_coords10545[7]*vec3( 1.00000000E+00, -1.00000000E+00, 1.00000000E+00);
        _offset_zzzz10545 = _eyespace_xyz_flipy10545.zzzz + (_eyespace_xyz_flipy10545.xyxy*_geom_view_dist)/(vec4( -5.00000000E-01, -5.00000000E-01, 5.00000000E-01, 5.00000000E-01)*vec4(_geom_aspect0119.x, _geom_aspect0119.y, _geom_aspect0119.x, _geom_aspect0119.y));
        if (_eyespace_xyz_flipy10545.x < 0.00000000E+00) { // if begin
            _TMP31 = max(_offset_z_max10545, _offset_zzzz10545.x);
        } else {
            _TMP31 = _offset_z_max10545;
        } // end if
        if (_eyespace_xyz_flipy10545.y < 0.00000000E+00) { // if begin
            _TMP32 = max(_TMP31, _offset_zzzz10545.y);
        } else {
            _TMP32 = _TMP31;
        } // end if
        if (_eyespace_xyz_flipy10545.x > 0.00000000E+00) { // if begin
            _TMP33 = max(_TMP32, _offset_zzzz10545.z);
        } else {
            _TMP33 = _TMP32;
        } // end if
        if (_eyespace_xyz_flipy10545.y > 0.00000000E+00) { // if begin
            _TMP34 = max(_TMP33, _offset_zzzz10545.w);
        } else {
            _TMP34 = _TMP33;
        } // end if
        _offset_z_max10545 = max(_TMP34, _eyespace_xyz_flipy10545.z);
        _eyespace_xyz_flipy10545 = _eyespace_coords10545[8]*vec3( 1.00000000E+00, -1.00000000E+00, 1.00000000E+00);
        _offset_zzzz10545 = _eyespace_xyz_flipy10545.zzzz + (_eyespace_xyz_flipy10545.xyxy*_geom_view_dist)/(vec4( -5.00000000E-01, -5.00000000E-01, 5.00000000E-01, 5.00000000E-01)*vec4(_geom_aspect0119.x, _geom_aspect0119.y, _geom_aspect0119.x, _geom_aspect0119.y));
        if (_eyespace_xyz_flipy10545.x < 0.00000000E+00) { // if begin
            _TMP31 = max(_offset_z_max10545, _offset_zzzz10545.x);
        } else {
            _TMP31 = _offset_z_max10545;
        } // end if
        if (_eyespace_xyz_flipy10545.y < 0.00000000E+00) { // if begin
            _TMP32 = max(_TMP31, _offset_zzzz10545.y);
        } else {
            _TMP32 = _TMP31;
        } // end if
        if (_eyespace_xyz_flipy10545.x > 0.00000000E+00) { // if begin
            _TMP33 = max(_TMP32, _offset_zzzz10545.z);
        } else {
            _TMP33 = _TMP32;
        } // end if
        if (_eyespace_xyz_flipy10545.y > 0.00000000E+00) { // if begin
            _TMP34 = max(_TMP33, _offset_zzzz10545.w);
        } else {
            _TMP34 = _TMP33;
        } // end if
        _offset_z_max10545 = max(_TMP34, _eyespace_xyz_flipy10545.z);
        _eye_pos0545.z = _TMP14.z + _offset_z_max10545;
        _TMP25 = _eye_pos0545;
    } // end if
    _TMP570.x = _TMP99[0].x;
    _TMP570.y = _TMP99[1].x;
    _TMP570.z = _TMP99[2].x;
    _r0563.x = dot(_TMP570, _TMP25);
    _TMP571.x = _TMP99[0].y;
    _TMP571.y = _TMP99[1].y;
    _TMP571.z = _TMP99[2].y;
    _r0563.y = dot(_TMP571, _TMP25);
    _TMP572.x = _TMP99[0].z;
    _TMP572.y = _TMP99[1].z;
    _TMP572.z = _TMP99[2].z;
    _r0563.z = dot(_TMP572, _TMP25);
    gl_TexCoord[2].xy = _OUT._output_size_inv;
    _TMP573.x = _TMP99[0].x;
    _TMP573.y = _TMP99[1].x;
    _TMP573.z = _TMP99[2].x;
    gl_TexCoord[5].xyz = _TMP573;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[3].xyz = _r0563;
    _TMP574.x = _TMP99[0].y;
    _TMP574.y = _TMP99[1].y;
    _TMP574.z = _TMP99[2].y;
    gl_TexCoord[6].xyz = _TMP574;
    gl_TexCoord[1] = _OUT._video_and_texture_size_inv;
    gl_TexCoord[4] = _OUT._geom_aspect_and_overscan;
    gl_Position = _r0109;
    _TMP575.x = _TMP99[0].z;
    _TMP575.y = _TMP99[1].z;
    _TMP575.z = _TMP99[2].z;
    gl_TexCoord[7].xyz = _TMP575;
    return;
} // main end
