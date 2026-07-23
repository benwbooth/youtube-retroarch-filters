// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xsoft/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xsoft/shaders/4xsoft.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic RESOLUTION_X
//semantic RESOLUTION_Y
//semantic CONTRAST
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float CONTRAST :  : _CONTRAST : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VOUT.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VOUT.t5 : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float4 VOUT.t6 : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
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
    vec4 _t11;
    vec4 _t21;
    vec4 _t31;
    vec4 _t41;
    vec4 _t51;
    vec4 _t61;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP24;
vec3 _TMP23;
float _TMP22;
vec3 _TMP21;
float _TMP20;
vec3 _TMP19;
float _TMP18;
vec3 _TMP17;
float _TMP16;
vec3 _TMP15;
float _TMP14;
vec3 _TMP13;
vec4 _TMP12;
vec4 _TMP11;
vec4 _TMP10;
vec4 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
float _d10034;
float _d20034;
float _hl0034;
float _vl0034;
float _m10034;
float _m20034;
vec3 _t1_0034;
vec3 _t2_0034;
vec3 _TMP320034;
vec3 _a0062;
vec3 _a0066;
vec3 _a0070;
vec3 _a0074;
vec3 _a0078;
vec3 _a0082;
uniform float _CONTRAST;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP1 = texture2D(_decal, gl_TexCoord[1].xy);
    _TMP2 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP3 = texture2D(_decal, gl_TexCoord[2].xy);
    _TMP4 = texture2D(_decal, gl_TexCoord[2].zw);
    _TMP5 = texture2D(_decal, gl_TexCoord[3].xy);
    _TMP6 = texture2D(_decal, gl_TexCoord[3].zw);
    _TMP7 = texture2D(_decal, gl_TexCoord[4].xy);
    _TMP8 = texture2D(_decal, gl_TexCoord[4].zw);
    _TMP9 = texture2D(_decal, gl_TexCoord[5].xy);
    _TMP10 = texture2D(_decal, gl_TexCoord[5].zw);
    _TMP11 = texture2D(_decal, gl_TexCoord[6].xy);
    _TMP12 = texture2D(_decal, gl_TexCoord[6].zw);
    _a0062 = _TMP1.xyz - _TMP3.xyz;
    _TMP13 = abs(_a0062);
    _TMP14 = dot(_TMP13, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _d10034 = _TMP14 + 9.99999975E-05;
    _a0066 = _TMP2.xyz - _TMP4.xyz;
    _TMP15 = abs(_a0066);
    _TMP16 = dot(_TMP15, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _d20034 = _TMP16 + 9.99999975E-05;
    _a0070 = _TMP9.xyz - _TMP10.xyz;
    _TMP17 = abs(_a0070);
    _TMP18 = dot(_TMP17, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _hl0034 = _TMP18 + 9.99999975E-05;
    _a0074 = _TMP11.xyz - _TMP12.xyz;
    _TMP19 = abs(_a0074);
    _TMP20 = dot(_TMP19, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _vl0034 = _TMP20 + 9.99999975E-05;
    _a0078 = _TMP5.xyz - _TMP7.xyz;
    _TMP21 = abs(_a0078);
    _TMP22 = dot(_TMP21, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10034 = _TMP22 + 1.00000005E-03;
    _a0082 = _TMP8.xyz - _TMP6.xyz;
    _TMP23 = abs(_a0082);
    _TMP24 = dot(_TMP23, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20034 = _TMP24 + 1.00000005E-03;
    _t1_0034 = (_hl0034*(_TMP11.xyz + _TMP12.xyz) + _vl0034*(_TMP9.xyz + _TMP10.xyz) + (_hl0034 + _vl0034)*_TMP0.xyz)/(_CONTRAST*(_hl0034 + _vl0034));
    _t2_0034 = (_d10034*(_TMP2.xyz + _TMP4.xyz) + _d20034*(_TMP1.xyz + _TMP3.xyz) + (_d10034 + _d20034)*_TMP0.xyz)/(_CONTRAST*(_d10034 + _d20034));
    _TMP320034 = 2.50000000E-01*(_t1_0034 + _t2_0034 + (_m20034*(_TMP5.xyz + _TMP7.xyz) + _m10034*(_TMP8.xyz + _TMP6.xyz))/(_m10034 + _m20034));
    _ret_0 = vec4(_TMP320034.x, _TMP320034.y, _TMP320034.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
