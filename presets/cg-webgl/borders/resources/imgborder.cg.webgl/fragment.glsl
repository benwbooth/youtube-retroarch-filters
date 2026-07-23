// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/borders/resources -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: borders/resources/imgborder.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic aspect_x
//semantic aspect_y
//semantic ZOOM
//semantic integer_scale
//semantic overscale
//semantic scanline_toggle
//semantic THICKNESS
//semantic DARKNESS
//semantic interp_toggle
//semantic on_top
//semantic decal : TEXUNIT0
//semantic bg : TEXUNIT1
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size2 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size3 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size2 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float scanline_toggle :  : _scanline_toggle : -1 : 1
//var float THICKNESS :  : _THICKNESS : -1 : 1
//var float DARKNESS :  : _DARKNESS : -1 : 1
//var float interp_toggle :  : _interp_toggle : -1 : 1
//var float on_top :  : _on_top : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var sampler2D bg : TEXUNIT1 : _bg 1 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VOUT.tex_border : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size2;
    vec2 _texture_size3;
    vec2 _output_size2;
    float _frame_count1;
    float _frame_direction;
};

struct orig {
    vec2 _video_size3;
    vec2 _texture_size4;
    vec2 _output_size3;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size4;
    vec2 _texture_size5;
    vec2 _output_size4;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord;
    vec2 _tex_border1;
};

vec4 _TMP1;
vec2 _TMP0;
uniform input _IN1;
vec4 _TMP17;
vec4 _background0018;
vec4 _frame0018;
vec2 _p0022;
vec2 _i0022;
vec2 _f0022;
float _lines0028;
float _scale_factor0028;
float _lightness0028;
float _x0030;
float _x0032;
vec4 _TMP33;
uniform float _scanline_toggle;
uniform float _THICKNESS;
uniform float _DARKNESS;
uniform float _interp_toggle;
uniform float _on_top;
uniform sampler2D _decal;
uniform sampler2D _bg;

 // main procedure, the original name was main_fragment
void main()
{


    _background0018 = texture2D(_bg, gl_TexCoord[1].xy);
    if (_interp_toggle < 5.00000000E-01) { // if begin
        _TMP0 = gl_TexCoord[0].xy;
    } else {
        _p0022 = gl_TexCoord[0].xy*_IN1._texture_size3.xy + vec2( 5.00000000E-01, 5.00000000E-01);
        _i0022 = floor(_p0022);
        _f0022 = _p0022 - _i0022;
        _f0022 = _f0022*_f0022*_f0022*_f0022*(_f0022*(_f0022*(-2.00000000E+01*_f0022 + vec2( 7.00000000E+01, 7.00000000E+01)) - vec2( 8.40000000E+01, 8.40000000E+01)) + vec2( 3.50000000E+01, 3.50000000E+01));
        _p0022 = _i0022 + _f0022;
        _p0022 = (_p0022 - vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size3;
        _TMP0 = _p0022;
    } // end if
    _frame0018 = texture2D(_decal, _TMP0);
    _x0030 = gl_TexCoord[0].y*_IN1._texture_size3.y;
    _lines0028 = fract(_x0030);
    _x0032 = _IN1._output_size2.y/_IN1._video_size2.y + 4.99900013E-01;
    _scale_factor0028 = floor(_x0032);
    _lightness0028 = 1.00000000E+00 - _DARKNESS;
    if (_scanline_toggle > 5.00000000E-01 && _lines0028 < (1.00000000E+00/_scale_factor0028)*_THICKNESS) { // if begin
        _TMP1 = _frame0018*vec4(_lightness0028, _lightness0028, _lightness0028, _lightness0028);
    } else {
        _TMP1 = _frame0018;
    } // end if
    if ((gl_TexCoord[0].xy*(_IN1._texture_size3.xy/_IN1._video_size2.xy)).x < 1.00000000E+00 && (gl_TexCoord[0].xy*(_IN1._texture_size3.xy/_IN1._video_size2.xy)).x > 0.00000000E+00 && (gl_TexCoord[0].xy*(_IN1._texture_size3.xy/_IN1._video_size2.xy)).y < 1.00000000E+00 && (gl_TexCoord[0].xy*(_IN1._texture_size3.xy/_IN1._video_size2.xy)).y > 0.00000000E+00 && _on_top < 5.00000000E-01) { // if begin
        _TMP17 = _TMP1;
    } else {
        _TMP33 = _TMP1 + _background0018.w*(_background0018 - _TMP1);
        _TMP17 = _TMP33;
    } // end if
    gl_FragColor = _TMP17;
    return;
} // main end
