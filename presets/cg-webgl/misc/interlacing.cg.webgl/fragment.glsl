// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/misc -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: misc/interlacing.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic percent
//semantic force_240p
//semantic top_field_first
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  : _IN1._frame_count1 : 1 : 1
//var float IN.frame_direction :  :  : 1 : 0
//var float percent :  : _percent : -1 : 1
//var float force_240p :  : _force_240p : -1 : 1
//var float top_field_first :  : _top_field_first : -1 : 1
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

float _TMP4;
float _TMP3;
float _TMP2;
float _TMP1;
uniform input _IN1;
vec4 _TMP12;
vec4 _res0013;
float _y0013;
float _c0017;
float _a0019;
uniform float _percent;
uniform float _force_240p;
uniform float _top_field_first;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _res0013 = texture2D(_decal, gl_TexCoord[0].xy);
    if (_IN1._video_size1.y > 4.00000000E+02) { // if begin
        _y0013 = _IN1._texture_size1.y*gl_TexCoord[0].y + _IN1._frame_count1*float(!bool(_force_240p)) + _top_field_first;
    } else {
        _y0013 = 2.00000095E+00*_IN1._texture_size1.y*gl_TexCoord[0].y + _top_field_first;
    } // end if
    _a0019 = _y0013/2.00000000E+00;
    _TMP1 = abs(_a0019);
    _TMP2 = fract(_TMP1);
    _TMP3 = abs(2.00000000E+00);
    _c0017 = _TMP2*_TMP3;
    if (_y0013 < 0.00000000E+00) { // if begin
        _TMP4 = -_c0017;
    } else {
        _TMP4 = _c0017;
    } // end if
    if (_TMP4 > 9.99989986E-01) { // if begin
        _TMP12 = _res0013;
    } else {
        _TMP12 = vec4(_percent, _percent, _percent, _percent)*_res0013;
    } // end if
    gl_FragColor = _TMP12;
    return;
} // main end
