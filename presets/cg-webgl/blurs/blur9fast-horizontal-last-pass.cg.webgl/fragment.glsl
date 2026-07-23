// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur9fast-horizontal-last-pass.cg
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
float _TMP9;
float _TMP8;
float _TMP7;
vec4 _TMP10;
uniform sampler2D _input_texture1;
vec3 _TMP16;
float _weight_sum_inv0019;
float _w120019;
float _w340019;
float _w12_ratio0019;
float _w34_ratio0019;
vec3 _sum0019;
float _TMP20;
float _TMP24;
float _TMP28;
float _TMP32;
vec2 _tex_coords0037;
vec2 _tex_coords0043;
vec2 _tex_coords0055;
vec2 _tex_coords0061;
vec4 _color0067;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP20 = pow(2.71828198E+00, -1.62647530E-01);
    _TMP24 = pow(2.71828198E+00, -6.50590122E-01);
    _TMP28 = pow(2.71828198E+00, -1.46382773E+00);
    _TMP32 = pow(2.71828198E+00, -2.60236049E+00);
    _weight_sum_inv0019 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP20 + _TMP24 + _TMP28 + _TMP32));
    _w120019 = _TMP20 + _TMP24;
    _w340019 = _TMP28 + _TMP32;
    _w12_ratio0019 = _TMP24/_w120019;
    _w34_ratio0019 = _TMP32/_w340019;
    _tex_coords0037 = gl_TexCoord[0].xy - (3.00000000E+00 + _w34_ratio0019)*gl_TexCoord[1].xy;
    _TMP10 = texture2D(_input_texture1, _tex_coords0037);
    _sum0019 = _w340019*_TMP10.xyz;
    _tex_coords0043 = gl_TexCoord[0].xy - (1.00000000E+00 + _w12_ratio0019)*gl_TexCoord[1].xy;
    _TMP10 = texture2D(_input_texture1, _tex_coords0043);
    _sum0019 = _sum0019 + _w120019*_TMP10.xyz;
    _TMP10 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _sum0019 = _sum0019 + _TMP10.xyz;
    _tex_coords0055 = gl_TexCoord[0].xy + (1.00000000E+00 + _w12_ratio0019)*gl_TexCoord[1].xy;
    _TMP10 = texture2D(_input_texture1, _tex_coords0055);
    _sum0019 = _sum0019 + _w120019*_TMP10.xyz;
    _tex_coords0061 = gl_TexCoord[0].xy + (3.00000000E+00 + _w34_ratio0019)*gl_TexCoord[1].xy;
    _TMP10 = texture2D(_input_texture1, _tex_coords0061);
    _sum0019 = _sum0019 + _w340019*_TMP10.xyz;
    _TMP16 = _sum0019*_weight_sum_inv0019;
    _color0067 = vec4(_TMP16.x, _TMP16.y, _TMP16.z, 1.00000000E+00);
    _TMP7 = pow(_color0067.x, 4.54545438E-01);
    _TMP8 = pow(_color0067.y, 4.54545438E-01);
    _TMP9 = pow(_color0067.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP7, _TMP8, _TMP9);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0067.w);
    gl_FragColor = _ret_0;
    return;
} // main end
