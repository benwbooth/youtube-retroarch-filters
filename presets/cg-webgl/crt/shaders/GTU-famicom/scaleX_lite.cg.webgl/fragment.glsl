// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/GTU-famicom -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/GTU-famicom/scaleX_lite.cg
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
vec3 _TMP40;
float _TMP37;
float _TMP33;
float _TMP30;
float _TMP27;
float _TMP25;
float _TMP21;
float _TMP18;
float _TMP15;
float _TMP13;
float _TMP9;
float _TMP6;
float _TMP3;
float _TMP36;
float _TMP35;
float _TMP34;
float _TMP32;
float _TMP31;
float _TMP29;
float _TMP28;
float _TMP26;
float _TMP24;
float _TMP23;
float _TMP22;
float _TMP20;
float _TMP19;
float _TMP17;
float _TMP16;
float _TMP14;
float _TMP12;
float _TMP11;
float _TMP10;
float _TMP8;
float _TMP7;
float _TMP5;
float _TMP4;
float _TMP2;
vec4 _TMP1;
uniform sampler2D _s01;
uniform input _IN1;
float _TMP49;
float _x0050;
vec2 _c0054;
float _a0058;
float _b0058;
float _a0062;
float _b0062;
float _a0064;
float _a0068;
float _b0068;
float _b0070;
float _a0074;
float _b0074;
float _b0076;
float _a0078;
float _a0082;
float _b0082;
float _a0086;
float _b0086;
float _a0088;
float _a0092;
float _b0092;
float _b0094;
float _a0098;
float _b0098;
float _b0100;
float _a0102;
float _a0106;
float _b0106;
float _a0110;
float _b0110;
float _a0112;
float _a0116;
float _b0116;
float _b0118;
float _a0122;
float _b0122;
float _b0124;
float _a0126;
vec3 _r0130;
vec3 _TMP131;
uniform float _signalResolutionY;
uniform float _signalResolutionI;
uniform float _signalResolutionQ;

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _tempColor;
    float _X;
    float _i;

    _x0050 = gl_TexCoord[0].x*_IN1._texture_size.x - 5.00000000E-01;
    _TMP49 = fract(_x0050);
    _tempColor = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _i = -1.60000000E+01;
    for (; _i < 1.80000000E+01; _i = _i + 1.00000000E+00) { // for begin
        _X = _TMP49 - _i;
        _c0054 = vec2(gl_TexCoord[0].x - _X/_IN1._texture_size.x, gl_TexCoord[0].y);
        _TMP1 = texture2D(_s01, _c0054);
        _TMP2 = abs(_X);
        _a0058 = _TMP2 + 5.00000000E-01;
        _b0058 = 1.00000000E+00/(_signalResolutionY/_IN1._video_size.x);
        _TMP3 = min(_a0058, _b0058);
        _TMP4 = abs(_X);
        _a0062 = _TMP4 + 5.00000000E-01;
        _b0062 = 1.00000000E+00/(_signalResolutionY/_IN1._video_size.x);
        _TMP5 = min(_a0062, _b0062);
        _a0064 = 3.14159274E+00*(_signalResolutionY/_IN1._video_size.x)*_TMP5;
        _TMP6 = sin(_a0064);
        _TMP7 = abs(_X);
        _a0068 = _TMP7 - 5.00000000E-01;
        _b0068 = -1.00000000E+00/(_signalResolutionY/_IN1._video_size.x);
        _TMP8 = max(_a0068, _b0068);
        _b0070 = 1.00000000E+00/(_signalResolutionY/_IN1._video_size.x);
        _TMP9 = min(_TMP8, _b0070);
        _TMP10 = abs(_X);
        _a0074 = _TMP10 - 5.00000000E-01;
        _b0074 = -1.00000000E+00/(_signalResolutionY/_IN1._video_size.x);
        _TMP11 = max(_a0074, _b0074);
        _b0076 = 1.00000000E+00/(_signalResolutionY/_IN1._video_size.x);
        _TMP12 = min(_TMP11, _b0076);
        _a0078 = 3.14159274E+00*(_signalResolutionY/_IN1._video_size.x)*_TMP12;
        _TMP13 = sin(_a0078);
        _TMP14 = abs(_X);
        _a0082 = _TMP14 + 5.00000000E-01;
        _b0082 = 1.00000000E+00/(_signalResolutionI/_IN1._video_size.x);
        _TMP15 = min(_a0082, _b0082);
        _TMP16 = abs(_X);
        _a0086 = _TMP16 + 5.00000000E-01;
        _b0086 = 1.00000000E+00/(_signalResolutionI/_IN1._video_size.x);
        _TMP17 = min(_a0086, _b0086);
        _a0088 = 3.14159274E+00*(_signalResolutionI/_IN1._video_size.x)*_TMP17;
        _TMP18 = sin(_a0088);
        _TMP19 = abs(_X);
        _a0092 = _TMP19 - 5.00000000E-01;
        _b0092 = -1.00000000E+00/(_signalResolutionI/_IN1._video_size.x);
        _TMP20 = max(_a0092, _b0092);
        _b0094 = 1.00000000E+00/(_signalResolutionI/_IN1._video_size.x);
        _TMP21 = min(_TMP20, _b0094);
        _TMP22 = abs(_X);
        _a0098 = _TMP22 - 5.00000000E-01;
        _b0098 = -1.00000000E+00/(_signalResolutionI/_IN1._video_size.x);
        _TMP23 = max(_a0098, _b0098);
        _b0100 = 1.00000000E+00/(_signalResolutionI/_IN1._video_size.x);
        _TMP24 = min(_TMP23, _b0100);
        _a0102 = 3.14159274E+00*(_signalResolutionI/_IN1._video_size.x)*_TMP24;
        _TMP25 = sin(_a0102);
        _TMP26 = abs(_X);
        _a0106 = _TMP26 + 5.00000000E-01;
        _b0106 = 1.00000000E+00/(_signalResolutionQ/_IN1._video_size.x);
        _TMP27 = min(_a0106, _b0106);
        _TMP28 = abs(_X);
        _a0110 = _TMP28 + 5.00000000E-01;
        _b0110 = 1.00000000E+00/(_signalResolutionQ/_IN1._video_size.x);
        _TMP29 = min(_a0110, _b0110);
        _a0112 = 3.14159274E+00*(_signalResolutionQ/_IN1._video_size.x)*_TMP29;
        _TMP30 = sin(_a0112);
        _TMP31 = abs(_X);
        _a0116 = _TMP31 - 5.00000000E-01;
        _b0116 = -1.00000000E+00/(_signalResolutionQ/_IN1._video_size.x);
        _TMP32 = max(_a0116, _b0116);
        _b0118 = 1.00000000E+00/(_signalResolutionQ/_IN1._video_size.x);
        _TMP33 = min(_TMP32, _b0118);
        _TMP34 = abs(_X);
        _a0122 = _TMP34 - 5.00000000E-01;
        _b0122 = -1.00000000E+00/(_signalResolutionQ/_IN1._video_size.x);
        _TMP35 = max(_a0122, _b0122);
        _b0124 = 1.00000000E+00/(_signalResolutionQ/_IN1._video_size.x);
        _TMP36 = min(_TMP35, _b0124);
        _a0126 = 3.14159274E+00*(_signalResolutionQ/_IN1._video_size.x)*_TMP36;
        _TMP37 = sin(_a0126);
        _tempColor = _tempColor + vec3(_TMP1.x*((((3.14159274E+00*(_signalResolutionY/_IN1._video_size.x)*_TMP3 + _TMP6) - 3.14159274E+00*(_signalResolutionY/_IN1._video_size.x)*_TMP9) - _TMP13)/6.28318548E+00), _TMP1.y*((((3.14159274E+00*(_signalResolutionI/_IN1._video_size.x)*_TMP15 + _TMP18) - 3.14159274E+00*(_signalResolutionI/_IN1._video_size.x)*_TMP21) - _TMP25)/6.28318548E+00), _TMP1.z*((((3.14159274E+00*(_signalResolutionQ/_IN1._video_size.x)*_TMP27 + _TMP30) - 3.14159274E+00*(_signalResolutionQ/_IN1._video_size.x)*_TMP33) - _TMP37)/6.28318548E+00));
    } // end for
    _r0130 = _tempColor.xxx + _tempColor.y*vec3( 9.56300020E-01, -2.72100002E-01, -1.10699999E+00);
    _r0130 = _r0130 + _tempColor.z*vec3( 6.20999992E-01, -6.47400022E-01, 1.70459998E+00);
    _TMP40 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _r0130);
    _TMP131 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP40);
    _ret_0 = vec4(_TMP131.x, _TMP131.y, _TMP131.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
