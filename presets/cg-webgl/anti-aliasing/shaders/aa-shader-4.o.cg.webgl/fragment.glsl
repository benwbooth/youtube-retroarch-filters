// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/anti-aliasing/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: anti-aliasing/shaders/aa-shader-4.o.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic INTERNAL_RES
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float INTERNAL_RES :  : _INTERNAL_RES : -1 : 1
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
    vec2 _texCoord1;
};

vec4 _ret_0;
float _TMP16;
vec3 _TMP15;
float _TMP14;
vec3 _TMP13;
float _TMP12;
vec3 _TMP11;
float _TMP10;
vec3 _TMP9;
float _TMP8;
vec3 _TMP7;
float _TMP6;
vec3 _TMP5;
float _TMP4;
vec3 _TMP3;
float _TMP2;
vec3 _TMP1;
float _TMP24;
vec3 _TMP23;
float _TMP22;
vec3 _TMP21;
vec4 _TMP20;
vec4 _TMP19;
vec4 _TMP18;
vec4 _TMP17;
vec2 _TMP0;
uniform input _IN1;
vec2 _size0034;
vec2 _inv_size0034;
vec4 _yx0034;
vec2 _TMP320034;
vec2 _OGL2Pos0034;
vec2 _fp0034;
vec2 _dx0034;
vec2 _dy0034;
vec2 _g10034;
vec2 _g20034;
vec2 _pC40034;
vec3 _C00034;
vec3 _C10034;
vec3 _C20034;
vec3 _C30034;
vec3 _C40034;
vec3 _C50034;
vec3 _C60034;
vec3 _C70034;
vec3 _C80034;
float _m10034;
float _m20034;
vec3 _ul0034;
vec3 _ur0034;
vec3 _dl0034;
vec3 _dr0034;
vec3 _c110034;
vec2 _texcoord0040;
float _m10040;
float _m20040;
vec2 _c0042;
vec2 _c0044;
vec2 _c0046;
vec2 _c0048;
vec3 _a0050;
vec3 _a0054;
vec2 _texcoord0058;
float _m10058;
float _m20058;
vec2 _c0060;
vec2 _c0062;
vec2 _c0064;
vec2 _c0066;
vec3 _a0068;
vec3 _a0072;
vec2 _texcoord0076;
float _m10076;
float _m20076;
vec2 _c0078;
vec2 _c0080;
vec2 _c0082;
vec2 _c0084;
vec3 _a0086;
vec3 _a0090;
vec2 _texcoord0094;
float _m10094;
float _m20094;
vec2 _c0096;
vec2 _c0098;
vec2 _c0100;
vec2 _c0102;
vec3 _a0104;
vec3 _a0108;
float _m10112;
float _m20112;
vec2 _c0114;
vec2 _c0116;
vec2 _c0118;
vec2 _c0120;
vec3 _a0122;
vec3 _a0126;
vec2 _texcoord0130;
float _m10130;
float _m20130;
vec2 _c0132;
vec2 _c0134;
vec2 _c0136;
vec2 _c0138;
vec3 _a0140;
vec3 _a0144;
vec2 _texcoord0148;
float _m10148;
float _m20148;
vec2 _c0150;
vec2 _c0152;
vec2 _c0154;
vec2 _c0156;
vec3 _a0158;
vec3 _a0162;
vec2 _texcoord0166;
float _m10166;
float _m20166;
vec2 _c0168;
vec2 _c0170;
vec2 _c0172;
vec2 _c0174;
vec3 _a0176;
vec3 _a0180;
vec2 _texcoord0184;
float _m10184;
float _m20184;
vec2 _c0186;
vec2 _c0188;
vec2 _c0190;
vec2 _c0192;
vec3 _a0194;
vec3 _a0198;
vec3 _a0202;
vec3 _a0206;
vec3 _a0210;
vec3 _a0214;
vec3 _a0218;
vec3 _a0222;
vec3 _a0226;
vec3 _a0230;
uniform float _INTERNAL_RES;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _size0034 = (4.00000000E+00*_IN1._texture_size1)/_INTERNAL_RES;
    _inv_size0034 = 1.00000000E+00/_size0034;
    _TMP320034 = -_inv_size0034;
    _yx0034 = vec4(_inv_size0034.x, _inv_size0034.y, _TMP320034.x, _TMP320034.y);
    _OGL2Pos0034 = gl_TexCoord[0].xy*_size0034;
    _fp0034 = fract(_OGL2Pos0034);
    _dx0034 = vec2(_inv_size0034.x, 0.00000000E+00);
    _dy0034 = vec2(0.00000000E+00, _inv_size0034.y);
    _g10034 = vec2(_inv_size0034.x, _inv_size0034.y);
    _g20034 = vec2(-_inv_size0034.x, _inv_size0034.y);
    _TMP0 = floor(_OGL2Pos0034);
    _pC40034 = _TMP0*_inv_size0034;
    _texcoord0040 = _pC40034 - _g10034;
    _c0042 = _texcoord0040 + _yx0034.zw;
    _TMP17 = texture2D(_decal, _c0042);
    _c0044 = _texcoord0040 + _yx0034.xw;
    _TMP18 = texture2D(_decal, _c0044);
    _c0046 = _texcoord0040 + _yx0034.xy;
    _TMP19 = texture2D(_decal, _c0046);
    _c0048 = _texcoord0040 + _yx0034.zy;
    _TMP20 = texture2D(_decal, _c0048);
    _a0050 = _TMP17.xyz - _TMP19.xyz;
    _TMP21 = abs(_a0050);
    _TMP22 = dot(_TMP21, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10040 = _TMP22 + 1.00000005E-03;
    _a0054 = _TMP20.xyz - _TMP18.xyz;
    _TMP23 = abs(_a0054);
    _TMP24 = dot(_TMP23, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20040 = _TMP24 + 1.00000005E-03;
    _C00034 = (5.00000000E-01*(_m20040*(_TMP17.xyz + _TMP19.xyz) + _m10040*(_TMP20.xyz + _TMP18.xyz)))/(_m10040 + _m20040);
    _texcoord0058 = _pC40034 - _dy0034;
    _c0060 = _texcoord0058 + _yx0034.zw;
    _TMP17 = texture2D(_decal, _c0060);
    _c0062 = _texcoord0058 + _yx0034.xw;
    _TMP18 = texture2D(_decal, _c0062);
    _c0064 = _texcoord0058 + _yx0034.xy;
    _TMP19 = texture2D(_decal, _c0064);
    _c0066 = _texcoord0058 + _yx0034.zy;
    _TMP20 = texture2D(_decal, _c0066);
    _a0068 = _TMP17.xyz - _TMP19.xyz;
    _TMP21 = abs(_a0068);
    _TMP22 = dot(_TMP21, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10058 = _TMP22 + 1.00000005E-03;
    _a0072 = _TMP20.xyz - _TMP18.xyz;
    _TMP23 = abs(_a0072);
    _TMP24 = dot(_TMP23, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20058 = _TMP24 + 1.00000005E-03;
    _C10034 = (5.00000000E-01*(_m20058*(_TMP17.xyz + _TMP19.xyz) + _m10058*(_TMP20.xyz + _TMP18.xyz)))/(_m10058 + _m20058);
    _texcoord0076 = _pC40034 - _g20034;
    _c0078 = _texcoord0076 + _yx0034.zw;
    _TMP17 = texture2D(_decal, _c0078);
    _c0080 = _texcoord0076 + _yx0034.xw;
    _TMP18 = texture2D(_decal, _c0080);
    _c0082 = _texcoord0076 + _yx0034.xy;
    _TMP19 = texture2D(_decal, _c0082);
    _c0084 = _texcoord0076 + _yx0034.zy;
    _TMP20 = texture2D(_decal, _c0084);
    _a0086 = _TMP17.xyz - _TMP19.xyz;
    _TMP21 = abs(_a0086);
    _TMP22 = dot(_TMP21, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10076 = _TMP22 + 1.00000005E-03;
    _a0090 = _TMP20.xyz - _TMP18.xyz;
    _TMP23 = abs(_a0090);
    _TMP24 = dot(_TMP23, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20076 = _TMP24 + 1.00000005E-03;
    _C20034 = (5.00000000E-01*(_m20076*(_TMP17.xyz + _TMP19.xyz) + _m10076*(_TMP20.xyz + _TMP18.xyz)))/(_m10076 + _m20076);
    _texcoord0094 = _pC40034 - _dx0034;
    _c0096 = _texcoord0094 + _yx0034.zw;
    _TMP17 = texture2D(_decal, _c0096);
    _c0098 = _texcoord0094 + _yx0034.xw;
    _TMP18 = texture2D(_decal, _c0098);
    _c0100 = _texcoord0094 + _yx0034.xy;
    _TMP19 = texture2D(_decal, _c0100);
    _c0102 = _texcoord0094 + _yx0034.zy;
    _TMP20 = texture2D(_decal, _c0102);
    _a0104 = _TMP17.xyz - _TMP19.xyz;
    _TMP21 = abs(_a0104);
    _TMP22 = dot(_TMP21, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10094 = _TMP22 + 1.00000005E-03;
    _a0108 = _TMP20.xyz - _TMP18.xyz;
    _TMP23 = abs(_a0108);
    _TMP24 = dot(_TMP23, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20094 = _TMP24 + 1.00000005E-03;
    _C30034 = (5.00000000E-01*(_m20094*(_TMP17.xyz + _TMP19.xyz) + _m10094*(_TMP20.xyz + _TMP18.xyz)))/(_m10094 + _m20094);
    _c0114 = _pC40034 + _yx0034.zw;
    _TMP17 = texture2D(_decal, _c0114);
    _c0116 = _pC40034 + _yx0034.xw;
    _TMP18 = texture2D(_decal, _c0116);
    _c0118 = _pC40034 + _yx0034.xy;
    _TMP19 = texture2D(_decal, _c0118);
    _c0120 = _pC40034 + _yx0034.zy;
    _TMP20 = texture2D(_decal, _c0120);
    _a0122 = _TMP17.xyz - _TMP19.xyz;
    _TMP21 = abs(_a0122);
    _TMP22 = dot(_TMP21, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10112 = _TMP22 + 1.00000005E-03;
    _a0126 = _TMP20.xyz - _TMP18.xyz;
    _TMP23 = abs(_a0126);
    _TMP24 = dot(_TMP23, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20112 = _TMP24 + 1.00000005E-03;
    _C40034 = (5.00000000E-01*(_m20112*(_TMP17.xyz + _TMP19.xyz) + _m10112*(_TMP20.xyz + _TMP18.xyz)))/(_m10112 + _m20112);
    _texcoord0130 = _pC40034 + _dx0034;
    _c0132 = _texcoord0130 + _yx0034.zw;
    _TMP17 = texture2D(_decal, _c0132);
    _c0134 = _texcoord0130 + _yx0034.xw;
    _TMP18 = texture2D(_decal, _c0134);
    _c0136 = _texcoord0130 + _yx0034.xy;
    _TMP19 = texture2D(_decal, _c0136);
    _c0138 = _texcoord0130 + _yx0034.zy;
    _TMP20 = texture2D(_decal, _c0138);
    _a0140 = _TMP17.xyz - _TMP19.xyz;
    _TMP21 = abs(_a0140);
    _TMP22 = dot(_TMP21, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10130 = _TMP22 + 1.00000005E-03;
    _a0144 = _TMP20.xyz - _TMP18.xyz;
    _TMP23 = abs(_a0144);
    _TMP24 = dot(_TMP23, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20130 = _TMP24 + 1.00000005E-03;
    _C50034 = (5.00000000E-01*(_m20130*(_TMP17.xyz + _TMP19.xyz) + _m10130*(_TMP20.xyz + _TMP18.xyz)))/(_m10130 + _m20130);
    _texcoord0148 = _pC40034 + _g20034;
    _c0150 = _texcoord0148 + _yx0034.zw;
    _TMP17 = texture2D(_decal, _c0150);
    _c0152 = _texcoord0148 + _yx0034.xw;
    _TMP18 = texture2D(_decal, _c0152);
    _c0154 = _texcoord0148 + _yx0034.xy;
    _TMP19 = texture2D(_decal, _c0154);
    _c0156 = _texcoord0148 + _yx0034.zy;
    _TMP20 = texture2D(_decal, _c0156);
    _a0158 = _TMP17.xyz - _TMP19.xyz;
    _TMP21 = abs(_a0158);
    _TMP22 = dot(_TMP21, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10148 = _TMP22 + 1.00000005E-03;
    _a0162 = _TMP20.xyz - _TMP18.xyz;
    _TMP23 = abs(_a0162);
    _TMP24 = dot(_TMP23, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20148 = _TMP24 + 1.00000005E-03;
    _C60034 = (5.00000000E-01*(_m20148*(_TMP17.xyz + _TMP19.xyz) + _m10148*(_TMP20.xyz + _TMP18.xyz)))/(_m10148 + _m20148);
    _texcoord0166 = _pC40034 + _dy0034;
    _c0168 = _texcoord0166 + _yx0034.zw;
    _TMP17 = texture2D(_decal, _c0168);
    _c0170 = _texcoord0166 + _yx0034.xw;
    _TMP18 = texture2D(_decal, _c0170);
    _c0172 = _texcoord0166 + _yx0034.xy;
    _TMP19 = texture2D(_decal, _c0172);
    _c0174 = _texcoord0166 + _yx0034.zy;
    _TMP20 = texture2D(_decal, _c0174);
    _a0176 = _TMP17.xyz - _TMP19.xyz;
    _TMP21 = abs(_a0176);
    _TMP22 = dot(_TMP21, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10166 = _TMP22 + 1.00000005E-03;
    _a0180 = _TMP20.xyz - _TMP18.xyz;
    _TMP23 = abs(_a0180);
    _TMP24 = dot(_TMP23, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20166 = _TMP24 + 1.00000005E-03;
    _C70034 = (5.00000000E-01*(_m20166*(_TMP17.xyz + _TMP19.xyz) + _m10166*(_TMP20.xyz + _TMP18.xyz)))/(_m10166 + _m20166);
    _texcoord0184 = _pC40034 + _g10034;
    _c0186 = _texcoord0184 + _yx0034.zw;
    _TMP17 = texture2D(_decal, _c0186);
    _c0188 = _texcoord0184 + _yx0034.xw;
    _TMP18 = texture2D(_decal, _c0188);
    _c0190 = _texcoord0184 + _yx0034.xy;
    _TMP19 = texture2D(_decal, _c0190);
    _c0192 = _texcoord0184 + _yx0034.zy;
    _TMP20 = texture2D(_decal, _c0192);
    _a0194 = _TMP17.xyz - _TMP19.xyz;
    _TMP21 = abs(_a0194);
    _TMP22 = dot(_TMP21, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10184 = _TMP22 + 1.00000005E-03;
    _a0198 = _TMP20.xyz - _TMP18.xyz;
    _TMP23 = abs(_a0198);
    _TMP24 = dot(_TMP23, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20184 = _TMP24 + 1.00000005E-03;
    _C80034 = (5.00000000E-01*(_m20184*(_TMP17.xyz + _TMP19.xyz) + _m10184*(_TMP20.xyz + _TMP18.xyz)))/(_m10184 + _m20184);
    _a0202 = _C00034 - _C40034;
    _TMP1 = abs(_a0202);
    _TMP2 = dot(_TMP1, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10034 = _TMP2 + 1.00000005E-03;
    _a0206 = _C10034 - _C30034;
    _TMP3 = abs(_a0206);
    _TMP4 = dot(_TMP3, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20034 = _TMP4 + 1.00000005E-03;
    _ul0034 = (_m20034*(_C00034 + _C40034) + _m10034*(_C10034 + _C30034))/(_m10034 + _m20034);
    _a0210 = _C10034 - _C50034;
    _TMP5 = abs(_a0210);
    _TMP6 = dot(_TMP5, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10034 = _TMP6 + 1.00000005E-03;
    _a0214 = _C20034 - _C40034;
    _TMP7 = abs(_a0214);
    _TMP8 = dot(_TMP7, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20034 = _TMP8 + 1.00000005E-03;
    _ur0034 = (_m20034*(_C10034 + _C50034) + _m10034*(_C20034 + _C40034))/(_m10034 + _m20034);
    _a0218 = _C30034 - _C70034;
    _TMP9 = abs(_a0218);
    _TMP10 = dot(_TMP9, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10034 = _TMP10 + 1.00000005E-03;
    _a0222 = _C60034 - _C40034;
    _TMP11 = abs(_a0222);
    _TMP12 = dot(_TMP11, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20034 = _TMP12 + 1.00000005E-03;
    _dl0034 = (_m20034*(_C30034 + _C70034) + _m10034*(_C60034 + _C40034))/(_m10034 + _m20034);
    _a0226 = _C40034 - _C80034;
    _TMP13 = abs(_a0226);
    _TMP14 = dot(_TMP13, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10034 = _TMP14 + 1.00000005E-03;
    _a0230 = _C50034 - _C70034;
    _TMP15 = abs(_a0230);
    _TMP16 = dot(_TMP15, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20034 = _TMP16 + 1.00000005E-03;
    _dr0034 = (_m20034*(_C40034 + _C80034) + _m10034*(_C50034 + _C70034))/(_m10034 + _m20034);
    _c110034 = 5.00000000E-01*((_dr0034*_fp0034.x + _dl0034*(1.00000000E+00 - _fp0034.x))*_fp0034.y + (_ur0034*_fp0034.x + _ul0034*(1.00000000E+00 - _fp0034.x))*(1.00000000E+00 - _fp0034.y));
    _ret_0 = vec4(_c110034.x, _c110034.y, _c110034.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
