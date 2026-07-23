// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/GTU-famicom -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/GTU-famicom/scaleY_lite.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.IN
//semantic cropOverscan
//semantic noScanlines
//semantic tvVerticalResolution
//semantic blackLevel
//semantic contrast
//semantic gamma
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 1 : 1
//var float2 IN.video_size :  : _IN2._video_size : 2 : 1
//var float2 IN.texture_size :  : _IN2._texture_size : 2 : 1
//var float2 IN.output_size :  : _IN2._output_size : 2 : 1
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float noScanlines :  : _noScanlines : -1 : 1
//var float tvVerticalResolution :  : _tvVerticalResolution : -1 : 1
//var float blackLevel :  : _blackLevel : -1 : 1
//var float contrast :  : _contrast : -1 : 1
//var float gamma :  : _gamma : -1 : 1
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
float _TMP26;
float _TMP25;
float _TMP24;
vec4 _TMP15;
float _TMP23;
float _TMP22;
float _TMP31;
float _TMP30;
float _TMP27;
float _TMP28;
float _TMP21;
float _TMP20;
float _TMP19;
float _TMP18;
float _TMP17;
float _TMP14;
float _TMP10;
float _TMP7;
float _TMP4;
vec4 _TMP2;
float _TMP13;
float _TMP12;
float _TMP11;
float _TMP9;
float _TMP8;
float _TMP6;
float _TMP5;
float _TMP3;
uniform sampler2D _s01;
uniform input _IN2;
vec2 _TMP41;
vec2 _x0042;
vec2 _c0046;
float _a0048;
float _a0050;
float _b0050;
float _a0052;
float _a0054;
float _b0054;
float _a0056;
float _a0058;
float _a0060;
float _b0060;
float _b0062;
float _a0064;
float _a0066;
float _b0066;
float _b0068;
float _a0070;
vec2 _c0072;
float _temp0074;
float _rrr0074;
float _x10074;
float _x0074;
float _x20074;
vec3 _c0074;
float _t0080;
float _TMP83;
float _x0084;
float _val0092;
float _t0094;
float _TMP97;
float _x0098;
float _val0106;
float _t0108;
float _TMP111;
float _x0112;
float _val0120;
float _t0122;
float _TMP125;
float _x0126;
float _val0134;
float _t0136;
float _TMP139;
float _x0140;
float _val0148;
float _t0150;
float _TMP153;
float _x0154;
float _val0162;
uniform float _noScanlines;
uniform float _tvVerticalResolution;
uniform float _blackLevel;
uniform float _contrast;
uniform float _gamma;

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _tempColor;
    float _i;

    _x0042 = gl_TexCoord[0].xy*_IN2._texture_size.xy - 5.00000000E-01;
    _TMP41 = fract(_x0042);
    _tempColor = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    if (bool(_noScanlines)) { // if begin
        _i = -1.00000000E+00;
        for (; _i < 3.00000000E+00; _i = _i + 1.00000000E+00) { // for begin
            _c0046 = vec2(gl_TexCoord[0].x, gl_TexCoord[0].y - (_TMP41.y - _i)/_IN2._texture_size.y);
            _TMP2 = texture2D(_s01, _c0046);
            _a0048 = _TMP41.y - _i;
            _TMP3 = abs(_a0048);
            _a0050 = _TMP3 + 5.00000000E-01;
            _b0050 = 1.00000000E+00/(_tvVerticalResolution/_IN2._video_size.y);
            _TMP4 = min(_a0050, _b0050);
            _a0052 = _TMP41.y - _i;
            _TMP5 = abs(_a0052);
            _a0054 = _TMP5 + 5.00000000E-01;
            _b0054 = 1.00000000E+00/(_tvVerticalResolution/_IN2._video_size.y);
            _TMP6 = min(_a0054, _b0054);
            _a0056 = 3.14159274E+00*(_tvVerticalResolution/_IN2._video_size.y)*_TMP6;
            _TMP7 = sin(_a0056);
            _a0058 = _TMP41.y - _i;
            _TMP8 = abs(_a0058);
            _a0060 = _TMP8 - 5.00000000E-01;
            _b0060 = -1.00000000E+00/(_tvVerticalResolution/_IN2._video_size.y);
            _TMP9 = max(_a0060, _b0060);
            _b0062 = 1.00000000E+00/(_tvVerticalResolution/_IN2._video_size.y);
            _TMP10 = min(_TMP9, _b0062);
            _a0064 = _TMP41.y - _i;
            _TMP11 = abs(_a0064);
            _a0066 = _TMP11 - 5.00000000E-01;
            _b0066 = -1.00000000E+00/(_tvVerticalResolution/_IN2._video_size.y);
            _TMP12 = max(_a0066, _b0066);
            _b0068 = 1.00000000E+00/(_tvVerticalResolution/_IN2._video_size.y);
            _TMP13 = min(_TMP12, _b0068);
            _a0070 = 3.14159274E+00*(_tvVerticalResolution/_IN2._video_size.y)*_TMP13;
            _TMP14 = sin(_a0070);
            _tempColor = _tempColor + _TMP2.xyz*((((3.14159274E+00*(_tvVerticalResolution/_IN2._video_size.y)*_TMP4 + _TMP7) - 3.14159274E+00*(_tvVerticalResolution/_IN2._video_size.y)*_TMP10) - _TMP14)/6.28318548E+00);
        } // end for
    } else {
        _i = -1.00000000E+00;
        for (; _i < 3.00000000E+00; _i = _i + 1.00000000E+00) { // for begin
            _c0072 = vec2(gl_TexCoord[0].x, gl_TexCoord[0].y - (_TMP41.y - _i)/_IN2._texture_size.y);
            _TMP15 = texture2D(_s01, _c0072);
            _x0074 = _TMP41.y - _i;
            _TMP27 = inversesqrt(6.28318548E+00);
            _TMP17 = 1.00000000E+00/_TMP27;
            _temp0074 = _TMP17*(_tvVerticalResolution/_IN2._video_size.y);
            _rrr0074 = 5.00000000E-01*(_IN2._video_size.y/_IN2._output_size.y);
            _x10074 = (_x0074 + _rrr0074)*_temp0074;
            _x20074 = (_x0074 - _rrr0074)*_temp0074;
            _TMP28 = abs(_x10074);
            _t0080 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP28);
            _x0084 = -_x10074*_x10074*5.00000000E-01;
            _TMP83 = pow(2.71828198E+00, _x0084);
            _TMP27 = inversesqrt(6.28318548E+00);
            _TMP30 = 1.00000000E+00/_TMP27;
            _val0092 = float((_x10074 > 0.00000000E+00));
            _TMP31 = _val0092 - float((_x10074 < 0.00000000E+00));
            _TMP18 = (5.00000000E-01 - (_TMP83/_TMP30)*_t0080*(4.36183602E-01 + _t0080*(-1.20167598E-01 + 9.37298000E-01*_t0080)))*_TMP31;
            _TMP28 = abs(_x20074);
            _t0094 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP28);
            _x0098 = -_x20074*_x20074*5.00000000E-01;
            _TMP97 = pow(2.71828198E+00, _x0098);
            _TMP27 = inversesqrt(6.28318548E+00);
            _TMP30 = 1.00000000E+00/_TMP27;
            _val0106 = float((_x20074 > 0.00000000E+00));
            _TMP31 = _val0106 - float((_x20074 < 0.00000000E+00));
            _TMP19 = (5.00000000E-01 - (_TMP97/_TMP30)*_t0094*(4.36183602E-01 + _t0094*(-1.20167598E-01 + 9.37298000E-01*_t0094)))*_TMP31;
            _c0074.x = _TMP15.x*(_TMP18 - _TMP19);
            _TMP28 = abs(_x10074);
            _t0108 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP28);
            _x0112 = -_x10074*_x10074*5.00000000E-01;
            _TMP111 = pow(2.71828198E+00, _x0112);
            _TMP27 = inversesqrt(6.28318548E+00);
            _TMP30 = 1.00000000E+00/_TMP27;
            _val0120 = float((_x10074 > 0.00000000E+00));
            _TMP31 = _val0120 - float((_x10074 < 0.00000000E+00));
            _TMP20 = (5.00000000E-01 - (_TMP111/_TMP30)*_t0108*(4.36183602E-01 + _t0108*(-1.20167598E-01 + 9.37298000E-01*_t0108)))*_TMP31;
            _TMP28 = abs(_x20074);
            _t0122 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP28);
            _x0126 = -_x20074*_x20074*5.00000000E-01;
            _TMP125 = pow(2.71828198E+00, _x0126);
            _TMP27 = inversesqrt(6.28318548E+00);
            _TMP30 = 1.00000000E+00/_TMP27;
            _val0134 = float((_x20074 > 0.00000000E+00));
            _TMP31 = _val0134 - float((_x20074 < 0.00000000E+00));
            _TMP21 = (5.00000000E-01 - (_TMP125/_TMP30)*_t0122*(4.36183602E-01 + _t0122*(-1.20167598E-01 + 9.37298000E-01*_t0122)))*_TMP31;
            _c0074.y = _TMP15.y*(_TMP20 - _TMP21);
            _TMP28 = abs(_x10074);
            _t0136 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP28);
            _x0140 = -_x10074*_x10074*5.00000000E-01;
            _TMP139 = pow(2.71828198E+00, _x0140);
            _TMP27 = inversesqrt(6.28318548E+00);
            _TMP30 = 1.00000000E+00/_TMP27;
            _val0148 = float((_x10074 > 0.00000000E+00));
            _TMP31 = _val0148 - float((_x10074 < 0.00000000E+00));
            _TMP22 = (5.00000000E-01 - (_TMP139/_TMP30)*_t0136*(4.36183602E-01 + _t0136*(-1.20167598E-01 + 9.37298000E-01*_t0136)))*_TMP31;
            _TMP28 = abs(_x20074);
            _t0150 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP28);
            _x0154 = -_x20074*_x20074*5.00000000E-01;
            _TMP153 = pow(2.71828198E+00, _x0154);
            _TMP27 = inversesqrt(6.28318548E+00);
            _TMP30 = 1.00000000E+00/_TMP27;
            _val0162 = float((_x20074 > 0.00000000E+00));
            _TMP31 = _val0162 - float((_x20074 < 0.00000000E+00));
            _TMP23 = (5.00000000E-01 - (_TMP153/_TMP30)*_t0150*(4.36183602E-01 + _t0150*(-1.20167598E-01 + 9.37298000E-01*_t0150)))*_TMP31;
            _c0074.z = _TMP15.z*(_TMP22 - _TMP23);
            _c0074 = _c0074*(_IN2._output_size.y/_IN2._video_size.y);
            _tempColor = _tempColor + _c0074;
        } // end for
    } // end if
    _tempColor = _tempColor - vec3(_blackLevel, _blackLevel, _blackLevel);
    _tempColor = _tempColor*(_contrast/vec3(1.00000000E+00 - _blackLevel, 1.00000000E+00 - _blackLevel, 1.00000000E+00 - _blackLevel));
    _TMP24 = pow(_tempColor.x, _gamma);
    _TMP25 = pow(_tempColor.y, _gamma);
    _TMP26 = pow(_tempColor.z, _gamma);
    _tempColor = vec3(_TMP24, _TMP25, _TMP26);
    _ret_0 = vec4(_tempColor.x, _tempColor.y, _tempColor.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
