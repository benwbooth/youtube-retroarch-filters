// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur3fast-horizontal.cg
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

vec4 _TMP0;
vec4 _TMP2;
uniform sampler2D _input_texture1;
vec3 _TMP7;
float _w010010;
float _w01_ratio0010;
float _TMP11;
vec2 _tex_coords0016;
vec2 _tex_coords0022;
vec4 _color0028;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP11 = pow(2.71828198E+00, -1.27322698E+00);
    _w010010 = 5.00000000E-01 + _TMP11;
    _w01_ratio0010 = _TMP11/_w010010;
    _tex_coords0016 = gl_TexCoord[0].xy - _w01_ratio0010*gl_TexCoord[1].xy;
    _TMP2 = texture2D(_input_texture1, _tex_coords0016);
    _TMP0 = _TMP2;
    _tex_coords0022 = gl_TexCoord[0].xy + _w01_ratio0010*gl_TexCoord[1].xy;
    _TMP2 = texture2D(_input_texture1, _tex_coords0022);
    _TMP7 = 5.00000000E-01*(_TMP0.xyz + _TMP2.xyz);
    _color0028 = vec4(_TMP7.x, _TMP7.y, _TMP7.z, 1.00000000E+00);
    gl_FragColor = _color0028;
    return;
} // main end
