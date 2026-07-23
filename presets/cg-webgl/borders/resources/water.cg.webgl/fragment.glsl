// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/borders/resources -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: borders/resources/water.cg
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
//semantic OS_MASK_TOP
//semantic OS_MASK_BOTTOM
//semantic OS_MASK_LEFT
//semantic OS_MASK_RIGHT
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size2 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size3 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size2 : 1 : 1
//var float IN.frame_count :  : _IN1._frame_count2 : 1 : 1
//var float IN.frame_direction :  :  : 1 : 0
//var float scanline_toggle :  : _scanline_toggle : -1 : 1
//var float THICKNESS :  : _THICKNESS : -1 : 1
//var float DARKNESS :  : _DARKNESS : -1 : 1
//var float interp_toggle :  : _interp_toggle : -1 : 1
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
    vec2 _texture_size3;
    vec2 _output_size2;
    float _frame_count2;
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

float _TMP9;
float _TMP8;
float _TMP10;
vec4 _TMP1;
vec2 _TMP0;
uniform input _IN1;
vec4 _TMP35;
vec4 _frame0036;
vec4 _background0036;
vec2 _p0038;
vec2 _i0038;
vec2 _f0038;
float _scale_factor0044;
float _TMP45;
float _x0046;
float _x0050;
float _res0052;
vec2 _coord0052;
vec3 _TMP340052;
float _TMP53;
vec2 _diff0054;
float _dist0054;
float _TMP63;
vec2 _diff0064;
float _dist0064;
float _TMP73;
vec2 _diff0074;
float _dist0074;
float _TMP83;
vec2 _diff0084;
float _dist0084;
float _TMP93;
vec2 _diff0094;
float _dist0094;
float _TMP103;
vec2 _diff0104;
float _dist0104;
float _TMP113;
vec2 _diff0114;
float _dist0114;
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


    if (_interp_toggle < 5.00000000E-01) { // if begin
        _TMP0 = gl_TexCoord[0].xy;
    } else {
        _p0038 = gl_TexCoord[0].xy*_IN1._texture_size3.xy + vec2( 5.00000000E-01, 5.00000000E-01);
        _i0038 = floor(_p0038);
        _f0038 = _p0038 - _i0038;
        _f0038 = _f0038*_f0038*_f0038*_f0038*(_f0038*(_f0038*(-2.00000000E+01*_f0038 + vec2( 7.00000000E+01, 7.00000000E+01)) - vec2( 8.40000000E+01, 8.40000000E+01)) + vec2( 3.50000000E+01, 3.50000000E+01));
        _p0038 = _i0038 + _f0038;
        _p0038 = (_p0038 - vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size3;
        _TMP0 = vec2(_p0038.x, gl_TexCoord[0].y);
    } // end if
    _frame0036 = texture2D(_decal, _TMP0);
    _x0046 = gl_TexCoord[0].y*_IN1._texture_size3.y;
    _TMP45 = fract(_x0046);
    _x0050 = _IN1._output_size2.y/_IN1._video_size2.y + 4.99900013E-01;
    _scale_factor0044 = floor(_x0050);
    if (_scanline_toggle > 5.00000000E-01 && _TMP45 < (1.00000000E+00/_scale_factor0044)*_THICKNESS) { // if begin
        _TMP1 = _frame0036*vec4(1.00000000E+00 - _DARKNESS, 1.00000000E+00 - _DARKNESS, 1.00000000E+00 - _DARKNESS, 1.00000000E+00 - _DARKNESS);
    } else {
        _TMP1 = _frame0036;
    } // end if
    _coord0052 = gl_TexCoord[1].xy*(_IN1._texture_size3/_IN1._video_size2)*vec2(_IN1._output_size2.x/_IN1._output_size2.y, 1.00000000E+00);
    _diff0054 = _coord0052 - vec2( 6.00000024E-01, 6.99999988E-01);
    _TMP8 = dot(_diff0054, _diff0054);
    _TMP10 = inversesqrt(_TMP8);
    _TMP9 = 1.00000000E+00/_TMP10;
    _dist0054 = 3.00000000E+02*_TMP9;
    _dist0054 = _dist0054 - 1.50000006E-01*_IN1._frame_count2;
    _TMP53 = sin(_dist0054);
    _diff0064 = _coord0052 - vec2( 8.99999976E-01, 8.99999976E-01);
    _TMP8 = dot(_diff0064, _diff0064);
    _TMP10 = inversesqrt(_TMP8);
    _TMP9 = 1.00000000E+00/_TMP10;
    _dist0064 = 3.00000000E+02*_TMP9;
    _dist0064 = _dist0064 - 1.50000006E-01*_IN1._frame_count2;
    _TMP63 = sin(_dist0064);
    _res0052 = _TMP53 + _TMP63;
    _diff0074 = _coord0052 - vec2( -6.00000024E-01, 3.00000012E-01);
    _TMP8 = dot(_diff0074, _diff0074);
    _TMP10 = inversesqrt(_TMP8);
    _TMP9 = 1.00000000E+00/_TMP10;
    _dist0074 = 3.00000000E+02*_TMP9;
    _dist0074 = _dist0074 - 1.50000006E-01*_IN1._frame_count2;
    _TMP73 = sin(_dist0074);
    _res0052 = _res0052 + _TMP73;
    _diff0084 = _coord0052 - vec2( 1.00000001E-01, 4.00000006E-01);
    _TMP8 = dot(_diff0084, _diff0084);
    _TMP10 = inversesqrt(_TMP8);
    _TMP9 = 1.00000000E+00/_TMP10;
    _dist0084 = 3.00000000E+02*_TMP9;
    _dist0084 = _dist0084 - 1.50000006E-01*_IN1._frame_count2;
    _TMP83 = sin(_dist0084);
    _res0052 = _res0052 + _TMP83;
    _diff0094 = _coord0052 - vec2( 1.00000001E-01, 4.00000006E-01);
    _TMP8 = dot(_diff0094, _diff0094);
    _TMP10 = inversesqrt(_TMP8);
    _TMP9 = 1.00000000E+00/_TMP10;
    _dist0094 = 3.00000000E+02*_TMP9;
    _dist0094 = _dist0094 - 1.50000006E-01*_IN1._frame_count2;
    _TMP93 = sin(_dist0094);
    _res0052 = _res0052 + _TMP93;
    _diff0104 = _coord0052 - vec2( 5.00000000E-01, 5.00000000E-01);
    _TMP8 = dot(_diff0104, _diff0104);
    _TMP10 = inversesqrt(_TMP8);
    _TMP9 = 1.00000000E+00/_TMP10;
    _dist0104 = 3.00000000E+02*_TMP9;
    _dist0104 = _dist0104 - 1.50000006E-01*_IN1._frame_count2;
    _TMP103 = sin(_dist0104);
    _res0052 = _res0052 + _TMP103;
    _diff0114 = _coord0052 - vec2( -1.00000000E+00, 1.00000000E+00);
    _TMP8 = dot(_diff0114, _diff0114);
    _TMP10 = inversesqrt(_TMP8);
    _TMP9 = 1.00000000E+00/_TMP10;
    _dist0114 = 3.00000000E+02*_TMP9;
    _dist0114 = _dist0114 - 1.50000006E-01*_IN1._frame_count2;
    _TMP113 = sin(_dist0114);
    _res0052 = _res0052 + _TMP113;
    _TMP340052 = vec3( 2.50000000E-01, 2.50000000E-01, 1.00000000E+00)*(6.99999988E-01 + 5.00000007E-02*_res0052);
    _background0036 = vec4(_TMP340052.x, _TMP340052.y, _TMP340052.z, 1.00000000E+00);
    if ((gl_TexCoord[0].xy*(_IN1._texture_size3.xy/_IN1._video_size2.xy)).x < 1.00000000E+00 - _OS_MASK_RIGHT && (gl_TexCoord[0].xy*(_IN1._texture_size3.xy/_IN1._video_size2.xy)).x > _OS_MASK_LEFT && (gl_TexCoord[0].xy*(_IN1._texture_size3.xy/_IN1._video_size2.xy)).y < 1.00000000E+00 - _OS_MASK_BOTTOM && (gl_TexCoord[0].xy*(_IN1._texture_size3.xy/_IN1._video_size2.xy)).y > _OS_MASK_TOP) { // if begin
        _TMP35 = _TMP1;
    } else {
        _TMP35 = _background0036;
    } // end if
    gl_FragColor = _TMP35;
    return;
} // main end
