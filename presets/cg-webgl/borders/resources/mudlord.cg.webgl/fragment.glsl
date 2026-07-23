// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/borders/resources -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: borders/resources/mudlord.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic aspect_x
//semantic aspect_y
//semantic integer_scale
//semantic overscale
//semantic scanline_toggle
//semantic THICKNESS
//semantic DARKNESS
//semantic interp_toggle
//semantic PARAM1
//semantic PARAM2
//semantic PARAM3
//semantic PARAM4
//semantic PARAM5
//semantic PARAM6
//semantic R
//semantic G
//semantic B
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
//var float scanline_toggle :  : _scanline_toggle : -1 : 1
//var float THICKNESS :  : _THICKNESS : -1 : 1
//var float DARKNESS :  : _DARKNESS : -1 : 1
//var float interp_toggle :  : _interp_toggle : -1 : 1
//var float PARAM1 :  : _PARAM1 : -1 : 1
//var float PARAM2 :  : _PARAM2 : -1 : 1
//var float PARAM3 :  : _PARAM3 : -1 : 1
//var float PARAM4 :  : _PARAM4 : -1 : 1
//var float PARAM5 :  : _PARAM5 : -1 : 1
//var float PARAM6 :  : _PARAM6 : -1 : 1
//var float R :  : _R : -1 : 1
//var float G :  : _G : -1 : 1
//var float B :  : _B : -1 : 1
//var float OS_MASK_TOP :  : _OS_MASK_TOP : -1 : 1
//var float OS_MASK_BOTTOM :  : _OS_MASK_BOTTOM : -1 : 1
//var float OS_MASK_LEFT :  : _OS_MASK_LEFT : -1 : 1
//var float OS_MASK_RIGHT :  : _OS_MASK_RIGHT : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD : TEXCOORD : 0 : 1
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

vec4 _TMP9;
vec2 _TMP0;
float _TMP8;
float _TMP10;
float _TMP7;
float _TMP6;
float _TMP5;
float _TMP4;
float _TMP3;
float _TMP2;
float _TMP1;
uniform input _IN1;
vec4 _TMP37;
vec4 _effect0038;
vec4 _frame0038;
vec2 _uv0040;
vec2 _p0040;
vec2 _i0040;
float _c0040;
float _t0040;
vec4 _color0040;
vec3 _TMP360040;
float _a0042;
float _a0044;
float _a0046;
float _a0048;
float _a0050;
float _a0052;
vec2 _a0054;
vec2 _p0060;
vec2 _i0060;
vec2 _f0060;
float _scale_factor0066;
float _brightness0066;
float _TMP67;
float _x0068;
float _x0072;
uniform float _scanline_toggle;
uniform float _THICKNESS;
uniform float _DARKNESS;
uniform float _interp_toggle;
uniform float _PARAM1;
uniform float _PARAM2;
uniform float _PARAM3;
uniform float _PARAM4;
uniform float _PARAM5;
uniform float _PARAM6;
uniform float _R;
uniform float _G;
uniform float _B;
uniform float _OS_MASK_TOP;
uniform float _OS_MASK_BOTTOM;
uniform float _OS_MASK_LEFT;
uniform float _OS_MASK_RIGHT;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _uv0040 = gl_TexCoord[1].xy*(_IN1._texture_size4/_IN1._video_size2)*vec2(_IN1._output_size2.x/_IN1._output_size2.y, 1.00000000E+00);
    _p0040 = _uv0040*_PARAM1 - vec2(_PARAM2, _PARAM2);
    _t0040 = 9.99999978E-03*_PARAM3*_IN1._frame_count2*-2.00000000E+00;
    _a0042 = _t0040 - _p0040.x;
    _TMP1 = cos(_a0042);
    _a0044 = _t0040 + _p0040.y;
    _TMP2 = sin(_a0044);
    _a0046 = _t0040 - _p0040.y;
    _TMP3 = sin(_a0046);
    _a0048 = _t0040 + _p0040.x;
    _TMP4 = cos(_a0048);
    _i0040 = _p0040 + vec2(_TMP1 + _TMP2, _TMP3 + _TMP4);
    _a0050 = _i0040.x + _t0040;
    _TMP5 = sin(_a0050);
    _a0052 = _i0040.y + _t0040;
    _TMP6 = cos(_a0052);
    _a0054 = vec2(_p0040.x/(_TMP5/_PARAM6), _p0040.y/(_TMP6/_PARAM6));
    _TMP7 = length(_a0054);
    _c0040 = 1.00000000E+00 + 1.20000005E+00/_TMP7;
    _c0040 = _c0040/_PARAM5;
    _TMP10 = inversesqrt(_c0040);
    _TMP8 = 1.00000000E+00/_TMP10;
    _c0040 = _PARAM4 - _TMP8;
    _color0040 = vec4(_R, _G, _B, 1.00000000E+00);
    _TMP360040 = vec3(_c0040*_c0040*_c0040*_c0040, _c0040*_c0040*_c0040*_c0040, _c0040*_c0040*_c0040*_c0040);
    _effect0038 = vec4(_TMP360040.x, _TMP360040.y, _TMP360040.z, 9.99900000E+03) + _color0040;
    if (_interp_toggle < 5.00000000E-01) { // if begin
        _TMP0 = gl_TexCoord[0].xy;
    } else {
        _p0060 = gl_TexCoord[0].xy*_IN1._texture_size4.xy + vec2( 5.00000000E-01, 5.00000000E-01);
        _i0060 = floor(_p0060);
        _f0060 = _p0060 - _i0060;
        _f0060 = _f0060*_f0060*_f0060*_f0060*(_f0060*(_f0060*(-2.00000000E+01*_f0060 + vec2( 7.00000000E+01, 7.00000000E+01)) - vec2( 8.40000000E+01, 8.40000000E+01)) + vec2( 3.50000000E+01, 3.50000000E+01));
        _p0060 = _i0060 + _f0060;
        _p0060 = (_p0060 - vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size4;
        _TMP0 = _p0060;
    } // end if
    _frame0038 = texture2D(_decal, _TMP0);
    _x0068 = gl_TexCoord[0].y*_IN1._texture_size4.y;
    _TMP67 = fract(_x0068);
    _x0072 = _IN1._output_size2.y/_IN1._video_size2.y + 4.99900013E-01;
    _scale_factor0066 = floor(_x0072);
    _brightness0066 = 1.00000000E+00 - _DARKNESS;
    if (_scanline_toggle > 5.00000000E-01 && _TMP67 < (1.00000000E+00/_scale_factor0066)*_THICKNESS) { // if begin
        _TMP9 = _frame0038*vec4(_brightness0066, _brightness0066, _brightness0066, _brightness0066);
    } else {
        _TMP9 = _frame0038;
    } // end if
    if ((gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).x < 1.00000000E+00 - _OS_MASK_RIGHT && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).x > _OS_MASK_LEFT && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).y < 1.00000000E+00 - _OS_MASK_BOTTOM && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).y > _OS_MASK_TOP) { // if begin
        _TMP37 = _TMP9;
    } else {
        _TMP37 = _effect0038;
    } // end if
    gl_FragColor = _TMP37;
    return;
} // main end
