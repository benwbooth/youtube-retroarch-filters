// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur5x5.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.input_texture : TEXUNIT0
//semantic main_fragment.IN
//var sampler2D input_texture : TEXUNIT0 : _input_texture1 0 : 1 : 1
//var float2 VAR.tex_uv : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VAR.blur_dxdy : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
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
    vec2 _tex_uv1;
    vec2 _blur_dxdy;
};

vec4 _TMP12;
float _TMP2;
float _TMP1;
float _TMP0;
uniform sampler2D _input_texture1;
vec3 _TMP17;
float _texel1to2ratio0020;
vec2 _sample1R_texel_offset0020;
vec2 _sample2d_texel_offset0020;
float _w10020;
float _w20020;
float _weight_sum_inv0020;
vec2 _dxdy_mirror_x0020;
vec2 _dxdy_mirror_y0020;
vec2 _dxdy_mirror_xy0020;
vec3 _sample0C0020;
vec3 _sample1R0020;
vec3 _sample1D0020;
vec3 _sample1L0020;
vec3 _sample1U0020;
vec3 _sample2d0020;
vec3 _sample2c0020;
vec3 _sample2b0020;
vec3 _sum0020;
float _TMP21;
float _TMP25;
float _TMP31;
float _x0032;
float _TMP37;
float _x0038;
float _TMP43;
float _x0044;
vec2 _tex_coords0054;
vec2 _tex_coords0060;
vec2 _tex_coords0066;
vec2 _tex_coords0072;
vec2 _tex_coords0078;
vec2 _tex_coords0084;
vec2 _tex_coords0090;
vec2 _tex_coords0096;
vec4 _color0102;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP21 = pow(2.71828198E+00, -5.15794277E-01);
    _TMP25 = pow(2.71828198E+00, -2.06317711E+00);
    _texel1to2ratio0020 = _TMP25/(_TMP21 + _TMP25);
    _sample1R_texel_offset0020 = vec2( 1.00000000E+00, 0.00000000E+00) + vec2(_texel1to2ratio0020, 0.00000000E+00);
    _sample2d_texel_offset0020 = vec2( 1.00000000E+00, 1.00000000E+00) + vec2(_texel1to2ratio0020, _texel1to2ratio0020);
    _TMP0 = dot(vec2( 1.00000000E+00, 1.00000000E+00), vec2( 1.00000000E+00, 1.00000000E+00));
    _x0032 = -_TMP0*5.15794277E-01;
    _TMP31 = pow(2.71828198E+00, _x0032);
    _TMP1 = dot(vec2( 2.00000000E+00, 1.00000000E+00), vec2( 2.00000000E+00, 1.00000000E+00));
    _x0038 = -_TMP1*5.15794277E-01;
    _TMP37 = pow(2.71828198E+00, _x0038);
    _TMP2 = dot(vec2( 2.00000000E+00, 2.00000000E+00), vec2( 2.00000000E+00, 2.00000000E+00));
    _x0044 = -_TMP2*5.15794277E-01;
    _TMP43 = pow(2.71828198E+00, _x0044);
    _w10020 = _TMP21 + _TMP25;
    _w20020 = _TMP31 + 2.00000000E+00*_TMP37 + _TMP43;
    _weight_sum_inv0020 = 1.00000000E+00/(1.00000000E+00 + 4.00000000E+00*(_w10020 + _w20020));
    _dxdy_mirror_x0020 = gl_TexCoord[1].xy*vec2( -1.00000000E+00, 1.00000000E+00);
    _dxdy_mirror_y0020 = gl_TexCoord[1].xy*vec2( 1.00000000E+00, -1.00000000E+00);
    _dxdy_mirror_xy0020 = -gl_TexCoord[1].xy;
    _TMP12 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _sample0C0020 = _TMP12.xyz;
    _tex_coords0054 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample1R_texel_offset0020;
    _TMP12 = texture2D(_input_texture1, _tex_coords0054);
    _sample1R0020 = _TMP12.xyz;
    _tex_coords0060 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample1R_texel_offset0020.yx;
    _TMP12 = texture2D(_input_texture1, _tex_coords0060);
    _sample1D0020 = _TMP12.xyz;
    _tex_coords0066 = gl_TexCoord[0].xy - gl_TexCoord[1].xy*_sample1R_texel_offset0020;
    _TMP12 = texture2D(_input_texture1, _tex_coords0066);
    _sample1L0020 = _TMP12.xyz;
    _tex_coords0072 = gl_TexCoord[0].xy - gl_TexCoord[1].xy*_sample1R_texel_offset0020.yx;
    _TMP12 = texture2D(_input_texture1, _tex_coords0072);
    _sample1U0020 = _TMP12.xyz;
    _tex_coords0078 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample2d_texel_offset0020;
    _TMP12 = texture2D(_input_texture1, _tex_coords0078);
    _sample2d0020 = _TMP12.xyz;
    _tex_coords0084 = gl_TexCoord[0].xy + _dxdy_mirror_x0020*_sample2d_texel_offset0020;
    _TMP12 = texture2D(_input_texture1, _tex_coords0084);
    _sample2c0020 = _TMP12.xyz;
    _tex_coords0090 = gl_TexCoord[0].xy + _dxdy_mirror_y0020*_sample2d_texel_offset0020;
    _TMP12 = texture2D(_input_texture1, _tex_coords0090);
    _sample2b0020 = _TMP12.xyz;
    _tex_coords0096 = gl_TexCoord[0].xy + _dxdy_mirror_xy0020*_sample2d_texel_offset0020;
    _TMP12 = texture2D(_input_texture1, _tex_coords0096);
    _sum0020 = _sample0C0020 + _w10020*(_sample1R0020 + _sample1D0020 + _sample1L0020 + _sample1U0020);
    _sum0020 = _sum0020 + _w20020*(_TMP12.xyz + _sample2b0020 + _sample2c0020 + _sample2d0020);
    _TMP17 = _sum0020*_weight_sum_inv0020;
    _color0102 = vec4(_TMP17.x, _TMP17.y, _TMP17.z, 1.00000000E+00);
    gl_FragColor = _color0102;
    return;
} // main end
