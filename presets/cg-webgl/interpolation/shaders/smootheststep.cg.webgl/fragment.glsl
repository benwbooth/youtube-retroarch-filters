// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/interpolation/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: interpolation/shaders/smootheststep.cg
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

uniform input _IN1;
vec4 _TMP4;
vec2 _p0005;
vec2 _i0005;
vec2 _f0005;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _p0005 = gl_TexCoord[0].xy*_IN1._texture_size1 + vec2( 5.00000000E-01, 5.00000000E-01);
    _i0005 = floor(_p0005);
    _f0005 = _p0005 - _i0005;
    _f0005 = _f0005*_f0005*_f0005*_f0005*(_f0005*(_f0005*(-2.00000000E+01*_f0005 + vec2( 7.00000000E+01, 7.00000000E+01)) - vec2( 8.40000000E+01, 8.40000000E+01)) + vec2( 3.50000000E+01, 3.50000000E+01));
    _p0005 = _i0005 + _f0005;
    _p0005 = (_p0005 - vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size1;
    _TMP4 = texture2D(_decal, _p0005);
    gl_FragColor = _TMP4;
    return;
} // main end
