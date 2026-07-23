// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/misc -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: misc/bob-and-ghost-deinterlace.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  : _IN1._frame_count1 : 1 : 1
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count1;
    float _frame_direction;
};

struct orig {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size3;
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

float _TMP9;
float _TMP8;
float _TMP7;
float _TMP6;
vec4 _TMP5;
float _TMP13;
float _TMP12;
float _TMP11;
float _TMP10;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform input _IN1;
vec4 _TMP18;
vec4 _res0019;
vec4 _color0019;
float _y0019;
vec2 _c0033;
vec2 _c0045;
vec2 _c0047;
vec4 _a0049;
float _c0059;
float _a0061;
vec4 _a0079;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP6 = pow(_TMP0.x, 2.20000005E+00);
    _TMP7 = pow(_TMP0.y, 2.20000005E+00);
    _TMP8 = pow(_TMP0.z, 2.20000005E+00);
    _TMP9 = pow(_TMP0.w, 2.20000005E+00);
    _res0019 = vec4(_TMP6, _TMP7, _TMP8, _TMP9);
    if (_IN1._video_size1.y > 4.00000000E+02) { // if begin
        _y0019 = _IN1._texture_size1.y*gl_TexCoord[0].y + _IN1._frame_count1;
        _c0033 = gl_TexCoord[0].xy + vec2(0.00000000E+00, (1.00000000E+00/_IN1._texture_size1).y);
        _TMP1 = texture2D(_decal, _c0033);
        _TMP6 = pow(_TMP1.x, 2.20000005E+00);
        _TMP7 = pow(_TMP1.y, 2.20000005E+00);
        _TMP8 = pow(_TMP1.z, 2.20000005E+00);
        _TMP9 = pow(_TMP1.w, 2.20000005E+00);
        _res0019 = vec4(_TMP6, _TMP7, _TMP8, _TMP9);
        _c0045 = gl_TexCoord[0].xy - vec2(0.00000000E+00, 5.00000000E-01*(1.00000000E+00/_IN1._texture_size1).y);
        _TMP2 = texture2D(_decal, _c0045);
        _c0047 = gl_TexCoord[0].xy + vec2(0.00000000E+00, 5.00000000E-01*(1.00000000E+00/_IN1._texture_size1).y);
        _TMP3 = texture2D(_decal, _c0047);
        _a0049 = (_TMP2 + _TMP3)/2.00000000E+00;
        _TMP6 = pow(_a0049.x, 2.20000005E+00);
        _TMP7 = pow(_a0049.y, 2.20000005E+00);
        _TMP8 = pow(_a0049.z, 2.20000005E+00);
        _TMP9 = pow(_a0049.w, 2.20000005E+00);
        _color0019 = vec4(_TMP6, _TMP7, _TMP8, _TMP9);
    } else {
        _y0019 = 2.00000095E+00*_IN1._texture_size1.y*gl_TexCoord[0].y;
        _color0019 = _res0019;
    } // end if
    _a0061 = _y0019/2.00000000E+00;
    _TMP10 = abs(_a0061);
    _TMP11 = fract(_TMP10);
    _TMP12 = abs(2.00000000E+00);
    _c0059 = _TMP11*_TMP12;
    if (_y0019 < 0.00000000E+00) { // if begin
        _TMP13 = -_c0059;
    } else {
        _TMP13 = _c0059;
    } // end if
    if (_TMP13 > 9.99989986E-01) { // if begin
    } else {
        _TMP5 = texture2D(_decal, gl_TexCoord[0].xy);
        _TMP6 = pow(_TMP5.x, 2.20000005E+00);
        _TMP7 = pow(_TMP5.y, 2.20000005E+00);
        _TMP8 = pow(_TMP5.z, 2.20000005E+00);
        _TMP9 = pow(_TMP5.w, 2.20000005E+00);
        _res0019 = vec4(_TMP6, _TMP7, _TMP8, _TMP9);
    } // end if
    _a0079 = (_res0019 + _color0019)/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP6 = pow(_a0079.x, 4.54545438E-01);
    _TMP7 = pow(_a0079.y, 4.54545438E-01);
    _TMP8 = pow(_a0079.z, 4.54545438E-01);
    _TMP9 = pow(_a0079.w, 4.54545438E-01);
    _TMP18 = vec4(_TMP6, _TMP7, _TMP8, _TMP9);
    gl_FragColor = _TMP18;
    return;
} // main end
