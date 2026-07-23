// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/waterpaint/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: waterpaint/shaders/waterpaint.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.s0 : TEXUNIT0
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float IN.frame_rotation :  :  : 1 : 0
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 2 : 1
//var float4 co.c00_01 : $vin.gl_TexCoord[0] : gl_TexCoord[0] : 0 : 1
//var float4 co.c02_10 : $vin.gl_TexCoord[1] : gl_TexCoord[1] : 0 : 1
//var float2 co.c11 : $vin.gl_TexCoord[2].xy : gl_TexCoord[2].xy : 0 : 1
//var float4 co.c12_20 : $vin.gl_TexCoord[3] : gl_TexCoord[3] : 0 : 1
//var float4 co.c21_22 : $vin.gl_TexCoord[4] : gl_TexCoord[4] : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct tex_coords {
    vec4 _c00_01;
    vec4 _c02_10;
    vec2 _c111;
    vec4 _c12_20;
    vec4 _c21_22;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

vec4 _ret_0;
vec3 _TMP18;
vec3 _TMP17;
vec3 _TMP15;
vec3 _TMP14;
float _TMP13;
float _TMP12;
float _TMP11;
float _TMP10;
float _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
tex_coords _co1;
uniform input _IN1;
uniform sampler2D _s01;
float _x0042;
float _x0046;
float _x0050;
float _x0054;
float _x0058;
vec3 _a0064;
vec3 _diff0066;
vec3 _TMP67;
vec3 _x0074;
vec3 _TMP75;

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _first;
    vec3 _second;
    vec3 _mid_horiz;
    vec3 _mid_vert;
    vec3 _res;
    vec3 _final;

    _TMP0 = texture2D(_s01, gl_TexCoord[0].xy);
    _TMP1 = texture2D(_s01, gl_TexCoord[0].zw);
    _TMP2 = texture2D(_s01, gl_TexCoord[1].xy);
    _TMP3 = texture2D(_s01, gl_TexCoord[1].zw);
    _TMP5 = texture2D(_s01, gl_TexCoord[3].xy);
    _TMP6 = texture2D(_s01, gl_TexCoord[3].zw);
    _TMP7 = texture2D(_s01, gl_TexCoord[4].xy);
    _TMP8 = texture2D(_s01, gl_TexCoord[4].zw);
    _x0042 = gl_TexCoord[2].xy.x*_IN1._texture_size.x + 5.00000000E-01;
    _TMP9 = fract(_x0042);
    _first = _TMP0.xyz + _TMP9*(_TMP6.xyz - _TMP0.xyz);
    _x0046 = gl_TexCoord[2].xy.x*_IN1._texture_size.x + 5.00000000E-01;
    _TMP10 = fract(_x0046);
    _second = _TMP2.xyz + _TMP10*(_TMP8.xyz - _TMP2.xyz);
    _x0050 = gl_TexCoord[2].xy.x*_IN1._texture_size.x + 5.00000000E-01;
    _TMP11 = fract(_x0050);
    _mid_horiz = _TMP1.xyz + _TMP11*(_TMP7.xyz - _TMP1.xyz);
    _x0054 = gl_TexCoord[2].xy.y*_IN1._texture_size.y + 5.00000000E-01;
    _TMP12 = fract(_x0054);
    _mid_vert = _TMP3.xyz + _TMP12*(_TMP5.xyz - _TMP3.xyz);
    _x0058 = gl_TexCoord[2].xy.y*_IN1._texture_size.y + 5.00000000E-01;
    _TMP13 = fract(_x0058);
    _res = _first + _TMP13*(_second - _first);
    _TMP14 = _mid_horiz + 5.00000000E-01*(_mid_vert - _mid_horiz);
    _a0064 = _res - _TMP14;
    _TMP15 = abs(_a0064);
    _final = 2.59999990E-01*(_res + _mid_horiz + _mid_vert) + 3.50000000E+00*_TMP15;
    _diff0066 = _final - vec3( 8.00000012E-01, 8.00000012E-01, 8.00000012E-01);
    _TMP17 = min(vec3( 1.00000000E+02, 1.00000000E+02, 1.00000000E+02), _diff0066);
    _TMP67 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP17);
    _x0074 = _final - _TMP67*8.00000012E-01;
    _TMP18 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0074);
    _TMP75 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP18);
    _ret_0 = vec4(_TMP75.x, _TMP75.y, _TMP75.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
