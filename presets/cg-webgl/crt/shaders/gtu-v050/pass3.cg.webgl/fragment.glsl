// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/gtu-v050 -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/gtu-v050/pass3.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic noScanlines
//semantic tvVerticalResolution
//semantic blackLevel
//semantic contrast
//semantic compositeConnection
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size2 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size2 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float noScanlines :  : _noScanlines : -1 : 1
//var float tvVerticalResolution :  : _tvVerticalResolution : -1 : 1
//var float blackLevel :  : _blackLevel : -1 : 1
//var float contrast :  : _contrast : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size2;
    vec2 _texture_size1;
    vec2 _output_size2;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size3;
    vec2 _texture_size2;
    vec2 _output_size3;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size4;
    vec2 _texture_size3;
    vec2 _output_size4;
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
float _TMP19;
float _TMP18;
float _TMP29;
float _TMP28;
float _TMP25;
float _TMP26;
float _TMP17;
float _TMP16;
float _TMP15;
float _TMP14;
float _TMP13;
vec4 _TMP4;
float _TMP3;
float _TMP12;
float _TMP10;
float _TMP9;
float _TMP7;
float _TMP11;
float _TMP24;
float _TMP23;
float _TMP22;
float _TMP8;
float _TMP21;
float _TMP20;
vec4 _TMP2;
float _TMP6;
uniform input _IN1;
vec2 _offset0041;
vec3 _tempColor0041;
float _range0041;
float _i0041;
vec2 _x0043;
float _v0045;
float _x0047;
vec2 _c0049;
float _x0051;
float _b0051;
float _a0057;
float _b0057;
float _a0063;
float _b0063;
float _a0071;
float _b0071;
float _b0073;
float _a0079;
float _b0079;
float _b0081;
vec2 _c0085;
float _temp0087;
float _rrr0087;
float _x10087;
float _x0087;
float _x20087;
vec3 _c0087;
float _t0093;
float _TMP96;
float _x0097;
float _val0105;
float _t0107;
float _TMP110;
float _x0111;
float _val0119;
float _t0121;
float _TMP124;
float _x0125;
float _val0133;
float _t0135;
float _TMP138;
float _x0139;
float _val0147;
float _t0149;
float _TMP152;
float _x0153;
float _val0161;
float _t0163;
float _TMP166;
float _x0167;
float _val0175;
uniform float _noScanlines;
uniform float _tvVerticalResolution;
uniform float _blackLevel;
uniform float _contrast;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0043 = gl_TexCoord[0].xy*_IN1._texture_size1.xy - 5.00000000E-01;
    _offset0041 = fract(_x0043);
    _tempColor0041 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _v0045 = 5.00000000E-01 + _IN1._video_size2.y/_tvVerticalResolution;
    _x0047 = -_v0045;
    _TMP6 = floor(_x0047);
    _range0041 = -_TMP6;
    if (bool(_noScanlines)) { // if begin
        _i0041 = -_range0041;
        for (; _i0041 < _range0041 + 2.00000000E+00; _i0041 = _i0041 + 1.00000000E+00) { // for begin
            _c0049 = vec2(gl_TexCoord[0].x, gl_TexCoord[0].y - (_offset0041.y - _i0041)/_IN1._texture_size1.y);
            _TMP2 = texture2D(_decal, _c0049);
            _x0051 = _offset0041.y - _i0041;
            _b0051 = _tvVerticalResolution/_IN1._video_size2.y;
            _TMP20 = abs(_x0051);
            _a0057 = _TMP20 + 5.00000000E-01;
            _b0057 = 1.00000000E+00/_b0051;
            _TMP21 = min(_a0057, _b0057);
            _TMP7 = 3.14159274E+00*_b0051*_TMP21;
            _TMP20 = abs(_x0051);
            _a0063 = _TMP20 + 5.00000000E-01;
            _b0063 = 1.00000000E+00/_b0051;
            _TMP21 = min(_a0063, _b0063);
            _TMP8 = 3.14159274E+00*_b0051*_TMP21;
            _TMP9 = sin(_TMP8);
            _TMP22 = abs(_x0051);
            _a0071 = _TMP22 - 5.00000000E-01;
            _b0071 = -1.00000000E+00/_b0051;
            _TMP23 = max(_a0071, _b0071);
            _b0073 = 1.00000000E+00/_b0051;
            _TMP24 = min(_TMP23, _b0073);
            _TMP10 = 3.14159274E+00*_b0051*_TMP24;
            _TMP22 = abs(_x0051);
            _a0079 = _TMP22 - 5.00000000E-01;
            _b0079 = -1.00000000E+00/_b0051;
            _TMP23 = max(_a0079, _b0079);
            _b0081 = 1.00000000E+00/_b0051;
            _TMP24 = min(_TMP23, _b0081);
            _TMP11 = 3.14159274E+00*_b0051*_TMP24;
            _TMP12 = sin(_TMP11);
            _TMP3 = (((_TMP7 + _TMP9) - _TMP10) - _TMP12)/6.28318548E+00;
            _tempColor0041 = _tempColor0041 + _TMP2.xyz*_TMP3;
        } // end for
    } else {
        _i0041 = -_range0041;
        for (; _i0041 < _range0041 + 2.00000000E+00; _i0041 = _i0041 + 1.00000000E+00) { // for begin
            _c0085 = vec2(gl_TexCoord[0].x, gl_TexCoord[0].y - (_offset0041.y - _i0041)/_IN1._texture_size1.y);
            _TMP4 = texture2D(_decal, _c0085);
            _x0087 = _offset0041.y - _i0041;
            _TMP25 = inversesqrt(6.28318548E+00);
            _TMP13 = 1.00000000E+00/_TMP25;
            _temp0087 = _TMP13*(_tvVerticalResolution/_IN1._video_size2.y);
            _rrr0087 = 5.00000000E-01*(_IN1._video_size2.y/_IN1._output_size2.y);
            _x10087 = (_x0087 + _rrr0087)*_temp0087;
            _x20087 = (_x0087 - _rrr0087)*_temp0087;
            _TMP26 = abs(_x10087);
            _t0093 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP26);
            _x0097 = -_x10087*_x10087*5.00000000E-01;
            _TMP96 = pow(2.71828198E+00, _x0097);
            _TMP25 = inversesqrt(6.28318548E+00);
            _TMP28 = 1.00000000E+00/_TMP25;
            _val0105 = float((_x10087 > 0.00000000E+00));
            _TMP29 = _val0105 - float((_x10087 < 0.00000000E+00));
            _TMP14 = (5.00000000E-01 - (_TMP96/_TMP28)*_t0093*(4.36183602E-01 + _t0093*(-1.20167598E-01 + 9.37298000E-01*_t0093)))*_TMP29;
            _TMP26 = abs(_x20087);
            _t0107 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP26);
            _x0111 = -_x20087*_x20087*5.00000000E-01;
            _TMP110 = pow(2.71828198E+00, _x0111);
            _TMP25 = inversesqrt(6.28318548E+00);
            _TMP28 = 1.00000000E+00/_TMP25;
            _val0119 = float((_x20087 > 0.00000000E+00));
            _TMP29 = _val0119 - float((_x20087 < 0.00000000E+00));
            _TMP15 = (5.00000000E-01 - (_TMP110/_TMP28)*_t0107*(4.36183602E-01 + _t0107*(-1.20167598E-01 + 9.37298000E-01*_t0107)))*_TMP29;
            _c0087.x = _TMP4.x*(_TMP14 - _TMP15);
            _TMP26 = abs(_x10087);
            _t0121 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP26);
            _x0125 = -_x10087*_x10087*5.00000000E-01;
            _TMP124 = pow(2.71828198E+00, _x0125);
            _TMP25 = inversesqrt(6.28318548E+00);
            _TMP28 = 1.00000000E+00/_TMP25;
            _val0133 = float((_x10087 > 0.00000000E+00));
            _TMP29 = _val0133 - float((_x10087 < 0.00000000E+00));
            _TMP16 = (5.00000000E-01 - (_TMP124/_TMP28)*_t0121*(4.36183602E-01 + _t0121*(-1.20167598E-01 + 9.37298000E-01*_t0121)))*_TMP29;
            _TMP26 = abs(_x20087);
            _t0135 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP26);
            _x0139 = -_x20087*_x20087*5.00000000E-01;
            _TMP138 = pow(2.71828198E+00, _x0139);
            _TMP25 = inversesqrt(6.28318548E+00);
            _TMP28 = 1.00000000E+00/_TMP25;
            _val0147 = float((_x20087 > 0.00000000E+00));
            _TMP29 = _val0147 - float((_x20087 < 0.00000000E+00));
            _TMP17 = (5.00000000E-01 - (_TMP138/_TMP28)*_t0135*(4.36183602E-01 + _t0135*(-1.20167598E-01 + 9.37298000E-01*_t0135)))*_TMP29;
            _c0087.y = _TMP4.y*(_TMP16 - _TMP17);
            _TMP26 = abs(_x10087);
            _t0149 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP26);
            _x0153 = -_x10087*_x10087*5.00000000E-01;
            _TMP152 = pow(2.71828198E+00, _x0153);
            _TMP25 = inversesqrt(6.28318548E+00);
            _TMP28 = 1.00000000E+00/_TMP25;
            _val0161 = float((_x10087 > 0.00000000E+00));
            _TMP29 = _val0161 - float((_x10087 < 0.00000000E+00));
            _TMP18 = (5.00000000E-01 - (_TMP152/_TMP28)*_t0149*(4.36183602E-01 + _t0149*(-1.20167598E-01 + 9.37298000E-01*_t0149)))*_TMP29;
            _TMP26 = abs(_x20087);
            _t0163 = 1.00000000E+00/(1.00000000E+00 + 3.32670003E-01*_TMP26);
            _x0167 = -_x20087*_x20087*5.00000000E-01;
            _TMP166 = pow(2.71828198E+00, _x0167);
            _TMP25 = inversesqrt(6.28318548E+00);
            _TMP28 = 1.00000000E+00/_TMP25;
            _val0175 = float((_x20087 > 0.00000000E+00));
            _TMP29 = _val0175 - float((_x20087 < 0.00000000E+00));
            _TMP19 = (5.00000000E-01 - (_TMP166/_TMP28)*_t0163*(4.36183602E-01 + _t0163*(-1.20167598E-01 + 9.37298000E-01*_t0163)))*_TMP29;
            _c0087.z = _TMP4.z*(_TMP18 - _TMP19);
            _c0087 = _c0087*(_IN1._output_size2.y/_IN1._video_size2.y);
            _tempColor0041 = _tempColor0041 + _c0087;
        } // end for
    } // end if
    _tempColor0041 = _tempColor0041 - vec3(_blackLevel, _blackLevel, _blackLevel);
    _tempColor0041 = _tempColor0041*(_contrast/vec3(1.00000000E+00 - _blackLevel, 1.00000000E+00 - _blackLevel, 1.00000000E+00 - _blackLevel));
    _ret_0 = vec4(_tempColor0041.x, _tempColor0041.y, _tempColor0041.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
