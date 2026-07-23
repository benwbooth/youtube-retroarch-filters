// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-hyllian-glow -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-hyllian-glow/crt-hyllian.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s_p : TEXUNIT0
//semantic main_fragment.IN
//semantic SHARPNESS
//semantic RED_BOOST
//semantic GREEN_BOOST
//semantic SCANLINES_STRENGTH
//semantic BEAM_MIN_WIDTH
//semantic BEAM_MAX_WIDTH
//semantic COLOR_BOOST
//semantic CRT_TV_BLUE_TINT
//var sampler2D s_p : TEXUNIT0 : _s_p1 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float SCANLINES_STRENGTH :  : _SCANLINES_STRENGTH : -1 : 1
//var float BEAM_MIN_WIDTH :  : _BEAM_MIN_WIDTH : -1 : 1
//var float BEAM_MAX_WIDTH :  : _BEAM_MAX_WIDTH : -1 : 1
//var float COLOR_BOOST :  : _COLOR_BOOST : -1 : 1
//var float CRT_TV_BLUE_TINT :  : _CRT_TV_BLUE_TINT : -1 : 1
//var float2 VAR.texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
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

struct out_vertex {
    vec2 _texCoord;
};

vec4 _ret_0;
vec3 _TMP9;
float _TMP12;
float _TMP11;
float _TMP10;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec2 _TMP0;
uniform sampler2D _s_p1;
uniform input _IN1;
vec2 _c0034;
vec2 _c0036;
vec2 _c0038;
vec2 _c0040;
vec2 _c0042;
vec2 _c0046;
vec2 _c0048;
vec4 _r0050;
vec4 _v0050;
vec3 _r0060;
vec3 _r0062;
vec3 _TMP67;
vec3 _x0068;
vec3 _TMP73;
vec3 _x0074;
vec3 _TMP79;
vec3 _x0080;
vec3 _TMP89;
vec3 _x0090;
vec3 _TMP99;
vec3 _x0100;
uniform float _SCANLINES_STRENGTH;
uniform float _BEAM_MIN_WIDTH;
uniform float _BEAM_MAX_WIDTH;
uniform float _COLOR_BOOST;
uniform float _CRT_TV_BLUE_TINT;

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _color;
    vec2 _dx;
    vec2 _dy;
    vec2 _pix_coord;
    vec2 _tc;
    vec2 _fp;
    float _pos1;
    vec3 _lum0;
    vec3 _lum1;

    _dx = vec2(1.00000000E+00/_IN1._texture_size.x, 0.00000000E+00);
    _dy = vec2(0.00000000E+00, 1.00000000E+00/_IN1._texture_size.y);
    _pix_coord = gl_TexCoord[0].xy*_IN1._texture_size + vec2( -5.00000000E-01, 5.00000000E-01);
    _TMP0 = floor(_pix_coord);
    _tc = (_TMP0 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size;
    _fp = fract(_pix_coord);
    _c0034 = (_tc - _dx) - _dy;
    _TMP1 = texture2D(_s_p1, _c0034);
    _c0036 = _tc - _dy;
    _TMP2 = texture2D(_s_p1, _c0036);
    _c0038 = (_tc + _dx) - _dy;
    _TMP3 = texture2D(_s_p1, _c0038);
    _c0040 = (_tc + 2.00000000E+00*_dx) - _dy;
    _TMP4 = texture2D(_s_p1, _c0040);
    _c0042 = _tc - _dx;
    _TMP5 = texture2D(_s_p1, _c0042);
    _TMP6 = texture2D(_s_p1, _tc);
    _c0046 = _tc + _dx;
    _TMP7 = texture2D(_s_p1, _c0046);
    _c0048 = _tc + 2.00000000E+00*_dx;
    _TMP8 = texture2D(_s_p1, _c0048);
    _v0050 = vec4(_fp.x*_fp.x*_fp.x, _fp.x*_fp.x, _fp.x, 1.00000000E+00);
    _r0050.x = dot(vec4( -5.00000000E-01, 1.00000000E+00, -5.00000000E-01, 0.00000000E+00), _v0050);
    _r0050.y = dot(vec4( 1.50000000E+00, -2.50000000E+00, 0.00000000E+00, 1.00000000E+00), _v0050);
    _r0050.z = dot(vec4( -1.50000000E+00, 2.00000000E+00, 5.00000000E-01, 0.00000000E+00), _v0050);
    _r0050.w = dot(vec4( 5.00000000E-01, -5.00000000E-01, 0.00000000E+00, 0.00000000E+00), _v0050);
    _r0060 = _r0050.x*_TMP1.xyz;
    _r0060 = _r0060 + _r0050.y*_TMP2.xyz;
    _r0060 = _r0060 + _r0050.z*_TMP3.xyz;
    _r0060 = _r0060 + _r0050.w*_TMP4.xyz;
    _r0062 = _r0050.x*_TMP5.xyz;
    _r0062 = _r0062 + _r0050.y*_TMP6.xyz;
    _r0062 = _r0062 + _r0050.z*_TMP7.xyz;
    _r0062 = _r0062 + _r0050.w*_TMP8.xyz;
    _pos1 = 1.00000000E+00 - _fp.y;
    _lum0 = vec3(_BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH) + _r0060*(vec3(_BEAM_MAX_WIDTH, _BEAM_MAX_WIDTH, _BEAM_MAX_WIDTH) - vec3(_BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH));
    _lum1 = vec3(_BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH) + _r0062*(vec3(_BEAM_MAX_WIDTH, _BEAM_MAX_WIDTH, _BEAM_MAX_WIDTH) - vec3(_BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH));
    _x0068 = _fp.y/(_lum0 + 1.00000001E-07);
    _TMP9 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0068);
    _TMP67 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP9);
    _x0074 = _pos1/(_lum1 + 1.00000001E-07);
    _TMP9 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0074);
    _TMP73 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP9);
    _x0080 = ((-1.00000000E+01*_SCANLINES_STRENGTH)*_TMP67)*_TMP67;
    _TMP10 = pow(2.71828198E+00, _x0080.x);
    _TMP11 = pow(2.71828198E+00, _x0080.y);
    _TMP12 = pow(2.71828198E+00, _x0080.z);
    _TMP79 = vec3(_TMP10, _TMP11, _TMP12);
    _x0090 = ((-1.00000000E+01*_SCANLINES_STRENGTH)*_TMP73)*_TMP73;
    _TMP10 = pow(2.71828198E+00, _x0090.x);
    _TMP11 = pow(2.71828198E+00, _x0090.y);
    _TMP12 = pow(2.71828198E+00, _x0090.z);
    _TMP89 = vec3(_TMP10, _TMP11, _TMP12);
    _x0100 = _r0060*_TMP79 + _r0062*_TMP89;
    _TMP9 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0100);
    _TMP99 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP9);
    _color = _TMP99*_COLOR_BOOST;
    _color.z = _color.z*_CRT_TV_BLUE_TINT;
    _ret_0 = vec4(_color.x, _color.y, _color.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
