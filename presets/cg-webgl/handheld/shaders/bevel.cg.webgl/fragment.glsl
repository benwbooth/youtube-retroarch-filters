// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/bevel.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic BEVEL_LEVEL
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float BEVEL_LEVEL :  : _BEVEL_LEVEL : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size2;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size3;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord1;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP2;
float _TMP5;
float _TMP4;
float _TMP3;
vec3 _TMP1;
vec3 _TMP8;
float _TMP6;
float _TMP7;
vec4 _TMP0;
uniform input _IN1;
vec2 _position0016;
vec3 _color0016;
vec2 _x0018;
float _r0030;
vec3 _delta0030;
vec3 _weight0030;
vec3 _a0038;
vec3 _b0038;
vec3 _TMP41;
uniform float _BEVEL_LEVEL;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0018 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _position0016 = fract(_x0018);
    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP3 = pow(_TMP0.x, 2.40000010E+00);
    _TMP4 = pow(_TMP0.y, 2.40000010E+00);
    _TMP5 = pow(_TMP0.z, 2.40000010E+00);
    _color0016 = vec3(_TMP3, _TMP4, _TMP5);
    _TMP6 = dot(_position0016, vec2( 1.00000000E+00, 1.00000000E+00));
    _TMP7 = inversesqrt(_TMP6);
    _r0030 = 1.00000000E+00/_TMP7;
    _a0038 = vec3(_BEVEL_LEVEL, _BEVEL_LEVEL, _BEVEL_LEVEL);
    _b0038 = vec3(1.00000000E+00 - _BEVEL_LEVEL, 1.00000000E+00 - _BEVEL_LEVEL, 1.00000000E+00 - _BEVEL_LEVEL);
    _delta0030 = _a0038 + _color0016*(_b0038 - _a0038);
    _weight0030 = _delta0030*(1.00000000E+00 - _r0030);
    _TMP1 = _color0016 + _weight0030;
    _TMP8 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _TMP1);
    _TMP41 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP8);
    _TMP3 = pow(_TMP41.x, 4.54545438E-01);
    _TMP4 = pow(_TMP41.y, 4.54545438E-01);
    _TMP5 = pow(_TMP41.z, 4.54545438E-01);
    _TMP2 = vec3(_TMP3, _TMP4, _TMP5);
    _ret_0 = vec4(_TMP2.x, _TMP2.y, _TMP2.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
