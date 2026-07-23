// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur9fast-horizontal-last-pass-gamma-encode-every-fbo.cg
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
float _TMP9;
float _TMP8;
float _TMP7;
vec4 _TMP10;
vec3 _TMP12;
uniform sampler2D _input_texture1;
vec3 _TMP19;
float _weight_sum_inv0022;
float _w120022;
float _w340022;
float _w12_ratio0022;
float _w34_ratio0022;
vec3 _sum0022;
float _TMP23;
float _TMP27;
float _TMP31;
float _TMP35;
vec4 _TMP39;
vec2 _tex_coords0040;
vec4 _TMP57;
vec2 _tex_coords0058;
vec4 _TMP75;
vec4 _TMP93;
vec2 _tex_coords0094;
vec4 _TMP111;
vec2 _tex_coords0112;
vec4 _color0130;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP23 = pow(2.71828198E+00, -1.62647530E-01);
    _TMP27 = pow(2.71828198E+00, -6.50590122E-01);
    _TMP31 = pow(2.71828198E+00, -1.46382773E+00);
    _TMP35 = pow(2.71828198E+00, -2.60236049E+00);
    _weight_sum_inv0022 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP23 + _TMP27 + _TMP31 + _TMP35));
    _w120022 = _TMP23 + _TMP27;
    _w340022 = _TMP31 + _TMP35;
    _w12_ratio0022 = _TMP27/_w120022;
    _w34_ratio0022 = _TMP35/_w340022;
    _tex_coords0040 = gl_TexCoord[0].xy - (3.00000000E+00 + _w34_ratio0022)*gl_TexCoord[1].xy;
    _TMP10 = texture2D(_input_texture1, _tex_coords0040);
    _TMP7 = pow(_TMP10.x, 2.20000005E+00);
    _TMP8 = pow(_TMP10.y, 2.20000005E+00);
    _TMP9 = pow(_TMP10.z, 2.20000005E+00);
    _TMP12 = vec3(_TMP7, _TMP8, _TMP9);
    _TMP39 = vec4(_TMP12.x, _TMP12.y, _TMP12.z, _TMP10.w);
    _sum0022 = _w340022*_TMP39.xyz;
    _tex_coords0058 = gl_TexCoord[0].xy - (1.00000000E+00 + _w12_ratio0022)*gl_TexCoord[1].xy;
    _TMP10 = texture2D(_input_texture1, _tex_coords0058);
    _TMP7 = pow(_TMP10.x, 2.20000005E+00);
    _TMP8 = pow(_TMP10.y, 2.20000005E+00);
    _TMP9 = pow(_TMP10.z, 2.20000005E+00);
    _TMP12 = vec3(_TMP7, _TMP8, _TMP9);
    _TMP57 = vec4(_TMP12.x, _TMP12.y, _TMP12.z, _TMP10.w);
    _sum0022 = _sum0022 + _w120022*_TMP57.xyz;
    _TMP10 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _TMP7 = pow(_TMP10.x, 2.20000005E+00);
    _TMP8 = pow(_TMP10.y, 2.20000005E+00);
    _TMP9 = pow(_TMP10.z, 2.20000005E+00);
    _TMP12 = vec3(_TMP7, _TMP8, _TMP9);
    _TMP75 = vec4(_TMP12.x, _TMP12.y, _TMP12.z, _TMP10.w);
    _sum0022 = _sum0022 + _TMP75.xyz;
    _tex_coords0094 = gl_TexCoord[0].xy + (1.00000000E+00 + _w12_ratio0022)*gl_TexCoord[1].xy;
    _TMP10 = texture2D(_input_texture1, _tex_coords0094);
    _TMP7 = pow(_TMP10.x, 2.20000005E+00);
    _TMP8 = pow(_TMP10.y, 2.20000005E+00);
    _TMP9 = pow(_TMP10.z, 2.20000005E+00);
    _TMP12 = vec3(_TMP7, _TMP8, _TMP9);
    _TMP93 = vec4(_TMP12.x, _TMP12.y, _TMP12.z, _TMP10.w);
    _sum0022 = _sum0022 + _w120022*_TMP93.xyz;
    _tex_coords0112 = gl_TexCoord[0].xy + (3.00000000E+00 + _w34_ratio0022)*gl_TexCoord[1].xy;
    _TMP10 = texture2D(_input_texture1, _tex_coords0112);
    _TMP7 = pow(_TMP10.x, 2.20000005E+00);
    _TMP8 = pow(_TMP10.y, 2.20000005E+00);
    _TMP9 = pow(_TMP10.z, 2.20000005E+00);
    _TMP12 = vec3(_TMP7, _TMP8, _TMP9);
    _TMP111 = vec4(_TMP12.x, _TMP12.y, _TMP12.z, _TMP10.w);
    _sum0022 = _sum0022 + _w340022*_TMP111.xyz;
    _TMP19 = _sum0022*_weight_sum_inv0022;
    _color0130 = vec4(_TMP19.x, _TMP19.y, _TMP19.z, 1.00000000E+00);
    _TMP7 = pow(_color0130.x, 4.54545438E-01);
    _TMP8 = pow(_color0130.y, 4.54545438E-01);
    _TMP9 = pow(_color0130.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP7, _TMP8, _TMP9);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0130.w);
    gl_FragColor = _ret_0;
    return;
} // main end
