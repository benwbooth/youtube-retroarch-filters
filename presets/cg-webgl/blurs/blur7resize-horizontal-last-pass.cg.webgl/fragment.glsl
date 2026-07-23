// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur7resize-horizontal-last-pass.cg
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
float _TMP11;
float _TMP10;
float _TMP9;
vec4 _TMP12;
uniform sampler2D _input_texture1;
vec3 _TMP18;
float _weight_sum_inv0021;
vec3 _sum0021;
float _TMP22;
float _TMP26;
float _TMP30;
vec2 _tex_coords0035;
vec2 _tex_coords0041;
vec2 _tex_coords0047;
vec2 _tex_coords0059;
vec2 _tex_coords0065;
vec2 _tex_coords0071;
vec4 _color0077;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP22 = pow(2.71828198E+00, -2.69917697E-01);
    _TMP26 = pow(2.71828198E+00, -1.07967079E+00);
    _TMP30 = pow(2.71828198E+00, -2.42925930E+00);
    _weight_sum_inv0021 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP22 + _TMP26 + _TMP30));
    _tex_coords0035 = gl_TexCoord[0].xy - 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP12 = texture2D(_input_texture1, _tex_coords0035);
    _sum0021 = _TMP30*_TMP12.xyz;
    _tex_coords0041 = gl_TexCoord[0].xy - 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP12 = texture2D(_input_texture1, _tex_coords0041);
    _sum0021 = _sum0021 + _TMP26*_TMP12.xyz;
    _tex_coords0047 = gl_TexCoord[0].xy - gl_TexCoord[1].xy;
    _TMP12 = texture2D(_input_texture1, _tex_coords0047);
    _sum0021 = _sum0021 + _TMP22*_TMP12.xyz;
    _TMP12 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _sum0021 = _sum0021 + _TMP12.xyz;
    _tex_coords0059 = gl_TexCoord[0].xy + gl_TexCoord[1].xy;
    _TMP12 = texture2D(_input_texture1, _tex_coords0059);
    _sum0021 = _sum0021 + _TMP22*_TMP12.xyz;
    _tex_coords0065 = gl_TexCoord[0].xy + 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP12 = texture2D(_input_texture1, _tex_coords0065);
    _sum0021 = _sum0021 + _TMP26*_TMP12.xyz;
    _tex_coords0071 = gl_TexCoord[0].xy + 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP12 = texture2D(_input_texture1, _tex_coords0071);
    _sum0021 = _sum0021 + _TMP30*_TMP12.xyz;
    _TMP18 = _sum0021*_weight_sum_inv0021;
    _color0077 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, 1.00000000E+00);
    _TMP9 = pow(_color0077.x, 4.54545438E-01);
    _TMP10 = pow(_color0077.y, 4.54545438E-01);
    _TMP11 = pow(_color0077.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP9, _TMP10, _TMP11);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0077.w);
    gl_FragColor = _ret_0;
    return;
} // main end
