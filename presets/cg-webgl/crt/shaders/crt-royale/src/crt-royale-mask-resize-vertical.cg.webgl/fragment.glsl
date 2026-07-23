// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-mask-resize-vertical.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.mask_grille_texture_small
//semantic main_fragment.mask_slot_texture_small
//semantic main_fragment.mask_shadow_texture_small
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
//var sampler2D mask_grille_texture_small :  : _mask_grille_texture_small1 : 1 : 1
//var sampler2D mask_slot_texture_small :  : _mask_slot_texture_small1 : 2 : 1
//var sampler2D mask_shadow_texture_small :  : _mask_shadow_texture_small1 : 3 : 1
//var float mask_type :  : _mask_type : -1 : 1
//var float mask_sample_mode_desired :  : _mask_sample_mode_desired : -1 : 1
//var float2 VAR.src_tex_uv_wrap : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VAR.resize_magnification_scale : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size2;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec2 _src_tex_uv_wrap1;
    vec2 _resize_magnification_scale;
};

vec4 _ret_0;
vec4 _TMP9;
vec4 _TMP8;
float _TMP16;
float _TMP15;
float _TMP14;
float _TMP13;
vec4 _TMP7;
vec2 _TMP11;
vec2 _TMP10;
float _TMP0;
float _TMP2;
uniform sampler2D _mask_grille_texture_small1;
uniform sampler2D _mask_slot_texture_small1;
uniform sampler2D _mask_shadow_texture_small1;
float _v0077;
float _x0079;
int _samples0085;
vec4 _weight_sum0085;
vec3 _pixel_color0085;
int _i10085;
vec4 _true_i10085;
vec4 _tile_uv_r10085;
vec4 _dist10085;
vec4 _pi_dist10085;
vec4 _pi_dist_over_lobes10085;
vec4 _weights10085;
vec2 _weight_sum_reduce0085;
vec3 _scalar_weight_sum0085;
vec2 _curr_texel0087;
vec2 _prev_texel0087;
vec2 _first_texel0087;
float _samples0087;
vec2 _first_texel_uv_wrap_2D0087;
vec2 _first_texel_dist_2D0087;
vec2 _coord_negative0087;
vec2 _first_texel_tile_uv_2D0087;
vec2 _tile_v_and_dist0087;
vec2 _x0089;
vec4 _x0093;
vec4 _TMP94;
vec2 _tex_uv0095;
vec4 _TMP98;
vec2 _tex_uv0099;
vec4 _TMP102;
vec2 _tex_uv0103;
vec4 _TMP106;
vec2 _tex_uv0107;
vec4 _a0111;
vec4 _a0133;
int _samples0135;
vec4 _weight_sum0135;
vec3 _pixel_color0135;
int _i10135;
vec4 _true_i10135;
vec4 _tile_uv_r10135;
vec4 _dist10135;
vec4 _pi_dist10135;
vec4 _pi_dist_over_lobes10135;
vec4 _weights10135;
vec2 _weight_sum_reduce0135;
vec3 _scalar_weight_sum0135;
vec2 _curr_texel0137;
vec2 _prev_texel0137;
vec2 _first_texel0137;
float _samples0137;
vec2 _first_texel_uv_wrap_2D0137;
vec2 _first_texel_dist_2D0137;
vec2 _coord_negative0137;
vec2 _first_texel_tile_uv_2D0137;
vec2 _tile_v_and_dist0137;
vec2 _x0139;
vec4 _x0143;
vec4 _TMP144;
vec2 _tex_uv0145;
vec4 _TMP148;
vec2 _tex_uv0149;
vec4 _TMP152;
vec2 _tex_uv0153;
vec4 _TMP156;
vec2 _tex_uv0157;
vec4 _a0161;
vec4 _a0183;
int _samples0185;
vec4 _weight_sum0185;
vec3 _pixel_color0185;
int _i10185;
vec4 _true_i10185;
vec4 _tile_uv_r10185;
vec4 _dist10185;
vec4 _pi_dist10185;
vec4 _pi_dist_over_lobes10185;
vec4 _weights10185;
vec2 _weight_sum_reduce0185;
vec3 _scalar_weight_sum0185;
vec2 _curr_texel0187;
vec2 _prev_texel0187;
vec2 _first_texel0187;
float _samples0187;
vec2 _first_texel_uv_wrap_2D0187;
vec2 _first_texel_dist_2D0187;
vec2 _coord_negative0187;
vec2 _first_texel_tile_uv_2D0187;
vec2 _tile_v_and_dist0187;
vec2 _x0189;
vec4 _x0193;
vec4 _TMP194;
vec2 _tex_uv0195;
vec4 _TMP198;
vec2 _tex_uv0199;
vec4 _TMP202;
vec2 _tex_uv0203;
vec4 _TMP206;
vec2 _tex_uv0207;
vec4 _a0211;
vec4 _a0233;
uniform float _mask_type;
uniform float _mask_sample_mode_desired;
float _mask_min_allowed_tile_size;
float _max_sinc_resize_samples_float;
float _max_sinc_resize_samples_m4;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _src_tex_uv1;
    vec3 _pixel_color1;

    _TMP2 = floor(-1.60000000E+01);
    _mask_min_allowed_tile_size = -_TMP2;
    _max_sinc_resize_samples_float = 3.84000000E+02/_mask_min_allowed_tile_size;
    _v0077 = _max_sinc_resize_samples_float*2.50000000E-01;
    _x0079 = -_v0077;
    _TMP2 = floor(_x0079);
    _TMP0 = -_TMP2;
    _max_sinc_resize_samples_m4 = _TMP0*4.00000000E+00;
    if (_mask_sample_mode_desired < 5.00000000E-01 && gl_TexCoord[0].y <= 2.00000000E+00) { // if begin
        _src_tex_uv1 = fract(gl_TexCoord[0].xy);
        if (_mask_type < 5.00000000E-01) { // if begin
            _samples0085 = int(_max_sinc_resize_samples_m4);
            _samples0087 = float(_samples0085);
            _curr_texel0087 = _src_tex_uv1*vec2( 6.40000000E+01, 6.40000000E+01);
            _x0089 = _curr_texel0087 - vec2( 4.99500006E-01, 4.99500006E-01);
            _TMP10 = floor(_x0089);
            _prev_texel0087 = _TMP10 + vec2( 5.00000000E-01, 5.00000000E-01);
            _first_texel0087 = _prev_texel0087 - vec2(_samples0087/2.00000000E+00 - 1.00000000E+00, _samples0087/2.00000000E+00 - 1.00000000E+00);
            _first_texel_uv_wrap_2D0087 = _first_texel0087*1.56250000E-02;
            _first_texel_dist_2D0087 = _curr_texel0087 - _first_texel0087;
            _coord_negative0087 = vec2(float((_first_texel_uv_wrap_2D0087.x < 0.00000000E+00)), float((_first_texel_uv_wrap_2D0087.y < 0.00000000E+00)));
            _TMP11 = fract(_first_texel_uv_wrap_2D0087);
            _first_texel_tile_uv_2D0087 = _TMP11 + _coord_negative0087;
            _tile_v_and_dist0087 = vec2(_first_texel_tile_uv_2D0087.y, _first_texel_dist_2D0087.y);
            _weight_sum0085 = vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
            _pixel_color0085 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
            _i10085 = 0;
            for (; _i10085 < _samples0085; _i10085 = _i10085 + 4) { // for begin
                _true_i10085 = vec4(float(_i10085), float(_i10085), float(_i10085), float(_i10085)) + vec4( 0.00000000E+00, 1.00000000E+00, 2.00000000E+00, 3.00000000E+00);
                _x0093 = _tile_v_and_dist0087.xxxx + _true_i10085*1.56250000E-02;
                _tile_uv_r10085 = fract(_x0093);
                _tex_uv0095 = vec2(_src_tex_uv1.x, _tile_uv_r10085.x);
                _TMP94 = texture2D(_mask_grille_texture_small1, _tex_uv0095);
                _tex_uv0099 = vec2(_src_tex_uv1.x, _tile_uv_r10085.y);
                _TMP98 = texture2D(_mask_grille_texture_small1, _tex_uv0099);
                _tex_uv0103 = vec2(_src_tex_uv1.x, _tile_uv_r10085.z);
                _TMP102 = texture2D(_mask_grille_texture_small1, _tex_uv0103);
                _tex_uv0107 = vec2(_src_tex_uv1.x, _tile_uv_r10085.w);
                _TMP106 = texture2D(_mask_grille_texture_small1, _tex_uv0107);
                _a0111 = _tile_v_and_dist0087.yyyy - _true_i10085;
                _TMP7 = abs(_a0111);
                _dist10085 = gl_TexCoord[1].y*_TMP7;
                _pi_dist10085 = 3.14159274E+00*_dist10085;
                _pi_dist_over_lobes10085 = 1.04719758E+00*_dist10085;
                _TMP13 = sin(_pi_dist10085.x);
                _TMP14 = sin(_pi_dist10085.y);
                _TMP15 = sin(_pi_dist10085.z);
                _TMP16 = sin(_pi_dist10085.w);
                _TMP8 = vec4(_TMP13, _TMP14, _TMP15, _TMP16);
                _TMP13 = sin(_pi_dist_over_lobes10085.x);
                _TMP14 = sin(_pi_dist_over_lobes10085.y);
                _TMP15 = sin(_pi_dist_over_lobes10085.z);
                _TMP16 = sin(_pi_dist_over_lobes10085.w);
                _TMP9 = vec4(_TMP13, _TMP14, _TMP15, _TMP16);
                _a0133 = (_TMP8*_TMP9)/(_pi_dist10085*_pi_dist_over_lobes10085);
                _weights10085 = min(_a0133, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
                _pixel_color0085 = _pixel_color0085 + _TMP94.xyz*_weights10085.xxx;
                _pixel_color0085 = _pixel_color0085 + _TMP98.xyz*_weights10085.yyy;
                _pixel_color0085 = _pixel_color0085 + _TMP102.xyz*_weights10085.zzz;
                _pixel_color0085 = _pixel_color0085 + _TMP106.xyz*_weights10085.www;
                _weight_sum0085 = _weight_sum0085 + _weights10085;
            } // end for
            _weight_sum_reduce0085 = _weight_sum0085.xy + _weight_sum0085.zw;
            _scalar_weight_sum0085 = vec3(_weight_sum_reduce0085.x + _weight_sum_reduce0085.y, _weight_sum_reduce0085.x + _weight_sum_reduce0085.y, _weight_sum_reduce0085.x + _weight_sum_reduce0085.y);
            _pixel_color1 = _pixel_color0085/_scalar_weight_sum0085;
        } else {
            if (_mask_type < 1.50000000E+00) { // if begin
                _samples0135 = int(_max_sinc_resize_samples_m4);
                _samples0137 = float(_samples0135);
                _curr_texel0137 = _src_tex_uv1*vec2( 6.40000000E+01, 6.40000000E+01);
                _x0139 = _curr_texel0137 - vec2( 4.99500006E-01, 4.99500006E-01);
                _TMP10 = floor(_x0139);
                _prev_texel0137 = _TMP10 + vec2( 5.00000000E-01, 5.00000000E-01);
                _first_texel0137 = _prev_texel0137 - vec2(_samples0137/2.00000000E+00 - 1.00000000E+00, _samples0137/2.00000000E+00 - 1.00000000E+00);
                _first_texel_uv_wrap_2D0137 = _first_texel0137*1.56250000E-02;
                _first_texel_dist_2D0137 = _curr_texel0137 - _first_texel0137;
                _coord_negative0137 = vec2(float((_first_texel_uv_wrap_2D0137.x < 0.00000000E+00)), float((_first_texel_uv_wrap_2D0137.y < 0.00000000E+00)));
                _TMP11 = fract(_first_texel_uv_wrap_2D0137);
                _first_texel_tile_uv_2D0137 = _TMP11 + _coord_negative0137;
                _tile_v_and_dist0137 = vec2(_first_texel_tile_uv_2D0137.y, _first_texel_dist_2D0137.y);
                _weight_sum0135 = vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
                _pixel_color0135 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
                _i10135 = 0;
                for (; _i10135 < _samples0135; _i10135 = _i10135 + 4) { // for begin
                    _true_i10135 = vec4(float(_i10135), float(_i10135), float(_i10135), float(_i10135)) + vec4( 0.00000000E+00, 1.00000000E+00, 2.00000000E+00, 3.00000000E+00);
                    _x0143 = _tile_v_and_dist0137.xxxx + _true_i10135*1.56250000E-02;
                    _tile_uv_r10135 = fract(_x0143);
                    _tex_uv0145 = vec2(_src_tex_uv1.x, _tile_uv_r10135.x);
                    _TMP144 = texture2D(_mask_slot_texture_small1, _tex_uv0145);
                    _tex_uv0149 = vec2(_src_tex_uv1.x, _tile_uv_r10135.y);
                    _TMP148 = texture2D(_mask_slot_texture_small1, _tex_uv0149);
                    _tex_uv0153 = vec2(_src_tex_uv1.x, _tile_uv_r10135.z);
                    _TMP152 = texture2D(_mask_slot_texture_small1, _tex_uv0153);
                    _tex_uv0157 = vec2(_src_tex_uv1.x, _tile_uv_r10135.w);
                    _TMP156 = texture2D(_mask_slot_texture_small1, _tex_uv0157);
                    _a0161 = _tile_v_and_dist0137.yyyy - _true_i10135;
                    _TMP7 = abs(_a0161);
                    _dist10135 = gl_TexCoord[1].y*_TMP7;
                    _pi_dist10135 = 3.14159274E+00*_dist10135;
                    _pi_dist_over_lobes10135 = 1.04719758E+00*_dist10135;
                    _TMP13 = sin(_pi_dist10135.x);
                    _TMP14 = sin(_pi_dist10135.y);
                    _TMP15 = sin(_pi_dist10135.z);
                    _TMP16 = sin(_pi_dist10135.w);
                    _TMP8 = vec4(_TMP13, _TMP14, _TMP15, _TMP16);
                    _TMP13 = sin(_pi_dist_over_lobes10135.x);
                    _TMP14 = sin(_pi_dist_over_lobes10135.y);
                    _TMP15 = sin(_pi_dist_over_lobes10135.z);
                    _TMP16 = sin(_pi_dist_over_lobes10135.w);
                    _TMP9 = vec4(_TMP13, _TMP14, _TMP15, _TMP16);
                    _a0183 = (_TMP8*_TMP9)/(_pi_dist10135*_pi_dist_over_lobes10135);
                    _weights10135 = min(_a0183, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
                    _pixel_color0135 = _pixel_color0135 + _TMP144.xyz*_weights10135.xxx;
                    _pixel_color0135 = _pixel_color0135 + _TMP148.xyz*_weights10135.yyy;
                    _pixel_color0135 = _pixel_color0135 + _TMP152.xyz*_weights10135.zzz;
                    _pixel_color0135 = _pixel_color0135 + _TMP156.xyz*_weights10135.www;
                    _weight_sum0135 = _weight_sum0135 + _weights10135;
                } // end for
                _weight_sum_reduce0135 = _weight_sum0135.xy + _weight_sum0135.zw;
                _scalar_weight_sum0135 = vec3(_weight_sum_reduce0135.x + _weight_sum_reduce0135.y, _weight_sum_reduce0135.x + _weight_sum_reduce0135.y, _weight_sum_reduce0135.x + _weight_sum_reduce0135.y);
                _pixel_color1 = _pixel_color0135/_scalar_weight_sum0135;
            } else {
                _samples0185 = int(_max_sinc_resize_samples_m4);
                _samples0187 = float(_samples0185);
                _curr_texel0187 = _src_tex_uv1*vec2( 6.40000000E+01, 6.40000000E+01);
                _x0189 = _curr_texel0187 - vec2( 4.99500006E-01, 4.99500006E-01);
                _TMP10 = floor(_x0189);
                _prev_texel0187 = _TMP10 + vec2( 5.00000000E-01, 5.00000000E-01);
                _first_texel0187 = _prev_texel0187 - vec2(_samples0187/2.00000000E+00 - 1.00000000E+00, _samples0187/2.00000000E+00 - 1.00000000E+00);
                _first_texel_uv_wrap_2D0187 = _first_texel0187*1.56250000E-02;
                _first_texel_dist_2D0187 = _curr_texel0187 - _first_texel0187;
                _coord_negative0187 = vec2(float((_first_texel_uv_wrap_2D0187.x < 0.00000000E+00)), float((_first_texel_uv_wrap_2D0187.y < 0.00000000E+00)));
                _TMP11 = fract(_first_texel_uv_wrap_2D0187);
                _first_texel_tile_uv_2D0187 = _TMP11 + _coord_negative0187;
                _tile_v_and_dist0187 = vec2(_first_texel_tile_uv_2D0187.y, _first_texel_dist_2D0187.y);
                _weight_sum0185 = vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
                _pixel_color0185 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
                _i10185 = 0;
                for (; _i10185 < _samples0185; _i10185 = _i10185 + 4) { // for begin
                    _true_i10185 = vec4(float(_i10185), float(_i10185), float(_i10185), float(_i10185)) + vec4( 0.00000000E+00, 1.00000000E+00, 2.00000000E+00, 3.00000000E+00);
                    _x0193 = _tile_v_and_dist0187.xxxx + _true_i10185*1.56250000E-02;
                    _tile_uv_r10185 = fract(_x0193);
                    _tex_uv0195 = vec2(_src_tex_uv1.x, _tile_uv_r10185.x);
                    _TMP194 = texture2D(_mask_shadow_texture_small1, _tex_uv0195);
                    _tex_uv0199 = vec2(_src_tex_uv1.x, _tile_uv_r10185.y);
                    _TMP198 = texture2D(_mask_shadow_texture_small1, _tex_uv0199);
                    _tex_uv0203 = vec2(_src_tex_uv1.x, _tile_uv_r10185.z);
                    _TMP202 = texture2D(_mask_shadow_texture_small1, _tex_uv0203);
                    _tex_uv0207 = vec2(_src_tex_uv1.x, _tile_uv_r10185.w);
                    _TMP206 = texture2D(_mask_shadow_texture_small1, _tex_uv0207);
                    _a0211 = _tile_v_and_dist0187.yyyy - _true_i10185;
                    _TMP7 = abs(_a0211);
                    _dist10185 = gl_TexCoord[1].y*_TMP7;
                    _pi_dist10185 = 3.14159274E+00*_dist10185;
                    _pi_dist_over_lobes10185 = 1.04719758E+00*_dist10185;
                    _TMP13 = sin(_pi_dist10185.x);
                    _TMP14 = sin(_pi_dist10185.y);
                    _TMP15 = sin(_pi_dist10185.z);
                    _TMP16 = sin(_pi_dist10185.w);
                    _TMP8 = vec4(_TMP13, _TMP14, _TMP15, _TMP16);
                    _TMP13 = sin(_pi_dist_over_lobes10185.x);
                    _TMP14 = sin(_pi_dist_over_lobes10185.y);
                    _TMP15 = sin(_pi_dist_over_lobes10185.z);
                    _TMP16 = sin(_pi_dist_over_lobes10185.w);
                    _TMP9 = vec4(_TMP13, _TMP14, _TMP15, _TMP16);
                    _a0233 = (_TMP8*_TMP9)/(_pi_dist10185*_pi_dist_over_lobes10185);
                    _weights10185 = min(_a0233, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
                    _pixel_color0185 = _pixel_color0185 + _TMP194.xyz*_weights10185.xxx;
                    _pixel_color0185 = _pixel_color0185 + _TMP198.xyz*_weights10185.yyy;
                    _pixel_color0185 = _pixel_color0185 + _TMP202.xyz*_weights10185.zzz;
                    _pixel_color0185 = _pixel_color0185 + _TMP206.xyz*_weights10185.www;
                    _weight_sum0185 = _weight_sum0185 + _weights10185;
                } // end for
                _weight_sum_reduce0185 = _weight_sum0185.xy + _weight_sum0185.zw;
                _scalar_weight_sum0185 = vec3(_weight_sum_reduce0185.x + _weight_sum_reduce0185.y, _weight_sum_reduce0185.x + _weight_sum_reduce0185.y, _weight_sum_reduce0185.x + _weight_sum_reduce0185.y);
                _pixel_color1 = _pixel_color0185/_scalar_weight_sum0185;
            } // end if
        } // end if
        _ret_0 = vec4(_pixel_color1.x, _pixel_color1.y, _pixel_color1.z, 1.00000000E+00);
        gl_FragColor = _ret_0;
        return;
    } else {
        discard;
    } // end if
    gl_FragColor = _ret_0;
} // main end
