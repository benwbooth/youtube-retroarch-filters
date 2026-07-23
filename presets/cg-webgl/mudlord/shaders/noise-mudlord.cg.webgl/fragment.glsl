// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/mudlord/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: mudlord/shaders/noise-mudlord.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.IN
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  :  : 2 : 0
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  : _IN1._frame_count : 2 : 1
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float2 tex : $vin.TEXCOORD : TEX0 : 0 : 1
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
float _TMP2;
float _TMP3;
float _TMP1;
float _TMP0;
uniform sampler2D _s01;
uniform input _IN1;
float _frame_cnt0007;
vec2 _constant10007;
float _constant20007;
float _x0015;
float _x0017;
float _TMP18;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _color;

    _frame_cnt0007 = cos(_IN1._frame_count);
    _constant10007 = _frame_cnt0007*vec2( 1.29090910E+01, 7.82307663E+01);
    _constant20007 = (_frame_cnt0007*4.81344000E+05)/1.10000000E+01;
    _TMP0 = dot(gl_TexCoord[0].xy, _constant10007);
    _TMP1 = sin(_TMP0);
    _x0015 = _TMP1*_constant20007;
    _TMP2 = fract(_x0015);
    _x0017 = _TMP2 + 2.00000003E-01;
    _TMP3 = min(1.00000000E+00, _x0017);
    _TMP18 = max(0.00000000E+00, _TMP3);
    _color = texture2D(_s01, gl_TexCoord[0].xy);
    _color = (_color - 6.27451017E-02)*1.16438353E+00;
    _ret_0 = _color*_TMP18;
    gl_FragColor = _ret_0;
    return;
} // main end
