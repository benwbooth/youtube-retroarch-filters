// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/anti-aliasing/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: anti-aliasing/shaders/fxaa-edge-detect.cg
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
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 VOUT.vpos : $vin.TEXCOORD1 :  : 0 : 0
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
    vec4 _vpos1;
    vec2 _texCoord1;
};

struct deltas {
    vec2 _UL;
    vec2 _UR;
    vec2 _DL;
    vec2 _DR;
    vec2 _M;
};

float _TMP12;
float _TMP11;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform input _IN1;
vec2 _ps0019;
deltas _TMP170019;
float _lumaUL0019;
float _lumaUR0019;
float _lumaDL0019;
float _lumaDR0019;
vec2 _dir0019;
vec4 _final0019;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _ps0019 = vec2(9.99899983E-01/_IN1._texture_size1.x, 9.99899983E-01/_IN1._texture_size1.y);
    _TMP170019._UL = gl_TexCoord[0].xy + vec2(-_ps0019.x, -_ps0019.y);
    _TMP170019._UR = gl_TexCoord[0].xy + vec2(_ps0019.x, -_ps0019.y);
    _TMP170019._DL = gl_TexCoord[0].xy + vec2(-_ps0019.x, _ps0019.y);
    _TMP170019._DR = gl_TexCoord[0].xy + vec2(_ps0019.x, _ps0019.y);
    _TMP0 = texture2D(_decal, _TMP170019._UL);
    _TMP1 = texture2D(_decal, _TMP170019._UR);
    _TMP2 = texture2D(_decal, _TMP170019._DL);
    _TMP3 = texture2D(_decal, _TMP170019._DR);
    _lumaUL0019 = dot(_TMP0.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _lumaUR0019 = dot(_TMP1.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _lumaDL0019 = dot(_TMP2.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _lumaDR0019 = dot(_TMP3.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _dir0019.x = -((_lumaUL0019 + _lumaUR0019) - (_lumaDR0019 + _lumaDL0019));
    _dir0019.y = (_lumaUR0019 + _lumaDR0019) - (_lumaUL0019 + _lumaDL0019);
    _TMP11 = abs(_dir0019.x);
    _TMP12 = abs(_dir0019.y);
    _final0019 = vec4(_TMP11 + _TMP12, _TMP11 + _TMP12, _TMP11 + _TMP12, _TMP11 + _TMP12);
    gl_FragColor = _final0019;
    return;
} // main end
