// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur7fast-horizontal.cg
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

vec4 _TMP4;
uniform sampler2D _input_texture1;
vec3 _TMP9;
float _weight_sum_inv0012;
float _w010012;
float _w230012;
float _w01_ratio0012;
float _w23_ratio0012;
vec3 _sum0012;
float _TMP13;
float _TMP17;
float _TMP21;
vec2 _tex_coords0026;
vec2 _tex_coords0032;
vec2 _tex_coords0038;
vec2 _tex_coords0044;
vec4 _color0050;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP13 = pow(2.71828198E+00, -2.69917697E-01);
    _TMP17 = pow(2.71828198E+00, -1.07967079E+00);
    _TMP21 = pow(2.71828198E+00, -2.42925930E+00);
    _weight_sum_inv0012 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP13 + _TMP17 + _TMP21));
    _w010012 = 5.00000000E-01 + _TMP13;
    _w230012 = _TMP17 + _TMP21;
    _w01_ratio0012 = _TMP13/_w010012;
    _w23_ratio0012 = _TMP21/_w230012;
    _tex_coords0026 = gl_TexCoord[0].xy - (2.00000000E+00 + _w23_ratio0012)*gl_TexCoord[1].xy;
    _TMP4 = texture2D(_input_texture1, _tex_coords0026);
    _sum0012 = _w230012*_TMP4.xyz;
    _tex_coords0032 = gl_TexCoord[0].xy - _w01_ratio0012*gl_TexCoord[1].xy;
    _TMP4 = texture2D(_input_texture1, _tex_coords0032);
    _sum0012 = _sum0012 + _w010012*_TMP4.xyz;
    _tex_coords0038 = gl_TexCoord[0].xy + _w01_ratio0012*gl_TexCoord[1].xy;
    _TMP4 = texture2D(_input_texture1, _tex_coords0038);
    _sum0012 = _sum0012 + _w010012*_TMP4.xyz;
    _tex_coords0044 = gl_TexCoord[0].xy + (2.00000000E+00 + _w23_ratio0012)*gl_TexCoord[1].xy;
    _TMP4 = texture2D(_input_texture1, _tex_coords0044);
    _sum0012 = _sum0012 + _w230012*_TMP4.xyz;
    _TMP9 = _sum0012*_weight_sum_inv0012;
    _color0050 = vec4(_TMP9.x, _TMP9.y, _TMP9.z, 1.00000000E+00);
    gl_FragColor = _color0050;
    return;
} // main end
