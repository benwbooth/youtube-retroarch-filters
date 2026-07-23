// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalefx/shaders/old -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalefx/shaders/old/scalefx-hybrid-pass0.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.PASSPREV2
//var float2 PASSPREV2.texture_size : $vin. :  : 1 : 0
//var float2 PASSPREV2.tex_coord : $vin. :  : 1 : 0
//var sampler2D PASSPREV2.texture :  : _PASSPREV2 : 1 : 1
//var float2 VAR.texCoord : $vin.TEXCOORD0 :  : 0 : 0
//var float4 VAR.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VAR.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VAR.Color : $vin.COLOR :  : 0 : 0
//var float2 PASSPREV2.texture_size : $vin. :  : 1 : 0
//var float2 PASSPREV2.tex_coord : $vin. :  : 1 : 0
//var sampler2D PASSPREV2.texture :  : _PASSPREV2 : 1 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct prev {
    vec2 _texture_size;
    vec2 _tex_coord;
    sampler2D _texture;
};

struct out_vertex {
    vec2 _texCoord;
    vec4 _t1;
    vec4 _t2;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP8;
float _TMP7;
float _TMP6;
float _TMP5;
float _TMP10;
float _TMP9;
float _TMP11;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform prev _PASSPREV21;
float _r0025;
vec3 _d0025;
vec3 _c0025;
vec3 _a0027;
float _r0033;
vec3 _d0033;
vec3 _c0033;
vec3 _a0035;
float _r0041;
vec3 _d0041;
vec3 _c0041;
vec3 _a0043;
float _r0049;
vec3 _d0049;
vec3 _c0049;
vec3 _a0051;
uniform sampler2D _PASSPREV2;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_PASSPREV2, gl_TexCoord[1].xw);
    _TMP1 = texture2D(_PASSPREV2, gl_TexCoord[1].yw);
    _TMP2 = texture2D(_PASSPREV2, gl_TexCoord[1].zw);
    _TMP3 = texture2D(_PASSPREV2, gl_TexCoord[2].yw);
    _TMP4 = texture2D(_PASSPREV2, gl_TexCoord[2].zw);
    _r0025 = 5.00000000E-01*(_TMP3.x + _TMP0.x);
    _d0025 = _TMP3.xyz - _TMP0.xyz;
    _c0025 = vec3(2.00000000E+00 + _r0025, 4.00000000E+00, 3.00000000E+00 - _r0025);
    _a0027 = _c0025*_d0025;
    _TMP9 = dot(_a0027, _d0025);
    _TMP11 = inversesqrt(_TMP9);
    _TMP10 = 1.00000000E+00/_TMP11;
    _TMP5 = 1.00000000E+00 - _TMP10/3.00000000E+00;
    _r0033 = 5.00000000E-01*(_TMP3.x + _TMP1.x);
    _d0033 = _TMP3.xyz - _TMP1.xyz;
    _c0033 = vec3(2.00000000E+00 + _r0033, 4.00000000E+00, 3.00000000E+00 - _r0033);
    _a0035 = _c0033*_d0033;
    _TMP9 = dot(_a0035, _d0033);
    _TMP11 = inversesqrt(_TMP9);
    _TMP10 = 1.00000000E+00/_TMP11;
    _TMP6 = 1.00000000E+00 - _TMP10/3.00000000E+00;
    _r0041 = 5.00000000E-01*(_TMP3.x + _TMP2.x);
    _d0041 = _TMP3.xyz - _TMP2.xyz;
    _c0041 = vec3(2.00000000E+00 + _r0041, 4.00000000E+00, 3.00000000E+00 - _r0041);
    _a0043 = _c0041*_d0041;
    _TMP9 = dot(_a0043, _d0041);
    _TMP11 = inversesqrt(_TMP9);
    _TMP10 = 1.00000000E+00/_TMP11;
    _TMP7 = 1.00000000E+00 - _TMP10/3.00000000E+00;
    _r0049 = 5.00000000E-01*(_TMP3.x + _TMP4.x);
    _d0049 = _TMP3.xyz - _TMP4.xyz;
    _c0049 = vec3(2.00000000E+00 + _r0049, 4.00000000E+00, 3.00000000E+00 - _r0049);
    _a0051 = _c0049*_d0049;
    _TMP9 = dot(_a0051, _d0049);
    _TMP11 = inversesqrt(_TMP9);
    _TMP10 = 1.00000000E+00/_TMP11;
    _TMP8 = 1.00000000E+00 - _TMP10/3.00000000E+00;
    _ret_0 = vec4(_TMP5, _TMP6, _TMP7, _TMP8);
    gl_FragColor = _ret_0;
    return;
} // main end
