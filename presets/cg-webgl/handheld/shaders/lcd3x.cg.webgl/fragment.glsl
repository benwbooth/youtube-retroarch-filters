// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/lcd3x.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VOUT.omega : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord1;
    vec2 _omega1;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP2;
float _TMP5;
float _TMP4;
float _TMP3;
float _TMP1;
vec4 _TMP0;
vec2 _angle0014;
float _yfactor0014;
vec3 _xfactors0014;
vec3 _color0014;
vec3 _x0020;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _angle0014 = gl_TexCoord[0].xy*gl_TexCoord[1].xy;
    _TMP1 = sin(_angle0014.y);
    _yfactor0014 = (1.60000000E+01 + _TMP1)/1.70000000E+01;
    _x0020 = _angle0014.x + vec3( 1.57079637E+00, -5.23598850E-01, -2.61799407E+00);
    _TMP3 = sin(_x0020.x);
    _TMP4 = sin(_x0020.y);
    _TMP5 = sin(_x0020.z);
    _TMP2 = vec3(_TMP3, _TMP4, _TMP5);
    _xfactors0014 = (4.00000000E+00 + _TMP2)/5.00000000E+00;
    _color0014 = (_yfactor0014*_xfactors0014)*_TMP0.xyz;
    _ret_0 = vec4(_color0014.x, _color0014.y, _color0014.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
