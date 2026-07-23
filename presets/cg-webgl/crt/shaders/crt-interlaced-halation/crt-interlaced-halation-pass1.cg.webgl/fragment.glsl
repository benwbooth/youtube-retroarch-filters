// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-interlaced-halation -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-interlaced-halation/crt-interlaced-halation-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float4 VAR.color : $vin.COLOR :  : 0 : 0
//var float2 VAR.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VAR.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VAR.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VAR.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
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

struct out_vertex {
    vec4 _color;
    vec2 _texCoord;
    vec4 _t1;
    vec4 _t2;
    vec4 _t3;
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
uniform sampler2D _decal1;
float _TMP25;
float _TMP29;
float _TMP33;
float _TMP37;
vec4 _a0150;

 // main procedure, the original name was main_fragment
void main()
{

    float _norm;
    vec4 _sum;

    _TMP25 = pow(2.71828198E+00, -2.50000000E-01);
    _TMP29 = pow(2.71828198E+00, -1.00000000E+00);
    _TMP33 = pow(2.71828198E+00, -2.25000000E+00);
    _TMP37 = pow(2.71828198E+00, -4.00000000E+00);
    _norm = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP25 + _TMP29 + _TMP33 + _TMP37));
    _TMP0 = texture2D(_decal1, gl_TexCoord[1].xw);
    _TMP18 = pow(_TMP0.x, 2.20000005E+00);
    _TMP19 = pow(_TMP0.y, 2.20000005E+00);
    _TMP20 = pow(_TMP0.z, 2.20000005E+00);
    _TMP21 = pow(_TMP0.w, 2.20000005E+00);
    _TMP1 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _TMP1*vec4(_TMP37, _TMP37, _TMP37, _TMP37);
    _TMP2 = texture2D(_decal1, gl_TexCoord[1].yw);
    _TMP18 = pow(_TMP2.x, 2.20000005E+00);
    _TMP19 = pow(_TMP2.y, 2.20000005E+00);
    _TMP20 = pow(_TMP2.z, 2.20000005E+00);
    _TMP21 = pow(_TMP2.w, 2.20000005E+00);
    _TMP3 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _sum + _TMP3*vec4(_TMP33, _TMP33, _TMP33, _TMP33);
    _TMP4 = texture2D(_decal1, gl_TexCoord[1].zw);
    _TMP18 = pow(_TMP4.x, 2.20000005E+00);
    _TMP19 = pow(_TMP4.y, 2.20000005E+00);
    _TMP20 = pow(_TMP4.z, 2.20000005E+00);
    _TMP21 = pow(_TMP4.w, 2.20000005E+00);
    _TMP5 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _sum + _TMP5*vec4(_TMP29, _TMP29, _TMP29, _TMP29);
    _TMP6 = texture2D(_decal1, gl_TexCoord[2].xw);
    _TMP18 = pow(_TMP6.x, 2.20000005E+00);
    _TMP19 = pow(_TMP6.y, 2.20000005E+00);
    _TMP20 = pow(_TMP6.z, 2.20000005E+00);
    _TMP21 = pow(_TMP6.w, 2.20000005E+00);
    _TMP7 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _sum + _TMP7*vec4(_TMP25, _TMP25, _TMP25, _TMP25);
    _TMP8 = texture2D(_decal1, gl_TexCoord[0].xy);
    _TMP18 = pow(_TMP8.x, 2.20000005E+00);
    _TMP19 = pow(_TMP8.y, 2.20000005E+00);
    _TMP20 = pow(_TMP8.z, 2.20000005E+00);
    _TMP21 = pow(_TMP8.w, 2.20000005E+00);
    _TMP9 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _sum + _TMP9;
    _TMP10 = texture2D(_decal1, gl_TexCoord[2].zw);
    _TMP18 = pow(_TMP10.x, 2.20000005E+00);
    _TMP19 = pow(_TMP10.y, 2.20000005E+00);
    _TMP20 = pow(_TMP10.z, 2.20000005E+00);
    _TMP21 = pow(_TMP10.w, 2.20000005E+00);
    _TMP11 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _sum + _TMP11*vec4(_TMP25, _TMP25, _TMP25, _TMP25);
    _TMP12 = texture2D(_decal1, gl_TexCoord[3].xw);
    _TMP18 = pow(_TMP12.x, 2.20000005E+00);
    _TMP19 = pow(_TMP12.y, 2.20000005E+00);
    _TMP20 = pow(_TMP12.z, 2.20000005E+00);
    _TMP21 = pow(_TMP12.w, 2.20000005E+00);
    _TMP13 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _sum + _TMP13*vec4(_TMP29, _TMP29, _TMP29, _TMP29);
    _TMP14 = texture2D(_decal1, gl_TexCoord[3].yw);
    _TMP18 = pow(_TMP14.x, 2.20000005E+00);
    _TMP19 = pow(_TMP14.y, 2.20000005E+00);
    _TMP20 = pow(_TMP14.z, 2.20000005E+00);
    _TMP21 = pow(_TMP14.w, 2.20000005E+00);
    _TMP15 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _sum + _TMP15*vec4(_TMP33, _TMP33, _TMP33, _TMP33);
    _TMP16 = texture2D(_decal1, gl_TexCoord[3].zw);
    _TMP18 = pow(_TMP16.x, 2.20000005E+00);
    _TMP19 = pow(_TMP16.y, 2.20000005E+00);
    _TMP20 = pow(_TMP16.z, 2.20000005E+00);
    _TMP21 = pow(_TMP16.w, 2.20000005E+00);
    _TMP17 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    _sum = _sum + _TMP17*vec4(_TMP37, _TMP37, _TMP37, _TMP37);
    _a0150 = _sum*vec4(_norm, _norm, _norm, _norm);
    _TMP18 = pow(_a0150.x, 4.54545438E-01);
    _TMP19 = pow(_a0150.y, 4.54545438E-01);
    _TMP20 = pow(_a0150.z, 4.54545438E-01);
    _TMP21 = pow(_a0150.w, 4.54545438E-01);
    _ret_0 = vec4(_TMP18, _TMP19, _TMP20, _TMP21);
    gl_FragColor = _ret_0;
    return;
} // main end
