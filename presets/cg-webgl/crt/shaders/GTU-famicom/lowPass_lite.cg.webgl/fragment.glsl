// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/GTU-famicom -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/GTU-famicom/lowPass_lite.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.IN
//semantic signalResolution
//semantic addNoise
//semantic noiseStrengh
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 1 : 1
//var float2 IN.video_size :  : _IN1._video_size : 2 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  : _IN1._frame_count : 2 : 1
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float signalResolution :  : _signalResolution : -1 : 1
//var float addNoise :  : _addNoise : -1 : 1
//var float noiseStrengh :  : _noiseStrengh : -1 : 1
//var float2 tex : $vin.TEXCOORD : TEX0 : 0 : 1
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

float _TMP16;
float _TMP15;
float _TMP13;
float _TMP9;
float _TMP6;
float _TMP3;
vec4 _TMP1;
float _TMP12;
float _TMP11;
float _TMP10;
float _TMP8;
float _TMP7;
float _TMP5;
float _TMP4;
float _TMP2;
uniform sampler2D _s01;
uniform input _IN1;
float _TMP22;
float _x0023;
vec2 _c0027;
float _a0029;
float _a0031;
float _b0031;
float _a0033;
float _a0035;
float _b0035;
float _a0037;
float _a0039;
float _a0041;
float _b0041;
float _b0043;
float _a0045;
float _a0047;
float _b0047;
float _b0049;
float _a0051;
vec2 _co0053;
float _TMP58;
float _x0059;
uniform float _signalResolution;
uniform float _addNoise;
uniform float _noiseStrengh;

 // main procedure, the original name was main_fragment
void main()
{

    float _signal;
    float _i;
    vec2 _pos1;

    _x0023 = gl_TexCoord[0].x*_IN1._texture_size.x - 5.00000000E-01;
    _TMP22 = fract(_x0023);
    _signal = 0.00000000E+00;
    _i = -2.00000000E+00;
    for (; _i < 4.00000000E+00; _i = _i + 1.00000000E+00) { // for begin
        _c0027 = vec2(gl_TexCoord[0].x - (_TMP22 - _i)/_IN1._texture_size.x, gl_TexCoord[0].y);
        _TMP1 = texture2D(_s01, _c0027);
        _a0029 = _TMP22 - _i;
        _TMP2 = abs(_a0029);
        _a0031 = _TMP2 + 5.00000000E-01;
        _b0031 = 1.00000000E+00/(_signalResolution/_IN1._video_size.x);
        _TMP3 = min(_a0031, _b0031);
        _a0033 = _TMP22 - _i;
        _TMP4 = abs(_a0033);
        _a0035 = _TMP4 + 5.00000000E-01;
        _b0035 = 1.00000000E+00/(_signalResolution/_IN1._video_size.x);
        _TMP5 = min(_a0035, _b0035);
        _a0037 = 3.14159274E+00*(_signalResolution/_IN1._video_size.x)*_TMP5;
        _TMP6 = sin(_a0037);
        _a0039 = _TMP22 - _i;
        _TMP7 = abs(_a0039);
        _a0041 = _TMP7 - 5.00000000E-01;
        _b0041 = -1.00000000E+00/(_signalResolution/_IN1._video_size.x);
        _TMP8 = max(_a0041, _b0041);
        _b0043 = 1.00000000E+00/(_signalResolution/_IN1._video_size.x);
        _TMP9 = min(_TMP8, _b0043);
        _a0045 = _TMP22 - _i;
        _TMP10 = abs(_a0045);
        _a0047 = _TMP10 - 5.00000000E-01;
        _b0047 = -1.00000000E+00/(_signalResolution/_IN1._video_size.x);
        _TMP11 = max(_a0047, _b0047);
        _b0049 = 1.00000000E+00/(_signalResolution/_IN1._video_size.x);
        _TMP12 = min(_TMP11, _b0049);
        _a0051 = 3.14159274E+00*(_signalResolution/_IN1._video_size.x)*_TMP12;
        _TMP13 = sin(_a0051);
        _signal = _signal + _TMP1.x*((((3.14159274E+00*(_signalResolution/_IN1._video_size.x)*_TMP3 + _TMP6) - 3.14159274E+00*(_signalResolution/_IN1._video_size.x)*_TMP9) - _TMP13)/6.28318548E+00);
    } // end for
    if (bool(_addNoise)) { // if begin
        _pos1 = gl_TexCoord[0].xy*_IN1._video_size.xy;
        _co0053 = vec2(_pos1.x*_pos1.y, _IN1._frame_count);
        _TMP15 = dot(_co0053.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _TMP16 = sin(_TMP15);
        _x0059 = _TMP16*4.37585469E+04;
        _TMP58 = fract(_x0059);
        _signal = _signal + (_TMP58 - 5.00000000E-01)*_noiseStrengh;
    } // end if
    gl_FragColor = vec4(_signal, _signal, _signal, _signal);
    return;
} // main end
