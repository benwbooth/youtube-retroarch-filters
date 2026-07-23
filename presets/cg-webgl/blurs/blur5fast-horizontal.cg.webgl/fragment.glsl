// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur5fast-horizontal.cg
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

vec4 _TMP3;
uniform sampler2D _input_texture1;
vec3 _TMP8;
float _weight_sum_inv0011;
float _w120011;
float _w12_ratio0011;
vec3 _sum0011;
float _TMP12;
float _TMP16;
vec2 _tex_coords0021;
vec2 _tex_coords0033;
vec4 _color0039;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP12 = pow(2.71828198E+00, -5.15794277E-01);
    _TMP16 = pow(2.71828198E+00, -2.06317711E+00);
    _weight_sum_inv0011 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP12 + _TMP16));
    _w120011 = _TMP12 + _TMP16;
    _w12_ratio0011 = _TMP16/_w120011;
    _tex_coords0021 = gl_TexCoord[0].xy - (1.00000000E+00 + _w12_ratio0011)*gl_TexCoord[1].xy;
    _TMP3 = texture2D(_input_texture1, _tex_coords0021);
    _sum0011 = _w120011*_TMP3.xyz;
    _TMP3 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _sum0011 = _sum0011 + _TMP3.xyz;
    _tex_coords0033 = gl_TexCoord[0].xy + (1.00000000E+00 + _w12_ratio0011)*gl_TexCoord[1].xy;
    _TMP3 = texture2D(_input_texture1, _tex_coords0033);
    _sum0011 = _sum0011 + _w120011*_TMP3.xyz;
    _TMP8 = _sum0011*_weight_sum_inv0011;
    _color0039 = vec4(_TMP8.x, _TMP8.y, _TMP8.z, 1.00000000E+00);
    gl_FragColor = _color0039;
    return;
} // main end
