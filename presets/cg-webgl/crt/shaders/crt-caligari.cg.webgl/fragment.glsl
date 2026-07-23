// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-caligari.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic SPOT_WIDTH
//semantic SPOT_HEIGHT
//semantic COLOR_BOOST
//semantic InputGamma
//semantic OutputGamma
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float SPOT_WIDTH :  : _SPOT_WIDTH : -1 : 1
//var float SPOT_HEIGHT :  : _SPOT_HEIGHT : -1 : 1
//var float COLOR_BOOST :  : _COLOR_BOOST : -1 : 1
//var float InputGamma :  : _InputGamma : -1 : 1
//var float OutputGamma :  : _OutputGamma : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VOUT.onex : $vin.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 0 : 1
//var float2 VOUT.oney : $vin.gl_TexCoord[1].xy : gl_TexCoord[1].xy : 0 : 1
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
    vec2 _texCoord1;
    vec2 _onex1;
    vec2 _oney1;
    vec4 _Color;
};

vec4 _TMP5;
vec4 _TMP10;
float _TMP9;
float _TMP8;
float _TMP7;
float _TMP6;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec2 _TMP0;
out_vertex _VOUT1;
uniform input _IN1;
vec2 _coords0021;
vec2 _pixel_center0021;
vec2 _texture_coords0021;
vec4 _color0021;
float _dx0021;
float _h_weight_000021;
vec2 _coords010021;
vec4 _colorNB0021;
float _h_weight_010021;
float _dy0021;
float _v_weight_000021;
vec2 _coords100021;
float _v_weight_100021;
vec4 _b0027;
vec2 _c0037;
vec4 _b0039;
vec2 _c0049;
vec4 _b0051;
vec2 _c0061;
vec4 _b0063;
vec4 _b0073;
vec4 _TMP82;
uniform float _SPOT_WIDTH;
uniform float _SPOT_HEIGHT;
uniform float _COLOR_BOOST;
uniform float _InputGamma;
uniform float _OutputGamma;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _coords0021 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _TMP0 = floor(_coords0021);
    _pixel_center0021 = _TMP0 + vec2( 5.00000000E-01, 5.00000000E-01);
    _texture_coords0021 = _pixel_center0021/_IN1._texture_size1;
    _TMP1 = texture2D(_decal, _texture_coords0021);
    _b0027 = vec4(_InputGamma, _InputGamma, _InputGamma, _InputGamma);
    _TMP6 = pow(_TMP1.x, _b0027.x);
    _TMP7 = pow(_TMP1.y, _b0027.y);
    _TMP8 = pow(_TMP1.z, _b0027.z);
    _TMP9 = pow(_TMP1.w, _b0027.w);
    _color0021 = vec4(_TMP6, _TMP7, _TMP8, _TMP9);
    _dx0021 = _coords0021.x - _pixel_center0021.x;
    _h_weight_000021 = _dx0021/_SPOT_WIDTH;
    if (_h_weight_000021 > 1.00000000E+00) { // if begin
        _h_weight_000021 = 1.00000000E+00;
    } // end if
    _h_weight_000021 = 1.00000000E+00 - _h_weight_000021*_h_weight_000021;
    _h_weight_000021 = _h_weight_000021*_h_weight_000021;
    _color0021 = _color0021*vec4(_h_weight_000021, _h_weight_000021, _h_weight_000021, _h_weight_000021);
    if (_dx0021 > 0.00000000E+00) { // if begin
        _coords010021 = gl_TexCoord[0].xy;
        _dx0021 = 1.00000000E+00 - _dx0021;
    } else {
        _coords010021 = -gl_TexCoord[0].xy;
        _dx0021 = 1.00000000E+00 + _dx0021;
    } // end if
    _c0037 = _texture_coords0021 + _coords010021;
    _TMP2 = texture2D(_decal, _c0037);
    _b0039 = vec4(_InputGamma, _InputGamma, _InputGamma, _InputGamma);
    _TMP6 = pow(_TMP2.x, _b0039.x);
    _TMP7 = pow(_TMP2.y, _b0039.y);
    _TMP8 = pow(_TMP2.z, _b0039.z);
    _TMP9 = pow(_TMP2.w, _b0039.w);
    _colorNB0021 = vec4(_TMP6, _TMP7, _TMP8, _TMP9);
    _h_weight_010021 = _dx0021/_SPOT_WIDTH;
    if (_h_weight_010021 > 1.00000000E+00) { // if begin
        _h_weight_010021 = 1.00000000E+00;
    } // end if
    _h_weight_010021 = 1.00000000E+00 - _h_weight_010021*_h_weight_010021;
    _h_weight_010021 = _h_weight_010021*_h_weight_010021;
    _color0021 = _color0021 + _colorNB0021*vec4(_h_weight_010021, _h_weight_010021, _h_weight_010021, _h_weight_010021);
    _dy0021 = _coords0021.y - _pixel_center0021.y;
    _v_weight_000021 = _dy0021/_SPOT_HEIGHT;
    if (_v_weight_000021 > 1.00000000E+00) { // if begin
        _v_weight_000021 = 1.00000000E+00;
    } // end if
    _v_weight_000021 = 1.00000000E+00 - _v_weight_000021*_v_weight_000021;
    _v_weight_000021 = _v_weight_000021*_v_weight_000021;
    _color0021 = _color0021*vec4(_v_weight_000021, _v_weight_000021, _v_weight_000021, _v_weight_000021);
    if (_dy0021 > 0.00000000E+00) { // if begin
        _coords100021 = gl_TexCoord[1].xy;
        _dy0021 = 1.00000000E+00 - _dy0021;
    } else {
        _coords100021 = -gl_TexCoord[1].xy;
        _dy0021 = 1.00000000E+00 + _dy0021;
    } // end if
    _c0049 = _texture_coords0021 + _coords100021;
    _TMP3 = texture2D(_decal, _c0049);
    _b0051 = vec4(_InputGamma, _InputGamma, _InputGamma, _InputGamma);
    _TMP6 = pow(_TMP3.x, _b0051.x);
    _TMP7 = pow(_TMP3.y, _b0051.y);
    _TMP8 = pow(_TMP3.z, _b0051.z);
    _TMP9 = pow(_TMP3.w, _b0051.w);
    _colorNB0021 = vec4(_TMP6, _TMP7, _TMP8, _TMP9);
    _v_weight_100021 = _dy0021/_SPOT_HEIGHT;
    if (_v_weight_100021 > 1.00000000E+00) { // if begin
        _v_weight_100021 = 1.00000000E+00;
    } // end if
    _v_weight_100021 = 1.00000000E+00 - _v_weight_100021*_v_weight_100021;
    _v_weight_100021 = _v_weight_100021*_v_weight_100021;
    _color0021 = _color0021 + _colorNB0021*vec4(_v_weight_100021*_h_weight_000021, _v_weight_100021*_h_weight_000021, _v_weight_100021*_h_weight_000021, _v_weight_100021*_h_weight_000021);
    _c0061 = _texture_coords0021 + _coords010021 + _coords100021;
    _TMP4 = texture2D(_decal, _c0061);
    _b0063 = vec4(_InputGamma, _InputGamma, _InputGamma, _InputGamma);
    _TMP6 = pow(_TMP4.x, _b0063.x);
    _TMP7 = pow(_TMP4.y, _b0063.y);
    _TMP8 = pow(_TMP4.z, _b0063.z);
    _TMP9 = pow(_TMP4.w, _b0063.w);
    _colorNB0021 = vec4(_TMP6, _TMP7, _TMP8, _TMP9);
    _color0021 = _color0021 + _colorNB0021*vec4(_v_weight_100021*_h_weight_010021, _v_weight_100021*_h_weight_010021, _v_weight_100021*_h_weight_010021, _v_weight_100021*_h_weight_010021);
    _color0021 = _color0021*vec4(_COLOR_BOOST, _COLOR_BOOST, _COLOR_BOOST, _COLOR_BOOST);
    _b0073 = vec4(1.00000000E+00/_OutputGamma, 1.00000000E+00/_OutputGamma, 1.00000000E+00/_OutputGamma, 1.00000000E+00/_OutputGamma);
    _TMP6 = pow(_color0021.x, _b0073.x);
    _TMP7 = pow(_color0021.y, _b0073.y);
    _TMP8 = pow(_color0021.z, _b0073.z);
    _TMP9 = pow(_color0021.w, _b0073.w);
    _TMP5 = vec4(_TMP6, _TMP7, _TMP8, _TMP9);
    _TMP10 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _TMP5);
    _TMP82 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP10);
    gl_FragColor = _TMP82;
    return;
} // main end
