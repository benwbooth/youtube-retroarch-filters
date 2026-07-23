// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur11resize-horizontal-last-pass.cg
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
float _TMP15;
float _TMP14;
float _TMP13;
vec4 _TMP16;
uniform sampler2D _input_texture1;
vec3 _TMP22;
float _weight_sum_inv0025;
vec3 _sum0025;
float _TMP26;
float _TMP30;
float _TMP34;
float _TMP38;
float _TMP42;
vec2 _tex_coords0047;
vec2 _tex_coords0053;
vec2 _tex_coords0059;
vec2 _tex_coords0065;
vec2 _tex_coords0071;
vec2 _tex_coords0083;
vec2 _tex_coords0089;
vec2 _tex_coords0095;
vec2 _tex_coords0101;
vec2 _tex_coords0107;
vec4 _color0113;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP26 = pow(2.71828198E+00, -1.07180931E-01);
    _TMP30 = pow(2.71828198E+00, -4.28723723E-01);
    _TMP34 = pow(2.71828198E+00, -9.64628398E-01);
    _TMP38 = pow(2.71828198E+00, -1.71489489E+00);
    _TMP42 = pow(2.71828198E+00, -2.67952323E+00);
    _weight_sum_inv0025 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP26 + _TMP30 + _TMP34 + _TMP38 + _TMP42));
    _tex_coords0047 = gl_TexCoord[0].xy - 5.00000000E+00*gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0047);
    _sum0025 = _TMP42*_TMP16.xyz;
    _tex_coords0053 = gl_TexCoord[0].xy - 4.00000000E+00*gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0053);
    _sum0025 = _sum0025 + _TMP38*_TMP16.xyz;
    _tex_coords0059 = gl_TexCoord[0].xy - 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0059);
    _sum0025 = _sum0025 + _TMP34*_TMP16.xyz;
    _tex_coords0065 = gl_TexCoord[0].xy - 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0065);
    _sum0025 = _sum0025 + _TMP30*_TMP16.xyz;
    _tex_coords0071 = gl_TexCoord[0].xy - gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0071);
    _sum0025 = _sum0025 + _TMP26*_TMP16.xyz;
    _TMP16 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _sum0025 = _sum0025 + _TMP16.xyz;
    _tex_coords0083 = gl_TexCoord[0].xy + gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0083);
    _sum0025 = _sum0025 + _TMP26*_TMP16.xyz;
    _tex_coords0089 = gl_TexCoord[0].xy + 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0089);
    _sum0025 = _sum0025 + _TMP30*_TMP16.xyz;
    _tex_coords0095 = gl_TexCoord[0].xy + 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0095);
    _sum0025 = _sum0025 + _TMP34*_TMP16.xyz;
    _tex_coords0101 = gl_TexCoord[0].xy + 4.00000000E+00*gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0101);
    _sum0025 = _sum0025 + _TMP38*_TMP16.xyz;
    _tex_coords0107 = gl_TexCoord[0].xy + 5.00000000E+00*gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0107);
    _sum0025 = _sum0025 + _TMP42*_TMP16.xyz;
    _TMP22 = _sum0025*_weight_sum_inv0025;
    _color0113 = vec4(_TMP22.x, _TMP22.y, _TMP22.z, 1.00000000E+00);
    _TMP13 = pow(_color0113.x, 4.54545438E-01);
    _TMP14 = pow(_color0113.y, 4.54545438E-01);
    _TMP15 = pow(_color0113.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP13, _TMP14, _TMP15);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0113.w);
    gl_FragColor = _ret_0;
    return;
} // main end
