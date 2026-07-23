// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-hyllian-3d.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic CRT_MULRES_X
//semantic CRT_MULRES_Y
//semantic PHOSPHOR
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
//var float CRT_MULRES_X :  : _CRT_MULRES_X : -1 : 1
//var float CRT_MULRES_Y :  : _CRT_MULRES_Y : -1 : 1
//var float PHOSPHOR :  : _PHOSPHOR : -1 : 1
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
float _TMP18;
float _TMP17;
float _TMP16;
vec3 _TMP15;
float _TMP14;
float _TMP24;
float _TMP23;
float _TMP22;
float _TMP21;
vec3 _TMP20;
vec3 _TMP19;
vec3 _TMP12;
vec3 _TMP11;
vec3 _TMP10;
vec3 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec2 _TMP0;
uniform input _IN1;
vec2 _TextureSize0049;
vec2 _dx0049;
vec2 _dy0049;
vec2 _pix_coord0049;
vec2 _tc0049;
vec2 _fp0049;
vec3 _c000049;
vec3 _c010049;
vec3 _c020049;
vec3 _c030049;
vec3 _c100049;
vec3 _c110049;
vec3 _c120049;
vec3 _c130049;
vec3 _min_sample0049;
vec3 _max_sample0049;
vec3 _color00049;
vec3 _color10049;
float _pos10049;
vec3 _lum00049;
vec3 _lum10049;
vec3 _color0049;
float _mod_factor0049;
vec3 _dotMaskWeights0049;
vec2 _c0055;
vec3 _b0057;
vec2 _c0065;
vec3 _b0067;
vec2 _c0075;
vec3 _b0077;
vec2 _c0085;
vec3 _b0087;
vec2 _c0095;
vec3 _b0097;
vec3 _b0107;
vec2 _c0115;
vec3 _b0117;
vec2 _c0125;
vec3 _b0127;
vec4 _r0147;
vec4 _v0147;
vec3 _r0157;
vec3 _r0159;
vec3 _TMP160;
vec3 _TMP168;
vec3 _a0177;
vec3 _b0177;
vec3 _a0179;
vec3 _b0179;
vec3 _TMP180;
vec3 _x0181;
vec3 _TMP186;
vec3 _x0187;
vec3 _TMP192;
vec3 _x0193;
vec3 _TMP202;
vec3 _x0203;
vec3 _TMP212;
vec3 _x0213;
float _c0219;
float _a0221;
vec3 _b0233;
uniform float _CRT_MULRES_X;
uniform float _CRT_MULRES_Y;
uniform float _PHOSPHOR;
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


    _TextureSize0049 = vec2(_SHARPNESS*_IN1._texture_size1.x, _IN1._texture_size1.y)/vec2(_CRT_MULRES_X, _CRT_MULRES_Y);
    _dx0049 = vec2(1.00000000E+00/_TextureSize0049.x, 0.00000000E+00);
    _dy0049 = vec2(0.00000000E+00, 1.00000000E+00/_TextureSize0049.y);
    _pix_coord0049 = gl_TexCoord[0].xy*_TextureSize0049 + vec2( -5.00000000E-01, 5.00000000E-01);
    _TMP0 = floor(_pix_coord0049);
    _tc0049 = (_TMP0 + vec2( 5.00000000E-01, 5.00000000E-01))/_TextureSize0049;
    _fp0049 = fract(_pix_coord0049);
    _c0055 = (_tc0049 - _dx0049) - _dy0049;
    _TMP1 = texture2D(_decal, _c0055);
    _b0057 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP16 = pow(_TMP1.x, _b0057.x);
    _TMP17 = pow(_TMP1.y, _b0057.y);
    _TMP18 = pow(_TMP1.z, _b0057.z);
    _c000049 = vec3(_TMP16, _TMP17, _TMP18);
    _c0065 = _tc0049 - _dy0049;
    _TMP2 = texture2D(_decal, _c0065);
    _b0067 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP16 = pow(_TMP2.x, _b0067.x);
    _TMP17 = pow(_TMP2.y, _b0067.y);
    _TMP18 = pow(_TMP2.z, _b0067.z);
    _c010049 = vec3(_TMP16, _TMP17, _TMP18);
    _c0075 = (_tc0049 + _dx0049) - _dy0049;
    _TMP3 = texture2D(_decal, _c0075);
    _b0077 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP16 = pow(_TMP3.x, _b0077.x);
    _TMP17 = pow(_TMP3.y, _b0077.y);
    _TMP18 = pow(_TMP3.z, _b0077.z);
    _c020049 = vec3(_TMP16, _TMP17, _TMP18);
    _c0085 = (_tc0049 + 2.00000000E+00*_dx0049) - _dy0049;
    _TMP4 = texture2D(_decal, _c0085);
    _b0087 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP16 = pow(_TMP4.x, _b0087.x);
    _TMP17 = pow(_TMP4.y, _b0087.y);
    _TMP18 = pow(_TMP4.z, _b0087.z);
    _c030049 = vec3(_TMP16, _TMP17, _TMP18);
    _c0095 = _tc0049 - _dx0049;
    _TMP5 = texture2D(_decal, _c0095);
    _b0097 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP16 = pow(_TMP5.x, _b0097.x);
    _TMP17 = pow(_TMP5.y, _b0097.y);
    _TMP18 = pow(_TMP5.z, _b0097.z);
    _c100049 = vec3(_TMP16, _TMP17, _TMP18);
    _TMP6 = texture2D(_decal, _tc0049);
    _b0107 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP16 = pow(_TMP6.x, _b0107.x);
    _TMP17 = pow(_TMP6.y, _b0107.y);
    _TMP18 = pow(_TMP6.z, _b0107.z);
    _c110049 = vec3(_TMP16, _TMP17, _TMP18);
    _c0115 = _tc0049 + _dx0049;
    _TMP7 = texture2D(_decal, _c0115);
    _b0117 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP16 = pow(_TMP7.x, _b0117.x);
    _TMP17 = pow(_TMP7.y, _b0117.y);
    _TMP18 = pow(_TMP7.z, _b0117.z);
    _c120049 = vec3(_TMP16, _TMP17, _TMP18);
    _c0125 = _tc0049 + 2.00000000E+00*_dx0049;
    _TMP8 = texture2D(_decal, _c0125);
    _b0127 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP16 = pow(_TMP8.x, _b0127.x);
    _TMP17 = pow(_TMP8.y, _b0127.y);
    _TMP18 = pow(_TMP8.z, _b0127.z);
    _c130049 = vec3(_TMP16, _TMP17, _TMP18);
    _TMP9 = min(_c010049, _c110049);
    _TMP10 = min(_c020049, _c120049);
    _min_sample0049 = min(_TMP9, _TMP10);
    _TMP11 = max(_c010049, _c110049);
    _TMP12 = max(_c020049, _c120049);
    _max_sample0049 = max(_TMP11, _TMP12);
    _v0147 = vec4(_fp0049.x*_fp0049.x*_fp0049.x, _fp0049.x*_fp0049.x, _fp0049.x, 1.00000000E+00);
    _r0147.x = dot(vec4( -5.00000000E-01, 1.00000000E+00, -5.00000000E-01, 0.00000000E+00), _v0147);
    _r0147.y = dot(vec4( 1.50000000E+00, -2.50000000E+00, 0.00000000E+00, 1.00000000E+00), _v0147);
    _r0147.z = dot(vec4( -1.50000000E+00, 2.00000000E+00, 5.00000000E-01, 0.00000000E+00), _v0147);
    _r0147.w = dot(vec4( 5.00000000E-01, -5.00000000E-01, 0.00000000E+00, 0.00000000E+00), _v0147);
    _r0157 = _r0147.x*_c000049;
    _r0157 = _r0157 + _r0147.y*_c010049;
    _r0157 = _r0157 + _r0147.z*_c020049;
    _r0157 = _r0157 + _r0147.w*_c030049;
    _r0159 = _r0147.x*_c100049;
    _r0159 = _r0159 + _r0147.y*_c110049;
    _r0159 = _r0159 + _r0147.z*_c120049;
    _r0159 = _r0159 + _r0147.w*_c130049;
    _TMP19 = min(_max_sample0049, _r0157);
    _TMP160 = max(_min_sample0049, _TMP19);
    _color00049 = _r0157 + _CRT_ANTI_RINGING*(_TMP160 - _r0157);
    _TMP19 = min(_max_sample0049, _r0159);
    _TMP168 = max(_min_sample0049, _TMP19);
    _color10049 = _r0159 + _CRT_ANTI_RINGING*(_TMP168 - _r0159);
    _pos10049 = 1.00000000E+00 - _fp0049.y;
    _a0177 = vec3(_BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH);
    _b0177 = vec3(_BEAM_MAX_WIDTH, _BEAM_MAX_WIDTH, _BEAM_MAX_WIDTH);
    _lum00049 = _a0177 + _color00049*(_b0177 - _a0177);
    _a0179 = vec3(_BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH);
    _b0179 = vec3(_BEAM_MAX_WIDTH, _BEAM_MAX_WIDTH, _BEAM_MAX_WIDTH);
    _lum10049 = _a0179 + _color10049*(_b0179 - _a0179);
    _x0181 = _fp0049.y/(_lum00049 + 1.00000001E-07);
    _TMP20 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0181);
    _TMP180 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP20);
    _x0187 = _pos10049/(_lum10049 + 1.00000001E-07);
    _TMP20 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0187);
    _TMP186 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP20);
    _x0193 = ((-1.00000000E+01*_SCANLINES_STRENGTH)*_TMP180)*_TMP180;
    _TMP16 = pow(2.71828198E+00, _x0193.x);
    _TMP17 = pow(2.71828198E+00, _x0193.y);
    _TMP18 = pow(2.71828198E+00, _x0193.z);
    _TMP192 = vec3(_TMP16, _TMP17, _TMP18);
    _x0203 = ((-1.00000000E+01*_SCANLINES_STRENGTH)*_TMP186)*_TMP186;
    _TMP16 = pow(2.71828198E+00, _x0203.x);
    _TMP17 = pow(2.71828198E+00, _x0203.y);
    _TMP18 = pow(2.71828198E+00, _x0203.z);
    _TMP202 = vec3(_TMP16, _TMP17, _TMP18);
    _x0213 = _color00049*_TMP192 + _color10049*_TMP202;
    _TMP20 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0213);
    _TMP212 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP20);
    _color0049 = _TMP212*(_COLOR_BOOST*vec3(_RED_BOOST, _GREEN_BOOST, _BLUE_BOOST));
    _mod_factor0049 = (gl_TexCoord[0].x*_IN1._output_size1.x*_IN1._texture_size1.x)/_IN1._video_size1.x;
    _a0221 = _mod_factor0049/2.00000000E+00;
    _TMP21 = abs(_a0221);
    _TMP22 = fract(_TMP21);
    _TMP23 = abs(2.00000000E+00);
    _c0219 = _TMP22*_TMP23;
    if (_mod_factor0049 < 0.00000000E+00) { // if begin
        _TMP24 = -_c0219;
    } else {
        _TMP24 = _c0219;
    } // end if
    _TMP14 = floor(_TMP24);
    _dotMaskWeights0049 = vec3( 1.00000000E+00, 6.99999988E-01, 1.00000000E+00) + _TMP14*vec3( -3.00000012E-01, 3.00000012E-01, -3.00000012E-01);
    _TMP15 = vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) + _PHOSPHOR*(_dotMaskWeights0049 - vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _color0049.xyz = _color0049.xyz*_TMP15;
    _b0233 = vec3(1.00000000E+00/_OutputGamma, 1.00000000E+00/_OutputGamma, 1.00000000E+00/_OutputGamma);
    _TMP16 = pow(_color0049.x, _b0233.x);
    _TMP17 = pow(_color0049.y, _b0233.y);
    _TMP18 = pow(_color0049.z, _b0233.z);
    _color0049 = vec3(_TMP16, _TMP17, _TMP18);
    _ret_0 = vec4(_color0049.x, _color0049.y, _color0049.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
