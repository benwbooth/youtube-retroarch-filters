// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/GTU-famicom -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/GTU-famicom/scaleY.cg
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
float _TMP27;
float _TMP26;
float _TMP25;
vec4 _TMP15;
float _TMP24;
float _TMP23;
float _TMP32;
float _TMP31;
float _TMP28;
float _TMP29;
float _TMP22;
float _TMP21;
float _TMP20;
float _TMP19;
float _TMP18;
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
float _TMP17;
uniform sampler2D _s01;
uniform input _IN2;
vec2 _TMP42;
vec2 _x0043;
float _v0047;
float _x0049;
vec2 _c0053;
float _a0055;
float _a0057;
float _b0057;
float _a0059;
float _a0061;
float _b0061;
float _a0063;
float _a0065;
float _a0067;
float _b0067;
float _b0069;
float _a0071;
float _a0073;
float _b0073;
float _b0075;
float _a0077;
vec2 _c0079;
float _temp0081;
float _rrr0081;
float _x10081;
float _x0081;
float _x20081;
vec3 _c0081;
float _t0087;
float _TMP90;
float _x0091;
float _val0099;
float _t0101;
float _TMP104;
float _x0105;
float _val0113;
float _t0115;
float _TMP118;
float _x0119;
float _val0127;
float _t0129;
float _TMP132;
float _x0133;
float _val0141;
float _t0143;
float _TMP146;
float _x0147;
float _val0155;
float _t0157;
float _TMP160;
float _x0161;
float _val0169;
uniform float _noScanlines;
uniform float _tvVerticalResolution;
uniform float _blackLevel;
uniform float _contrast;
uniform float _gamma;

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _tempColor;
    float _range;
    float _i;

    _x0043 = gl_TexCoord[0].xy*_IN2._texture_size.xy - 5.00000000E-01;
    _TMP42 = fract(_x0043);
    _tempColor = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _v0047 = 5.00000000E-01 + _IN2._video_size.y/_tvVerticalResolution;
    _x0049 = -_v0047;
    _TMP17 = floor(_x0049);
    _range = -_TMP17;
    _range = min(_range, 2.55000000E+02);
    if (bool(_noScanlines)) { // if begin
        _i = 1.00000000E+00 - _range;
        for (; _i < _range + 1.00000000E+00; _i = _i + 1.00000000E+00) { // for begin
            _c0053 = vec2(gl_TexCoord[0].x, gl_TexCoord[0].y - (_TMP42.y - _i)/_IN2._texture_size.y);
            _TMP2 = texture2D(_s01, _c0053);
            _a0055 = _TMP42.y - _i;
            _TMP3 = abs(_a0055);
            _a0057 = _TMP3 + 5.00000000E-01;
            _b0057 = 1.00000000E+00/(_tvVerticalResolution/_IN2._video_size.y);
            _TMP4 = min(_a0057, _b0057);
            _a0059 = _TMP42.y - _i;
            _TMP5 = abs(_a0059);
            _a0061 = _TMP5 + 5.00000000E-01;
            _b0061 = 1.00000000E+00/(_tvVerticalResolution/_IN2._video_size.y);
            _TMP6 = min(_a0061, _b0061);
            _a0063 = 3.14159274E+00*(_tvVerticalResolution/_IN2._video_size.y)*_TMP6;
            _TMP7 = sin(_a0063);
            _a0065 = _TMP42.y - _i;
            _TMP8 = abs(_a0065);
            _a0067 = _TMP8 - 5.00000000E-01;
            _b0067 = -1.00000000E+00/(_tvVerticalResolution/_IN2._video_size.y);
            _TMP9 = max(_a0067, _b0067);
            _b0069 = 1.00000000E+00/(_tvVerticalResolution/_IN2._video_size.y);
            _TMP10 = min(_TMP9, _b0069);
            _a0071 = _TMP42.y - _i;
            _TMP11 = abs(_a0071);
            _a0073 = _TMP11 - 5.00000000E-01;
            _b0073 = -1.00000000E+00/(_tvVerticalResolution/_IN2._video_size.y);
            _TMP12 = max(_a0073, _b0073);
            _b0075 = 1.00000000E+00/(_tvVerticalResolution/_IN2._video_size.y);
            _TMP13 = min(_TMP12, _b0075);
            _a0077 = 3.14159274E+00*(_tvVerticalResolution/_IN2._video_size.y)*_TMP13;
            _TMP14 = sin(_a0077);
            _tempColor = _tempColor + _TMP2.xyz*((((3.14159274E+00*(_tvVerticalResolution/_IN2._video_size.y)*_TMP4 + _TMP7) - 3.14159274E+00*(_tvVerticalResolution/_IN2._video_size.y)*_TMP10) - _TMP14)/6.28318548E+00);
        } // end for
    } else {
        _i = 1.00000000E+00 - _range;
        for (; _i < _range + 1.00000000E+00; _i = _i + 1.00000000E+00) { // for begin
            _c0079 = vec2(gl_TexCoord[0].x, gl_TexCoord[0].y - (_TMP42.y - _i)/_IN2._texture_size.y);
            _TMP15 = texture2D(_s01, _c0079);
            _x0081 = _TMP42.y - _i;
            _TMP28 = inversesqrt(6.28318548E+00);
            _TMP18 = 1.00000000E+00/_TMP28;
            _temp0081 = _TMP18*(_tvVerticalResolution/_IN2._video_size.y);
            _rrr0081 = 5.00000000E-01*(_IN2._video_size.y/_IN2._output_size.y);
            _x10081 = (_x0081 + _rrr0081)*_temp0081;
            _x20081 = (_x0081 - _rrr0081)*_temp0081;
            _TMP29 = abs(_x10081);
            _t0087 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP29);
            _x0091 = -_x10081*_x10081*5.00000000E-01;
            _TMP90 = pow(2.71828198E+00, _x0091);
            _TMP28 = inversesqrt(6.28318548E+00);
            _TMP31 = 1.00000000E+00/_TMP28;
            _val0099 = float((_x10081 > 0.00000000E+00));
            _TMP32 = _val0099 - float((_x10081 < 0.00000000E+00));
            _TMP19 = (5.00000000E-01 - (_TMP90/_TMP31)*_t0087*(4.36183602E-01 + _t0087*(-1.20167598E-01 + 9.37298000E-01*_t0087)))*_TMP32;
            _TMP29 = abs(_x20081);
            _t0101 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP29);
            _x0105 = -_x20081*_x20081*5.00000000E-01;
            _TMP104 = pow(2.71828198E+00, _x0105);
            _TMP28 = inversesqrt(6.28318548E+00);
            _TMP31 = 1.00000000E+00/_TMP28;
            _val0113 = float((_x20081 > 0.00000000E+00));
            _TMP32 = _val0113 - float((_x20081 < 0.00000000E+00));
            _TMP20 = (5.00000000E-01 - (_TMP104/_TMP31)*_t0101*(4.36183602E-01 + _t0101*(-1.20167598E-01 + 9.37298000E-01*_t0101)))*_TMP32;
            _c0081.x = _TMP15.x*(_TMP19 - _TMP20);
            _TMP29 = abs(_x10081);
            _t0115 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP29);
            _x0119 = -_x10081*_x10081*5.00000000E-01;
            _TMP118 = pow(2.71828198E+00, _x0119);
            _TMP28 = inversesqrt(6.28318548E+00);
            _TMP31 = 1.00000000E+00/_TMP28;
            _val0127 = float((_x10081 > 0.00000000E+00));
            _TMP32 = _val0127 - float((_x10081 < 0.00000000E+00));
            _TMP21 = (5.00000000E-01 - (_TMP118/_TMP31)*_t0115*(4.36183602E-01 + _t0115*(-1.20167598E-01 + 9.37298000E-01*_t0115)))*_TMP32;
            _TMP29 = abs(_x20081);
            _t0129 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP29);
            _x0133 = -_x20081*_x20081*5.00000000E-01;
            _TMP132 = pow(2.71828198E+00, _x0133);
            _TMP28 = inversesqrt(6.28318548E+00);
            _TMP31 = 1.00000000E+00/_TMP28;
            _val0141 = float((_x20081 > 0.00000000E+00));
            _TMP32 = _val0141 - float((_x20081 < 0.00000000E+00));
            _TMP22 = (5.00000000E-01 - (_TMP132/_TMP31)*_t0129*(4.36183602E-01 + _t0129*(-1.20167598E-01 + 9.37298000E-01*_t0129)))*_TMP32;
            _c0081.y = _TMP15.y*(_TMP21 - _TMP22);
            _TMP29 = abs(_x10081);
            _t0143 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP29);
            _x0147 = -_x10081*_x10081*5.00000000E-01;
            _TMP146 = pow(2.71828198E+00, _x0147);
            _TMP28 = inversesqrt(6.28318548E+00);
            _TMP31 = 1.00000000E+00/_TMP28;
            _val0155 = float((_x10081 > 0.00000000E+00));
            _TMP32 = _val0155 - float((_x10081 < 0.00000000E+00));
            _TMP23 = (5.00000000E-01 - (_TMP146/_TMP31)*_t0143*(4.36183602E-01 + _t0143*(-1.20167598E-01 + 9.37298000E-01*_t0143)))*_TMP32;
            _TMP29 = abs(_x20081);
            _t0157 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP29);
            _x0161 = -_x20081*_x20081*5.00000000E-01;
            _TMP160 = pow(2.71828198E+00, _x0161);
            _TMP28 = inversesqrt(6.28318548E+00);
            _TMP31 = 1.00000000E+00/_TMP28;
            _val0169 = float((_x20081 > 0.00000000E+00));
            _TMP32 = _val0169 - float((_x20081 < 0.00000000E+00));
            _TMP24 = (5.00000000E-01 - (_TMP160/_TMP31)*_t0157*(4.36183602E-01 + _t0157*(-1.20167598E-01 + 9.37298000E-01*_t0157)))*_TMP32;
            _c0081.z = _TMP15.z*(_TMP23 - _TMP24);
            _c0081 = _c0081*(_IN2._output_size.y/_IN2._video_size.y);
            _tempColor = _tempColor + _c0081;
        } // end for
    } // end if
    _tempColor = _tempColor - vec3(_blackLevel, _blackLevel, _blackLevel);
    _tempColor = _tempColor*(_contrast/vec3(1.00000000E+00 - _blackLevel, 1.00000000E+00 - _blackLevel, 1.00000000E+00 - _blackLevel));
    _TMP25 = pow(_tempColor.x, _gamma);
    _TMP26 = pow(_tempColor.y, _gamma);
    _TMP27 = pow(_tempColor.z, _gamma);
    _tempColor = vec3(_TMP25, _TMP26, _TMP27);
    _ret_0 = vec4(_tempColor.x, _tempColor.y, _tempColor.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
