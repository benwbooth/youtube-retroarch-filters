// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur11resize-horizontal.cg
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

vec4 _TMP11;
uniform sampler2D _input_texture1;
vec3 _TMP16;
float _weight_sum_inv0019;
vec3 _sum0019;
float _TMP20;
float _TMP24;
float _TMP28;
float _TMP32;
float _TMP36;
vec2 _tex_coords0041;
vec2 _tex_coords0047;
vec2 _tex_coords0053;
vec2 _tex_coords0059;
vec2 _tex_coords0065;
vec2 _tex_coords0077;
vec2 _tex_coords0083;
vec2 _tex_coords0089;
vec2 _tex_coords0095;
vec2 _tex_coords0101;
vec4 _color0107;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP20 = pow(2.71828198E+00, -1.07180931E-01);
    _TMP24 = pow(2.71828198E+00, -4.28723723E-01);
    _TMP28 = pow(2.71828198E+00, -9.64628398E-01);
    _TMP32 = pow(2.71828198E+00, -1.71489489E+00);
    _TMP36 = pow(2.71828198E+00, -2.67952323E+00);
    _weight_sum_inv0019 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP20 + _TMP24 + _TMP28 + _TMP32 + _TMP36));
    _tex_coords0041 = gl_TexCoord[0].xy - 5.00000000E+00*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0041);
    _sum0019 = _TMP36*_TMP11.xyz;
    _tex_coords0047 = gl_TexCoord[0].xy - 4.00000000E+00*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0047);
    _sum0019 = _sum0019 + _TMP32*_TMP11.xyz;
    _tex_coords0053 = gl_TexCoord[0].xy - 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0053);
    _sum0019 = _sum0019 + _TMP28*_TMP11.xyz;
    _tex_coords0059 = gl_TexCoord[0].xy - 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0059);
    _sum0019 = _sum0019 + _TMP24*_TMP11.xyz;
    _tex_coords0065 = gl_TexCoord[0].xy - gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0065);
    _sum0019 = _sum0019 + _TMP20*_TMP11.xyz;
    _TMP11 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _sum0019 = _sum0019 + _TMP11.xyz;
    _tex_coords0077 = gl_TexCoord[0].xy + gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0077);
    _sum0019 = _sum0019 + _TMP20*_TMP11.xyz;
    _tex_coords0083 = gl_TexCoord[0].xy + 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0083);
    _sum0019 = _sum0019 + _TMP24*_TMP11.xyz;
    _tex_coords0089 = gl_TexCoord[0].xy + 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0089);
    _sum0019 = _sum0019 + _TMP28*_TMP11.xyz;
    _tex_coords0095 = gl_TexCoord[0].xy + 4.00000000E+00*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0095);
    _sum0019 = _sum0019 + _TMP32*_TMP11.xyz;
    _tex_coords0101 = gl_TexCoord[0].xy + 5.00000000E+00*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_input_texture1, _tex_coords0101);
    _sum0019 = _sum0019 + _TMP36*_TMP11.xyz;
    _TMP16 = _sum0019*_weight_sum_inv0019;
    _color0107 = vec4(_TMP16.x, _TMP16.y, _TMP16.z, 1.00000000E+00);
    gl_FragColor = _color0107;
    return;
} // main end
