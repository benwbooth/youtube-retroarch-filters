// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/GritsScanlines -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/GritsScanlines/GritsScanlines.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic ScanlinesOpacity
//semantic GammaCorrection
//semantic modelViewProj
//semantic decal
//semantic scanlines_LUT
//semantic color_LUT
//semantic luminance_LUT
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float ScanlinesOpacity :  : _ScanlinesOpacity : -1 : 1
//var sampler2D decal :  : _decal : -1 : 1
//var sampler2D scanlines_LUT :  : _scanlines_LUT : -1 : 1
//var sampler2D luminance_LUT :  : _luminance_LUT : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size2;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size3;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP6;
vec4 _TMP5;
vec4 _TMP4;
float _TMP3;
float _TMP2;
float _TMP7;
float _TMP1;
uniform input _IN1;
vec4 _org0018;
vec2 _LUTeffectiveCoord0018;
vec4 _screen0018;
float _TMP21;
float _redLum0022;
float _greenLum0022;
float _blue1Lum0022;
float _blue2Lum0022;
float _x0024;
float _v0026;
float _x0028;
float _a0030;
float _TMP31;
vec2 _c0038;
vec2 _c0040;
float _TMP43;
float _TMP49;
float _x0050;
uniform float _ScanlinesOpacity;
uniform sampler2D _decal;
uniform sampler2D _scanlines_LUT;
uniform sampler2D _luminance_LUT;

 // main procedure, the original name was main_fragment
void main()
{


    _org0018 = texture2D(_decal, gl_TexCoord[0].xy);
    _redLum0022 = (_org0018.x*1.50000000E+01 + 4.99900013E-01)/2.56000000E+02;
    _greenLum0022 = (_org0018.y*1.50000000E+01 + 4.99900013E-01)/1.60000000E+01;
    _x0024 = _org0018.z*1.50000000E+01;
    _TMP1 = floor(_x0024);
    _blue1Lum0022 = _TMP1/1.60000000E+01 + _redLum0022;
    _v0026 = _org0018.z*1.50000000E+01;
    _x0028 = -_v0026;
    _TMP7 = floor(_x0028);
    _TMP2 = -_TMP7;
    _blue2Lum0022 = _TMP2/1.60000000E+01 + _redLum0022;
    _a0030 = (_org0018.z - _blue1Lum0022)/(_blue2Lum0022 - _blue1Lum0022);
    _TMP3 = max(_a0030, 0.00000000E+00);
    _TMP6 = min(3.20000000E+01, _TMP3);
    _TMP31 = max(0.00000000E+00, _TMP6);
    _c0038 = vec2(_blue1Lum0022, _greenLum0022);
    _TMP4 = texture2D(_luminance_LUT, _c0038);
    _c0040 = vec2(_blue2Lum0022, _greenLum0022);
    _TMP5 = texture2D(_luminance_LUT, _c0040);
    _TMP21 = _TMP4.x + _TMP31*(_TMP5.x - _TMP4.x);
    _TMP6 = min(1.00000000E+00, _TMP21);
    _TMP43 = max(0.00000000E+00, _TMP6);
    _x0050 = gl_TexCoord[0].y*_IN1._texture_size1.y;
    _TMP49 = fract(_x0050);
    _LUTeffectiveCoord0018 = vec2(_TMP43, _TMP49);
    _screen0018 = texture2D(_scanlines_LUT, _LUTeffectiveCoord0018);
    _ret_0 = (_screen0018*_ScanlinesOpacity + (1.00000000E+00 - _ScanlinesOpacity))*_org0018;
    gl_FragColor = _ret_0;
    return;
} // main end
