// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-easymode-halation -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-easymode-halation/linearize.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic GAMMA_INPUT
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float GAMMA_INPUT :  : _GAMMA_INPUT : -1 : 1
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

vec4 _TMP0;
float _TMP4;
float _TMP3;
float _TMP2;
float _TMP1;
vec4 _TMP10;
uniform sampler2D _decal;
uniform float _GAMMA_INPUT;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP1 = pow(_TMP0.x, _GAMMA_INPUT);
    _TMP2 = pow(_TMP0.y, _GAMMA_INPUT);
    _TMP3 = pow(_TMP0.z, _GAMMA_INPUT);
    _TMP4 = pow(_TMP0.w, _GAMMA_INPUT);
    _TMP10 = vec4(_TMP1, _TMP2, _TMP3, _TMP4);
    gl_FragColor = _TMP10;
    return;
} // main end
