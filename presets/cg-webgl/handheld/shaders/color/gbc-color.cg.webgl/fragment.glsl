// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/color -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/color/gbc-color.cg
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
vec4 _TMP1;
vec4 _TMP0;
vec4 _TMP12;
vec4 _b0017;
vec4 _r0027;
uniform sampler2D _decal;
uniform float _darken_screen;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _b0017 = vec4(2.20000005E+00 + _darken_screen, 2.20000005E+00 + _darken_screen, 2.20000005E+00 + _darken_screen, 2.20000005E+00 + _darken_screen);
    _TMP2 = pow(_TMP0.x, _b0017.x);
    _TMP3 = pow(_TMP0.y, _b0017.y);
    _TMP4 = pow(_TMP0.z, _b0017.z);
    _TMP5 = pow(_TMP0.w, _b0017.w);
    _TMP1 = vec4(_TMP2, _TMP3, _TMP4, _TMP5);
    _r0027.x = dot(vec4( 7.88240016E-01, 1.21569999E-01, 0.00000000E+00, 0.00000000E+00), _TMP1.xyzw);
    _r0027.y = dot(vec4( 2.50000004E-02, 7.29409993E-01, 2.75000006E-01, 0.00000000E+00), _TMP1.xyzw);
    _r0027.z = dot(vec4( 1.20389998E-01, 1.21569999E-01, 8.19999993E-01, 0.00000000E+00), _TMP1.xyzw);
    _r0027.w = dot(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 1.00000000E+00), _TMP1.xyzw);
    _TMP2 = pow(_r0027.x, 4.54545438E-01);
    _TMP3 = pow(_r0027.y, 4.54545438E-01);
    _TMP4 = pow(_r0027.z, 4.54545438E-01);
    _TMP5 = pow(_r0027.w, 4.54545438E-01);
    _TMP12 = vec4(_TMP2, _TMP3, _TMP4, _TMP5);
    gl_FragColor = _TMP12;
    return;
} // main end
