// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur9resize-horizontal.cg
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

vec4 _TMP9;
uniform sampler2D _input_texture1;
vec3 _TMP14;
float _weight_sum_inv0017;
vec3 _sum0017;
float _TMP18;
float _TMP22;
float _TMP26;
float _TMP30;
vec2 _tex_coords0035;
vec2 _tex_coords0041;
vec2 _tex_coords0047;
vec2 _tex_coords0053;
vec2 _tex_coords0065;
vec2 _tex_coords0071;
vec2 _tex_coords0077;
vec2 _tex_coords0083;
vec4 _color0089;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP18 = pow(2.71828198E+00, -1.62647530E-01);
    _TMP22 = pow(2.71828198E+00, -6.50590122E-01);
    _TMP26 = pow(2.71828198E+00, -1.46382773E+00);
    _TMP30 = pow(2.71828198E+00, -2.60236049E+00);
    _weight_sum_inv0017 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP18 + _TMP22 + _TMP26 + _TMP30));
    _tex_coords0035 = gl_TexCoord[0].xy - 4.00000000E+00*gl_TexCoord[1].xy;
    _TMP9 = texture2D(_input_texture1, _tex_coords0035);
    _sum0017 = _TMP30*_TMP9.xyz;
    _tex_coords0041 = gl_TexCoord[0].xy - 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP9 = texture2D(_input_texture1, _tex_coords0041);
    _sum0017 = _sum0017 + _TMP26*_TMP9.xyz;
    _tex_coords0047 = gl_TexCoord[0].xy - 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP9 = texture2D(_input_texture1, _tex_coords0047);
    _sum0017 = _sum0017 + _TMP22*_TMP9.xyz;
    _tex_coords0053 = gl_TexCoord[0].xy - gl_TexCoord[1].xy;
    _TMP9 = texture2D(_input_texture1, _tex_coords0053);
    _sum0017 = _sum0017 + _TMP18*_TMP9.xyz;
    _TMP9 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _sum0017 = _sum0017 + _TMP9.xyz;
    _tex_coords0065 = gl_TexCoord[0].xy + gl_TexCoord[1].xy;
    _TMP9 = texture2D(_input_texture1, _tex_coords0065);
    _sum0017 = _sum0017 + _TMP18*_TMP9.xyz;
    _tex_coords0071 = gl_TexCoord[0].xy + 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP9 = texture2D(_input_texture1, _tex_coords0071);
    _sum0017 = _sum0017 + _TMP22*_TMP9.xyz;
    _tex_coords0077 = gl_TexCoord[0].xy + 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP9 = texture2D(_input_texture1, _tex_coords0077);
    _sum0017 = _sum0017 + _TMP26*_TMP9.xyz;
    _tex_coords0083 = gl_TexCoord[0].xy + 4.00000000E+00*gl_TexCoord[1].xy;
    _TMP9 = texture2D(_input_texture1, _tex_coords0083);
    _sum0017 = _sum0017 + _TMP30*_TMP9.xyz;
    _TMP14 = _sum0017*_weight_sum_inv0017;
    _color0089 = vec4(_TMP14.x, _TMP14.y, _TMP14.z, 1.00000000E+00);
    gl_FragColor = _color0089;
    return;
} // main end
