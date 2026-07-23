// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/mudlord/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: mudlord/shaders/sharpen.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.s0 : TEXUNIT0
//semantic SHARPEN_FACTOR
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 2 : 1
//var float SHARPEN_FACTOR :  : _SHARPEN_FACTOR : -1 : 1
//var float2 Tex : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float4 main_fragment.color : $vout.COLOR : COL : -1 : 1

#version 110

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

vec4 _TMP1;
vec4 _TMP0;
uniform sampler2D _s01;
vec2 _c0008;
vec2 _c0010;
uniform float _SHARPEN_FACTOR;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _Color;

    _Color = texture2D(_s01, gl_TexCoord[0].xy);
    _c0008 = gl_TexCoord[0].xy + 9.99999975E-05;
    _TMP0 = texture2D(_s01, _c0008);
    _Color = _Color - _TMP0*_SHARPEN_FACTOR;
    _c0010 = gl_TexCoord[0].xy - 9.99999975E-05;
    _TMP1 = texture2D(_s01, _c0010);
    _Color = _Color + _TMP1*_SHARPEN_FACTOR;
    _Color.w = 1.00000000E+00;
    gl_FragColor = _Color;
    return;
} // main end
