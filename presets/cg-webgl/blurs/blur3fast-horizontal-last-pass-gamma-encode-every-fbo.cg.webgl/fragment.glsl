// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur3fast-horizontal-last-pass-gamma-encode-every-fbo.cg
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
float _TMP6;
float _TMP5;
float _TMP4;
vec4 _TMP7;
vec3 _TMP9;
uniform sampler2D _input_texture1;
vec3 _TMP16;
float _w010019;
float _w01_ratio0019;
float _TMP20;
vec4 _TMP24;
vec2 _tex_coords0025;
vec4 _TMP42;
vec2 _tex_coords0043;
vec4 _color0061;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP20 = pow(2.71828198E+00, -1.27322698E+00);
    _w010019 = 5.00000000E-01 + _TMP20;
    _w01_ratio0019 = _TMP20/_w010019;
    _tex_coords0025 = gl_TexCoord[0].xy - _w01_ratio0019*gl_TexCoord[1].xy;
    _TMP7 = texture2D(_input_texture1, _tex_coords0025);
    _TMP4 = pow(_TMP7.x, 2.20000005E+00);
    _TMP5 = pow(_TMP7.y, 2.20000005E+00);
    _TMP6 = pow(_TMP7.z, 2.20000005E+00);
    _TMP9 = vec3(_TMP4, _TMP5, _TMP6);
    _TMP24 = vec4(_TMP9.x, _TMP9.y, _TMP9.z, _TMP7.w);
    _tex_coords0043 = gl_TexCoord[0].xy + _w01_ratio0019*gl_TexCoord[1].xy;
    _TMP7 = texture2D(_input_texture1, _tex_coords0043);
    _TMP4 = pow(_TMP7.x, 2.20000005E+00);
    _TMP5 = pow(_TMP7.y, 2.20000005E+00);
    _TMP6 = pow(_TMP7.z, 2.20000005E+00);
    _TMP9 = vec3(_TMP4, _TMP5, _TMP6);
    _TMP42 = vec4(_TMP9.x, _TMP9.y, _TMP9.z, _TMP7.w);
    _TMP16 = 5.00000000E-01*(_TMP24.xyz + _TMP42.xyz);
    _color0061 = vec4(_TMP16.x, _TMP16.y, _TMP16.z, 1.00000000E+00);
    _TMP4 = pow(_color0061.x, 4.54545438E-01);
    _TMP5 = pow(_color0061.y, 4.54545438E-01);
    _TMP6 = pow(_color0061.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP4, _TMP5, _TMP6);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0061.w);
    gl_FragColor = _ret_0;
    return;
} // main end
