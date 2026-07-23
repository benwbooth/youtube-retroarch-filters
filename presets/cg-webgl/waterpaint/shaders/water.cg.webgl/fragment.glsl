// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/waterpaint/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: waterpaint/shaders/water.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.s0 : TEXUNIT0
//var float2 IN.video_size :  : _IN1._video_size : 0 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 0 : 1
//var float2 IN.output_size :  :  : 0 : 0
//var float IN.frame_count :  : _IN1._frame_count : 0 : 1
//var float IN.frame_direction :  :  : 0 : 0
//var float IN.frame_rotation :  :  : 0 : 0
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 2 : 1
//var float2 tex : $vin.TEXCOORD : TEX0 : 1 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

vec4 _ret_0;
float _TMP7;
float _TMP6;
float _TMP8;
uniform input _IN1;
uniform sampler2D _s01;
float _TMP20;
vec2 _diff0021;
float _dist0021;
float _TMP30;
vec2 _diff0031;
float _dist0031;
float _TMP40;
vec2 _diff0041;
float _dist0041;
float _TMP50;
vec2 _diff0051;
float _dist0051;
float _TMP60;
vec2 _diff0061;
float _dist0061;
float _TMP70;
vec2 _diff0071;
float _dist0071;
float _TMP80;
vec2 _diff0081;
float _dist0081;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _output;
    vec2 _scale;
    float _res;

    _output = texture2D(_s01, gl_TexCoord[0].xy);
    _scale = (gl_TexCoord[0].xy*_IN1._texture_size)/_IN1._video_size;
    _diff0021 = _scale - vec2( 6.00000024E-01, 6.99999988E-01);
    _TMP6 = dot(_diff0021, _diff0021);
    _TMP8 = inversesqrt(_TMP6);
    _TMP7 = 1.00000000E+00/_TMP8;
    _dist0021 = 3.00000000E+02*_TMP7;
    _dist0021 = _dist0021 - 1.50000006E-01*_IN1._frame_count;
    _TMP20 = sin(_dist0021);
    _diff0031 = _scale - vec2( 8.99999976E-01, 8.99999976E-01);
    _TMP6 = dot(_diff0031, _diff0031);
    _TMP8 = inversesqrt(_TMP6);
    _TMP7 = 1.00000000E+00/_TMP8;
    _dist0031 = 3.00000000E+02*_TMP7;
    _dist0031 = _dist0031 - 1.50000006E-01*_IN1._frame_count;
    _TMP30 = sin(_dist0031);
    _res = _TMP20 + _TMP30;
    _diff0041 = _scale - vec2( -6.00000024E-01, 3.00000012E-01);
    _TMP6 = dot(_diff0041, _diff0041);
    _TMP8 = inversesqrt(_TMP6);
    _TMP7 = 1.00000000E+00/_TMP8;
    _dist0041 = 3.00000000E+02*_TMP7;
    _dist0041 = _dist0041 - 1.50000006E-01*_IN1._frame_count;
    _TMP40 = sin(_dist0041);
    _res = _res + _TMP40;
    _diff0051 = _scale - vec2( 1.00000001E-01, 4.00000006E-01);
    _TMP6 = dot(_diff0051, _diff0051);
    _TMP8 = inversesqrt(_TMP6);
    _TMP7 = 1.00000000E+00/_TMP8;
    _dist0051 = 3.00000000E+02*_TMP7;
    _dist0051 = _dist0051 - 1.50000006E-01*_IN1._frame_count;
    _TMP50 = sin(_dist0051);
    _res = _res + _TMP50;
    _diff0061 = _scale - vec2( 1.00000001E-01, 4.00000006E-01);
    _TMP6 = dot(_diff0061, _diff0061);
    _TMP8 = inversesqrt(_TMP6);
    _TMP7 = 1.00000000E+00/_TMP8;
    _dist0061 = 3.00000000E+02*_TMP7;
    _dist0061 = _dist0061 - 1.50000006E-01*_IN1._frame_count;
    _TMP60 = sin(_dist0061);
    _res = _res + _TMP60;
    _diff0071 = _scale - vec2( 5.00000000E-01, 5.00000000E-01);
    _TMP6 = dot(_diff0071, _diff0071);
    _TMP8 = inversesqrt(_TMP6);
    _TMP7 = 1.00000000E+00/_TMP8;
    _dist0071 = 3.00000000E+02*_TMP7;
    _dist0071 = _dist0071 - 1.50000006E-01*_IN1._frame_count;
    _TMP70 = sin(_dist0071);
    _res = _res + _TMP70;
    _diff0081 = _scale - vec2( -1.00000000E+00, 1.00000000E+00);
    _TMP6 = dot(_diff0081, _diff0081);
    _TMP8 = inversesqrt(_TMP6);
    _TMP7 = 1.00000000E+00/_TMP8;
    _dist0081 = 3.00000000E+02*_TMP7;
    _dist0081 = _dist0081 - 1.50000006E-01*_IN1._frame_count;
    _TMP80 = sin(_dist0081);
    _res = _res + _TMP80;
    _ret_0 = _output*(8.99999976E-01 + 1.20000001E-02*_res);
    gl_FragColor = _ret_0;
    return;
} // main end
