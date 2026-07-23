// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur11fast-horizontal-last-pass-gamma-encode-every-fbo.cg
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
vec3 _TMP13;
uniform sampler2D _input_texture1;
vec3 _TMP20;
float _weight_sum_inv0023;
float _w010023;
float _w230023;
float _w450023;
float _w01_ratio0023;
float _w23_ratio0023;
float _w45_ratio0023;
vec3 _sum0023;
float _TMP24;
float _TMP28;
float _TMP32;
float _TMP36;
float _TMP40;
vec4 _TMP44;
vec2 _tex_coords0045;
vec4 _TMP62;
vec2 _tex_coords0063;
vec4 _TMP80;
vec2 _tex_coords0081;
vec4 _TMP98;
vec2 _tex_coords0099;
vec4 _TMP116;
vec2 _tex_coords0117;
vec4 _TMP134;
vec2 _tex_coords0135;
vec4 _color0153;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP24 = pow(2.71828198E+00, -1.07180931E-01);
    _TMP28 = pow(2.71828198E+00, -4.28723723E-01);
    _TMP32 = pow(2.71828198E+00, -9.64628398E-01);
    _TMP36 = pow(2.71828198E+00, -1.71489489E+00);
    _TMP40 = pow(2.71828198E+00, -2.67952323E+00);
    _weight_sum_inv0023 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP24 + _TMP28 + _TMP32 + _TMP36 + _TMP40));
    _w010023 = 5.00000000E-01 + _TMP24;
    _w230023 = _TMP28 + _TMP32;
    _w450023 = _TMP36 + _TMP40;
    _w01_ratio0023 = _TMP24/_w010023;
    _w23_ratio0023 = _TMP32/_w230023;
    _w45_ratio0023 = _TMP40/_w450023;
    _tex_coords0045 = gl_TexCoord[0].xy - (4.00000000E+00 + _w45_ratio0023)*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0045);
    _TMP8 = pow(_TMP11.x, 2.20000005E+00);
    _TMP9 = pow(_TMP11.y, 2.20000005E+00);
    _TMP10 = pow(_TMP11.z, 2.20000005E+00);
    _TMP13 = vec3(_TMP8, _TMP9, _TMP10);
    _TMP44 = vec4(_TMP13.x, _TMP13.y, _TMP13.z, _TMP11.w);
    _sum0023 = _w450023*_TMP44.xyz;
    _tex_coords0063 = gl_TexCoord[0].xy - (2.00000000E+00 + _w23_ratio0023)*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0063);
    _TMP8 = pow(_TMP11.x, 2.20000005E+00);
    _TMP9 = pow(_TMP11.y, 2.20000005E+00);
    _TMP10 = pow(_TMP11.z, 2.20000005E+00);
    _TMP13 = vec3(_TMP8, _TMP9, _TMP10);
    _TMP62 = vec4(_TMP13.x, _TMP13.y, _TMP13.z, _TMP11.w);
    _sum0023 = _sum0023 + _w230023*_TMP62.xyz;
    _tex_coords0081 = gl_TexCoord[0].xy - _w01_ratio0023*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0081);
    _TMP8 = pow(_TMP11.x, 2.20000005E+00);
    _TMP9 = pow(_TMP11.y, 2.20000005E+00);
    _TMP10 = pow(_TMP11.z, 2.20000005E+00);
    _TMP13 = vec3(_TMP8, _TMP9, _TMP10);
    _TMP80 = vec4(_TMP13.x, _TMP13.y, _TMP13.z, _TMP11.w);
    _sum0023 = _sum0023 + _w010023*_TMP80.xyz;
    _tex_coords0099 = gl_TexCoord[0].xy + _w01_ratio0023*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0099);
    _TMP8 = pow(_TMP11.x, 2.20000005E+00);
    _TMP9 = pow(_TMP11.y, 2.20000005E+00);
    _TMP10 = pow(_TMP11.z, 2.20000005E+00);
    _TMP13 = vec3(_TMP8, _TMP9, _TMP10);
    _TMP98 = vec4(_TMP13.x, _TMP13.y, _TMP13.z, _TMP11.w);
    _sum0023 = _sum0023 + _w010023*_TMP98.xyz;
    _tex_coords0117 = gl_TexCoord[0].xy + (2.00000000E+00 + _w23_ratio0023)*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0117);
    _TMP8 = pow(_TMP11.x, 2.20000005E+00);
    _TMP9 = pow(_TMP11.y, 2.20000005E+00);
    _TMP10 = pow(_TMP11.z, 2.20000005E+00);
    _TMP13 = vec3(_TMP8, _TMP9, _TMP10);
    _TMP116 = vec4(_TMP13.x, _TMP13.y, _TMP13.z, _TMP11.w);
    _sum0023 = _sum0023 + _w230023*_TMP116.xyz;
    _tex_coords0135 = gl_TexCoord[0].xy + (4.00000000E+00 + _w45_ratio0023)*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0135);
    _TMP8 = pow(_TMP11.x, 2.20000005E+00);
    _TMP9 = pow(_TMP11.y, 2.20000005E+00);
    _TMP10 = pow(_TMP11.z, 2.20000005E+00);
    _TMP13 = vec3(_TMP8, _TMP9, _TMP10);
    _TMP134 = vec4(_TMP13.x, _TMP13.y, _TMP13.z, _TMP11.w);
    _sum0023 = _sum0023 + _w450023*_TMP134.xyz;
    _TMP20 = _sum0023*_weight_sum_inv0023;
    _color0153 = vec4(_TMP20.x, _TMP20.y, _TMP20.z, 1.00000000E+00);
    _TMP8 = pow(_color0153.x, 4.54545438E-01);
    _TMP9 = pow(_color0153.y, 4.54545438E-01);
    _TMP10 = pow(_color0153.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP8, _TMP9, _TMP10);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0153.w);
    gl_FragColor = _ret_0;
    return;
} // main end
