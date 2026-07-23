// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/GTU-famicom -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/GTU-famicom/combFilter_lite.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.IN
//semantic combFilter
//semantic phaseOffset
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 0 : 1
//var float2 IN.video_size :  : _IN1._video_size : 2 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  : _IN1._output_size : 2 : 1
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float combFilter :  : _combFilter : -1 : 1
//var float2 tex : $vin.TEXCOORD : TEX0 : 1 : 1
//var float colorPhase : $vin._colorPhase1 : _colorPhase1 : 3 : 1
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
float _TMP5;
float _TMP4;
float _TMP3;
float _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform sampler2D _s01;
uniform input _IN1;
varying float _colorPhase1;
vec2 _c0014;
float _a0016;
float _a0018;
float _a0020;
float _a0022;
uniform float _combFilter;

 // main procedure, the original name was main_fragment
void main()
{

    float _signal;
    float _I;
    float _Q;
    float _chromaSignal1;

    _TMP0 = texture2D(_s01, gl_TexCoord[0].xy);
    if (bool(_combFilter)) { // if begin
        _c0014 = gl_TexCoord[0].xy - vec2(6.00000000E+00/((_IN1._output_size.x*_IN1._texture_size.x)/_IN1._video_size.x), 0.00000000E+00);
        _TMP1 = texture2D(_s01, _c0014);
        _signal = (_TMP0.x + _TMP1.x)/2.00000000E+00;
        _chromaSignal1 = _TMP0.x - _signal;
        _a0016 = _colorPhase1*5.23598790E-01;
        _TMP2 = cos(_a0016);
        _I = _chromaSignal1*_TMP2*2.00000000E+00;
        _a0018 = _colorPhase1*5.23598790E-01;
        _TMP3 = sin(_a0018);
        _Q = _chromaSignal1*_TMP3*2.00000000E+00;
    } else {
        _signal = _TMP0.x;
        _a0020 = _colorPhase1*5.23598790E-01;
        _TMP4 = cos(_a0020);
        _I = _TMP0.x*_TMP4*2.00000000E+00;
        _a0022 = _colorPhase1*5.23598790E-01;
        _TMP5 = sin(_a0022);
        _Q = _TMP0.x*_TMP5*2.00000000E+00;
    } // end if
    _ret_0 = vec4(_signal, _I, _Q, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
