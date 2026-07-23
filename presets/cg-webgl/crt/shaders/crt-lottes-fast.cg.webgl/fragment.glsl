// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-lottes-fast.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic CRT_GAMMA
//semantic SCANLINE_THINNESS
//semantic SCAN_BLUR
//semantic MASK_INTENSITY
//semantic CURVATURE
//semantic CORNER
//semantic MASK
//semantic TRINITRON_CURVE
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float CRT_GAMMA :  : _CRT_GAMMA : -1 : 1
//var float SCANLINE_THINNESS :  : _SCANLINE_THINNESS : -1 : 1
//var float SCAN_BLUR :  : _SCAN_BLUR : -1 : 1
//var float MASK_INTENSITY :  : _MASK_INTENSITY : -1 : 1
//var float CURVATURE :  : _CURVATURE : -1 : 1
//var float CORNER :  : _CORNER : -1 : 1
//var float MASK :  : _MASK : -1 : 1
//var float TRINITRON_CURVE :  : _TRINITRON_CURVE : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float VOUT.angle : $vin.TEXCOORD1 :  : 0 : 0
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord1;
    float _angle;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP1;
float _TMP13;
float _TMP12;
float _TMP20;
float _TMP21;
float _TMP19;
float _TMP18;
float _TMP17;
float _TMP16;
float _TMP9;
float _TMP8;
float _TMP7;
float _TMP6;
vec4 _TMP15;
float _TMP24;
float _TMP23;
float _TMP26;
float _TMP5;
float _TMP4;
float _TMP22;
uniform input _IN1;
vec2 _warp_factor0041;
vec4 _final0041;
float _mask0043;
float _midOut0043;
float _thin0043;
float _pMidIn0043;
vec4 _ret0043;
vec2 _pos0047;
vec2 _ipos0047;
vec2 _twoDivOutputSize0047;
float _vin0047;
vec2 _halfInputSize0047;
float _y00047;
float _x00047;
vec2 _p0047;
vec2 _rcpInputSize0047;
float _off0047;
float _thin0047;
float _scanA0047;
float _scanB0047;
float _off00047;
float _off10047;
float _off20047;
float _off30047;
float _pix00047;
float _blur0047;
float _pix10047;
float _pix20047;
float _pix30047;
float _pixT0047;
vec3 _color0047;
float _mask0047;
float _peak0047;
vec3 _ratio0047;
float _x0049;
float _TMP50;
float _x0057;
float _TMP58;
float _x0065;
float _TMP66;
float _x0073;
float _x0075;
vec3 _TMP76;
vec2 _uv0077;
float _x0085;
float _x0089;
float _x0093;
vec3 _TMP94;
vec2 _uv0095;
float _x0103;
float _x0107;
float _x0111;
vec3 _TMP112;
vec2 _uv0113;
float _x0121;
float _x0125;
float _x0129;
vec3 _TMP130;
vec2 _uv0131;
float _x0139;
float _x0143;
float _x0147;
vec3 _TMP148;
vec2 _uv0149;
float _x0157;
float _x0161;
float _x0165;
vec3 _TMP166;
vec2 _uv0167;
float _x0175;
float _x0179;
float _x0183;
vec3 _TMP184;
vec2 _uv0185;
float _x0193;
float _x0197;
float _x0201;
vec3 _TMP202;
vec2 _uv0203;
float _x0211;
float _x0215;
float _x0219;
float _b0221;
float _a0223;
float _b0225;
float _a0227;
float _x0229;
float _x0231;
float _x0233;
float _x0235;
vec3 _TMP236;
vec3 _m10237;
float _x10237;
vec2 _pos0237;
vec3 _m20237;
float _x20237;
vec3 _m30237;
float _x30237;
bool _TMP238;
float _x0240;
float _x0242;
float _x0244;
float _TMP245;
uniform float _CRT_GAMMA;
uniform float _SCANLINE_THINNESS;
uniform float _SCAN_BLUR;
uniform float _MASK_INTENSITY;
uniform float _CURVATURE;
uniform float _CORNER;
uniform float _MASK;
uniform float _TRINITRON_CURVE;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _warp_factor0041.y = 7.50000000E-01*_CURVATURE;
    _warp_factor0041.x = _CURVATURE*(1.00000000E+00 - _TRINITRON_CURVE);
    _thin0043 = 5.00000000E-01 + 5.00000000E-01*_SCANLINE_THINNESS;
    _mask0043 = 1.00000000E+00 - _MASK_INTENSITY;
    if (_MASK == 0.00000000E+00) { // if begin
        _mask0043 = 1.00000000E+00;
    } // end if
    if (_MASK == 1.00000000E+00) { // if begin
        _mask0043 = 5.00000000E-01 + _mask0043*5.00000000E-01;
    } // end if
    _midOut0043 = 1.80000007E-01/((1.50000000E+00 - _thin0043)*(5.00000000E-01*_mask0043 + 5.00000000E-01));
    _pMidIn0043 = pow(1.80000007E-01, 1.00000000E+00);
    _ret0043.y = (-_pMidIn0043 + _midOut0043)/((1.00000000E+00 - _pMidIn0043)*_midOut0043);
    _ret0043.z = (-_pMidIn0043*_midOut0043 + _pMidIn0043)/(_midOut0043*-_pMidIn0043 + _midOut0043);
    _ipos0047 = gl_TexCoord[0].xy*_IN1._output_size.xy*(_IN1._texture_size.xy/_IN1._video_size.xy);
    _halfInputSize0047 = _IN1._video_size.xy*vec2( 5.00000000E-01, 5.00000000E-01);
    _rcpInputSize0047 = 1.00000000E+00/_IN1._video_size.xy;
    _twoDivOutputSize0047 = 2.00000000E+00/_IN1._output_size.xy;
    _thin0047 = 5.00000000E-01 + 5.00000000E-01*_SCANLINE_THINNESS;
    _blur0047 = -_SCAN_BLUR;
    _mask0047 = 1.00000000E+00 - _MASK_INTENSITY;
    _pos0047 = _ipos0047*_twoDivOutputSize0047 - vec2( 1.00000000E+00, 1.00000000E+00);
    _pos0047 = _pos0047*vec2(1.00000000E+00 + _pos0047.y*_pos0047.y*_warp_factor0041.x, 1.00000000E+00 + _pos0047.x*_pos0047.x*_warp_factor0041.y);
    _x0049 = _pos0047.x*_pos0047.x;
    _TMP22 = min(1.00000000E+00, _x0049);
    _TMP50 = max(0.00000000E+00, _TMP22);
    _x0057 = _pos0047.y*_pos0047.y;
    _TMP22 = min(1.00000000E+00, _x0057);
    _TMP58 = max(0.00000000E+00, _TMP22);
    _vin0047 = (1.00000000E+00 - (1.00000000E+00 - _TMP50)*(1.00000000E+00 - _TMP58))*(9.98000026E-01 + 1.00000005E-03*_CORNER);
    _x0065 = -_vin0047*_IN1._video_size.y + _IN1._video_size.y;
    _TMP22 = min(1.00000000E+00, _x0065);
    _TMP66 = max(0.00000000E+00, _TMP22);
    _pos0047 = _pos0047*_halfInputSize0047 + _halfInputSize0047;
    _x0073 = _pos0047.y - 5.00000000E-01;
    _TMP4 = floor(_x0073);
    _y00047 = _TMP4 + 5.00000000E-01;
    _x0075 = _pos0047.x - 1.50000000E+00;
    _TMP5 = floor(_x0075);
    _x00047 = _TMP5 + 5.00000000E-01;
    _p0047 = vec2(_x00047*_rcpInputSize0047.x, _y00047*_rcpInputSize0047.y);
    _uv0077 = _p0047*(vec2(_IN1._video_size.x, _IN1._video_size.y)/_IN1._texture_size.xy);
    _TMP15 = texture2D(_decal, _uv0077.xy);
    if (_TMP15.x <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.x*7.73993805E-02;
    } else {
        _x0085 = _TMP15.x*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0085, _CRT_GAMMA);
    } // end if
    _TMP23 = _TMP26;
    if (_TMP15.y <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.y*7.73993805E-02;
    } else {
        _x0089 = _TMP15.y*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0089, _CRT_GAMMA);
    } // end if
    _TMP24 = _TMP26;
    if (_TMP15.z <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.z*7.73993805E-02;
    } else {
        _x0093 = _TMP15.z*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0093, _CRT_GAMMA);
    } // end if
    _TMP76 = vec3(_TMP23, _TMP24, _TMP26);
    _p0047.x = _p0047.x + _rcpInputSize0047.x;
    _uv0095 = _p0047*(vec2(_IN1._video_size.x, _IN1._video_size.y)/_IN1._texture_size.xy);
    _TMP15 = texture2D(_decal, _uv0095.xy);
    if (_TMP15.x <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.x*7.73993805E-02;
    } else {
        _x0103 = _TMP15.x*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0103, _CRT_GAMMA);
    } // end if
    _TMP23 = _TMP26;
    if (_TMP15.y <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.y*7.73993805E-02;
    } else {
        _x0107 = _TMP15.y*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0107, _CRT_GAMMA);
    } // end if
    _TMP24 = _TMP26;
    if (_TMP15.z <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.z*7.73993805E-02;
    } else {
        _x0111 = _TMP15.z*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0111, _CRT_GAMMA);
    } // end if
    _TMP94 = vec3(_TMP23, _TMP24, _TMP26);
    _p0047.x = _p0047.x + _rcpInputSize0047.x;
    _uv0113 = _p0047*(vec2(_IN1._video_size.x, _IN1._video_size.y)/_IN1._texture_size.xy);
    _TMP15 = texture2D(_decal, _uv0113.xy);
    if (_TMP15.x <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.x*7.73993805E-02;
    } else {
        _x0121 = _TMP15.x*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0121, _CRT_GAMMA);
    } // end if
    _TMP23 = _TMP26;
    if (_TMP15.y <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.y*7.73993805E-02;
    } else {
        _x0125 = _TMP15.y*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0125, _CRT_GAMMA);
    } // end if
    _TMP24 = _TMP26;
    if (_TMP15.z <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.z*7.73993805E-02;
    } else {
        _x0129 = _TMP15.z*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0129, _CRT_GAMMA);
    } // end if
    _TMP112 = vec3(_TMP23, _TMP24, _TMP26);
    _p0047.x = _p0047.x + _rcpInputSize0047.x;
    _uv0131 = _p0047*(vec2(_IN1._video_size.x, _IN1._video_size.y)/_IN1._texture_size.xy);
    _TMP15 = texture2D(_decal, _uv0131.xy);
    if (_TMP15.x <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.x*7.73993805E-02;
    } else {
        _x0139 = _TMP15.x*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0139, _CRT_GAMMA);
    } // end if
    _TMP23 = _TMP26;
    if (_TMP15.y <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.y*7.73993805E-02;
    } else {
        _x0143 = _TMP15.y*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0143, _CRT_GAMMA);
    } // end if
    _TMP24 = _TMP26;
    if (_TMP15.z <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.z*7.73993805E-02;
    } else {
        _x0147 = _TMP15.z*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0147, _CRT_GAMMA);
    } // end if
    _TMP130 = vec3(_TMP23, _TMP24, _TMP26);
    _p0047.y = _p0047.y + _rcpInputSize0047.y;
    _uv0149 = _p0047*(vec2(_IN1._video_size.x, _IN1._video_size.y)/_IN1._texture_size.xy);
    _TMP15 = texture2D(_decal, _uv0149.xy);
    if (_TMP15.x <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.x*7.73993805E-02;
    } else {
        _x0157 = _TMP15.x*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0157, _CRT_GAMMA);
    } // end if
    _TMP23 = _TMP26;
    if (_TMP15.y <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.y*7.73993805E-02;
    } else {
        _x0161 = _TMP15.y*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0161, _CRT_GAMMA);
    } // end if
    _TMP24 = _TMP26;
    if (_TMP15.z <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.z*7.73993805E-02;
    } else {
        _x0165 = _TMP15.z*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0165, _CRT_GAMMA);
    } // end if
    _TMP148 = vec3(_TMP23, _TMP24, _TMP26);
    _p0047.x = _p0047.x - _rcpInputSize0047.x;
    _uv0167 = _p0047*(vec2(_IN1._video_size.x, _IN1._video_size.y)/_IN1._texture_size.xy);
    _TMP15 = texture2D(_decal, _uv0167.xy);
    if (_TMP15.x <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.x*7.73993805E-02;
    } else {
        _x0175 = _TMP15.x*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0175, _CRT_GAMMA);
    } // end if
    _TMP23 = _TMP26;
    if (_TMP15.y <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.y*7.73993805E-02;
    } else {
        _x0179 = _TMP15.y*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0179, _CRT_GAMMA);
    } // end if
    _TMP24 = _TMP26;
    if (_TMP15.z <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.z*7.73993805E-02;
    } else {
        _x0183 = _TMP15.z*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0183, _CRT_GAMMA);
    } // end if
    _TMP166 = vec3(_TMP23, _TMP24, _TMP26);
    _p0047.x = _p0047.x - _rcpInputSize0047.x;
    _uv0185 = _p0047*(vec2(_IN1._video_size.x, _IN1._video_size.y)/_IN1._texture_size.xy);
    _TMP15 = texture2D(_decal, _uv0185.xy);
    if (_TMP15.x <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.x*7.73993805E-02;
    } else {
        _x0193 = _TMP15.x*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0193, _CRT_GAMMA);
    } // end if
    _TMP23 = _TMP26;
    if (_TMP15.y <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.y*7.73993805E-02;
    } else {
        _x0197 = _TMP15.y*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0197, _CRT_GAMMA);
    } // end if
    _TMP24 = _TMP26;
    if (_TMP15.z <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.z*7.73993805E-02;
    } else {
        _x0201 = _TMP15.z*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0201, _CRT_GAMMA);
    } // end if
    _TMP184 = vec3(_TMP23, _TMP24, _TMP26);
    _p0047.x = _p0047.x - _rcpInputSize0047.x;
    _uv0203 = _p0047*(vec2(_IN1._video_size.x, _IN1._video_size.y)/_IN1._texture_size.xy);
    _TMP15 = texture2D(_decal, _uv0203.xy);
    if (_TMP15.x <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.x*7.73993805E-02;
    } else {
        _x0211 = _TMP15.x*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0211, _CRT_GAMMA);
    } // end if
    _TMP23 = _TMP26;
    if (_TMP15.y <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.y*7.73993805E-02;
    } else {
        _x0215 = _TMP15.y*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0215, _CRT_GAMMA);
    } // end if
    _TMP24 = _TMP26;
    if (_TMP15.z <= 4.04499993E-02) { // if begin
        _TMP26 = _TMP15.z*7.73993805E-02;
    } else {
        _x0219 = _TMP15.z*9.47867334E-01 + 5.21327034E-02;
        _TMP26 = pow(_x0219, _CRT_GAMMA);
    } // end if
    _TMP202 = vec3(_TMP23, _TMP24, _TMP26);
    _off0047 = _pos0047.y - _y00047;
    _b0221 = _off0047*_thin0047;
    _TMP6 = min(5.00000000E-01, _b0221);
    _a0223 = _TMP6*6.28318548E+00;
    _TMP7 = cos(_a0223);
    _scanA0047 = _TMP7*5.00000000E-01 + 5.00000000E-01;
    _b0225 = -_off0047*_thin0047 + _thin0047;
    _TMP8 = min(5.00000000E-01, _b0225);
    _a0227 = _TMP8*6.28318548E+00;
    _TMP9 = cos(_a0227);
    _scanB0047 = _TMP9*5.00000000E-01 + 5.00000000E-01;
    _off00047 = _pos0047.x - _x00047;
    _off10047 = _off00047 - 1.00000000E+00;
    _off20047 = _off00047 - 2.00000000E+00;
    _off30047 = _off00047 - 3.00000000E+00;
    _x0229 = _blur0047*_off00047*_off00047;
    _pix00047 = exp2(_x0229);
    _x0231 = _blur0047*_off10047*_off10047;
    _pix10047 = exp2(_x0231);
    _x0233 = _blur0047*_off20047*_off20047;
    _pix20047 = exp2(_x0233);
    _x0235 = _blur0047*_off30047*_off30047;
    _pix30047 = exp2(_x0235);
    _pixT0047 = 1.00000000E+00/(_pix00047 + _pix10047 + _pix20047 + _pix30047);
    _pixT0047 = _pixT0047*_TMP66;
    _scanA0047 = _scanA0047*_pixT0047;
    _scanB0047 = _scanB0047*_pixT0047;
    _color0047 = (_TMP76*_pix00047 + _TMP94*_pix10047 + _TMP112*_pix20047 + _TMP130*_pix30047)*_scanA0047 + (_TMP202*_pix00047 + _TMP184*_pix10047 + _TMP166*_pix20047 + _TMP148*_pix30047)*_scanB0047;
    _TMP238 = true;
    if (_MASK == 2.00000000E+00) { // if begin
        _m10237 = vec3(_mask0047, _mask0047, _mask0047);
        _x0240 = _ipos0047.x*3.33333343E-01;
        _x10237 = fract(_x0240);
        if (_x10237 < 3.33333343E-01) { // if begin
            _m10237.x = 1.00000000E+00;
        } else {
            if (_x10237 < 6.66666687E-01) { // if begin
                _m10237.y = 1.00000000E+00;
            } else {
                _m10237.z = 1.00000000E+00;
            } // end if
        } // end if
        _TMP236 = _m10237;
        _TMP238 = false;
    } // end if
    if (_TMP238) { // if begin
        if (_MASK == 1.00000000E+00) { // if begin
            _m20237 = vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00);
            _x0242 = _ipos0047.x*3.33333343E-01;
            _x20237 = fract(_x0242);
            if (_x20237 < 3.33333343E-01) { // if begin
                _m20237.x = _mask0047;
            } else {
                if (_x20237 < 6.66666687E-01) { // if begin
                    _m20237.y = _mask0047;
                } else {
                    _m20237.z = _mask0047;
                } // end if
            } // end if
            _TMP236 = _m20237;
            _TMP238 = false;
        } // end if
        if (_TMP238) { // if begin
            if (_MASK == 0.00000000E+00) { // if begin
                _TMP236 = vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00);
                _TMP238 = false;
            } // end if
            if (_TMP238) { // if begin
                if (_MASK == 3.00000000E+00) { // if begin
                    _pos0237.x = _ipos0047.x + _ipos0047.y*2.99990010E+00;
                    _m30237 = vec3(_mask0047, _mask0047, _mask0047);
                    _x0244 = _pos0237.x*1.66666672E-01;
                    _x30237 = fract(_x0244);
                    if (_x30237 < 3.33333343E-01) { // if begin
                        _m30237.x = 1.00000000E+00;
                    } else {
                        if (_x30237 < 6.66666687E-01) { // if begin
                            _m30237.y = 1.00000000E+00;
                        } else {
                            _m30237.z = 1.00000000E+00;
                        } // end if
                    } // end if
                    _TMP236 = _m30237;
                } // end if
            } // end if
        } // end if
    } // end if
    _color0047 = _color0047*_TMP236;
    _TMP16 = max(_color0047.y, _color0047.z);
    _TMP245 = max(_color0047.x, _TMP16);
    _peak0047 = max(5.96046448E-08, _TMP245);
    _ratio0047 = _color0047*(1.00000000E+00/_peak0047);
    _peak0047 = pow(_peak0047, 1.00000000E+00);
    _peak0047 = _peak0047*(1.00000000E+00/(_peak0047*_ret0043.y + _ret0043.z));
    _TMP17 = pow(_ratio0047.x, 1.00000000E+00);
    _TMP18 = pow(_ratio0047.y, 1.00000000E+00);
    _TMP19 = pow(_ratio0047.z, 1.00000000E+00);
    _ratio0047 = vec3(_TMP17, _TMP18, _TMP19);
    _final0041.xyz = _ratio0047*_peak0047;
    if (_final0041.x < 3.13080009E-03) { // if begin
        _TMP20 = _final0041.x*1.29200001E+01;
    } else {
        _TMP21 = pow(_final0041.x, 4.16660011E-01);
        _TMP20 = 1.05499995E+00*_TMP21 - 5.49999997E-02;
    } // end if
    _TMP12 = _TMP20;
    if (_final0041.y < 3.13080009E-03) { // if begin
        _TMP20 = _final0041.y*1.29200001E+01;
    } else {
        _TMP21 = pow(_final0041.y, 4.16660011E-01);
        _TMP20 = 1.05499995E+00*_TMP21 - 5.49999997E-02;
    } // end if
    _TMP13 = _TMP20;
    if (_final0041.z < 3.13080009E-03) { // if begin
        _TMP20 = _final0041.z*1.29200001E+01;
    } else {
        _TMP21 = pow(_final0041.z, 4.16660011E-01);
        _TMP20 = 1.05499995E+00*_TMP21 - 5.49999997E-02;
    } // end if
    _TMP1 = vec3(_TMP12, _TMP13, _TMP20);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
