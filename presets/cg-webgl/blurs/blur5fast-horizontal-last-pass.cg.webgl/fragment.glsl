// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur5fast-horizontal-last-pass.cg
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
float _TMP7;
float _TMP6;
float _TMP5;
vec4 _TMP8;
uniform sampler2D _input_texture1;
vec3 _TMP14;
float _weight_sum_inv0017;
float _w120017;
float _w12_ratio0017;
vec3 _sum0017;
float _TMP18;
float _TMP22;
vec2 _tex_coords0027;
vec2 _tex_coords0039;
vec4 _color0045;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP18 = pow(2.71828198E+00, -5.15794277E-01);
    _TMP22 = pow(2.71828198E+00, -2.06317711E+00);
    _weight_sum_inv0017 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP18 + _TMP22));
    _w120017 = _TMP18 + _TMP22;
    _w12_ratio0017 = _TMP22/_w120017;
    _tex_coords0027 = gl_TexCoord[0].xy - (1.00000000E+00 + _w12_ratio0017)*gl_TexCoord[1].xy;
    _TMP8 = texture2D(_input_texture1, _tex_coords0027);
    _sum0017 = _w120017*_TMP8.xyz;
    _TMP8 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _sum0017 = _sum0017 + _TMP8.xyz;
    _tex_coords0039 = gl_TexCoord[0].xy + (1.00000000E+00 + _w12_ratio0017)*gl_TexCoord[1].xy;
    _TMP8 = texture2D(_input_texture1, _tex_coords0039);
    _sum0017 = _sum0017 + _w120017*_TMP8.xyz;
    _TMP14 = _sum0017*_weight_sum_inv0017;
    _color0045 = vec4(_TMP14.x, _TMP14.y, _TMP14.z, 1.00000000E+00);
    _TMP5 = pow(_color0045.x, 4.54545438E-01);
    _TMP6 = pow(_color0045.y, 4.54545438E-01);
    _TMP7 = pow(_color0045.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP5, _TMP6, _TMP7);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0045.w);
    gl_FragColor = _ret_0;
    return;
} // main end
