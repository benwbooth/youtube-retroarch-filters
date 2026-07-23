// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/nedi/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: nedi/shaders/nedi-pass0.cg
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

vec4 _TMP49;
vec4 _TMP48;
vec4 _TMP47;
vec4 _TMP46;
float _TMP54;
float _TMP53;
float _TMP52;
float _TMP51;
float _TMP40;
float _TMP38;
float _TMP36;
float _TMP34;
float _TMP32;
float _TMP30;
float _TMP28;
float _TMP26;
float _TMP24;
float _TMP22;
float _TMP20;
float _TMP18;
float _TMP16;
float _TMP14;
float _TMP12;
float _TMP10;
vec4 _TMP39;
vec4 _TMP37;
vec4 _TMP35;
vec4 _TMP33;
vec4 _TMP31;
vec4 _TMP29;
vec4 _TMP27;
vec4 _TMP25;
vec4 _TMP23;
vec4 _TMP21;
vec4 _TMP19;
vec4 _TMP17;
vec4 _TMP15;
vec4 _TMP13;
vec4 _TMP11;
vec4 _TMP9;
float _TMP8;
float _TMP6;
float _TMP4;
float _TMP2;
vec4 _TMP7;
vec4 _TMP5;
vec4 _TMP3;
vec4 _TMP1;
float _TMP0;
uniform input _IN1;
vec4 _TMP79;
vec2 _tex0080;
vec4 _c00080;
vec2 _R0080[2];
vec2 _r0080;
vec4 _y10080;
vec2 _TMP700080[4];
vec2 _TMP690080[4];
vec2 _TMP680080[4];
vec2 _TMP670080[2];
vec2 _TMP660080[4];
vec2 _TMP650080[2];
vec2 _a0080;
vec3 _TMP610080[2];
bool _TMP81;
float _x0089;
vec2 _c0091;
vec2 _c0095;
vec2 _c0099;
vec2 _c0103;
vec2 _c0107;
vec2 _c0111;
vec2 _c0115;
vec2 _c0119;
vec2 _c0123;
vec2 _c0127;
vec2 _c0131;
vec2 _c0135;
vec2 _c0139;
vec2 _c0143;
vec2 _c0147;
vec2 _c0151;
vec2 _c0155;
vec2 _c0159;
vec2 _c0163;
vec2 _c0167;
vec2 _C0173[2];
vec2 _C0175[2];
vec2 _r0177;
float _TMP186;
float _x0187;
vec2 _c0193;
vec2 _c0195;
vec2 _c0197;
vec2 _c0199;
vec3 _C0201[1];
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP81 = true;
    _tex0080 = gl_TexCoord[0].xy + vec2(0.00000000E+00, 2.50000000E-01/_IN1._texture_size1.y);
    _c00080 = texture2D(_decal, _tex0080);
    _x0089 = _tex0080.x*_IN1._texture_size1.x;
    _TMP0 = fract(_x0089);
    if (_TMP0 < 5.00000000E-01) { // if begin
        _TMP79 = _c00080;
        _TMP81 = false;
    } // end if
    if (_TMP81) { // if begin
        _c0091 = _tex0080 + -vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y);
        _TMP1 = texture2D(_decal, _c0091);
        _TMP2 = dot(_TMP1.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0095 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y);
        _TMP3 = texture2D(_decal, _c0095);
        _TMP4 = dot(_TMP3.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0099 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, 1.00000000E+00);
        _TMP5 = texture2D(_decal, _c0099);
        _TMP6 = dot(_TMP5.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0103 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, -1.00000000E+00);
        _TMP7 = texture2D(_decal, _c0103);
        _TMP8 = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _y10080 = vec4(_TMP2, _TMP4, _TMP6, _TMP8);
        _c0107 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -3.00000000E+00, -3.00000000E+00);
        _TMP9 = texture2D(_decal, _c0107);
        _TMP10 = dot(_TMP9.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0111 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y);
        _TMP11 = texture2D(_decal, _c0111);
        _TMP12 = dot(_TMP11.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0115 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -3.00000000E+00, 1.00000000E+00);
        _TMP13 = texture2D(_decal, _c0115);
        _TMP14 = dot(_TMP13.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0119 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, -3.00000000E+00);
        _TMP15 = texture2D(_decal, _c0119);
        _TMP16 = dot(_TMP15.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0123 = _tex0080 + -vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y);
        _TMP17 = texture2D(_decal, _c0123);
        _TMP18 = dot(_TMP17.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0127 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 3.00000000E+00, 3.00000000E+00);
        _TMP19 = texture2D(_decal, _c0127);
        _TMP20 = dot(_TMP19.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0131 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, 3.00000000E+00);
        _TMP21 = texture2D(_decal, _c0131);
        _TMP22 = dot(_TMP21.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0135 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 3.00000000E+00, -1.00000000E+00);
        _TMP23 = texture2D(_decal, _c0135);
        _TMP24 = dot(_TMP23.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0139 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -3.00000000E+00, -1.00000000E+00);
        _TMP25 = texture2D(_decal, _c0139);
        _TMP26 = dot(_TMP25.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0143 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, 3.00000000E+00);
        _TMP27 = texture2D(_decal, _c0143);
        _TMP28 = dot(_TMP27.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0147 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -3.00000000E+00, 3.00000000E+00);
        _TMP29 = texture2D(_decal, _c0147);
        _TMP30 = dot(_TMP29.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0151 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, -1.00000000E+00);
        _TMP31 = texture2D(_decal, _c0151);
        _TMP32 = dot(_TMP31.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0155 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, -3.00000000E+00);
        _TMP33 = texture2D(_decal, _c0155);
        _TMP34 = dot(_TMP33.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0159 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 3.00000000E+00, 1.00000000E+00);
        _TMP35 = texture2D(_decal, _c0159);
        _TMP36 = dot(_TMP35.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0163 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, 1.00000000E+00);
        _TMP37 = texture2D(_decal, _c0163);
        _TMP38 = dot(_TMP37.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0167 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 3.00000000E+00, -3.00000000E+00);
        _TMP39 = texture2D(_decal, _c0167);
        _TMP40 = dot(_TMP39.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _TMP700080[0] = vec2(_TMP10 + _TMP12, _TMP14 + _TMP16);
        _TMP700080[1] = vec2(_TMP18 + _TMP20, _TMP22 + _TMP24);
        _TMP700080[2] = vec2(_TMP26 + _TMP28, _TMP30 + _TMP32);
        _TMP700080[3] = vec2(_TMP34 + _TMP36, _TMP38 + _TMP40);
        _TMP690080[0] = 4.00000000E+00*_TMP700080[0];
        _TMP690080[1] = 4.00000000E+00*_TMP700080[1];
        _TMP690080[2] = 4.00000000E+00*_TMP700080[2];
        _TMP690080[3] = 4.00000000E+00*_TMP700080[3];
        _C0173[0] = _TMP700080[0].x*_TMP690080[0] + _TMP700080[1].x*_TMP690080[1] + _TMP700080[2].x*_TMP690080[2] + _TMP700080[3].x*_TMP690080[3];
        _TMP680080[0] = 4.00000000E+00*_TMP700080[0];
        _TMP680080[1] = 4.00000000E+00*_TMP700080[1];
        _TMP680080[2] = 4.00000000E+00*_TMP700080[2];
        _TMP680080[3] = 4.00000000E+00*_TMP700080[3];
        _C0175[1] = _TMP700080[0].y*_TMP680080[0] + _TMP700080[1].y*_TMP680080[1] + _TMP700080[2].y*_TMP680080[2] + _TMP700080[3].y*_TMP680080[3];
        _TMP670080[0] = _C0173[0];
        _R0080[1] = _C0175[1];
        _TMP660080[0] = 4.00000000E+00*_TMP700080[0];
        _TMP660080[1] = 4.00000000E+00*_TMP700080[1];
        _TMP660080[2] = 4.00000000E+00*_TMP700080[2];
        _TMP660080[3] = 4.00000000E+00*_TMP700080[3];
        _r0177 = _y10080.x*_TMP660080[0];
        _r0177 = _r0177 + _y10080.y*_TMP660080[1];
        _r0177 = _r0177 + _y10080.z*_TMP660080[2];
        _r0177 = _r0177 + _y10080.w*_TMP660080[3];
        _r0080 = _r0177;
        _c0091 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -3.00000000E+00, -1.00000000E+00);
        _TMP1 = texture2D(_decal, _c0091);
        _TMP2 = dot(_TMP1.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0095 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 3.00000000E+00, 1.00000000E+00);
        _TMP3 = texture2D(_decal, _c0095);
        _TMP4 = dot(_TMP3.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0099 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, 3.00000000E+00);
        _TMP5 = texture2D(_decal, _c0099);
        _TMP6 = dot(_TMP5.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0103 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, -3.00000000E+00);
        _TMP7 = texture2D(_decal, _c0103);
        _TMP8 = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _y10080 = vec4(_TMP2, _TMP4, _TMP6, _TMP8);
        _c0107 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -5.00000000E+00, -3.00000000E+00);
        _TMP9 = texture2D(_decal, _c0107);
        _TMP10 = dot(_TMP9.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0111 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, 1.00000000E+00);
        _TMP11 = texture2D(_decal, _c0111);
        _TMP12 = dot(_TMP11.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0115 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -5.00000000E+00, 1.00000000E+00);
        _TMP13 = texture2D(_decal, _c0115);
        _TMP14 = dot(_TMP13.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0119 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, -3.00000000E+00);
        _TMP15 = texture2D(_decal, _c0119);
        _TMP16 = dot(_TMP15.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0123 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, -1.00000000E+00);
        _TMP17 = texture2D(_decal, _c0123);
        _TMP18 = dot(_TMP17.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0127 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 5.00000000E+00, 3.00000000E+00);
        _TMP19 = texture2D(_decal, _c0127);
        _TMP20 = dot(_TMP19.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0131 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, 3.00000000E+00);
        _TMP21 = texture2D(_decal, _c0131);
        _TMP22 = dot(_TMP21.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0135 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 5.00000000E+00, -1.00000000E+00);
        _TMP23 = texture2D(_decal, _c0135);
        _TMP24 = dot(_TMP23.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0139 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -3.00000000E+00, 1.00000000E+00);
        _TMP25 = texture2D(_decal, _c0139);
        _TMP26 = dot(_TMP25.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0143 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, 5.00000000E+00);
        _TMP27 = texture2D(_decal, _c0143);
        _TMP28 = dot(_TMP27.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0147 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -3.00000000E+00, 5.00000000E+00);
        _TMP29 = texture2D(_decal, _c0147);
        _TMP30 = dot(_TMP29.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0151 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y);
        _TMP31 = texture2D(_decal, _c0151);
        _TMP32 = dot(_TMP31.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0155 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, -5.00000000E+00);
        _TMP33 = texture2D(_decal, _c0155);
        _TMP34 = dot(_TMP33.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0159 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 3.00000000E+00, -1.00000000E+00);
        _TMP35 = texture2D(_decal, _c0159);
        _TMP36 = dot(_TMP35.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0163 = _tex0080 + -vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y);
        _TMP37 = texture2D(_decal, _c0163);
        _TMP38 = dot(_TMP37.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0167 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 3.00000000E+00, -5.00000000E+00);
        _TMP39 = texture2D(_decal, _c0167);
        _TMP40 = dot(_TMP39.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _TMP700080[0] = vec2(_TMP10 + _TMP12, _TMP14 + _TMP16);
        _TMP700080[1] = vec2(_TMP18 + _TMP20, _TMP22 + _TMP24);
        _TMP700080[2] = vec2(_TMP26 + _TMP28, _TMP30 + _TMP32);
        _TMP700080[3] = vec2(_TMP34 + _TMP36, _TMP38 + _TMP40);
        _C0173[0] = _TMP700080[0].x*_TMP700080[0] + _TMP700080[1].x*_TMP700080[1] + _TMP700080[2].x*_TMP700080[2] + _TMP700080[3].x*_TMP700080[3];
        _C0175[1] = _TMP700080[0].y*_TMP700080[0] + _TMP700080[1].y*_TMP700080[1] + _TMP700080[2].y*_TMP700080[2] + _TMP700080[3].y*_TMP700080[3];
        _TMP670080[0] = _TMP670080[0] + _C0173[0];
        _TMP670080[1] = _R0080[1] + _C0175[1];
        _r0177 = _y10080.x*_TMP700080[0];
        _r0177 = _r0177 + _y10080.y*_TMP700080[1];
        _r0177 = _r0177 + _y10080.z*_TMP700080[2];
        _r0177 = _r0177 + _y10080.w*_TMP700080[3];
        _r0080 = _r0080 + _r0177;
        _c0091 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -3.00000000E+00, 1.00000000E+00);
        _TMP1 = texture2D(_decal, _c0091);
        _TMP2 = dot(_TMP1.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0095 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 3.00000000E+00, -1.00000000E+00);
        _TMP3 = texture2D(_decal, _c0095);
        _TMP4 = dot(_TMP3.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0099 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, 3.00000000E+00);
        _TMP5 = texture2D(_decal, _c0099);
        _TMP6 = dot(_TMP5.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0103 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, -3.00000000E+00);
        _TMP7 = texture2D(_decal, _c0103);
        _TMP8 = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _y10080 = vec4(_TMP2, _TMP4, _TMP6, _TMP8);
        _c0107 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -5.00000000E+00, -1.00000000E+00);
        _TMP9 = texture2D(_decal, _c0107);
        _TMP10 = dot(_TMP9.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0111 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, 3.00000000E+00);
        _TMP11 = texture2D(_decal, _c0111);
        _TMP12 = dot(_TMP11.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0115 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -5.00000000E+00, 3.00000000E+00);
        _TMP13 = texture2D(_decal, _c0115);
        _TMP14 = dot(_TMP13.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0119 = _tex0080 + -vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y);
        _TMP15 = texture2D(_decal, _c0119);
        _TMP16 = dot(_TMP15.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0123 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, -3.00000000E+00);
        _TMP17 = texture2D(_decal, _c0123);
        _TMP18 = dot(_TMP17.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0127 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 5.00000000E+00, 1.00000000E+00);
        _TMP19 = texture2D(_decal, _c0127);
        _TMP20 = dot(_TMP19.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0131 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y);
        _TMP21 = texture2D(_decal, _c0131);
        _TMP22 = dot(_TMP21.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0135 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 5.00000000E+00, -3.00000000E+00);
        _TMP23 = texture2D(_decal, _c0135);
        _TMP24 = dot(_TMP23.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0139 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, 1.00000000E+00);
        _TMP25 = texture2D(_decal, _c0139);
        _TMP26 = dot(_TMP25.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0143 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 3.00000000E+00, 5.00000000E+00);
        _TMP27 = texture2D(_decal, _c0143);
        _TMP28 = dot(_TMP27.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0147 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, 5.00000000E+00);
        _TMP29 = texture2D(_decal, _c0147);
        _TMP30 = dot(_TMP29.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0151 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 3.00000000E+00, 1.00000000E+00);
        _TMP31 = texture2D(_decal, _c0151);
        _TMP32 = dot(_TMP31.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0155 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -3.00000000E+00, -5.00000000E+00);
        _TMP33 = texture2D(_decal, _c0155);
        _TMP34 = dot(_TMP33.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0159 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, -1.00000000E+00);
        _TMP35 = texture2D(_decal, _c0159);
        _TMP36 = dot(_TMP35.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0163 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -3.00000000E+00, -1.00000000E+00);
        _TMP37 = texture2D(_decal, _c0163);
        _TMP38 = dot(_TMP37.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _c0167 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, -5.00000000E+00);
        _TMP39 = texture2D(_decal, _c0167);
        _TMP40 = dot(_TMP39.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
        _TMP700080[0] = vec2(_TMP10 + _TMP12, _TMP14 + _TMP16);
        _TMP700080[1] = vec2(_TMP18 + _TMP20, _TMP22 + _TMP24);
        _TMP700080[2] = vec2(_TMP26 + _TMP28, _TMP30 + _TMP32);
        _TMP700080[3] = vec2(_TMP34 + _TMP36, _TMP38 + _TMP40);
        _C0173[0] = _TMP700080[0].x*_TMP700080[0] + _TMP700080[1].x*_TMP700080[1] + _TMP700080[2].x*_TMP700080[2] + _TMP700080[3].x*_TMP700080[3];
        _C0175[1] = _TMP700080[0].y*_TMP700080[0] + _TMP700080[1].y*_TMP700080[1] + _TMP700080[2].y*_TMP700080[2] + _TMP700080[3].y*_TMP700080[3];
        _TMP670080[0] = _TMP670080[0] + _C0173[0];
        _TMP670080[1] = _TMP670080[1] + _C0175[1];
        _r0177 = _y10080.x*_TMP700080[0];
        _r0177 = _r0177 + _y10080.y*_TMP700080[1];
        _r0177 = _r0177 + _y10080.z*_TMP700080[2];
        _r0177 = _r0177 + _y10080.w*_TMP700080[3];
        _r0080 = _r0080 + _r0177;
        _TMP650080[0] = _TMP670080[0]/2.40000000E+01;
        _TMP650080[1] = _TMP670080[1]/2.40000000E+01;
        _r0080 = _r0080/2.40000000E+01;
        _TMP51 = _r0080.x*_TMP650080[1].y - _r0080.y*_TMP650080[1].x;
        _TMP52 = _TMP650080[0].x*_r0080.y - _TMP650080[0].y*_r0080.x;
        _TMP53 = _TMP650080[0].x*_TMP650080[1].y - _TMP650080[0].y*_TMP650080[1].x;
        _a0080 = vec2(_TMP51, _TMP52)/_TMP53;
        _x0187 = _a0080.x - _a0080.y;
        _TMP54 = min(1.00000000E+00, _x0187);
        _TMP186 = max(-1.00000000E+00, _TMP54);
        _a0080 = 2.50000000E-01 + vec2( 5.00000000E-01, -5.00000000E-01)*_TMP186;
        _c0193 = _tex0080 + -vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y);
        _TMP46 = texture2D(_decal, _c0193);
        _c0195 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y);
        _TMP47 = texture2D(_decal, _c0195);
        _c0197 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( -1.00000000E+00, 1.00000000E+00);
        _TMP48 = texture2D(_decal, _c0197);
        _c0199 = _tex0080 + vec2(5.00000000E-01/_IN1._texture_size1.x, 5.00000000E-01/_IN1._texture_size1.y)*vec2( 1.00000000E+00, -1.00000000E+00);
        _TMP49 = texture2D(_decal, _c0199);
        _TMP610080[0] = _TMP46.xyz + _TMP47.xyz;
        _TMP610080[1] = _TMP48.xyz + _TMP49.xyz;
        _C0201[0] = _a0080.x*_TMP610080[0] + _a0080.y*_TMP610080[1];
        _TMP79 = vec4(_C0201[0].x, _C0201[0].y, _C0201[0].z, 1.00000000E+00);
    } // end if
    gl_FragColor = _TMP79;
    return;
} // main end
