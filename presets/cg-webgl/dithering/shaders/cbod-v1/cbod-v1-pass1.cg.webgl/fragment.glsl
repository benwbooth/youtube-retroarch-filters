// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/dithering/shaders/cbod-v1 -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: dithering/shaders/cbod-v1/cbod-v1-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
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
};

vec4 _ret_0;
vec4 _TMP10;
vec4 _TMP9;
float _TMP8;
float _TMP7;
vec4 _TMP6;
vec4 _TMP5;
float _TMP4;
float _TMP3;
float _TMP11;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform input _IN1;
vec2 _uv0018;
vec2 _uv_shift0018;
vec3 _dither_v_zone0018;
vec3 _safe_zone0018;
vec3 _blur_h0018;
vec3 _finalcolor0018;
vec2 _c0022;
vec2 _c0024;
float _x0030;
float _TMP31;
vec2 _c0040;
vec4 _a0042;
vec2 _c0048;
vec3 _t0050;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _uv0018 = gl_TexCoord[0].xy - (1.00000000E+00/_IN1._texture_size1)*2.50000000E-01;
    _uv_shift0018 = 1.00000000E+00/_IN1._texture_size1;
    _TMP0 = texture2D(_decal, _uv0018);
    _c0022 = _uv0018 + vec2(_uv_shift0018.x, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0022);
    _c0024 = _uv0018 - vec2(_uv_shift0018.x, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0024);
    _dither_v_zone0018 = vec3(float((_TMP1.x == _TMP2.x)), float((_TMP1.y == _TMP2.y)), float((_TMP1.z == _TMP2.z)));
    _TMP3 = dot(_dither_v_zone0018, vec3( 3.33330005E-01, 3.33330005E-01, 3.33330005E-01));
    _x0030 = (_TMP3 - 2.00000003E-01)/8.00000012E-01;
    _TMP11 = min(1.00000000E+00, _x0030);
    _TMP31 = max(0.00000000E+00, _TMP11);
    _TMP4 = _TMP31*_TMP31*(3.00000000E+00 - 2.00000000E+00*_TMP31);
    _TMP5 = texture2D(_decal, _uv0018);
    _c0040 = _uv0018 - vec2(_uv_shift0018.x, 0.00000000E+00);
    _TMP6 = texture2D(_decal, _c0040);
    _a0042 = _TMP5 - _TMP6;
    _TMP7 = dot(_a0042, vec4( 3.33299994E-01, 3.33299994E-01, 3.33299994E-01, 3.33299994E-01));
    _TMP8 = abs(_TMP7);
    _safe_zone0018 = vec3(float((_TMP8 < 4.49999988E-01)), float((_TMP8 < 4.49999988E-01)), float((_TMP8 < 4.49999988E-01)));
    _TMP9 = texture2D(_decal, _uv0018);
    _c0048 = _uv0018 - vec2(_uv_shift0018.x, 0.00000000E+00);
    _TMP10 = texture2D(_decal, _c0048);
    _blur_h0018 = (_TMP9.xyz + _TMP10.xyz)*5.00000000E-01;
    _t0050 = vec3(_TMP4, _TMP4, _TMP4)*_safe_zone0018;
    _finalcolor0018 = _TMP0.xyz + _t0050*(_blur_h0018 - _TMP0.xyz);
    _ret_0 = vec4(_finalcolor0018.x, _finalcolor0018.y, _finalcolor0018.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
