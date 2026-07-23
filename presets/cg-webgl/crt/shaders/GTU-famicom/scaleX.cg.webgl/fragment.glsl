// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/GTU-famicom -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/GTU-famicom/scaleX.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.IN
//semantic cropOverscan
//semantic signalResolutionY
//semantic signalResolutionI
//semantic signalResolutionQ
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 1 : 1
//var float2 IN.video_size :  : _IN1._video_size : 2 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float signalResolutionY :  : _signalResolutionY : -1 : 1
//var float signalResolutionI :  : _signalResolutionI : -1 : 1
//var float signalResolutionQ :  : _signalResolutionQ : -1 : 1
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

vec4 _ret_0;
vec3 _TMP43;
float _TMP39;
float _TMP35;
float _TMP32;
float _TMP29;
float _TMP27;
float _TMP23;
float _TMP20;
float _TMP17;
float _TMP15;
float _TMP11;
float _TMP8;
float _TMP5;
float _TMP38;
float _TMP37;
float _TMP36;
float _TMP34;
float _TMP33;
float _TMP31;
float _TMP30;
float _TMP28;
float _TMP26;
float _TMP25;
float _TMP24;
float _TMP22;
float _TMP21;
float _TMP19;
float _TMP18;
float _TMP16;
float _TMP14;
float _TMP13;
float _TMP12;
float _TMP10;
float _TMP9;
float _TMP7;
float _TMP6;
float _TMP4;
vec4 _TMP3;
float _TMP2;
float _TMP42;
float _TMP1;
uniform sampler2D _s01;
uniform input _IN1;
float _TMP52;
float _x0053;
float _v0061;
float _x0063;
vec2 _c0065;
float _a0069;
float _b0069;
float _a0073;
float _b0073;
float _a0075;
float _a0079;
float _b0079;
float _b0081;
float _a0085;
float _b0085;
float _b0087;
float _a0089;
float _a0093;
float _b0093;
float _a0097;
float _b0097;
float _a0099;
float _a0103;
float _b0103;
float _b0105;
float _a0109;
float _b0109;
float _b0111;
float _a0113;
float _a0117;
float _b0117;
float _a0121;
float _b0121;
float _a0123;
float _a0127;
float _b0127;
float _b0129;
float _a0133;
float _b0133;
float _b0135;
float _a0137;
vec3 _r0141;
vec3 _TMP142;
uniform float _signalResolutionY;
uniform float _signalResolutionI;
uniform float _signalResolutionQ;

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _tempColor;
    float _X;
    float _range;
    float _i;

    _x0053 = gl_TexCoord[0].x*_IN1._texture_size.x - 5.00000000E-01;
    _TMP52 = fract(_x0053);
    _tempColor = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _TMP1 = min(_signalResolutionY, _signalResolutionI);
    _TMP2 = min(_TMP1, _signalResolutionQ);
    _v0061 = 5.00000000E-01 + _IN1._video_size.x/_TMP2;
    _x0063 = -_v0061;
    _TMP42 = floor(_x0063);
    _range = -_TMP42;
    _i = 1.00000000E+00 - _range;
    for (; _i < _range + 1.00000000E+00; _i = _i + 1.00000000E+00) { // for begin
        _X = _TMP52 - _i;
        _c0065 = vec2(gl_TexCoord[0].x - _X/_IN1._texture_size.x, gl_TexCoord[0].y);
        _TMP3 = texture2D(_s01, _c0065);
        _TMP4 = abs(_X);
        _a0069 = _TMP4 + 5.00000000E-01;
        _b0069 = 1.00000000E+00/(_signalResolutionY/_IN1._video_size.x);
        _TMP5 = min(_a0069, _b0069);
        _TMP6 = abs(_X);
        _a0073 = _TMP6 + 5.00000000E-01;
        _b0073 = 1.00000000E+00/(_signalResolutionY/_IN1._video_size.x);
        _TMP7 = min(_a0073, _b0073);
        _a0075 = 3.14159274E+00*(_signalResolutionY/_IN1._video_size.x)*_TMP7;
        _TMP8 = sin(_a0075);
        _TMP9 = abs(_X);
        _a0079 = _TMP9 - 5.00000000E-01;
        _b0079 = -1.00000000E+00/(_signalResolutionY/_IN1._video_size.x);
        _TMP10 = max(_a0079, _b0079);
        _b0081 = 1.00000000E+00/(_signalResolutionY/_IN1._video_size.x);
        _TMP11 = min(_TMP10, _b0081);
        _TMP12 = abs(_X);
        _a0085 = _TMP12 - 5.00000000E-01;
        _b0085 = -1.00000000E+00/(_signalResolutionY/_IN1._video_size.x);
        _TMP13 = max(_a0085, _b0085);
        _b0087 = 1.00000000E+00/(_signalResolutionY/_IN1._video_size.x);
        _TMP14 = min(_TMP13, _b0087);
        _a0089 = 3.14159274E+00*(_signalResolutionY/_IN1._video_size.x)*_TMP14;
        _TMP15 = sin(_a0089);
        _TMP16 = abs(_X);
        _a0093 = _TMP16 + 5.00000000E-01;
        _b0093 = 1.00000000E+00/(_signalResolutionI/_IN1._video_size.x);
        _TMP17 = min(_a0093, _b0093);
        _TMP18 = abs(_X);
        _a0097 = _TMP18 + 5.00000000E-01;
        _b0097 = 1.00000000E+00/(_signalResolutionI/_IN1._video_size.x);
        _TMP19 = min(_a0097, _b0097);
        _a0099 = 3.14159274E+00*(_signalResolutionI/_IN1._video_size.x)*_TMP19;
        _TMP20 = sin(_a0099);
        _TMP21 = abs(_X);
        _a0103 = _TMP21 - 5.00000000E-01;
        _b0103 = -1.00000000E+00/(_signalResolutionI/_IN1._video_size.x);
        _TMP22 = max(_a0103, _b0103);
        _b0105 = 1.00000000E+00/(_signalResolutionI/_IN1._video_size.x);
        _TMP23 = min(_TMP22, _b0105);
        _TMP24 = abs(_X);
        _a0109 = _TMP24 - 5.00000000E-01;
        _b0109 = -1.00000000E+00/(_signalResolutionI/_IN1._video_size.x);
        _TMP25 = max(_a0109, _b0109);
        _b0111 = 1.00000000E+00/(_signalResolutionI/_IN1._video_size.x);
        _TMP26 = min(_TMP25, _b0111);
        _a0113 = 3.14159274E+00*(_signalResolutionI/_IN1._video_size.x)*_TMP26;
        _TMP27 = sin(_a0113);
        _TMP28 = abs(_X);
        _a0117 = _TMP28 + 5.00000000E-01;
        _b0117 = 1.00000000E+00/(_signalResolutionQ/_IN1._video_size.x);
        _TMP29 = min(_a0117, _b0117);
        _TMP30 = abs(_X);
        _a0121 = _TMP30 + 5.00000000E-01;
        _b0121 = 1.00000000E+00/(_signalResolutionQ/_IN1._video_size.x);
        _TMP31 = min(_a0121, _b0121);
        _a0123 = 3.14159274E+00*(_signalResolutionQ/_IN1._video_size.x)*_TMP31;
        _TMP32 = sin(_a0123);
        _TMP33 = abs(_X);
        _a0127 = _TMP33 - 5.00000000E-01;
        _b0127 = -1.00000000E+00/(_signalResolutionQ/_IN1._video_size.x);
        _TMP34 = max(_a0127, _b0127);
        _b0129 = 1.00000000E+00/(_signalResolutionQ/_IN1._video_size.x);
        _TMP35 = min(_TMP34, _b0129);
        _TMP36 = abs(_X);
        _a0133 = _TMP36 - 5.00000000E-01;
        _b0133 = -1.00000000E+00/(_signalResolutionQ/_IN1._video_size.x);
        _TMP37 = max(_a0133, _b0133);
        _b0135 = 1.00000000E+00/(_signalResolutionQ/_IN1._video_size.x);
        _TMP38 = min(_TMP37, _b0135);
        _a0137 = 3.14159274E+00*(_signalResolutionQ/_IN1._video_size.x)*_TMP38;
        _TMP39 = sin(_a0137);
        _tempColor = _tempColor + vec3(_TMP3.x*((((3.14159274E+00*(_signalResolutionY/_IN1._video_size.x)*_TMP5 + _TMP8) - 3.14159274E+00*(_signalResolutionY/_IN1._video_size.x)*_TMP11) - _TMP15)/6.28318548E+00), _TMP3.y*((((3.14159274E+00*(_signalResolutionI/_IN1._video_size.x)*_TMP17 + _TMP20) - 3.14159274E+00*(_signalResolutionI/_IN1._video_size.x)*_TMP23) - _TMP27)/6.28318548E+00), _TMP3.z*((((3.14159274E+00*(_signalResolutionQ/_IN1._video_size.x)*_TMP29 + _TMP32) - 3.14159274E+00*(_signalResolutionQ/_IN1._video_size.x)*_TMP35) - _TMP39)/6.28318548E+00));
    } // end for
    _r0141 = _tempColor.xxx + _tempColor.y*vec3( 9.56300020E-01, -2.72100002E-01, -1.10699999E+00);
    _r0141 = _r0141 + _tempColor.z*vec3( 6.20999992E-01, -6.47400022E-01, 1.70459998E+00);
    _TMP43 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _r0141);
    _TMP142 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP43);
    _ret_0 = vec4(_TMP142.x, _TMP142.y, _TMP142.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
