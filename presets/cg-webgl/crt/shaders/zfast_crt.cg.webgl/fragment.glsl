// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/zfast_crt.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic BLURSCALEX
//semantic LOWLUMSCAN
//semantic HILUMSCAN
//semantic BRIGHTBOOST
//semantic MASK_DARK
//semantic MASK_FADE
//semantic modelViewProj
//semantic decal
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size1 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float BLURSCALEX :  : _BLURSCALEX : -1 : 1
//var float LOWLUMSCAN :  : _LOWLUMSCAN : -1 : 1
//var float HILUMSCAN :  : _HILUMSCAN : -1 : 1
//var float BRIGHTBOOST :  : _BRIGHTBOOST : -1 : 1
//var float MASK_DARK :  : _MASK_DARK : -1 : 1
//var sampler2D decal :  : _decal : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float VOUT.maskFade : $vin._VOUT1._maskFade1 : _VOUT1._maskFade1 : 0 : 1
//var float2 VOUT.invDims : $vin.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 0 : 1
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
    vec2 _texCoord;
    vec4 _Color;
    float _maskFade1;
    vec2 _invDims1;
};

vec4 _ret_0;
float _TMP2;
vec4 _TMP1;
vec2 _TMP0;
out_vertex _VOUT1;
uniform input _IN1;
vec2 _gl_FragCoord0016;
vec2 _p0016;
vec2 _i0016;
vec2 _f0016;
float _Y0016;
float _YY0016;
float _whichmask0016;
float _mask0016;
float _scanLineWeight0016;
float _scanLineWeightB0016;
vec3 _TMP140016;
float _TMP19;
float _x0024;
vec3 _b0028;
float _TMP29;
float _x0030;
uniform float _BLURSCALEX;
uniform float _LOWLUMSCAN;
uniform float _HILUMSCAN;
uniform float _BRIGHTBOOST;
uniform float _MASK_DARK;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _gl_FragCoord0016 = ((gl_TexCoord[0].xy*_IN1._texture_size1)/_IN1._video_size1)*_IN1._output_size1;
    _p0016 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _TMP0 = floor(_p0016);
    _i0016 = _TMP0 + 5.00000000E-01;
    _f0016 = _p0016 - _i0016;
    _p0016 = (_i0016 + (4.00000000E+00*_f0016)*_f0016*_f0016)*gl_TexCoord[0].xy;
    _TMP19 = _p0016.x + _BLURSCALEX*(gl_TexCoord[0].x - _p0016.x);
    _p0016.x = _TMP19;
    _Y0016 = _f0016.y*_f0016.y;
    _YY0016 = _Y0016*_Y0016;
    _x0024 = _gl_FragCoord0016.x*-4.99900013E-01;
    _whichmask0016 = fract(_x0024);
    _mask0016 = 1.00000000E+00 + float((_whichmask0016 < 5.00000000E-01))*-_MASK_DARK;
    _TMP1 = texture2D(_decal, _p0016);
    _scanLineWeight0016 = _BRIGHTBOOST - _LOWLUMSCAN*(_Y0016 - 2.04999995E+00*_YY0016);
    _scanLineWeightB0016 = 1.00000000E+00 - _HILUMSCAN*(_YY0016 - 2.79999995E+00*_YY0016*_Y0016);
    _b0028 = vec3(_VOUT1._maskFade1, _VOUT1._maskFade1, _VOUT1._maskFade1);
    _TMP2 = dot(_TMP1.xyz, _b0028);
    _x0030 = _scanLineWeight0016*_mask0016;
    _TMP29 = _x0030 + _TMP2*(_scanLineWeightB0016 - _x0030);
    _TMP140016 = _TMP1.xyz*_TMP29;
    _ret_0 = vec4(_TMP140016.x, _TMP140016.y, _TMP140016.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
