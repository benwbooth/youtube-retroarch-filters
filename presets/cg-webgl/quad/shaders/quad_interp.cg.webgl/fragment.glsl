// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/quad/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: quad/shaders/quad_interp.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic QUAD_INTERP_RESOLUTION_X
//semantic QUAD_INTERP_RESOLUTION_Y
//semantic QUAD_INTERP_SHARPNESS
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float QUAD_INTERP_RESOLUTION_X :  : _QUAD_INTERP_RESOLUTION_X : -1 : 1
//var float QUAD_INTERP_RESOLUTION_Y :  : _QUAD_INTERP_RESOLUTION_Y : -1 : 1
//var float QUAD_INTERP_SHARPNESS :  : _QUAD_INTERP_SHARPNESS : -1 : 1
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
vec4 _TMP10;
vec4 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
float _TMP1;
float _TMP0;
uniform input _IN1;
vec2 _texsize0020;
float _dx0020;
float _dy0020;
float _frac_amt_x0020;
float _frac_amt_y0020;
vec3 _loval0020;
vec3 _midval0020;
vec3 _hival0020;
vec3 _res0020;
vec2 _c0022;
vec2 _c0024;
vec2 _c0026;
vec2 _c0028;
vec2 _c0032;
vec2 _c0034;
vec2 _c0036;
vec2 _c0038;
float _x0040;
float _x0042;
vec3 _poly0044[3];
float _x0044;
vec3 _poly0046[3];
float _x0046;
vec3 _poly0048[3];
float _x0048;
vec3 _poly0050[3];
float _x0050;
uniform float _QUAD_INTERP_RESOLUTION_X;
uniform float _QUAD_INTERP_RESOLUTION_Y;
uniform float _QUAD_INTERP_SHARPNESS;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    if (_QUAD_INTERP_RESOLUTION_X == 0.00000000E+00) { // if begin
        _TMP0 = _IN1._texture_size1.x;
    } else {
        _TMP0 = _QUAD_INTERP_RESOLUTION_X;
    } // end if
    if (_QUAD_INTERP_RESOLUTION_Y == 0.00000000E+00) { // if begin
        _TMP1 = _IN1._texture_size1.y;
    } else {
        _TMP1 = _QUAD_INTERP_RESOLUTION_Y;
    } // end if
    _texsize0020 = vec2(1.00000000E+00/_TMP0, 1.00000000E+00/_TMP1);
    _dx0020 = 1.00000000E+00/(_QUAD_INTERP_SHARPNESS*_texsize0020.x);
    _dy0020 = 1.00000000E+00/(_QUAD_INTERP_SHARPNESS*_texsize0020.y);
    _c0022 = gl_TexCoord[0].xy + vec2(-_dx0020, -_dy0020);
    _TMP2 = texture2D(_decal, _c0022);
    _c0024 = gl_TexCoord[0].xy + vec2(-_dx0020, 0.00000000E+00);
    _TMP3 = texture2D(_decal, _c0024);
    _c0026 = gl_TexCoord[0].xy + vec2(-_dx0020, _dy0020);
    _TMP4 = texture2D(_decal, _c0026);
    _c0028 = gl_TexCoord[0].xy + vec2(0.00000000E+00, -_dy0020);
    _TMP5 = texture2D(_decal, _c0028);
    _TMP6 = texture2D(_decal, gl_TexCoord[0].xy);
    _c0032 = gl_TexCoord[0].xy + vec2(0.00000000E+00, _dy0020);
    _TMP7 = texture2D(_decal, _c0032);
    _c0034 = gl_TexCoord[0].xy + vec2(_dx0020, -_dy0020);
    _TMP8 = texture2D(_decal, _c0034);
    _c0036 = gl_TexCoord[0].xy + vec2(_dx0020, 0.00000000E+00);
    _TMP9 = texture2D(_decal, _c0036);
    _c0038 = gl_TexCoord[0].xy + vec2(_dx0020, _dy0020);
    _TMP10 = texture2D(_decal, _c0038);
    _x0040 = gl_TexCoord[0].x*_texsize0020.x;
    _frac_amt_x0020 = fract(_x0040);
    _x0042 = gl_TexCoord[0].y*_texsize0020.y;
    _frac_amt_y0020 = fract(_x0042);
    _x0044 = _frac_amt_x0020 + 5.00000000E-01;
    _poly0044[2] = (5.00000000E-01*_TMP2.xyz - _TMP5.xyz) + 5.00000000E-01*_TMP8.xyz;
    _poly0044[1] = (-1.50000000E+00*_TMP2.xyz + 2.00000000E+00*_TMP5.xyz) - 5.00000000E-01*_TMP8.xyz;
    _loval0020 = _poly0044[2]*_x0044*_x0044 + _poly0044[1]*_x0044 + _TMP2.xyz;
    _x0046 = _frac_amt_x0020 + 5.00000000E-01;
    _poly0046[2] = (5.00000000E-01*_TMP3.xyz - _TMP6.xyz) + 5.00000000E-01*_TMP9.xyz;
    _poly0046[1] = (-1.50000000E+00*_TMP3.xyz + 2.00000000E+00*_TMP6.xyz) - 5.00000000E-01*_TMP9.xyz;
    _midval0020 = _poly0046[2]*_x0046*_x0046 + _poly0046[1]*_x0046 + _TMP3.xyz;
    _x0048 = _frac_amt_x0020 + 5.00000000E-01;
    _poly0048[2] = (5.00000000E-01*_TMP4.xyz - _TMP7.xyz) + 5.00000000E-01*_TMP10.xyz;
    _poly0048[1] = (-1.50000000E+00*_TMP4.xyz + 2.00000000E+00*_TMP7.xyz) - 5.00000000E-01*_TMP10.xyz;
    _hival0020 = _poly0048[2]*_x0048*_x0048 + _poly0048[1]*_x0048 + _TMP4.xyz;
    _x0050 = _frac_amt_y0020 + 5.00000000E-01;
    _poly0050[2] = (5.00000000E-01*_loval0020 - _midval0020) + 5.00000000E-01*_hival0020;
    _poly0050[1] = (-1.50000000E+00*_loval0020 + 2.00000000E+00*_midval0020) - 5.00000000E-01*_hival0020;
    _res0020 = _poly0050[2]*_x0050*_x0050 + _poly0050[1]*_x0050 + _loval0020;
    _ret_0 = vec4(_res0020.x, _res0020.y, _res0020.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
