// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/ntsc/shaders/artifact-colors -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: ntsc/shaders/artifact-colors/artifact-colors0.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic F_COL
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic rgb2yiq
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size1 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float F_COL :  : _F_COL : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float3x3 rgb2yiq :  : _rgb2yiq[0], 3 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1
//default rgb2yiq[0] = 0.299 0.596 0.211
//default rgb2yiq[1] = 0.587 -0.274 -0.523
//default rgb2yiq[2] = 0.114 -0.322 0.312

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
    vec2 _texCoord1;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP1;
float _TMP4;
float _TMP3;
float _TMP2;
vec4 _TMP0;
uniform input _IN1;
vec3 _r0016;
float _phase0018;
uniform float _F_COL;
uniform sampler2D _decal;
uniform vec3 _rgb2yiq[3];

 // main procedure, the original name was main_fragment
void main()
{

    float _Fcol;
    vec2 _fc;
    float _n1;
    vec2 _cOsc;
    float _sig;

    _Fcol = _IN1._video_size1.x*_F_COL;
    _fc = gl_TexCoord[0].xy*_IN1._output_size1.xy*(_IN1._texture_size1.xy/_IN1._video_size1.xy);
    _n1 = floor(_fc.x);
    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _r0016 = _TMP0.x*_rgb2yiq[0];
    _r0016 = _r0016 + _TMP0.y*_rgb2yiq[1];
    _r0016 = _r0016 + _TMP0.z*_rgb2yiq[2];
    _TMP2 = floor(_n1);
    _phase0018 = (6.28318548E+00*_Fcol*_TMP2)/_IN1._video_size1.x;
    _TMP3 = cos(_phase0018);
    _TMP4 = sin(_phase0018);
    _cOsc = vec2(_TMP3, _TMP4);
    _TMP1 = dot(_cOsc, _r0016.yz);
    _sig = _r0016.x + _TMP1;
    _ret_0 = vec4(_sig, 0.00000000E+00, 0.00000000E+00, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
