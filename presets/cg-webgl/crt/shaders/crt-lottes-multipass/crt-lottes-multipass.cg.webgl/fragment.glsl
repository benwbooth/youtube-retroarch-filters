// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-lottes-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-lottes-multipass/crt-lottes-multipass.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.IN
//semantic main_fragment.PASSPREV
//semantic main_fragment.PASSPREV1
//semantic main_fragment.PASSPREV2
//semantic main_fragment.PASSPREV3
//semantic main_fragment.PASSPREV4
//semantic main_fragment.PASSPREV5
//semantic main_fragment.PASSPREV6
//semantic main_fragment.PASSPREV7
//semantic main_fragment.PASSPREV8
//semantic hardScan
//semantic warpX
//semantic warpY
//semantic maskDark
//semantic maskLight
//semantic shadowMask
//semantic brightboost
//semantic hardBloomScan
//semantic hardBloomPix
//semantic bloomAmount
//semantic shape
//semantic IN_global
//semantic s3minus1_global
//semantic s3plus1_global
//semantic s5minus2_global
//semantic s5_global
//semantic s5plus2_global
//semantic s7minus1_global
//semantic s7_global
//semantic s7plus1_global
//var float2 IN.video_size :  : _IN1._video_size : 2 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  : _IN1._output_size : 2 : 1
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float2 PASSPREV1.video_size :  :  : 4 : 0
//var float2 PASSPREV1.texture_size :  :  : 4 : 0
//var float2 PASSPREV1.output_size :  :  : 4 : 0
//var sampler2D PASSPREV1.texture :  : _PASSPREV1 : 4 : 1
//var float2 PASSPREV2.video_size :  :  : 5 : 0
//var float2 PASSPREV2.texture_size :  :  : 5 : 0
//var float2 PASSPREV2.output_size :  :  : 5 : 0
//var sampler2D PASSPREV2.texture :  : _PASSPREV2 : 5 : 1
//var float2 PASSPREV3.video_size :  :  : 6 : 0
//var float2 PASSPREV3.texture_size :  :  : 6 : 0
//var float2 PASSPREV3.output_size :  :  : 6 : 0
//var sampler2D PASSPREV3.texture :  : _PASSPREV3 : 6 : 1
//var float2 PASSPREV4.video_size :  :  : 7 : 0
//var float2 PASSPREV4.texture_size :  :  : 7 : 0
//var float2 PASSPREV4.output_size :  :  : 7 : 0
//var sampler2D PASSPREV4.texture :  : _PASSPREV4 : 7 : 1
//var float2 PASSPREV5.video_size :  :  : 8 : 0
//var float2 PASSPREV5.texture_size :  :  : 8 : 0
//var float2 PASSPREV5.output_size :  :  : 8 : 0
//var sampler2D PASSPREV5.texture :  : _PASSPREV5 : 8 : 1
//var float2 PASSPREV6.video_size :  :  : 9 : 0
//var float2 PASSPREV6.texture_size :  :  : 9 : 0
//var float2 PASSPREV6.output_size :  :  : 9 : 0
//var sampler2D PASSPREV6.texture :  : _PASSPREV6 : 9 : 1
//var float2 PASSPREV7.video_size :  :  : 10 : 0
//var float2 PASSPREV7.texture_size :  :  : 10 : 0
//var float2 PASSPREV7.output_size :  :  : 10 : 0
//var sampler2D PASSPREV7.texture :  : _PASSPREV7 : 10 : 1
//var float2 PASSPREV8.video_size :  :  : 11 : 0
//var float2 PASSPREV8.texture_size :  :  : 11 : 0
//var float2 PASSPREV8.output_size :  :  : 11 : 0
//var sampler2D PASSPREV8.texture :  : _PASSPREV8 : 11 : 1
//var float hardScan :  : _hardScan : -1 : 1
//var float warpX :  : _warpX : -1 : 1
//var float warpY :  : _warpY : -1 : 1
//var float maskDark :  : _maskDark : -1 : 1
//var float maskLight :  : _maskLight : -1 : 1
//var float shadowMask :  : _shadowMask : -1 : 1
//var float brightboost :  : _brightboost : -1 : 1
//var float hardBloomScan :  : _hardBloomScan : -1 : 1
//var float bloomAmount :  : _bloomAmount : -1 : 1
//var float shape :  : _shape : -1 : 1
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

struct prev {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    sampler2D _texture;
};

vec4 _ret_0;
vec3 _TMP4;
float _TMP16;
float _TMP15;
float _TMP20;
float _TMP21;
vec2 _TMP2;
vec3 _TMP1;
float _TMP24;
float _TMP23;
vec2 _TMP19;
vec2 _TMP22;
vec4 _TMP12;
vec4 _TMP11;
vec4 _TMP10;
vec4 _TMP9;
vec4 _TMP8;
vec2 _TMP18;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec2 _TMP0;
uniform input _IN1;
uniform prev _PASSPREV11;
uniform prev _PASSPREV21;
uniform prev _PASSPREV31;
uniform prev _PASSPREV41;
uniform prev _PASSPREV51;
uniform prev _PASSPREV61;
uniform prev _PASSPREV71;
uniform prev _PASSPREV81;
vec2 _pos0058;
vec2 _pos0070;
float _TMP73;
float _pos0074;
float _x0080;
vec2 _pos0084;
float _TMP87;
float _x0094;
vec2 _pos0098;
float _TMP101;
float _pos0102;
float _x0108;
vec2 _pos0124;
float _TMP127;
float _pos0128;
float _x0134;
vec2 _pos0138;
float _TMP141;
float _pos0142;
float _x0148;
vec2 _pos0152;
float _TMP155;
float _x0162;
vec2 _pos0166;
float _TMP169;
float _pos0170;
float _x0176;
vec2 _pos0180;
float _TMP183;
float _pos0184;
float _x0190;
vec2 _x0192;
vec3 _mask0194;
float _line10194;
float _odd10194;
vec2 _pos0194;
float _TMP195;
float _x0196;
float _TMP199;
float _x0200;
float _TMP203;
float _x0204;
float _TMP207;
float _x0208;
float _TMP211;
float _x0212;
vec2 _x0216;
float _TMP217;
float _x0218;
uniform float _hardScan;
uniform float _warpX;
uniform float _warpY;
uniform float _maskDark;
uniform float _maskLight;
uniform float _shadowMask;
uniform float _brightboost;
uniform float _hardBloomScan;
uniform float _bloomAmount;
uniform float _shape;
uniform sampler2D _PASSPREV1;
uniform sampler2D _PASSPREV2;
uniform sampler2D _PASSPREV3;
uniform sampler2D _PASSPREV4;
uniform sampler2D _PASSPREV5;
uniform sampler2D _PASSPREV6;
uniform sampler2D _PASSPREV7;
uniform sampler2D _PASSPREV8;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _pos8;
    vec3 _outColor;

    _pos0058 = gl_TexCoord[0].xy*(_IN1._texture_size.xy/_IN1._video_size.xy);
    _pos0058 = _pos0058*2.00000000E+00 - 1.00000000E+00;
    _pos0058 = _pos0058*vec2(1.00000000E+00 + _pos0058.y*_pos0058.y*_warpX, 1.00000000E+00 + _pos0058.x*_pos0058.x*_warpY);
    _TMP0 = _pos0058*5.00000000E-01 + 5.00000000E-01;
    _pos8 = _TMP0*(_IN1._video_size.xy/_IN1._texture_size.xy);
    _TMP5 = texture2D(_PASSPREV8, _pos8);
    _TMP6 = texture2D(_PASSPREV5, _pos8);
    _TMP7 = texture2D(_PASSPREV7, _pos8);
    _pos0070 = _pos8*_IN1._texture_size.xy;
    _TMP22 = floor(_pos0070);
    _TMP18 = -((_pos0070 - _TMP22) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos0074 = _TMP18.y + -1.00000000E+00;
    _TMP23 = abs(_pos0074);
    _TMP24 = pow(_TMP23, _shape);
    _x0080 = _hardScan*_TMP24;
    _TMP73 = exp2(_x0080);
    _pos0084 = _pos8*_IN1._texture_size.xy;
    _TMP22 = floor(_pos0084);
    _TMP18 = -((_pos0084 - _TMP22) - vec2( 5.00000000E-01, 5.00000000E-01));
    _TMP23 = abs(_TMP18.y);
    _TMP24 = pow(_TMP23, _shape);
    _x0094 = _hardScan*_TMP24;
    _TMP87 = exp2(_x0094);
    _pos0098 = _pos8*_IN1._texture_size.xy;
    _TMP22 = floor(_pos0098);
    _TMP18 = -((_pos0098 - _TMP22) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos0102 = _TMP18.y + 1.00000000E+00;
    _TMP23 = abs(_pos0102);
    _TMP24 = pow(_TMP23, _shape);
    _x0108 = _hardScan*_TMP24;
    _TMP101 = exp2(_x0108);
    _outColor = _TMP5.xyz*_TMP73 + _TMP6.xyz*_TMP87 + _TMP7.xyz*_TMP101;
    _TMP8 = texture2D(_PASSPREV6, _pos8);
    _TMP9 = texture2D(_PASSPREV3, _pos8);
    _TMP10 = texture2D(_PASSPREV2, _pos8);
    _TMP11 = texture2D(_PASSPREV1, _pos8);
    _TMP12 = texture2D(_PASSPREV4, _pos8);
    _pos0124 = _pos8*_IN1._texture_size.xy;
    _TMP22 = floor(_pos0124);
    _TMP19 = -((_pos0124 - _TMP22) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos0128 = _TMP19.y + -2.00000000E+00;
    _TMP23 = abs(_pos0128);
    _TMP24 = pow(_TMP23, _shape);
    _x0134 = _hardBloomScan*_TMP24;
    _TMP127 = exp2(_x0134);
    _pos0138 = _pos8*_IN1._texture_size.xy;
    _TMP22 = floor(_pos0138);
    _TMP19 = -((_pos0138 - _TMP22) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos0142 = _TMP19.y + -1.00000000E+00;
    _TMP23 = abs(_pos0142);
    _TMP24 = pow(_TMP23, _shape);
    _x0148 = _hardBloomScan*_TMP24;
    _TMP141 = exp2(_x0148);
    _pos0152 = _pos8*_IN1._texture_size.xy;
    _TMP22 = floor(_pos0152);
    _TMP19 = -((_pos0152 - _TMP22) - vec2( 5.00000000E-01, 5.00000000E-01));
    _TMP23 = abs(_TMP19.y);
    _TMP24 = pow(_TMP23, _shape);
    _x0162 = _hardBloomScan*_TMP24;
    _TMP155 = exp2(_x0162);
    _pos0166 = _pos8*_IN1._texture_size.xy;
    _TMP22 = floor(_pos0166);
    _TMP19 = -((_pos0166 - _TMP22) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos0170 = _TMP19.y + 1.00000000E+00;
    _TMP23 = abs(_pos0170);
    _TMP24 = pow(_TMP23, _shape);
    _x0176 = _hardBloomScan*_TMP24;
    _TMP169 = exp2(_x0176);
    _pos0180 = _pos8*_IN1._texture_size.xy;
    _TMP22 = floor(_pos0180);
    _TMP19 = -((_pos0180 - _TMP22) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos0184 = _TMP19.y + 2.00000000E+00;
    _TMP23 = abs(_pos0184);
    _TMP24 = pow(_TMP23, _shape);
    _x0190 = _hardBloomScan*_TMP24;
    _TMP183 = exp2(_x0190);
    _TMP1 = _TMP8.xyz*_TMP127 + _TMP9.xyz*_TMP141 + _TMP10.xyz*_TMP155 + _TMP11.xyz*_TMP169 + _TMP12.xyz*_TMP183;
    _outColor.xyz = _outColor.xyz + _TMP1*_bloomAmount;
    if (bool(_shadowMask)) { // if begin
        _x0192 = gl_TexCoord[0].xy*(_IN1._texture_size.xy/_IN1._video_size.xy)*_IN1._output_size.xy;
        _TMP2 = floor(_x0192);
        _pos0194 = _TMP2 + vec2( 5.00000000E-01, 5.00000000E-01);
        _mask0194 = vec3(_maskDark, _maskDark, _maskDark);
        if (_shadowMask == 1.00000000E+00) { // if begin
            _line10194 = _maskLight;
            _odd10194 = 0.00000000E+00;
            _x0196 = _pos0194.x/6.00000000E+00;
            _TMP195 = fract(_x0196);
            if (_TMP195 < 5.00000000E-01) { // if begin
                _odd10194 = 1.00000000E+00;
            } // end if
            _x0200 = (_pos0194.y + _odd10194)/2.00000000E+00;
            _TMP199 = fract(_x0200);
            if (_TMP199 < 5.00000000E-01) { // if begin
                _line10194 = _maskDark;
            } // end if
            _x0204 = _pos0194.x/3.00000000E+00;
            _TMP203 = fract(_x0204);
            if (_TMP203 < 3.33000004E-01) { // if begin
                _mask0194.x = _maskLight;
            } else {
                if (_TMP203 < 6.66000009E-01) { // if begin
                    _mask0194.y = _maskLight;
                } else {
                    _mask0194.z = _maskLight;
                } // end if
            } // end if
            _mask0194 = _mask0194*_line10194;
        } else {
            if (_shadowMask == 2.00000000E+00) { // if begin
                _x0208 = _pos0194.x/3.00000000E+00;
                _TMP207 = fract(_x0208);
                if (_TMP207 < 3.33000004E-01) { // if begin
                    _mask0194.x = _maskLight;
                } else {
                    if (_TMP207 < 6.66000009E-01) { // if begin
                        _mask0194.y = _maskLight;
                    } else {
                        _mask0194.z = _maskLight;
                    } // end if
                } // end if
            } else {
                if (_shadowMask == 3.00000000E+00) { // if begin
                    _pos0194.x = _pos0194.x + _pos0194.y*3.00000000E+00;
                    _x0212 = _pos0194.x/6.00000000E+00;
                    _TMP211 = fract(_x0212);
                    if (_TMP211 < 3.33000004E-01) { // if begin
                        _mask0194.x = _maskLight;
                    } else {
                        if (_TMP211 < 6.66000009E-01) { // if begin
                            _mask0194.y = _maskLight;
                        } else {
                            _mask0194.z = _maskLight;
                        } // end if
                    } // end if
                } else {
                    if (_shadowMask == 4.00000000E+00) { // if begin
                        _x0216 = _pos0194.xy*vec2( 1.00000000E+00, 5.00000000E-01);
                        _pos0194.xy = floor(_x0216);
                        _pos0194.x = _pos0194.x + _pos0194.y*3.00000000E+00;
                        _x0218 = _pos0194.x/6.00000000E+00;
                        _TMP217 = fract(_x0218);
                        if (_TMP217 < 3.33000004E-01) { // if begin
                            _mask0194.x = _maskLight;
                        } else {
                            if (_TMP217 < 6.66000009E-01) { // if begin
                                _mask0194.y = _maskLight;
                            } else {
                                _mask0194.z = _maskLight;
                            } // end if
                        } // end if
                    } // end if
                } // end if
            } // end if
        } // end if
        _outColor.xyz = _outColor.xyz*_mask0194;
    } // end if
    _outColor.xyz = _outColor.xyz*vec3(_brightboost, _brightboost, _brightboost);
    if (_outColor.x < 3.13080009E-03) { // if begin
        _TMP20 = _outColor.x*1.29200001E+01;
    } else {
        _TMP21 = pow(_outColor.x, 4.16660011E-01);
        _TMP20 = 1.05499995E+00*_TMP21 - 5.49999997E-02;
    } // end if
    _TMP15 = _TMP20;
    if (_outColor.y < 3.13080009E-03) { // if begin
        _TMP20 = _outColor.y*1.29200001E+01;
    } else {
        _TMP21 = pow(_outColor.y, 4.16660011E-01);
        _TMP20 = 1.05499995E+00*_TMP21 - 5.49999997E-02;
    } // end if
    _TMP16 = _TMP20;
    if (_outColor.z < 3.13080009E-03) { // if begin
        _TMP20 = _outColor.z*1.29200001E+01;
    } else {
        _TMP21 = pow(_outColor.z, 4.16660011E-01);
        _TMP20 = 1.05499995E+00*_TMP21 - 5.49999997E-02;
    } // end if
    _TMP4 = vec3(_TMP15, _TMP16, _TMP20);
    _ret_0 = vec4(_TMP4.x, _TMP4.y, _TMP4.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
