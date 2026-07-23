// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/anti-aliasing/shaders/aa-shader-4.o-level2 -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: anti-aliasing/shaders/aa-shader-4.o-level2/aa-shader-4.o-level2-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic AAOFFSET
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float AAOFFSET :  : _AAOFFSET : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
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
    vec4 _Color;
    vec2 _texCoord;
};

vec4 _ret_0;
float _TMP38;
vec3 _TMP37;
float _TMP36;
vec3 _TMP35;
float _TMP34;
vec3 _TMP33;
float _TMP32;
vec3 _TMP31;
float _TMP30;
vec3 _TMP29;
float _TMP28;
vec3 _TMP27;
float _TMP26;
vec3 _TMP25;
float _TMP24;
vec3 _TMP23;
float _TMP22;
vec3 _TMP21;
float _TMP20;
vec3 _TMP19;
float _TMP18;
vec3 _TMP17;
float _TMP16;
vec3 _TMP15;
float _TMP14;
vec3 _TMP13;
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
uniform input _IN1;
float _dx0046;
float _dy0046;
vec4 _yx0046;
vec4 _xh0046;
vec4 _yv0046;
float _m10046;
float _m20046;
float _h10046;
float _h20046;
float _h30046;
float _h40046;
float _v10046;
float _v20046;
float _v30046;
float _v40046;
vec3 _t10046;
vec3 _t20046;
vec3 _t30046;
float _k10046;
float _k20046;
float _k30046;
vec3 _TMP440046;
vec2 _c0050;
vec2 _c0052;
vec2 _c0054;
vec2 _c0056;
vec2 _c0058;
vec2 _c0060;
vec2 _c0062;
vec2 _c0064;
vec2 _c0066;
vec2 _c0068;
vec2 _c0070;
vec2 _c0072;
vec3 _a0074;
vec3 _a0078;
vec3 _a0082;
vec3 _a0086;
vec3 _a0090;
vec3 _a0094;
vec3 _a0098;
vec3 _a0102;
vec3 _a0106;
vec3 _a0110;
vec3 _a0114;
vec3 _a0118;
vec3 _a0122;
uniform float _AAOFFSET;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _dx0046 = _AAOFFSET/_IN1._texture_size1.x;
    _dy0046 = _AAOFFSET/_IN1._texture_size1.y;
    _yx0046 = vec4(_dx0046, _dy0046, -_dx0046, -_dy0046);
    _xh0046 = _yx0046*vec4( 4.00000000E+00, 1.50000000E+00, 4.00000000E+00, 1.50000000E+00);
    _yv0046 = _yx0046*vec4( 1.50000000E+00, 4.00000000E+00, 1.50000000E+00, 4.00000000E+00);
    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _c0050 = gl_TexCoord[0].xy + _yx0046.zw;
    _TMP1 = texture2D(_decal, _c0050);
    _c0052 = gl_TexCoord[0].xy + _yx0046.xw;
    _TMP2 = texture2D(_decal, _c0052);
    _c0054 = gl_TexCoord[0].xy + _yx0046.xy;
    _TMP3 = texture2D(_decal, _c0054);
    _c0056 = gl_TexCoord[0].xy + _yx0046.zy;
    _TMP4 = texture2D(_decal, _c0056);
    _c0058 = gl_TexCoord[0].xy + _xh0046.zw;
    _TMP5 = texture2D(_decal, _c0058);
    _c0060 = gl_TexCoord[0].xy + _xh0046.xw;
    _TMP6 = texture2D(_decal, _c0060);
    _c0062 = gl_TexCoord[0].xy + _xh0046.xy;
    _TMP7 = texture2D(_decal, _c0062);
    _c0064 = gl_TexCoord[0].xy + _xh0046.zy;
    _TMP8 = texture2D(_decal, _c0064);
    _c0066 = gl_TexCoord[0].xy + _yv0046.zw;
    _TMP9 = texture2D(_decal, _c0066);
    _c0068 = gl_TexCoord[0].xy + _yv0046.xw;
    _TMP10 = texture2D(_decal, _c0068);
    _c0070 = gl_TexCoord[0].xy + _yv0046.xy;
    _TMP11 = texture2D(_decal, _c0070);
    _c0072 = gl_TexCoord[0].xy + _yv0046.zy;
    _TMP12 = texture2D(_decal, _c0072);
    _a0074 = _TMP1.xyz - _TMP3.xyz;
    _TMP13 = abs(_a0074);
    _TMP14 = dot(_TMP13, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10046 = 1.00000000E+00/(_TMP14 + 9.99999975E-06);
    _a0078 = _TMP4.xyz - _TMP2.xyz;
    _TMP15 = abs(_a0078);
    _TMP16 = dot(_TMP15, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20046 = 1.00000000E+00/(_TMP16 + 9.99999975E-06);
    _a0082 = _TMP1.xyz - _TMP7.xyz;
    _TMP17 = abs(_a0082);
    _TMP18 = dot(_TMP17, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _h10046 = 1.00000000E+00/(_TMP18 + 9.99999975E-06);
    _a0086 = _TMP4.xyz - _TMP6.xyz;
    _TMP19 = abs(_a0086);
    _TMP20 = dot(_TMP19, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _h20046 = 1.00000000E+00/(_TMP20 + 9.99999975E-06);
    _a0090 = _TMP5.xyz - _TMP3.xyz;
    _TMP21 = abs(_a0090);
    _TMP22 = dot(_TMP21, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _h30046 = 1.00000000E+00/(_TMP22 + 9.99999975E-06);
    _a0094 = _TMP8.xyz - _TMP2.xyz;
    _TMP23 = abs(_a0094);
    _TMP24 = dot(_TMP23, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _h40046 = 1.00000000E+00/(_TMP24 + 9.99999975E-06);
    _a0098 = _TMP1.xyz - _TMP11.xyz;
    _TMP25 = abs(_a0098);
    _TMP26 = dot(_TMP25, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _v10046 = 1.00000000E+00/(_TMP26 + 9.99999975E-06);
    _a0102 = _TMP4.xyz - _TMP10.xyz;
    _TMP27 = abs(_a0102);
    _TMP28 = dot(_TMP27, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _v20046 = 1.00000000E+00/(_TMP28 + 9.99999975E-06);
    _a0106 = _TMP9.xyz - _TMP3.xyz;
    _TMP29 = abs(_a0106);
    _TMP30 = dot(_TMP29, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _v30046 = 1.00000000E+00/(_TMP30 + 9.99999975E-06);
    _a0110 = _TMP12.xyz - _TMP2.xyz;
    _TMP31 = abs(_a0110);
    _TMP32 = dot(_TMP31, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _v40046 = 1.00000000E+00/(_TMP32 + 9.99999975E-06);
    _t10046 = (5.00000000E-01*(_m10046*(_TMP1.xyz + _TMP3.xyz) + _m20046*(_TMP4.xyz + _TMP2.xyz)))/(_m10046 + _m20046);
    _t20046 = (5.00000000E-01*(_h10046*(_TMP1.xyz + _TMP7.xyz) + _h20046*(_TMP4.xyz + _TMP6.xyz) + _h30046*(_TMP5.xyz + _TMP3.xyz) + _h40046*(_TMP8.xyz + _TMP2.xyz)))/(_h10046 + _h20046 + _h30046 + _h40046);
    _t30046 = (5.00000000E-01*(_v10046*(_TMP1.xyz + _TMP11.xyz) + _v20046*(_TMP4.xyz + _TMP10.xyz) + _v30046*(_TMP9.xyz + _TMP3.xyz) + _v40046*(_TMP12.xyz + _TMP2.xyz)))/(_v10046 + _v20046 + _v30046 + _v40046);
    _a0114 = _t10046 - _TMP0.xyz;
    _TMP33 = abs(_a0114);
    _TMP34 = dot(_TMP33, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _k10046 = 1.00000000E+00/(_TMP34 + 9.99999975E-06);
    _a0118 = _t20046 - _TMP0.xyz;
    _TMP35 = abs(_a0118);
    _TMP36 = dot(_TMP35, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _k20046 = 1.00000000E+00/(_TMP36 + 9.99999975E-06);
    _a0122 = _t30046 - _TMP0.xyz;
    _TMP37 = abs(_a0122);
    _TMP38 = dot(_TMP37, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _k30046 = 1.00000000E+00/(_TMP38 + 9.99999975E-06);
    _TMP440046 = (_k10046*_t10046 + _k20046*_t20046 + _k30046*_t30046)/(_k10046 + _k20046 + _k30046);
    _ret_0 = vec4(_TMP440046.x, _TMP440046.y, _TMP440046.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
