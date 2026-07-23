// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur3fast-horizontal-last-pass.cg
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
vec4 _TMP2;
vec4 _TMP7;
uniform sampler2D _input_texture1;
vec3 _TMP13;
float _w010016;
float _w01_ratio0016;
float _TMP17;
vec2 _tex_coords0022;
vec2 _tex_coords0028;
vec4 _color0034;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP17 = pow(2.71828198E+00, -1.27322698E+00);
    _w010016 = 5.00000000E-01 + _TMP17;
    _w01_ratio0016 = _TMP17/_w010016;
    _tex_coords0022 = gl_TexCoord[0].xy - _w01_ratio0016*gl_TexCoord[1].xy;
    _TMP7 = texture2D(_input_texture1, _tex_coords0022);
    _TMP2 = _TMP7;
    _tex_coords0028 = gl_TexCoord[0].xy + _w01_ratio0016*gl_TexCoord[1].xy;
    _TMP7 = texture2D(_input_texture1, _tex_coords0028);
    _TMP13 = 5.00000000E-01*(_TMP2.xyz + _TMP7.xyz);
    _color0034 = vec4(_TMP13.x, _TMP13.y, _TMP13.z, 1.00000000E+00);
    _TMP4 = pow(_color0034.x, 4.54545438E-01);
    _TMP5 = pow(_color0034.y, 4.54545438E-01);
    _TMP6 = pow(_color0034.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP4, _TMP5, _TMP6);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0034.w);
    gl_FragColor = _ret_0;
    return;
} // main end
