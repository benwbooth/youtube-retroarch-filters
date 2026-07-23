// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-hyllian-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-hyllian-multipass/crt-hyllian-pass0.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s_p : TEXUNIT0
//semantic main_fragment.IN
//semantic SHARPNESS
//semantic CRT_ANTI_RINGING
//semantic InputGamma
//var sampler2D s_p : TEXUNIT0 : _s_p1 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float SHARPNESS :  : _SHARPNESS : -1 : 1
//var float CRT_ANTI_RINGING :  : _CRT_ANTI_RINGING : -1 : 1
//var float InputGamma :  : _InputGamma : -1 : 1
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
vec3 _TMP8;
vec4 _TMP4;
float _TMP7;
float _TMP6;
float _TMP5;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec2 _TMP0;
uniform sampler2D _s_p1;
uniform input _IN1;
vec2 _c0024;
vec3 _b0026;
vec3 _b0036;
vec2 _c0044;
vec3 _b0046;
vec2 _c0054;
vec3 _b0056;
vec4 _r0068;
vec4 _v0068;
vec3 _r0078;
vec3 _TMP79;
uniform float _SHARPNESS;
uniform float _CRT_ANTI_RINGING;
uniform float _InputGamma;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _TextureSize;
    vec3 _color;
    vec2 _dx;
    vec2 _pix_coord;
    vec2 _tc;
    vec2 _fp;
    vec3 _c10;
    vec3 _c11;
    vec3 _c12;
    vec3 _c13;
    vec3 _min_sample;
    vec3 _max_sample;

    _TextureSize = vec2(_SHARPNESS*_IN1._texture_size.x, _IN1._texture_size.y);
    _dx = vec2(1.00000000E+00/_TextureSize.x, 0.00000000E+00);
    _pix_coord = gl_TexCoord[0].xy*_TextureSize + vec2( -5.00000000E-01, 0.00000000E+00);
    _TMP0 = floor(_pix_coord);
    _tc = (_TMP0 + vec2( 5.00000000E-01, 0.00000000E+00))/_TextureSize;
    _fp = fract(_pix_coord);
    _c0024 = _tc - _dx;
    _TMP1 = texture2D(_s_p1, _c0024);
    _b0026 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP5 = pow(_TMP1.x, _b0026.x);
    _TMP6 = pow(_TMP1.y, _b0026.y);
    _TMP7 = pow(_TMP1.z, _b0026.z);
    _c10 = vec3(_TMP5, _TMP6, _TMP7);
    _TMP2 = texture2D(_s_p1, _tc);
    _b0036 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP5 = pow(_TMP2.x, _b0036.x);
    _TMP6 = pow(_TMP2.y, _b0036.y);
    _TMP7 = pow(_TMP2.z, _b0036.z);
    _c11 = vec3(_TMP5, _TMP6, _TMP7);
    _c0044 = _tc + _dx;
    _TMP3 = texture2D(_s_p1, _c0044);
    _b0046 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP5 = pow(_TMP3.x, _b0046.x);
    _TMP6 = pow(_TMP3.y, _b0046.y);
    _TMP7 = pow(_TMP3.z, _b0046.z);
    _c12 = vec3(_TMP5, _TMP6, _TMP7);
    _c0054 = _tc + 2.00000000E+00*_dx;
    _TMP4 = texture2D(_s_p1, _c0054);
    _b0056 = vec3(_InputGamma, _InputGamma, _InputGamma);
    _TMP5 = pow(_TMP4.x, _b0056.x);
    _TMP6 = pow(_TMP4.y, _b0056.y);
    _TMP7 = pow(_TMP4.z, _b0056.z);
    _c13 = vec3(_TMP5, _TMP6, _TMP7);
    _min_sample = min(_c11, _c12);
    _max_sample = max(_c11, _c12);
    _v0068 = vec4(_fp.x*_fp.x*_fp.x, _fp.x*_fp.x, _fp.x, 1.00000000E+00);
    _r0068.x = dot(vec4( -5.00000000E-01, 1.00000000E+00, -5.00000000E-01, 0.00000000E+00), _v0068);
    _r0068.y = dot(vec4( 1.50000000E+00, -2.50000000E+00, 0.00000000E+00, 1.00000000E+00), _v0068);
    _r0068.z = dot(vec4( -1.50000000E+00, 2.00000000E+00, 5.00000000E-01, 0.00000000E+00), _v0068);
    _r0068.w = dot(vec4( 5.00000000E-01, -5.00000000E-01, 0.00000000E+00, 0.00000000E+00), _v0068);
    _r0078 = _r0068.x*_c10;
    _r0078 = _r0078 + _r0068.y*_c11;
    _r0078 = _r0078 + _r0068.z*_c12;
    _r0078 = _r0078 + _r0068.w*_c13;
    _TMP8 = min(_max_sample, _r0078);
    _TMP79 = max(_min_sample, _TMP8);
    _color = _r0078 + _CRT_ANTI_RINGING*(_TMP79 - _r0078);
    _ret_0 = vec4(_color.x, _color.y, _color.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
