// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/quad/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: quad/shaders/biquad.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic K
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float K :  : _K : -1 : 1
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
float _TMP22;
vec4 _TMP18;
vec4 _TMP17;
vec4 _TMP16;
vec4 _TMP15;
vec4 _TMP14;
vec4 _TMP13;
vec4 _TMP12;
vec4 _TMP11;
vec4 _TMP10;
float _TMP23;
float _TMP24;
vec2 _TMP0;
uniform input _IN1;
vec2 _dx0035;
vec2 _dy0035;
vec2 _pc0035;
vec2 _tc0035;
vec3 _color0035;
float _TMP38;
vec2 _v0039;
vec2 _pt20039;
float _TMP46;
vec2 _v0047;
vec2 _pt20047;
float _TMP54;
vec2 _v0055;
vec2 _pt20055;
vec3 _res0063;
vec3 _x0063;
float _TMP64;
vec2 _v0065;
vec2 _pt20065;
float _TMP72;
vec2 _v0073;
float _TMP80;
vec2 _v0081;
vec2 _pt20081;
vec3 _res0089;
vec3 _x0089;
float _TMP90;
vec2 _v0091;
vec2 _pt20091;
float _TMP98;
vec2 _v0099;
vec2 _pt20099;
float _TMP106;
vec2 _v0107;
vec2 _pt20107;
vec3 _res0115;
vec3 _x0115;
vec2 _c0117;
vec2 _c0119;
vec2 _c0121;
vec2 _c0123;
vec2 _c0127;
vec2 _c0129;
vec2 _c0131;
vec2 _c0133;
vec3 _r0135;
vec3 _r0137;
vec3 _r0139;
vec3 _r0141;
uniform float _K;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _pc0035 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _TMP0 = floor(_pc0035);
    _tc0035 = _TMP0 + vec2( 5.00000000E-01, 5.00000000E-01);
    _pt20039 = (_tc0035 - vec2( 1.00000000E+00, 0.00000000E+00)) - vec2( 0.00000000E+00, 1.00000000E+00);
    _v0039 = _pt20039 - _pc0035;
    _TMP23 = dot(_v0039, _v0039);
    _TMP24 = inversesqrt(_TMP23);
    _TMP38 = 1.00000000E+00/_TMP24;
    _pt20047 = _tc0035 - vec2( 0.00000000E+00, 1.00000000E+00);
    _v0047 = _pt20047 - _pc0035;
    _TMP23 = dot(_v0047, _v0047);
    _TMP24 = inversesqrt(_TMP23);
    _TMP46 = 1.00000000E+00/_TMP24;
    _pt20055 = (_tc0035 + vec2( 1.00000000E+00, 0.00000000E+00)) - vec2( 0.00000000E+00, 1.00000000E+00);
    _v0055 = _pt20055 - _pc0035;
    _TMP23 = dot(_v0055, _v0055);
    _TMP24 = inversesqrt(_TMP23);
    _TMP54 = 1.00000000E+00/_TMP24;
    _x0063 = vec3(_TMP38, _TMP46, _TMP54);
    _res0063 = vec3(_x0063.x <= 5.00000000E-01 ? (((-2.00000000E+00*_K)*_x0063)*_x0063 + 5.00000000E-01*(_K + 1.00000000E+00)).x : _x0063.x <= 1.50000000E+00 ? (((_K*_x0063)*_x0063 + (-2.00000000E+00*_K - 5.00000000E-01)*_x0063) + 7.50000000E-01*(_K + 1.00000000E+00)).x : 0.00000000E+00, _x0063.y <= 5.00000000E-01 ? (((-2.00000000E+00*_K)*_x0063)*_x0063 + 5.00000000E-01*(_K + 1.00000000E+00)).y : _x0063.y <= 1.50000000E+00 ? (((_K*_x0063)*_x0063 + (-2.00000000E+00*_K - 5.00000000E-01)*_x0063) + 7.50000000E-01*(_K + 1.00000000E+00)).y : 0.00000000E+00, _x0063.z <= 5.00000000E-01 ? (((-2.00000000E+00*_K)*_x0063)*_x0063 + 5.00000000E-01*(_K + 1.00000000E+00)).z : _x0063.z <= 1.50000000E+00 ? (((_K*_x0063)*_x0063 + (-2.00000000E+00*_K - 5.00000000E-01)*_x0063) + 7.50000000E-01*(_K + 1.00000000E+00)).z : 0.00000000E+00);
    _pt20065 = _tc0035 - vec2( 1.00000000E+00, 0.00000000E+00);
    _v0065 = _pt20065 - _pc0035;
    _TMP23 = dot(_v0065, _v0065);
    _TMP24 = inversesqrt(_TMP23);
    _TMP64 = 1.00000000E+00/_TMP24;
    _v0073 = _tc0035 - _pc0035;
    _TMP23 = dot(_v0073, _v0073);
    _TMP24 = inversesqrt(_TMP23);
    _TMP72 = 1.00000000E+00/_TMP24;
    _pt20081 = _tc0035 + vec2( 1.00000000E+00, 0.00000000E+00);
    _v0081 = _pt20081 - _pc0035;
    _TMP23 = dot(_v0081, _v0081);
    _TMP24 = inversesqrt(_TMP23);
    _TMP80 = 1.00000000E+00/_TMP24;
    _x0089 = vec3(_TMP64, _TMP72, _TMP80);
    _res0089 = vec3(_x0089.x <= 5.00000000E-01 ? (((-2.00000000E+00*_K)*_x0089)*_x0089 + 5.00000000E-01*(_K + 1.00000000E+00)).x : _x0089.x <= 1.50000000E+00 ? (((_K*_x0089)*_x0089 + (-2.00000000E+00*_K - 5.00000000E-01)*_x0089) + 7.50000000E-01*(_K + 1.00000000E+00)).x : 0.00000000E+00, _x0089.y <= 5.00000000E-01 ? (((-2.00000000E+00*_K)*_x0089)*_x0089 + 5.00000000E-01*(_K + 1.00000000E+00)).y : _x0089.y <= 1.50000000E+00 ? (((_K*_x0089)*_x0089 + (-2.00000000E+00*_K - 5.00000000E-01)*_x0089) + 7.50000000E-01*(_K + 1.00000000E+00)).y : 0.00000000E+00, _x0089.z <= 5.00000000E-01 ? (((-2.00000000E+00*_K)*_x0089)*_x0089 + 5.00000000E-01*(_K + 1.00000000E+00)).z : _x0089.z <= 1.50000000E+00 ? (((_K*_x0089)*_x0089 + (-2.00000000E+00*_K - 5.00000000E-01)*_x0089) + 7.50000000E-01*(_K + 1.00000000E+00)).z : 0.00000000E+00);
    _pt20091 = (_tc0035 - vec2( 1.00000000E+00, 0.00000000E+00)) + vec2( 0.00000000E+00, 1.00000000E+00);
    _v0091 = _pt20091 - _pc0035;
    _TMP23 = dot(_v0091, _v0091);
    _TMP24 = inversesqrt(_TMP23);
    _TMP90 = 1.00000000E+00/_TMP24;
    _pt20099 = _tc0035 + vec2( 0.00000000E+00, 1.00000000E+00);
    _v0099 = _pt20099 - _pc0035;
    _TMP23 = dot(_v0099, _v0099);
    _TMP24 = inversesqrt(_TMP23);
    _TMP98 = 1.00000000E+00/_TMP24;
    _pt20107 = _tc0035 + vec2( 1.00000000E+00, 0.00000000E+00) + vec2( 0.00000000E+00, 1.00000000E+00);
    _v0107 = _pt20107 - _pc0035;
    _TMP23 = dot(_v0107, _v0107);
    _TMP24 = inversesqrt(_TMP23);
    _TMP106 = 1.00000000E+00/_TMP24;
    _x0115 = vec3(_TMP90, _TMP98, _TMP106);
    _res0115 = vec3(_x0115.x <= 5.00000000E-01 ? (((-2.00000000E+00*_K)*_x0115)*_x0115 + 5.00000000E-01*(_K + 1.00000000E+00)).x : _x0115.x <= 1.50000000E+00 ? (((_K*_x0115)*_x0115 + (-2.00000000E+00*_K - 5.00000000E-01)*_x0115) + 7.50000000E-01*(_K + 1.00000000E+00)).x : 0.00000000E+00, _x0115.y <= 5.00000000E-01 ? (((-2.00000000E+00*_K)*_x0115)*_x0115 + 5.00000000E-01*(_K + 1.00000000E+00)).y : _x0115.y <= 1.50000000E+00 ? (((_K*_x0115)*_x0115 + (-2.00000000E+00*_K - 5.00000000E-01)*_x0115) + 7.50000000E-01*(_K + 1.00000000E+00)).y : 0.00000000E+00, _x0115.z <= 5.00000000E-01 ? (((-2.00000000E+00*_K)*_x0115)*_x0115 + 5.00000000E-01*(_K + 1.00000000E+00)).z : _x0115.z <= 1.50000000E+00 ? (((_K*_x0115)*_x0115 + (-2.00000000E+00*_K - 5.00000000E-01)*_x0115) + 7.50000000E-01*(_K + 1.00000000E+00)).z : 0.00000000E+00);
    _dx0035 = vec2( 1.00000000E+00, 0.00000000E+00)/_IN1._texture_size1;
    _dy0035 = vec2( 0.00000000E+00, 1.00000000E+00)/_IN1._texture_size1;
    _c0117 = (gl_TexCoord[0].xy - _dx0035) - _dy0035;
    _TMP10 = texture2D(_decal, _c0117);
    _c0119 = gl_TexCoord[0].xy - _dy0035;
    _TMP11 = texture2D(_decal, _c0119);
    _c0121 = (gl_TexCoord[0].xy + _dx0035) - _dy0035;
    _TMP12 = texture2D(_decal, _c0121);
    _c0123 = gl_TexCoord[0].xy - _dx0035;
    _TMP13 = texture2D(_decal, _c0123);
    _TMP14 = texture2D(_decal, gl_TexCoord[0].xy);
    _c0127 = gl_TexCoord[0].xy + _dx0035;
    _TMP15 = texture2D(_decal, _c0127);
    _c0129 = (gl_TexCoord[0].xy - _dx0035) + _dy0035;
    _TMP16 = texture2D(_decal, _c0129);
    _c0131 = gl_TexCoord[0].xy + _dy0035;
    _TMP17 = texture2D(_decal, _c0131);
    _c0133 = gl_TexCoord[0].xy + _dx0035 + _dy0035;
    _TMP18 = texture2D(_decal, _c0133);
    _r0135 = _res0063.x*_TMP10.xyz;
    _r0135 = _r0135 + _res0063.y*_TMP11.xyz;
    _r0135 = _r0135 + _res0063.z*_TMP12.xyz;
    _r0137 = _res0089.x*_TMP13.xyz;
    _r0137 = _r0137 + _res0089.y*_TMP14.xyz;
    _r0137 = _r0137 + _res0089.z*_TMP15.xyz;
    _color0035 = _r0135 + _r0137;
    _r0139 = _res0115.x*_TMP16.xyz;
    _r0139 = _r0139 + _res0115.y*_TMP17.xyz;
    _r0139 = _r0139 + _res0115.z*_TMP18.xyz;
    _color0035 = _color0035 + _r0139;
    _r0141.x = dot(_res0063, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _r0141.y = dot(_res0089, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _r0141.z = dot(_res0115, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP22 = dot(_r0141, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _color0035 = _color0035/_TMP22;
    _ret_0 = vec4(_color0035.x, _color0035.y, _color0035.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
