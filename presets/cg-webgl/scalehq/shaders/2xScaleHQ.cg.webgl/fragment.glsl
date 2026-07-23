// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalehq/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalehq/shaders/2xScaleHQ.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VOUT.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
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
    vec4 _Color;
};

vec4 _ret_0;
float _TMP29;
float _TMP30;
vec3 _TMP28;
float _TMP27;
vec3 _TMP26;
float _TMP25;
vec3 _TMP24;
float _TMP23;
vec3 _TMP22;
float _TMP21;
float _TMP20;
float _TMP19;
float _TMP18;
vec3 _TMP17;
float _TMP16;
vec3 _TMP15;
float _TMP14;
vec3 _TMP13;
float _TMP12;
vec3 _TMP11;
vec3 _TMP10;
vec3 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
vec3 _c110042;
float _md10042;
float _md20042;
float _w10042;
float _w20042;
float _w30042;
float _w40042;
float _t1_0042;
float _t2_0042;
float _ww0042;
float _lc10042;
float _lc20042;
vec3 _TMP400042;
vec3 _a0062;
vec3 _a0066;
vec3 _a0070;
vec3 _a0074;
vec3 _a0078;
vec3 _a0082;
vec3 _a0088;
vec3 _a0090;
vec3 _a0092;
float _TMP95;
float _x0096;
vec3 _a0102;
float _TMP105;
float _x0106;
vec3 _a0112;
float _TMP115;
float _x0116;
vec3 _a0122;
float _TMP125;
float _x0126;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[1].xy);
    _TMP1 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP2 = texture2D(_decal, gl_TexCoord[2].xy);
    _TMP3 = texture2D(_decal, gl_TexCoord[4].zw);
    _TMP4 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP5 = texture2D(_decal, gl_TexCoord[2].zw);
    _TMP6 = texture2D(_decal, gl_TexCoord[4].xy);
    _TMP7 = texture2D(_decal, gl_TexCoord[3].zw);
    _TMP8 = texture2D(_decal, gl_TexCoord[3].xy);
    _a0062 = _TMP0.xyz - _TMP8.xyz;
    _TMP9 = abs(_a0062);
    _md10042 = dot(_TMP9, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _a0066 = _TMP6.xyz - _TMP2.xyz;
    _TMP10 = abs(_a0066);
    _md20042 = dot(_TMP10, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _a0070 = _TMP8.xyz - _TMP4.xyz;
    _TMP11 = abs(_a0070);
    _TMP12 = dot(_TMP11, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _w10042 = _TMP12*_md20042;
    _a0074 = _TMP6.xyz - _TMP4.xyz;
    _TMP13 = abs(_a0074);
    _TMP14 = dot(_TMP13, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _w20042 = _TMP14*_md10042;
    _a0078 = _TMP0.xyz - _TMP4.xyz;
    _TMP15 = abs(_a0078);
    _TMP16 = dot(_TMP15, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _w30042 = _TMP16*_md20042;
    _a0082 = _TMP2.xyz - _TMP4.xyz;
    _TMP17 = abs(_a0082);
    _TMP18 = dot(_TMP17, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _w40042 = _TMP18*_md10042;
    _t1_0042 = _w10042 + _w30042;
    _t2_0042 = _w20042 + _w40042;
    _TMP19 = max(_t1_0042, _t2_0042);
    _ww0042 = _TMP19 + 9.99999975E-05;
    _c110042 = (_w10042*_TMP0.xyz + _w20042*_TMP2.xyz + _w30042*_TMP8.xyz + _w40042*_TMP6.xyz + _ww0042*_TMP4.xyz)/(_t1_0042 + _t2_0042 + _ww0042);
    _a0088 = _TMP1.xyz + _TMP7.xyz + _c110042;
    _TMP20 = dot(_a0088, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _lc10042 = -2.50000000E-01/(1.19999997E-01*_TMP20 + 2.50000000E-01);
    _a0090 = _TMP3.xyz + _TMP5.xyz + _c110042;
    _TMP21 = dot(_a0090, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _lc20042 = -2.50000000E-01/(1.19999997E-01*_TMP21 + 2.50000000E-01);
    _a0092 = _c110042 - _TMP1.xyz;
    _TMP22 = abs(_a0092);
    _TMP23 = dot(_TMP22, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _x0096 = _lc10042*_TMP23 + 3.24999988E-01;
    _TMP30 = min(2.50000000E-01, _x0096);
    _TMP95 = max(-5.00000007E-02, _TMP30);
    _a0102 = _c110042 - _TMP5.xyz;
    _TMP24 = abs(_a0102);
    _TMP25 = dot(_TMP24, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _x0106 = _lc20042*_TMP25 + 3.24999988E-01;
    _TMP30 = min(2.50000000E-01, _x0106);
    _TMP105 = max(-5.00000007E-02, _TMP30);
    _a0112 = _c110042 - _TMP7.xyz;
    _TMP26 = abs(_a0112);
    _TMP27 = dot(_TMP26, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _x0116 = _lc10042*_TMP27 + 3.24999988E-01;
    _TMP30 = min(2.50000000E-01, _x0116);
    _TMP115 = max(-5.00000007E-02, _TMP30);
    _a0122 = _c110042 - _TMP3.xyz;
    _TMP28 = abs(_a0122);
    _TMP29 = dot(_TMP28, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _x0126 = _lc20042*_TMP29 + 3.24999988E-01;
    _TMP30 = min(2.50000000E-01, _x0126);
    _TMP125 = max(-5.00000007E-02, _TMP30);
    _TMP400042 = _TMP95*_TMP1.xyz + _TMP105*_TMP5.xyz + _TMP115*_TMP7.xyz + _TMP125*_TMP3.xyz + ((((1.00000000E+00 - _TMP95) - _TMP105) - _TMP115) - _TMP125)*_c110042;
    _ret_0 = vec4(_TMP400042.x, _TMP400042.y, _TMP400042.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
