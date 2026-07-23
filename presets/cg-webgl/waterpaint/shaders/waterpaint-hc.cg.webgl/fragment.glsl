// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/waterpaint/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: waterpaint/shaders/waterpaint-hc.cg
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

vec3 _TMP15;
vec4 _TMP16;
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
float _x0040;
float _x0044;
float _x0048;
float _x0052;
float _x0056;
vec3 _a0062;
vec4 _x0064;
vec4 _TMP65;

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _first;
    vec3 _second;
    vec3 _mid_horiz;
    vec3 _mid_vert;
    vec3 _res;
    vec3 _TMP20;

    _TMP0 = texture2D(_s01, gl_TexCoord[0].xy);
    _TMP1 = texture2D(_s01, gl_TexCoord[0].zw);
    _TMP2 = texture2D(_s01, gl_TexCoord[1].xy);
    _TMP3 = texture2D(_s01, gl_TexCoord[1].zw);
    _TMP5 = texture2D(_s01, gl_TexCoord[3].xy);
    _TMP6 = texture2D(_s01, gl_TexCoord[3].zw);
    _TMP7 = texture2D(_s01, gl_TexCoord[4].xy);
    _TMP8 = texture2D(_s01, gl_TexCoord[4].zw);
    _x0040 = gl_TexCoord[2].xy.x*_IN1._texture_size.x + 5.00000000E-01;
    _TMP9 = fract(_x0040);
    _first = _TMP0.xyz + _TMP9*(_TMP6.xyz - _TMP0.xyz);
    _x0044 = gl_TexCoord[2].xy.x*_IN1._texture_size.x + 5.00000000E-01;
    _TMP10 = fract(_x0044);
    _second = _TMP2.xyz + _TMP10*(_TMP8.xyz - _TMP2.xyz);
    _x0048 = gl_TexCoord[2].xy.x*_IN1._texture_size.x + 5.00000000E-01;
    _TMP11 = fract(_x0048);
    _mid_horiz = _TMP1.xyz + _TMP11*(_TMP7.xyz - _TMP1.xyz);
    _x0052 = gl_TexCoord[2].xy.y*_IN1._texture_size.y + 5.00000000E-01;
    _TMP12 = fract(_x0052);
    _mid_vert = _TMP3.xyz + _TMP12*(_TMP5.xyz - _TMP3.xyz);
    _x0056 = gl_TexCoord[2].xy.y*_IN1._texture_size.y + 5.00000000E-01;
    _TMP13 = fract(_x0056);
    _res = _first + _TMP13*(_second - _first);
    _TMP14 = _mid_horiz + 5.00000000E-01*(_mid_vert - _mid_horiz);
    _a0062 = _res - _TMP14;
    _TMP15 = abs(_a0062);
    _TMP20 = 2.80000001E-01*(_res + _mid_horiz + _mid_vert) + 4.69999981E+00*_TMP15;
    _x0064 = vec4(_TMP20.x, _TMP20.y, _TMP20.z, 1.00000000E+00);
    _TMP16 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0064);
    _TMP65 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP16);
    gl_FragColor = _TMP65;
    return;
} // main end
