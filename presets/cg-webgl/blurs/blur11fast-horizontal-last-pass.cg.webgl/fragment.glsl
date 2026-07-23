// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur11fast-horizontal-last-pass.cg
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
float _TMP10;
float _TMP9;
float _TMP8;
vec4 _TMP11;
uniform sampler2D _input_texture1;
vec3 _TMP17;
float _weight_sum_inv0020;
float _w010020;
float _w230020;
float _w450020;
float _w01_ratio0020;
float _w23_ratio0020;
float _w45_ratio0020;
vec3 _sum0020;
float _TMP21;
float _TMP25;
float _TMP29;
float _TMP33;
float _TMP37;
vec2 _tex_coords0042;
vec2 _tex_coords0048;
vec2 _tex_coords0054;
vec2 _tex_coords0060;
vec2 _tex_coords0066;
vec2 _tex_coords0072;
vec4 _color0078;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP21 = pow(2.71828198E+00, -1.07180931E-01);
    _TMP25 = pow(2.71828198E+00, -4.28723723E-01);
    _TMP29 = pow(2.71828198E+00, -9.64628398E-01);
    _TMP33 = pow(2.71828198E+00, -1.71489489E+00);
    _TMP37 = pow(2.71828198E+00, -2.67952323E+00);
    _weight_sum_inv0020 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP21 + _TMP25 + _TMP29 + _TMP33 + _TMP37));
    _w010020 = 5.00000000E-01 + _TMP21;
    _w230020 = _TMP25 + _TMP29;
    _w450020 = _TMP33 + _TMP37;
    _w01_ratio0020 = _TMP21/_w010020;
    _w23_ratio0020 = _TMP29/_w230020;
    _w45_ratio0020 = _TMP37/_w450020;
    _tex_coords0042 = gl_TexCoord[0].xy - (4.00000000E+00 + _w45_ratio0020)*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0042);
    _sum0020 = _w450020*_TMP11.xyz;
    _tex_coords0048 = gl_TexCoord[0].xy - (2.00000000E+00 + _w23_ratio0020)*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0048);
    _sum0020 = _sum0020 + _w230020*_TMP11.xyz;
    _tex_coords0054 = gl_TexCoord[0].xy - _w01_ratio0020*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0054);
    _sum0020 = _sum0020 + _w010020*_TMP11.xyz;
    _tex_coords0060 = gl_TexCoord[0].xy + _w01_ratio0020*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0060);
    _sum0020 = _sum0020 + _w010020*_TMP11.xyz;
    _tex_coords0066 = gl_TexCoord[0].xy + (2.00000000E+00 + _w23_ratio0020)*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0066);
    _sum0020 = _sum0020 + _w230020*_TMP11.xyz;
    _tex_coords0072 = gl_TexCoord[0].xy + (4.00000000E+00 + _w45_ratio0020)*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0072);
    _sum0020 = _sum0020 + _w450020*_TMP11.xyz;
    _TMP17 = _sum0020*_weight_sum_inv0020;
    _color0078 = vec4(_TMP17.x, _TMP17.y, _TMP17.z, 1.00000000E+00);
    _TMP8 = pow(_color0078.x, 4.54545438E-01);
    _TMP9 = pow(_color0078.y, 4.54545438E-01);
    _TMP10 = pow(_color0078.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP8, _TMP9, _TMP10);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0078.w);
    gl_FragColor = _ret_0;
    return;
} // main end
