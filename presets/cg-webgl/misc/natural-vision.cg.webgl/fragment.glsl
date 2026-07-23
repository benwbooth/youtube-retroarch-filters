// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/misc -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: misc/natural-vision.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic GIN
//semantic GOUT
//semantic Y
//semantic I
//semantic Q
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float GIN :  : _GIN : -1 : 1
//var float GOUT :  : _GOUT : -1 : 1
//var float Y :  : _Y : -1 : 1
//var float I :  : _I : -1 : 1
//var float Q :  : _Q : -1 : 1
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

vec4 _ret_0;
float _TMP5;
float _TMP4;
float _TMP3;
vec3 _TMP6;
float _TMP2;
vec4 _TMP1;
vec3 _c0022;
vec3 _r0034;
vec3 _TMP43;
vec3 _r0050;
vec3 _b0058;
uniform sampler2D _decal;
uniform float _GIN;
uniform float _GOUT;
uniform float _Y;
uniform float _I;
uniform float _Q;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP1 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP3 = pow(_TMP1.x, _GIN);
    _TMP4 = pow(_TMP1.y, _GIN);
    _TMP5 = pow(_TMP1.z, _GIN);
    _c0022 = vec3(_TMP3, _TMP4, _TMP5);
    _r0034.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _c0022);
    _r0034.y = dot(vec3( 5.95716000E-01, -2.74453014E-01, -3.21262985E-01), _c0022);
    _r0034.z = dot(vec3( 2.11456001E-01, -5.22590995E-01, 3.11134994E-01), _c0022);
    _TMP2 = pow(_r0034.x, _Y);
    _c0022 = vec3(_TMP2, _r0034.y*_I, _r0034.z*_Q);
    _TMP6 = min(vec3( 1.00000000E+00, 5.95716000E-01, 5.22590995E-01), _c0022);
    _TMP43 = max(vec3( 0.00000000E+00, -5.95716000E-01, -5.22590995E-01), _TMP6);
    _r0050.x = dot(vec3( 1.00000000E+00, 9.56295729E-01, 6.21024430E-01), _TMP43);
    _r0050.y = dot(vec3( 1.00000000E+00, -2.72122115E-01, -6.47380590E-01), _TMP43);
    _r0050.z = dot(vec3( 1.00000000E+00, -1.10698903E+00, 1.70461500E+00), _TMP43);
    _b0058 = vec3(1.00000000E+00/_GOUT, 1.00000000E+00/_GOUT, 1.00000000E+00/_GOUT);
    _TMP3 = pow(_r0050.x, _b0058.x);
    _TMP4 = pow(_r0050.y, _b0058.y);
    _TMP5 = pow(_r0050.z, _b0058.z);
    _c0022 = vec3(_TMP3, _TMP4, _TMP5);
    _ret_0 = vec4(_c0022.x, _c0022.y, _c0022.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
