// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/4xbr-hybrid-crt.cg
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
vec3 _TMP76;
vec3 _TMP92;
float _TMP91;
float _TMP90;
float _TMP89;
vec3 _TMP75;
float _TMP88;
float _TMP87;
float _TMP86;
float _TMP95;
float _TMP74;
float _TMP73;
float _TMP72;
vec3 _TMP94;
vec3 _TMP71;
vec3 _TMP70;
vec3 _TMP69;
vec3 _TMP68;
vec3 _TMP67;
vec3 _TMP66;
vec3 _TMP65;
vec3 _TMP64;
vec3 _TMP63;
vec3 _TMP62;
vec4 _TMP61;
float _TMP60;
float _TMP59;
float _TMP58;
vec3 _TMP85;
vec3 _TMP56;
vec3 _TMP55;
vec3 _TMP54;
vec3 _TMP53;
vec4 _TMP46;
vec4 _TMP45;
vec4 _TMP96;
bvec4 _TMP44;
bvec4 _TMP43;
bvec4 _TMP42;
bvec4 _TMP41;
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
float _TMP93;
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
vec2 _fp0111;
vec3 _A10111;
vec3 _B10111;
vec3 _C10111;
vec3 _A0111;
vec3 _B0111;
vec3 _C0111;
vec3 _D0111;
vec3 _E0111;
vec3 _F0111;
vec3 _G0111;
vec3 _H0111;
vec3 _I0111;
vec3 _G50111;
vec3 _H50111;
vec3 _I50111;
vec3 _A00111;
vec3 _D00111;
vec3 _G00111;
vec3 _C40111;
vec3 _F40111;
vec3 _I40111;
vec4 _b0111;
vec4 _c0111;
vec4 _e0111;
vec4 _i40111;
vec4 _i50111;
vec4 _h50111;
vec4 _fx0111;
vec4 _fx_left0111;
vec4 _fx_up0111;
bvec4 _interp_restriction_lv10111;
bvec4 _interp_restriction_lv2_left0111;
bvec4 _interp_restriction_lv2_up0111;
vec4 _fx450111;
vec4 _fx300111;
vec4 _fx600111;
bvec4 _edr0111;
bvec4 _edr_left0111;
bvec4 _edr_up0111;
bvec4 _nc450111;
bvec4 _nc300111;
bvec4 _nc600111;
bvec4 _px0111;
vec3 _res0111;
vec3 _n10111;
vec3 _n20111;
vec3 _s0111;
vec3 _n30111;
vec3 _n40111;
vec3 _aa0111;
vec3 _bb0111;
vec3 _cc0111;
vec3 _dd0111;
vec3 _t0111;
vec3 _m0111;
vec3 _s10111;
vec3 _s00111;
bvec4 _nc0111;
float _blend20111;
float _blend10111;
vec4 _maximo0111;
vec3 _pix10111;
vec3 _pix20111;
vec3 _res10111;
vec3 _res20111;
vec3 _color0111;
float _ddy0111;
float _v_weight_000111;
vec3 _coords100111;
vec3 _colorNB0111;
float _v_weight_100111;
vec2 _x0113;
vec4 _r0157;
vec4 _r0167;
vec4 _r0177;
vec4 _r0187;
vec4 _r0197;
vec4 _r0207;
vec4 _TMP218;
vec4 _a0221;
vec4 _TMP224;
vec4 _a0227;
vec4 _TMP230;
vec4 _a0233;
vec4 _TMP236;
vec4 _a0239;
vec4 _TMP242;
vec4 _a0245;
vec4 _TMP248;
vec4 _a0251;
vec4 _TMP254;
vec4 _a0257;
vec4 _TMP260;
vec4 _a0263;
vec4 _TMP266;
vec4 _a0269;
vec4 _TMP272;
vec4 _a0275;
vec4 _TMP278;
vec4 _a0281;
vec4 _TMP284;
vec4 _a0287;
vec4 _TMP290;
vec4 _a0293;
vec4 _TMP296;
vec4 _a0299;
vec4 _TMP302;
vec4 _a0305;
vec4 _TMP308;
vec4 _a0311;
vec4 _TMP314;
vec4 _a0317;
vec4 _TMP320;
vec4 _a0323;
vec4 _x0327;
vec4 _TMP328;
vec4 _x0337;
vec4 _TMP338;
vec4 _x0347;
vec4 _TMP348;
vec4 _TMP356;
vec4 _a0359;
vec4 _TMP360;
vec4 _a0363;
vec4 _TMP364;
vec4 _a0367;
vec4 _TMP368;
vec4 _a0371;
vec4 _TMP372;
vec4 _a0375;
vec4 _TMP378;
vec4 _a0381;
vec4 _TMP382;
vec4 _a0385;
vec4 _TMP386;
vec4 _a0389;
vec4 _TMP390;
vec4 _a0393;
vec4 _TMP394;
vec4 _a0397;
vec4 _TMP398;
vec4 _a0401;
vec4 _TMP402;
vec4 _a0405;
vec4 _TMP406;
vec4 _a0409;
vec4 _TMP410;
vec4 _a0413;
vec4 _TMP414;
vec4 _a0417;
vec4 _TMP418;
vec4 _a0421;
vec3 _b0425;
vec3 _b0429;
vec3 _TMP430;
vec3 _a0431;
vec3 _b0439;
vec3 _b0443;
vec3 _TMP444;
vec3 _a0445;
vec4 _a0451;
vec4 _a0453;
vec4 _a0455;
vec3 _b0461;
vec3 _b0463;
vec3 _df0465;
vec3 _a0467;
vec3 _df0469;
vec3 _a0471;
vec3 _TMP500;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0113 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _fp0111 = fract(_x0113);
    _TMP0 = texture2D(_decal, gl_TexCoord[1].xw);
    _A10111 = vec3(float(_TMP0.x), float(_TMP0.y), float(_TMP0.z));
    _TMP1 = texture2D(_decal, gl_TexCoord[1].yw);
    _B10111 = vec3(float(_TMP1.x), float(_TMP1.y), float(_TMP1.z));
    _TMP2 = texture2D(_decal, gl_TexCoord[1].zw);
    _C10111 = vec3(float(_TMP2.x), float(_TMP2.y), float(_TMP2.z));
    _TMP3 = texture2D(_decal, gl_TexCoord[2].xw);
    _A0111 = vec3(float(_TMP3.x), float(_TMP3.y), float(_TMP3.z));
    _TMP4 = texture2D(_decal, gl_TexCoord[2].yw);
    _B0111 = vec3(float(_TMP4.x), float(_TMP4.y), float(_TMP4.z));
    _TMP5 = texture2D(_decal, gl_TexCoord[2].zw);
    _C0111 = vec3(float(_TMP5.x), float(_TMP5.y), float(_TMP5.z));
    _TMP6 = texture2D(_decal, gl_TexCoord[3].xw);
    _D0111 = vec3(float(_TMP6.x), float(_TMP6.y), float(_TMP6.z));
    _TMP7 = texture2D(_decal, gl_TexCoord[3].yw);
    _E0111 = vec3(float(_TMP7.x), float(_TMP7.y), float(_TMP7.z));
    _TMP8 = texture2D(_decal, gl_TexCoord[3].zw);
    _F0111 = vec3(float(_TMP8.x), float(_TMP8.y), float(_TMP8.z));
    _TMP9 = texture2D(_decal, gl_TexCoord[4].xw);
    _G0111 = vec3(float(_TMP9.x), float(_TMP9.y), float(_TMP9.z));
    _TMP10 = texture2D(_decal, gl_TexCoord[4].yw);
    _H0111 = vec3(float(_TMP10.x), float(_TMP10.y), float(_TMP10.z));
    _TMP11 = texture2D(_decal, gl_TexCoord[4].zw);
    _I0111 = vec3(float(_TMP11.x), float(_TMP11.y), float(_TMP11.z));
    _TMP12 = texture2D(_decal, gl_TexCoord[5].xw);
    _G50111 = vec3(float(_TMP12.x), float(_TMP12.y), float(_TMP12.z));
    _TMP13 = texture2D(_decal, gl_TexCoord[5].yw);
    _H50111 = vec3(float(_TMP13.x), float(_TMP13.y), float(_TMP13.z));
    _TMP14 = texture2D(_decal, gl_TexCoord[5].zw);
    _I50111 = vec3(float(_TMP14.x), float(_TMP14.y), float(_TMP14.z));
    _TMP15 = texture2D(_decal, gl_TexCoord[6].xy);
    _A00111 = vec3(float(_TMP15.x), float(_TMP15.y), float(_TMP15.z));
    _TMP16 = texture2D(_decal, gl_TexCoord[6].xz);
    _D00111 = vec3(float(_TMP16.x), float(_TMP16.y), float(_TMP16.z));
    _TMP17 = texture2D(_decal, gl_TexCoord[6].xw);
    _G00111 = vec3(float(_TMP17.x), float(_TMP17.y), float(_TMP17.z));
    _TMP18 = texture2D(_decal, gl_TexCoord[7].xy);
    _C40111 = vec3(float(_TMP18.x), float(_TMP18.y), float(_TMP18.z));
    _TMP19 = texture2D(_decal, gl_TexCoord[7].xz);
    _F40111 = vec3(float(_TMP19.x), float(_TMP19.y), float(_TMP19.z));
    _TMP20 = texture2D(_decal, gl_TexCoord[7].xw);
    _I40111 = vec3(float(_TMP20.x), float(_TMP20.y), float(_TMP20.z));
    _TMP93 = dot(vec3(float(_B0111.x), float(_B0111.y), float(_B0111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0157.x = float(_TMP93);
    _TMP93 = dot(vec3(float(_D0111.x), float(_D0111.y), float(_D0111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0157.y = float(_TMP93);
    _TMP93 = dot(vec3(float(_H0111.x), float(_H0111.y), float(_H0111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0157.z = float(_TMP93);
    _TMP93 = dot(vec3(float(_F0111.x), float(_F0111.y), float(_F0111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0157.w = float(_TMP93);
    _b0111 = vec4(float(_r0157.x), float(_r0157.y), float(_r0157.z), float(_r0157.w));
    _TMP93 = dot(vec3(float(_C0111.x), float(_C0111.y), float(_C0111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0167.x = float(_TMP93);
    _TMP93 = dot(vec3(float(_A0111.x), float(_A0111.y), float(_A0111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0167.y = float(_TMP93);
    _TMP93 = dot(vec3(float(_G0111.x), float(_G0111.y), float(_G0111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0167.z = float(_TMP93);
    _TMP93 = dot(vec3(float(_I0111.x), float(_I0111.y), float(_I0111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0167.w = float(_TMP93);
    _c0111 = vec4(float(_r0167.x), float(_r0167.y), float(_r0167.z), float(_r0167.w));
    _TMP93 = dot(vec3(float(_E0111.x), float(_E0111.y), float(_E0111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0177.x = float(_TMP93);
    _TMP93 = dot(vec3(float(_E0111.x), float(_E0111.y), float(_E0111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0177.y = float(_TMP93);
    _TMP93 = dot(vec3(float(_E0111.x), float(_E0111.y), float(_E0111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0177.z = float(_TMP93);
    _TMP93 = dot(vec3(float(_E0111.x), float(_E0111.y), float(_E0111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0177.w = float(_TMP93);
    _e0111 = vec4(float(_r0177.x), float(_r0177.y), float(_r0177.z), float(_r0177.w));
    _TMP93 = dot(vec3(float(_I40111.x), float(_I40111.y), float(_I40111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0187.x = float(_TMP93);
    _TMP93 = dot(vec3(float(_C10111.x), float(_C10111.y), float(_C10111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0187.y = float(_TMP93);
    _TMP93 = dot(vec3(float(_A00111.x), float(_A00111.y), float(_A00111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0187.z = float(_TMP93);
    _TMP93 = dot(vec3(float(_G50111.x), float(_G50111.y), float(_G50111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0187.w = float(_TMP93);
    _i40111 = vec4(float(_r0187.x), float(_r0187.y), float(_r0187.z), float(_r0187.w));
    _TMP93 = dot(vec3(float(_I50111.x), float(_I50111.y), float(_I50111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0197.x = float(_TMP93);
    _TMP93 = dot(vec3(float(_C40111.x), float(_C40111.y), float(_C40111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0197.y = float(_TMP93);
    _TMP93 = dot(vec3(float(_A10111.x), float(_A10111.y), float(_A10111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0197.z = float(_TMP93);
    _TMP93 = dot(vec3(float(_G00111.x), float(_G00111.y), float(_G00111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0197.w = float(_TMP93);
    _i50111 = vec4(float(_r0197.x), float(_r0197.y), float(_r0197.z), float(_r0197.w));
    _TMP93 = dot(vec3(float(_H50111.x), float(_H50111.y), float(_H50111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0207.x = float(_TMP93);
    _TMP93 = dot(vec3(float(_F40111.x), float(_F40111.y), float(_F40111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0207.y = float(_TMP93);
    _TMP93 = dot(vec3(float(_B10111.x), float(_B10111.y), float(_B10111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0207.z = float(_TMP93);
    _TMP93 = dot(vec3(float(_D00111.x), float(_D00111.y), float(_D00111.z)), vec3( 1.43593750E+01, 2.81718750E+01, 5.47265625E+00));
    _r0207.w = float(_TMP93);
    _h50111 = vec4(float(_r0207.x), float(_r0207.y), float(_r0207.z), float(_r0207.w));
    _fx0111 = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp0111.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp0111.x;
    _fx_left0111 = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp0111.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp0111.x;
    _fx_up0111 = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp0111.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp0111.x;
    _a0221 = _e0111 - _b0111;
    _TMP218 = abs(_a0221);
    _TMP27 = bvec4(_TMP218.x < 2.00000000E+00, _TMP218.y < 2.00000000E+00, _TMP218.z < 2.00000000E+00, _TMP218.w < 2.00000000E+00);
    _a0227 = _e0111 - _b0111.yzwx;
    _TMP224 = abs(_a0227);
    _TMP28 = bvec4(_TMP224.x < 2.00000000E+00, _TMP224.y < 2.00000000E+00, _TMP224.z < 2.00000000E+00, _TMP224.w < 2.00000000E+00);
    _a0233 = _e0111 - _c0111.yzwx;
    _TMP230 = abs(_a0233);
    _TMP29 = bvec4(_TMP230.x < 2.00000000E+00, _TMP230.y < 2.00000000E+00, _TMP230.z < 2.00000000E+00, _TMP230.w < 2.00000000E+00);
    _a0239 = _b0111.wxyz - _h50111.yzwx;
    _TMP236 = abs(_a0239);
    _TMP30 = bvec4(_TMP236.x < 2.00000000E+00, _TMP236.y < 2.00000000E+00, _TMP236.z < 2.00000000E+00, _TMP236.w < 2.00000000E+00);
    _a0245 = _b0111.wxyz - _c0111;
    _TMP242 = abs(_a0245);
    _TMP31 = bvec4(_TMP242.x < 2.00000000E+00, _TMP242.y < 2.00000000E+00, _TMP242.z < 2.00000000E+00, _TMP242.w < 2.00000000E+00);
    _a0251 = _b0111.zwxy - _h50111;
    _TMP248 = abs(_a0251);
    _TMP32 = bvec4(_TMP248.x < 2.00000000E+00, _TMP248.y < 2.00000000E+00, _TMP248.z < 2.00000000E+00, _TMP248.w < 2.00000000E+00);
    _a0257 = _b0111.zwxy - _c0111.zwxy;
    _TMP254 = abs(_a0257);
    _TMP33 = bvec4(_TMP254.x < 2.00000000E+00, _TMP254.y < 2.00000000E+00, _TMP254.z < 2.00000000E+00, _TMP254.w < 2.00000000E+00);
    _a0263 = _b0111.wxyz - _b0111;
    _TMP260 = abs(_a0263);
    _TMP34 = bvec4(_TMP260.x < 1.50000000E+01, _TMP260.y < 1.50000000E+01, _TMP260.z < 1.50000000E+01, _TMP260.w < 1.50000000E+01);
    _a0269 = _b0111.wxyz - _c0111;
    _TMP266 = abs(_a0269);
    _TMP35 = bvec4(_TMP266.x < 1.50000000E+01, _TMP266.y < 1.50000000E+01, _TMP266.z < 1.50000000E+01, _TMP266.w < 1.50000000E+01);
    _a0275 = _b0111.zwxy - _b0111.yzwx;
    _TMP272 = abs(_a0275);
    _TMP36 = bvec4(_TMP272.x < 1.50000000E+01, _TMP272.y < 1.50000000E+01, _TMP272.z < 1.50000000E+01, _TMP272.w < 1.50000000E+01);
    _a0281 = _b0111.zwxy - _c0111.zwxy;
    _TMP278 = abs(_a0281);
    _TMP37 = bvec4(_TMP278.x < 1.50000000E+01, _TMP278.y < 1.50000000E+01, _TMP278.z < 1.50000000E+01, _TMP278.w < 1.50000000E+01);
    _a0287 = _e0111 - _c0111.wxyz;
    _TMP284 = abs(_a0287);
    _TMP38 = bvec4(_TMP284.x < 1.50000000E+01, _TMP284.y < 1.50000000E+01, _TMP284.z < 1.50000000E+01, _TMP284.w < 1.50000000E+01);
    _a0293 = _b0111.wxyz - _h50111.yzwx;
    _TMP290 = abs(_a0293);
    _TMP39 = bvec4(_TMP290.x < 1.50000000E+01, _TMP290.y < 1.50000000E+01, _TMP290.z < 1.50000000E+01, _TMP290.w < 1.50000000E+01);
    _a0299 = _b0111.wxyz - _i40111;
    _TMP296 = abs(_a0299);
    _TMP40 = bvec4(_TMP296.x < 1.50000000E+01, _TMP296.y < 1.50000000E+01, _TMP296.z < 1.50000000E+01, _TMP296.w < 1.50000000E+01);
    _a0305 = _b0111.zwxy - _h50111;
    _TMP302 = abs(_a0305);
    _TMP41 = bvec4(_TMP302.x < 1.50000000E+01, _TMP302.y < 1.50000000E+01, _TMP302.z < 1.50000000E+01, _TMP302.w < 1.50000000E+01);
    _a0311 = _b0111.zwxy - _i50111;
    _TMP308 = abs(_a0311);
    _TMP42 = bvec4(_TMP308.x < 1.50000000E+01, _TMP308.y < 1.50000000E+01, _TMP308.z < 1.50000000E+01, _TMP308.w < 1.50000000E+01);
    _a0317 = _e0111 - _c0111.zwxy;
    _TMP314 = abs(_a0317);
    _TMP43 = bvec4(_TMP314.x < 1.50000000E+01, _TMP314.y < 1.50000000E+01, _TMP314.z < 1.50000000E+01, _TMP314.w < 1.50000000E+01);
    _a0323 = _e0111 - _c0111;
    _TMP320 = abs(_a0323);
    _TMP44 = bvec4(_TMP320.x < 1.50000000E+01, _TMP320.y < 1.50000000E+01, _TMP320.z < 1.50000000E+01, _TMP320.w < 1.50000000E+01);
    _interp_restriction_lv10111 = bvec4(_e0111.x != _b0111.w && _e0111.x != _b0111.z && (_TMP27.x || _TMP28.x || !_TMP29.x) && (_TMP30.x || _TMP31.x || _TMP32.x || _TMP33.x) && (!_TMP34.x && !_TMP35.x || !_TMP36.x && !_TMP37.x || _TMP38.x && (!_TMP39.x && !_TMP40.x || !_TMP41.x && !_TMP42.x) || _TMP43.x || _TMP44.x), _e0111.y != _b0111.x && _e0111.y != _b0111.w && (_TMP27.y || _TMP28.y || !_TMP29.y) && (_TMP30.y || _TMP31.y || _TMP32.y || _TMP33.y) && (!_TMP34.y && !_TMP35.y || !_TMP36.y && !_TMP37.y || _TMP38.y && (!_TMP39.y && !_TMP40.y || !_TMP41.y && !_TMP42.y) || _TMP43.y || _TMP44.y), _e0111.z != _b0111.y && _e0111.z != _b0111.x && (_TMP27.z || _TMP28.z || !_TMP29.z) && (_TMP30.z || _TMP31.z || _TMP32.z || _TMP33.z) && (!_TMP34.z && !_TMP35.z || !_TMP36.z && !_TMP37.z || _TMP38.z && (!_TMP39.z && !_TMP40.z || !_TMP41.z && !_TMP42.z) || _TMP43.z || _TMP44.z), _e0111.w != _b0111.z && _e0111.w != _b0111.y && (_TMP27.w || _TMP28.w || !_TMP29.w) && (_TMP30.w || _TMP31.w || _TMP32.w || _TMP33.w) && (!_TMP34.w && !_TMP35.w || !_TMP36.w && !_TMP37.w || _TMP38.w && (!_TMP39.w && !_TMP40.w || !_TMP41.w && !_TMP42.w) || _TMP43.w || _TMP44.w));
    _interp_restriction_lv2_left0111 = bvec4(_e0111.x != _c0111.z && _b0111.y != _c0111.z, _e0111.y != _c0111.w && _b0111.z != _c0111.w, _e0111.z != _c0111.x && _b0111.w != _c0111.x, _e0111.w != _c0111.y && _b0111.x != _c0111.y);
    _interp_restriction_lv2_up0111 = bvec4(_e0111.x != _c0111.x && _b0111.x != _c0111.x, _e0111.y != _c0111.y && _b0111.y != _c0111.y, _e0111.z != _c0111.z && _b0111.z != _c0111.z, _e0111.w != _c0111.w && _b0111.w != _c0111.w);
    _x0327 = (_fx0111 - vec4( 1.10000002E+00, 9.99999940E-02, -8.99999976E-01, 9.99999940E-02))/vec4( 7.99999952E-01, 7.99999952E-01, 7.99999952E-01, 7.99999952E-01);
    _TMP96 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0327);
    _TMP328 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP96);
    _fx450111 = _TMP328*_TMP328*(3.00000000E+00 - 2.00000000E+00*_TMP328);
    _x0337 = (_fx_left0111 - vec4( 6.00000024E-01, 6.00000024E-01, -8.99999976E-01, -4.00000006E-01))/vec4( 7.99999952E-01, 7.99999952E-01, 7.99999952E-01, 8.00000012E-01);
    _TMP96 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0337);
    _TMP338 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP96);
    _fx300111 = _TMP338*_TMP338*(3.00000000E+00 - 2.00000000E+00*_TMP338);
    _x0347 = (_fx_up0111 - vec4( 1.60000002E+00, -4.00000006E-01, -1.39999998E+00, 9.99999940E-02))/vec4( 8.00000072E-01, 8.00000012E-01, 7.99999952E-01, 7.99999952E-01);
    _TMP96 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0347);
    _TMP348 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP96);
    _fx600111 = _TMP348*_TMP348*(3.00000000E+00 - 2.00000000E+00*_TMP348);
    _a0359 = _e0111 - _c0111;
    _TMP356 = abs(_a0359);
    _a0363 = _e0111 - _c0111.zwxy;
    _TMP360 = abs(_a0363);
    _a0367 = _c0111.wxyz - _h50111;
    _TMP364 = abs(_a0367);
    _a0371 = _c0111.wxyz - _h50111.yzwx;
    _TMP368 = abs(_a0371);
    _a0375 = _b0111.zwxy - _b0111.wxyz;
    _TMP372 = abs(_a0375);
    _TMP45 = _TMP356 + _TMP360 + _TMP364 + _TMP368 + 4.00000000E+00*_TMP372;
    _a0381 = _b0111.zwxy - _b0111.yzwx;
    _TMP378 = abs(_a0381);
    _a0385 = _b0111.zwxy - _i50111;
    _TMP382 = abs(_a0385);
    _a0389 = _b0111.wxyz - _i40111;
    _TMP386 = abs(_a0389);
    _a0393 = _b0111.wxyz - _b0111;
    _TMP390 = abs(_a0393);
    _a0397 = _e0111 - _c0111.wxyz;
    _TMP394 = abs(_a0397);
    _TMP46 = _TMP378 + _TMP382 + _TMP386 + _TMP390 + 4.00000000E+00*_TMP394;
    _edr0111 = bvec4((_TMP45 + 3.50000000E+00).x < _TMP46.x && _interp_restriction_lv10111.x, (_TMP45 + 3.50000000E+00).y < _TMP46.y && _interp_restriction_lv10111.y, (_TMP45 + 3.50000000E+00).z < _TMP46.z && _interp_restriction_lv10111.z, (_TMP45 + 3.50000000E+00).w < _TMP46.w && _interp_restriction_lv10111.w);
    _a0401 = _b0111.wxyz - _c0111.zwxy;
    _TMP398 = abs(_a0401);
    _a0405 = _b0111.zwxy - _c0111;
    _TMP402 = abs(_a0405);
    _edr_left0111 = bvec4((2.00000000E+00*_TMP398).x <= _TMP402.x && _interp_restriction_lv2_left0111.x, (2.00000000E+00*_TMP398).y <= _TMP402.y && _interp_restriction_lv2_left0111.y, (2.00000000E+00*_TMP398).z <= _TMP402.z && _interp_restriction_lv2_left0111.z, (2.00000000E+00*_TMP398).w <= _TMP402.w && _interp_restriction_lv2_left0111.w);
    _a0409 = _b0111.wxyz - _c0111.zwxy;
    _TMP406 = abs(_a0409);
    _a0413 = _b0111.zwxy - _c0111;
    _TMP410 = abs(_a0413);
    _edr_up0111 = bvec4(_TMP406.x >= (2.00000000E+00*_TMP410).x && _interp_restriction_lv2_up0111.x, _TMP406.y >= (2.00000000E+00*_TMP410).y && _interp_restriction_lv2_up0111.y, _TMP406.z >= (2.00000000E+00*_TMP410).z && _interp_restriction_lv2_up0111.z, _TMP406.w >= (2.00000000E+00*_TMP410).w && _interp_restriction_lv2_up0111.w);
    _nc450111 = bvec4(_edr0111.x && bool(_fx450111.x), _edr0111.y && bool(_fx450111.y), _edr0111.z && bool(_fx450111.z), _edr0111.w && bool(_fx450111.w));
    _nc300111 = bvec4(_edr0111.x && _edr_left0111.x && bool(_fx300111.x), _edr0111.y && _edr_left0111.y && bool(_fx300111.y), _edr0111.z && _edr_left0111.z && bool(_fx300111.z), _edr0111.w && _edr_left0111.w && bool(_fx300111.w));
    _nc600111 = bvec4(_edr0111.x && _edr_up0111.x && bool(_fx600111.x), _edr0111.y && _edr_up0111.y && bool(_fx600111.y), _edr0111.z && _edr_up0111.z && bool(_fx600111.z), _edr0111.w && _edr_up0111.w && bool(_fx600111.w));
    _a0417 = _e0111 - _b0111.wxyz;
    _TMP414 = abs(_a0417);
    _a0421 = _e0111 - _b0111.zwxy;
    _TMP418 = abs(_a0421);
    _px0111 = bvec4(_TMP414.x <= _TMP418.x, _TMP414.y <= _TMP418.y, _TMP414.z <= _TMP418.z, _TMP414.w <= _TMP418.w);
    _n10111 = vec3(float(_B10111.x), float(_B10111.y), float(_B10111.z));
    _n20111 = vec3(float(_B0111.x), float(_B0111.y), float(_B0111.z));
    _s0111 = vec3(float(_E0111.x), float(_E0111.y), float(_E0111.z));
    _n30111 = vec3(float(_H0111.x), float(_H0111.y), float(_H0111.z));
    _n40111 = vec3(float(_H50111.x), float(_H50111.y), float(_H50111.z));
    _aa0111 = _n20111 - _n10111;
    _bb0111 = _s0111 - _n20111;
    _cc0111 = _n30111 - _s0111;
    _dd0111 = _n40111 - _n30111;
    _t0111 = (7.00000000E+00*(_bb0111 + _cc0111) - 3.00000000E+00*(_aa0111 + _dd0111))/1.60000000E+01;
    _m0111 = vec3(_s0111.x < 5.00000000E-01 ? (2.00000000E+00*_s0111).x : (2.00000000E+00*(1.00000000E+00 - _s0111)).x, _s0111.y < 5.00000000E-01 ? (2.00000000E+00*_s0111).y : (2.00000000E+00*(1.00000000E+00 - _s0111)).y, _s0111.z < 5.00000000E-01 ? (2.00000000E+00*_s0111).z : (2.00000000E+00*(1.00000000E+00 - _s0111)).z);
    _TMP53 = abs(_bb0111);
    _b0425 = 6.49999976E-01*_TMP53;
    _m0111 = min(_m0111, _b0425);
    _TMP54 = abs(_cc0111);
    _b0429 = 6.49999976E-01*_TMP54;
    _m0111 = min(_m0111, _b0429);
    _a0431 = -_m0111;
    _TMP85 = min(_m0111, _t0111);
    _TMP430 = max(_a0431, _TMP85);
    _s10111 = (2.00000000E+00*_fp0111.y - 1.00000000E+00)*_TMP430 + _s0111;
    _n10111 = vec3(float(_D00111.x), float(_D00111.y), float(_D00111.z));
    _n20111 = vec3(float(_D0111.x), float(_D0111.y), float(_D0111.z));
    _n30111 = vec3(float(_F0111.x), float(_F0111.y), float(_F0111.z));
    _n40111 = vec3(float(_F40111.x), float(_F40111.y), float(_F40111.z));
    _aa0111 = _n20111 - _n10111;
    _bb0111 = _s10111 - _n20111;
    _cc0111 = _n30111 - _s10111;
    _dd0111 = _n40111 - _n30111;
    _t0111 = (7.00000000E+00*(_bb0111 + _cc0111) - 3.00000000E+00*(_aa0111 + _dd0111))/1.60000000E+01;
    _m0111 = vec3(_s10111.x < 5.00000000E-01 ? (2.00000000E+00*_s10111).x : (2.00000000E+00*(1.00000000E+00 - _s10111)).x, _s10111.y < 5.00000000E-01 ? (2.00000000E+00*_s10111).y : (2.00000000E+00*(1.00000000E+00 - _s10111)).y, _s10111.z < 5.00000000E-01 ? (2.00000000E+00*_s10111).z : (2.00000000E+00*(1.00000000E+00 - _s10111)).z);
    _TMP55 = abs(_bb0111);
    _b0439 = 6.49999976E-01*_TMP55;
    _m0111 = min(_m0111, _b0439);
    _TMP56 = abs(_cc0111);
    _b0443 = 6.49999976E-01*_TMP56;
    _m0111 = min(_m0111, _b0443);
    _a0445 = -_m0111;
    _TMP85 = min(_m0111, _t0111);
    _TMP444 = max(_a0445, _TMP85);
    _s00111 = (2.00000000E+00*_fp0111.x - 1.00000000E+00)*_TMP444 + _s10111;
    _nc0111 = bvec4(_nc300111.x || _nc600111.x || _nc450111.x, _nc300111.y || _nc600111.y || _nc450111.y, _nc300111.z || _nc600111.z || _nc450111.z, _nc300111.w || _nc600111.w || _nc450111.w);
    _blend20111 = 0.00000000E+00;
    _blend10111 = 0.00000000E+00;
    _a0451 = vec4(float(_nc450111.x), float(_nc450111.y), float(_nc450111.z), float(_nc450111.w));
    _TMP58 = dot(_a0451, _fx450111);
    _a0453 = vec4(float(_nc300111.x), float(_nc300111.y), float(_nc300111.z), float(_nc300111.w));
    _TMP59 = dot(_a0453, _fx300111);
    _a0455 = vec4(float(_nc600111.x), float(_nc600111.y), float(_nc600111.z), float(_nc600111.w));
    _TMP60 = dot(_a0455, _fx600111);
    _TMP61 = max(vec4(_TMP59, _TMP59, _TMP59, _TMP59), vec4(_TMP60, _TMP60, _TMP60, _TMP60));
    _maximo0111 = max(_TMP61, vec4(_TMP58, _TMP58, _TMP58, _TMP58));
    if (_nc0111.x) { // if begin
        if (_px0111.x) { // if begin
            _TMP62 = _F0111;
        } else {
            _TMP62 = _H0111;
        } // end if
        _pix10111 = _TMP62;
        _blend10111 = _maximo0111.x;
    } else {
        if (_nc0111.y) { // if begin
            if (_px0111.y) { // if begin
                _TMP63 = _B0111;
            } else {
                _TMP63 = _F0111;
            } // end if
            _pix10111 = _TMP63;
            _blend10111 = _maximo0111.y;
        } else {
            if (_nc0111.z) { // if begin
                if (_px0111.z) { // if begin
                    _TMP64 = _D0111;
                } else {
                    _TMP64 = _B0111;
                } // end if
                _pix10111 = _TMP64;
                _blend10111 = _maximo0111.z;
            } else {
                if (_nc0111.w) { // if begin
                    if (_px0111.w) { // if begin
                        _TMP65 = _H0111;
                    } else {
                        _TMP65 = _D0111;
                    } // end if
                    _pix10111 = _TMP65;
                    _blend10111 = _maximo0111.w;
                } // end if
            } // end if
        } // end if
    } // end if
    if (_nc0111.w) { // if begin
        if (_px0111.w) { // if begin
            _TMP66 = _H0111;
        } else {
            _TMP66 = _D0111;
        } // end if
        _pix20111 = _TMP66;
        _blend20111 = _maximo0111.w;
    } else {
        if (_nc0111.z) { // if begin
            if (_px0111.z) { // if begin
                _TMP67 = _D0111;
            } else {
                _TMP67 = _B0111;
            } // end if
            _pix20111 = _TMP67;
            _blend20111 = _maximo0111.z;
        } else {
            if (_nc0111.y) { // if begin
                if (_px0111.y) { // if begin
                    _TMP68 = _B0111;
                } else {
                    _TMP68 = _F0111;
                } // end if
                _pix20111 = _TMP68;
                _blend20111 = _maximo0111.y;
            } else {
                if (_nc0111.x) { // if begin
                    if (_px0111.x) { // if begin
                        _TMP69 = _F0111;
                    } else {
                        _TMP69 = _H0111;
                    } // end if
                    _pix20111 = _TMP69;
                    _blend20111 = _maximo0111.x;
                } // end if
            } // end if
        } // end if
    } // end if
    _b0461 = vec3(float(_pix10111.x), float(_pix10111.y), float(_pix10111.z));
    _TMP70 = _s00111 + _blend10111*(_b0461 - _s00111);
    _res10111 = vec3(float(_TMP70.x), float(_TMP70.y), float(_TMP70.z));
    _b0463 = vec3(float(_pix20111.x), float(_pix20111.y), float(_pix20111.z));
    _TMP71 = _s00111 + _blend20111*(_b0463 - _s00111);
    _res20111 = vec3(float(_TMP71.x), float(_TMP71.y), float(_TMP71.z));
    _a0467 = _E0111 - _res10111;
    _TMP94 = abs(vec3(float(_a0467.x), float(_a0467.y), float(_a0467.z)));
    _df0465 = vec3(float(_TMP94.x), float(_TMP94.y), float(_TMP94.z));
    _TMP72 = _df0465.x + _df0465.y + _df0465.z;
    _a0471 = _E0111 - _res20111;
    _TMP94 = abs(vec3(float(_a0471.x), float(_a0471.y), float(_a0471.z)));
    _df0469 = vec3(float(_TMP94.x), float(_TMP94.y), float(_TMP94.z));
    _TMP73 = _df0469.x + _df0469.y + _df0469.z;
    _TMP74 = float((_TMP73 >= _TMP72));
    _res0111 = _res10111 + _TMP74*(_res20111 - _res10111);
    _TMP95 = pow(float(_res0111.x), 2.40039062E+00);
    _TMP86 = float(_TMP95);
    _TMP95 = pow(float(_res0111.y), 2.40039062E+00);
    _TMP87 = float(_TMP95);
    _TMP95 = pow(float(_res0111.z), 2.40039062E+00);
    _TMP88 = float(_TMP95);
    _TMP75 = vec3(_TMP86, _TMP87, _TMP88);
    _color0111 = vec3(float(_TMP75.x), float(_TMP75.y), float(_TMP75.z));
    _ddy0111 = _fp0111.y - 5.00000000E-01;
    _v_weight_000111 = _ddy0111/5.79999983E-01;
    if (_v_weight_000111 > 1.00000000E+00) { // if begin
        _v_weight_000111 = 1.00000000E+00;
    } // end if
    _v_weight_000111 = 1.00000000E+00 - _v_weight_000111*_v_weight_000111;
    _v_weight_000111 = _v_weight_000111*_v_weight_000111;
    _color0111 = _color0111*vec3(_v_weight_000111, _v_weight_000111, _v_weight_000111);
    if (_ddy0111 > 0.00000000E+00) { // if begin
        _coords100111 = vec3(float(_H0111.x), float(_H0111.y), float(_H0111.z));
        _ddy0111 = 1.00000000E+00 - _ddy0111;
    } else {
        _coords100111 = vec3(float(_B0111.x), float(_B0111.y), float(_B0111.z));
        _ddy0111 = 1.00000000E+00 + _ddy0111;
    } // end if
    _TMP89 = pow(_coords100111.x, 2.40000010E+00);
    _TMP90 = pow(_coords100111.y, 2.40000010E+00);
    _TMP91 = pow(_coords100111.z, 2.40000010E+00);
    _colorNB0111 = vec3(_TMP89, _TMP90, _TMP91);
    _v_weight_100111 = _ddy0111/5.79999983E-01;
    if (_v_weight_100111 > 1.00000000E+00) { // if begin
        _v_weight_100111 = 1.00000000E+00;
    } // end if
    _v_weight_100111 = 1.00000000E+00 - _v_weight_100111*_v_weight_100111;
    _v_weight_100111 = _v_weight_100111*_v_weight_100111;
    _color0111 = _color0111 + _colorNB0111*vec3(_v_weight_100111, _v_weight_100111, _v_weight_100111);
    _color0111 = _color0111*vec3( 1.45000005E+00, 1.45000005E+00, 1.45000005E+00);
    _TMP89 = pow(_color0111.x, 4.54545438E-01);
    _TMP90 = pow(_color0111.y, 4.54545438E-01);
    _TMP91 = pow(_color0111.z, 4.54545438E-01);
    _TMP76 = vec3(_TMP89, _TMP90, _TMP91);
    _TMP92 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _TMP76);
    _TMP500 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP92);
    _ret_0 = vec4(_TMP500.x, _TMP500.y, _TMP500.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
