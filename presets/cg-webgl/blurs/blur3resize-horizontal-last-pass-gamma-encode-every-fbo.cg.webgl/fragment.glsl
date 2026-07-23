// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur3resize-horizontal-last-pass-gamma-encode-every-fbo.cg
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
vec3 _TMP10;
uniform sampler2D _input_texture1;
vec3 _TMP17;
float _weight_sum_inv0020;
vec3 _sum0020;
float _TMP21;
vec4 _TMP25;
vec2 _tex_coords0026;
vec4 _TMP43;
vec4 _TMP61;
vec2 _tex_coords0062;
vec4 _color0080;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP21 = pow(2.71828198E+00, -1.27322698E+00);
    _weight_sum_inv0020 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*_TMP21);
    _tex_coords0026 = gl_TexCoord[0].xy - gl_TexCoord[1].xy;
    _TMP8 = texture2D(_input_texture1, _tex_coords0026);
    _TMP5 = pow(_TMP8.x, 2.20000005E+00);
    _TMP6 = pow(_TMP8.y, 2.20000005E+00);
    _TMP7 = pow(_TMP8.z, 2.20000005E+00);
    _TMP10 = vec3(_TMP5, _TMP6, _TMP7);
    _TMP25 = vec4(_TMP10.x, _TMP10.y, _TMP10.z, _TMP8.w);
    _sum0020 = _TMP21*_TMP25.xyz;
    _TMP8 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _TMP5 = pow(_TMP8.x, 2.20000005E+00);
    _TMP6 = pow(_TMP8.y, 2.20000005E+00);
    _TMP7 = pow(_TMP8.z, 2.20000005E+00);
    _TMP10 = vec3(_TMP5, _TMP6, _TMP7);
    _TMP43 = vec4(_TMP10.x, _TMP10.y, _TMP10.z, _TMP8.w);
    _sum0020 = _sum0020 + _TMP43.xyz;
    _tex_coords0062 = gl_TexCoord[0].xy + gl_TexCoord[1].xy;
    _TMP8 = texture2D(_input_texture1, _tex_coords0062);
    _TMP5 = pow(_TMP8.x, 2.20000005E+00);
    _TMP6 = pow(_TMP8.y, 2.20000005E+00);
    _TMP7 = pow(_TMP8.z, 2.20000005E+00);
    _TMP10 = vec3(_TMP5, _TMP6, _TMP7);
    _TMP61 = vec4(_TMP10.x, _TMP10.y, _TMP10.z, _TMP8.w);
    _sum0020 = _sum0020 + _TMP21*_TMP61.xyz;
    _TMP17 = _sum0020*_weight_sum_inv0020;
    _color0080 = vec4(_TMP17.x, _TMP17.y, _TMP17.z, 1.00000000E+00);
    _TMP5 = pow(_color0080.x, 4.54545438E-01);
    _TMP6 = pow(_color0080.y, 4.54545438E-01);
    _TMP7 = pow(_color0080.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP5, _TMP6, _TMP7);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0080.w);
    gl_FragColor = _ret_0;
    return;
} // main end
