// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalehq/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalehq/shaders/4xScaleHQ.cg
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
float _TMP39;
float _TMP38;
float _TMP37;
vec3 _TMP36;
vec3 _TMP35;
float _TMP34;
float _TMP33;
vec3 _TMP32;
vec3 _TMP31;
float _TMP30;
float _TMP29;
vec3 _TMP28;
vec3 _TMP27;
float _TMP26;
float _TMP25;
vec3 _TMP24;
vec3 _TMP23;
float _TMP22;
float _TMP21;
vec3 _TMP20;
float _TMP19;
float _TMP18;
vec3 _TMP17;
vec3 _TMP16;
vec3 _TMP15;
vec3 _TMP14;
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
vec3 _c0051;
float _ko10051;
float _ko20051;
float _ko30051;
float _ko40051;
float _k10051;
float _k20051;
float _w10051;
float _w20051;
float _w30051;
float _w40051;
vec3 _TMP490051;
vec3 _a0079;
vec3 _a0083;
vec3 _a0087;
vec3 _a0091;
vec3 _a0095;
vec3 _a0103;
vec3 _a0111;
vec3 _a0113;
vec3 _a0115;
vec3 _a0117;
vec3 _a0119;
vec3 _a0121;
vec3 _a0123;
vec3 _a0125;
vec3 _a0127;
vec3 _a0129;
vec3 _a0131;
vec3 _a0133;
vec3 _a0135;
vec3 _a0137;
vec3 _a0139;
vec3 _a0141;
float _TMP142;
float _x0143;
float _TMP148;
float _x0149;
float _TMP154;
float _x0155;
float _TMP160;
float _x0161;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP1 = texture2D(_decal, gl_TexCoord[1].xy);
    _TMP2 = texture2D(_decal, gl_TexCoord[2].xy);
    _TMP3 = texture2D(_decal, gl_TexCoord[3].xy);
    _TMP4 = texture2D(_decal, gl_TexCoord[4].xy);
    _TMP5 = texture2D(_decal, gl_TexCoord[5].xy);
    _TMP6 = texture2D(_decal, gl_TexCoord[6].xy);
    _TMP7 = texture2D(_decal, gl_TexCoord[5].zw);
    _TMP8 = texture2D(_decal, gl_TexCoord[6].zw);
    _TMP9 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP10 = texture2D(_decal, gl_TexCoord[2].zw);
    _TMP11 = texture2D(_decal, gl_TexCoord[3].zw);
    _TMP12 = texture2D(_decal, gl_TexCoord[4].zw);
    _a0079 = _TMP5.xyz - _TMP0.xyz;
    _TMP13 = abs(_a0079);
    _ko10051 = dot(_TMP13, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _a0083 = _TMP7.xyz - _TMP0.xyz;
    _TMP14 = abs(_a0083);
    _ko20051 = dot(_TMP14, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _a0087 = _TMP6.xyz - _TMP0.xyz;
    _TMP15 = abs(_a0087);
    _ko30051 = dot(_TMP15, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _a0091 = _TMP8.xyz - _TMP0.xyz;
    _TMP16 = abs(_a0091);
    _ko40051 = dot(_TMP16, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _a0095 = _TMP1.xyz - _TMP3.xyz;
    _TMP17 = abs(_a0095);
    _TMP18 = dot(_TMP17, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP19 = max(_ko10051, _ko30051);
    _k10051 = min(_TMP18, _TMP19);
    _a0103 = _TMP2.xyz - _TMP4.xyz;
    _TMP20 = abs(_a0103);
    _TMP21 = dot(_TMP20, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP22 = max(_ko20051, _ko40051);
    _k20051 = min(_TMP21, _TMP22);
    _w10051 = _k20051;
    if (_ko30051 < _ko10051) { // if begin
        _w10051 = _k20051*(_ko30051/_ko10051);
    } // end if
    _w20051 = _k10051;
    if (_ko40051 < _ko20051) { // if begin
        _w20051 = _k10051*(_ko40051/_ko20051);
    } // end if
    _w30051 = _k20051;
    if (_ko10051 < _ko30051) { // if begin
        _w30051 = _k20051*(_ko10051/_ko30051);
    } // end if
    _w40051 = _k10051;
    if (_ko20051 < _ko40051) { // if begin
        _w40051 = _k10051*(_ko20051/_ko40051);
    } // end if
    _c0051 = (_w10051*_TMP5.xyz + _w20051*_TMP7.xyz + _w30051*_TMP6.xyz + _w40051*_TMP8.xyz + 1.00000005E-03*_TMP0.xyz)/(_w10051 + _w20051 + _w30051 + _w40051 + 1.00000005E-03);
    _a0111 = _TMP1.xyz - _c0051;
    _TMP23 = abs(_a0111);
    _a0113 = _TMP3.xyz - _c0051;
    _TMP24 = abs(_a0113);
    _a0115 = _TMP23 + _TMP24;
    _TMP25 = dot(_a0115, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _a0117 = _TMP1.xyz + _TMP3.xyz;
    _TMP26 = dot(_a0117, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _w10051 = (-1.10000002E+00*_TMP25)/(1.25000000E-01*_TMP26 + 3.30000013E-01);
    _a0119 = _TMP2.xyz - _c0051;
    _TMP27 = abs(_a0119);
    _a0121 = _TMP4.xyz - _c0051;
    _TMP28 = abs(_a0121);
    _a0123 = _TMP27 + _TMP28;
    _TMP29 = dot(_a0123, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _a0125 = _TMP2.xyz + _TMP4.xyz;
    _TMP30 = dot(_a0125, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _w20051 = (-1.10000002E+00*_TMP29)/(1.25000000E-01*_TMP30 + 3.30000013E-01);
    _a0127 = _TMP9.xyz - _c0051;
    _TMP31 = abs(_a0127);
    _a0129 = _TMP11.xyz - _c0051;
    _TMP32 = abs(_a0129);
    _a0131 = _TMP31 + _TMP32;
    _TMP33 = dot(_a0131, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _a0133 = _TMP9.xyz + _TMP11.xyz;
    _TMP34 = dot(_a0133, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _w30051 = (-1.10000002E+00*_TMP33)/(1.25000000E-01*_TMP34 + 3.30000013E-01);
    _a0135 = _TMP10.xyz - _c0051;
    _TMP35 = abs(_a0135);
    _a0137 = _TMP12.xyz - _c0051;
    _TMP36 = abs(_a0137);
    _a0139 = _TMP35 + _TMP36;
    _TMP37 = dot(_a0139, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _a0141 = _TMP10.xyz + _TMP12.xyz;
    _TMP38 = dot(_a0141, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _w40051 = (-1.10000002E+00*_TMP37)/(1.25000000E-01*_TMP38 + 3.30000013E-01);
    _x0143 = _w10051 + 1.00000000E+00;
    _TMP39 = min(7.50000000E-01, _x0143);
    _TMP142 = max(2.99999993E-02, _TMP39);
    _x0149 = _w20051 + 1.00000000E+00;
    _TMP39 = min(7.50000000E-01, _x0149);
    _TMP148 = max(2.99999993E-02, _TMP39);
    _x0155 = _w30051 + 1.00000000E+00;
    _TMP39 = min(7.50000000E-01, _x0155);
    _TMP154 = max(2.99999993E-02, _TMP39);
    _x0161 = _w40051 + 1.00000000E+00;
    _TMP39 = min(7.50000000E-01, _x0161);
    _TMP160 = max(2.99999993E-02, _TMP39);
    _TMP490051 = (_TMP142*(_TMP1.xyz + _TMP3.xyz) + _TMP148*(_TMP2.xyz + _TMP4.xyz) + _TMP154*(_TMP9.xyz + _TMP11.xyz) + _TMP160*(_TMP10.xyz + _TMP12.xyz) + _c0051)/(2.00000000E+00*(_TMP142 + _TMP148 + _TMP154 + _TMP160) + 1.00000000E+00);
    _ret_0 = vec4(_TMP490051.x, _TMP490051.y, _TMP490051.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
