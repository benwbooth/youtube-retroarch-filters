// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur11fast-horizontal.cg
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

vec4 _TMP6;
uniform sampler2D _input_texture1;
vec3 _TMP11;
float _weight_sum_inv0014;
float _w010014;
float _w230014;
float _w450014;
float _w01_ratio0014;
float _w23_ratio0014;
float _w45_ratio0014;
vec3 _sum0014;
float _TMP15;
float _TMP19;
float _TMP23;
float _TMP27;
float _TMP31;
vec2 _tex_coords0036;
vec2 _tex_coords0042;
vec2 _tex_coords0048;
vec2 _tex_coords0054;
vec2 _tex_coords0060;
vec2 _tex_coords0066;
vec4 _color0072;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP15 = pow(2.71828198E+00, -1.07180931E-01);
    _TMP19 = pow(2.71828198E+00, -4.28723723E-01);
    _TMP23 = pow(2.71828198E+00, -9.64628398E-01);
    _TMP27 = pow(2.71828198E+00, -1.71489489E+00);
    _TMP31 = pow(2.71828198E+00, -2.67952323E+00);
    _weight_sum_inv0014 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP15 + _TMP19 + _TMP23 + _TMP27 + _TMP31));
    _w010014 = 5.00000000E-01 + _TMP15;
    _w230014 = _TMP19 + _TMP23;
    _w450014 = _TMP27 + _TMP31;
    _w01_ratio0014 = _TMP15/_w010014;
    _w23_ratio0014 = _TMP23/_w230014;
    _w45_ratio0014 = _TMP31/_w450014;
    _tex_coords0036 = gl_TexCoord[0].xy - (4.00000000E+00 + _w45_ratio0014)*gl_TexCoord[1].xy;
    _TMP6 = texture2D(_input_texture1, _tex_coords0036);
    _sum0014 = _w450014*_TMP6.xyz;
    _tex_coords0042 = gl_TexCoord[0].xy - (2.00000000E+00 + _w23_ratio0014)*gl_TexCoord[1].xy;
    _TMP6 = texture2D(_input_texture1, _tex_coords0042);
    _sum0014 = _sum0014 + _w230014*_TMP6.xyz;
    _tex_coords0048 = gl_TexCoord[0].xy - _w01_ratio0014*gl_TexCoord[1].xy;
    _TMP6 = texture2D(_input_texture1, _tex_coords0048);
    _sum0014 = _sum0014 + _w010014*_TMP6.xyz;
    _tex_coords0054 = gl_TexCoord[0].xy + _w01_ratio0014*gl_TexCoord[1].xy;
    _TMP6 = texture2D(_input_texture1, _tex_coords0054);
    _sum0014 = _sum0014 + _w010014*_TMP6.xyz;
    _tex_coords0060 = gl_TexCoord[0].xy + (2.00000000E+00 + _w23_ratio0014)*gl_TexCoord[1].xy;
    _TMP6 = texture2D(_input_texture1, _tex_coords0060);
    _sum0014 = _sum0014 + _w230014*_TMP6.xyz;
    _tex_coords0066 = gl_TexCoord[0].xy + (4.00000000E+00 + _w45_ratio0014)*gl_TexCoord[1].xy;
    _TMP6 = texture2D(_input_texture1, _tex_coords0066);
    _sum0014 = _sum0014 + _w450014*_TMP6.xyz;
    _TMP11 = _sum0014*_weight_sum_inv0014;
    _color0072 = vec4(_TMP11.x, _TMP11.y, _TMP11.z, 1.00000000E+00);
    gl_FragColor = _color0072;
    return;
} // main end
