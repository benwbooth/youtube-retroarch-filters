// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/GTU-famicom -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/GTU-famicom/lowPass.cg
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

float _TMP17;
float _TMP16;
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
float _TMP15;
uniform sampler2D _s01;
uniform input _IN1;
float _TMP23;
float _x0024;
float _v0028;
float _x0030;
vec2 _c0034;
float _a0036;
float _a0038;
float _b0038;
float _a0040;
float _a0042;
float _b0042;
float _a0044;
float _a0046;
float _a0048;
float _b0048;
float _b0050;
float _a0052;
float _a0054;
float _b0054;
float _b0056;
float _a0058;
vec2 _co0060;
float _TMP65;
float _x0066;
uniform float _signalResolution;
uniform float _addNoise;
uniform float _noiseStrengh;

 // main procedure, the original name was main_fragment
void main()
{

    float _signal;
    float _range;
    float _i;
    vec2 _pos1;

    _x0024 = gl_TexCoord[0].x*_IN1._texture_size.x - 5.00000000E-01;
    _TMP23 = fract(_x0024);
    _signal = 0.00000000E+00;
    _v0028 = 5.00000000E-01 + _IN1._video_size.x/_signalResolution;
    _x0030 = -_v0028;
    _TMP15 = floor(_x0030);
    _range = -_TMP15;
    _range = min(_range, 2.55000000E+02);
    _i = 1.00000000E+00 - _range;
    for (; _i < 1.00000000E+00 + _range; _i = _i + 1.00000000E+00) { // for begin
        _c0034 = vec2(gl_TexCoord[0].x - (_TMP23 - _i)/_IN1._texture_size.x, gl_TexCoord[0].y);
        _TMP1 = texture2D(_s01, _c0034);
        _a0036 = _TMP23 - _i;
        _TMP2 = abs(_a0036);
        _a0038 = _TMP2 + 5.00000000E-01;
        _b0038 = 1.00000000E+00/(_signalResolution/_IN1._video_size.x);
        _TMP3 = min(_a0038, _b0038);
        _a0040 = _TMP23 - _i;
        _TMP4 = abs(_a0040);
        _a0042 = _TMP4 + 5.00000000E-01;
        _b0042 = 1.00000000E+00/(_signalResolution/_IN1._video_size.x);
        _TMP5 = min(_a0042, _b0042);
        _a0044 = 3.14159274E+00*(_signalResolution/_IN1._video_size.x)*_TMP5;
        _TMP6 = sin(_a0044);
        _a0046 = _TMP23 - _i;
        _TMP7 = abs(_a0046);
        _a0048 = _TMP7 - 5.00000000E-01;
        _b0048 = -1.00000000E+00/(_signalResolution/_IN1._video_size.x);
        _TMP8 = max(_a0048, _b0048);
        _b0050 = 1.00000000E+00/(_signalResolution/_IN1._video_size.x);
        _TMP9 = min(_TMP8, _b0050);
        _a0052 = _TMP23 - _i;
        _TMP10 = abs(_a0052);
        _a0054 = _TMP10 - 5.00000000E-01;
        _b0054 = -1.00000000E+00/(_signalResolution/_IN1._video_size.x);
        _TMP11 = max(_a0054, _b0054);
        _b0056 = 1.00000000E+00/(_signalResolution/_IN1._video_size.x);
        _TMP12 = min(_TMP11, _b0056);
        _a0058 = 3.14159274E+00*(_signalResolution/_IN1._video_size.x)*_TMP12;
        _TMP13 = sin(_a0058);
        _signal = _signal + _TMP1.x*((((3.14159274E+00*(_signalResolution/_IN1._video_size.x)*_TMP3 + _TMP6) - 3.14159274E+00*(_signalResolution/_IN1._video_size.x)*_TMP9) - _TMP13)/6.28318548E+00);
    } // end for
    if (bool(_addNoise)) { // if begin
        _pos1 = gl_TexCoord[0].xy*_IN1._video_size.xy;
        _co0060 = vec2(_pos1.x*_pos1.y, _IN1._frame_count);
        _TMP16 = dot(_co0060.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _TMP17 = sin(_TMP16);
        _x0066 = _TMP17*4.37585469E+04;
        _TMP65 = fract(_x0066);
        _signal = _signal + (_TMP65 - 5.00000000E-01)*_noiseStrengh;
    } // end if
    gl_FragColor = vec4(_signal, _signal, _signal, _signal);
    return;
} // main end
