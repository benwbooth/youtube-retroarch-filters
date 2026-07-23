// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalefx/shaders/old -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalefx/shaders/old/scalefx-pass0.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 VAR.texCoord : $vin.TEXCOORD0 :  : 0 : 0
//var float4 VAR.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VAR.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VAR.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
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
uniform sampler2D _decal1;
float _r0026;
vec3 _d0026;
vec3 _c0026;
vec3 _a0028;
float _r0034;
vec3 _d0034;
vec3 _c0034;
vec3 _a0036;
float _r0042;
vec3 _d0042;
vec3 _c0042;
vec3 _a0044;
float _r0050;
vec3 _d0050;
vec3 _c0050;
vec3 _a0052;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal1, gl_TexCoord[1].xw);
    _TMP1 = texture2D(_decal1, gl_TexCoord[1].yw);
    _TMP2 = texture2D(_decal1, gl_TexCoord[1].zw);
    _TMP3 = texture2D(_decal1, gl_TexCoord[2].yw);
    _TMP4 = texture2D(_decal1, gl_TexCoord[2].zw);
    _r0026 = 5.00000000E-01*(_TMP3.x + _TMP0.x);
    _d0026 = _TMP3.xyz - _TMP0.xyz;
    _c0026 = vec3(2.00000000E+00 + _r0026, 4.00000000E+00, 3.00000000E+00 - _r0026);
    _a0028 = _c0026*_d0026;
    _TMP9 = dot(_a0028, _d0026);
    _TMP11 = inversesqrt(_TMP9);
    _TMP10 = 1.00000000E+00/_TMP11;
    _TMP5 = 1.00000000E+00 - _TMP10/3.00000000E+00;
    _r0034 = 5.00000000E-01*(_TMP3.x + _TMP1.x);
    _d0034 = _TMP3.xyz - _TMP1.xyz;
    _c0034 = vec3(2.00000000E+00 + _r0034, 4.00000000E+00, 3.00000000E+00 - _r0034);
    _a0036 = _c0034*_d0034;
    _TMP9 = dot(_a0036, _d0034);
    _TMP11 = inversesqrt(_TMP9);
    _TMP10 = 1.00000000E+00/_TMP11;
    _TMP6 = 1.00000000E+00 - _TMP10/3.00000000E+00;
    _r0042 = 5.00000000E-01*(_TMP3.x + _TMP2.x);
    _d0042 = _TMP3.xyz - _TMP2.xyz;
    _c0042 = vec3(2.00000000E+00 + _r0042, 4.00000000E+00, 3.00000000E+00 - _r0042);
    _a0044 = _c0042*_d0042;
    _TMP9 = dot(_a0044, _d0042);
    _TMP11 = inversesqrt(_TMP9);
    _TMP10 = 1.00000000E+00/_TMP11;
    _TMP7 = 1.00000000E+00 - _TMP10/3.00000000E+00;
    _r0050 = 5.00000000E-01*(_TMP3.x + _TMP4.x);
    _d0050 = _TMP3.xyz - _TMP4.xyz;
    _c0050 = vec3(2.00000000E+00 + _r0050, 4.00000000E+00, 3.00000000E+00 - _r0050);
    _a0052 = _c0050*_d0050;
    _TMP9 = dot(_a0052, _d0050);
    _TMP11 = inversesqrt(_TMP9);
    _TMP10 = 1.00000000E+00/_TMP11;
    _TMP8 = 1.00000000E+00 - _TMP10/3.00000000E+00;
    _ret_0 = vec4(_TMP5, _TMP6, _TMP7, _TMP8);
    gl_FragColor = _ret_0;
    return;
} // main end
