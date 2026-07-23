// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/nedi/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: nedi/shaders/nedi-pass1.cg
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

vec4 _TMP52;
vec4 _TMP51;
vec4 _TMP50;
vec4 _TMP49;
float _TMP57;
float _TMP56;
float _TMP55;
float _TMP54;
float _TMP43;
float _TMP41;
float _TMP39;
float _TMP37;
float _TMP35;
float _TMP33;
float _TMP31;
float _TMP29;
float _TMP27;
float _TMP25;
float _TMP23;
float _TMP21;
float _TMP19;
float _TMP17;
float _TMP15;
float _TMP13;
vec4 _TMP42;
vec4 _TMP40;
vec4 _TMP38;
vec4 _TMP36;
vec4 _TMP34;
vec4 _TMP32;
vec4 _TMP30;
vec4 _TMP28;
vec4 _TMP26;
vec4 _TMP24;
vec4 _TMP22;
vec4 _TMP20;
vec4 _TMP18;
vec4 _TMP16;
vec4 _TMP14;
vec4 _TMP12;
float _TMP11;
float _TMP9;
float _TMP7;
float _TMP5;
vec4 _TMP10;
vec4 _TMP8;
vec4 _TMP6;
vec4 _TMP4;
float _TMP3;
float _TMP2;
float _TMP1;
float _TMP0;
uniform input _IN1;
vec4 _TMP85;
vec4 _c00086;
vec2 _R0086[2];
vec2 _r0086;
vec4 _y10086;
vec2 _TMP730086[4];
vec2 _TMP720086[4];
vec2 _TMP710086[4];
vec2 _TMP700086[2];
vec2 _TMP690086[4];
vec2 _TMP680086[2];
vec2 _a0086;
vec3 _TMP640086[2];
bool _TMP87;
float _x0098;
float _x0100;
float _x0102;
float _x0104;
vec2 _c0106;
vec2 _c0110;
vec2 _c0114;
vec2 _c0118;
vec2 _c0122;
vec2 _c0126;
vec2 _c0130;
vec2 _c0134;
vec2 _c0138;
vec2 _c0142;
vec2 _c0146;
vec2 _c0150;
vec2 _c0154;
vec2 _c0158;
vec2 _c0162;
vec2 _c0166;
vec2 _c0170;
vec2 _c0174;
vec2 _c0178;
vec2 _c0182;
vec2 _C0188[2];
vec2 _C0190[2];
vec2 _r0192;
float _TMP201;
float _x0202;
vec2 _c0208;
vec2 _c0210;
vec2 _c0212;
vec2 _c0214;
vec3 _C0216[1];
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP87 = true;
    _c00086 = texture2D(_decal, gl_TexCoord[0].xy);
    _x0098 = (gl_TexCoord[0].x*_IN1._texture_size1.x)/2.00000000E+00;
    _TMP0 = fract(_x0098);
    _x0100 = gl_TexCoord[0].y*_IN1._texture_size1.y;
    _TMP1 = fract(_x0100);
    _x0102 = (gl_TexCoord[0].x*_IN1._texture_size1.x)/2.00000000E+00;
    _TMP2 = fract(_x0102);
    _x0104 = gl_TexCoord[0].y*_IN1._texture_size1.y;
    _TMP3 = fract(_x0104);
    if (_TMP0 < 5.00000000E-01 && _TMP1 < 5.00000000E-01 || _TMP2 > 5.00000000E-01 && _TMP3 > 5.00000000E-01) { // if begin
        _TMP85 = _c00086;
        _TMP87 = false;
    } // end if
    if (_TMP87) { // if begin
        _c0106 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, 0.00000000E+00);
        _TMP4 = texture2D(_decal, _c0106);
        _TMP5 = dot(_TMP4.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0110 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, 0.00000000E+00);
        _TMP6 = texture2D(_decal, _c0110);
        _TMP7 = dot(_TMP6.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0114 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 0.00000000E+00, 1.00000000E+00);
        _TMP8 = texture2D(_decal, _c0114);
        _TMP9 = dot(_TMP8.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0118 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 0.00000000E+00, -1.00000000E+00);
        _TMP10 = texture2D(_decal, _c0118);
        _TMP11 = dot(_TMP10.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _y10086 = vec4(_TMP5, _TMP7, _TMP9, _TMP11);
        _c0122 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -3.00000000E+00, 0.00000000E+00);
        _TMP12 = texture2D(_decal, _c0122);
        _TMP13 = dot(_TMP12.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0126 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, 0.00000000E+00);
        _TMP14 = texture2D(_decal, _c0126);
        _TMP15 = dot(_TMP14.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0130 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, 2.00000000E+00);
        _TMP16 = texture2D(_decal, _c0130);
        _TMP17 = dot(_TMP16.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0134 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, -2.00000000E+00);
        _TMP18 = texture2D(_decal, _c0134);
        _TMP19 = dot(_TMP18.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0138 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, 0.00000000E+00);
        _TMP20 = texture2D(_decal, _c0138);
        _TMP21 = dot(_TMP20.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0142 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 3.00000000E+00, 0.00000000E+00);
        _TMP22 = texture2D(_decal, _c0142);
        _TMP23 = dot(_TMP22.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0146 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, 2.00000000E+00);
        _TMP24 = texture2D(_decal, _c0146);
        _TMP25 = dot(_TMP24.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0150 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, -2.00000000E+00);
        _TMP26 = texture2D(_decal, _c0150);
        _TMP27 = dot(_TMP26.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0154 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -2.00000000E+00, 1.00000000E+00);
        _TMP28 = texture2D(_decal, _c0154);
        _TMP29 = dot(_TMP28.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0158 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 2.00000000E+00, 1.00000000E+00);
        _TMP30 = texture2D(_decal, _c0158);
        _TMP31 = dot(_TMP30.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0162 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 0.00000000E+00, 3.00000000E+00);
        _TMP32 = texture2D(_decal, _c0162);
        _TMP33 = dot(_TMP32.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0166 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 0.00000000E+00, -1.00000000E+00);
        _TMP34 = texture2D(_decal, _c0166);
        _TMP35 = dot(_TMP34.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0170 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -2.00000000E+00, -1.00000000E+00);
        _TMP36 = texture2D(_decal, _c0170);
        _TMP37 = dot(_TMP36.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0174 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 2.00000000E+00, -1.00000000E+00);
        _TMP38 = texture2D(_decal, _c0174);
        _TMP39 = dot(_TMP38.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0178 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 0.00000000E+00, 1.00000000E+00);
        _TMP40 = texture2D(_decal, _c0178);
        _TMP41 = dot(_TMP40.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0182 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 0.00000000E+00, -3.00000000E+00);
        _TMP42 = texture2D(_decal, _c0182);
        _TMP43 = dot(_TMP42.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _TMP730086[0] = vec2(_TMP13 + _TMP15, _TMP17 + _TMP19);
        _TMP730086[1] = vec2(_TMP21 + _TMP23, _TMP25 + _TMP27);
        _TMP730086[2] = vec2(_TMP29 + _TMP31, _TMP33 + _TMP35);
        _TMP730086[3] = vec2(_TMP37 + _TMP39, _TMP41 + _TMP43);
        _TMP720086[0] = 4.00000000E+00*_TMP730086[0];
        _TMP720086[1] = 4.00000000E+00*_TMP730086[1];
        _TMP720086[2] = 4.00000000E+00*_TMP730086[2];
        _TMP720086[3] = 4.00000000E+00*_TMP730086[3];
        _C0188[0] = _TMP730086[0].x*_TMP720086[0] + _TMP730086[1].x*_TMP720086[1] + _TMP730086[2].x*_TMP720086[2] + _TMP730086[3].x*_TMP720086[3];
        _TMP710086[0] = 4.00000000E+00*_TMP730086[0];
        _TMP710086[1] = 4.00000000E+00*_TMP730086[1];
        _TMP710086[2] = 4.00000000E+00*_TMP730086[2];
        _TMP710086[3] = 4.00000000E+00*_TMP730086[3];
        _C0190[1] = _TMP730086[0].y*_TMP710086[0] + _TMP730086[1].y*_TMP710086[1] + _TMP730086[2].y*_TMP710086[2] + _TMP730086[3].y*_TMP710086[3];
        _TMP700086[0] = _C0188[0];
        _R0086[1] = _C0190[1];
        _TMP690086[0] = 4.00000000E+00*_TMP730086[0];
        _TMP690086[1] = 4.00000000E+00*_TMP730086[1];
        _TMP690086[2] = 4.00000000E+00*_TMP730086[2];
        _TMP690086[3] = 4.00000000E+00*_TMP730086[3];
        _r0192 = _y10086.x*_TMP690086[0];
        _r0192 = _r0192 + _y10086.y*_TMP690086[1];
        _r0192 = _r0192 + _y10086.z*_TMP690086[2];
        _r0192 = _r0192 + _y10086.w*_TMP690086[3];
        _r0086 = _r0192;
        _c0106 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -2.00000000E+00, -1.00000000E+00);
        _TMP4 = texture2D(_decal, _c0106);
        _TMP5 = dot(_TMP4.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0110 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 2.00000000E+00, 1.00000000E+00);
        _TMP6 = texture2D(_decal, _c0110);
        _TMP7 = dot(_TMP6.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0114 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, 2.00000000E+00);
        _TMP8 = texture2D(_decal, _c0114);
        _TMP9 = dot(_TMP8.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0118 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, -2.00000000E+00);
        _TMP10 = texture2D(_decal, _c0118);
        _TMP11 = dot(_TMP10.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _y10086 = vec4(_TMP5, _TMP7, _TMP9, _TMP11);
        _c0122 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -4.00000000E+00, -1.00000000E+00);
        _TMP12 = texture2D(_decal, _c0122);
        _TMP13 = dot(_TMP12.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0126 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 0.00000000E+00, -1.00000000E+00);
        _TMP14 = texture2D(_decal, _c0126);
        _TMP15 = dot(_TMP14.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0130 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -2.00000000E+00, 1.00000000E+00);
        _TMP16 = texture2D(_decal, _c0130);
        _TMP17 = dot(_TMP16.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0134 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -2.00000000E+00, -3.00000000E+00);
        _TMP18 = texture2D(_decal, _c0134);
        _TMP19 = dot(_TMP18.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0138 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 0.00000000E+00, 1.00000000E+00);
        _TMP20 = texture2D(_decal, _c0138);
        _TMP21 = dot(_TMP20.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0142 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 4.00000000E+00, 1.00000000E+00);
        _TMP22 = texture2D(_decal, _c0142);
        _TMP23 = dot(_TMP22.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0146 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 2.00000000E+00, 3.00000000E+00);
        _TMP24 = texture2D(_decal, _c0146);
        _TMP25 = dot(_TMP24.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0150 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 2.00000000E+00, -1.00000000E+00);
        _TMP26 = texture2D(_decal, _c0150);
        _TMP27 = dot(_TMP26.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0154 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -3.00000000E+00, 2.00000000E+00);
        _TMP28 = texture2D(_decal, _c0154);
        _TMP29 = dot(_TMP28.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0158 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, 2.00000000E+00);
        _TMP30 = texture2D(_decal, _c0158);
        _TMP31 = dot(_TMP30.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0162 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, 4.00000000E+00);
        _TMP32 = texture2D(_decal, _c0162);
        _TMP33 = dot(_TMP32.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0166 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, 0.00000000E+00);
        _TMP34 = texture2D(_decal, _c0166);
        _TMP35 = dot(_TMP34.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0170 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, -2.00000000E+00);
        _TMP36 = texture2D(_decal, _c0170);
        _TMP37 = dot(_TMP36.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0174 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 3.00000000E+00, -2.00000000E+00);
        _TMP38 = texture2D(_decal, _c0174);
        _TMP39 = dot(_TMP38.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0178 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, 0.00000000E+00);
        _TMP40 = texture2D(_decal, _c0178);
        _TMP41 = dot(_TMP40.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0182 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, -4.00000000E+00);
        _TMP42 = texture2D(_decal, _c0182);
        _TMP43 = dot(_TMP42.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _TMP730086[0] = vec2(_TMP13 + _TMP15, _TMP17 + _TMP19);
        _TMP730086[1] = vec2(_TMP21 + _TMP23, _TMP25 + _TMP27);
        _TMP730086[2] = vec2(_TMP29 + _TMP31, _TMP33 + _TMP35);
        _TMP730086[3] = vec2(_TMP37 + _TMP39, _TMP41 + _TMP43);
        _C0188[0] = _TMP730086[0].x*_TMP730086[0] + _TMP730086[1].x*_TMP730086[1] + _TMP730086[2].x*_TMP730086[2] + _TMP730086[3].x*_TMP730086[3];
        _C0190[1] = _TMP730086[0].y*_TMP730086[0] + _TMP730086[1].y*_TMP730086[1] + _TMP730086[2].y*_TMP730086[2] + _TMP730086[3].y*_TMP730086[3];
        _TMP700086[0] = _TMP700086[0] + _C0188[0];
        _TMP700086[1] = _R0086[1] + _C0190[1];
        _r0192 = _y10086.x*_TMP730086[0];
        _r0192 = _r0192 + _y10086.y*_TMP730086[1];
        _r0192 = _r0192 + _y10086.z*_TMP730086[2];
        _r0192 = _r0192 + _y10086.w*_TMP730086[3];
        _r0086 = _r0086 + _r0192;
        _c0106 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -3.00000000E+00, -2.00000000E+00);
        _TMP4 = texture2D(_decal, _c0106);
        _TMP5 = dot(_TMP4.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0110 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 3.00000000E+00, 2.00000000E+00);
        _TMP6 = texture2D(_decal, _c0110);
        _TMP7 = dot(_TMP6.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0114 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -2.00000000E+00, 3.00000000E+00);
        _TMP8 = texture2D(_decal, _c0114);
        _TMP9 = dot(_TMP8.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0118 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 2.00000000E+00, -3.00000000E+00);
        _TMP10 = texture2D(_decal, _c0118);
        _TMP11 = dot(_TMP10.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _y10086 = vec4(_TMP5, _TMP7, _TMP9, _TMP11);
        _c0122 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -5.00000000E+00, -2.00000000E+00);
        _TMP12 = texture2D(_decal, _c0122);
        _TMP13 = dot(_TMP12.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0126 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, -2.00000000E+00);
        _TMP14 = texture2D(_decal, _c0126);
        _TMP15 = dot(_TMP14.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0130 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -3.00000000E+00, 0.00000000E+00);
        _TMP16 = texture2D(_decal, _c0130);
        _TMP17 = dot(_TMP16.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0134 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -3.00000000E+00, -4.00000000E+00);
        _TMP18 = texture2D(_decal, _c0134);
        _TMP19 = dot(_TMP18.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0138 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, 2.00000000E+00);
        _TMP20 = texture2D(_decal, _c0138);
        _TMP21 = dot(_TMP20.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0142 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 5.00000000E+00, 2.00000000E+00);
        _TMP22 = texture2D(_decal, _c0142);
        _TMP23 = dot(_TMP22.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0146 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 3.00000000E+00, 4.00000000E+00);
        _TMP24 = texture2D(_decal, _c0146);
        _TMP25 = dot(_TMP24.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0150 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 3.00000000E+00, 0.00000000E+00);
        _TMP26 = texture2D(_decal, _c0150);
        _TMP27 = dot(_TMP26.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0154 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -4.00000000E+00, 3.00000000E+00);
        _TMP28 = texture2D(_decal, _c0154);
        _TMP29 = dot(_TMP28.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0158 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 0.00000000E+00, 3.00000000E+00);
        _TMP30 = texture2D(_decal, _c0158);
        _TMP31 = dot(_TMP30.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0162 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -2.00000000E+00, 5.00000000E+00);
        _TMP32 = texture2D(_decal, _c0162);
        _TMP33 = dot(_TMP32.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0166 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -2.00000000E+00, 1.00000000E+00);
        _TMP34 = texture2D(_decal, _c0166);
        _TMP35 = dot(_TMP34.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0170 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 0.00000000E+00, -3.00000000E+00);
        _TMP36 = texture2D(_decal, _c0170);
        _TMP37 = dot(_TMP36.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0174 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 4.00000000E+00, -3.00000000E+00);
        _TMP38 = texture2D(_decal, _c0174);
        _TMP39 = dot(_TMP38.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0178 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 2.00000000E+00, -1.00000000E+00);
        _TMP40 = texture2D(_decal, _c0178);
        _TMP41 = dot(_TMP40.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0182 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 2.00000000E+00, -5.00000000E+00);
        _TMP42 = texture2D(_decal, _c0182);
        _TMP43 = dot(_TMP42.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _TMP730086[0] = vec2(_TMP13 + _TMP15, _TMP17 + _TMP19);
        _TMP730086[1] = vec2(_TMP21 + _TMP23, _TMP25 + _TMP27);
        _TMP730086[2] = vec2(_TMP29 + _TMP31, _TMP33 + _TMP35);
        _TMP730086[3] = vec2(_TMP37 + _TMP39, _TMP41 + _TMP43);
        _C0188[0] = _TMP730086[0].x*_TMP730086[0] + _TMP730086[1].x*_TMP730086[1] + _TMP730086[2].x*_TMP730086[2] + _TMP730086[3].x*_TMP730086[3];
        _C0190[1] = _TMP730086[0].y*_TMP730086[0] + _TMP730086[1].y*_TMP730086[1] + _TMP730086[2].y*_TMP730086[2] + _TMP730086[3].y*_TMP730086[3];
        _TMP700086[0] = _TMP700086[0] + _C0188[0];
        _TMP700086[1] = _TMP700086[1] + _C0190[1];
        _r0192 = _y10086.x*_TMP730086[0];
        _r0192 = _r0192 + _y10086.y*_TMP730086[1];
        _r0192 = _r0192 + _y10086.z*_TMP730086[2];
        _r0192 = _r0192 + _y10086.w*_TMP730086[3];
        _r0086 = _r0086 + _r0192;
        _TMP680086[0] = _TMP700086[0]/2.40000000E+01;
        _TMP680086[1] = _TMP700086[1]/2.40000000E+01;
        _r0086 = _r0086/2.40000000E+01;
        _TMP54 = _r0086.x*_TMP680086[1].y - _r0086.y*_TMP680086[1].x;
        _TMP55 = _TMP680086[0].x*_r0086.y - _TMP680086[0].y*_r0086.x;
        _TMP56 = _TMP680086[0].x*_TMP680086[1].y - _TMP680086[0].y*_TMP680086[1].x;
        _a0086 = vec2(_TMP54, _TMP55)/_TMP56;
        _x0202 = _a0086.x - _a0086.y;
        _TMP57 = min(1.00000000E+00, _x0202);
        _TMP201 = max(-1.00000000E+00, _TMP57);
        _a0086 = 2.50000000E-01 + vec2( 5.00000000E-01, -5.00000000E-01)*_TMP201;
        _c0208 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, 0.00000000E+00);
        _TMP49 = texture2D(_decal, _c0208);
        _c0210 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, 0.00000000E+00);
        _TMP50 = texture2D(_decal, _c0210);
        _c0212 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 0.00000000E+00, 1.00000000E+00);
        _TMP51 = texture2D(_decal, _c0212);
        _c0214 = gl_TexCoord[0].xy + vec2(1.00000000E+00/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 0.00000000E+00, -1.00000000E+00);
        _TMP52 = texture2D(_decal, _c0214);
        _TMP640086[0] = _TMP49.xyz + _TMP50.xyz;
        _TMP640086[1] = _TMP51.xyz + _TMP52.xyz;
        _C0216[0] = _a0086.x*_TMP640086[0] + _a0086.y*_TMP640086[1];
        _TMP85 = vec4(_C0216[0].x, _C0216[0].y, _C0216[0].z, 1.00000000E+00);
    } // end if
    gl_FragColor = _TMP85;
    return;
} // main end
