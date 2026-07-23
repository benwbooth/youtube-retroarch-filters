// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/nedi/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: nedi/shaders/nedi-pass2.cg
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
vec4 _TMP48;
vec4 _TMP47;
vec4 _TMP46;
vec4 _TMP45;
float _TMP53;
float _TMP52;
float _TMP51;
float _TMP50;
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
float _TMP11;
float _TMP9;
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
vec4 _TMP10;
vec4 _TMP8;
float _TMP7;
float _TMP5;
float _TMP3;
float _TMP1;
vec4 _TMP6;
vec4 _TMP4;
vec4 _TMP2;
vec4 _TMP0;
uniform input _IN1;
vec2 _tex0075;
vec2 _R0075[2];
vec2 _r0075;
vec4 _y10075;
vec2 _TMP660075[4];
vec2 _TMP650075[2];
vec2 _TMP640075[2];
vec2 _a0075;
vec3 _TMP600075[2];
vec2 _c0081;
vec2 _c0085;
vec2 _c0089;
vec2 _c0093;
vec2 _c0097;
vec2 _c0101;
vec2 _c0105;
vec2 _c0109;
vec2 _c0113;
vec2 _c0117;
vec2 _c0121;
vec2 _c0125;
vec2 _c0129;
vec2 _c0133;
vec2 _c0137;
vec2 _c0141;
vec2 _c0145;
vec2 _c0149;
vec2 _c0153;
vec2 _c0157;
vec2 _C0163[2];
vec2 _C0165[2];
vec2 _r0167;
float _TMP176;
float _x0177;
vec2 _c0183;
vec2 _c0185;
vec2 _c0187;
vec2 _c0189;
vec3 _C0191[1];
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _tex0075 = gl_TexCoord[0].xy - vec2( 5.00000000E-01, 5.00000000E-01)/_IN1._texture_size1;
    _c0081 = _tex0075 + -vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y));
    _TMP0 = texture2D(_decal, _c0081);
    _TMP1 = dot(_TMP0.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0085 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y));
    _TMP2 = texture2D(_decal, _c0085);
    _TMP3 = dot(_TMP2.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0089 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -1.00000000E+00, 1.00000000E+00);
    _TMP4 = texture2D(_decal, _c0089);
    _TMP5 = dot(_TMP4.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0093 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 1.00000000E+00, -1.00000000E+00);
    _TMP6 = texture2D(_decal, _c0093);
    _TMP7 = dot(_TMP6.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _y10075 = vec4(_TMP1, _TMP3, _TMP5, _TMP7);
    _c0097 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -3.00000000E+00, -3.00000000E+00);
    _TMP8 = texture2D(_decal, _c0097);
    _TMP9 = dot(_TMP8.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0101 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y));
    _TMP10 = texture2D(_decal, _c0101);
    _TMP11 = dot(_TMP10.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0105 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -3.00000000E+00, 1.00000000E+00);
    _TMP12 = texture2D(_decal, _c0105);
    _TMP13 = dot(_TMP12.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0109 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 1.00000000E+00, -3.00000000E+00);
    _TMP14 = texture2D(_decal, _c0109);
    _TMP15 = dot(_TMP14.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0113 = _tex0075 + -vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y));
    _TMP16 = texture2D(_decal, _c0113);
    _TMP17 = dot(_TMP16.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0117 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 3.00000000E+00, 3.00000000E+00);
    _TMP18 = texture2D(_decal, _c0117);
    _TMP19 = dot(_TMP18.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0121 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -1.00000000E+00, 3.00000000E+00);
    _TMP20 = texture2D(_decal, _c0121);
    _TMP21 = dot(_TMP20.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0125 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 3.00000000E+00, -1.00000000E+00);
    _TMP22 = texture2D(_decal, _c0125);
    _TMP23 = dot(_TMP22.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0129 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -3.00000000E+00, -1.00000000E+00);
    _TMP24 = texture2D(_decal, _c0129);
    _TMP25 = dot(_TMP24.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0133 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 1.00000000E+00, 3.00000000E+00);
    _TMP26 = texture2D(_decal, _c0133);
    _TMP27 = dot(_TMP26.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0137 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -3.00000000E+00, 3.00000000E+00);
    _TMP28 = texture2D(_decal, _c0137);
    _TMP29 = dot(_TMP28.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0141 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 1.00000000E+00, -1.00000000E+00);
    _TMP30 = texture2D(_decal, _c0141);
    _TMP31 = dot(_TMP30.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0145 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -1.00000000E+00, -3.00000000E+00);
    _TMP32 = texture2D(_decal, _c0145);
    _TMP33 = dot(_TMP32.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0149 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 3.00000000E+00, 1.00000000E+00);
    _TMP34 = texture2D(_decal, _c0149);
    _TMP35 = dot(_TMP34.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0153 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -1.00000000E+00, 1.00000000E+00);
    _TMP36 = texture2D(_decal, _c0153);
    _TMP37 = dot(_TMP36.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0157 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 3.00000000E+00, -3.00000000E+00);
    _TMP38 = texture2D(_decal, _c0157);
    _TMP39 = dot(_TMP38.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _TMP660075[0] = vec2(_TMP9 + _TMP11, _TMP13 + _TMP15);
    _TMP660075[1] = vec2(_TMP17 + _TMP19, _TMP21 + _TMP23);
    _TMP660075[2] = vec2(_TMP25 + _TMP27, _TMP29 + _TMP31);
    _TMP660075[3] = vec2(_TMP33 + _TMP35, _TMP37 + _TMP39);
    _C0163[0] = _TMP660075[0].x*_TMP660075[0] + _TMP660075[1].x*_TMP660075[1] + _TMP660075[2].x*_TMP660075[2] + _TMP660075[3].x*_TMP660075[3];
    _C0165[1] = _TMP660075[0].y*_TMP660075[0] + _TMP660075[1].y*_TMP660075[1] + _TMP660075[2].y*_TMP660075[2] + _TMP660075[3].y*_TMP660075[3];
    _TMP650075[0] = _C0163[0];
    _R0075[1] = _C0165[1];
    _r0167 = _y10075.x*_TMP660075[0];
    _r0167 = _r0167 + _y10075.y*_TMP660075[1];
    _r0167 = _r0167 + _y10075.z*_TMP660075[2];
    _r0167 = _r0167 + _y10075.w*_TMP660075[3];
    _r0075 = _r0167;
    _c0081 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -3.00000000E+00, -1.00000000E+00);
    _TMP0 = texture2D(_decal, _c0081);
    _TMP1 = dot(_TMP0.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0085 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 3.00000000E+00, 1.00000000E+00);
    _TMP2 = texture2D(_decal, _c0085);
    _TMP3 = dot(_TMP2.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0089 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -1.00000000E+00, 3.00000000E+00);
    _TMP4 = texture2D(_decal, _c0089);
    _TMP5 = dot(_TMP4.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0093 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 1.00000000E+00, -3.00000000E+00);
    _TMP6 = texture2D(_decal, _c0093);
    _TMP7 = dot(_TMP6.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _y10075 = vec4(_TMP1, _TMP3, _TMP5, _TMP7);
    _c0097 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -5.00000000E+00, -3.00000000E+00);
    _TMP8 = texture2D(_decal, _c0097);
    _TMP9 = dot(_TMP8.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0101 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -1.00000000E+00, 1.00000000E+00);
    _TMP10 = texture2D(_decal, _c0101);
    _TMP11 = dot(_TMP10.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0105 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -5.00000000E+00, 1.00000000E+00);
    _TMP12 = texture2D(_decal, _c0105);
    _TMP13 = dot(_TMP12.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0109 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -1.00000000E+00, -3.00000000E+00);
    _TMP14 = texture2D(_decal, _c0109);
    _TMP15 = dot(_TMP14.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0113 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 1.00000000E+00, -1.00000000E+00);
    _TMP16 = texture2D(_decal, _c0113);
    _TMP17 = dot(_TMP16.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0117 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 5.00000000E+00, 3.00000000E+00);
    _TMP18 = texture2D(_decal, _c0117);
    _TMP19 = dot(_TMP18.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0121 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 1.00000000E+00, 3.00000000E+00);
    _TMP20 = texture2D(_decal, _c0121);
    _TMP21 = dot(_TMP20.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0125 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 5.00000000E+00, -1.00000000E+00);
    _TMP22 = texture2D(_decal, _c0125);
    _TMP23 = dot(_TMP22.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0129 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -3.00000000E+00, 1.00000000E+00);
    _TMP24 = texture2D(_decal, _c0129);
    _TMP25 = dot(_TMP24.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0133 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 1.00000000E+00, 5.00000000E+00);
    _TMP26 = texture2D(_decal, _c0133);
    _TMP27 = dot(_TMP26.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0137 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -3.00000000E+00, 5.00000000E+00);
    _TMP28 = texture2D(_decal, _c0137);
    _TMP29 = dot(_TMP28.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0141 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y));
    _TMP30 = texture2D(_decal, _c0141);
    _TMP31 = dot(_TMP30.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0145 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -1.00000000E+00, -5.00000000E+00);
    _TMP32 = texture2D(_decal, _c0145);
    _TMP33 = dot(_TMP32.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0149 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 3.00000000E+00, -1.00000000E+00);
    _TMP34 = texture2D(_decal, _c0149);
    _TMP35 = dot(_TMP34.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0153 = _tex0075 + -vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y));
    _TMP36 = texture2D(_decal, _c0153);
    _TMP37 = dot(_TMP36.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0157 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 3.00000000E+00, -5.00000000E+00);
    _TMP38 = texture2D(_decal, _c0157);
    _TMP39 = dot(_TMP38.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _TMP660075[0] = vec2(_TMP9 + _TMP11, _TMP13 + _TMP15);
    _TMP660075[1] = vec2(_TMP17 + _TMP19, _TMP21 + _TMP23);
    _TMP660075[2] = vec2(_TMP25 + _TMP27, _TMP29 + _TMP31);
    _TMP660075[3] = vec2(_TMP33 + _TMP35, _TMP37 + _TMP39);
    _C0163[0] = _TMP660075[0].x*_TMP660075[0] + _TMP660075[1].x*_TMP660075[1] + _TMP660075[2].x*_TMP660075[2] + _TMP660075[3].x*_TMP660075[3];
    _C0165[1] = _TMP660075[0].y*_TMP660075[0] + _TMP660075[1].y*_TMP660075[1] + _TMP660075[2].y*_TMP660075[2] + _TMP660075[3].y*_TMP660075[3];
    _TMP650075[0] = _TMP650075[0] + _C0163[0];
    _TMP650075[1] = _R0075[1] + _C0165[1];
    _r0167 = _y10075.x*_TMP660075[0];
    _r0167 = _r0167 + _y10075.y*_TMP660075[1];
    _r0167 = _r0167 + _y10075.z*_TMP660075[2];
    _r0167 = _r0167 + _y10075.w*_TMP660075[3];
    _r0075 = _r0075 + _r0167;
    _c0081 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -3.00000000E+00, 1.00000000E+00);
    _TMP0 = texture2D(_decal, _c0081);
    _TMP1 = dot(_TMP0.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0085 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 3.00000000E+00, -1.00000000E+00);
    _TMP2 = texture2D(_decal, _c0085);
    _TMP3 = dot(_TMP2.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0089 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 1.00000000E+00, 3.00000000E+00);
    _TMP4 = texture2D(_decal, _c0089);
    _TMP5 = dot(_TMP4.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0093 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -1.00000000E+00, -3.00000000E+00);
    _TMP6 = texture2D(_decal, _c0093);
    _TMP7 = dot(_TMP6.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _y10075 = vec4(_TMP1, _TMP3, _TMP5, _TMP7);
    _c0097 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -5.00000000E+00, -1.00000000E+00);
    _TMP8 = texture2D(_decal, _c0097);
    _TMP9 = dot(_TMP8.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0101 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -1.00000000E+00, 3.00000000E+00);
    _TMP10 = texture2D(_decal, _c0101);
    _TMP11 = dot(_TMP10.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0105 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -5.00000000E+00, 3.00000000E+00);
    _TMP12 = texture2D(_decal, _c0105);
    _TMP13 = dot(_TMP12.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0109 = _tex0075 + -vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y));
    _TMP14 = texture2D(_decal, _c0109);
    _TMP15 = dot(_TMP14.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0113 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 1.00000000E+00, -3.00000000E+00);
    _TMP16 = texture2D(_decal, _c0113);
    _TMP17 = dot(_TMP16.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0117 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 5.00000000E+00, 1.00000000E+00);
    _TMP18 = texture2D(_decal, _c0117);
    _TMP19 = dot(_TMP18.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0121 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y));
    _TMP20 = texture2D(_decal, _c0121);
    _TMP21 = dot(_TMP20.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0125 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 5.00000000E+00, -3.00000000E+00);
    _TMP22 = texture2D(_decal, _c0125);
    _TMP23 = dot(_TMP22.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0129 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -1.00000000E+00, 1.00000000E+00);
    _TMP24 = texture2D(_decal, _c0129);
    _TMP25 = dot(_TMP24.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0133 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 3.00000000E+00, 5.00000000E+00);
    _TMP26 = texture2D(_decal, _c0133);
    _TMP27 = dot(_TMP26.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0137 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -1.00000000E+00, 5.00000000E+00);
    _TMP28 = texture2D(_decal, _c0137);
    _TMP29 = dot(_TMP28.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0141 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 3.00000000E+00, 1.00000000E+00);
    _TMP30 = texture2D(_decal, _c0141);
    _TMP31 = dot(_TMP30.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0145 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -3.00000000E+00, -5.00000000E+00);
    _TMP32 = texture2D(_decal, _c0145);
    _TMP33 = dot(_TMP32.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0149 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 1.00000000E+00, -1.00000000E+00);
    _TMP34 = texture2D(_decal, _c0149);
    _TMP35 = dot(_TMP34.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0153 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -3.00000000E+00, -1.00000000E+00);
    _TMP36 = texture2D(_decal, _c0153);
    _TMP37 = dot(_TMP36.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _c0157 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 1.00000000E+00, -5.00000000E+00);
    _TMP38 = texture2D(_decal, _c0157);
    _TMP39 = dot(_TMP38.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _TMP660075[0] = vec2(_TMP9 + _TMP11, _TMP13 + _TMP15);
    _TMP660075[1] = vec2(_TMP17 + _TMP19, _TMP21 + _TMP23);
    _TMP660075[2] = vec2(_TMP25 + _TMP27, _TMP29 + _TMP31);
    _TMP660075[3] = vec2(_TMP33 + _TMP35, _TMP37 + _TMP39);
    _C0163[0] = _TMP660075[0].x*_TMP660075[0] + _TMP660075[1].x*_TMP660075[1] + _TMP660075[2].x*_TMP660075[2] + _TMP660075[3].x*_TMP660075[3];
    _C0165[1] = _TMP660075[0].y*_TMP660075[0] + _TMP660075[1].y*_TMP660075[1] + _TMP660075[2].y*_TMP660075[2] + _TMP660075[3].y*_TMP660075[3];
    _TMP650075[0] = _TMP650075[0] + _C0163[0];
    _TMP650075[1] = _TMP650075[1] + _C0165[1];
    _r0167 = _y10075.x*_TMP660075[0];
    _r0167 = _r0167 + _y10075.y*_TMP660075[1];
    _r0167 = _r0167 + _y10075.z*_TMP660075[2];
    _r0167 = _r0167 + _y10075.w*_TMP660075[3];
    _r0075 = _r0075 + _r0167;
    _TMP640075[0] = _TMP650075[0]/2.40000000E+01;
    _TMP640075[1] = _TMP650075[1]/2.40000000E+01;
    _r0075 = _r0075/2.40000000E+01;
    _TMP50 = _r0075.x*_TMP640075[1].y - _r0075.y*_TMP640075[1].x;
    _TMP51 = _TMP640075[0].x*_r0075.y - _TMP640075[0].y*_r0075.x;
    _TMP52 = _TMP640075[0].x*_TMP640075[1].y - _TMP640075[0].y*_TMP640075[1].x;
    _a0075 = vec2(_TMP50, _TMP51)/_TMP52;
    _x0177 = _a0075.x - _a0075.y;
    _TMP53 = min(1.00000000E+00, _x0177);
    _TMP176 = max(-1.00000000E+00, _TMP53);
    _a0075 = 2.50000000E-01 + vec2( 5.00000000E-01, -5.00000000E-01)*_TMP176;
    _c0183 = _tex0075 + -vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y));
    _TMP45 = texture2D(_decal, _c0183);
    _c0185 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y));
    _TMP46 = texture2D(_decal, _c0185);
    _c0187 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( -1.00000000E+00, 1.00000000E+00);
    _TMP47 = texture2D(_decal, _c0187);
    _c0189 = _tex0075 + vec2(1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.x), 1.00000000E+00/(2.00000000E+00*_IN1._texture_size1.y))*vec2( 1.00000000E+00, -1.00000000E+00);
    _TMP48 = texture2D(_decal, _c0189);
    _TMP600075[0] = _TMP45.xyz + _TMP46.xyz;
    _TMP600075[1] = _TMP47.xyz + _TMP48.xyz;
    _C0191[0] = _a0075.x*_TMP600075[0] + _a0075.y*_TMP600075[1];
    _ret_0 = vec4(_C0191[0].x, _C0191[0].y, _C0191[0].z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
