// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur7fast-horizontal-last-pass.cg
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

vec4 _ret_0;
vec3 _TMP1;
float _TMP8;
float _TMP7;
float _TMP6;
vec4 _TMP9;
uniform sampler2D _input_texture1;
vec3 _TMP15;
float _weight_sum_inv0018;
float _w010018;
float _w230018;
float _w01_ratio0018;
float _w23_ratio0018;
vec3 _sum0018;
float _TMP19;
float _TMP23;
float _TMP27;
vec2 _tex_coords0032;
vec2 _tex_coords0038;
vec2 _tex_coords0044;
vec2 _tex_coords0050;
vec4 _color0056;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP19 = pow(2.71828198E+00, -2.69917697E-01);
    _TMP23 = pow(2.71828198E+00, -1.07967079E+00);
    _TMP27 = pow(2.71828198E+00, -2.42925930E+00);
    _weight_sum_inv0018 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP19 + _TMP23 + _TMP27));
    _w010018 = 5.00000000E-01 + _TMP19;
    _w230018 = _TMP23 + _TMP27;
    _w01_ratio0018 = _TMP19/_w010018;
    _w23_ratio0018 = _TMP27/_w230018;
    _tex_coords0032 = gl_TexCoord[0].xy - (2.00000000E+00 + _w23_ratio0018)*gl_TexCoord[1].xy;
    _TMP9 = texture2D(_input_texture1, _tex_coords0032);
    _sum0018 = _w230018*_TMP9.xyz;
    _tex_coords0038 = gl_TexCoord[0].xy - _w01_ratio0018*gl_TexCoord[1].xy;
    _TMP9 = texture2D(_input_texture1, _tex_coords0038);
    _sum0018 = _sum0018 + _w010018*_TMP9.xyz;
    _tex_coords0044 = gl_TexCoord[0].xy + _w01_ratio0018*gl_TexCoord[1].xy;
    _TMP9 = texture2D(_input_texture1, _tex_coords0044);
    _sum0018 = _sum0018 + _w010018*_TMP9.xyz;
    _tex_coords0050 = gl_TexCoord[0].xy + (2.00000000E+00 + _w23_ratio0018)*gl_TexCoord[1].xy;
    _TMP9 = texture2D(_input_texture1, _tex_coords0050);
    _sum0018 = _sum0018 + _w230018*_TMP9.xyz;
    _TMP15 = _sum0018*_weight_sum_inv0018;
    _color0056 = vec4(_TMP15.x, _TMP15.y, _TMP15.z, 1.00000000E+00);
    _TMP6 = pow(_color0056.x, 4.54545438E-01);
    _TMP7 = pow(_color0056.y, 4.54545438E-01);
    _TMP8 = pow(_color0056.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP6, _TMP7, _TMP8);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0056.w);
    gl_FragColor = _ret_0;
    return;
} // main end
