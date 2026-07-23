// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/glow -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/glow/threshold.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.IN
//semantic GLOW_WHITEPOINT
//semantic GLOW_ROLLOFF
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 1 : 1
//var float GLOW_WHITEPOINT :  : _GLOW_WHITEPOINT : -1 : 1
//var float GLOW_ROLLOFF :  : _GLOW_ROLLOFF : -1 : 1
//var float2 tex : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

vec4 _ret_0;
vec3 _TMP1;
float _TMP4;
float _TMP3;
float _TMP2;
vec3 _TMP5;
vec4 _TMP0;
uniform sampler2D _s01;
vec3 _x0014;
vec3 _TMP15;
uniform float _GLOW_WHITEPOINT;
uniform float _GLOW_ROLLOFF;

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _color;

    _TMP0 = texture2D(_s01, gl_TexCoord[0].xy);
    _color = 1.14999998E+00*_TMP0.xyz;
    _x0014 = _color/_GLOW_WHITEPOINT;
    _TMP5 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0014);
    _TMP15 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP5);
    _TMP2 = pow(_TMP15.x, _GLOW_ROLLOFF);
    _TMP3 = pow(_TMP15.y, _GLOW_ROLLOFF);
    _TMP4 = pow(_TMP15.z, _GLOW_ROLLOFF);
    _TMP1 = vec3(_TMP2, _TMP3, _TMP4);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
