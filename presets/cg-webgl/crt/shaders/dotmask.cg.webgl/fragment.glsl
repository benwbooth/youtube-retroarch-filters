// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/dotmask.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic DOTMASK_STRENGTH
//semantic maskDark
//semantic maskLight
//semantic shadowMask
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size1 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float DOTMASK_STRENGTH :  : _DOTMASK_STRENGTH : -1 : 1
//var float maskDark :  : _maskDark : -1 : 1
//var float maskLight :  : _maskLight : -1 : 1
//var float shadowMask :  : _shadowMask : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size3;
    vec2 _texture_size3;
    vec2 _output_size3;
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
vec2 _TMP3;
float _TMP10;
float _TMP9;
float _TMP2;
float _TMP8;
float _TMP7;
float _TMP6;
float _TMP5;
vec4 _TMP0;
uniform input _IN1;
vec3 _res0021;
float _mask0021;
vec3 _dotMaskWeights0021;
float _a0025;
float _c0025;
float _a0027;
vec3 _a0035;
vec3 _b0035;
vec2 _x0037;
vec3 _mask0039;
float _mask_line10039;
float _odd10039;
vec2 _pos0039;
float _x0041;
float _x0043;
float _x0045;
float _x0047;
float _x0049;
vec2 _x0051;
float _x0053;
uniform sampler2D _decal;
uniform float _DOTMASK_STRENGTH;
uniform float _maskDark;
uniform float _maskLight;
uniform float _shadowMask;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _mask0021 = 1.00000000E+00 - _DOTMASK_STRENGTH;
    _a0025 = (gl_TexCoord[0].x*_IN1._texture_size1.x*_IN1._output_size1.x)/_IN1._video_size1.x;
    _a0027 = _a0025/2.00000000E+00;
    _TMP5 = abs(_a0027);
    _TMP6 = fract(_TMP5);
    _TMP7 = abs(2.00000000E+00);
    _c0025 = _TMP6*_TMP7;
    if (_a0025 < 0.00000000E+00) { // if begin
        _TMP8 = -_c0025;
    } else {
        _TMP8 = _c0025;
    } // end if
    _TMP2 = floor(_TMP8);
    _a0035 = vec3(1.00000000E+00, _mask0021, 1.00000000E+00);
    _b0035 = vec3(_mask0021, 1.00000000E+00, _mask0021);
    _dotMaskWeights0021 = _a0035 + _TMP2*(_b0035 - _a0035);
    if (_shadowMask == 0.00000000E+00) { // if begin
        _res0021 = _TMP0.xyz*_dotMaskWeights0021;
    } else {
        _x0037 = gl_TexCoord[0].xy*(_IN1._texture_size1.xy/_IN1._video_size1.xy)*_IN1._output_size1.xy;
        _TMP3 = floor(_x0037);
        _pos0039 = _TMP3 + vec2( 5.00000000E-01, 5.00000000E-01);
        _mask0039 = vec3(_maskDark, _maskDark, _maskDark);
        if (_shadowMask == 1.00000000E+00) { // if begin
            _mask_line10039 = _maskLight;
            _odd10039 = 0.00000000E+00;
            _x0041 = _pos0039.x/6.00000000E+00;
            _TMP9 = fract(_x0041);
            if (_TMP9 < 5.00000000E-01) { // if begin
                _odd10039 = 1.00000000E+00;
            } // end if
            _x0043 = (_pos0039.y + _odd10039)/2.00000000E+00;
            _TMP10 = fract(_x0043);
            if (_TMP10 < 5.00000000E-01) { // if begin
                _mask_line10039 = _maskDark;
            } // end if
            _x0045 = _pos0039.x/3.00000000E+00;
            _pos0039.x = fract(_x0045);
            if (_pos0039.x < 3.33000004E-01) { // if begin
                _mask0039.x = _maskLight;
            } else {
                if (_pos0039.x < 6.66000009E-01) { // if begin
                    _mask0039.y = _maskLight;
                } else {
                    _mask0039.z = _maskLight;
                } // end if
            } // end if
            _mask0039 = _mask0039*_mask_line10039;
        } else {
            if (_shadowMask == 2.00000000E+00) { // if begin
                _x0047 = _pos0039.x/3.00000000E+00;
                _pos0039.x = fract(_x0047);
                if (_pos0039.x < 3.33000004E-01) { // if begin
                    _mask0039.x = _maskLight;
                } else {
                    if (_pos0039.x < 6.66000009E-01) { // if begin
                        _mask0039.y = _maskLight;
                    } else {
                        _mask0039.z = _maskLight;
                    } // end if
                } // end if
            } else {
                if (_shadowMask == 3.00000000E+00) { // if begin
                    _pos0039.x = _pos0039.x + _pos0039.y*3.00000000E+00;
                    _x0049 = _pos0039.x/6.00000000E+00;
                    _pos0039.x = fract(_x0049);
                    if (_pos0039.x < 3.33000004E-01) { // if begin
                        _mask0039.x = _maskLight;
                    } else {
                        if (_pos0039.x < 6.66000009E-01) { // if begin
                            _mask0039.y = _maskLight;
                        } else {
                            _mask0039.z = _maskLight;
                        } // end if
                    } // end if
                } else {
                    if (_shadowMask == 4.00000000E+00) { // if begin
                        _x0051 = _pos0039.xy*vec2( 1.00000000E+00, 5.00000000E-01);
                        _pos0039.xy = floor(_x0051);
                        _pos0039.x = _pos0039.x + _pos0039.y*3.00000000E+00;
                        _x0053 = _pos0039.x/6.00000000E+00;
                        _pos0039.x = fract(_x0053);
                        if (_pos0039.x < 3.33000004E-01) { // if begin
                            _mask0039.x = _maskLight;
                        } else {
                            if (_pos0039.x < 6.66000009E-01) { // if begin
                                _mask0039.y = _maskLight;
                            } else {
                                _mask0039.z = _maskLight;
                            } // end if
                        } // end if
                    } // end if
                } // end if
            } // end if
        } // end if
        _res0021 = _TMP0.xyz*_mask0039;
    } // end if
    _ret_0 = vec4(_res0021.x, _res0021.y, _res0021.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
