// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/misc -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: misc/cmyk-halftone-dot.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic frequency
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size1 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float frequency :  : _frequency : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size3;
    vec2 _texture_size3;
    vec2 _output_size3;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord1;
    vec4 _Color;
};

vec4 _TMP22;
float _TMP24;
float _TMP23;
vec3 _TMP21;
float _TMP26;
float _TMP20;
float _TMP19;
float _TMP18;
float _TMP17;
float _TMP16;
float _TMP25;
float _TMP14;
float _TMP13;
float _TMP10;
float _TMP9;
float _TMP6;
float _TMP5;
float _TMP2;
vec4 _TMP1;
uniform input _IN1;
vec4 _cmyk0038;
vec2 _Kst0038;
vec2 _Kuv0038;
float _k0038;
vec2 _Cst0038;
vec2 _Cuv0038;
float _c0038;
vec2 _Mst0038;
vec2 _Muv0038;
float _m0038;
vec2 _Yst0038;
vec2 _Yuv0038;
float _y0038;
vec3 _rgbscreen0038;
float _afwidth0038;
float _blend0038;
vec4 _color0038;
vec2 _r0058;
vec2 _TMP63;
float _x0074;
vec2 _r0076;
vec2 _TMP81;
float _x0092;
vec2 _r0094;
vec2 _TMP99;
float _x0110;
vec2 _TMP111;
float _x0122;
float _t0124;
vec2 _a0126;
vec2 _a0128;
float _TMP135;
uniform float _frequency;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP1 = texture2D(_decal, gl_TexCoord[0].xy);
    _cmyk0038.xyz = 1.00000000E+00 - _TMP1.xyz;
    _TMP2 = min(_cmyk0038.y, _cmyk0038.z);
    _cmyk0038.w = min(_cmyk0038.x, _TMP2);
    _r0058.x = dot(vec2( 7.07000017E-01, 7.07000017E-01), gl_TexCoord[0].xy);
    _r0058.y = dot(vec2( -7.07000017E-01, 7.07000017E-01), gl_TexCoord[0].xy);
    _Kst0038 = (_frequency*4.79999989E-01*(_IN1._texture_size1/_IN1._video_size1))*_r0058;
    _TMP63 = fract(_Kst0038);
    _Kuv0038 = 2.00000000E+00*_TMP63 - 1.00000000E+00;
    _TMP25 = inversesqrt(_cmyk0038.w);
    _TMP5 = 1.00000000E+00/_TMP25;
    _TMP6 = length(_Kuv0038);
    _x0074 = _TMP5 - _TMP6;
    _k0038 = float((_x0074 >= 0.00000000E+00));
    _r0076.x = dot(vec2( 9.66000021E-01, 2.59000003E-01), gl_TexCoord[0].xy);
    _r0076.y = dot(vec2( -2.59000003E-01, 9.66000021E-01), gl_TexCoord[0].xy);
    _Cst0038 = (_frequency*4.79999989E-01*(_IN1._texture_size1/_IN1._video_size1))*_r0076;
    _TMP81 = fract(_Cst0038);
    _Cuv0038 = 2.00000000E+00*_TMP81 - 1.00000000E+00;
    _TMP25 = inversesqrt(_cmyk0038.x);
    _TMP9 = 1.00000000E+00/_TMP25;
    _TMP10 = length(_Cuv0038);
    _x0092 = _TMP9 - _TMP10;
    _c0038 = float((_x0092 >= 0.00000000E+00));
    _r0094.x = dot(vec2( 9.66000021E-01, -2.59000003E-01), gl_TexCoord[0].xy);
    _r0094.y = dot(vec2( 2.59000003E-01, 9.66000021E-01), gl_TexCoord[0].xy);
    _Mst0038 = (_frequency*4.79999989E-01*(_IN1._texture_size1/_IN1._video_size1))*_r0094;
    _TMP99 = fract(_Mst0038);
    _Muv0038 = 2.00000000E+00*_TMP99 - 1.00000000E+00;
    _TMP25 = inversesqrt(_cmyk0038.y);
    _TMP13 = 1.00000000E+00/_TMP25;
    _TMP14 = length(_Muv0038);
    _x0110 = _TMP13 - _TMP14;
    _m0038 = float((_x0110 >= 0.00000000E+00));
    _Yst0038 = (_frequency*4.79999989E-01*(_IN1._texture_size1/_IN1._video_size1))*gl_TexCoord[0].xy;
    _TMP111 = fract(_Yst0038);
    _Yuv0038 = 2.00000000E+00*_TMP111 - 1.00000000E+00;
    _TMP25 = inversesqrt(_cmyk0038.z);
    _TMP16 = 1.00000000E+00/_TMP25;
    _TMP17 = length(_Yuv0038);
    _x0122 = _TMP16 - _TMP17;
    _y0038 = float((_x0122 >= 0.00000000E+00));
    _rgbscreen0038 = 1.00000000E+00 - 8.99999976E-01*vec3(_c0038, _m0038, _y0038);
    _t0124 = 8.50000024E-01*_k0038;
    _rgbscreen0038 = _rgbscreen0038 + _t0124*(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00) - _rgbscreen0038);
    _a0126 = _IN1._video_size1/(_IN1._output_size1*_IN1._texture_size1);
    _TMP18 = length(_a0126);
    _a0128 = _IN1._video_size1/(_IN1._output_size1*_IN1._texture_size1);
    _TMP19 = length(_a0128);
    _TMP20 = max(_TMP18, _TMP19);
    _afwidth0038 = 2.00000000E+00*_frequency*_TMP20;
    _TMP26 = min(1.00000000E+00, _afwidth0038);
    _TMP135 = max(0.00000000E+00, _TMP26);
    _blend0038 = _TMP135*_TMP135*(3.00000000E+00 - 2.00000000E+00*_TMP135);
    _TMP21 = _rgbscreen0038 + _blend0038*(_TMP1.xyz - _rgbscreen0038);
    _color0038 = vec4(_TMP21.x, _TMP21.y, _TMP21.z, 1.00000000E+00);
    _TMP23 = max(_TMP1.y, _TMP1.z);
    _TMP24 = max(_TMP1.x, _TMP23);
    if (_TMP24 < 9.99999978E-03) { // if begin
        _TMP22 = vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    } else {
        _TMP22 = _color0038;
    } // end if
    gl_FragColor = _TMP22;
    return;
} // main end
