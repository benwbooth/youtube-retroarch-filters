// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/retro-v2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic RETRO_PIXEL_SIZE
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size1 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float RETRO_PIXEL_SIZE :  : _RETRO_PIXEL_SIZE : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD : TEXCOORD : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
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
    vec2 _texCoord1;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP3;
vec3 _TMP9;
float _TMP7;
float _TMP6;
float _TMP5;
vec2 _TMP8;
vec4 _TMP0;
uniform input _IN1;
vec3 _E0017;
vec2 _fp0017;
vec2 _ps0017;
vec2 _f0017;
float _max_coord0017;
vec3 _res0017;
vec2 _x0029;
vec2 _TMP30;
vec2 _x0031;
vec2 _TMP36;
vec2 _x0037;
vec3 _a0045;
vec3 _b0045;
vec3 _TMP54;
uniform sampler2D _decal;
uniform float _RETRO_PIXEL_SIZE;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP5 = pow(_TMP0.x, 2.40000010E+00);
    _TMP6 = pow(_TMP0.y, 2.40000010E+00);
    _TMP7 = pow(_TMP0.z, 2.40000010E+00);
    _E0017 = vec3(_TMP5, _TMP6, _TMP7);
    _x0029 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _fp0017 = fract(_x0029);
    _ps0017 = _IN1._video_size1/_IN1._output_size1;
    _x0031 = _fp0017 + 5.00000000E-01*_ps0017;
    _TMP8 = min(vec2( 1.00000000E+00, 1.00000000E+00), _x0031);
    _TMP30 = max(vec2( 0.00000000E+00, 0.00000000E+00), _TMP8);
    _x0037 = _TMP30 - vec2(_RETRO_PIXEL_SIZE, _RETRO_PIXEL_SIZE);
    _TMP8 = min(_ps0017.xx, _x0037);
    _TMP36 = max(vec2( 0.00000000E+00, 0.00000000E+00), _TMP8);
    _f0017 = _TMP36/_ps0017;
    _max_coord0017 = max(_f0017.x, _f0017.y);
    _a0045 = _E0017*(1.03999996E+00 + _fp0017.x*_fp0017.y);
    _b0045 = _E0017*3.60000014E-01;
    _res0017 = _a0045 + _max_coord0017*(_b0045 - _a0045);
    _TMP5 = pow(_res0017.x, 4.54545438E-01);
    _TMP6 = pow(_res0017.y, 4.54545438E-01);
    _TMP7 = pow(_res0017.z, 4.54545438E-01);
    _TMP3 = vec3(_TMP5, _TMP6, _TMP7);
    _TMP9 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _TMP3);
    _TMP54 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP9);
    _ret_0 = vec4(_TMP54.x, _TMP54.y, _TMP54.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
