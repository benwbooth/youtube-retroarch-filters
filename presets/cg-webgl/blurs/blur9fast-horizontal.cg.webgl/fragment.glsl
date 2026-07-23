// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur9fast-horizontal.cg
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
float _w120013;
float _w340013;
float _w12_ratio0013;
float _w34_ratio0013;
vec3 _sum0013;
float _TMP14;
float _TMP18;
float _TMP22;
float _TMP26;
vec2 _tex_coords0031;
vec2 _tex_coords0037;
vec2 _tex_coords0049;
vec2 _tex_coords0055;
vec4 _color0061;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP14 = pow(2.71828198E+00, -1.62647530E-01);
    _TMP18 = pow(2.71828198E+00, -6.50590122E-01);
    _TMP22 = pow(2.71828198E+00, -1.46382773E+00);
    _TMP26 = pow(2.71828198E+00, -2.60236049E+00);
    _weight_sum_inv0013 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP14 + _TMP18 + _TMP22 + _TMP26));
    _w120013 = _TMP14 + _TMP18;
    _w340013 = _TMP22 + _TMP26;
    _w12_ratio0013 = _TMP18/_w120013;
    _w34_ratio0013 = _TMP26/_w340013;
    _tex_coords0031 = gl_TexCoord[0].xy - (3.00000000E+00 + _w34_ratio0013)*gl_TexCoord[1].xy;
    _TMP5 = texture2D(_input_texture1, _tex_coords0031);
    _sum0013 = _w340013*_TMP5.xyz;
    _tex_coords0037 = gl_TexCoord[0].xy - (1.00000000E+00 + _w12_ratio0013)*gl_TexCoord[1].xy;
    _TMP5 = texture2D(_input_texture1, _tex_coords0037);
    _sum0013 = _sum0013 + _w120013*_TMP5.xyz;
    _TMP5 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _sum0013 = _sum0013 + _TMP5.xyz;
    _tex_coords0049 = gl_TexCoord[0].xy + (1.00000000E+00 + _w12_ratio0013)*gl_TexCoord[1].xy;
    _TMP5 = texture2D(_input_texture1, _tex_coords0049);
    _sum0013 = _sum0013 + _w120013*_TMP5.xyz;
    _tex_coords0055 = gl_TexCoord[0].xy + (3.00000000E+00 + _w34_ratio0013)*gl_TexCoord[1].xy;
    _TMP5 = texture2D(_input_texture1, _tex_coords0055);
    _sum0013 = _sum0013 + _w340013*_TMP5.xyz;
    _TMP10 = _sum0013*_weight_sum_inv0013;
    _color0061 = vec4(_TMP10.x, _TMP10.y, _TMP10.z, 1.00000000E+00);
    gl_FragColor = _color0061;
    return;
} // main end
