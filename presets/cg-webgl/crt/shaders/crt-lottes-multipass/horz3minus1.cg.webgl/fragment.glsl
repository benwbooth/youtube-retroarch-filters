// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-lottes-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-lottes-multipass/horz3minus1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.IN
//semantic main_fragment.REFERENCE
//semantic IN_global
//semantic s0_global
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float2 REFERENCE.video_size :  :  : 3 : 0
//var float2 REFERENCE.texture_size :  :  : 3 : 0
//var float2 REFERENCE.output_size :  :  : 3 : 0
//var sampler2D REFERENCE.texture :  : _REFERENCE1._texture : 3 : 1
//var float2 tex : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float4 main_fragment.color : $vout.COLOR : COL : -1 : 1

#version 110

struct prev {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    sampler2D _texture;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct output {
    vec4 _color;
};

vec3 _TMP0;
float _TMP5;
float _TMP4;
vec2 _TMP1;
vec2 _TMP3;
vec4 _TMP2;
uniform input _IN1;
uniform prev _REFERENCE1;
vec3 _b0013;
vec3 _c0013;
vec2 _pos0027;
float _TMP30;
float _pos0031;
float _x0035;
float _TMP36;
float _x0041;
float _TMP42;
float _pos0043;
float _x0047;

 // main procedure, the original name was main_fragment
void main()
{

    output _OUT;

    _TMP2 = texture2D(_REFERENCE1._texture, gl_TexCoord[0].xy);
    _b0013 = _TMP2.xyz;
    _TMP2 = texture2D(_REFERENCE1._texture, gl_TexCoord[0].xy);
    _c0013 = _TMP2.xyz;
    _TMP2 = texture2D(_REFERENCE1._texture, gl_TexCoord[0].xy);
    _pos0027 = gl_TexCoord[0].xy*_IN1._texture_size.xy;
    _TMP3 = floor(_pos0027);
    _TMP1 = -((_pos0027 - _TMP3) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos0031 = _TMP1.x - 1.00000000E+00;
    _TMP4 = abs(_pos0031);
    _TMP5 = _TMP4*_TMP4;
    _x0035 = -1.00000000E+01*_TMP5;
    _TMP30 = exp2(_x0035);
    _TMP4 = abs(_TMP1.x);
    _TMP5 = _TMP4*_TMP4;
    _x0041 = -1.00000000E+01*_TMP5;
    _TMP36 = exp2(_x0041);
    _pos0043 = _TMP1.x + 1.00000000E+00;
    _TMP4 = abs(_pos0043);
    _TMP5 = _TMP4*_TMP4;
    _x0047 = -1.00000000E+01*_TMP5;
    _TMP42 = exp2(_x0047);
    _TMP0 = (_b0013*_TMP30 + _c0013*_TMP36 + _TMP2.xyz*_TMP42)/(_TMP30 + _TMP36 + _TMP42);
    _OUT._color = vec4(_TMP0.x, _TMP0.y, _TMP0.z, 1.00000000E+00);
    gl_FragColor = _OUT._color;
    return;
} // main end
