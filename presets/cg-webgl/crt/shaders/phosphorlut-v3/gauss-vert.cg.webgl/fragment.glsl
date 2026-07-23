// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/phosphorlut-v3 -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/phosphorlut-v3/gauss-vert.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.IN
//semantic WIDV
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float WIDV :  : _WIDV : -1 : 1
//var float2 texCoord : $vin.TEXCOORD : TEX0 : 0 : 1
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
float _TMP21;
float _TMP20;
float _TMP19;
float _TMP18;
vec4 _TMP17;
vec4 _TMP16;
vec4 _TMP15;
vec4 _TMP14;
vec4 _TMP13;
vec4 _TMP12;
vec4 _TMP11;
vec4 _TMP10;
vec4 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform sampler2D _s01;
uniform input _IN1;
float _TMP25;
float _x0026;
float _TMP29;
float _x0030;
float _TMP33;
float _x0034;
float _TMP37;
float _x0038;
vec2 _c0042;
vec2 _c0054;
vec2 _c0066;
vec2 _c0078;
vec2 _c0102;
vec2 _c0114;
vec2 _c0126;
vec2 _c0138;
vec4 _a0150;
uniform float _WIDV;

 // main procedure, the original name was main_fragment
void main()
{

    float _oney;
    float _wid;
    vec4 _sum;

    _oney = 1.00000000E+00/_IN1._texture_size.y;
    _wid = 3.00000012E-01*_WIDV;
    _x0026 = (-1.00000000E+00/_wid)/_wid;
    _TMP25 = pow(2.71828198E+00, _x0026);
    _x0030 = (-4.00000000E+00/_wid)/_wid;
    _TMP29 = pow(2.71828198E+00, _x0030);
    _x0034 = (-9.00000000E+00/_wid)/_wid;
    _TMP33 = pow(2.71828198E+00, _x0034);
    _x0038 = (-1.60000000E+01/_wid)/_wid;
    _TMP37 = pow(2.71828198E+00, _x0038);
    _c0042 = gl_TexCoord[0].xy + vec2(0.00000000E+00, -4.00000000E+00*_oney);
    _TMP0 = texture2D(_s01, _c0042);
    _TMP18 = pow(_TMP0.x, 2.20000005E+00);
    _TMP19 = pow(_TMP0.y, 2.20000005E+00);
    _TMP20 = pow(_TMP0.z, 2.20000005E+00);
    _TMP21 = pow(_TMP0.w, 2.20000005E+00);
    _TMP1 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _TMP1*vec4(_TMP37, _TMP37, _TMP37, _TMP37);
    _c0054 = gl_TexCoord[0].xy + vec2(0.00000000E+00, -3.00000000E+00*_oney);
    _TMP2 = texture2D(_s01, _c0054);
    _TMP18 = pow(_TMP2.x, 2.20000005E+00);
    _TMP19 = pow(_TMP2.y, 2.20000005E+00);
    _TMP20 = pow(_TMP2.z, 2.20000005E+00);
    _TMP21 = pow(_TMP2.w, 2.20000005E+00);
    _TMP3 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _sum + _TMP3*vec4(_TMP33, _TMP33, _TMP33, _TMP33);
    _c0066 = gl_TexCoord[0].xy + vec2(0.00000000E+00, -2.00000000E+00*_oney);
    _TMP4 = texture2D(_s01, _c0066);
    _TMP18 = pow(_TMP4.x, 2.20000005E+00);
    _TMP19 = pow(_TMP4.y, 2.20000005E+00);
    _TMP20 = pow(_TMP4.z, 2.20000005E+00);
    _TMP21 = pow(_TMP4.w, 2.20000005E+00);
    _TMP5 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _sum + _TMP5*vec4(_TMP29, _TMP29, _TMP29, _TMP29);
    _c0078 = gl_TexCoord[0].xy + vec2(0.00000000E+00, -_oney);
    _TMP6 = texture2D(_s01, _c0078);
    _TMP18 = pow(_TMP6.x, 2.20000005E+00);
    _TMP19 = pow(_TMP6.y, 2.20000005E+00);
    _TMP20 = pow(_TMP6.z, 2.20000005E+00);
    _TMP21 = pow(_TMP6.w, 2.20000005E+00);
    _TMP7 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _sum + _TMP7*vec4(_TMP25, _TMP25, _TMP25, _TMP25);
    _TMP8 = texture2D(_s01, gl_TexCoord[0].xy);
    _TMP18 = pow(_TMP8.x, 2.20000005E+00);
    _TMP19 = pow(_TMP8.y, 2.20000005E+00);
    _TMP20 = pow(_TMP8.z, 2.20000005E+00);
    _TMP21 = pow(_TMP8.w, 2.20000005E+00);
    _TMP9 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _sum + _TMP9;
    _c0102 = gl_TexCoord[0].xy + vec2(0.00000000E+00, _oney);
    _TMP10 = texture2D(_s01, _c0102);
    _TMP18 = pow(_TMP10.x, 2.20000005E+00);
    _TMP19 = pow(_TMP10.y, 2.20000005E+00);
    _TMP20 = pow(_TMP10.z, 2.20000005E+00);
    _TMP21 = pow(_TMP10.w, 2.20000005E+00);
    _TMP11 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _sum + _TMP11*vec4(_TMP25, _TMP25, _TMP25, _TMP25);
    _c0114 = gl_TexCoord[0].xy + vec2(0.00000000E+00, 2.00000000E+00*_oney);
    _TMP12 = texture2D(_s01, _c0114);
    _TMP18 = pow(_TMP12.x, 2.20000005E+00);
    _TMP19 = pow(_TMP12.y, 2.20000005E+00);
    _TMP20 = pow(_TMP12.z, 2.20000005E+00);
    _TMP21 = pow(_TMP12.w, 2.20000005E+00);
    _TMP13 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _sum + _TMP13*vec4(_TMP29, _TMP29, _TMP29, _TMP29);
    _c0126 = gl_TexCoord[0].xy + vec2(0.00000000E+00, 3.00000000E+00*_oney);
    _TMP14 = texture2D(_s01, _c0126);
    _TMP18 = pow(_TMP14.x, 2.20000005E+00);
    _TMP19 = pow(_TMP14.y, 2.20000005E+00);
    _TMP20 = pow(_TMP14.z, 2.20000005E+00);
    _TMP21 = pow(_TMP14.w, 2.20000005E+00);
    _TMP15 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _sum + _TMP15*vec4(_TMP33, _TMP33, _TMP33, _TMP33);
    _c0138 = gl_TexCoord[0].xy + vec2(0.00000000E+00, 4.00000000E+00*_oney);
    _TMP16 = texture2D(_s01, _c0138);
    _TMP18 = pow(_TMP16.x, 2.20000005E+00);
    _TMP19 = pow(_TMP16.y, 2.20000005E+00);
    _TMP20 = pow(_TMP16.z, 2.20000005E+00);
    _TMP21 = pow(_TMP16.w, 2.20000005E+00);
    _TMP17 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _sum + _TMP17*vec4(_TMP37, _TMP37, _TMP37, _TMP37);
    _a0150 = _sum*vec4( 8.99999976E-01, 8.99999976E-01, 8.99999976E-01, 8.99999976E-01);
    _TMP18 = pow(_a0150.x, 4.54545438E-01);
    _TMP19 = pow(_a0150.y, 4.54545438E-01);
    _TMP20 = pow(_a0150.z, 4.54545438E-01);
    _TMP21 = pow(_a0150.w, 4.54545438E-01);
    _ret_0 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    gl_FragColor = _ret_0;
    return;
} // main end
