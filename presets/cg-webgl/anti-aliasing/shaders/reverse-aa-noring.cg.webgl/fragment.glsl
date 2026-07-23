// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/anti-aliasing/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: anti-aliasing/shaders/reverse-aa-noring.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic REVERSEAA_SHARPNESS
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float REVERSEAA_SHARPNESS :  : _REVERSEAA_SHARPNESS : -1 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VOUT.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VOUT.t5 : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float4 VOUT.t6 : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
//var float4 VOUT.t7 : $vin.TEXCOORD7 : TEXCOORD7 : 0 : 1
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
    vec4 _t12;
    vec4 _t22;
    vec4 _t31;
    vec4 _t41;
    vec4 _t51;
    vec4 _t61;
    vec4 _t71;
};

vec4 _ret_0;
vec3 _TMP21;
vec3 _TMP15;
vec3 _TMP14;
vec3 _TMP13;
vec3 _TMP12;
vec3 _TMP11;
vec3 _TMP10;
vec3 _TMP20;
vec3 _TMP19;
vec3 _TMP18;
vec3 _TMP17;
vec4 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec2 _TMP0;
uniform input _IN1;
vec2 _fp0032;
vec3 _res0032;
vec3 _a0032;
vec3 _b0032;
vec2 _x0034;
vec3 _TMP280054[4];
vec3 _m0054;
vec3 _t0054;
vec3 _TMP63;
vec3 _a0064;
vec3 _TMP280070[4];
vec3 _m0070;
vec3 _t0070;
vec3 _TMP79;
vec3 _a0080;
vec3 _TMP101;
uniform sampler2D _decal;
uniform float _REVERSEAA_SHARPNESS;

 // main procedure, the original name was main_fragment
void main()
{


    _x0034 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _TMP0 = fract(_x0034);
    _fp0032 = 2.00000000E+00*_TMP0 - 1.00000000E+00;
    _TMP1 = texture2D(_decal, gl_TexCoord[1].yw);
    _TMP2 = texture2D(_decal, gl_TexCoord[2].yw);
    _TMP3 = texture2D(_decal, gl_TexCoord[3].xw);
    _TMP4 = texture2D(_decal, gl_TexCoord[3].yw);
    _TMP5 = texture2D(_decal, gl_TexCoord[3].zw);
    _TMP6 = texture2D(_decal, gl_TexCoord[4].yw);
    _TMP7 = texture2D(_decal, gl_TexCoord[5].yw);
    _TMP8 = texture2D(_decal, gl_TexCoord[6].xz);
    _TMP9 = texture2D(_decal, gl_TexCoord[7].xz);
    _TMP280054[0] = _TMP2.xyz - _TMP1.xyz;
    _TMP280054[1] = _TMP4.xyz - _TMP2.xyz;
    _TMP280054[2] = _TMP6.xyz - _TMP4.xyz;
    _TMP280054[3] = _TMP7.xyz - _TMP6.xyz;
    _m0054 = vec3(_TMP4.x < 5.00000000E-01 ? _TMP4.x : (1.00000000E+00 - _TMP4.xyz).x, _TMP4.y < 5.00000000E-01 ? _TMP4.y : (1.00000000E+00 - _TMP4.xyz).y, _TMP4.z < 5.00000000E-01 ? _TMP4.z : (1.00000000E+00 - _TMP4.xyz).z);
    _TMP17 = abs(_TMP280054[1]);
    _TMP18 = abs(_TMP280054[2]);
    _TMP19 = min(_TMP17, _TMP18);
    _TMP20 = min(_m0054, _TMP19);
    _m0054 = _REVERSEAA_SHARPNESS*_TMP20;
    _t0054 = (7.00000000E+00*(_TMP280054[1] + _TMP280054[2]) - 3.00000000E+00*(_TMP280054[0] + _TMP280054[3]))/1.60000000E+01;
    _a0064 = -_m0054;
    _TMP21 = min(_m0054, _t0054);
    _TMP63 = max(_a0064, _TMP21);
    _TMP280070[0] = _TMP3.xyz - _TMP8.xyz;
    _TMP280070[1] = _TMP4.xyz - _TMP3.xyz;
    _TMP280070[2] = _TMP5.xyz - _TMP4.xyz;
    _TMP280070[3] = _TMP9.xyz - _TMP5.xyz;
    _m0070 = vec3(_TMP4.x < 5.00000000E-01 ? _TMP4.x : (1.00000000E+00 - _TMP4.xyz).x, _TMP4.y < 5.00000000E-01 ? _TMP4.y : (1.00000000E+00 - _TMP4.xyz).y, _TMP4.z < 5.00000000E-01 ? _TMP4.z : (1.00000000E+00 - _TMP4.xyz).z);
    _TMP17 = abs(_TMP280070[1]);
    _TMP18 = abs(_TMP280070[2]);
    _TMP19 = min(_TMP17, _TMP18);
    _TMP20 = min(_m0070, _TMP19);
    _m0070 = _REVERSEAA_SHARPNESS*_TMP20;
    _t0070 = (7.00000000E+00*(_TMP280070[1] + _TMP280070[2]) - 3.00000000E+00*(_TMP280070[0] + _TMP280070[3]))/1.60000000E+01;
    _a0080 = -_m0070;
    _TMP21 = min(_m0070, _t0070);
    _TMP79 = max(_a0080, _TMP21);
    _res0032 = _TMP4.xyz + _fp0032.y*_TMP63 + _fp0032.x*_TMP79;
    _TMP10 = min(_TMP2.xyz, _TMP3.xyz);
    _TMP11 = min(_TMP10, _TMP4.xyz);
    _TMP12 = min(_TMP11, _TMP5.xyz);
    _a0032 = min(_TMP12, _TMP6.xyz);
    _TMP13 = max(_TMP2.xyz, _TMP3.xyz);
    _TMP14 = max(_TMP13, _TMP4.xyz);
    _TMP15 = max(_TMP14, _TMP5.xyz);
    _b0032 = max(_TMP15, _TMP6.xyz);
    _TMP21 = min(_b0032, _res0032);
    _TMP101 = max(_a0032, _TMP21);
    _ret_0 = vec4(_TMP101.x, _TMP101.y, _TMP101.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
