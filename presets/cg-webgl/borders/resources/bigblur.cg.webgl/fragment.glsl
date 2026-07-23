// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/borders/resources -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: borders/resources/bigblur.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.PASSPREV3 : TEXUNIT1
//semantic main_fragment.IN
//semantic aspect_x
//semantic aspect_y
//semantic ZOOM
//semantic BRIGHTNESS
//semantic integer_scale
//semantic overscale
//semantic scanline_toggle
//semantic THICKNESS
//semantic DARKNESS
//semantic interp_toggle
//semantic OS_MASK_TOP
//semantic OS_MASK_BOTTOM
//semantic OS_MASK_LEFT
//semantic OS_MASK_RIGHT
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 PASSPREV3.video_size : $vin. :  : 0 : 0
//var float2 PASSPREV3.texture_size : $vin. :  : 0 : 0
//var float2 PASSPREV3.output_size : $vin. :  : 0 : 0
//var sampler2D PASSPREV3.texture :  : _PASSPREV3 1 : 0 : 1
//var float2 IN.video_size :  : _IN1._video_size3 : 2 : 1
//var float2 IN.texture_size :  : _IN1._texture_size4 : 2 : 1
//var float2 IN.output_size :  : _IN1._output_size3 : 2 : 1
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float BRIGHTNESS :  : _BRIGHTNESS : -1 : 1
//var float scanline_toggle :  : _scanline_toggle : -1 : 1
//var float THICKNESS :  : _THICKNESS : -1 : 1
//var float DARKNESS :  : _DARKNESS : -1 : 1
//var float interp_toggle :  : _interp_toggle : -1 : 1
//var float OS_MASK_TOP :  : _OS_MASK_TOP : -1 : 1
//var float OS_MASK_BOTTOM :  : _OS_MASK_BOTTOM : -1 : 1
//var float OS_MASK_LEFT :  : _OS_MASK_LEFT : -1 : 1
//var float OS_MASK_RIGHT :  : _OS_MASK_RIGHT : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 PASSPREV3.video_size : $vin. :  : 0 : 0
//var float2 PASSPREV3.texture_size : $vin. :  : 0 : 0
//var float2 PASSPREV3.output_size : $vin. :  : 0 : 0
//var sampler2D PASSPREV3.texture :  : _PASSPREV3 1 : 0 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD : TEXCOORD : 1 : 1
//var float2 VOUT.tex_border : $vin.TEXCOORD1 : TEXCOORD1 : 1 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size3;
    vec2 _texture_size4;
    vec2 _output_size3;
    float _frame_count1;
    float _frame_direction;
};

struct orig {
    vec2 _video_size4;
    vec2 _texture_size5;
    vec2 _output_size4;
    sampler2D _texture1;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size3;
    vec2 _output_size2;
    sampler2D _texture;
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
vec4 _TMP21;
vec4 _effect0022;
vec4 _frame0022;
vec2 _p0026;
vec2 _i0026;
vec2 _f0026;
float _scale_factor0032;
float _TMP33;
float _x0034;
float _x0038;
uniform float _BRIGHTNESS;
uniform float _scanline_toggle;
uniform float _THICKNESS;
uniform float _DARKNESS;
uniform float _interp_toggle;
uniform float _OS_MASK_TOP;
uniform float _OS_MASK_BOTTOM;
uniform float _OS_MASK_LEFT;
uniform float _OS_MASK_RIGHT;
uniform sampler2D _decal;
uniform sampler2D _PASSPREV3;

 // main procedure, the original name was main_fragment
void main()
{


    _effect0022 = texture2D(_decal, gl_TexCoord[1].xy);
    _effect0022 = _effect0022 + vec4(_BRIGHTNESS, _BRIGHTNESS, _BRIGHTNESS, _effect0022.w);
    if (_interp_toggle < 5.00000000E-01) { // if begin
        _TMP0 = gl_TexCoord[0].xy;
    } else {
        _p0026 = gl_TexCoord[0].xy*_IN1._texture_size4.xy + vec2( 5.00000000E-01, 5.00000000E-01);
        _i0026 = floor(_p0026);
        _f0026 = _p0026 - _i0026;
        _f0026 = _f0026*_f0026*_f0026*_f0026*(_f0026*(_f0026*(-2.00000000E+01*_f0026 + vec2( 7.00000000E+01, 7.00000000E+01)) - vec2( 8.40000000E+01, 8.40000000E+01)) + vec2( 3.50000000E+01, 3.50000000E+01));
        _p0026 = _i0026 + _f0026;
        _p0026 = (_p0026 - vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size4;
        _TMP0 = _p0026;
    } // end if
    _frame0022 = texture2D(_PASSPREV3, _TMP0);
    _x0034 = gl_TexCoord[0].y*_IN1._texture_size4.y;
    _TMP33 = fract(_x0034);
    _x0038 = _IN1._output_size3.y/_IN1._video_size3.y + 4.99900013E-01;
    _scale_factor0032 = floor(_x0038);
    if (_scanline_toggle > 5.00000000E-01 && _TMP33 < (1.00000000E+00/_scale_factor0032)*_THICKNESS) { // if begin
        _TMP1 = _frame0022*vec4(1.00000000E+00 - _DARKNESS, 1.00000000E+00 - _DARKNESS, 1.00000000E+00 - _DARKNESS, 1.00000000E+00 - _DARKNESS);
    } else {
        _TMP1 = _frame0022;
    } // end if
    if ((gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size3.xy)).x < 1.00000000E+00 - _OS_MASK_RIGHT && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size3.xy)).x > _OS_MASK_LEFT && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size3.xy)).y < 1.00000000E+00 - _OS_MASK_BOTTOM && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size3.xy)).y > _OS_MASK_TOP) { // if begin
        _TMP21 = _TMP1;
    } else {
        _TMP21 = _effect0022;
    } // end if
    gl_FragColor = _TMP21;
    return;
} // main end
