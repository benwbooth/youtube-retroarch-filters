// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur9resize-horizontal-last-pass.cg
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
float _TMP13;
float _TMP12;
float _TMP11;
vec4 _TMP14;
uniform sampler2D _input_texture1;
vec3 _TMP20;
float _weight_sum_inv0023;
vec3 _sum0023;
float _TMP24;
float _TMP28;
float _TMP32;
float _TMP36;
vec2 _tex_coords0041;
vec2 _tex_coords0047;
vec2 _tex_coords0053;
vec2 _tex_coords0059;
vec2 _tex_coords0071;
vec2 _tex_coords0077;
vec2 _tex_coords0083;
vec2 _tex_coords0089;
vec4 _color0095;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP24 = pow(2.71828198E+00, -1.62647530E-01);
    _TMP28 = pow(2.71828198E+00, -6.50590122E-01);
    _TMP32 = pow(2.71828198E+00, -1.46382773E+00);
    _TMP36 = pow(2.71828198E+00, -2.60236049E+00);
    _weight_sum_inv0023 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP24 + _TMP28 + _TMP32 + _TMP36));
    _tex_coords0041 = gl_TexCoord[0].xy - 4.00000000E+00*gl_TexCoord[1].xy;
    _TMP14 = texture2D(_input_texture1, _tex_coords0041);
    _sum0023 = _TMP36*_TMP14.xyz;
    _tex_coords0047 = gl_TexCoord[0].xy - 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP14 = texture2D(_input_texture1, _tex_coords0047);
    _sum0023 = _sum0023 + _TMP32*_TMP14.xyz;
    _tex_coords0053 = gl_TexCoord[0].xy - 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP14 = texture2D(_input_texture1, _tex_coords0053);
    _sum0023 = _sum0023 + _TMP28*_TMP14.xyz;
    _tex_coords0059 = gl_TexCoord[0].xy - gl_TexCoord[1].xy;
    _TMP14 = texture2D(_input_texture1, _tex_coords0059);
    _sum0023 = _sum0023 + _TMP24*_TMP14.xyz;
    _TMP14 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _sum0023 = _sum0023 + _TMP14.xyz;
    _tex_coords0071 = gl_TexCoord[0].xy + gl_TexCoord[1].xy;
    _TMP14 = texture2D(_input_texture1, _tex_coords0071);
    _sum0023 = _sum0023 + _TMP24*_TMP14.xyz;
    _tex_coords0077 = gl_TexCoord[0].xy + 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP14 = texture2D(_input_texture1, _tex_coords0077);
    _sum0023 = _sum0023 + _TMP28*_TMP14.xyz;
    _tex_coords0083 = gl_TexCoord[0].xy + 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP14 = texture2D(_input_texture1, _tex_coords0083);
    _sum0023 = _sum0023 + _TMP32*_TMP14.xyz;
    _tex_coords0089 = gl_TexCoord[0].xy + 4.00000000E+00*gl_TexCoord[1].xy;
    _TMP14 = texture2D(_input_texture1, _tex_coords0089);
    _sum0023 = _sum0023 + _TMP36*_TMP14.xyz;
    _TMP20 = _sum0023*_weight_sum_inv0023;
    _color0095 = vec4(_TMP20.x, _TMP20.y, _TMP20.z, 1.00000000E+00);
    _TMP11 = pow(_color0095.x, 4.54545438E-01);
    _TMP12 = pow(_color0095.y, 4.54545438E-01);
    _TMP13 = pow(_color0095.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP11, _TMP12, _TMP13);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0095.w);
    gl_FragColor = _ret_0;
    return;
} // main end
