// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xsal/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xsal/shaders/2xsal-level2-pass2.cg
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
    vec4 _Color;
};

vec4 _ret_0;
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
float _dx0016;
float _dy0016;
vec2 _UL0016;
vec2 _UR0016;
vec2 _DL0016;
vec2 _DR0016;
float _m10016;
float _m20016;
vec3 _TMP140016;
vec3 _a0026;
vec3 _a0030;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = 1.00000000E+00/_IN1._texture_size1.x;
    _dx0016 = _TMP0*5.00000000E-01;
    _TMP1 = 1.00000000E+00/_IN1._texture_size1.y;
    _dy0016 = _TMP1*5.00000000E-01;
    _UL0016 = gl_TexCoord[0].xy + vec2(-_dx0016, -_dy0016);
    _UR0016 = gl_TexCoord[0].xy + vec2(_dx0016, -_dy0016);
    _DL0016 = gl_TexCoord[0].xy + vec2(-_dx0016, _dy0016);
    _DR0016 = gl_TexCoord[0].xy + vec2(_dx0016, _dy0016);
    _TMP2 = texture2D(_decal, _UL0016);
    _TMP3 = texture2D(_decal, _UR0016);
    _TMP4 = texture2D(_decal, _DL0016);
    _TMP5 = texture2D(_decal, _DR0016);
    _a0026 = _TMP2.xyz - _TMP5.xyz;
    _TMP6 = abs(_a0026);
    _TMP7 = dot(_TMP6, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10016 = _TMP7 + 1.00000005E-03;
    _a0030 = _TMP4.xyz - _TMP3.xyz;
    _TMP8 = abs(_a0030);
    _TMP9 = dot(_TMP8, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20016 = _TMP9 + 1.00000005E-03;
    _TMP140016 = (_m10016*(_TMP4.xyz + _TMP3.xyz) + _m20016*(_TMP5.xyz + _TMP2.xyz))/(2.00000000E+00*(_m10016 + _m20016));
    _ret_0 = vec4(_TMP140016.x, _TMP140016.y, _TMP140016.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
