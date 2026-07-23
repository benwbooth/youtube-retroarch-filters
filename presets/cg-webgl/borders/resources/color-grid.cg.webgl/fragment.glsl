// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/borders/resources -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: borders/resources/color-grid.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic aspect_x
//semantic aspect_y
//semantic ZOOM
//semantic SPEED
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
//var float2 IN.video_size :  : _IN1._video_size2 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size4 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size2 : 1 : 1
//var float IN.frame_count :  : _IN1._frame_count2 : 1 : 1
//var float IN.frame_direction :  :  : 1 : 0
//var float ZOOM :  : _ZOOM : -1 : 1
//var float SPEED :  : _SPEED : -1 : 1
//var float scanline_toggle :  : _scanline_toggle : -1 : 1
//var float THICKNESS :  : _THICKNESS : -1 : 1
//var float DARKNESS :  : _DARKNESS : -1 : 1
//var float interp_toggle :  : _interp_toggle : -1 : 1
//var float OS_MASK_TOP :  : _OS_MASK_TOP : -1 : 1
//var float OS_MASK_BOTTOM :  : _OS_MASK_BOTTOM : -1 : 1
//var float OS_MASK_LEFT :  : _OS_MASK_LEFT : -1 : 1
//var float OS_MASK_RIGHT :  : _OS_MASK_RIGHT : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VOUT.tex_border : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size2;
    vec2 _texture_size4;
    vec2 _output_size2;
    float _frame_count2;
    float _frame_direction;
};

struct orig {
    vec2 _video_size3;
    vec2 _texture_size5;
    vec2 _output_size3;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size4;
    vec2 _texture_size6;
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

vec4 _TMP7;
vec2 _TMP0;
vec2 _TMP6;
vec2 _TMP13;
float _TMP12;
float _TMP11;
vec3 _TMP5;
float _TMP10;
float _TMP9;
float _TMP8;
float _TMP4;
float _TMP3;
float _TMP2;
vec2 _TMP1;
uniform input _IN1;
vec4 _TMP33;
vec4 _effect0034;
vec4 _frame0034;
vec2 _px0036;
vec2 _uv0036;
float _id0036;
vec3 _co0036;
vec2 _pa0036;
vec3 _TMP320036;
vec2 _x0038;
float _a0044;
vec3 _x0046;
vec2 _x0054;
vec2 _x0060;
vec2 _x0062;
vec2 _TMP63;
vec2 _p0070;
vec2 _i0070;
vec2 _f0070;
float _lines0076;
float _scale_factor0076;
float _lightness0076;
float _x0078;
float _x0080;
uniform float _ZOOM;
uniform float _SPEED;
uniform float _scanline_toggle;
uniform float _THICKNESS;
uniform float _DARKNESS;
uniform float _interp_toggle;
uniform float _OS_MASK_TOP;
uniform float _OS_MASK_BOTTOM;
uniform float _OS_MASK_LEFT;
uniform float _OS_MASK_RIGHT;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _uv0036 = gl_TexCoord[1].xy*(_IN1._texture_size4/_IN1._video_size2)*vec2(_IN1._output_size2.x/_IN1._output_size2.y, 1.00000000E+00);
    _px0036 = (1.00000000E+03*(-_IN1._texture_size4.xy + (2.00000000E+00*_ZOOM)*_uv0036))/_IN1._texture_size4.y;
    _x0038 = _px0036 + 5.00000000E-01;
    _TMP1 = floor(_x0038);
    _TMP2 = dot(_TMP1, vec2( 1.13099998E+02, 1.78099995E+01));
    _TMP3 = sin(_TMP2);
    _a0044 = _IN1._frame_count2*9.99999978E-03*_SPEED + _TMP3*4.37585469E+04;
    _TMP4 = cos(_a0044);
    _id0036 = 5.00000000E-01 + 5.00000000E-01*_TMP4;
    _x0046 = (_IN1._frame_count2*9.99999978E-03 + 3.50000000E+00*_id0036) + vec3( 0.00000000E+00, 1.57000005E+00, 3.14000010E+00);
    _TMP8 = cos(_x0046.x);
    _TMP9 = cos(_x0046.y);
    _TMP10 = cos(_x0046.z);
    _TMP5 = vec3(_TMP8, _TMP9, _TMP10);
    _co0036 = 5.00000000E-01 + 5.00000000E-01*_TMP5;
    _x0054 = 6.28310013E+00*_px0036;
    _TMP11 = cos(_x0054.x);
    _TMP12 = cos(_x0054.y);
    _TMP6 = vec2(_TMP11, _TMP12);
    _x0060 = _id0036*(5.00000000E-01 + 5.00000000E-01*_TMP6);
    _x0062 = _x0060/vec2( 2.00000003E-01, 2.00000003E-01);
    _TMP13 = min(vec2( 1.00000000E+00, 1.00000000E+00), _x0062);
    _TMP63 = max(vec2( 0.00000000E+00, 0.00000000E+00), _TMP13);
    _pa0036 = _TMP63*_TMP63*(vec2( 3.00000000E+00, 3.00000000E+00) - 2.00000000E+00*_TMP63);
    _TMP320036 = _co0036*_pa0036.x*_pa0036.y;
    _effect0034 = vec4(_TMP320036.x, _TMP320036.y, _TMP320036.z, 1.00000000E+00);
    if (_interp_toggle < 5.00000000E-01) { // if begin
        _TMP0 = gl_TexCoord[0].xy;
    } else {
        _p0070 = gl_TexCoord[0].xy*_IN1._texture_size4.xy + vec2( 5.00000000E-01, 5.00000000E-01);
        _i0070 = floor(_p0070);
        _f0070 = _p0070 - _i0070;
        _f0070 = _f0070*_f0070*_f0070*_f0070*(_f0070*(_f0070*(-2.00000000E+01*_f0070 + vec2( 7.00000000E+01, 7.00000000E+01)) - vec2( 8.40000000E+01, 8.40000000E+01)) + vec2( 3.50000000E+01, 3.50000000E+01));
        _p0070 = _i0070 + _f0070;
        _p0070 = (_p0070 - vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size4;
        _TMP0 = _p0070;
    } // end if
    _frame0034 = texture2D(_decal, _TMP0);
    _x0078 = gl_TexCoord[0].y*_IN1._texture_size4.y;
    _lines0076 = fract(_x0078);
    _x0080 = _IN1._output_size2.y/_IN1._video_size2.y + 4.99900013E-01;
    _scale_factor0076 = floor(_x0080);
    _lightness0076 = 1.00000000E+00 - _DARKNESS;
    if (_scanline_toggle > 5.00000000E-01 && _lines0076 < (1.00000000E+00/_scale_factor0076)*_THICKNESS) { // if begin
        _TMP7 = _frame0034*vec4(_lightness0076, _lightness0076, _lightness0076, _lightness0076);
    } else {
        _TMP7 = _frame0034;
    } // end if
    if ((gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).x < 1.00000000E+00 - _OS_MASK_RIGHT && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).x > _OS_MASK_LEFT && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).y < 1.00000000E+00 - _OS_MASK_BOTTOM && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).y > _OS_MASK_TOP) { // if begin
        _TMP33 = _TMP7;
    } else {
        _TMP33 = _effect0034;
    } // end if
    gl_FragColor = _TMP33;
    return;
} // main end
