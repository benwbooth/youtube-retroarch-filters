// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/ds-hybrid-view.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic screen_toggle
//semantic aspect_correction
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float screen_toggle :  : _screen_toggle : -1 : 1
//var float aspect_correction :  : _aspect_correction : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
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

vec4 _TMP1;
vec4 _TMP0;
vec2 _bigCoord0009;
vec2 _smallCoord0009;
vec4 _final0009;
uniform sampler2D _decal;
uniform float _screen_toggle;
uniform float _aspect_correction;

 // main procedure, the original name was main_fragment
void main()
{


    _bigCoord0009 = gl_TexCoord[0].xy*vec2( 3.55699986E-01, 3.55699986E-01) + vec2(0.00000000E+00, 3.75000000E-01*_screen_toggle);
    _smallCoord0009 = gl_TexCoord[0].xy*vec2( 1.06500006E+00, 1.00000000E+00) + vec2(-1.49699998E+00, -1.74999997E-01/_aspect_correction);
    _TMP0 = texture2D(_decal, _bigCoord0009);
    _TMP1 = texture2D(_decal, _smallCoord0009);
    _final0009 = _TMP0 + _TMP1;
    gl_FragColor = _final0009;
    return;
} // main end
