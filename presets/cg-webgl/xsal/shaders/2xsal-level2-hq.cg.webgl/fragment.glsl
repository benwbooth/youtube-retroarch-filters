// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xsal/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xsal/shaders/2xsal-level2-hq.cg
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
float _TMP58;
vec3 _TMP57;
float _TMP56;
vec3 _TMP55;
float _TMP54;
vec3 _TMP53;
float _TMP52;
float _TMP50;
vec3 _TMP51;
vec3 _TMP49;
float _TMP48;
float _TMP46;
vec3 _TMP47;
vec3 _TMP45;
float _TMP44;
vec3 _TMP43;
float _TMP42;
vec3 _TMP41;
float _TMP40;
vec3 _TMP39;
float _TMP38;
vec3 _TMP37;
float _TMP36;
vec3 _TMP35;
float _TMP34;
vec3 _TMP33;
float _TMP32;
vec3 _TMP31;
float _TMP30;
vec3 _TMP29;
float _TMP28;
vec3 _TMP27;
float _TMP26;
vec3 _TMP25;
float _TMP24;
vec3 _TMP23;
float _TMP22;
vec3 _TMP21;
float _TMP20;
vec3 _TMP19;
float _TMP18;
vec3 _TMP17;
vec4 _TMP16;
vec4 _TMP15;
vec4 _TMP14;
vec4 _TMP13;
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
uniform input _IN1;
float _dx0065;
float _dy0065;
vec4 _yx0065;
vec4 _xh0065;
vec4 _yv0065;
vec4 _ox0065;
vec3 _c110065;
float _m10065;
float _m20065;
float _h10065;
float _h20065;
float _h30065;
float _h40065;
float _v10065;
float _v20065;
float _v30065;
float _v40065;
vec3 _t10065;
vec3 _t20065;
vec3 _t30065;
float _k000065;
float _k200065;
float _k220065;
float _k020065;
float _kr10065;
float _kr20065;
float _w10065;
float _w20065;
float _w30065;
float _w40065;
float _k10065;
float _k20065;
float _k30065;
vec3 _TMP630065;
vec2 _c0069;
vec2 _c0071;
vec2 _c0073;
vec2 _c0075;
vec2 _c0077;
vec2 _c0079;
vec2 _c0081;
vec2 _c0083;
vec2 _c0085;
vec2 _c0087;
vec2 _c0089;
vec2 _c0091;
vec2 _c0093;
vec2 _c0095;
vec2 _c0097;
vec2 _c0099;
vec3 _a0101;
vec3 _a0105;
vec3 _a0109;
vec3 _a0113;
vec3 _a0117;
vec3 _a0121;
vec3 _a0125;
vec3 _a0129;
vec3 _a0133;
vec3 _a0137;
vec3 _a0141;
vec3 _a0145;
vec3 _a0149;
vec3 _a0153;
vec3 _a0157;
vec3 _a0161;
vec3 _a0167;
vec3 _a0171;
vec3 _a0177;
vec3 _a0181;
vec3 _a0185;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _dx0065 = 2.50000000E-01/_IN1._texture_size1.x;
    _dy0065 = 2.50000000E-01/_IN1._texture_size1.y;
    _yx0065 = vec4(_dx0065, _dy0065, -_dx0065, -_dy0065);
    _xh0065 = vec4(3.00000000E+00*_dx0065, _dy0065, -3.00000000E+00*_dx0065, -_dy0065);
    _yv0065 = vec4(_dx0065, 3.00000000E+00*_dy0065, -_dx0065, -3.00000000E+00*_dy0065);
    _ox0065 = 2.00000000E+00*_yx0065;
    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _c0069 = gl_TexCoord[0].xy + _yx0065.zw;
    _TMP1 = texture2D(_decal, _c0069);
    _c0071 = gl_TexCoord[0].xy + _yx0065.xw;
    _TMP2 = texture2D(_decal, _c0071);
    _c0073 = gl_TexCoord[0].xy + _yx0065.xy;
    _TMP3 = texture2D(_decal, _c0073);
    _c0075 = gl_TexCoord[0].xy + _yx0065.zy;
    _TMP4 = texture2D(_decal, _c0075);
    _c0077 = gl_TexCoord[0].xy + _xh0065.zw;
    _TMP5 = texture2D(_decal, _c0077);
    _c0079 = gl_TexCoord[0].xy + _xh0065.xw;
    _TMP6 = texture2D(_decal, _c0079);
    _c0081 = gl_TexCoord[0].xy + _xh0065.xy;
    _TMP7 = texture2D(_decal, _c0081);
    _c0083 = gl_TexCoord[0].xy + _xh0065.zy;
    _TMP8 = texture2D(_decal, _c0083);
    _c0085 = gl_TexCoord[0].xy + _yv0065.zw;
    _TMP9 = texture2D(_decal, _c0085);
    _c0087 = gl_TexCoord[0].xy + _yv0065.xw;
    _TMP10 = texture2D(_decal, _c0087);
    _c0089 = gl_TexCoord[0].xy + _yv0065.xy;
    _TMP11 = texture2D(_decal, _c0089);
    _c0091 = gl_TexCoord[0].xy + _yv0065.zy;
    _TMP12 = texture2D(_decal, _c0091);
    _c0093 = gl_TexCoord[0].xy + _ox0065.zw;
    _TMP13 = texture2D(_decal, _c0093);
    _c0095 = gl_TexCoord[0].xy + _ox0065.xw;
    _TMP14 = texture2D(_decal, _c0095);
    _c0097 = gl_TexCoord[0].xy + _ox0065.xy;
    _TMP15 = texture2D(_decal, _c0097);
    _c0099 = gl_TexCoord[0].xy + _ox0065.zy;
    _TMP16 = texture2D(_decal, _c0099);
    _a0101 = _TMP1.xyz - _TMP3.xyz;
    _TMP17 = abs(_a0101);
    _TMP18 = dot(_TMP17, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10065 = 1.00000000E+00/(_TMP18 + 9.99999975E-06);
    _a0105 = _TMP4.xyz - _TMP2.xyz;
    _TMP19 = abs(_a0105);
    _TMP20 = dot(_TMP19, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20065 = 1.00000000E+00/(_TMP20 + 9.99999975E-06);
    _a0109 = _TMP1.xyz - _TMP7.xyz;
    _TMP21 = abs(_a0109);
    _TMP22 = dot(_TMP21, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _h10065 = 1.00000000E+00/(_TMP22 + 9.99999975E-06);
    _a0113 = _TMP4.xyz - _TMP6.xyz;
    _TMP23 = abs(_a0113);
    _TMP24 = dot(_TMP23, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _h20065 = 1.00000000E+00/(_TMP24 + 9.99999975E-06);
    _a0117 = _TMP5.xyz - _TMP3.xyz;
    _TMP25 = abs(_a0117);
    _TMP26 = dot(_TMP25, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _h30065 = 1.00000000E+00/(_TMP26 + 9.99999975E-06);
    _a0121 = _TMP8.xyz - _TMP2.xyz;
    _TMP27 = abs(_a0121);
    _TMP28 = dot(_TMP27, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _h40065 = 1.00000000E+00/(_TMP28 + 9.99999975E-06);
    _a0125 = _TMP1.xyz - _TMP11.xyz;
    _TMP29 = abs(_a0125);
    _TMP30 = dot(_TMP29, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _v10065 = 1.00000000E+00/(_TMP30 + 9.99999975E-06);
    _a0129 = _TMP4.xyz - _TMP10.xyz;
    _TMP31 = abs(_a0129);
    _TMP32 = dot(_TMP31, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _v20065 = 1.00000000E+00/(_TMP32 + 9.99999975E-06);
    _a0133 = _TMP9.xyz - _TMP3.xyz;
    _TMP33 = abs(_a0133);
    _TMP34 = dot(_TMP33, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _v30065 = 1.00000000E+00/(_TMP34 + 9.99999975E-06);
    _a0137 = _TMP12.xyz - _TMP2.xyz;
    _TMP35 = abs(_a0137);
    _TMP36 = dot(_TMP35, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _v40065 = 1.00000000E+00/(_TMP36 + 9.99999975E-06);
    _t10065 = (5.00000000E-01*(_m10065*(_TMP1.xyz + _TMP3.xyz) + _m20065*(_TMP4.xyz + _TMP2.xyz)))/(_m10065 + _m20065);
    _t20065 = (5.00000000E-01*(_h10065*(_TMP1.xyz + _TMP7.xyz) + _h20065*(_TMP4.xyz + _TMP6.xyz) + _h30065*(_TMP5.xyz + _TMP3.xyz) + _h40065*(_TMP8.xyz + _TMP2.xyz)))/(_h10065 + _h20065 + _h30065 + _h40065);
    _t30065 = (5.00000000E-01*(_v10065*(_TMP1.xyz + _TMP11.xyz) + _v20065*(_TMP4.xyz + _TMP10.xyz) + _v30065*(_TMP9.xyz + _TMP3.xyz) + _v40065*(_TMP12.xyz + _TMP2.xyz)))/(_v10065 + _v20065 + _v30065 + _v40065);
    _a0141 = _TMP13.xyz - _TMP0.xyz;
    _TMP37 = abs(_a0141);
    _TMP38 = dot(_TMP37, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _k000065 = _TMP38 + 9.99999975E-06;
    _a0145 = _TMP14.xyz - _TMP0.xyz;
    _TMP39 = abs(_a0145);
    _TMP40 = dot(_TMP39, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _k200065 = _TMP40 + 9.99999975E-06;
    _a0149 = _TMP15.xyz - _TMP0.xyz;
    _TMP41 = abs(_a0149);
    _TMP42 = dot(_TMP41, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _k220065 = _TMP42 + 9.99999975E-06;
    _a0153 = _TMP16.xyz - _TMP0.xyz;
    _TMP43 = abs(_a0153);
    _TMP44 = dot(_TMP43, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _k020065 = _TMP44 + 9.99999975E-06;
    _a0157 = _TMP1.xyz - _TMP3.xyz;
    _TMP45 = abs(_a0157);
    _TMP46 = dot(_TMP45, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _a0161 = _TMP13.xyz - _TMP15.xyz;
    _TMP47 = abs(_a0161);
    _TMP48 = dot(_TMP47, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _kr10065 = min(_TMP46, _TMP48);
    _a0167 = _TMP4.xyz - _TMP2.xyz;
    _TMP49 = abs(_a0167);
    _TMP50 = dot(_TMP49, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _a0171 = _TMP14.xyz - _TMP16.xyz;
    _TMP51 = abs(_a0171);
    _TMP52 = dot(_TMP51, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _kr20065 = min(_TMP50, _TMP52);
    _w10065 = _kr20065;
    if (_k220065 < _k000065) { // if begin
        _w10065 = 0.00000000E+00;
    } // end if
    _w20065 = _kr10065;
    if (_k020065 < _k200065) { // if begin
        _w20065 = 0.00000000E+00;
    } // end if
    _w30065 = _kr20065;
    if (_k000065 < _k220065) { // if begin
        _w30065 = 0.00000000E+00;
    } // end if
    _w40065 = _kr10065;
    if (_k200065 < _k020065) { // if begin
        _w40065 = 0.00000000E+00;
    } // end if
    _c110065 = (_w10065*_TMP13.xyz + _w20065*_TMP14.xyz + _w30065*_TMP15.xyz + _w40065*_TMP16.xyz + 1.00000005E-03*_TMP0.xyz)/(_w10065 + _w20065 + _w30065 + _w40065 + 1.00000005E-03);
    _a0177 = _t10065 - _c110065;
    _TMP53 = abs(_a0177);
    _TMP54 = dot(_TMP53, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _k10065 = 1.00000000E+00/(_TMP54 + 9.99999975E-06);
    _a0181 = _t20065 - _c110065;
    _TMP55 = abs(_a0181);
    _TMP56 = dot(_TMP55, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _k20065 = 1.00000000E+00/(_TMP56 + 9.99999975E-06);
    _a0185 = _t30065 - _c110065;
    _TMP57 = abs(_a0185);
    _TMP58 = dot(_TMP57, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _k30065 = 1.00000000E+00/(_TMP58 + 9.99999975E-06);
    _TMP630065 = (_k10065*_t10065 + _k20065*_t20065 + _k30065*_t30065)/(_k10065 + _k20065 + _k30065);
    _ret_0 = vec4(_TMP630065.x, _TMP630065.y, _TMP630065.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
