// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-hyllian.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic PHOSPHOR
//semantic VSCANLINES
//semantic InputGamma
//semantic OutputGamma
//semantic SHARPNESS
//semantic COLOR_BOOST
//semantic RED_BOOST
//semantic GREEN_BOOST
//semantic BLUE_BOOST
//semantic SCANLINES_STRENGTH
//semantic BEAM_MIN_WIDTH
//semantic BEAM_MAX_WIDTH
//semantic CRT_ANTI_RINGING
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size1 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float PHOSPHOR :  : _PHOSPHOR : -1 : 1
//var float VSCANLINES :  : _VSCANLINES : -1 : 1
//var float InputGamma :  : _InputGamma : -1 : 1
//var float OutputGamma :  : _OutputGamma : -1 : 1
//var float SHARPNESS :  : _SHARPNESS : -1 : 1
//var float COLOR_BOOST :  : _COLOR_BOOST : -1 : 1
//var float RED_BOOST :  : _RED_BOOST : -1 : 1
//var float GREEN_BOOST :  : _GREEN_BOOST : -1 : 1
//var float BLUE_BOOST :  : _BLUE_BOOST : -1 : 1
//var float SCANLINES_STRENGTH :  : _SCANLINES_STRENGTH : -1 : 1
//var float BEAM_MIN_WIDTH :  : _BEAM_MIN_WIDTH : -1 : 1
//var float BEAM_MAX_WIDTH :  : _BEAM_MAX_WIDTH : -1 : 1
//var float CRT_ANTI_RINGING :  : _CRT_ANTI_RINGING : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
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
float _TMP21;
float _TMP20;
float _TMP19;
vec3 _TMP18;
float _TMP17;
float _TMP27;
float _TMP26;
float _TMP25;
float _TMP24;
vec3 _TMP23;
vec3 _TMP22;
vec3 _TMP15;
vec3 _TMP14;
vec3 _TMP13;
vec3 _TMP12;
vec4 _TMP11;
vec4 _TMP10;
vec4 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec2 _TMP3;
vec2 _TMP2;
vec2 _TMP1;
vec2 _TMP0;
uniform input _IN1;
vec2 _TextureSize0051;
vec2 _dx0051;
vec2 _dy0051;
vec2 _pix_coord0051;
vec2 _tc0051;
vec2 _fp0051;
vec3 _c000051;
vec3 _c010051;
vec3 _c020051;
vec3 _c030051;
vec3 _c100051;
vec3 _c110051;
vec3 _c120051;
vec3 _c130051;
vec3 _min_sample0051;
vec3 _max_sample0051;
vec3 _color00051;
vec3 _color10051;
float _pos10051;
vec3 _lum00051;
vec3 _lum10051;
vec3 _color0051;
float _mod_factor0051;
vec3 _dotMaskWeights0051;
vec2 _a0053;
vec2 _b0053;
vec2 _a0055;
vec2 _b0055;
vec2 _a0061;
vec2 _b0061;
vec2 _c0069;
vec3 _b0071;
vec2 _c0079;
vec3 _b0081;
vec2 _c0089;
vec3 _b0091;
vec2 _c0099;
vec3 _b0101;
vec2 _c0109;
vec3 _b0111;
vec3 _b0121;
vec2 _c0129;
vec3 _b0131;
vec2 _c0139;
vec3 _b0141;
vec4 _r0161;
vec4 _v0161;
vec3 _r0171;
vec3 _r0173;
vec3 _TMP174;
vec3 _TMP182;
vec3 _a0191;
vec3 _b0191;
vec3 _a0193;
vec3 _b0193;
vec3 _TMP194;
vec3 _x0195;
vec3 _TMP200;
vec3 _x0201;
vec3 _TMP206;
vec3 _x0207;
vec3 _TMP216;
vec3 _x0217;
vec3 _TMP226;
vec3 _x0227;
float _a0233;
float _b0233;
float _c0235;
float _a0237;
vec3 _b0249;
uniform float _PHOSPHOR;
uniform float _VSCANLINES;
uniform float _InputGamma;
uniform float _OutputGamma;
uniform float _SHARPNESS;
uniform float _COLOR_BOOST;
uniform float _RED_BOOST;
uniform float _GREEN_BOOST;
uniform float _BLUE_BOOST;
uniform float _SCANLINES_STRENGTH;
uniform float _BEAM_MIN_WIDTH;
uniform float _BEAM_MAX_WIDTH;
uniform float _CRT_ANTI_RINGING;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TextureSize0051 = vec2(_SHARPNESS*_IN1._texture_size1.x, _IN1._texture_size1.y);
    _a0053 = vec2(1.00000000E+00/_TextureSize0051.x, 0.00000000E+00);
    _b0053 = vec2(0.00000000E+00, 1.00000000E+00/_TextureSize0051.y);
    _dx0051 = _a0053 + _VSCANLINES*(_b0053 - _a0053);
    _a0055 = vec2(0.00000000E+00, 1.00000000E+00/_TextureSize0051.y);
    _b0055 = vec2(1.00000000E+00/_TextureSize0051.x, 0.00000000E+00);
    _dy0051 = _a0055 + _VSCANLINES*(_b0055 - _a0055);
    _pix_coord0051 = gl_TexCoord[0].xy*_TextureSize0051 + vec2( -5.00000000E-01, 5.00000000E-01);
    _TMP0 = floor(_pix_coord0051);
    _TMP1 = floor(_pix_coord0051);
    _a0061 = (_TMP0 + vec2( 5.00000000E-01, 5.00000000E-01))/_TextureSize0051;
    _b0061 = (_TMP1 + vec2( 1.00000000E+00, -5.00000000E-01))/_TextureSize0051;
    _tc0051 = _a0061 + _VSCANLINES*(_b0061 - _a0061);
    _TMP2 = fract(_pix_coord0051);
    _TMP3 = fract(_pix_coord0051.yx);
    _fp0051 = _TMP2 + _VSCANLINES*(_TMP3 - _TMP2);
    _c0069 = (_tc0051 - _dx0051) - _dy0051;
    _TMP4 = texture2D(_decal, _c0069);
    _b0071 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP19 = pow(_TMP4.x, _b0071.x);
    _TMP20 = pow(_TMP4.y, _b0071.y);
    _TMP21 = pow(_TMP4.z, _b0071.z);
    _c000051 = vec3(_TMP19, _TMP20, _TMP21);
    _c0079 = _tc0051 - _dy0051;
    _TMP5 = texture2D(_decal, _c0079);
    _b0081 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP19 = pow(_TMP5.x, _b0081.x);
    _TMP20 = pow(_TMP5.y, _b0081.y);
    _TMP21 = pow(_TMP5.z, _b0081.z);
    _c010051 = vec3(_TMP19, _TMP20, _TMP21);
    _c0089 = (_tc0051 + _dx0051) - _dy0051;
    _TMP6 = texture2D(_decal, _c0089);
    _b0091 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP19 = pow(_TMP6.x, _b0091.x);
    _TMP20 = pow(_TMP6.y, _b0091.y);
    _TMP21 = pow(_TMP6.z, _b0091.z);
    _c020051 = vec3(_TMP19, _TMP20, _TMP21);
    _c0099 = (_tc0051 + 2.00000000E+00*_dx0051) - _dy0051;
    _TMP7 = texture2D(_decal, _c0099);
    _b0101 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP19 = pow(_TMP7.x, _b0101.x);
    _TMP20 = pow(_TMP7.y, _b0101.y);
    _TMP21 = pow(_TMP7.z, _b0101.z);
    _c030051 = vec3(_TMP19, _TMP20, _TMP21);
    _c0109 = _tc0051 - _dx0051;
    _TMP8 = texture2D(_decal, _c0109);
    _b0111 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP19 = pow(_TMP8.x, _b0111.x);
    _TMP20 = pow(_TMP8.y, _b0111.y);
    _TMP21 = pow(_TMP8.z, _b0111.z);
    _c100051 = vec3(_TMP19, _TMP20, _TMP21);
    _TMP9 = texture2D(_decal, _tc0051);
    _b0121 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP19 = pow(_TMP9.x, _b0121.x);
    _TMP20 = pow(_TMP9.y, _b0121.y);
    _TMP21 = pow(_TMP9.z, _b0121.z);
    _c110051 = vec3(_TMP19, _TMP20, _TMP21);
    _c0129 = _tc0051 + _dx0051;
    _TMP10 = texture2D(_decal, _c0129);
    _b0131 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP19 = pow(_TMP10.x, _b0131.x);
    _TMP20 = pow(_TMP10.y, _b0131.y);
    _TMP21 = pow(_TMP10.z, _b0131.z);
    _c120051 = vec3(_TMP19, _TMP20, _TMP21);
    _c0139 = _tc0051 + 2.00000000E+00*_dx0051;
    _TMP11 = texture2D(_decal, _c0139);
    _b0141 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP19 = pow(_TMP11.x, _b0141.x);
    _TMP20 = pow(_TMP11.y, _b0141.y);
    _TMP21 = pow(_TMP11.z, _b0141.z);
    _c130051 = vec3(_TMP19, _TMP20, _TMP21);
    _TMP12 = min(_c010051, _c110051);
    _TMP13 = min(_c020051, _c120051);
    _min_sample0051 = min(_TMP12, _TMP13);
    _TMP14 = max(_c010051, _c110051);
    _TMP15 = max(_c020051, _c120051);
    _max_sample0051 = max(_TMP14, _TMP15);
    _v0161 = vec4(_fp0051.x*_fp0051.x*_fp0051.x, _fp0051.x*_fp0051.x, _fp0051.x, 1.00000000E+00);
    _r0161.x = dot(vec4( -5.00000000E-01, 1.00000000E+00, -5.00000000E-01, 0.00000000E+00), _v0161);
    _r0161.y = dot(vec4( 1.50000000E+00, -2.50000000E+00, 0.00000000E+00, 1.00000000E+00), _v0161);
    _r0161.z = dot(vec4( -1.50000000E+00, 2.00000000E+00, 5.00000000E-01, 0.00000000E+00), _v0161);
    _r0161.w = dot(vec4( 5.00000000E-01, -5.00000000E-01, 0.00000000E+00, 0.00000000E+00), _v0161);
    _r0171 = _r0161.x*_c000051;
    _r0171 = _r0171 + _r0161.y*_c010051;
    _r0171 = _r0171 + _r0161.z*_c020051;
    _r0171 = _r0171 + _r0161.w*_c030051;
    _r0173 = _r0161.x*_c100051;
    _r0173 = _r0173 + _r0161.y*_c110051;
    _r0173 = _r0173 + _r0161.z*_c120051;
    _r0173 = _r0173 + _r0161.w*_c130051;
    _TMP22 = min(_max_sample0051, _r0171);
    _TMP174 = max(_min_sample0051, _TMP22);
    _color00051 = _r0171 + _CRT_ANTI_RINGING*(_TMP174 - _r0171);
    _TMP22 = min(_max_sample0051, _r0173);
    _TMP182 = max(_min_sample0051, _TMP22);
    _color10051 = _r0173 + _CRT_ANTI_RINGING*(_TMP182 - _r0173);
    _pos10051 = 1.00000000E+00 - _fp0051.y;
    _a0191 = vec3(_BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH);
    _b0191 = vec3(_BEAM_MAX_WIDTH, _BEAM_MAX_WIDTH, _BEAM_MAX_WIDTH);
    _lum00051 = _a0191 + _color00051*(_b0191 - _a0191);
    _a0193 = vec3(_BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH);
    _b0193 = vec3(_BEAM_MAX_WIDTH, _BEAM_MAX_WIDTH, _BEAM_MAX_WIDTH);
    _lum10051 = _a0193 + _color10051*(_b0193 - _a0193);
    _x0195 = _fp0051.y/(_lum00051 + 1.00000001E-07);
    _TMP23 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0195);
    _TMP194 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP23);
    _x0201 = _pos10051/(_lum10051 + 1.00000001E-07);
    _TMP23 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0201);
    _TMP200 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP23);
    _x0207 = ((-1.00000000E+01*_SCANLINES_STRENGTH)*_TMP194)*_TMP194;
    _TMP19 = pow(2.71828198E+00, _x0207.x);
    _TMP20 = pow(2.71828198E+00, _x0207.y);
    _TMP21 = pow(2.71828198E+00, _x0207.z);
    _TMP206 = vec3(_TMP19, _TMP20, _TMP21);
    _x0217 = ((-1.00000000E+01*_SCANLINES_STRENGTH)*_TMP200)*_TMP200;
    _TMP19 = pow(2.71828198E+00, _x0217.x);
    _TMP20 = pow(2.71828198E+00, _x0217.y);
    _TMP21 = pow(2.71828198E+00, _x0217.z);
    _TMP216 = vec3(_TMP19, _TMP20, _TMP21);
    _x0227 = _color00051*_TMP206 + _color10051*_TMP216;
    _TMP23 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0227);
    _TMP226 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP23);
    _color0051 = _TMP226*(_COLOR_BOOST*vec3(_RED_BOOST, _GREEN_BOOST, _BLUE_BOOST));
    _a0233 = (gl_TexCoord[0].x*_IN1._output_size1.x*_IN1._texture_size1.x)/_IN1._video_size1.x;
    _b0233 = (gl_TexCoord[0].y*_IN1._output_size1.y*_IN1._texture_size1.y)/_IN1._video_size1.y;
    _mod_factor0051 = _a0233 + _VSCANLINES*(_b0233 - _a0233);
    _a0237 = _mod_factor0051/2.00000000E+00;
    _TMP24 = abs(_a0237);
    _TMP25 = fract(_TMP24);
    _TMP26 = abs(2.00000000E+00);
    _c0235 = _TMP25*_TMP26;
    if (_mod_factor0051 < 0.00000000E+00) { // if begin
        _TMP27 = -_c0235;
    } else {
        _TMP27 = _c0235;
    } // end if
    _TMP17 = floor(_TMP27);
    _dotMaskWeights0051 = vec3( 1.00000000E+00, 6.99999988E-01, 1.00000000E+00) + _TMP17*vec3( -3.00000012E-01, 3.00000012E-01, -3.00000012E-01);
    _TMP18 = vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) + _PHOSPHOR*(_dotMaskWeights0051 - vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _color0051.xyz = _color0051.xyz*_TMP18;
    _b0249 = vec3(1.00000000E+00/_OutputGamma, 1.00000000E+00/_OutputGamma, 1.00000000E+00/_OutputGamma);
    _TMP19 = pow(_color0051.x, _b0249.x);
    _TMP20 = pow(_color0051.y, _b0249.y);
    _TMP21 = pow(_color0051.z, _b0249.z);
    _color0051 = vec3(_TMP19, _TMP20, _TMP21);
    _ret_0 = vec4(_color0051.x, _color0051.y, _color0051.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
