// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur5resize-horizontal.cg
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

vec4 _TMP5;
uniform sampler2D _input_texture1;
vec3 _TMP10;
float _weight_sum_inv0013;
vec3 _sum0013;
float _TMP14;
float _TMP18;
vec2 _tex_coords0023;
vec2 _tex_coords0029;
vec2 _tex_coords0041;
vec2 _tex_coords0047;
vec4 _color0053;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP14 = pow(2.71828198E+00, -5.15794277E-01);
    _TMP18 = pow(2.71828198E+00, -2.06317711E+00);
    _weight_sum_inv0013 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP14 + _TMP18));
    _tex_coords0023 = gl_TexCoord[0].xy - 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP5 = texture2D(_input_texture1, _tex_coords0023);
    _sum0013 = _TMP18*_TMP5.xyz;
    _tex_coords0029 = gl_TexCoord[0].xy - gl_TexCoord[1].xy;
    _TMP5 = texture2D(_input_texture1, _tex_coords0029);
    _sum0013 = _sum0013 + _TMP14*_TMP5.xyz;
    _TMP5 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _sum0013 = _sum0013 + _TMP5.xyz;
    _tex_coords0041 = gl_TexCoord[0].xy + gl_TexCoord[1].xy;
    _TMP5 = texture2D(_input_texture1, _tex_coords0041);
    _sum0013 = _sum0013 + _TMP14*_TMP5.xyz;
    _tex_coords0047 = gl_TexCoord[0].xy + 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP5 = texture2D(_input_texture1, _tex_coords0047);
    _sum0013 = _sum0013 + _TMP18*_TMP5.xyz;
    _TMP10 = _sum0013*_weight_sum_inv0013;
    _color0053 = vec4(_TMP10.x, _TMP10.y, _TMP10.z, 1.00000000E+00);
    gl_FragColor = _color0053;
    return;
} // main end
