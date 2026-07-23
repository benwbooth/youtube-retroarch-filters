// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur7resize-horizontal.cg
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

vec4 _TMP7;
uniform sampler2D _input_texture1;
vec3 _TMP12;
float _weight_sum_inv0015;
vec3 _sum0015;
float _TMP16;
float _TMP20;
float _TMP24;
vec2 _tex_coords0029;
vec2 _tex_coords0035;
vec2 _tex_coords0041;
vec2 _tex_coords0053;
vec2 _tex_coords0059;
vec2 _tex_coords0065;
vec4 _color0071;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP16 = pow(2.71828198E+00, -2.69917697E-01);
    _TMP20 = pow(2.71828198E+00, -1.07967079E+00);
    _TMP24 = pow(2.71828198E+00, -2.42925930E+00);
    _weight_sum_inv0015 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP16 + _TMP20 + _TMP24));
    _tex_coords0029 = gl_TexCoord[0].xy - 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP7 = texture2D(_input_texture1, _tex_coords0029);
    _sum0015 = _TMP24*_TMP7.xyz;
    _tex_coords0035 = gl_TexCoord[0].xy - 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP7 = texture2D(_input_texture1, _tex_coords0035);
    _sum0015 = _sum0015 + _TMP20*_TMP7.xyz;
    _tex_coords0041 = gl_TexCoord[0].xy - gl_TexCoord[1].xy;
    _TMP7 = texture2D(_input_texture1, _tex_coords0041);
    _sum0015 = _sum0015 + _TMP16*_TMP7.xyz;
    _TMP7 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _sum0015 = _sum0015 + _TMP7.xyz;
    _tex_coords0053 = gl_TexCoord[0].xy + gl_TexCoord[1].xy;
    _TMP7 = texture2D(_input_texture1, _tex_coords0053);
    _sum0015 = _sum0015 + _TMP16*_TMP7.xyz;
    _tex_coords0059 = gl_TexCoord[0].xy + 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP7 = texture2D(_input_texture1, _tex_coords0059);
    _sum0015 = _sum0015 + _TMP20*_TMP7.xyz;
    _tex_coords0065 = gl_TexCoord[0].xy + 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP7 = texture2D(_input_texture1, _tex_coords0065);
    _sum0015 = _sum0015 + _TMP24*_TMP7.xyz;
    _TMP12 = _sum0015*_weight_sum_inv0015;
    _color0071 = vec4(_TMP12.x, _TMP12.y, _TMP12.z, 1.00000000E+00);
    gl_FragColor = _color0071;
    return;
} // main end
