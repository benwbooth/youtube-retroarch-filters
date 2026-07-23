// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/4xbr-hybrid-crt-b.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VOUT.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VOUT.t5 : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float4 VOUT.t6 : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
//var float4 VOUT.t7 : $vin.TEXCOORD7 : TEXCOORD7 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size2;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size3;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord1;
    vec4 _t11;
    vec4 _t21;
    vec4 _t31;
    vec4 _t41;
    vec4 _t51;
    vec4 _t61;
    vec4 _t71;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP72;
vec3 _TMP88;
float _TMP87;
float _TMP86;
float _TMP85;
vec3 _TMP71;
float _TMP84;
float _TMP83;
float _TMP82;
float _TMP91;
float _TMP70;
float _TMP69;
float _TMP68;
vec3 _TMP90;
vec3 _TMP67;
vec3 _TMP66;
vec3 _TMP65;
vec3 _TMP64;
vec3 _TMP63;
vec3 _TMP62;
vec3 _TMP61;
vec3 _TMP60;
vec3 _TMP59;
vec3 _TMP58;
vec4 _TMP57;
float _TMP56;
float _TMP55;
float _TMP54;
vec3 _TMP81;
vec3 _TMP52;
vec3 _TMP51;
vec3 _TMP50;
vec3 _TMP49;
vec4 _TMP42;
vec4 _TMP41;
vec4 _TMP92;
bvec4 _TMP40;
bvec4 _TMP39;
bvec4 _TMP38;
bvec4 _TMP37;
bvec4 _TMP36;
bvec4 _TMP35;
bvec4 _TMP34;
bvec4 _TMP33;
bvec4 _TMP32;
bvec4 _TMP31;
bvec4 _TMP30;
bvec4 _TMP29;
bvec4 _TMP28;
bvec4 _TMP27;
float _TMP89;
vec4 _TMP20;
vec4 _TMP19;
vec4 _TMP18;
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
uniform input _IN1;
vec2 _fp0107;
vec3 _A10107;
vec3 _B10107;
vec3 _C10107;
vec3 _A0107;
vec3 _B0107;
vec3 _C0107;
vec3 _D0107;
vec3 _E0107;
vec3 _F0107;
vec3 _G0107;
vec3 _H0107;
vec3 _I0107;
vec3 _G50107;
vec3 _H50107;
vec3 _I50107;
vec3 _A00107;
vec3 _D00107;
vec3 _G00107;
vec3 _C40107;
vec3 _F40107;
vec3 _I40107;
vec4 _b0107;
vec4 _c0107;
vec4 _e0107;
vec4 _i40107;
vec4 _i50107;
vec4 _h50107;
vec4 _fx0107;
vec4 _fx_left0107;
vec4 _fx_up0107;
bvec4 _interp_restriction_lv10107;
bvec4 _interp_restriction_lv2_left0107;
bvec4 _interp_restriction_lv2_up0107;
vec4 _fx450107;
vec4 _fx300107;
vec4 _fx600107;
bvec4 _edr0107;
bvec4 _edr_left0107;
bvec4 _edr_up0107;
bvec4 _nc450107;
bvec4 _nc300107;
bvec4 _nc600107;
bvec4 _px0107;
vec3 _res0107;
vec3 _n10107;
vec3 _n20107;
vec3 _s0107;
vec3 _n30107;
vec3 _n40107;
vec3 _aa0107;
vec3 _bb0107;
vec3 _cc0107;
vec3 _dd0107;
vec3 _t0107;
vec3 _m0107;
vec3 _s10107;
vec3 _s00107;
bvec4 _nc0107;
float _blend20107;
float _blend10107;
vec4 _maximo0107;
vec3 _pix10107;
vec3 _pix20107;
vec3 _res10107;
vec3 _res20107;
vec3 _color0107;
float _ddy0107;
float _v_weight_000107;
vec3 _coords100107;
vec3 _colorNB0107;
float _v_weight_100107;
vec2 _x0109;
vec4 _r0153;
vec4 _r0163;
vec4 _r0173;
vec4 _r0183;
vec4 _r0193;
vec4 _r0203;
vec4 _TMP214;
vec4 _a0217;
vec4 _TMP220;
vec4 _a0223;
vec4 _TMP226;
vec4 _a0229;
vec4 _TMP232;
vec4 _a0235;
vec4 _TMP238;
vec4 _a0241;
vec4 _TMP244;
vec4 _a0247;
vec4 _TMP250;
vec4 _a0253;
vec4 _TMP256;
vec4 _a0259;
vec4 _TMP262;
vec4 _a0265;
vec4 _TMP268;
vec4 _a0271;
vec4 _TMP274;
vec4 _a0277;
vec4 _TMP280;
vec4 _a0283;
vec4 _TMP286;
vec4 _a0289;
vec4 _TMP292;
vec4 _a0295;
vec4 _x0299;
vec4 _TMP300;
vec4 _x0309;
vec4 _TMP310;
vec4 _x0319;
vec4 _TMP320;
vec4 _TMP328;
vec4 _a0331;
vec4 _TMP332;
vec4 _a0335;
vec4 _TMP336;
vec4 _a0339;
vec4 _TMP340;
vec4 _a0343;
vec4 _TMP344;
vec4 _a0347;
vec4 _TMP350;
vec4 _a0353;
vec4 _TMP354;
vec4 _a0357;
vec4 _TMP358;
vec4 _a0361;
vec4 _TMP362;
vec4 _a0365;
vec4 _TMP366;
vec4 _a0369;
vec4 _TMP370;
vec4 _a0373;
vec4 _TMP374;
vec4 _a0377;
vec4 _TMP378;
vec4 _a0381;
vec4 _TMP382;
vec4 _a0385;
vec4 _TMP386;
vec4 _a0389;
vec4 _TMP390;
vec4 _a0393;
vec3 _b0397;
vec3 _b0401;
vec3 _TMP402;
vec3 _a0403;
vec3 _b0411;
vec3 _b0415;
vec3 _TMP416;
vec3 _a0417;
vec4 _a0423;
vec4 _a0425;
vec4 _a0427;
vec3 _b0433;
vec3 _b0435;
vec3 _df0437;
vec3 _a0439;
vec3 _df0441;
vec3 _a0443;
vec3 _TMP472;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0109 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _fp0107 = fract(_x0109);
    _TMP0 = texture2D(_decal, gl_TexCoord[1].xw);
    _A10107 = vec3(float(_TMP0.x), float(_TMP0.y), float(_TMP0.z));
    _TMP1 = texture2D(_decal, gl_TexCoord[1].yw);
    _B10107 = vec3(float(_TMP1.x), float(_TMP1.y), float(_TMP1.z));
    _TMP2 = texture2D(_decal, gl_TexCoord[1].zw);
    _C10107 = vec3(float(_TMP2.x), float(_TMP2.y), float(_TMP2.z));
    _TMP3 = texture2D(_decal, gl_TexCoord[2].xw);
    _A0107 = vec3(float(_TMP3.x), float(_TMP3.y), float(_TMP3.z));
    _TMP4 = texture2D(_decal, gl_TexCoord[2].yw);
    _B0107 = vec3(float(_TMP4.x), float(_TMP4.y), float(_TMP4.z));
    _TMP5 = texture2D(_decal, gl_TexCoord[2].zw);
    _C0107 = vec3(float(_TMP5.x), float(_TMP5.y), float(_TMP5.z));
    _TMP6 = texture2D(_decal, gl_TexCoord[3].xw);
    _D0107 = vec3(float(_TMP6.x), float(_TMP6.y), float(_TMP6.z));
    _TMP7 = texture2D(_decal, gl_TexCoord[3].yw);
    _E0107 = vec3(float(_TMP7.x), float(_TMP7.y), float(_TMP7.z));
    _TMP8 = texture2D(_decal, gl_TexCoord[3].zw);
    _F0107 = vec3(float(_TMP8.x), float(_TMP8.y), float(_TMP8.z));
    _TMP9 = texture2D(_decal, gl_TexCoord[4].xw);
    _G0107 = vec3(float(_TMP9.x), float(_TMP9.y), float(_TMP9.z));
    _TMP10 = texture2D(_decal, gl_TexCoord[4].yw);
    _H0107 = vec3(float(_TMP10.x), float(_TMP10.y), float(_TMP10.z));
    _TMP11 = texture2D(_decal, gl_TexCoord[4].zw);
    _I0107 = vec3(float(_TMP11.x), float(_TMP11.y), float(_TMP11.z));
    _TMP12 = texture2D(_decal, gl_TexCoord[5].xw);
    _G50107 = vec3(float(_TMP12.x), float(_TMP12.y), float(_TMP12.z));
    _TMP13 = texture2D(_decal, gl_TexCoord[5].yw);
    _H50107 = vec3(float(_TMP13.x), float(_TMP13.y), float(_TMP13.z));
    _TMP14 = texture2D(_decal, gl_TexCoord[5].zw);
    _I50107 = vec3(float(_TMP14.x), float(_TMP14.y), float(_TMP14.z));
    _TMP15 = texture2D(_decal, gl_TexCoord[6].xy);
    _A00107 = vec3(float(_TMP15.x), float(_TMP15.y), float(_TMP15.z));
    _TMP16 = texture2D(_decal, gl_TexCoord[6].xz);
    _D00107 = vec3(float(_TMP16.x), float(_TMP16.y), float(_TMP16.z));
    _TMP17 = texture2D(_decal, gl_TexCoord[6].xw);
    _G00107 = vec3(float(_TMP17.x), float(_TMP17.y), float(_TMP17.z));
    _TMP18 = texture2D(_decal, gl_TexCoord[7].xy);
    _C40107 = vec3(float(_TMP18.x), float(_TMP18.y), float(_TMP18.z));
    _TMP19 = texture2D(_decal, gl_TexCoord[7].xz);
    _F40107 = vec3(float(_TMP19.x), float(_TMP19.y), float(_TMP19.z));
    _TMP20 = texture2D(_decal, gl_TexCoord[7].xw);
    _I40107 = vec3(float(_TMP20.x), float(_TMP20.y), float(_TMP20.z));
    _TMP89 = dot(vec3(float(_B0107.x), float(_B0107.y), float(_B0107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0153.x = float(_TMP89);
    _TMP89 = dot(vec3(float(_D0107.x), float(_D0107.y), float(_D0107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0153.y = float(_TMP89);
    _TMP89 = dot(vec3(float(_H0107.x), float(_H0107.y), float(_H0107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0153.z = float(_TMP89);
    _TMP89 = dot(vec3(float(_F0107.x), float(_F0107.y), float(_F0107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0153.w = float(_TMP89);
    _b0107 = vec4(float(_r0153.x), float(_r0153.y), float(_r0153.z), float(_r0153.w));
    _TMP89 = dot(vec3(float(_C0107.x), float(_C0107.y), float(_C0107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0163.x = float(_TMP89);
    _TMP89 = dot(vec3(float(_A0107.x), float(_A0107.y), float(_A0107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0163.y = float(_TMP89);
    _TMP89 = dot(vec3(float(_G0107.x), float(_G0107.y), float(_G0107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0163.z = float(_TMP89);
    _TMP89 = dot(vec3(float(_I0107.x), float(_I0107.y), float(_I0107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0163.w = float(_TMP89);
    _c0107 = vec4(float(_r0163.x), float(_r0163.y), float(_r0163.z), float(_r0163.w));
    _TMP89 = dot(vec3(float(_E0107.x), float(_E0107.y), float(_E0107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0173.x = float(_TMP89);
    _TMP89 = dot(vec3(float(_E0107.x), float(_E0107.y), float(_E0107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0173.y = float(_TMP89);
    _TMP89 = dot(vec3(float(_E0107.x), float(_E0107.y), float(_E0107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0173.z = float(_TMP89);
    _TMP89 = dot(vec3(float(_E0107.x), float(_E0107.y), float(_E0107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0173.w = float(_TMP89);
    _e0107 = vec4(float(_r0173.x), float(_r0173.y), float(_r0173.z), float(_r0173.w));
    _TMP89 = dot(vec3(float(_I40107.x), float(_I40107.y), float(_I40107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0183.x = float(_TMP89);
    _TMP89 = dot(vec3(float(_C10107.x), float(_C10107.y), float(_C10107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0183.y = float(_TMP89);
    _TMP89 = dot(vec3(float(_A00107.x), float(_A00107.y), float(_A00107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0183.z = float(_TMP89);
    _TMP89 = dot(vec3(float(_G50107.x), float(_G50107.y), float(_G50107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0183.w = float(_TMP89);
    _i40107 = vec4(float(_r0183.x), float(_r0183.y), float(_r0183.z), float(_r0183.w));
    _TMP89 = dot(vec3(float(_I50107.x), float(_I50107.y), float(_I50107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0193.x = float(_TMP89);
    _TMP89 = dot(vec3(float(_C40107.x), float(_C40107.y), float(_C40107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0193.y = float(_TMP89);
    _TMP89 = dot(vec3(float(_A10107.x), float(_A10107.y), float(_A10107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0193.z = float(_TMP89);
    _TMP89 = dot(vec3(float(_G00107.x), float(_G00107.y), float(_G00107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0193.w = float(_TMP89);
    _i50107 = vec4(float(_r0193.x), float(_r0193.y), float(_r0193.z), float(_r0193.w));
    _TMP89 = dot(vec3(float(_H50107.x), float(_H50107.y), float(_H50107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0203.x = float(_TMP89);
    _TMP89 = dot(vec3(float(_F40107.x), float(_F40107.y), float(_F40107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0203.y = float(_TMP89);
    _TMP89 = dot(vec3(float(_B10107.x), float(_B10107.y), float(_B10107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0203.z = float(_TMP89);
    _TMP89 = dot(vec3(float(_D00107.x), float(_D00107.y), float(_D00107.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0203.w = float(_TMP89);
    _h50107 = vec4(float(_r0203.x), float(_r0203.y), float(_r0203.z), float(_r0203.w));
    _fx0107 = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp0107.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp0107.x;
    _fx_left0107 = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp0107.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp0107.x;
    _fx_up0107 = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp0107.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp0107.x;
    _a0217 = _e0107 - _b0107;
    _TMP214 = abs(_a0217);
    _TMP27 = bvec4(_TMP214.x < 2.00000000E+00, _TMP214.y < 2.00000000E+00, _TMP214.z < 2.00000000E+00, _TMP214.w < 2.00000000E+00);
    _a0223 = _e0107 - _b0107.yzwx;
    _TMP220 = abs(_a0223);
    _TMP28 = bvec4(_TMP220.x < 2.00000000E+00, _TMP220.y < 2.00000000E+00, _TMP220.z < 2.00000000E+00, _TMP220.w < 2.00000000E+00);
    _a0229 = _e0107 - _c0107.yzwx;
    _TMP226 = abs(_a0229);
    _TMP29 = bvec4(_TMP226.x < 2.00000000E+00, _TMP226.y < 2.00000000E+00, _TMP226.z < 2.00000000E+00, _TMP226.w < 2.00000000E+00);
    _a0235 = _b0107.wxyz - _h50107.yzwx;
    _TMP232 = abs(_a0235);
    _TMP30 = bvec4(_TMP232.x < 2.00000000E+00, _TMP232.y < 2.00000000E+00, _TMP232.z < 2.00000000E+00, _TMP232.w < 2.00000000E+00);
    _a0241 = _b0107.wxyz - _c0107;
    _TMP238 = abs(_a0241);
    _TMP31 = bvec4(_TMP238.x < 2.00000000E+00, _TMP238.y < 2.00000000E+00, _TMP238.z < 2.00000000E+00, _TMP238.w < 2.00000000E+00);
    _a0247 = _b0107.zwxy - _h50107;
    _TMP244 = abs(_a0247);
    _TMP32 = bvec4(_TMP244.x < 2.00000000E+00, _TMP244.y < 2.00000000E+00, _TMP244.z < 2.00000000E+00, _TMP244.w < 2.00000000E+00);
    _a0253 = _b0107.zwxy - _c0107.zwxy;
    _TMP250 = abs(_a0253);
    _TMP33 = bvec4(_TMP250.x < 2.00000000E+00, _TMP250.y < 2.00000000E+00, _TMP250.z < 2.00000000E+00, _TMP250.w < 2.00000000E+00);
    _a0259 = _b0107.wxyz - _b0107;
    _TMP256 = abs(_a0259);
    _TMP34 = bvec4(_TMP256.x < 1.50000000E+01, _TMP256.y < 1.50000000E+01, _TMP256.z < 1.50000000E+01, _TMP256.w < 1.50000000E+01);
    _a0265 = _b0107.zwxy - _b0107.yzwx;
    _TMP262 = abs(_a0265);
    _TMP35 = bvec4(_TMP262.x < 1.50000000E+01, _TMP262.y < 1.50000000E+01, _TMP262.z < 1.50000000E+01, _TMP262.w < 1.50000000E+01);
    _a0271 = _e0107 - _c0107.wxyz;
    _TMP268 = abs(_a0271);
    _TMP36 = bvec4(_TMP268.x < 1.50000000E+01, _TMP268.y < 1.50000000E+01, _TMP268.z < 1.50000000E+01, _TMP268.w < 1.50000000E+01);
    _a0277 = _b0107.wxyz - _i40107;
    _TMP274 = abs(_a0277);
    _TMP37 = bvec4(_TMP274.x < 1.50000000E+01, _TMP274.y < 1.50000000E+01, _TMP274.z < 1.50000000E+01, _TMP274.w < 1.50000000E+01);
    _a0283 = _b0107.zwxy - _i50107;
    _TMP280 = abs(_a0283);
    _TMP38 = bvec4(_TMP280.x < 1.50000000E+01, _TMP280.y < 1.50000000E+01, _TMP280.z < 1.50000000E+01, _TMP280.w < 1.50000000E+01);
    _a0289 = _e0107 - _c0107.zwxy;
    _TMP286 = abs(_a0289);
    _TMP39 = bvec4(_TMP286.x < 1.50000000E+01, _TMP286.y < 1.50000000E+01, _TMP286.z < 1.50000000E+01, _TMP286.w < 1.50000000E+01);
    _a0295 = _e0107 - _c0107;
    _TMP292 = abs(_a0295);
    _TMP40 = bvec4(_TMP292.x < 1.50000000E+01, _TMP292.y < 1.50000000E+01, _TMP292.z < 1.50000000E+01, _TMP292.w < 1.50000000E+01);
    _interp_restriction_lv10107 = bvec4(_e0107.x != _b0107.w && _e0107.x != _b0107.z && (_TMP27.x || _TMP28.x || !_TMP29.x) && (_TMP30.x || _TMP31.x || _TMP32.x || _TMP33.x) && (!_TMP34.x && !_TMP35.x || _TMP36.x && !_TMP37.x && !_TMP38.x || _TMP39.x || _TMP40.x), _e0107.y != _b0107.x && _e0107.y != _b0107.w && (_TMP27.y || _TMP28.y || !_TMP29.y) && (_TMP30.y || _TMP31.y || _TMP32.y || _TMP33.y) && (!_TMP34.y && !_TMP35.y || _TMP36.y && !_TMP37.y && !_TMP38.y || _TMP39.y || _TMP40.y), _e0107.z != _b0107.y && _e0107.z != _b0107.x && (_TMP27.z || _TMP28.z || !_TMP29.z) && (_TMP30.z || _TMP31.z || _TMP32.z || _TMP33.z) && (!_TMP34.z && !_TMP35.z || _TMP36.z && !_TMP37.z && !_TMP38.z || _TMP39.z || _TMP40.z), _e0107.w != _b0107.z && _e0107.w != _b0107.y && (_TMP27.w || _TMP28.w || !_TMP29.w) && (_TMP30.w || _TMP31.w || _TMP32.w || _TMP33.w) && (!_TMP34.w && !_TMP35.w || _TMP36.w && !_TMP37.w && !_TMP38.w || _TMP39.w || _TMP40.w));
    _interp_restriction_lv2_left0107 = bvec4(_e0107.x != _c0107.z && _b0107.y != _c0107.z, _e0107.y != _c0107.w && _b0107.z != _c0107.w, _e0107.z != _c0107.x && _b0107.w != _c0107.x, _e0107.w != _c0107.y && _b0107.x != _c0107.y);
    _interp_restriction_lv2_up0107 = bvec4(_e0107.x != _c0107.x && _b0107.x != _c0107.x, _e0107.y != _c0107.y && _b0107.y != _c0107.y, _e0107.z != _c0107.z && _b0107.z != _c0107.z, _e0107.w != _c0107.w && _b0107.w != _c0107.w);
    _x0299 = (_fx0107 - vec4( 1.10000002E+00, 9.99999940E-02, -8.99999976E-01, 9.99999940E-02))/vec4( 7.99999952E-01, 7.99999952E-01, 7.99999952E-01, 7.99999952E-01);
    _TMP92 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0299);
    _TMP300 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP92);
    _fx450107 = _TMP300*_TMP300*(3.00000000E+00 - 2.00000000E+00*_TMP300);
    _x0309 = (_fx_left0107 - vec4( 6.00000024E-01, 6.00000024E-01, -8.99999976E-01, -4.00000006E-01))/vec4( 7.99999952E-01, 7.99999952E-01, 7.99999952E-01, 8.00000012E-01);
    _TMP92 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0309);
    _TMP310 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP92);
    _fx300107 = _TMP310*_TMP310*(3.00000000E+00 - 2.00000000E+00*_TMP310);
    _x0319 = (_fx_up0107 - vec4( 1.60000002E+00, -4.00000006E-01, -1.39999998E+00, 9.99999940E-02))/vec4( 8.00000072E-01, 8.00000012E-01, 7.99999952E-01, 7.99999952E-01);
    _TMP92 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0319);
    _TMP320 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP92);
    _fx600107 = _TMP320*_TMP320*(3.00000000E+00 - 2.00000000E+00*_TMP320);
    _a0331 = _e0107 - _c0107;
    _TMP328 = abs(_a0331);
    _a0335 = _e0107 - _c0107.zwxy;
    _TMP332 = abs(_a0335);
    _a0339 = _c0107.wxyz - _h50107;
    _TMP336 = abs(_a0339);
    _a0343 = _c0107.wxyz - _h50107.yzwx;
    _TMP340 = abs(_a0343);
    _a0347 = _b0107.zwxy - _b0107.wxyz;
    _TMP344 = abs(_a0347);
    _TMP41 = _TMP328 + _TMP332 + _TMP336 + _TMP340 + 4.00000000E+00*_TMP344;
    _a0353 = _b0107.zwxy - _b0107.yzwx;
    _TMP350 = abs(_a0353);
    _a0357 = _b0107.zwxy - _i50107;
    _TMP354 = abs(_a0357);
    _a0361 = _b0107.wxyz - _i40107;
    _TMP358 = abs(_a0361);
    _a0365 = _b0107.wxyz - _b0107;
    _TMP362 = abs(_a0365);
    _a0369 = _e0107 - _c0107.wxyz;
    _TMP366 = abs(_a0369);
    _TMP42 = _TMP350 + _TMP354 + _TMP358 + _TMP362 + 4.00000000E+00*_TMP366;
    _edr0107 = bvec4((_TMP41 + 3.50000000E+00).x < _TMP42.x && _interp_restriction_lv10107.x, (_TMP41 + 3.50000000E+00).y < _TMP42.y && _interp_restriction_lv10107.y, (_TMP41 + 3.50000000E+00).z < _TMP42.z && _interp_restriction_lv10107.z, (_TMP41 + 3.50000000E+00).w < _TMP42.w && _interp_restriction_lv10107.w);
    _a0373 = _b0107.wxyz - _c0107.zwxy;
    _TMP370 = abs(_a0373);
    _a0377 = _b0107.zwxy - _c0107;
    _TMP374 = abs(_a0377);
    _edr_left0107 = bvec4((2.00000000E+00*_TMP370).x <= _TMP374.x && _interp_restriction_lv2_left0107.x, (2.00000000E+00*_TMP370).y <= _TMP374.y && _interp_restriction_lv2_left0107.y, (2.00000000E+00*_TMP370).z <= _TMP374.z && _interp_restriction_lv2_left0107.z, (2.00000000E+00*_TMP370).w <= _TMP374.w && _interp_restriction_lv2_left0107.w);
    _a0381 = _b0107.wxyz - _c0107.zwxy;
    _TMP378 = abs(_a0381);
    _a0385 = _b0107.zwxy - _c0107;
    _TMP382 = abs(_a0385);
    _edr_up0107 = bvec4(_TMP378.x >= (2.00000000E+00*_TMP382).x && _interp_restriction_lv2_up0107.x, _TMP378.y >= (2.00000000E+00*_TMP382).y && _interp_restriction_lv2_up0107.y, _TMP378.z >= (2.00000000E+00*_TMP382).z && _interp_restriction_lv2_up0107.z, _TMP378.w >= (2.00000000E+00*_TMP382).w && _interp_restriction_lv2_up0107.w);
    _nc450107 = bvec4(_edr0107.x && bool(_fx450107.x), _edr0107.y && bool(_fx450107.y), _edr0107.z && bool(_fx450107.z), _edr0107.w && bool(_fx450107.w));
    _nc300107 = bvec4(_edr0107.x && _edr_left0107.x && bool(_fx300107.x), _edr0107.y && _edr_left0107.y && bool(_fx300107.y), _edr0107.z && _edr_left0107.z && bool(_fx300107.z), _edr0107.w && _edr_left0107.w && bool(_fx300107.w));
    _nc600107 = bvec4(_edr0107.x && _edr_up0107.x && bool(_fx600107.x), _edr0107.y && _edr_up0107.y && bool(_fx600107.y), _edr0107.z && _edr_up0107.z && bool(_fx600107.z), _edr0107.w && _edr_up0107.w && bool(_fx600107.w));
    _a0389 = _e0107 - _b0107.wxyz;
    _TMP386 = abs(_a0389);
    _a0393 = _e0107 - _b0107.zwxy;
    _TMP390 = abs(_a0393);
    _px0107 = bvec4(_TMP386.x <= _TMP390.x, _TMP386.y <= _TMP390.y, _TMP386.z <= _TMP390.z, _TMP386.w <= _TMP390.w);
    _n10107 = vec3(float(_B10107.x), float(_B10107.y), float(_B10107.z));
    _n20107 = vec3(float(_B0107.x), float(_B0107.y), float(_B0107.z));
    _s0107 = vec3(float(_E0107.x), float(_E0107.y), float(_E0107.z));
    _n30107 = vec3(float(_H0107.x), float(_H0107.y), float(_H0107.z));
    _n40107 = vec3(float(_H50107.x), float(_H50107.y), float(_H50107.z));
    _aa0107 = _n20107 - _n10107;
    _bb0107 = _s0107 - _n20107;
    _cc0107 = _n30107 - _s0107;
    _dd0107 = _n40107 - _n30107;
    _t0107 = (7.00000000E+00*(_bb0107 + _cc0107) - 3.00000000E+00*(_aa0107 + _dd0107))/1.60000000E+01;
    _m0107 = vec3(_s0107.x < 5.00000000E-01 ? (2.00000000E+00*_s0107).x : (2.00000000E+00*(1.00000000E+00 - _s0107)).x, _s0107.y < 5.00000000E-01 ? (2.00000000E+00*_s0107).y : (2.00000000E+00*(1.00000000E+00 - _s0107)).y, _s0107.z < 5.00000000E-01 ? (2.00000000E+00*_s0107).z : (2.00000000E+00*(1.00000000E+00 - _s0107)).z);
    _TMP49 = abs(_bb0107);
    _b0397 = 6.49999976E-01*_TMP49;
    _m0107 = min(_m0107, _b0397);
    _TMP50 = abs(_cc0107);
    _b0401 = 6.49999976E-01*_TMP50;
    _m0107 = min(_m0107, _b0401);
    _a0403 = -_m0107;
    _TMP81 = min(_m0107, _t0107);
    _TMP402 = max(_a0403, _TMP81);
    _s10107 = (2.00000000E+00*_fp0107.y - 1.00000000E+00)*_TMP402 + _s0107;
    _n10107 = vec3(float(_D00107.x), float(_D00107.y), float(_D00107.z));
    _n20107 = vec3(float(_D0107.x), float(_D0107.y), float(_D0107.z));
    _n30107 = vec3(float(_F0107.x), float(_F0107.y), float(_F0107.z));
    _n40107 = vec3(float(_F40107.x), float(_F40107.y), float(_F40107.z));
    _aa0107 = _n20107 - _n10107;
    _bb0107 = _s10107 - _n20107;
    _cc0107 = _n30107 - _s10107;
    _dd0107 = _n40107 - _n30107;
    _t0107 = (7.00000000E+00*(_bb0107 + _cc0107) - 3.00000000E+00*(_aa0107 + _dd0107))/1.60000000E+01;
    _m0107 = vec3(_s10107.x < 5.00000000E-01 ? (2.00000000E+00*_s10107).x : (2.00000000E+00*(1.00000000E+00 - _s10107)).x, _s10107.y < 5.00000000E-01 ? (2.00000000E+00*_s10107).y : (2.00000000E+00*(1.00000000E+00 - _s10107)).y, _s10107.z < 5.00000000E-01 ? (2.00000000E+00*_s10107).z : (2.00000000E+00*(1.00000000E+00 - _s10107)).z);
    _TMP51 = abs(_bb0107);
    _b0411 = 6.49999976E-01*_TMP51;
    _m0107 = min(_m0107, _b0411);
    _TMP52 = abs(_cc0107);
    _b0415 = 6.49999976E-01*_TMP52;
    _m0107 = min(_m0107, _b0415);
    _a0417 = -_m0107;
    _TMP81 = min(_m0107, _t0107);
    _TMP416 = max(_a0417, _TMP81);
    _s00107 = (2.00000000E+00*_fp0107.x - 1.00000000E+00)*_TMP416 + _s10107;
    _nc0107 = bvec4(_nc300107.x || _nc600107.x || _nc450107.x, _nc300107.y || _nc600107.y || _nc450107.y, _nc300107.z || _nc600107.z || _nc450107.z, _nc300107.w || _nc600107.w || _nc450107.w);
    _blend20107 = 0.00000000E+00;
    _blend10107 = 0.00000000E+00;
    _a0423 = vec4(float(_nc450107.x), float(_nc450107.y), float(_nc450107.z), float(_nc450107.w));
    _TMP54 = dot(_a0423, _fx450107);
    _a0425 = vec4(float(_nc300107.x), float(_nc300107.y), float(_nc300107.z), float(_nc300107.w));
    _TMP55 = dot(_a0425, _fx300107);
    _a0427 = vec4(float(_nc600107.x), float(_nc600107.y), float(_nc600107.z), float(_nc600107.w));
    _TMP56 = dot(_a0427, _fx600107);
    _TMP57 = max(vec4(_TMP55, _TMP55, _TMP55, _TMP55), vec4(_TMP56, _TMP56, _TMP56, _TMP56));
    _maximo0107 = max(_TMP57, vec4(_TMP54, _TMP54, _TMP54, _TMP54));
    if (_nc0107.x) { // if begin
        if (_px0107.x) { // if begin
            _TMP58 = _F0107;
        } else {
            _TMP58 = _H0107;
        } // end if
        _pix10107 = _TMP58;
        _blend10107 = _maximo0107.x;
    } else {
        if (_nc0107.y) { // if begin
            if (_px0107.y) { // if begin
                _TMP59 = _B0107;
            } else {
                _TMP59 = _F0107;
            } // end if
            _pix10107 = _TMP59;
            _blend10107 = _maximo0107.y;
        } else {
            if (_nc0107.z) { // if begin
                if (_px0107.z) { // if begin
                    _TMP60 = _D0107;
                } else {
                    _TMP60 = _B0107;
                } // end if
                _pix10107 = _TMP60;
                _blend10107 = _maximo0107.z;
            } else {
                if (_nc0107.w) { // if begin
                    if (_px0107.w) { // if begin
                        _TMP61 = _H0107;
                    } else {
                        _TMP61 = _D0107;
                    } // end if
                    _pix10107 = _TMP61;
                    _blend10107 = _maximo0107.w;
                } // end if
            } // end if
        } // end if
    } // end if
    if (_nc0107.w) { // if begin
        if (_px0107.w) { // if begin
            _TMP62 = _H0107;
        } else {
            _TMP62 = _D0107;
        } // end if
        _pix20107 = _TMP62;
        _blend20107 = _maximo0107.w;
    } else {
        if (_nc0107.z) { // if begin
            if (_px0107.z) { // if begin
                _TMP63 = _D0107;
            } else {
                _TMP63 = _B0107;
            } // end if
            _pix20107 = _TMP63;
            _blend20107 = _maximo0107.z;
        } else {
            if (_nc0107.y) { // if begin
                if (_px0107.y) { // if begin
                    _TMP64 = _B0107;
                } else {
                    _TMP64 = _F0107;
                } // end if
                _pix20107 = _TMP64;
                _blend20107 = _maximo0107.y;
            } else {
                if (_nc0107.x) { // if begin
                    if (_px0107.x) { // if begin
                        _TMP65 = _F0107;
                    } else {
                        _TMP65 = _H0107;
                    } // end if
                    _pix20107 = _TMP65;
                    _blend20107 = _maximo0107.x;
                } // end if
            } // end if
        } // end if
    } // end if
    _b0433 = vec3(float(_pix10107.x), float(_pix10107.y), float(_pix10107.z));
    _TMP66 = _s00107 + _blend10107*(_b0433 - _s00107);
    _res10107 = vec3(float(_TMP66.x), float(_TMP66.y), float(_TMP66.z));
    _b0435 = vec3(float(_pix20107.x), float(_pix20107.y), float(_pix20107.z));
    _TMP67 = _s00107 + _blend20107*(_b0435 - _s00107);
    _res20107 = vec3(float(_TMP67.x), float(_TMP67.y), float(_TMP67.z));
    _a0439 = _E0107 - _res10107;
    _TMP90 = abs(vec3(float(_a0439.x), float(_a0439.y), float(_a0439.z)));
    _df0437 = vec3(float(_TMP90.x), float(_TMP90.y), float(_TMP90.z));
    _TMP68 = _df0437.x + _df0437.y + _df0437.z;
    _a0443 = _E0107 - _res20107;
    _TMP90 = abs(vec3(float(_a0443.x), float(_a0443.y), float(_a0443.z)));
    _df0441 = vec3(float(_TMP90.x), float(_TMP90.y), float(_TMP90.z));
    _TMP69 = _df0441.x + _df0441.y + _df0441.z;
    _TMP70 = float((_TMP69 >= _TMP68));
    _res0107 = _res10107 + _TMP70*(_res20107 - _res10107);
    _TMP91 = pow(float(_res0107.x), 2.40039062E+00);
    _TMP82 = float(_TMP91);
    _TMP91 = pow(float(_res0107.y), 2.40039062E+00);
    _TMP83 = float(_TMP91);
    _TMP91 = pow(float(_res0107.z), 2.40039062E+00);
    _TMP84 = float(_TMP91);
    _TMP71 = vec3(_TMP82, _TMP83, _TMP84);
    _color0107 = vec3(float(_TMP71.x), float(_TMP71.y), float(_TMP71.z));
    _ddy0107 = _fp0107.y - 5.00000000E-01;
    _v_weight_000107 = _ddy0107/5.79999983E-01;
    if (_v_weight_000107 > 1.00000000E+00) { // if begin
        _v_weight_000107 = 1.00000000E+00;
    } // end if
    _v_weight_000107 = 1.00000000E+00 - _v_weight_000107*_v_weight_000107;
    _v_weight_000107 = _v_weight_000107*_v_weight_000107;
    _color0107 = _color0107*vec3(_v_weight_000107, _v_weight_000107, _v_weight_000107);
    if (_ddy0107 > 0.00000000E+00) { // if begin
        _coords100107 = vec3(float(_H0107.x), float(_H0107.y), float(_H0107.z));
        _ddy0107 = 1.00000000E+00 - _ddy0107;
    } else {
        _coords100107 = vec3(float(_B0107.x), float(_B0107.y), float(_B0107.z));
        _ddy0107 = 1.00000000E+00 + _ddy0107;
    } // end if
    _TMP85 = pow(_coords100107.x, 2.40000010E+00);
    _TMP86 = pow(_coords100107.y, 2.40000010E+00);
    _TMP87 = pow(_coords100107.z, 2.40000010E+00);
    _colorNB0107 = vec3(_TMP85, _TMP86, _TMP87);
    _v_weight_100107 = _ddy0107/5.79999983E-01;
    if (_v_weight_100107 > 1.00000000E+00) { // if begin
        _v_weight_100107 = 1.00000000E+00;
    } // end if
    _v_weight_100107 = 1.00000000E+00 - _v_weight_100107*_v_weight_100107;
    _v_weight_100107 = _v_weight_100107*_v_weight_100107;
    _color0107 = _color0107 + _colorNB0107*vec3(_v_weight_100107, _v_weight_100107, _v_weight_100107);
    _color0107 = _color0107*vec3( 1.45000005E+00, 1.45000005E+00, 1.45000005E+00);
    _TMP85 = pow(_color0107.x, 4.54545438E-01);
    _TMP86 = pow(_color0107.y, 4.54545438E-01);
    _TMP87 = pow(_color0107.z, 4.54545438E-01);
    _TMP72 = vec3(_TMP85, _TMP86, _TMP87);
    _TMP88 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _TMP72);
    _TMP472 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP88);
    _ret_0 = vec4(_TMP472.x, _TMP472.y, _TMP472.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
