// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-royale/src -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-royale/src/crt-royale-bloom-approx-fake-bloom.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//semantic main_vertex.ORIG_LINEARIZED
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
//var float2 ORIG_LINEARIZED.tex_coord :  :  : 5 : 0
//var float2 ORIG_LINEARIZED.video_size :  : _ORIG_LINEARIZED1._video_size1 : 5 : 1
//var float2 ORIG_LINEARIZED.texture_size :  : _ORIG_LINEARIZED1._texture_size1 : 5 : 1
//var float2 ORIG_LINEARIZED.output_size :  :  : 5 : 0
//var sampler2D ORIG_LINEARIZED.texture :  :  : 5 : 0
//var float geom_aspect_ratio_x :  : _geom_aspect_ratio_x : -1 : 1
//var float geom_aspect_ratio_y :  : _geom_aspect_ratio_y : -1 : 1
//var float interlace_1080i :  : _interlace_1080i : -1 : 1
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 color : $vin.COLOR :  : 1 : 0
//var float2 tex_uv : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float2 main_vertex.tex_uv : $vout.TEXCOORD0 : TEX0 : -1 : 1
//var float2 main_vertex.blur_dxdy : $vout.TEXCOORD1 : TEX1 : -1 : 1
//var float2 main_vertex.uv_scanline_step : $vout.TEXCOORD2 : TEX2 : -1 : 1
//var float main_vertex.estimated_viewport_size_x : $vout.TEXCOORD3 : TEX3 : -1 : 1
//var float2 main_vertex.texture_size_inv : $vout.TEXCOORD4 : TEX4 : -1 : 1
//var float2 main_vertex.tex_uv_to_pixel_scale : $vout.TEXCOORD5 : TEX5 : -1 : 1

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
    vec2 _tex_uv2;
    vec2 _blur_dxdy;
    vec2 _uv_scanline_step;
    float _estimated_viewport_size_x;
    vec2 _texture_size_inv1;
    vec2 _tex_uv_to_pixel_scale;
};

bool _TMP0;
bool _TMP2;
uniform vec4 _modelViewProj1[4];
uniform input _IN1;
uniform orig _ORIG_LINEARIZED1;
vec4 _r0056;
bool _sd_interlace10068;
uniform float _geom_aspect_ratio_x;
uniform float _geom_aspect_ratio_y;
uniform float _interlace_1080i;

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    vec2 _video_uv;
    vec2 _dxdy_min_scale;
    vec2 _texture_size_inv;
    vec2 _dxdy_scale1;
    float _y_step;
    vec2 _il_step_multiple;

    _r0056.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0056.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0056.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0056.w = dot(_modelViewProj1[3], gl_Vertex);
    _video_uv = (gl_MultiTexCoord0.xy*_IN1._texture_size)/_IN1._video_size;
    _OUT._tex_uv2 = (_video_uv*_ORIG_LINEARIZED1._video_size1)/_ORIG_LINEARIZED1._texture_size1;
    _OUT._estimated_viewport_size_x = (_IN1._video_size.y*_geom_aspect_ratio_x)/_geom_aspect_ratio_y;
    _dxdy_min_scale = _ORIG_LINEARIZED1._video_size1/_IN1._output_size;
    _texture_size_inv = vec2( 1.00000000E+00, 1.00000000E+00)/_ORIG_LINEARIZED1._texture_size1;
    _dxdy_scale1 = max(_dxdy_min_scale, vec2( 1.00000000E+00, 1.00000000E+00));
    _OUT._blur_dxdy = _dxdy_scale1*_texture_size_inv;
    _OUT._tex_uv_to_pixel_scale = (_IN1._output_size*_ORIG_LINEARIZED1._texture_size1)/_ORIG_LINEARIZED1._video_size1;
    _sd_interlace10068 = _ORIG_LINEARIZED1._video_size1.y > 2.88500000E+02 && _ORIG_LINEARIZED1._video_size1.y < 5.76500000E+02;
    if (bool(_interlace_1080i)) { // if begin
        _TMP2 = _ORIG_LINEARIZED1._video_size1.y > 1.07950000E+03 && _ORIG_LINEARIZED1._video_size1.y < 1.08050000E+03;
    } else {
        _TMP2 = false;
    } // end if
    _TMP0 = _sd_interlace10068 || _TMP2;
    _y_step = 1.00000000E+00 + float(_TMP0);
    _il_step_multiple = vec2(1.00000000E+00, _y_step);
    _OUT._uv_scanline_step = _il_step_multiple/_ORIG_LINEARIZED1._texture_size1;
    gl_TexCoord[2].xy = _OUT._uv_scanline_step;
    gl_TexCoord[5].xy = _OUT._tex_uv_to_pixel_scale;
    gl_TexCoord[0].xy = _OUT._tex_uv2;
    gl_TexCoord[3].x = _OUT._estimated_viewport_size_x;
    gl_TexCoord[1].xy = _OUT._blur_dxdy;
    gl_TexCoord[4].xy = _texture_size_inv;
    gl_Position = _r0056;
    return;
} // main end
