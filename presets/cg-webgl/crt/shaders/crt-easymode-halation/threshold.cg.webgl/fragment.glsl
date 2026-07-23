// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-easymode-halation -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-easymode-halation/threshold.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.PASSPREV3
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 PASSPREV3.video_size :  :  : 0 : 0
//var float2 PASSPREV3.texture_size :  :  : 0 : 0
//var float2 PASSPREV3.output_size :  :  : 0 : 0
//var sampler2D PASSPREV3.texture :  : _PASSPREV3 : 0 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 1 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 1 : 0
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
    sampler2D _texture1;
};

struct prev {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    sampler2D _texture;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord1;
    vec4 _Color;
};

vec4 _ret_0;
vec4 _TMP1;
vec4 _TMP0;
vec3 _TMP2;
uniform prev _PASSPREV32;
vec3 _x0016;
vec3 _TMP17;
uniform sampler2D _decal;
uniform sampler2D _PASSPREV3;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP1 = texture2D(_PASSPREV3, gl_TexCoord[0].xy);
    _x0016 = _TMP0.xyz - _TMP1.xyz;
    _TMP2 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0016);
    _TMP17 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP2);
    _ret_0 = vec4(_TMP17.x, _TMP17.y, _TMP17.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
