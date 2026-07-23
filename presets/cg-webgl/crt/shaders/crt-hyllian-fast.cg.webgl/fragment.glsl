// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-hyllian-fast.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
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
vec3 _TMP6;
float _TMP9;
float _TMP8;
float _TMP7;
float _TMP5;
float _TMP10;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec2 _TMP0;
uniform input _IN1;
vec2 _dx0020;
vec2 _tc0020;
vec2 _fp0020;
vec3 _color0020;
float _d0020;
vec2 _x0022;
vec2 _x0024;
vec2 _c0026;
vec2 _c0030;
vec2 _c0032;
vec4 _r0034;
vec4 _v0034;
vec3 _r0044;
float _a0054;
float _x0056;
float _TMP59;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _dx0020 = vec2(1.00000000E+00/_IN1._texture_size1.x, 0.00000000E+00);
    _x0022 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _TMP0 = floor(_x0022);
    _tc0020 = (_TMP0 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size1;
    _x0024 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _fp0020 = fract(_x0024);
    _c0026 = _tc0020 - _dx0020;
    _TMP1 = texture2D(_decal, _c0026);
    _TMP2 = texture2D(_decal, _tc0020);
    _c0030 = _tc0020 + _dx0020;
    _TMP3 = texture2D(_decal, _c0030);
    _c0032 = _tc0020 + 2.00000000E+00*_dx0020;
    _TMP4 = texture2D(_decal, _c0032);
    _v0034 = vec4(_fp0020.x*_fp0020.x*_fp0020.x, _fp0020.x*_fp0020.x, _fp0020.x, 1.00000000E+00);
    _r0034.x = dot(vec4( -5.00000000E-01, 1.00000000E+00, -5.00000000E-01, 0.00000000E+00), _v0034);
    _r0034.y = dot(vec4( 1.50000000E+00, -2.50000000E+00, 0.00000000E+00, 1.00000000E+00), _v0034);
    _r0034.z = dot(vec4( -1.50000000E+00, 2.00000000E+00, 5.00000000E-01, 0.00000000E+00), _v0034);
    _r0034.w = dot(vec4( 5.00000000E-01, -5.00000000E-01, 0.00000000E+00, 0.00000000E+00), _v0034);
    _r0044 = _r0034.x*_TMP1.xyz;
    _r0044 = _r0044 + _r0034.y*_TMP2.xyz;
    _r0044 = _r0044 + _r0034.z*_TMP3.xyz;
    _r0044 = _r0044 + _r0034.w*_TMP4.xyz;
    _TMP7 = pow(_r0044.x, 2.40000010E+00);
    _TMP8 = pow(_r0044.y, 2.40000010E+00);
    _TMP9 = pow(_r0044.z, 2.40000010E+00);
    _color0020 = vec3(_TMP7, _TMP8, _TMP9);
    _a0054 = _fp0020.y - 5.00000000E-01;
    _TMP5 = abs(_a0054);
    _x0056 = 1.00000000E+00 - _TMP5;
    _TMP10 = min(1.00000000E+00, _x0056);
    _TMP59 = max(0.00000000E+00, _TMP10);
    _d0020 = _TMP59*_TMP59*(3.00000000E+00 - 2.00000000E+00*_TMP59);
    _color0020 = _color0020*_d0020;
    _TMP7 = pow(_color0020.x, 4.54545438E-01);
    _TMP8 = pow(_color0020.y, 4.54545438E-01);
    _TMP9 = pow(_color0020.z, 4.54545438E-01);
    _TMP6 = vec3(_TMP7, _TMP8, _TMP9);
    _ret_0 = vec4(_TMP6.x, _TMP6.y, _TMP6.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
