// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbrz/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbrz/shaders/3xbrz.cg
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
float _TMP83;
vec3 _TMP82;
vec3 _TMP72;
float _TMP81;
vec3 _TMP80;
vec3 _TMP76;
float _TMP79;
vec3 _TMP78;
float _TMP77;
float _TMP75;
vec3 _TMP74;
float _TMP73;
float _TMP71;
vec3 _TMP70;
float _TMP69;
float _TMP104;
float _TMP103;
float _TMP100;
float _TMP101;
float _TMP102;
float _TMP97;
float _TMP98;
float _TMP99;
float _TMP94;
float _TMP95;
float _TMP96;
vec3 _TMP91;
float _TMP105;
bool _TMP90;
bool _TMP89;
bool _TMP88;
bool _TMP87;
bool _TMP86;
bool _TMP85;
bool _TMP84;
int _TMP67;
int _TMP68;
int _TMP55;
int _TMP56;
int _TMP43;
int _TMP44;
int _TMP31;
int _TMP32;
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
vec2 _f0113;
ivec4 _blendResult0113;
float _dist_03_0110113;
float _dist_00_0210113;
bool _dominantGradient10113;
float _dist_04_0010113;
float _dist_05_0310113;
bool _dominantGradient20113;
float _dist_00_0810113;
float _dist_07_0110113;
bool _dominantGradient30113;
float _dist_05_0710113;
float _dist_06_0010113;
bool _dominantGradient40113;
vec3 _dst0113[9];
vec3 _res0113;
vec2 _x0115;
float _TMP158;
float _TMP162;
float _TMP166;
float _TMP170;
float _TMP174;
float _TMP178;
float _TMP182;
float _TMP186;
float _TMP190;
float _TMP194;
vec3 _diff0195;
float _Y0195;
float _Cb0195;
float _Cr0195;
float _a0199;
float _TMP202;
vec3 _diff0203;
float _Y0203;
float _Cb0203;
float _Cr0203;
float _a0207;
float _TMP210;
vec3 _diff0211;
float _Y0211;
float _Cb0211;
float _Cr0211;
float _a0215;
float _TMP218;
vec3 _diff0219;
float _Y0219;
float _Cb0219;
float _Cr0219;
float _a0223;
float _TMP226;
vec3 _diff0227;
float _Y0227;
float _Cb0227;
float _Cr0227;
float _a0231;
float _TMP234;
vec3 _diff0235;
float _Y0235;
float _Cb0235;
float _Cr0235;
float _a0239;
float _TMP242;
vec3 _diff0243;
float _Y0243;
float _Cb0243;
float _Cr0243;
float _a0247;
float _TMP250;
vec3 _diff0251;
float _Y0251;
float _Cb0251;
float _Cr0251;
float _a0255;
float _TMP258;
vec3 _diff0259;
float _Y0259;
float _Cb0259;
float _Cr0259;
float _a0263;
float _TMP266;
vec3 _diff0267;
float _Y0267;
float _Cb0267;
float _Cr0267;
float _a0271;
float _TMP274;
vec3 _diff0275;
float _Y0275;
float _Cb0275;
float _Cr0275;
float _a0279;
float _TMP282;
vec3 _diff0283;
float _Y0283;
float _Cb0283;
float _Cr0283;
float _a0287;
float _TMP290;
vec3 _diff0291;
float _Y0291;
float _Cb0291;
float _Cr0291;
float _a0295;
float _TMP298;
vec3 _diff0299;
float _Y0299;
float _Cb0299;
float _Cr0299;
float _a0303;
float _TMP306;
vec3 _diff0307;
float _Y0307;
float _Cb0307;
float _Cr0307;
float _a0311;
float _TMP314;
vec3 _diff0315;
float _Y0315;
float _Cb0315;
float _Cr0315;
float _a0319;
float _TMP322;
vec3 _diff0323;
float _Y0323;
float _Cb0323;
float _Cr0323;
float _a0327;
float _TMP330;
vec3 _diff0331;
float _Y0331;
float _Cb0331;
float _Cr0331;
float _a0335;
float _TMP338;
vec3 _diff0339;
float _Y0339;
float _Cb0339;
float _Cr0339;
float _a0343;
float _TMP346;
vec3 _diff0347;
float _Y0347;
float _Cb0347;
float _Cr0347;
float _a0351;
float _TMP354;
vec3 _diff0355;
float _Y0355;
float _Cb0355;
float _Cr0355;
float _a0359;
float _TMP362;
vec3 _diff0363;
float _Y0363;
float _Cb0363;
float _Cr0363;
float _a0367;
float _TMP370;
vec3 _diff0371;
float _Y0371;
float _Cb0371;
float _Cr0371;
float _a0375;
float _TMP378;
vec3 _diff0379;
float _Y0379;
float _Cb0379;
float _Cr0379;
float _a0383;
float _TMP386;
vec3 _diff0387;
float _Y0387;
float _Cb0387;
float _Cr0387;
float _a0391;
float _TMP394;
vec3 _diff0395;
float _Y0395;
float _Cb0395;
float _Cr0395;
float _a0399;
float _TMP402;
vec3 _diff0403;
float _Y0403;
float _Cb0403;
float _Cr0403;
float _a0407;
float _TMP410;
vec3 _diff0411;
float _Y0411;
float _Cb0411;
float _Cr0411;
float _a0415;
float _TMP418;
vec3 _diff0419;
float _Y0419;
float _Cb0419;
float _Cr0419;
float _a0423;
float _TMP426;
vec3 _diff0427;
float _Y0427;
float _Cb0427;
float _Cr0427;
float _a0431;
float _TMP434;
vec3 _diff0435;
float _Y0435;
float _Cb0435;
float _Cr0435;
float _a0439;
float _TMP442;
vec3 _diff0443;
float _Y0443;
float _Cb0443;
float _Cr0443;
float _a0447;
float _TMP450;
vec3 _diff0451;
float _Y0451;
float _Cb0451;
float _Cr0451;
float _a0455;
float _TMP458;
vec3 _diff0459;
float _Y0459;
float _Cb0459;
float _Cr0459;
float _a0463;
float _TMP466;
vec3 _diff0467;
float _Y0467;
float _Cb0467;
float _Cr0467;
float _a0471;
float _TMP474;
vec3 _diff0475;
float _Y0475;
float _Cb0475;
float _Cr0475;
float _a0479;
float _TMP482;
vec3 _diff0483;
float _Y0483;
float _Cb0483;
float _Cr0483;
float _a0487;
float _TMP490;
vec3 _diff0491;
float _Y0491;
float _Cb0491;
float _Cr0491;
float _a0495;
float _TMP498;
vec3 _diff0499;
float _Y0499;
float _Cb0499;
float _Cr0499;
float _a0503;
float _TMP506;
vec3 _diff0507;
float _Y0507;
float _Cb0507;
float _Cr0507;
float _a0511;
bool _haveShallowLine0514;
bool _haveSteepLine0514;
bool _needBlend0514;
bool _doLineBlend0514;
vec3 _dst0514[9];
float _TMP515;
float _TMP519;
float _TMP523;
float _TMP527;
float _TMP531;
float _TMP535;
vec3 _diff0536;
float _Y0536;
float _Cb0536;
float _Cr0536;
float _a0540;
float _TMP543;
vec3 _diff0544;
float _Y0544;
float _Cb0544;
float _Cr0544;
float _a0548;
float _TMP553;
vec3 _diff0554;
float _Y0554;
float _Cb0554;
float _Cr0554;
float _a0558;
float _TMP563;
vec3 _diff0564;
float _Y0564;
float _Cb0564;
float _Cr0564;
float _a0568;
float _TMP573;
vec3 _diff0574;
float _Y0574;
float _Cb0574;
float _Cr0574;
float _a0578;
float _TMP583;
vec3 _diff0584;
float _Y0584;
float _Cb0584;
float _Cr0584;
float _a0588;
float _TMP593;
vec3 _diff0594;
float _Y0594;
float _Cb0594;
float _Cr0594;
float _a0598;
float _TMP603;
vec3 _diff0604;
float _Y0604;
float _Cb0604;
float _Cr0604;
float _a0608;
float _TMP613;
vec3 _diff0614;
float _Y0614;
float _Cb0614;
float _Cr0614;
float _a0618;
float _TMP621;
vec3 _diff0622;
float _Y0622;
float _Cb0622;
float _Cr0622;
float _a0626;
float _TMP629;
vec3 _diff0630;
float _Y0630;
float _Cb0630;
float _Cr0630;
float _a0634;
float _t0638;
float _t0640;
float _t0642;
float _t0644;
float _t0646;
bool _haveShallowLine0647;
bool _haveSteepLine0647;
bool _needBlend0647;
bool _doLineBlend0647;
vec3 _dst0647[9];
float _TMP648;
float _TMP652;
float _TMP656;
float _TMP660;
float _TMP664;
float _TMP668;
vec3 _diff0669;
float _Y0669;
float _Cb0669;
float _Cr0669;
float _a0673;
float _TMP676;
vec3 _diff0677;
float _Y0677;
float _Cb0677;
float _Cr0677;
float _a0681;
float _TMP686;
vec3 _diff0687;
float _Y0687;
float _Cb0687;
float _Cr0687;
float _a0691;
float _TMP696;
vec3 _diff0697;
float _Y0697;
float _Cb0697;
float _Cr0697;
float _a0701;
float _TMP706;
vec3 _diff0707;
float _Y0707;
float _Cb0707;
float _Cr0707;
float _a0711;
float _TMP716;
vec3 _diff0717;
float _Y0717;
float _Cb0717;
float _Cr0717;
float _a0721;
float _TMP726;
vec3 _diff0727;
float _Y0727;
float _Cb0727;
float _Cr0727;
float _a0731;
float _TMP736;
vec3 _diff0737;
float _Y0737;
float _Cb0737;
float _Cr0737;
float _a0741;
float _TMP746;
vec3 _diff0747;
float _Y0747;
float _Cb0747;
float _Cr0747;
float _a0751;
float _TMP754;
vec3 _diff0755;
float _Y0755;
float _Cb0755;
float _Cr0755;
float _a0759;
float _TMP762;
vec3 _diff0763;
float _Y0763;
float _Cb0763;
float _Cr0763;
float _a0767;
float _t0771;
float _t0773;
float _t0775;
float _t0777;
float _t0779;
bool _haveShallowLine0780;
bool _haveSteepLine0780;
bool _needBlend0780;
bool _doLineBlend0780;
vec3 _dst0780[9];
float _TMP781;
float _TMP785;
float _TMP789;
float _TMP793;
float _TMP797;
float _TMP801;
vec3 _diff0802;
float _Y0802;
float _Cb0802;
float _Cr0802;
float _a0806;
float _TMP809;
vec3 _diff0810;
float _Y0810;
float _Cb0810;
float _Cr0810;
float _a0814;
float _TMP819;
vec3 _diff0820;
float _Y0820;
float _Cb0820;
float _Cr0820;
float _a0824;
float _TMP829;
vec3 _diff0830;
float _Y0830;
float _Cb0830;
float _Cr0830;
float _a0834;
float _TMP839;
vec3 _diff0840;
float _Y0840;
float _Cb0840;
float _Cr0840;
float _a0844;
float _TMP849;
vec3 _diff0850;
float _Y0850;
float _Cb0850;
float _Cr0850;
float _a0854;
float _TMP859;
vec3 _diff0860;
float _Y0860;
float _Cb0860;
float _Cr0860;
float _a0864;
float _TMP869;
vec3 _diff0870;
float _Y0870;
float _Cb0870;
float _Cr0870;
float _a0874;
float _TMP879;
vec3 _diff0880;
float _Y0880;
float _Cb0880;
float _Cr0880;
float _a0884;
float _TMP887;
vec3 _diff0888;
float _Y0888;
float _Cb0888;
float _Cr0888;
float _a0892;
float _TMP895;
vec3 _diff0896;
float _Y0896;
float _Cb0896;
float _Cr0896;
float _a0900;
float _t0904;
float _t0906;
float _t0908;
float _t0910;
float _t0912;
bool _haveShallowLine0913;
bool _haveSteepLine0913;
bool _needBlend0913;
bool _doLineBlend0913;
vec3 _dst0913[9];
float _TMP914;
float _TMP918;
float _TMP922;
float _TMP926;
float _TMP930;
float _TMP934;
vec3 _diff0935;
float _Y0935;
float _Cb0935;
float _Cr0935;
float _a0939;
float _TMP942;
vec3 _diff0943;
float _Y0943;
float _Cb0943;
float _Cr0943;
float _a0947;
float _TMP952;
vec3 _diff0953;
float _Y0953;
float _Cb0953;
float _Cr0953;
float _a0957;
float _TMP962;
vec3 _diff0963;
float _Y0963;
float _Cb0963;
float _Cr0963;
float _a0967;
float _TMP972;
vec3 _diff0973;
float _Y0973;
float _Cb0973;
float _Cr0973;
float _a0977;
float _TMP982;
vec3 _diff0983;
float _Y0983;
float _Cb0983;
float _Cr0983;
float _a0987;
float _TMP992;
vec3 _diff0993;
float _Y0993;
float _Cb0993;
float _Cr0993;
float _a0997;
float _TMP1002;
vec3 _diff1003;
float _Y1003;
float _Cb1003;
float _Cr1003;
float _a1007;
float _TMP1012;
vec3 _diff1013;
float _Y1013;
float _Cb1013;
float _Cr1013;
float _a1017;
float _TMP1020;
vec3 _diff1021;
float _Y1021;
float _Cb1021;
float _Cr1021;
float _a1025;
float _TMP1028;
vec3 _diff1029;
float _Y1029;
float _Cb1029;
float _Cr1029;
float _a1033;
float _t1037;
float _t1039;
float _t1041;
float _t1043;
float _t1045;
bool _TMP1046;
bvec4 _a1049;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0115 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _f0113 = fract(_x0115);
    _TMP0 = texture2D(_decal, gl_TexCoord[1].xw);
    _TMP1 = texture2D(_decal, gl_TexCoord[1].yw);
    _TMP2 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP3 = texture2D(_decal, gl_TexCoord[2].xw);
    _TMP4 = texture2D(_decal, gl_TexCoord[2].yw);
    _TMP5 = texture2D(_decal, gl_TexCoord[2].zw);
    _TMP6 = texture2D(_decal, gl_TexCoord[3].xw);
    _TMP7 = texture2D(_decal, gl_TexCoord[3].yw);
    _TMP8 = texture2D(_decal, gl_TexCoord[3].zw);
    _TMP9 = texture2D(_decal, gl_TexCoord[4].xw);
    _TMP10 = texture2D(_decal, gl_TexCoord[4].yw);
    _TMP11 = texture2D(_decal, gl_TexCoord[4].zw);
    _TMP12 = texture2D(_decal, gl_TexCoord[5].xw);
    _TMP13 = texture2D(_decal, gl_TexCoord[5].yw);
    _TMP14 = texture2D(_decal, gl_TexCoord[5].zw);
    _TMP15 = texture2D(_decal, gl_TexCoord[6].xy);
    _TMP16 = texture2D(_decal, gl_TexCoord[6].xz);
    _TMP17 = texture2D(_decal, gl_TexCoord[6].xw);
    _TMP18 = texture2D(_decal, gl_TexCoord[7].xy);
    _TMP19 = texture2D(_decal, gl_TexCoord[7].xz);
    _TMP20 = texture2D(_decal, gl_TexCoord[7].xw);
    _TMP158 = dot(_TMP7.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP162 = dot(_TMP8.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP166 = dot(_TMP11.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP170 = dot(_TMP10.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP174 = dot(_TMP9.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP178 = dot(_TMP6.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP182 = dot(_TMP3.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP186 = dot(_TMP4.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP190 = dot(_TMP5.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _blendResult0113 = ivec4(0, 0, 0, 0);
    if (!(_TMP158 == _TMP162 && _TMP170 == _TMP166 || _TMP158 == _TMP170 && _TMP162 == _TMP166)) { // if begin
        _diff0195 = _TMP9.xyz - _TMP7.xyz;
        _Y0195 = dot(_diff0195, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0195 = 5.31519055E-01*(_diff0195.z - _Y0195);
        _Cr0195 = 6.78149998E-01*(_diff0195.x - _Y0195);
        _a0199 = _Y0195*_Y0195 + _Cb0195*_Cb0195 + _Cr0195*_Cr0195;
        _TMP105 = inversesqrt(_a0199);
        _TMP194 = 1.00000000E+00/_TMP105;
        _diff0203 = _TMP7.xyz - _TMP5.xyz;
        _Y0203 = dot(_diff0203, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0203 = 5.31519055E-01*(_diff0203.z - _Y0203);
        _Cr0203 = 6.78149998E-01*(_diff0203.x - _Y0203);
        _a0207 = _Y0203*_Y0203 + _Cb0203*_Cb0203 + _Cr0203*_Cr0203;
        _TMP105 = inversesqrt(_a0207);
        _TMP202 = 1.00000000E+00/_TMP105;
        _diff0211 = _TMP13.xyz - _TMP11.xyz;
        _Y0211 = dot(_diff0211, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0211 = 5.31519055E-01*(_diff0211.z - _Y0211);
        _Cr0211 = 6.78149998E-01*(_diff0211.x - _Y0211);
        _a0215 = _Y0211*_Y0211 + _Cb0211*_Cb0211 + _Cr0211*_Cr0211;
        _TMP105 = inversesqrt(_a0215);
        _TMP210 = 1.00000000E+00/_TMP105;
        _diff0219 = _TMP11.xyz - _TMP19.xyz;
        _Y0219 = dot(_diff0219, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0219 = 5.31519055E-01*(_diff0219.z - _Y0219);
        _Cr0219 = 6.78149998E-01*(_diff0219.x - _Y0219);
        _a0223 = _Y0219*_Y0219 + _Cb0219*_Cb0219 + _Cr0219*_Cr0219;
        _TMP105 = inversesqrt(_a0223);
        _TMP218 = 1.00000000E+00/_TMP105;
        _diff0227 = _TMP10.xyz - _TMP8.xyz;
        _Y0227 = dot(_diff0227, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0227 = 5.31519055E-01*(_diff0227.z - _Y0227);
        _Cr0227 = 6.78149998E-01*(_diff0227.x - _Y0227);
        _a0231 = _Y0227*_Y0227 + _Cb0227*_Cb0227 + _Cr0227*_Cr0227;
        _TMP105 = inversesqrt(_a0231);
        _TMP226 = 1.00000000E+00/_TMP105;
        _dist_03_0110113 = _TMP194 + _TMP202 + _TMP210 + _TMP218 + 4.00000000E+00*_TMP226;
        _diff0235 = _TMP6.xyz - _TMP10.xyz;
        _Y0235 = dot(_diff0235, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0235 = 5.31519055E-01*(_diff0235.z - _Y0235);
        _Cr0235 = 6.78149998E-01*(_diff0235.x - _Y0235);
        _a0239 = _Y0235*_Y0235 + _Cb0235*_Cb0235 + _Cr0235*_Cr0235;
        _TMP105 = inversesqrt(_a0239);
        _TMP234 = 1.00000000E+00/_TMP105;
        _diff0243 = _TMP10.xyz - _TMP14.xyz;
        _Y0243 = dot(_diff0243, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0243 = 5.31519055E-01*(_diff0243.z - _Y0243);
        _Cr0243 = 6.78149998E-01*(_diff0243.x - _Y0243);
        _a0247 = _Y0243*_Y0243 + _Cb0243*_Cb0243 + _Cr0243*_Cr0243;
        _TMP105 = inversesqrt(_a0247);
        _TMP242 = 1.00000000E+00/_TMP105;
        _diff0251 = _TMP4.xyz - _TMP8.xyz;
        _Y0251 = dot(_diff0251, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0251 = 5.31519055E-01*(_diff0251.z - _Y0251);
        _Cr0251 = 6.78149998E-01*(_diff0251.x - _Y0251);
        _a0255 = _Y0251*_Y0251 + _Cb0251*_Cb0251 + _Cr0251*_Cr0251;
        _TMP105 = inversesqrt(_a0255);
        _TMP250 = 1.00000000E+00/_TMP105;
        _diff0259 = _TMP8.xyz - _TMP20.xyz;
        _Y0259 = dot(_diff0259, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0259 = 5.31519055E-01*(_diff0259.z - _Y0259);
        _Cr0259 = 6.78149998E-01*(_diff0259.x - _Y0259);
        _a0263 = _Y0259*_Y0259 + _Cb0259*_Cb0259 + _Cr0259*_Cr0259;
        _TMP105 = inversesqrt(_a0263);
        _TMP258 = 1.00000000E+00/_TMP105;
        _diff0267 = _TMP7.xyz - _TMP11.xyz;
        _Y0267 = dot(_diff0267, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0267 = 5.31519055E-01*(_diff0267.z - _Y0267);
        _Cr0267 = 6.78149998E-01*(_diff0267.x - _Y0267);
        _a0271 = _Y0267*_Y0267 + _Cb0267*_Cb0267 + _Cr0267*_Cr0267;
        _TMP105 = inversesqrt(_a0271);
        _TMP266 = 1.00000000E+00/_TMP105;
        _dist_00_0210113 = _TMP234 + _TMP242 + _TMP250 + _TMP258 + 4.00000000E+00*_TMP266;
        _dominantGradient10113 = 3.59999990E+00*_dist_03_0110113 < _dist_00_0210113;
        if (_dist_03_0110113 < _dist_00_0210113 && _TMP158 != _TMP162 && _TMP158 != _TMP170) { // if begin
            if (_dominantGradient10113) { // if begin
                _TMP32 = 2;
            } else {
                _TMP32 = 1;
            } // end if
            _TMP31 = _TMP32;
        } else {
            _TMP31 = 0;
        } // end if
        _blendResult0113.z = _TMP31;
    } // end if
    if (!(_TMP178 == _TMP158 && _TMP174 == _TMP170 || _TMP178 == _TMP174 && _TMP158 == _TMP170)) { // if begin
        _diff0275 = _TMP17.xyz - _TMP6.xyz;
        _Y0275 = dot(_diff0275, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0275 = 5.31519055E-01*(_diff0275.z - _Y0275);
        _Cr0275 = 6.78149998E-01*(_diff0275.x - _Y0275);
        _a0279 = _Y0275*_Y0275 + _Cb0275*_Cb0275 + _Cr0275*_Cr0275;
        _TMP105 = inversesqrt(_a0279);
        _TMP274 = 1.00000000E+00/_TMP105;
        _diff0283 = _TMP6.xyz - _TMP4.xyz;
        _Y0283 = dot(_diff0283, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0283 = 5.31519055E-01*(_diff0283.z - _Y0283);
        _Cr0283 = 6.78149998E-01*(_diff0283.x - _Y0283);
        _a0287 = _Y0283*_Y0283 + _Cb0283*_Cb0283 + _Cr0283*_Cr0283;
        _TMP105 = inversesqrt(_a0287);
        _TMP282 = 1.00000000E+00/_TMP105;
        _diff0291 = _TMP12.xyz - _TMP10.xyz;
        _Y0291 = dot(_diff0291, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0291 = 5.31519055E-01*(_diff0291.z - _Y0291);
        _Cr0291 = 6.78149998E-01*(_diff0291.x - _Y0291);
        _a0295 = _Y0291*_Y0291 + _Cb0291*_Cb0291 + _Cr0291*_Cr0291;
        _TMP105 = inversesqrt(_a0295);
        _TMP290 = 1.00000000E+00/_TMP105;
        _diff0299 = _TMP10.xyz - _TMP8.xyz;
        _Y0299 = dot(_diff0299, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0299 = 5.31519055E-01*(_diff0299.z - _Y0299);
        _Cr0299 = 6.78149998E-01*(_diff0299.x - _Y0299);
        _a0303 = _Y0299*_Y0299 + _Cb0299*_Cb0299 + _Cr0299*_Cr0299;
        _TMP105 = inversesqrt(_a0303);
        _TMP298 = 1.00000000E+00/_TMP105;
        _diff0307 = _TMP9.xyz - _TMP7.xyz;
        _Y0307 = dot(_diff0307, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0307 = 5.31519055E-01*(_diff0307.z - _Y0307);
        _Cr0307 = 6.78149998E-01*(_diff0307.x - _Y0307);
        _a0311 = _Y0307*_Y0307 + _Cb0307*_Cb0307 + _Cr0307*_Cr0307;
        _TMP105 = inversesqrt(_a0311);
        _TMP306 = 1.00000000E+00/_TMP105;
        _dist_04_0010113 = _TMP274 + _TMP282 + _TMP290 + _TMP298 + 4.00000000E+00*_TMP306;
        _diff0315 = _TMP16.xyz - _TMP9.xyz;
        _Y0315 = dot(_diff0315, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0315 = 5.31519055E-01*(_diff0315.z - _Y0315);
        _Cr0315 = 6.78149998E-01*(_diff0315.x - _Y0315);
        _a0319 = _Y0315*_Y0315 + _Cb0315*_Cb0315 + _Cr0315*_Cr0315;
        _TMP105 = inversesqrt(_a0319);
        _TMP314 = 1.00000000E+00/_TMP105;
        _diff0323 = _TMP9.xyz - _TMP13.xyz;
        _Y0323 = dot(_diff0323, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0323 = 5.31519055E-01*(_diff0323.z - _Y0323);
        _Cr0323 = 6.78149998E-01*(_diff0323.x - _Y0323);
        _a0327 = _Y0323*_Y0323 + _Cb0323*_Cb0323 + _Cr0323*_Cr0323;
        _TMP105 = inversesqrt(_a0327);
        _TMP322 = 1.00000000E+00/_TMP105;
        _diff0331 = _TMP3.xyz - _TMP7.xyz;
        _Y0331 = dot(_diff0331, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0331 = 5.31519055E-01*(_diff0331.z - _Y0331);
        _Cr0331 = 6.78149998E-01*(_diff0331.x - _Y0331);
        _a0335 = _Y0331*_Y0331 + _Cb0331*_Cb0331 + _Cr0331*_Cr0331;
        _TMP105 = inversesqrt(_a0335);
        _TMP330 = 1.00000000E+00/_TMP105;
        _diff0339 = _TMP7.xyz - _TMP11.xyz;
        _Y0339 = dot(_diff0339, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0339 = 5.31519055E-01*(_diff0339.z - _Y0339);
        _Cr0339 = 6.78149998E-01*(_diff0339.x - _Y0339);
        _a0343 = _Y0339*_Y0339 + _Cb0339*_Cb0339 + _Cr0339*_Cr0339;
        _TMP105 = inversesqrt(_a0343);
        _TMP338 = 1.00000000E+00/_TMP105;
        _diff0347 = _TMP6.xyz - _TMP10.xyz;
        _Y0347 = dot(_diff0347, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0347 = 5.31519055E-01*(_diff0347.z - _Y0347);
        _Cr0347 = 6.78149998E-01*(_diff0347.x - _Y0347);
        _a0351 = _Y0347*_Y0347 + _Cb0347*_Cb0347 + _Cr0347*_Cr0347;
        _TMP105 = inversesqrt(_a0351);
        _TMP346 = 1.00000000E+00/_TMP105;
        _dist_05_0310113 = _TMP314 + _TMP322 + _TMP330 + _TMP338 + 4.00000000E+00*_TMP346;
        _dominantGradient20113 = 3.59999990E+00*_dist_05_0310113 < _dist_04_0010113;
        if (_dist_04_0010113 > _dist_05_0310113 && _TMP158 != _TMP178 && _TMP158 != _TMP170) { // if begin
            if (_dominantGradient20113) { // if begin
                _TMP44 = 2;
            } else {
                _TMP44 = 1;
            } // end if
            _TMP43 = _TMP44;
        } else {
            _TMP43 = 0;
        } // end if
        _blendResult0113.w = _TMP43;
    } // end if
    if (!(_TMP186 == _TMP190 && _TMP158 == _TMP162 || _TMP186 == _TMP158 && _TMP190 == _TMP162)) { // if begin
        _diff0355 = _TMP6.xyz - _TMP4.xyz;
        _Y0355 = dot(_diff0355, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0355 = 5.31519055E-01*(_diff0355.z - _Y0355);
        _Cr0355 = 6.78149998E-01*(_diff0355.x - _Y0355);
        _a0359 = _Y0355*_Y0355 + _Cb0355*_Cb0355 + _Cr0355*_Cr0355;
        _TMP105 = inversesqrt(_a0359);
        _TMP354 = 1.00000000E+00/_TMP105;
        _diff0363 = _TMP4.xyz - _TMP2.xyz;
        _Y0363 = dot(_diff0363, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0363 = 5.31519055E-01*(_diff0363.z - _Y0363);
        _Cr0363 = 6.78149998E-01*(_diff0363.x - _Y0363);
        _a0367 = _Y0363*_Y0363 + _Cb0363*_Cb0363 + _Cr0363*_Cr0363;
        _TMP105 = inversesqrt(_a0367);
        _TMP362 = 1.00000000E+00/_TMP105;
        _diff0371 = _TMP10.xyz - _TMP8.xyz;
        _Y0371 = dot(_diff0371, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0371 = 5.31519055E-01*(_diff0371.z - _Y0371);
        _Cr0371 = 6.78149998E-01*(_diff0371.x - _Y0371);
        _a0375 = _Y0371*_Y0371 + _Cb0371*_Cb0371 + _Cr0371*_Cr0371;
        _TMP105 = inversesqrt(_a0375);
        _TMP370 = 1.00000000E+00/_TMP105;
        _diff0379 = _TMP8.xyz - _TMP18.xyz;
        _Y0379 = dot(_diff0379, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0379 = 5.31519055E-01*(_diff0379.z - _Y0379);
        _Cr0379 = 6.78149998E-01*(_diff0379.x - _Y0379);
        _a0383 = _Y0379*_Y0379 + _Cb0379*_Cb0379 + _Cr0379*_Cr0379;
        _TMP105 = inversesqrt(_a0383);
        _TMP378 = 1.00000000E+00/_TMP105;
        _diff0387 = _TMP7.xyz - _TMP5.xyz;
        _Y0387 = dot(_diff0387, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0387 = 5.31519055E-01*(_diff0387.z - _Y0387);
        _Cr0387 = 6.78149998E-01*(_diff0387.x - _Y0387);
        _a0391 = _Y0387*_Y0387 + _Cb0387*_Cb0387 + _Cr0387*_Cr0387;
        _TMP105 = inversesqrt(_a0391);
        _TMP386 = 1.00000000E+00/_TMP105;
        _dist_00_0810113 = _TMP354 + _TMP362 + _TMP370 + _TMP378 + 4.00000000E+00*_TMP386;
        _diff0395 = _TMP3.xyz - _TMP7.xyz;
        _Y0395 = dot(_diff0395, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0395 = 5.31519055E-01*(_diff0395.z - _Y0395);
        _Cr0395 = 6.78149998E-01*(_diff0395.x - _Y0395);
        _a0399 = _Y0395*_Y0395 + _Cb0395*_Cb0395 + _Cr0395*_Cr0395;
        _TMP105 = inversesqrt(_a0399);
        _TMP394 = 1.00000000E+00/_TMP105;
        _diff0403 = _TMP7.xyz - _TMP11.xyz;
        _Y0403 = dot(_diff0403, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0403 = 5.31519055E-01*(_diff0403.z - _Y0403);
        _Cr0403 = 6.78149998E-01*(_diff0403.x - _Y0403);
        _a0407 = _Y0403*_Y0403 + _Cb0403*_Cb0403 + _Cr0403*_Cr0403;
        _TMP105 = inversesqrt(_a0407);
        _TMP402 = 1.00000000E+00/_TMP105;
        _diff0411 = _TMP1.xyz - _TMP5.xyz;
        _Y0411 = dot(_diff0411, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0411 = 5.31519055E-01*(_diff0411.z - _Y0411);
        _Cr0411 = 6.78149998E-01*(_diff0411.x - _Y0411);
        _a0415 = _Y0411*_Y0411 + _Cb0411*_Cb0411 + _Cr0411*_Cr0411;
        _TMP105 = inversesqrt(_a0415);
        _TMP410 = 1.00000000E+00/_TMP105;
        _diff0419 = _TMP5.xyz - _TMP19.xyz;
        _Y0419 = dot(_diff0419, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0419 = 5.31519055E-01*(_diff0419.z - _Y0419);
        _Cr0419 = 6.78149998E-01*(_diff0419.x - _Y0419);
        _a0423 = _Y0419*_Y0419 + _Cb0419*_Cb0419 + _Cr0419*_Cr0419;
        _TMP105 = inversesqrt(_a0423);
        _TMP418 = 1.00000000E+00/_TMP105;
        _diff0427 = _TMP4.xyz - _TMP8.xyz;
        _Y0427 = dot(_diff0427, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0427 = 5.31519055E-01*(_diff0427.z - _Y0427);
        _Cr0427 = 6.78149998E-01*(_diff0427.x - _Y0427);
        _a0431 = _Y0427*_Y0427 + _Cb0427*_Cb0427 + _Cr0427*_Cr0427;
        _TMP105 = inversesqrt(_a0431);
        _TMP426 = 1.00000000E+00/_TMP105;
        _dist_07_0110113 = _TMP394 + _TMP402 + _TMP410 + _TMP418 + 4.00000000E+00*_TMP426;
        _dominantGradient30113 = 3.59999990E+00*_dist_07_0110113 < _dist_00_0810113;
        if (_dist_00_0810113 > _dist_07_0110113 && _TMP158 != _TMP186 && _TMP158 != _TMP162) { // if begin
            if (_dominantGradient30113) { // if begin
                _TMP56 = 2;
            } else {
                _TMP56 = 1;
            } // end if
            _TMP55 = _TMP56;
        } else {
            _TMP55 = 0;
        } // end if
        _blendResult0113.y = _TMP55;
    } // end if
    if (!(_TMP182 == _TMP186 && _TMP178 == _TMP158 || _TMP182 == _TMP178 && _TMP186 == _TMP158)) { // if begin
        _diff0435 = _TMP16.xyz - _TMP3.xyz;
        _Y0435 = dot(_diff0435, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0435 = 5.31519055E-01*(_diff0435.z - _Y0435);
        _Cr0435 = 6.78149998E-01*(_diff0435.x - _Y0435);
        _a0439 = _Y0435*_Y0435 + _Cb0435*_Cb0435 + _Cr0435*_Cr0435;
        _TMP105 = inversesqrt(_a0439);
        _TMP434 = 1.00000000E+00/_TMP105;
        _diff0443 = _TMP3.xyz - _TMP1.xyz;
        _Y0443 = dot(_diff0443, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0443 = 5.31519055E-01*(_diff0443.z - _Y0443);
        _Cr0443 = 6.78149998E-01*(_diff0443.x - _Y0443);
        _a0447 = _Y0443*_Y0443 + _Cb0443*_Cb0443 + _Cr0443*_Cr0443;
        _TMP105 = inversesqrt(_a0447);
        _TMP442 = 1.00000000E+00/_TMP105;
        _diff0451 = _TMP9.xyz - _TMP7.xyz;
        _Y0451 = dot(_diff0451, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0451 = 5.31519055E-01*(_diff0451.z - _Y0451);
        _Cr0451 = 6.78149998E-01*(_diff0451.x - _Y0451);
        _a0455 = _Y0451*_Y0451 + _Cb0451*_Cb0451 + _Cr0451*_Cr0451;
        _TMP105 = inversesqrt(_a0455);
        _TMP450 = 1.00000000E+00/_TMP105;
        _diff0459 = _TMP7.xyz - _TMP5.xyz;
        _Y0459 = dot(_diff0459, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0459 = 5.31519055E-01*(_diff0459.z - _Y0459);
        _Cr0459 = 6.78149998E-01*(_diff0459.x - _Y0459);
        _a0463 = _Y0459*_Y0459 + _Cb0459*_Cb0459 + _Cr0459*_Cr0459;
        _TMP105 = inversesqrt(_a0463);
        _TMP458 = 1.00000000E+00/_TMP105;
        _diff0467 = _TMP6.xyz - _TMP4.xyz;
        _Y0467 = dot(_diff0467, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0467 = 5.31519055E-01*(_diff0467.z - _Y0467);
        _Cr0467 = 6.78149998E-01*(_diff0467.x - _Y0467);
        _a0471 = _Y0467*_Y0467 + _Cb0467*_Cb0467 + _Cr0467*_Cr0467;
        _TMP105 = inversesqrt(_a0471);
        _TMP466 = 1.00000000E+00/_TMP105;
        _dist_05_0710113 = _TMP434 + _TMP442 + _TMP450 + _TMP458 + 4.00000000E+00*_TMP466;
        _diff0475 = _TMP15.xyz - _TMP6.xyz;
        _Y0475 = dot(_diff0475, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0475 = 5.31519055E-01*(_diff0475.z - _Y0475);
        _Cr0475 = 6.78149998E-01*(_diff0475.x - _Y0475);
        _a0479 = _Y0475*_Y0475 + _Cb0475*_Cb0475 + _Cr0475*_Cr0475;
        _TMP105 = inversesqrt(_a0479);
        _TMP474 = 1.00000000E+00/_TMP105;
        _diff0483 = _TMP6.xyz - _TMP10.xyz;
        _Y0483 = dot(_diff0483, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0483 = 5.31519055E-01*(_diff0483.z - _Y0483);
        _Cr0483 = 6.78149998E-01*(_diff0483.x - _Y0483);
        _a0487 = _Y0483*_Y0483 + _Cb0483*_Cb0483 + _Cr0483*_Cr0483;
        _TMP105 = inversesqrt(_a0487);
        _TMP482 = 1.00000000E+00/_TMP105;
        _diff0491 = _TMP0.xyz - _TMP4.xyz;
        _Y0491 = dot(_diff0491, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0491 = 5.31519055E-01*(_diff0491.z - _Y0491);
        _Cr0491 = 6.78149998E-01*(_diff0491.x - _Y0491);
        _a0495 = _Y0491*_Y0491 + _Cb0491*_Cb0491 + _Cr0491*_Cr0491;
        _TMP105 = inversesqrt(_a0495);
        _TMP490 = 1.00000000E+00/_TMP105;
        _diff0499 = _TMP4.xyz - _TMP8.xyz;
        _Y0499 = dot(_diff0499, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0499 = 5.31519055E-01*(_diff0499.z - _Y0499);
        _Cr0499 = 6.78149998E-01*(_diff0499.x - _Y0499);
        _a0503 = _Y0499*_Y0499 + _Cb0499*_Cb0499 + _Cr0499*_Cr0499;
        _TMP105 = inversesqrt(_a0503);
        _TMP498 = 1.00000000E+00/_TMP105;
        _diff0507 = _TMP3.xyz - _TMP7.xyz;
        _Y0507 = dot(_diff0507, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0507 = 5.31519055E-01*(_diff0507.z - _Y0507);
        _Cr0507 = 6.78149998E-01*(_diff0507.x - _Y0507);
        _a0511 = _Y0507*_Y0507 + _Cb0507*_Cb0507 + _Cr0507*_Cr0507;
        _TMP105 = inversesqrt(_a0511);
        _TMP506 = 1.00000000E+00/_TMP105;
        _dist_06_0010113 = _TMP474 + _TMP482 + _TMP490 + _TMP498 + 4.00000000E+00*_TMP506;
        _dominantGradient40113 = 3.59999990E+00*_dist_05_0710113 < _dist_06_0010113;
        if (_dist_05_0710113 < _dist_06_0010113 && _TMP158 != _TMP178 && _TMP158 != _TMP186) { // if begin
            if (_dominantGradient40113) { // if begin
                _TMP68 = 2;
            } else {
                _TMP68 = 1;
            } // end if
            _TMP67 = _TMP68;
        } else {
            _TMP67 = 0;
        } // end if
        _blendResult0113.x = _TMP67;
    } // end if
    _dst0113[0] = _TMP7.xyz;
    _dst0113[1] = _TMP7.xyz;
    _dst0113[2] = _TMP7.xyz;
    _dst0113[3] = _TMP7.xyz;
    _dst0113[4] = _TMP7.xyz;
    _dst0113[5] = _TMP7.xyz;
    _dst0113[6] = _TMP7.xyz;
    _dst0113[7] = _TMP7.xyz;
    _dst0113[8] = _TMP7.xyz;
    _a1049 = bvec4(!(_blendResult0113.x == 0), !(_blendResult0113.y == 0), !(_blendResult0113.z == 0), !(_blendResult0113.w == 0));
    _TMP1046 = _a1049.x || _a1049.y || _a1049.z || _a1049.w;
    if (_TMP1046) { // if begin
        _TMP515 = dot(_TMP7.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP519 = dot(_TMP9.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP523 = dot(_TMP6.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP527 = dot(_TMP4.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP531 = dot(_TMP5.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _diff0536 = _TMP8.xyz - _TMP9.xyz;
        _Y0536 = dot(_diff0536, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0536 = 5.31519055E-01*(_diff0536.z - _Y0536);
        _Cr0536 = 6.78149998E-01*(_diff0536.x - _Y0536);
        _a0540 = _Y0536*_Y0536 + _Cb0536*_Cb0536 + _Cr0536*_Cr0536;
        _TMP105 = inversesqrt(_a0540);
        _TMP535 = 1.00000000E+00/_TMP105;
        _diff0544 = _TMP10.xyz - _TMP5.xyz;
        _Y0544 = dot(_diff0544, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0544 = 5.31519055E-01*(_diff0544.z - _Y0544);
        _Cr0544 = 6.78149998E-01*(_diff0544.x - _Y0544);
        _a0548 = _Y0544*_Y0544 + _Cb0544*_Cb0544 + _Cr0544*_Cr0544;
        _TMP105 = inversesqrt(_a0548);
        _TMP543 = 1.00000000E+00/_TMP105;
        _haveShallowLine0514 = 2.20000005E+00*_TMP535 <= _TMP543 && _TMP515 != _TMP519 && _TMP523 != _TMP519;
        _haveSteepLine0514 = 2.20000005E+00*_TMP543 <= _TMP535 && _TMP515 != _TMP531 && _TMP527 != _TMP531;
        _needBlend0514 = _blendResult0113.z != 0;
        _diff0554 = _TMP7.xyz - _TMP9.xyz;
        _Y0554 = dot(_diff0554, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0554 = 5.31519055E-01*(_diff0554.z - _Y0554);
        _Cr0554 = 6.78149998E-01*(_diff0554.x - _Y0554);
        _a0558 = _Y0554*_Y0554 + _Cb0554*_Cb0554 + _Cr0554*_Cr0554;
        _TMP105 = inversesqrt(_a0558);
        _TMP553 = 1.00000000E+00/_TMP105;
        _TMP84 = _TMP553 < 1.17647059E-01;
        _diff0564 = _TMP7.xyz - _TMP5.xyz;
        _Y0564 = dot(_diff0564, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0564 = 5.31519055E-01*(_diff0564.z - _Y0564);
        _Cr0564 = 6.78149998E-01*(_diff0564.x - _Y0564);
        _a0568 = _Y0564*_Y0564 + _Cb0564*_Cb0564 + _Cr0564*_Cr0564;
        _TMP105 = inversesqrt(_a0568);
        _TMP563 = 1.00000000E+00/_TMP105;
        _TMP85 = _TMP563 < 1.17647059E-01;
        _diff0574 = _TMP9.xyz - _TMP10.xyz;
        _Y0574 = dot(_diff0574, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0574 = 5.31519055E-01*(_diff0574.z - _Y0574);
        _Cr0574 = 6.78149998E-01*(_diff0574.x - _Y0574);
        _a0578 = _Y0574*_Y0574 + _Cb0574*_Cb0574 + _Cr0574*_Cr0574;
        _TMP105 = inversesqrt(_a0578);
        _TMP573 = 1.00000000E+00/_TMP105;
        _TMP86 = _TMP573 < 1.17647059E-01;
        _diff0584 = _TMP10.xyz - _TMP11.xyz;
        _Y0584 = dot(_diff0584, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0584 = 5.31519055E-01*(_diff0584.z - _Y0584);
        _Cr0584 = 6.78149998E-01*(_diff0584.x - _Y0584);
        _a0588 = _Y0584*_Y0584 + _Cb0584*_Cb0584 + _Cr0584*_Cr0584;
        _TMP105 = inversesqrt(_a0588);
        _TMP583 = 1.00000000E+00/_TMP105;
        _TMP87 = _TMP583 < 1.17647059E-01;
        _diff0594 = _TMP11.xyz - _TMP8.xyz;
        _Y0594 = dot(_diff0594, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0594 = 5.31519055E-01*(_diff0594.z - _Y0594);
        _Cr0594 = 6.78149998E-01*(_diff0594.x - _Y0594);
        _a0598 = _Y0594*_Y0594 + _Cb0594*_Cb0594 + _Cr0594*_Cr0594;
        _TMP105 = inversesqrt(_a0598);
        _TMP593 = 1.00000000E+00/_TMP105;
        _TMP88 = _TMP593 < 1.17647059E-01;
        _diff0604 = _TMP8.xyz - _TMP5.xyz;
        _Y0604 = dot(_diff0604, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0604 = 5.31519055E-01*(_diff0604.z - _Y0604);
        _Cr0604 = 6.78149998E-01*(_diff0604.x - _Y0604);
        _a0608 = _Y0604*_Y0604 + _Cb0604*_Cb0604 + _Cr0604*_Cr0604;
        _TMP105 = inversesqrt(_a0608);
        _TMP603 = 1.00000000E+00/_TMP105;
        _TMP89 = _TMP603 < 1.17647059E-01;
        _diff0614 = _TMP7.xyz - _TMP11.xyz;
        _Y0614 = dot(_diff0614, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0614 = 5.31519055E-01*(_diff0614.z - _Y0614);
        _Cr0614 = 6.78149998E-01*(_diff0614.x - _Y0614);
        _a0618 = _Y0614*_Y0614 + _Cb0614*_Cb0614 + _Cr0614*_Cr0614;
        _TMP105 = inversesqrt(_a0618);
        _TMP613 = 1.00000000E+00/_TMP105;
        _TMP90 = _TMP613 < 1.17647059E-01;
        _doLineBlend0514 = _blendResult0113.z >= 2 || !(_blendResult0113.y != 0 && !_TMP84 || _blendResult0113.w != 0 && !_TMP85 || _TMP86 && _TMP87 && _TMP88 && _TMP89 && !_TMP90);
        _diff0622 = _TMP7.xyz - _TMP8.xyz;
        _Y0622 = dot(_diff0622, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0622 = 5.31519055E-01*(_diff0622.z - _Y0622);
        _Cr0622 = 6.78149998E-01*(_diff0622.x - _Y0622);
        _a0626 = _Y0622*_Y0622 + _Cb0622*_Cb0622 + _Cr0622*_Cr0622;
        _TMP105 = inversesqrt(_a0626);
        _TMP621 = 1.00000000E+00/_TMP105;
        _diff0630 = _TMP7.xyz - _TMP10.xyz;
        _Y0630 = dot(_diff0630, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0630 = 5.31519055E-01*(_diff0630.z - _Y0630);
        _Cr0630 = 6.78149998E-01*(_diff0630.x - _Y0630);
        _a0634 = _Y0630*_Y0630 + _Cb0630*_Cb0630 + _Cr0630*_Cr0630;
        _TMP105 = inversesqrt(_a0634);
        _TMP629 = 1.00000000E+00/_TMP105;
        if (_TMP621 <= _TMP629) { // if begin
            _TMP91 = _TMP8.xyz;
        } else {
            _TMP91 = _TMP10.xyz;
        } // end if
        if (_needBlend0514 && _doLineBlend0514) { // if begin
            if (_haveSteepLine0514) { // if begin
                _TMP95 = 7.50000000E-01;
            } else {
                if (_haveShallowLine0514) { // if begin
                    _TMP96 = 2.50000000E-01;
                } else {
                    _TMP96 = 1.25000000E-01;
                } // end if
                _TMP95 = _TMP96;
            } // end if
            _TMP94 = _TMP95;
        } else {
            _TMP94 = 0.00000000E+00;
        } // end if
        _t0638 = float(_TMP94);
        _dst0514[1] = _TMP7.xyz + _t0638*(_TMP91 - _TMP7.xyz);
        if (_needBlend0514) { // if begin
            if (_doLineBlend0514) { // if begin
                if (!_haveShallowLine0514 && !_haveSteepLine0514) { // if begin
                    _TMP99 = 8.75000000E-01;
                } else {
                    _TMP99 = 1.00000000E+00;
                } // end if
                _TMP98 = _TMP99;
            } else {
                _TMP98 = 4.54593956E-01;
            } // end if
            _TMP97 = _TMP98;
        } else {
            _TMP97 = 0.00000000E+00;
        } // end if
        _t0640 = float(_TMP97);
        _dst0514[2] = _TMP7.xyz + _t0640*(_TMP91 - _TMP7.xyz);
        if (_needBlend0514 && _doLineBlend0514) { // if begin
            if (_haveShallowLine0514) { // if begin
                _TMP101 = 7.50000000E-01;
            } else {
                if (_haveSteepLine0514) { // if begin
                    _TMP102 = 2.50000000E-01;
                } else {
                    _TMP102 = 1.25000000E-01;
                } // end if
                _TMP101 = _TMP102;
            } // end if
            _TMP100 = _TMP101;
        } else {
            _TMP100 = 0.00000000E+00;
        } // end if
        _t0642 = float(_TMP100);
        _dst0514[3] = _TMP7.xyz + _t0642*(_TMP91 - _TMP7.xyz);
        if (_needBlend0514 && _doLineBlend0514 && _haveShallowLine0514) { // if begin
            _TMP103 = 2.50000000E-01;
        } else {
            _TMP103 = 0.00000000E+00;
        } // end if
        _t0644 = float(_TMP103);
        _dst0514[4] = _TMP7.xyz + _t0644*(_TMP91 - _TMP7.xyz);
        if (_needBlend0514 && _doLineBlend0514 && _haveSteepLine0514) { // if begin
            _TMP104 = 2.50000000E-01;
        } else {
            _TMP104 = 0.00000000E+00;
        } // end if
        _t0646 = float(_TMP104);
        _dst0514[8] = _TMP7.xyz + _t0646*(_TMP91 - _TMP7.xyz);
        _TMP648 = dot(_TMP7.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP652 = dot(_TMP11.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP656 = dot(_TMP10.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP660 = dot(_TMP6.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP664 = dot(_TMP3.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _diff0669 = _TMP4.xyz - _TMP11.xyz;
        _Y0669 = dot(_diff0669, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0669 = 5.31519055E-01*(_diff0669.z - _Y0669);
        _Cr0669 = 6.78149998E-01*(_diff0669.x - _Y0669);
        _a0673 = _Y0669*_Y0669 + _Cb0669*_Cb0669 + _Cr0669*_Cr0669;
        _TMP105 = inversesqrt(_a0673);
        _TMP668 = 1.00000000E+00/_TMP105;
        _diff0677 = _TMP8.xyz - _TMP3.xyz;
        _Y0677 = dot(_diff0677, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0677 = 5.31519055E-01*(_diff0677.z - _Y0677);
        _Cr0677 = 6.78149998E-01*(_diff0677.x - _Y0677);
        _a0681 = _Y0677*_Y0677 + _Cb0677*_Cb0677 + _Cr0677*_Cr0677;
        _TMP105 = inversesqrt(_a0681);
        _TMP676 = 1.00000000E+00/_TMP105;
        _haveShallowLine0647 = 2.20000005E+00*_TMP668 <= _TMP676 && _TMP648 != _TMP652 && _TMP656 != _TMP652;
        _haveSteepLine0647 = 2.20000005E+00*_TMP676 <= _TMP668 && _TMP648 != _TMP664 && _TMP660 != _TMP664;
        _needBlend0647 = _blendResult0113.y != 0;
        _diff0687 = _TMP7.xyz - _TMP11.xyz;
        _Y0687 = dot(_diff0687, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0687 = 5.31519055E-01*(_diff0687.z - _Y0687);
        _Cr0687 = 6.78149998E-01*(_diff0687.x - _Y0687);
        _a0691 = _Y0687*_Y0687 + _Cb0687*_Cb0687 + _Cr0687*_Cr0687;
        _TMP105 = inversesqrt(_a0691);
        _TMP686 = 1.00000000E+00/_TMP105;
        _TMP84 = _TMP686 < 1.17647059E-01;
        _diff0697 = _TMP7.xyz - _TMP3.xyz;
        _Y0697 = dot(_diff0697, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0697 = 5.31519055E-01*(_diff0697.z - _Y0697);
        _Cr0697 = 6.78149998E-01*(_diff0697.x - _Y0697);
        _a0701 = _Y0697*_Y0697 + _Cb0697*_Cb0697 + _Cr0697*_Cr0697;
        _TMP105 = inversesqrt(_a0701);
        _TMP696 = 1.00000000E+00/_TMP105;
        _TMP85 = _TMP696 < 1.17647059E-01;
        _diff0707 = _TMP11.xyz - _TMP8.xyz;
        _Y0707 = dot(_diff0707, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0707 = 5.31519055E-01*(_diff0707.z - _Y0707);
        _Cr0707 = 6.78149998E-01*(_diff0707.x - _Y0707);
        _a0711 = _Y0707*_Y0707 + _Cb0707*_Cb0707 + _Cr0707*_Cr0707;
        _TMP105 = inversesqrt(_a0711);
        _TMP706 = 1.00000000E+00/_TMP105;
        _TMP86 = _TMP706 < 1.17647059E-01;
        _diff0717 = _TMP8.xyz - _TMP5.xyz;
        _Y0717 = dot(_diff0717, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0717 = 5.31519055E-01*(_diff0717.z - _Y0717);
        _Cr0717 = 6.78149998E-01*(_diff0717.x - _Y0717);
        _a0721 = _Y0717*_Y0717 + _Cb0717*_Cb0717 + _Cr0717*_Cr0717;
        _TMP105 = inversesqrt(_a0721);
        _TMP716 = 1.00000000E+00/_TMP105;
        _TMP87 = _TMP716 < 1.17647059E-01;
        _diff0727 = _TMP5.xyz - _TMP4.xyz;
        _Y0727 = dot(_diff0727, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0727 = 5.31519055E-01*(_diff0727.z - _Y0727);
        _Cr0727 = 6.78149998E-01*(_diff0727.x - _Y0727);
        _a0731 = _Y0727*_Y0727 + _Cb0727*_Cb0727 + _Cr0727*_Cr0727;
        _TMP105 = inversesqrt(_a0731);
        _TMP726 = 1.00000000E+00/_TMP105;
        _TMP88 = _TMP726 < 1.17647059E-01;
        _diff0737 = _TMP4.xyz - _TMP3.xyz;
        _Y0737 = dot(_diff0737, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0737 = 5.31519055E-01*(_diff0737.z - _Y0737);
        _Cr0737 = 6.78149998E-01*(_diff0737.x - _Y0737);
        _a0741 = _Y0737*_Y0737 + _Cb0737*_Cb0737 + _Cr0737*_Cr0737;
        _TMP105 = inversesqrt(_a0741);
        _TMP736 = 1.00000000E+00/_TMP105;
        _TMP89 = _TMP736 < 1.17647059E-01;
        _diff0747 = _TMP7.xyz - _TMP5.xyz;
        _Y0747 = dot(_diff0747, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0747 = 5.31519055E-01*(_diff0747.z - _Y0747);
        _Cr0747 = 6.78149998E-01*(_diff0747.x - _Y0747);
        _a0751 = _Y0747*_Y0747 + _Cb0747*_Cb0747 + _Cr0747*_Cr0747;
        _TMP105 = inversesqrt(_a0751);
        _TMP746 = 1.00000000E+00/_TMP105;
        _TMP90 = _TMP746 < 1.17647059E-01;
        _doLineBlend0647 = _blendResult0113.y >= 2 || !(_blendResult0113.x != 0 && !_TMP84 || _blendResult0113.z != 0 && !_TMP85 || _TMP86 && _TMP87 && _TMP88 && _TMP89 && !_TMP90);
        _diff0755 = _TMP7.xyz - _TMP4.xyz;
        _Y0755 = dot(_diff0755, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0755 = 5.31519055E-01*(_diff0755.z - _Y0755);
        _Cr0755 = 6.78149998E-01*(_diff0755.x - _Y0755);
        _a0759 = _Y0755*_Y0755 + _Cb0755*_Cb0755 + _Cr0755*_Cr0755;
        _TMP105 = inversesqrt(_a0759);
        _TMP754 = 1.00000000E+00/_TMP105;
        _diff0763 = _TMP7.xyz - _TMP8.xyz;
        _Y0763 = dot(_diff0763, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0763 = 5.31519055E-01*(_diff0763.z - _Y0763);
        _Cr0763 = 6.78149998E-01*(_diff0763.x - _Y0763);
        _a0767 = _Y0763*_Y0763 + _Cb0763*_Cb0763 + _Cr0763*_Cr0763;
        _TMP105 = inversesqrt(_a0767);
        _TMP762 = 1.00000000E+00/_TMP105;
        if (_TMP754 <= _TMP762) { // if begin
            _TMP91 = _TMP4.xyz;
        } else {
            _TMP91 = _TMP8.xyz;
        } // end if
        if (_needBlend0647 && _doLineBlend0647) { // if begin
            if (_haveSteepLine0647) { // if begin
                _TMP95 = 7.50000000E-01;
            } else {
                if (_haveShallowLine0647) { // if begin
                    _TMP96 = 2.50000000E-01;
                } else {
                    _TMP96 = 1.25000000E-01;
                } // end if
                _TMP95 = _TMP96;
            } // end if
            _TMP94 = _TMP95;
        } else {
            _TMP94 = 0.00000000E+00;
        } // end if
        _t0771 = float(_TMP94);
        _dst0647[1] = _TMP7.xyz + _t0771*(_TMP91 - _TMP7.xyz);
        if (_needBlend0647) { // if begin
            if (_doLineBlend0647) { // if begin
                if (!_haveShallowLine0647 && !_haveSteepLine0647) { // if begin
                    _TMP99 = 8.75000000E-01;
                } else {
                    _TMP99 = 1.00000000E+00;
                } // end if
                _TMP98 = _TMP99;
            } else {
                _TMP98 = 4.54593956E-01;
            } // end if
            _TMP97 = _TMP98;
        } else {
            _TMP97 = 0.00000000E+00;
        } // end if
        _t0773 = float(_TMP97);
        _dst0647[2] = _dst0514[8] + _t0773*(_TMP91 - _dst0514[8]);
        if (_needBlend0647 && _doLineBlend0647) { // if begin
            if (_haveShallowLine0647) { // if begin
                _TMP101 = 7.50000000E-01;
            } else {
                if (_haveSteepLine0647) { // if begin
                    _TMP102 = 2.50000000E-01;
                } else {
                    _TMP102 = 1.25000000E-01;
                } // end if
                _TMP101 = _TMP102;
            } // end if
            _TMP100 = _TMP101;
        } else {
            _TMP100 = 0.00000000E+00;
        } // end if
        _t0775 = float(_TMP100);
        _dst0647[3] = _dst0514[1] + _t0775*(_TMP91 - _dst0514[1]);
        if (_needBlend0647 && _doLineBlend0647 && _haveShallowLine0647) { // if begin
            _TMP103 = 2.50000000E-01;
        } else {
            _TMP103 = 0.00000000E+00;
        } // end if
        _t0777 = float(_TMP103);
        _dst0647[4] = _dst0514[2] + _t0777*(_TMP91 - _dst0514[2]);
        if (_needBlend0647 && _doLineBlend0647 && _haveSteepLine0647) { // if begin
            _TMP104 = 2.50000000E-01;
        } else {
            _TMP104 = 0.00000000E+00;
        } // end if
        _t0779 = float(_TMP104);
        _dst0647[8] = _TMP7.xyz + _t0779*(_TMP91 - _TMP7.xyz);
        _TMP781 = dot(_TMP7.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP785 = dot(_TMP5.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP789 = dot(_TMP8.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP793 = dot(_TMP10.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP797 = dot(_TMP9.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _diff0802 = _TMP6.xyz - _TMP5.xyz;
        _Y0802 = dot(_diff0802, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0802 = 5.31519055E-01*(_diff0802.z - _Y0802);
        _Cr0802 = 6.78149998E-01*(_diff0802.x - _Y0802);
        _a0806 = _Y0802*_Y0802 + _Cb0802*_Cb0802 + _Cr0802*_Cr0802;
        _TMP105 = inversesqrt(_a0806);
        _TMP801 = 1.00000000E+00/_TMP105;
        _diff0810 = _TMP4.xyz - _TMP9.xyz;
        _Y0810 = dot(_diff0810, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0810 = 5.31519055E-01*(_diff0810.z - _Y0810);
        _Cr0810 = 6.78149998E-01*(_diff0810.x - _Y0810);
        _a0814 = _Y0810*_Y0810 + _Cb0810*_Cb0810 + _Cr0810*_Cr0810;
        _TMP105 = inversesqrt(_a0814);
        _TMP809 = 1.00000000E+00/_TMP105;
        _haveShallowLine0780 = 2.20000005E+00*_TMP801 <= _TMP809 && _TMP781 != _TMP785 && _TMP789 != _TMP785;
        _haveSteepLine0780 = 2.20000005E+00*_TMP809 <= _TMP801 && _TMP781 != _TMP797 && _TMP793 != _TMP797;
        _needBlend0780 = _blendResult0113.x != 0;
        _diff0820 = _TMP7.xyz - _TMP5.xyz;
        _Y0820 = dot(_diff0820, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0820 = 5.31519055E-01*(_diff0820.z - _Y0820);
        _Cr0820 = 6.78149998E-01*(_diff0820.x - _Y0820);
        _a0824 = _Y0820*_Y0820 + _Cb0820*_Cb0820 + _Cr0820*_Cr0820;
        _TMP105 = inversesqrt(_a0824);
        _TMP819 = 1.00000000E+00/_TMP105;
        _TMP84 = _TMP819 < 1.17647059E-01;
        _diff0830 = _TMP7.xyz - _TMP9.xyz;
        _Y0830 = dot(_diff0830, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0830 = 5.31519055E-01*(_diff0830.z - _Y0830);
        _Cr0830 = 6.78149998E-01*(_diff0830.x - _Y0830);
        _a0834 = _Y0830*_Y0830 + _Cb0830*_Cb0830 + _Cr0830*_Cr0830;
        _TMP105 = inversesqrt(_a0834);
        _TMP829 = 1.00000000E+00/_TMP105;
        _TMP85 = _TMP829 < 1.17647059E-01;
        _diff0840 = _TMP5.xyz - _TMP4.xyz;
        _Y0840 = dot(_diff0840, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0840 = 5.31519055E-01*(_diff0840.z - _Y0840);
        _Cr0840 = 6.78149998E-01*(_diff0840.x - _Y0840);
        _a0844 = _Y0840*_Y0840 + _Cb0840*_Cb0840 + _Cr0840*_Cr0840;
        _TMP105 = inversesqrt(_a0844);
        _TMP839 = 1.00000000E+00/_TMP105;
        _TMP86 = _TMP839 < 1.17647059E-01;
        _diff0850 = _TMP4.xyz - _TMP3.xyz;
        _Y0850 = dot(_diff0850, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0850 = 5.31519055E-01*(_diff0850.z - _Y0850);
        _Cr0850 = 6.78149998E-01*(_diff0850.x - _Y0850);
        _a0854 = _Y0850*_Y0850 + _Cb0850*_Cb0850 + _Cr0850*_Cr0850;
        _TMP105 = inversesqrt(_a0854);
        _TMP849 = 1.00000000E+00/_TMP105;
        _TMP87 = _TMP849 < 1.17647059E-01;
        _diff0860 = _TMP3.xyz - _TMP6.xyz;
        _Y0860 = dot(_diff0860, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0860 = 5.31519055E-01*(_diff0860.z - _Y0860);
        _Cr0860 = 6.78149998E-01*(_diff0860.x - _Y0860);
        _a0864 = _Y0860*_Y0860 + _Cb0860*_Cb0860 + _Cr0860*_Cr0860;
        _TMP105 = inversesqrt(_a0864);
        _TMP859 = 1.00000000E+00/_TMP105;
        _TMP88 = _TMP859 < 1.17647059E-01;
        _diff0870 = _TMP6.xyz - _TMP9.xyz;
        _Y0870 = dot(_diff0870, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0870 = 5.31519055E-01*(_diff0870.z - _Y0870);
        _Cr0870 = 6.78149998E-01*(_diff0870.x - _Y0870);
        _a0874 = _Y0870*_Y0870 + _Cb0870*_Cb0870 + _Cr0870*_Cr0870;
        _TMP105 = inversesqrt(_a0874);
        _TMP869 = 1.00000000E+00/_TMP105;
        _TMP89 = _TMP869 < 1.17647059E-01;
        _diff0880 = _TMP7.xyz - _TMP3.xyz;
        _Y0880 = dot(_diff0880, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0880 = 5.31519055E-01*(_diff0880.z - _Y0880);
        _Cr0880 = 6.78149998E-01*(_diff0880.x - _Y0880);
        _a0884 = _Y0880*_Y0880 + _Cb0880*_Cb0880 + _Cr0880*_Cr0880;
        _TMP105 = inversesqrt(_a0884);
        _TMP879 = 1.00000000E+00/_TMP105;
        _TMP90 = _TMP879 < 1.17647059E-01;
        _doLineBlend0780 = _blendResult0113.x >= 2 || !(_blendResult0113.w != 0 && !_TMP84 || _blendResult0113.y != 0 && !_TMP85 || _TMP86 && _TMP87 && _TMP88 && _TMP89 && !_TMP90);
        _diff0888 = _TMP7.xyz - _TMP6.xyz;
        _Y0888 = dot(_diff0888, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0888 = 5.31519055E-01*(_diff0888.z - _Y0888);
        _Cr0888 = 6.78149998E-01*(_diff0888.x - _Y0888);
        _a0892 = _Y0888*_Y0888 + _Cb0888*_Cb0888 + _Cr0888*_Cr0888;
        _TMP105 = inversesqrt(_a0892);
        _TMP887 = 1.00000000E+00/_TMP105;
        _diff0896 = _TMP7.xyz - _TMP4.xyz;
        _Y0896 = dot(_diff0896, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0896 = 5.31519055E-01*(_diff0896.z - _Y0896);
        _Cr0896 = 6.78149998E-01*(_diff0896.x - _Y0896);
        _a0900 = _Y0896*_Y0896 + _Cb0896*_Cb0896 + _Cr0896*_Cr0896;
        _TMP105 = inversesqrt(_a0900);
        _TMP895 = 1.00000000E+00/_TMP105;
        if (_TMP887 <= _TMP895) { // if begin
            _TMP91 = _TMP6.xyz;
        } else {
            _TMP91 = _TMP4.xyz;
        } // end if
        if (_needBlend0780 && _doLineBlend0780) { // if begin
            if (_haveSteepLine0780) { // if begin
                _TMP95 = 7.50000000E-01;
            } else {
                if (_haveShallowLine0780) { // if begin
                    _TMP96 = 2.50000000E-01;
                } else {
                    _TMP96 = 1.25000000E-01;
                } // end if
                _TMP95 = _TMP96;
            } // end if
            _TMP94 = _TMP95;
        } else {
            _TMP94 = 0.00000000E+00;
        } // end if
        _t0904 = float(_TMP94);
        _dst0780[1] = _TMP7.xyz + _t0904*(_TMP91 - _TMP7.xyz);
        if (_needBlend0780) { // if begin
            if (_doLineBlend0780) { // if begin
                if (!_haveShallowLine0780 && !_haveSteepLine0780) { // if begin
                    _TMP99 = 8.75000000E-01;
                } else {
                    _TMP99 = 1.00000000E+00;
                } // end if
                _TMP98 = _TMP99;
            } else {
                _TMP98 = 4.54593956E-01;
            } // end if
            _TMP97 = _TMP98;
        } else {
            _TMP97 = 0.00000000E+00;
        } // end if
        _t0906 = float(_TMP97);
        _dst0780[2] = _dst0647[8] + _t0906*(_TMP91 - _dst0647[8]);
        if (_needBlend0780 && _doLineBlend0780) { // if begin
            if (_haveShallowLine0780) { // if begin
                _TMP101 = 7.50000000E-01;
            } else {
                if (_haveSteepLine0780) { // if begin
                    _TMP102 = 2.50000000E-01;
                } else {
                    _TMP102 = 1.25000000E-01;
                } // end if
                _TMP101 = _TMP102;
            } // end if
            _TMP100 = _TMP101;
        } else {
            _TMP100 = 0.00000000E+00;
        } // end if
        _t0908 = float(_TMP100);
        _dst0780[3] = _dst0647[1] + _t0908*(_TMP91 - _dst0647[1]);
        if (_needBlend0780 && _doLineBlend0780 && _haveShallowLine0780) { // if begin
            _TMP103 = 2.50000000E-01;
        } else {
            _TMP103 = 0.00000000E+00;
        } // end if
        _t0910 = float(_TMP103);
        _dst0780[4] = _dst0647[2] + _t0910*(_TMP91 - _dst0647[2]);
        if (_needBlend0780 && _doLineBlend0780 && _haveSteepLine0780) { // if begin
            _TMP104 = 2.50000000E-01;
        } else {
            _TMP104 = 0.00000000E+00;
        } // end if
        _t0912 = float(_TMP104);
        _dst0780[8] = _dst0514[4] + _t0912*(_TMP91 - _dst0514[4]);
        _TMP914 = dot(_TMP7.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP918 = dot(_TMP3.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP922 = dot(_TMP4.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP926 = dot(_TMP8.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP930 = dot(_TMP11.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _diff0935 = _TMP10.xyz - _TMP3.xyz;
        _Y0935 = dot(_diff0935, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0935 = 5.31519055E-01*(_diff0935.z - _Y0935);
        _Cr0935 = 6.78149998E-01*(_diff0935.x - _Y0935);
        _a0939 = _Y0935*_Y0935 + _Cb0935*_Cb0935 + _Cr0935*_Cr0935;
        _TMP105 = inversesqrt(_a0939);
        _TMP934 = 1.00000000E+00/_TMP105;
        _diff0943 = _TMP6.xyz - _TMP11.xyz;
        _Y0943 = dot(_diff0943, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0943 = 5.31519055E-01*(_diff0943.z - _Y0943);
        _Cr0943 = 6.78149998E-01*(_diff0943.x - _Y0943);
        _a0947 = _Y0943*_Y0943 + _Cb0943*_Cb0943 + _Cr0943*_Cr0943;
        _TMP105 = inversesqrt(_a0947);
        _TMP942 = 1.00000000E+00/_TMP105;
        _haveShallowLine0913 = 2.20000005E+00*_TMP934 <= _TMP942 && _TMP914 != _TMP918 && _TMP922 != _TMP918;
        _haveSteepLine0913 = 2.20000005E+00*_TMP942 <= _TMP934 && _TMP914 != _TMP930 && _TMP926 != _TMP930;
        _needBlend0913 = _blendResult0113.w != 0;
        _diff0953 = _TMP7.xyz - _TMP3.xyz;
        _Y0953 = dot(_diff0953, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0953 = 5.31519055E-01*(_diff0953.z - _Y0953);
        _Cr0953 = 6.78149998E-01*(_diff0953.x - _Y0953);
        _a0957 = _Y0953*_Y0953 + _Cb0953*_Cb0953 + _Cr0953*_Cr0953;
        _TMP105 = inversesqrt(_a0957);
        _TMP952 = 1.00000000E+00/_TMP105;
        _TMP84 = _TMP952 < 1.17647059E-01;
        _diff0963 = _TMP7.xyz - _TMP11.xyz;
        _Y0963 = dot(_diff0963, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0963 = 5.31519055E-01*(_diff0963.z - _Y0963);
        _Cr0963 = 6.78149998E-01*(_diff0963.x - _Y0963);
        _a0967 = _Y0963*_Y0963 + _Cb0963*_Cb0963 + _Cr0963*_Cr0963;
        _TMP105 = inversesqrt(_a0967);
        _TMP962 = 1.00000000E+00/_TMP105;
        _TMP85 = _TMP962 < 1.17647059E-01;
        _diff0973 = _TMP3.xyz - _TMP6.xyz;
        _Y0973 = dot(_diff0973, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0973 = 5.31519055E-01*(_diff0973.z - _Y0973);
        _Cr0973 = 6.78149998E-01*(_diff0973.x - _Y0973);
        _a0977 = _Y0973*_Y0973 + _Cb0973*_Cb0973 + _Cr0973*_Cr0973;
        _TMP105 = inversesqrt(_a0977);
        _TMP972 = 1.00000000E+00/_TMP105;
        _TMP86 = _TMP972 < 1.17647059E-01;
        _diff0983 = _TMP6.xyz - _TMP9.xyz;
        _Y0983 = dot(_diff0983, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0983 = 5.31519055E-01*(_diff0983.z - _Y0983);
        _Cr0983 = 6.78149998E-01*(_diff0983.x - _Y0983);
        _a0987 = _Y0983*_Y0983 + _Cb0983*_Cb0983 + _Cr0983*_Cr0983;
        _TMP105 = inversesqrt(_a0987);
        _TMP982 = 1.00000000E+00/_TMP105;
        _TMP87 = _TMP982 < 1.17647059E-01;
        _diff0993 = _TMP9.xyz - _TMP10.xyz;
        _Y0993 = dot(_diff0993, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0993 = 5.31519055E-01*(_diff0993.z - _Y0993);
        _Cr0993 = 6.78149998E-01*(_diff0993.x - _Y0993);
        _a0997 = _Y0993*_Y0993 + _Cb0993*_Cb0993 + _Cr0993*_Cr0993;
        _TMP105 = inversesqrt(_a0997);
        _TMP992 = 1.00000000E+00/_TMP105;
        _TMP88 = _TMP992 < 1.17647059E-01;
        _diff1003 = _TMP10.xyz - _TMP11.xyz;
        _Y1003 = dot(_diff1003, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1003 = 5.31519055E-01*(_diff1003.z - _Y1003);
        _Cr1003 = 6.78149998E-01*(_diff1003.x - _Y1003);
        _a1007 = _Y1003*_Y1003 + _Cb1003*_Cb1003 + _Cr1003*_Cr1003;
        _TMP105 = inversesqrt(_a1007);
        _TMP1002 = 1.00000000E+00/_TMP105;
        _TMP89 = _TMP1002 < 1.17647059E-01;
        _diff1013 = _TMP7.xyz - _TMP9.xyz;
        _Y1013 = dot(_diff1013, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1013 = 5.31519055E-01*(_diff1013.z - _Y1013);
        _Cr1013 = 6.78149998E-01*(_diff1013.x - _Y1013);
        _a1017 = _Y1013*_Y1013 + _Cb1013*_Cb1013 + _Cr1013*_Cr1013;
        _TMP105 = inversesqrt(_a1017);
        _TMP1012 = 1.00000000E+00/_TMP105;
        _TMP90 = _TMP1012 < 1.17647059E-01;
        _doLineBlend0913 = _blendResult0113.w >= 2 || !(_blendResult0113.z != 0 && !_TMP84 || _blendResult0113.x != 0 && !_TMP85 || _TMP86 && _TMP87 && _TMP88 && _TMP89 && !_TMP90);
        _diff1021 = _TMP7.xyz - _TMP10.xyz;
        _Y1021 = dot(_diff1021, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1021 = 5.31519055E-01*(_diff1021.z - _Y1021);
        _Cr1021 = 6.78149998E-01*(_diff1021.x - _Y1021);
        _a1025 = _Y1021*_Y1021 + _Cb1021*_Cb1021 + _Cr1021*_Cr1021;
        _TMP105 = inversesqrt(_a1025);
        _TMP1020 = 1.00000000E+00/_TMP105;
        _diff1029 = _TMP7.xyz - _TMP6.xyz;
        _Y1029 = dot(_diff1029, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1029 = 5.31519055E-01*(_diff1029.z - _Y1029);
        _Cr1029 = 6.78149998E-01*(_diff1029.x - _Y1029);
        _a1033 = _Y1029*_Y1029 + _Cb1029*_Cb1029 + _Cr1029*_Cr1029;
        _TMP105 = inversesqrt(_a1033);
        _TMP1028 = 1.00000000E+00/_TMP105;
        if (_TMP1020 <= _TMP1028) { // if begin
            _TMP91 = _TMP10.xyz;
        } else {
            _TMP91 = _TMP6.xyz;
        } // end if
        if (_needBlend0913 && _doLineBlend0913) { // if begin
            if (_haveSteepLine0913) { // if begin
                _TMP95 = 7.50000000E-01;
            } else {
                if (_haveShallowLine0913) { // if begin
                    _TMP96 = 2.50000000E-01;
                } else {
                    _TMP96 = 1.25000000E-01;
                } // end if
                _TMP95 = _TMP96;
            } // end if
            _TMP94 = _TMP95;
        } else {
            _TMP94 = 0.00000000E+00;
        } // end if
        _t1037 = float(_TMP94);
        _dst0913[1] = _dst0514[3] + _t1037*(_TMP91 - _dst0514[3]);
        if (_needBlend0913) { // if begin
            if (_doLineBlend0913) { // if begin
                if (!_haveShallowLine0913 && !_haveSteepLine0913) { // if begin
                    _TMP99 = 8.75000000E-01;
                } else {
                    _TMP99 = 1.00000000E+00;
                } // end if
                _TMP98 = _TMP99;
            } else {
                _TMP98 = 4.54593956E-01;
            } // end if
            _TMP97 = _TMP98;
        } else {
            _TMP97 = 0.00000000E+00;
        } // end if
        _t1039 = float(_TMP97);
        _dst0913[2] = _dst0780[8] + _t1039*(_TMP91 - _dst0780[8]);
        if (_needBlend0913 && _doLineBlend0913) { // if begin
            if (_haveShallowLine0913) { // if begin
                _TMP101 = 7.50000000E-01;
            } else {
                if (_haveSteepLine0913) { // if begin
                    _TMP102 = 2.50000000E-01;
                } else {
                    _TMP102 = 1.25000000E-01;
                } // end if
                _TMP101 = _TMP102;
            } // end if
            _TMP100 = _TMP101;
        } else {
            _TMP100 = 0.00000000E+00;
        } // end if
        _t1041 = float(_TMP100);
        _dst0913[3] = _dst0780[1] + _t1041*(_TMP91 - _dst0780[1]);
        if (_needBlend0913 && _doLineBlend0913 && _haveShallowLine0913) { // if begin
            _TMP103 = 2.50000000E-01;
        } else {
            _TMP103 = 0.00000000E+00;
        } // end if
        _t1043 = float(_TMP103);
        _dst0913[4] = _dst0780[2] + _t1043*(_TMP91 - _dst0780[2]);
        if (_needBlend0913 && _doLineBlend0913 && _haveSteepLine0913) { // if begin
            _TMP104 = 2.50000000E-01;
        } else {
            _TMP104 = 0.00000000E+00;
        } // end if
        _t1045 = float(_TMP104);
        _dst0913[8] = _dst0647[4] + _t1045*(_TMP91 - _dst0647[4]);
        _dst0113[0] = _TMP7.xyz;
        _dst0113[8] = _dst0780[4];
        _dst0113[7] = _dst0780[3];
        _dst0113[6] = _dst0913[4];
        _dst0113[5] = _dst0913[3];
        _dst0113[4] = _dst0913[2];
        _dst0113[3] = _dst0913[1];
        _dst0113[2] = _dst0913[8];
        _dst0113[1] = _dst0647[3];
    } // end if
    _TMP69 = float((_f0113.x >= 6.66666687E-01));
    _TMP70 = _dst0113[7] + _TMP69*(_dst0113[8] - _dst0113[7]);
    _TMP71 = float((_f0113.x >= 3.33333343E-01));
    _TMP72 = _dst0113[6] + _TMP71*(_TMP70 - _dst0113[6]);
    _TMP73 = float((_f0113.x >= 6.66666687E-01));
    _TMP74 = _dst0113[0] + _TMP73*(_dst0113[1] - _dst0113[0]);
    _TMP75 = float((_f0113.x >= 3.33333343E-01));
    _TMP76 = _dst0113[5] + _TMP75*(_TMP74 - _dst0113[5]);
    _TMP77 = float((_f0113.x >= 6.66666687E-01));
    _TMP78 = _dst0113[3] + _TMP77*(_dst0113[2] - _dst0113[3]);
    _TMP79 = float((_f0113.x >= 3.33333343E-01));
    _TMP80 = _dst0113[4] + _TMP79*(_TMP78 - _dst0113[4]);
    _TMP81 = float((_f0113.y >= 6.66666687E-01));
    _TMP82 = _TMP76 + _TMP81*(_TMP80 - _TMP76);
    _TMP83 = float((_f0113.y >= 3.33333343E-01));
    _res0113 = _TMP72 + _TMP83*(_TMP82 - _TMP72);
    _ret_0 = vec4(_res0113.x, _res0113.y, _res0113.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
