// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/color -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/color/vba-color.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic darken_screen
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float darken_screen :  : _darken_screen : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD : TEXCOORD : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size2;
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

float _TMP5;
float _TMP4;
float _TMP3;
float _TMP2;
vec4 _TMP6;
vec4 _TMP1;
vec4 _TMP0;
vec4 _TMP14;
vec4 _b0019;
vec4 _TMP34;
vec4 _r0041;
uniform sampler2D _decal;
uniform float _darken_screen;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _b0019 = vec4(1.45000005E+00 + _darken_screen*1.70000005E+00, 1.45000005E+00 + _darken_screen*1.70000005E+00, 1.45000005E+00 + _darken_screen*1.70000005E+00, 1.45000005E+00 + _darken_screen*1.70000005E+00);
    _TMP2 = pow(_TMP0.x, _b0019.x);
    _TMP3 = pow(_TMP0.y, _b0019.y);
    _TMP4 = pow(_TMP0.z, _b0019.z);
    _TMP5 = pow(_TMP0.w, _b0019.w);
    _TMP1 = vec4(_TMP2, _TMP3, _TMP4, _TMP5);
    _TMP6 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _TMP1.xyzw);
    _TMP34 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP6);
    _r0041.x = dot(vec4( 7.40000010E-01, 2.59999990E-01, 0.00000000E+00, 0.00000000E+00), _TMP34);
    _r0041.y = dot(vec4( 7.99999982E-02, 6.80000007E-01, 2.39999995E-01, 0.00000000E+00), _TMP34);
    _r0041.z = dot(vec4( 7.99999982E-02, 2.39999995E-01, 6.80000007E-01, 0.00000000E+00), _TMP34);
    _r0041.w = dot(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _TMP34);
    _TMP2 = pow(_r0041.x, 6.89655125E-01);
    _TMP3 = pow(_r0041.y, 6.89655125E-01);
    _TMP4 = pow(_r0041.z, 6.89655125E-01);
    _TMP5 = pow(_r0041.w, 6.89655125E-01);
    _TMP14 = vec4(_TMP2, _TMP3, _TMP4, _TMP5);
    gl_FragColor = _TMP14;
    return;
} // main end
