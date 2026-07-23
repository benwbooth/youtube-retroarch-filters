// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-scanlines-horizontal-apply-mask-fake-bloom.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//semantic main_vertex.MASK_RESIZE
//semantic main_vertex.ORIG_LINEARIZED
//semantic main_vertex.VERTICAL_SCANLINES
//semantic main_vertex.BLOOM_APPROX
//semantic main_vertex.HALATION_BLUR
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
//var float2 MASK_RESIZE.tex_coord :  :  : 5 : 0
//var float2 MASK_RESIZE.video_size :  : _MASK_RESIZE1._video_size1 : 5 : 1
//var float2 MASK_RESIZE.texture_size :  : _MASK_RESIZE1._texture_size1 : 5 : 1
//var float2 MASK_RESIZE.output_size :  :  : 5 : 0
//var sampler2D MASK_RESIZE.texture :  :  : 5 : 0
//var float2 VERTICAL_SCANLINES.tex_coord :  :  : 7 : 0
//var float2 VERTICAL_SCANLINES.video_size :  : _VERTICAL_SCANLINES1._video_size1 : 7 : 1
//var float2 VERTICAL_SCANLINES.texture_size :  : _VERTICAL_SCANLINES1._texture_size1 : 7 : 1
//var float2 VERTICAL_SCANLINES.output_size :  :  : 7 : 0
//var sampler2D VERTICAL_SCANLINES.texture :  :  : 7 : 0
//var float2 BLOOM_APPROX.tex_coord :  :  : 8 : 0
//var float2 BLOOM_APPROX.video_size :  : _BLOOM_APPROX1._video_size1 : 8 : 1
//var float2 BLOOM_APPROX.texture_size :  : _BLOOM_APPROX1._texture_size1 : 8 : 1
//var float2 BLOOM_APPROX.output_size :  :  : 8 : 0
//var sampler2D BLOOM_APPROX.texture :  :  : 8 : 0
//var float2 HALATION_BLUR.tex_coord :  :  : 9 : 0
//var float2 HALATION_BLUR.video_size :  : _HALATION_BLUR1._video_size1 : 9 : 1
//var float2 HALATION_BLUR.texture_size :  : _HALATION_BLUR1._texture_size1 : 9 : 1
//var float2 HALATION_BLUR.output_size :  :  : 9 : 0
//var sampler2D HALATION_BLUR.texture :  :  : 9 : 0
//var float mask_sample_mode_desired :  : _mask_sample_mode_desired : -1 : 1
//var float mask_specify_num_triads :  : _mask_specify_num_triads : -1 : 1
//var float mask_triad_size_desired :  : _mask_triad_size_desired : -1 : 1
//var float mask_num_triads_desired :  : _mask_num_triads_desired : -1 : 1
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 color : $vin.COLOR :  : 1 : 0
//var float2 tex_uv : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float2 main_vertex.video_uv : $vout.TEXCOORD0 : TEX0 : -1 : 1
//var float2 main_vertex.scanline_tex_uv : $vout.TEXCOORD1 : TEX1 : -1 : 1
//var float2 main_vertex.blur3x3_tex_uv : $vout.TEXCOORD2 : TEX2 : -1 : 1
//var float2 main_vertex.halation_tex_uv : $vout.TEXCOORD3 : TEX3 : -1 : 1
//var float2 main_vertex.scanline_texture_size_inv : $vout.TEXCOORD4 : TEX4 : -1 : 1
//var float4 main_vertex.mask_tile_start_uv_and_size : $vout.TEXCOORD5 : TEX5 : -1 : 1
//var float2 main_vertex.mask_tiles_per_screen : $vout.TEXCOORD6 : TEX6 : -1 : 1

#version 110

struct orig {
    vec2 _tex_coord;
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    sampler2D _texture;
};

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
    vec2 _video_uv1;
    vec2 _scanline_tex_uv;
    vec2 _blur3x3_tex_uv;
    vec2 _halation_tex_uv;
    vec2 _scanline_texture_size_inv1;
    vec4 _mask_tile_start_uv_and_size;
    vec2 _mask_tiles_per_screen2;
};

float _TMP9;
float _TMP8;
float _TMP7;
float _TMP6;
vec2 _TMP10;
float _TMP4;
vec2 _TMP2;
vec2 _TMP1;
float _TMP3;
uniform vec4 _modelViewProj1[4];
uniform input _IN1;
uniform orig _MASK_RESIZE1;
uniform orig _VERTICAL_SCANLINES1;
uniform orig _BLOOM_APPROX1;
uniform orig _HALATION_BLUR1;
vec4 _r0078;
vec4 _TMP89;
vec2 _mask_tile_uv_size10090;
vec2 _skipped_tiles10090;
vec2 _mask_tile_start_uv10090;
vec2 _mask_tiles_per_screen0090;
vec2 _TMP93;
float _desired_tile_size_x0094;
float _temp_tile_size_x0094;
vec2 _max_tile_size0094;
vec2 _reclamped_tile_size0094;
vec2 _final_resized_tile_size0094;
bool _TMP95;
float _b0097;
vec2 _TMP102;
vec2 _x0119;
uniform float _mask_sample_mode_desired;
uniform float _mask_specify_num_triads;
uniform float _mask_triad_size_desired;
uniform float _mask_num_triads_desired;
float _mask_min_allowed_tile_size;

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    vec2 _video_uv;
    vec2 _scanline_texture_size_inv;

    _TMP3 = floor(-1.60000000E+01);
    _mask_min_allowed_tile_size = -_TMP3;
    _r0078.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0078.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0078.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0078.w = dot(_modelViewProj1[3], gl_Vertex);
    _video_uv = (gl_MultiTexCoord0.xy*_IN1._texture_size)/_IN1._video_size;
    _scanline_texture_size_inv = vec2( 1.00000000E+00, 1.00000000E+00)/_VERTICAL_SCANLINES1._texture_size1;
    _OUT._scanline_tex_uv = _video_uv*_VERTICAL_SCANLINES1._video_size1*_scanline_texture_size_inv;
    _OUT._blur3x3_tex_uv = (_video_uv*_BLOOM_APPROX1._video_size1)/_BLOOM_APPROX1._texture_size1;
    _OUT._halation_tex_uv = (_video_uv*_HALATION_BLUR1._video_size1)/_HALATION_BLUR1._texture_size1;
    if (_mask_sample_mode_desired < 5.00000000E-01) { // if begin
        _TMP1 = _MASK_RESIZE1._texture_size1;
    } else {
        _TMP1 = vec2( 5.12000000E+02, 5.12000000E+02);
    } // end if
    if (_mask_sample_mode_desired < 5.00000000E-01) { // if begin
        _TMP2 = _MASK_RESIZE1._video_size1;
    } else {
        _TMP2 = vec2( 5.12000000E+02, 5.12000000E+02);
    } // end if
    _TMP95 = true;
    _b0097 = _IN1._output_size.x/_mask_num_triads_desired;
    _TMP4 = _mask_triad_size_desired + _mask_specify_num_triads*(_b0097 - _mask_triad_size_desired);
    _desired_tile_size_x0094 = 8.00000000E+00*_TMP4;
    if (_mask_sample_mode_desired > 5.00000000E-01) { // if begin
        _TMP93 = vec2(_desired_tile_size_x0094, _desired_tile_size_x0094);
        _TMP95 = false;
    } // end if
    if (_TMP95) { // if begin
        _temp_tile_size_x0094 = min(_desired_tile_size_x0094, 6.40000000E+01);
        _max_tile_size0094 = _TMP2/2.00000000E+00;
        _TMP10 = min(_max_tile_size0094, vec2(_temp_tile_size_x0094, _temp_tile_size_x0094));
        _TMP102 = max(vec2(_mask_min_allowed_tile_size, _mask_min_allowed_tile_size), _TMP10);
        _TMP6 = min(_TMP102.x, _TMP102.y);
        _TMP7 = min(_TMP102.y, _TMP102.y);
        _reclamped_tile_size0094 = vec2(_TMP6, _TMP7);
        _TMP8 = abs(0.00000000E+00);
        _TMP9 = max(_TMP8, 1.52587891E-05);
        _x0119 = _reclamped_tile_size0094 + vec2(_TMP9, _TMP9);
        _final_resized_tile_size0094 = floor(_x0119);
        _TMP93 = _final_resized_tile_size0094;
    } // end if
    if (_mask_sample_mode_desired < 5.00000000E-01) { // if begin
        _mask_tile_uv_size10090 = _TMP93/_TMP1;
        _skipped_tiles10090 = 0.00000000E+00/_TMP93;
        _mask_tile_start_uv10090 = _skipped_tiles10090*_mask_tile_uv_size10090;
        _mask_tiles_per_screen0090 = _IN1._output_size/_TMP93;
        _TMP89 = vec4(_mask_tile_start_uv10090.x, _mask_tile_start_uv10090.y, _mask_tile_uv_size10090.x, _mask_tile_uv_size10090.y);
    } else {
        if (_mask_sample_mode_desired > 1.50000000E+00) { // if begin
            _mask_tiles_per_screen0090 = _IN1._output_size/vec2( 5.12000000E+02, 5.12000000E+02);
        } else {
            _mask_tiles_per_screen0090 = _IN1._output_size/_TMP93;
        } // end if
        _TMP89 = vec4( 0.00000000E+00, 0.00000000E+00, 1.00000000E+00, 1.00000000E+00);
    } // end if
    gl_TexCoord[2].xy = _OUT._blur3x3_tex_uv;
    gl_TexCoord[5] = _TMP89;
    gl_TexCoord[0].xy = _video_uv;
    gl_TexCoord[3].xy = _OUT._halation_tex_uv;
    gl_TexCoord[6].xy = _mask_tiles_per_screen0090;
    gl_TexCoord[1].xy = _OUT._scanline_tex_uv;
    gl_TexCoord[4].xy = _scanline_texture_size_inv;
    gl_Position = _r0078;
    return;
} // main end
