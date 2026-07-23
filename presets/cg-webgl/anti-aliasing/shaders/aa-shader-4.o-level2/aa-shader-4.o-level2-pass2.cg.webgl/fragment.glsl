// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/anti-aliasing/shaders/aa-shader-4.o-level2 -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: anti-aliasing/shaders/aa-shader-4.o-level2/aa-shader-4.o-level2-pass2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic AAOFFSET2
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float AAOFFSET2 :  : _AAOFFSET2 : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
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
    vec4 _Color;
    vec2 _texCoord;
};

float _TMP9;
vec3 _TMP8;
float _TMP7;
vec3 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
float _TMP1;
float _TMP0;
uniform input _IN1;
float _dx0017;
float _dy0017;
vec2 _UL0017;
vec2 _UR0017;
vec2 _DL0017;
vec2 _DR0017;
float _m10017;
float _m20017;
vec4 _final0017;
vec3 _TMP150017;
vec3 _a0027;
vec3 _a0031;
uniform float _AAOFFSET2;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = 1.00000000E+00/_IN1._texture_size1.x;
    _dx0017 = _TMP0*_AAOFFSET2;
    _TMP1 = 1.00000000E+00/_IN1._texture_size1.y;
    _dy0017 = _TMP1*_AAOFFSET2;
    _UL0017 = gl_TexCoord[0].xy + vec2(-_dx0017, -_dy0017);
    _UR0017 = gl_TexCoord[0].xy + vec2(_dx0017, -_dy0017);
    _DL0017 = gl_TexCoord[0].xy + vec2(-_dx0017, _dy0017);
    _DR0017 = gl_TexCoord[0].xy + vec2(_dx0017, _dy0017);
    _TMP2 = texture2D(_decal, _UL0017);
    _TMP3 = texture2D(_decal, _UR0017);
    _TMP4 = texture2D(_decal, _DL0017);
    _TMP5 = texture2D(_decal, _DR0017);
    _a0027 = _TMP2.xyz - _TMP5.xyz;
    _TMP6 = abs(_a0027);
    _TMP7 = dot(_TMP6, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10017 = _TMP7 + 1.00000005E-03;
    _a0031 = _TMP4.xyz - _TMP3.xyz;
    _TMP8 = abs(_a0031);
    _TMP9 = dot(_TMP8, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20017 = _TMP9 + 1.00000005E-03;
    _TMP150017 = (_m10017*(_TMP4.xyz + _TMP3.xyz) + _m20017*(_TMP5.xyz + _TMP2.xyz))/(2.00000000E+00*(_m10017 + _m20017));
    _final0017 = vec4(_TMP150017.x, _TMP150017.y, _TMP150017.z, 1.00000000E+00);
    gl_FragColor = _final0017;
    return;
} // main end
