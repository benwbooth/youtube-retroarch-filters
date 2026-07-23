// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-mask-resize-horizontal.cg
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
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float2 IN.video_size :  : _IN1._video_size : 4 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 4 : 1
//var float2 IN.output_size :  : _IN1._output_size : 4 : 1
//var float IN.frame_count :  :  : 4 : 0
//var float IN.frame_direction :  :  : 4 : 0
//var float IN.frame_rotation :  :  : 4 : 0
//var float mask_sample_mode_desired :  : _mask_sample_mode_desired : -1 : 1
//var float mask_specify_num_triads :  : _mask_specify_num_triads : -1 : 1
//var float mask_triad_size_desired :  : _mask_triad_size_desired : -1 : 1
//var float mask_num_triads_desired :  : _mask_num_triads_desired : -1 : 1
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 color : $vin.COLOR :  : 1 : 0
//var float2 tex_uv : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float2 main_vertex.src_tex_uv_wrap : $vout.TEXCOORD0 : TEX0 : -1 : 1
//var float2 main_vertex.tile_uv_wrap : $vout.TEXCOORD1 : TEX1 : -1 : 1
//var float2 main_vertex.resize_magnification_scale : $vout.TEXCOORD2 : TEX2 : -1 : 1
//var float2 main_vertex.src_dxdy : $vout.TEXCOORD3 : TEX3 : -1 : 1
//var float2 main_vertex.tile_size_uv : $vout.TEXCOORD4 : TEX4 : -1 : 1
//var float2 main_vertex.input_tiles_per_texture : $vout.TEXCOORD5 : TEX5 : -1 : 1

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
    vec2 _src_tex_uv_wrap1;
    vec2 _tile_uv_wrap1;
    vec2 _resize_magnification_scale;
    vec2 _src_dxdy;
    vec2 _tile_size_uv1;
    vec2 _input_tiles_per_texture1;
};

float _TMP1;
float _TMP8;
float _TMP7;
float _TMP6;
float _TMP5;
vec2 _TMP9;
float _TMP3;
float _TMP2;
uniform vec4 _modelViewProj1[4];
uniform input _IN1;
vec4 _r0070;
vec2 _TMP79;
float _desired_tile_size_x0080;
float _temp_tile_size_x0080;
vec2 _max_tile_size0080;
vec2 _reclamped_tile_size0080;
vec2 _final_resized_tile_size0080;
bool _TMP81;
float _b0083;
vec2 _TMP88;
vec2 _x0105;
uniform float _mask_sample_mode_desired;
uniform float _mask_specify_num_triads;
uniform float _mask_triad_size_desired;
uniform float _mask_num_triads_desired;
float _mask_min_allowed_tile_size;

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    vec2 _estimated_viewport_size1;
    vec2 _output_tiles_this_pass;
    vec2 _output_video_uv;
    vec2 _tile_uv_wrap;
    vec2 _input_tile_size;
    vec2 _tile_size_uv;
    vec2 _input_tiles_per_texture;
    vec2 _src_tex_uv_wrap;

    _TMP2 = floor(-1.60000000E+01);
    _mask_min_allowed_tile_size = -_TMP2;
    _r0070.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0070.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0070.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0070.w = dot(_modelViewProj1[3], gl_Vertex);
    _estimated_viewport_size1 = _IN1._output_size/vec2( 6.25000000E-02, 6.25000000E-02);
    _TMP81 = true;
    _b0083 = _estimated_viewport_size1.x/_mask_num_triads_desired;
    _TMP3 = _mask_triad_size_desired + _mask_specify_num_triads*(_b0083 - _mask_triad_size_desired);
    _desired_tile_size_x0080 = 8.00000000E+00*_TMP3;
    if (_mask_sample_mode_desired > 5.00000000E-01) { // if begin
        _TMP79 = vec2(_desired_tile_size_x0080, _desired_tile_size_x0080);
        _TMP81 = false;
    } // end if
    if (_TMP81) { // if begin
        _temp_tile_size_x0080 = min(_desired_tile_size_x0080, 6.40000000E+01);
        _max_tile_size0080 = _IN1._output_size/2.00000000E+00;
        _TMP9 = min(_max_tile_size0080, vec2(_temp_tile_size_x0080, _temp_tile_size_x0080));
        _TMP88 = max(vec2(_mask_min_allowed_tile_size, _mask_min_allowed_tile_size), _TMP9);
        _TMP5 = min(_TMP88.x, _TMP88.y);
        _TMP6 = min(_TMP88.y, _TMP88.y);
        _reclamped_tile_size0080 = vec2(_TMP5, _TMP6);
        _TMP7 = abs(0.00000000E+00);
        _TMP8 = max(_TMP7, 1.52587891E-05);
        _x0105 = _reclamped_tile_size0080 + vec2(_TMP8, _TMP8);
        _final_resized_tile_size0080 = floor(_x0105);
        _TMP79 = _final_resized_tile_size0080;
    } // end if
    _output_tiles_this_pass = _IN1._output_size/_TMP79;
    _output_video_uv = (gl_MultiTexCoord0.xy*_IN1._texture_size)/_IN1._video_size;
    _tile_uv_wrap = _output_video_uv*_output_tiles_this_pass;
    _TMP1 = min(6.40000000E+01, _IN1._video_size.x);
    _input_tile_size = vec2(_TMP1, _TMP79.y);
    _tile_size_uv = _input_tile_size/_IN1._texture_size;
    _input_tiles_per_texture = _IN1._texture_size/_input_tile_size;
    _src_tex_uv_wrap = _tile_uv_wrap*_tile_size_uv;
    _OUT._resize_magnification_scale = _TMP79/_input_tile_size;
    _OUT._src_dxdy = vec2(1.00000000E+00/_IN1._texture_size.x, 0.00000000E+00);
    gl_TexCoord[2].xy = _OUT._resize_magnification_scale;
    gl_TexCoord[5].xy = _input_tiles_per_texture;
    gl_TexCoord[0].xy = _src_tex_uv_wrap;
    gl_TexCoord[3].xy = _OUT._src_dxdy;
    gl_TexCoord[1].xy = _tile_uv_wrap;
    gl_TexCoord[4].xy = _tile_size_uv;
    gl_Position = _r0070;
    return;
} // main end
