// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur7resize-horizontal-last-pass-gamma-encode-every-fbo.cg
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
vec3 _TMP14;
uniform sampler2D _input_texture1;
vec3 _TMP21;
float _weight_sum_inv0024;
vec3 _sum0024;
float _TMP25;
float _TMP29;
float _TMP33;
vec4 _TMP37;
vec2 _tex_coords0038;
vec4 _TMP55;
vec2 _tex_coords0056;
vec4 _TMP73;
vec2 _tex_coords0074;
vec4 _TMP91;
vec4 _TMP109;
vec2 _tex_coords0110;
vec4 _TMP127;
vec2 _tex_coords0128;
vec4 _TMP145;
vec2 _tex_coords0146;
vec4 _color0164;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP25 = pow(2.71828198E+00, -2.69917697E-01);
    _TMP29 = pow(2.71828198E+00, -1.07967079E+00);
    _TMP33 = pow(2.71828198E+00, -2.42925930E+00);
    _weight_sum_inv0024 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP25 + _TMP29 + _TMP33));
    _tex_coords0038 = gl_TexCoord[0].xy - 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP12 = texture2D(_input_texture1, _tex_coords0038);
    _TMP9 = pow(_TMP12.x, 2.20000005E+00);
    _TMP10 = pow(_TMP12.y, 2.20000005E+00);
    _TMP11 = pow(_TMP12.z, 2.20000005E+00);
    _TMP14 = vec3(_TMP9, _TMP10, _TMP11);
    _TMP37 = vec4(_TMP14.x, _TMP14.y, _TMP14.z, _TMP12.w);
    _sum0024 = _TMP33*_TMP37.xyz;
    _tex_coords0056 = gl_TexCoord[0].xy - 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP12 = texture2D(_input_texture1, _tex_coords0056);
    _TMP9 = pow(_TMP12.x, 2.20000005E+00);
    _TMP10 = pow(_TMP12.y, 2.20000005E+00);
    _TMP11 = pow(_TMP12.z, 2.20000005E+00);
    _TMP14 = vec3(_TMP9, _TMP10, _TMP11);
    _TMP55 = vec4(_TMP14.x, _TMP14.y, _TMP14.z, _TMP12.w);
    _sum0024 = _sum0024 + _TMP29*_TMP55.xyz;
    _tex_coords0074 = gl_TexCoord[0].xy - gl_TexCoord[1].xy;
    _TMP12 = texture2D(_input_texture1, _tex_coords0074);
    _TMP9 = pow(_TMP12.x, 2.20000005E+00);
    _TMP10 = pow(_TMP12.y, 2.20000005E+00);
    _TMP11 = pow(_TMP12.z, 2.20000005E+00);
    _TMP14 = vec3(_TMP9, _TMP10, _TMP11);
    _TMP73 = vec4(_TMP14.x, _TMP14.y, _TMP14.z, _TMP12.w);
    _sum0024 = _sum0024 + _TMP25*_TMP73.xyz;
    _TMP12 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _TMP9 = pow(_TMP12.x, 2.20000005E+00);
    _TMP10 = pow(_TMP12.y, 2.20000005E+00);
    _TMP11 = pow(_TMP12.z, 2.20000005E+00);
    _TMP14 = vec3(_TMP9, _TMP10, _TMP11);
    _TMP91 = vec4(_TMP14.x, _TMP14.y, _TMP14.z, _TMP12.w);
    _sum0024 = _sum0024 + _TMP91.xyz;
    _tex_coords0110 = gl_TexCoord[0].xy + gl_TexCoord[1].xy;
    _TMP12 = texture2D(_input_texture1, _tex_coords0110);
    _TMP9 = pow(_TMP12.x, 2.20000005E+00);
    _TMP10 = pow(_TMP12.y, 2.20000005E+00);
    _TMP11 = pow(_TMP12.z, 2.20000005E+00);
    _TMP14 = vec3(_TMP9, _TMP10, _TMP11);
    _TMP109 = vec4(_TMP14.x, _TMP14.y, _TMP14.z, _TMP12.w);
    _sum0024 = _sum0024 + _TMP25*_TMP109.xyz;
    _tex_coords0128 = gl_TexCoord[0].xy + 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP12 = texture2D(_input_texture1, _tex_coords0128);
    _TMP9 = pow(_TMP12.x, 2.20000005E+00);
    _TMP10 = pow(_TMP12.y, 2.20000005E+00);
    _TMP11 = pow(_TMP12.z, 2.20000005E+00);
    _TMP14 = vec3(_TMP9, _TMP10, _TMP11);
    _TMP127 = vec4(_TMP14.x, _TMP14.y, _TMP14.z, _TMP12.w);
    _sum0024 = _sum0024 + _TMP29*_TMP127.xyz;
    _tex_coords0146 = gl_TexCoord[0].xy + 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP12 = texture2D(_input_texture1, _tex_coords0146);
    _TMP9 = pow(_TMP12.x, 2.20000005E+00);
    _TMP10 = pow(_TMP12.y, 2.20000005E+00);
    _TMP11 = pow(_TMP12.z, 2.20000005E+00);
    _TMP14 = vec3(_TMP9, _TMP10, _TMP11);
    _TMP145 = vec4(_TMP14.x, _TMP14.y, _TMP14.z, _TMP12.w);
    _sum0024 = _sum0024 + _TMP33*_TMP145.xyz;
    _TMP21 = _sum0024*_weight_sum_inv0024;
    _color0164 = vec4(_TMP21.x, _TMP21.y, _TMP21.z, 1.00000000E+00);
    _TMP9 = pow(_color0164.x, 4.54545438E-01);
    _TMP10 = pow(_color0164.y, 4.54545438E-01);
    _TMP11 = pow(_color0164.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP9, _TMP10, _TMP11);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0164.w);
    gl_FragColor = _ret_0;
    return;
} // main end
