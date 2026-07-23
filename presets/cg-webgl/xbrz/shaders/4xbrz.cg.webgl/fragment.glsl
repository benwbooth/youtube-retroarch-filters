// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbrz/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbrz/shaders/4xbrz.cg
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
float _TMP209;
vec3 _TMP208;
vec3 _TMP194;
float _TMP207;
vec3 _TMP206;
vec3 _TMP200;
float _TMP205;
vec3 _TMP204;
vec3 _TMP202;
float _TMP203;
float _TMP201;
float _TMP199;
vec3 _TMP198;
vec3 _TMP196;
float _TMP197;
float _TMP195;
float _TMP193;
vec3 _TMP192;
vec3 _TMP186;
float _TMP191;
vec3 _TMP190;
vec3 _TMP188;
float _TMP189;
float _TMP187;
float _TMP185;
vec3 _TMP184;
vec3 _TMP182;
float _TMP183;
float _TMP181;
float _TMP180;
float _TMP179;
float _TMP175;
float _TMP176;
float _TMP177;
float _TMP178;
float _TMP173;
float _TMP174;
float _TMP169;
float _TMP170;
float _TMP171;
float _TMP172;
float _TMP168;
float _TMP167;
float _TMP163;
float _TMP164;
float _TMP166;
float _TMP165;
vec3 _TMP160;
float _TMP211;
bool _TMP159;
bool _TMP158;
bool _TMP157;
bool _TMP156;
bool _TMP155;
bool _TMP154;
bool _TMP153;
float _TMP152;
float _TMP151;
float _TMP147;
float _TMP148;
float _TMP149;
float _TMP150;
float _TMP145;
float _TMP146;
float _TMP141;
float _TMP142;
float _TMP143;
float _TMP144;
float _TMP140;
float _TMP139;
float _TMP135;
float _TMP136;
float _TMP138;
float _TMP137;
vec3 _TMP132;
bool _TMP131;
bool _TMP130;
bool _TMP129;
bool _TMP128;
bool _TMP127;
bool _TMP126;
bool _TMP125;
float _TMP124;
float _TMP123;
float _TMP119;
float _TMP120;
float _TMP121;
float _TMP122;
float _TMP117;
float _TMP118;
float _TMP113;
float _TMP114;
float _TMP115;
float _TMP116;
float _TMP112;
float _TMP111;
float _TMP107;
float _TMP108;
float _TMP110;
float _TMP109;
vec3 _TMP104;
bool _TMP103;
bool _TMP102;
bool _TMP101;
bool _TMP100;
bool _TMP99;
bool _TMP98;
bool _TMP97;
float _TMP96;
float _TMP95;
float _TMP91;
float _TMP92;
float _TMP93;
float _TMP94;
float _TMP89;
float _TMP90;
float _TMP85;
float _TMP86;
float _TMP87;
float _TMP88;
float _TMP84;
float _TMP83;
float _TMP79;
float _TMP80;
float _TMP82;
float _TMP81;
vec3 _TMP76;
bool _TMP75;
bool _TMP74;
bool _TMP73;
bool _TMP72;
bool _TMP71;
bool _TMP70;
bool _TMP69;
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
vec2 _f0218;
ivec4 _blendResult0218;
float _dist_03_0110218;
float _dist_00_0210218;
bool _dominantGradient10218;
float _dist_04_0010218;
float _dist_05_0310218;
bool _dominantGradient20218;
float _dist_00_0810218;
float _dist_07_0110218;
bool _dominantGradient30218;
float _dist_05_0710218;
float _dist_06_0010218;
bool _dominantGradient40218;
vec3 _dst0218[16];
bool _haveShallowLine10218;
bool _haveSteepLine10218;
bool _needBlend10218;
bool _doLineBlend10218;
vec3 _res0218;
vec2 _x0220;
float _TMP263;
float _TMP267;
float _TMP271;
float _TMP275;
float _TMP279;
float _TMP283;
float _TMP287;
float _TMP291;
float _TMP295;
float _TMP299;
vec3 _diff0300;
float _Y0300;
float _Cb0300;
float _Cr0300;
float _a0304;
float _TMP307;
vec3 _diff0308;
float _Y0308;
float _Cb0308;
float _Cr0308;
float _a0312;
float _TMP315;
vec3 _diff0316;
float _Y0316;
float _Cb0316;
float _Cr0316;
float _a0320;
float _TMP323;
vec3 _diff0324;
float _Y0324;
float _Cb0324;
float _Cr0324;
float _a0328;
float _TMP331;
vec3 _diff0332;
float _Y0332;
float _Cb0332;
float _Cr0332;
float _a0336;
float _TMP339;
vec3 _diff0340;
float _Y0340;
float _Cb0340;
float _Cr0340;
float _a0344;
float _TMP347;
vec3 _diff0348;
float _Y0348;
float _Cb0348;
float _Cr0348;
float _a0352;
float _TMP355;
vec3 _diff0356;
float _Y0356;
float _Cb0356;
float _Cr0356;
float _a0360;
float _TMP363;
vec3 _diff0364;
float _Y0364;
float _Cb0364;
float _Cr0364;
float _a0368;
float _TMP371;
vec3 _diff0372;
float _Y0372;
float _Cb0372;
float _Cr0372;
float _a0376;
float _TMP379;
vec3 _diff0380;
float _Y0380;
float _Cb0380;
float _Cr0380;
float _a0384;
float _TMP387;
vec3 _diff0388;
float _Y0388;
float _Cb0388;
float _Cr0388;
float _a0392;
float _TMP395;
vec3 _diff0396;
float _Y0396;
float _Cb0396;
float _Cr0396;
float _a0400;
float _TMP403;
vec3 _diff0404;
float _Y0404;
float _Cb0404;
float _Cr0404;
float _a0408;
float _TMP411;
vec3 _diff0412;
float _Y0412;
float _Cb0412;
float _Cr0412;
float _a0416;
float _TMP419;
vec3 _diff0420;
float _Y0420;
float _Cb0420;
float _Cr0420;
float _a0424;
float _TMP427;
vec3 _diff0428;
float _Y0428;
float _Cb0428;
float _Cr0428;
float _a0432;
float _TMP435;
vec3 _diff0436;
float _Y0436;
float _Cb0436;
float _Cr0436;
float _a0440;
float _TMP443;
vec3 _diff0444;
float _Y0444;
float _Cb0444;
float _Cr0444;
float _a0448;
float _TMP451;
vec3 _diff0452;
float _Y0452;
float _Cb0452;
float _Cr0452;
float _a0456;
float _TMP459;
vec3 _diff0460;
float _Y0460;
float _Cb0460;
float _Cr0460;
float _a0464;
float _TMP467;
vec3 _diff0468;
float _Y0468;
float _Cb0468;
float _Cr0468;
float _a0472;
float _TMP475;
vec3 _diff0476;
float _Y0476;
float _Cb0476;
float _Cr0476;
float _a0480;
float _TMP483;
vec3 _diff0484;
float _Y0484;
float _Cb0484;
float _Cr0484;
float _a0488;
float _TMP491;
vec3 _diff0492;
float _Y0492;
float _Cb0492;
float _Cr0492;
float _a0496;
float _TMP499;
vec3 _diff0500;
float _Y0500;
float _Cb0500;
float _Cr0500;
float _a0504;
float _TMP507;
vec3 _diff0508;
float _Y0508;
float _Cb0508;
float _Cr0508;
float _a0512;
float _TMP515;
vec3 _diff0516;
float _Y0516;
float _Cb0516;
float _Cr0516;
float _a0520;
float _TMP523;
vec3 _diff0524;
float _Y0524;
float _Cb0524;
float _Cr0524;
float _a0528;
float _TMP531;
vec3 _diff0532;
float _Y0532;
float _Cb0532;
float _Cr0532;
float _a0536;
float _TMP539;
vec3 _diff0540;
float _Y0540;
float _Cb0540;
float _Cr0540;
float _a0544;
float _TMP547;
vec3 _diff0548;
float _Y0548;
float _Cb0548;
float _Cr0548;
float _a0552;
float _TMP555;
vec3 _diff0556;
float _Y0556;
float _Cb0556;
float _Cr0556;
float _a0560;
float _TMP563;
vec3 _diff0564;
float _Y0564;
float _Cb0564;
float _Cr0564;
float _a0568;
float _TMP571;
vec3 _diff0572;
float _Y0572;
float _Cb0572;
float _Cr0572;
float _a0576;
float _TMP579;
vec3 _diff0580;
float _Y0580;
float _Cb0580;
float _Cr0580;
float _a0584;
float _TMP587;
vec3 _diff0588;
float _Y0588;
float _Cb0588;
float _Cr0588;
float _a0592;
float _TMP595;
vec3 _diff0596;
float _Y0596;
float _Cb0596;
float _Cr0596;
float _a0600;
float _TMP603;
vec3 _diff0604;
float _Y0604;
float _Cb0604;
float _Cr0604;
float _a0608;
float _TMP611;
vec3 _diff0612;
float _Y0612;
float _Cb0612;
float _Cr0612;
float _a0616;
float _TMP619;
vec3 _diff0620;
float _Y0620;
float _Cb0620;
float _Cr0620;
float _a0624;
float _TMP627;
vec3 _diff0628;
float _Y0628;
float _Cb0628;
float _Cr0628;
float _a0632;
float _TMP637;
vec3 _diff0638;
float _Y0638;
float _Cb0638;
float _Cr0638;
float _a0642;
float _TMP647;
vec3 _diff0648;
float _Y0648;
float _Cb0648;
float _Cr0648;
float _a0652;
float _TMP657;
vec3 _diff0658;
float _Y0658;
float _Cb0658;
float _Cr0658;
float _a0662;
float _TMP667;
vec3 _diff0668;
float _Y0668;
float _Cb0668;
float _Cr0668;
float _a0672;
float _TMP677;
vec3 _diff0678;
float _Y0678;
float _Cb0678;
float _Cr0678;
float _a0682;
float _TMP687;
vec3 _diff0688;
float _Y0688;
float _Cb0688;
float _Cr0688;
float _a0692;
float _TMP697;
vec3 _diff0698;
float _Y0698;
float _Cb0698;
float _Cr0698;
float _a0702;
float _TMP705;
vec3 _diff0706;
float _Y0706;
float _Cb0706;
float _Cr0706;
float _a0710;
float _TMP713;
vec3 _diff0714;
float _Y0714;
float _Cb0714;
float _Cr0714;
float _a0718;
float _t0722;
float _t0724;
float _t0726;
float _t0728;
float _t0730;
float _t0732;
float _t0734;
float _t0736;
float _TMP737;
vec3 _diff0738;
float _Y0738;
float _Cb0738;
float _Cr0738;
float _a0742;
float _TMP745;
vec3 _diff0746;
float _Y0746;
float _Cb0746;
float _Cr0746;
float _a0750;
float _TMP755;
vec3 _diff0756;
float _Y0756;
float _Cb0756;
float _Cr0756;
float _a0760;
float _TMP765;
vec3 _diff0766;
float _Y0766;
float _Cb0766;
float _Cr0766;
float _a0770;
float _TMP775;
vec3 _diff0776;
float _Y0776;
float _Cb0776;
float _Cr0776;
float _a0780;
float _TMP785;
vec3 _diff0786;
float _Y0786;
float _Cb0786;
float _Cr0786;
float _a0790;
float _TMP795;
vec3 _diff0796;
float _Y0796;
float _Cb0796;
float _Cr0796;
float _a0800;
float _TMP805;
vec3 _diff0806;
float _Y0806;
float _Cb0806;
float _Cr0806;
float _a0810;
float _TMP815;
vec3 _diff0816;
float _Y0816;
float _Cb0816;
float _Cr0816;
float _a0820;
float _TMP823;
vec3 _diff0824;
float _Y0824;
float _Cb0824;
float _Cr0824;
float _a0828;
float _TMP831;
vec3 _diff0832;
float _Y0832;
float _Cb0832;
float _Cr0832;
float _a0836;
float _t0840;
float _t0842;
float _t0844;
float _t0846;
float _t0848;
float _t0850;
float _t0852;
float _t0854;
float _TMP855;
vec3 _diff0856;
float _Y0856;
float _Cb0856;
float _Cr0856;
float _a0860;
float _TMP863;
vec3 _diff0864;
float _Y0864;
float _Cb0864;
float _Cr0864;
float _a0868;
float _TMP873;
vec3 _diff0874;
float _Y0874;
float _Cb0874;
float _Cr0874;
float _a0878;
float _TMP883;
vec3 _diff0884;
float _Y0884;
float _Cb0884;
float _Cr0884;
float _a0888;
float _TMP893;
vec3 _diff0894;
float _Y0894;
float _Cb0894;
float _Cr0894;
float _a0898;
float _TMP903;
vec3 _diff0904;
float _Y0904;
float _Cb0904;
float _Cr0904;
float _a0908;
float _TMP913;
vec3 _diff0914;
float _Y0914;
float _Cb0914;
float _Cr0914;
float _a0918;
float _TMP923;
vec3 _diff0924;
float _Y0924;
float _Cb0924;
float _Cr0924;
float _a0928;
float _TMP933;
vec3 _diff0934;
float _Y0934;
float _Cb0934;
float _Cr0934;
float _a0938;
float _TMP941;
vec3 _diff0942;
float _Y0942;
float _Cb0942;
float _Cr0942;
float _a0946;
float _TMP949;
vec3 _diff0950;
float _Y0950;
float _Cb0950;
float _Cr0950;
float _a0954;
float _t0958;
float _t0960;
float _t0962;
float _t0964;
float _t0966;
float _t0968;
float _t0970;
float _t0972;
float _TMP973;
vec3 _diff0974;
float _Y0974;
float _Cb0974;
float _Cr0974;
float _a0978;
float _TMP981;
vec3 _diff0982;
float _Y0982;
float _Cb0982;
float _Cr0982;
float _a0986;
float _TMP991;
vec3 _diff0992;
float _Y0992;
float _Cb0992;
float _Cr0992;
float _a0996;
float _TMP1001;
vec3 _diff1002;
float _Y1002;
float _Cb1002;
float _Cr1002;
float _a1006;
float _TMP1011;
vec3 _diff1012;
float _Y1012;
float _Cb1012;
float _Cr1012;
float _a1016;
float _TMP1021;
vec3 _diff1022;
float _Y1022;
float _Cb1022;
float _Cr1022;
float _a1026;
float _TMP1031;
vec3 _diff1032;
float _Y1032;
float _Cb1032;
float _Cr1032;
float _a1036;
float _TMP1041;
vec3 _diff1042;
float _Y1042;
float _Cb1042;
float _Cr1042;
float _a1046;
float _TMP1051;
vec3 _diff1052;
float _Y1052;
float _Cb1052;
float _Cr1052;
float _a1056;
float _TMP1059;
vec3 _diff1060;
float _Y1060;
float _Cb1060;
float _Cr1060;
float _a1064;
float _TMP1067;
vec3 _diff1068;
float _Y1068;
float _Cb1068;
float _Cr1068;
float _a1072;
float _t1076;
float _t1078;
float _t1080;
float _t1082;
float _t1084;
float _t1086;
float _t1088;
float _t1090;
bool _TMP1091;
bvec4 _a1094;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0220 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _f0218 = fract(_x0220);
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
    _TMP263 = dot(_TMP7.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP267 = dot(_TMP8.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP271 = dot(_TMP11.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP275 = dot(_TMP10.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP279 = dot(_TMP9.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP283 = dot(_TMP6.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP287 = dot(_TMP3.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP291 = dot(_TMP4.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP295 = dot(_TMP5.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _blendResult0218 = ivec4(0, 0, 0, 0);
    if (!(_TMP263 == _TMP267 && _TMP275 == _TMP271 || _TMP263 == _TMP275 && _TMP267 == _TMP271)) { // if begin
        _diff0300 = _TMP9.xyz - _TMP7.xyz;
        _Y0300 = dot(_diff0300, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0300 = 5.31519055E-01*(_diff0300.z - _Y0300);
        _Cr0300 = 6.78149998E-01*(_diff0300.x - _Y0300);
        _a0304 = _Y0300*_Y0300 + _Cb0300*_Cb0300 + _Cr0300*_Cr0300;
        _TMP211 = inversesqrt(_a0304);
        _TMP299 = 1.00000000E+00/_TMP211;
        _diff0308 = _TMP7.xyz - _TMP5.xyz;
        _Y0308 = dot(_diff0308, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0308 = 5.31519055E-01*(_diff0308.z - _Y0308);
        _Cr0308 = 6.78149998E-01*(_diff0308.x - _Y0308);
        _a0312 = _Y0308*_Y0308 + _Cb0308*_Cb0308 + _Cr0308*_Cr0308;
        _TMP211 = inversesqrt(_a0312);
        _TMP307 = 1.00000000E+00/_TMP211;
        _diff0316 = _TMP13.xyz - _TMP11.xyz;
        _Y0316 = dot(_diff0316, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0316 = 5.31519055E-01*(_diff0316.z - _Y0316);
        _Cr0316 = 6.78149998E-01*(_diff0316.x - _Y0316);
        _a0320 = _Y0316*_Y0316 + _Cb0316*_Cb0316 + _Cr0316*_Cr0316;
        _TMP211 = inversesqrt(_a0320);
        _TMP315 = 1.00000000E+00/_TMP211;
        _diff0324 = _TMP11.xyz - _TMP19.xyz;
        _Y0324 = dot(_diff0324, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0324 = 5.31519055E-01*(_diff0324.z - _Y0324);
        _Cr0324 = 6.78149998E-01*(_diff0324.x - _Y0324);
        _a0328 = _Y0324*_Y0324 + _Cb0324*_Cb0324 + _Cr0324*_Cr0324;
        _TMP211 = inversesqrt(_a0328);
        _TMP323 = 1.00000000E+00/_TMP211;
        _diff0332 = _TMP10.xyz - _TMP8.xyz;
        _Y0332 = dot(_diff0332, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0332 = 5.31519055E-01*(_diff0332.z - _Y0332);
        _Cr0332 = 6.78149998E-01*(_diff0332.x - _Y0332);
        _a0336 = _Y0332*_Y0332 + _Cb0332*_Cb0332 + _Cr0332*_Cr0332;
        _TMP211 = inversesqrt(_a0336);
        _TMP331 = 1.00000000E+00/_TMP211;
        _dist_03_0110218 = _TMP299 + _TMP307 + _TMP315 + _TMP323 + 4.00000000E+00*_TMP331;
        _diff0340 = _TMP6.xyz - _TMP10.xyz;
        _Y0340 = dot(_diff0340, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0340 = 5.31519055E-01*(_diff0340.z - _Y0340);
        _Cr0340 = 6.78149998E-01*(_diff0340.x - _Y0340);
        _a0344 = _Y0340*_Y0340 + _Cb0340*_Cb0340 + _Cr0340*_Cr0340;
        _TMP211 = inversesqrt(_a0344);
        _TMP339 = 1.00000000E+00/_TMP211;
        _diff0348 = _TMP10.xyz - _TMP14.xyz;
        _Y0348 = dot(_diff0348, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0348 = 5.31519055E-01*(_diff0348.z - _Y0348);
        _Cr0348 = 6.78149998E-01*(_diff0348.x - _Y0348);
        _a0352 = _Y0348*_Y0348 + _Cb0348*_Cb0348 + _Cr0348*_Cr0348;
        _TMP211 = inversesqrt(_a0352);
        _TMP347 = 1.00000000E+00/_TMP211;
        _diff0356 = _TMP4.xyz - _TMP8.xyz;
        _Y0356 = dot(_diff0356, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0356 = 5.31519055E-01*(_diff0356.z - _Y0356);
        _Cr0356 = 6.78149998E-01*(_diff0356.x - _Y0356);
        _a0360 = _Y0356*_Y0356 + _Cb0356*_Cb0356 + _Cr0356*_Cr0356;
        _TMP211 = inversesqrt(_a0360);
        _TMP355 = 1.00000000E+00/_TMP211;
        _diff0364 = _TMP8.xyz - _TMP20.xyz;
        _Y0364 = dot(_diff0364, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0364 = 5.31519055E-01*(_diff0364.z - _Y0364);
        _Cr0364 = 6.78149998E-01*(_diff0364.x - _Y0364);
        _a0368 = _Y0364*_Y0364 + _Cb0364*_Cb0364 + _Cr0364*_Cr0364;
        _TMP211 = inversesqrt(_a0368);
        _TMP363 = 1.00000000E+00/_TMP211;
        _diff0372 = _TMP7.xyz - _TMP11.xyz;
        _Y0372 = dot(_diff0372, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0372 = 5.31519055E-01*(_diff0372.z - _Y0372);
        _Cr0372 = 6.78149998E-01*(_diff0372.x - _Y0372);
        _a0376 = _Y0372*_Y0372 + _Cb0372*_Cb0372 + _Cr0372*_Cr0372;
        _TMP211 = inversesqrt(_a0376);
        _TMP371 = 1.00000000E+00/_TMP211;
        _dist_00_0210218 = _TMP339 + _TMP347 + _TMP355 + _TMP363 + 4.00000000E+00*_TMP371;
        _dominantGradient10218 = 3.59999990E+00*_dist_03_0110218 < _dist_00_0210218;
        if (_dist_03_0110218 < _dist_00_0210218 && _TMP263 != _TMP267 && _TMP263 != _TMP275) { // if begin
            if (_dominantGradient10218) { // if begin
                _TMP32 = 2;
            } else {
                _TMP32 = 1;
            } // end if
            _TMP31 = _TMP32;
        } else {
            _TMP31 = 0;
        } // end if
        _blendResult0218.z = _TMP31;
    } // end if
    if (!(_TMP283 == _TMP263 && _TMP279 == _TMP275 || _TMP283 == _TMP279 && _TMP263 == _TMP275)) { // if begin
        _diff0380 = _TMP17.xyz - _TMP6.xyz;
        _Y0380 = dot(_diff0380, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0380 = 5.31519055E-01*(_diff0380.z - _Y0380);
        _Cr0380 = 6.78149998E-01*(_diff0380.x - _Y0380);
        _a0384 = _Y0380*_Y0380 + _Cb0380*_Cb0380 + _Cr0380*_Cr0380;
        _TMP211 = inversesqrt(_a0384);
        _TMP379 = 1.00000000E+00/_TMP211;
        _diff0388 = _TMP6.xyz - _TMP4.xyz;
        _Y0388 = dot(_diff0388, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0388 = 5.31519055E-01*(_diff0388.z - _Y0388);
        _Cr0388 = 6.78149998E-01*(_diff0388.x - _Y0388);
        _a0392 = _Y0388*_Y0388 + _Cb0388*_Cb0388 + _Cr0388*_Cr0388;
        _TMP211 = inversesqrt(_a0392);
        _TMP387 = 1.00000000E+00/_TMP211;
        _diff0396 = _TMP12.xyz - _TMP10.xyz;
        _Y0396 = dot(_diff0396, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0396 = 5.31519055E-01*(_diff0396.z - _Y0396);
        _Cr0396 = 6.78149998E-01*(_diff0396.x - _Y0396);
        _a0400 = _Y0396*_Y0396 + _Cb0396*_Cb0396 + _Cr0396*_Cr0396;
        _TMP211 = inversesqrt(_a0400);
        _TMP395 = 1.00000000E+00/_TMP211;
        _diff0404 = _TMP10.xyz - _TMP8.xyz;
        _Y0404 = dot(_diff0404, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0404 = 5.31519055E-01*(_diff0404.z - _Y0404);
        _Cr0404 = 6.78149998E-01*(_diff0404.x - _Y0404);
        _a0408 = _Y0404*_Y0404 + _Cb0404*_Cb0404 + _Cr0404*_Cr0404;
        _TMP211 = inversesqrt(_a0408);
        _TMP403 = 1.00000000E+00/_TMP211;
        _diff0412 = _TMP9.xyz - _TMP7.xyz;
        _Y0412 = dot(_diff0412, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0412 = 5.31519055E-01*(_diff0412.z - _Y0412);
        _Cr0412 = 6.78149998E-01*(_diff0412.x - _Y0412);
        _a0416 = _Y0412*_Y0412 + _Cb0412*_Cb0412 + _Cr0412*_Cr0412;
        _TMP211 = inversesqrt(_a0416);
        _TMP411 = 1.00000000E+00/_TMP211;
        _dist_04_0010218 = _TMP379 + _TMP387 + _TMP395 + _TMP403 + 4.00000000E+00*_TMP411;
        _diff0420 = _TMP16.xyz - _TMP9.xyz;
        _Y0420 = dot(_diff0420, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0420 = 5.31519055E-01*(_diff0420.z - _Y0420);
        _Cr0420 = 6.78149998E-01*(_diff0420.x - _Y0420);
        _a0424 = _Y0420*_Y0420 + _Cb0420*_Cb0420 + _Cr0420*_Cr0420;
        _TMP211 = inversesqrt(_a0424);
        _TMP419 = 1.00000000E+00/_TMP211;
        _diff0428 = _TMP9.xyz - _TMP13.xyz;
        _Y0428 = dot(_diff0428, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0428 = 5.31519055E-01*(_diff0428.z - _Y0428);
        _Cr0428 = 6.78149998E-01*(_diff0428.x - _Y0428);
        _a0432 = _Y0428*_Y0428 + _Cb0428*_Cb0428 + _Cr0428*_Cr0428;
        _TMP211 = inversesqrt(_a0432);
        _TMP427 = 1.00000000E+00/_TMP211;
        _diff0436 = _TMP3.xyz - _TMP7.xyz;
        _Y0436 = dot(_diff0436, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0436 = 5.31519055E-01*(_diff0436.z - _Y0436);
        _Cr0436 = 6.78149998E-01*(_diff0436.x - _Y0436);
        _a0440 = _Y0436*_Y0436 + _Cb0436*_Cb0436 + _Cr0436*_Cr0436;
        _TMP211 = inversesqrt(_a0440);
        _TMP435 = 1.00000000E+00/_TMP211;
        _diff0444 = _TMP7.xyz - _TMP11.xyz;
        _Y0444 = dot(_diff0444, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0444 = 5.31519055E-01*(_diff0444.z - _Y0444);
        _Cr0444 = 6.78149998E-01*(_diff0444.x - _Y0444);
        _a0448 = _Y0444*_Y0444 + _Cb0444*_Cb0444 + _Cr0444*_Cr0444;
        _TMP211 = inversesqrt(_a0448);
        _TMP443 = 1.00000000E+00/_TMP211;
        _diff0452 = _TMP6.xyz - _TMP10.xyz;
        _Y0452 = dot(_diff0452, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0452 = 5.31519055E-01*(_diff0452.z - _Y0452);
        _Cr0452 = 6.78149998E-01*(_diff0452.x - _Y0452);
        _a0456 = _Y0452*_Y0452 + _Cb0452*_Cb0452 + _Cr0452*_Cr0452;
        _TMP211 = inversesqrt(_a0456);
        _TMP451 = 1.00000000E+00/_TMP211;
        _dist_05_0310218 = _TMP419 + _TMP427 + _TMP435 + _TMP443 + 4.00000000E+00*_TMP451;
        _dominantGradient20218 = 3.59999990E+00*_dist_05_0310218 < _dist_04_0010218;
        if (_dist_04_0010218 > _dist_05_0310218 && _TMP263 != _TMP283 && _TMP263 != _TMP275) { // if begin
            if (_dominantGradient20218) { // if begin
                _TMP44 = 2;
            } else {
                _TMP44 = 1;
            } // end if
            _TMP43 = _TMP44;
        } else {
            _TMP43 = 0;
        } // end if
        _blendResult0218.w = _TMP43;
    } // end if
    if (!(_TMP291 == _TMP295 && _TMP263 == _TMP267 || _TMP291 == _TMP263 && _TMP295 == _TMP267)) { // if begin
        _diff0460 = _TMP6.xyz - _TMP4.xyz;
        _Y0460 = dot(_diff0460, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0460 = 5.31519055E-01*(_diff0460.z - _Y0460);
        _Cr0460 = 6.78149998E-01*(_diff0460.x - _Y0460);
        _a0464 = _Y0460*_Y0460 + _Cb0460*_Cb0460 + _Cr0460*_Cr0460;
        _TMP211 = inversesqrt(_a0464);
        _TMP459 = 1.00000000E+00/_TMP211;
        _diff0468 = _TMP4.xyz - _TMP2.xyz;
        _Y0468 = dot(_diff0468, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0468 = 5.31519055E-01*(_diff0468.z - _Y0468);
        _Cr0468 = 6.78149998E-01*(_diff0468.x - _Y0468);
        _a0472 = _Y0468*_Y0468 + _Cb0468*_Cb0468 + _Cr0468*_Cr0468;
        _TMP211 = inversesqrt(_a0472);
        _TMP467 = 1.00000000E+00/_TMP211;
        _diff0476 = _TMP10.xyz - _TMP8.xyz;
        _Y0476 = dot(_diff0476, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0476 = 5.31519055E-01*(_diff0476.z - _Y0476);
        _Cr0476 = 6.78149998E-01*(_diff0476.x - _Y0476);
        _a0480 = _Y0476*_Y0476 + _Cb0476*_Cb0476 + _Cr0476*_Cr0476;
        _TMP211 = inversesqrt(_a0480);
        _TMP475 = 1.00000000E+00/_TMP211;
        _diff0484 = _TMP8.xyz - _TMP18.xyz;
        _Y0484 = dot(_diff0484, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0484 = 5.31519055E-01*(_diff0484.z - _Y0484);
        _Cr0484 = 6.78149998E-01*(_diff0484.x - _Y0484);
        _a0488 = _Y0484*_Y0484 + _Cb0484*_Cb0484 + _Cr0484*_Cr0484;
        _TMP211 = inversesqrt(_a0488);
        _TMP483 = 1.00000000E+00/_TMP211;
        _diff0492 = _TMP7.xyz - _TMP5.xyz;
        _Y0492 = dot(_diff0492, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0492 = 5.31519055E-01*(_diff0492.z - _Y0492);
        _Cr0492 = 6.78149998E-01*(_diff0492.x - _Y0492);
        _a0496 = _Y0492*_Y0492 + _Cb0492*_Cb0492 + _Cr0492*_Cr0492;
        _TMP211 = inversesqrt(_a0496);
        _TMP491 = 1.00000000E+00/_TMP211;
        _dist_00_0810218 = _TMP459 + _TMP467 + _TMP475 + _TMP483 + 4.00000000E+00*_TMP491;
        _diff0500 = _TMP3.xyz - _TMP7.xyz;
        _Y0500 = dot(_diff0500, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0500 = 5.31519055E-01*(_diff0500.z - _Y0500);
        _Cr0500 = 6.78149998E-01*(_diff0500.x - _Y0500);
        _a0504 = _Y0500*_Y0500 + _Cb0500*_Cb0500 + _Cr0500*_Cr0500;
        _TMP211 = inversesqrt(_a0504);
        _TMP499 = 1.00000000E+00/_TMP211;
        _diff0508 = _TMP7.xyz - _TMP11.xyz;
        _Y0508 = dot(_diff0508, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0508 = 5.31519055E-01*(_diff0508.z - _Y0508);
        _Cr0508 = 6.78149998E-01*(_diff0508.x - _Y0508);
        _a0512 = _Y0508*_Y0508 + _Cb0508*_Cb0508 + _Cr0508*_Cr0508;
        _TMP211 = inversesqrt(_a0512);
        _TMP507 = 1.00000000E+00/_TMP211;
        _diff0516 = _TMP1.xyz - _TMP5.xyz;
        _Y0516 = dot(_diff0516, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0516 = 5.31519055E-01*(_diff0516.z - _Y0516);
        _Cr0516 = 6.78149998E-01*(_diff0516.x - _Y0516);
        _a0520 = _Y0516*_Y0516 + _Cb0516*_Cb0516 + _Cr0516*_Cr0516;
        _TMP211 = inversesqrt(_a0520);
        _TMP515 = 1.00000000E+00/_TMP211;
        _diff0524 = _TMP5.xyz - _TMP19.xyz;
        _Y0524 = dot(_diff0524, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0524 = 5.31519055E-01*(_diff0524.z - _Y0524);
        _Cr0524 = 6.78149998E-01*(_diff0524.x - _Y0524);
        _a0528 = _Y0524*_Y0524 + _Cb0524*_Cb0524 + _Cr0524*_Cr0524;
        _TMP211 = inversesqrt(_a0528);
        _TMP523 = 1.00000000E+00/_TMP211;
        _diff0532 = _TMP4.xyz - _TMP8.xyz;
        _Y0532 = dot(_diff0532, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0532 = 5.31519055E-01*(_diff0532.z - _Y0532);
        _Cr0532 = 6.78149998E-01*(_diff0532.x - _Y0532);
        _a0536 = _Y0532*_Y0532 + _Cb0532*_Cb0532 + _Cr0532*_Cr0532;
        _TMP211 = inversesqrt(_a0536);
        _TMP531 = 1.00000000E+00/_TMP211;
        _dist_07_0110218 = _TMP499 + _TMP507 + _TMP515 + _TMP523 + 4.00000000E+00*_TMP531;
        _dominantGradient30218 = 3.59999990E+00*_dist_07_0110218 < _dist_00_0810218;
        if (_dist_00_0810218 > _dist_07_0110218 && _TMP263 != _TMP291 && _TMP263 != _TMP267) { // if begin
            if (_dominantGradient30218) { // if begin
                _TMP56 = 2;
            } else {
                _TMP56 = 1;
            } // end if
            _TMP55 = _TMP56;
        } else {
            _TMP55 = 0;
        } // end if
        _blendResult0218.y = _TMP55;
    } // end if
    if (!(_TMP287 == _TMP291 && _TMP283 == _TMP263 || _TMP287 == _TMP283 && _TMP291 == _TMP263)) { // if begin
        _diff0540 = _TMP16.xyz - _TMP3.xyz;
        _Y0540 = dot(_diff0540, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0540 = 5.31519055E-01*(_diff0540.z - _Y0540);
        _Cr0540 = 6.78149998E-01*(_diff0540.x - _Y0540);
        _a0544 = _Y0540*_Y0540 + _Cb0540*_Cb0540 + _Cr0540*_Cr0540;
        _TMP211 = inversesqrt(_a0544);
        _TMP539 = 1.00000000E+00/_TMP211;
        _diff0548 = _TMP3.xyz - _TMP1.xyz;
        _Y0548 = dot(_diff0548, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0548 = 5.31519055E-01*(_diff0548.z - _Y0548);
        _Cr0548 = 6.78149998E-01*(_diff0548.x - _Y0548);
        _a0552 = _Y0548*_Y0548 + _Cb0548*_Cb0548 + _Cr0548*_Cr0548;
        _TMP211 = inversesqrt(_a0552);
        _TMP547 = 1.00000000E+00/_TMP211;
        _diff0556 = _TMP9.xyz - _TMP7.xyz;
        _Y0556 = dot(_diff0556, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0556 = 5.31519055E-01*(_diff0556.z - _Y0556);
        _Cr0556 = 6.78149998E-01*(_diff0556.x - _Y0556);
        _a0560 = _Y0556*_Y0556 + _Cb0556*_Cb0556 + _Cr0556*_Cr0556;
        _TMP211 = inversesqrt(_a0560);
        _TMP555 = 1.00000000E+00/_TMP211;
        _diff0564 = _TMP7.xyz - _TMP5.xyz;
        _Y0564 = dot(_diff0564, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0564 = 5.31519055E-01*(_diff0564.z - _Y0564);
        _Cr0564 = 6.78149998E-01*(_diff0564.x - _Y0564);
        _a0568 = _Y0564*_Y0564 + _Cb0564*_Cb0564 + _Cr0564*_Cr0564;
        _TMP211 = inversesqrt(_a0568);
        _TMP563 = 1.00000000E+00/_TMP211;
        _diff0572 = _TMP6.xyz - _TMP4.xyz;
        _Y0572 = dot(_diff0572, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0572 = 5.31519055E-01*(_diff0572.z - _Y0572);
        _Cr0572 = 6.78149998E-01*(_diff0572.x - _Y0572);
        _a0576 = _Y0572*_Y0572 + _Cb0572*_Cb0572 + _Cr0572*_Cr0572;
        _TMP211 = inversesqrt(_a0576);
        _TMP571 = 1.00000000E+00/_TMP211;
        _dist_05_0710218 = _TMP539 + _TMP547 + _TMP555 + _TMP563 + 4.00000000E+00*_TMP571;
        _diff0580 = _TMP15.xyz - _TMP6.xyz;
        _Y0580 = dot(_diff0580, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0580 = 5.31519055E-01*(_diff0580.z - _Y0580);
        _Cr0580 = 6.78149998E-01*(_diff0580.x - _Y0580);
        _a0584 = _Y0580*_Y0580 + _Cb0580*_Cb0580 + _Cr0580*_Cr0580;
        _TMP211 = inversesqrt(_a0584);
        _TMP579 = 1.00000000E+00/_TMP211;
        _diff0588 = _TMP6.xyz - _TMP10.xyz;
        _Y0588 = dot(_diff0588, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0588 = 5.31519055E-01*(_diff0588.z - _Y0588);
        _Cr0588 = 6.78149998E-01*(_diff0588.x - _Y0588);
        _a0592 = _Y0588*_Y0588 + _Cb0588*_Cb0588 + _Cr0588*_Cr0588;
        _TMP211 = inversesqrt(_a0592);
        _TMP587 = 1.00000000E+00/_TMP211;
        _diff0596 = _TMP0.xyz - _TMP4.xyz;
        _Y0596 = dot(_diff0596, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0596 = 5.31519055E-01*(_diff0596.z - _Y0596);
        _Cr0596 = 6.78149998E-01*(_diff0596.x - _Y0596);
        _a0600 = _Y0596*_Y0596 + _Cb0596*_Cb0596 + _Cr0596*_Cr0596;
        _TMP211 = inversesqrt(_a0600);
        _TMP595 = 1.00000000E+00/_TMP211;
        _diff0604 = _TMP4.xyz - _TMP8.xyz;
        _Y0604 = dot(_diff0604, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0604 = 5.31519055E-01*(_diff0604.z - _Y0604);
        _Cr0604 = 6.78149998E-01*(_diff0604.x - _Y0604);
        _a0608 = _Y0604*_Y0604 + _Cb0604*_Cb0604 + _Cr0604*_Cr0604;
        _TMP211 = inversesqrt(_a0608);
        _TMP603 = 1.00000000E+00/_TMP211;
        _diff0612 = _TMP3.xyz - _TMP7.xyz;
        _Y0612 = dot(_diff0612, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0612 = 5.31519055E-01*(_diff0612.z - _Y0612);
        _Cr0612 = 6.78149998E-01*(_diff0612.x - _Y0612);
        _a0616 = _Y0612*_Y0612 + _Cb0612*_Cb0612 + _Cr0612*_Cr0612;
        _TMP211 = inversesqrt(_a0616);
        _TMP611 = 1.00000000E+00/_TMP211;
        _dist_06_0010218 = _TMP579 + _TMP587 + _TMP595 + _TMP603 + 4.00000000E+00*_TMP611;
        _dominantGradient40218 = 3.59999990E+00*_dist_05_0710218 < _dist_06_0010218;
        if (_dist_05_0710218 < _dist_06_0010218 && _TMP263 != _TMP283 && _TMP263 != _TMP291) { // if begin
            if (_dominantGradient40218) { // if begin
                _TMP68 = 2;
            } else {
                _TMP68 = 1;
            } // end if
            _TMP67 = _TMP68;
        } else {
            _TMP67 = 0;
        } // end if
        _blendResult0218.x = _TMP67;
    } // end if
    _dst0218[0] = _TMP7.xyz;
    _dst0218[1] = _TMP7.xyz;
    _dst0218[2] = _TMP7.xyz;
    _dst0218[3] = _TMP7.xyz;
    _dst0218[4] = _TMP7.xyz;
    _dst0218[5] = _TMP7.xyz;
    _dst0218[6] = _TMP7.xyz;
    _dst0218[7] = _TMP7.xyz;
    _dst0218[8] = _TMP7.xyz;
    _dst0218[9] = _TMP7.xyz;
    _dst0218[10] = _TMP7.xyz;
    _dst0218[11] = _TMP7.xyz;
    _dst0218[12] = _TMP7.xyz;
    _dst0218[13] = _TMP7.xyz;
    _dst0218[14] = _TMP7.xyz;
    _dst0218[15] = _TMP7.xyz;
    _a1094 = bvec4(!(_blendResult0218.x == 0), !(_blendResult0218.y == 0), !(_blendResult0218.z == 0), !(_blendResult0218.w == 0));
    _TMP1091 = _a1094.x || _a1094.y || _a1094.z || _a1094.w;
    if (_TMP1091) { // if begin
        _diff0620 = _TMP8.xyz - _TMP9.xyz;
        _Y0620 = dot(_diff0620, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0620 = 5.31519055E-01*(_diff0620.z - _Y0620);
        _Cr0620 = 6.78149998E-01*(_diff0620.x - _Y0620);
        _a0624 = _Y0620*_Y0620 + _Cb0620*_Cb0620 + _Cr0620*_Cr0620;
        _TMP211 = inversesqrt(_a0624);
        _TMP619 = 1.00000000E+00/_TMP211;
        _diff0628 = _TMP10.xyz - _TMP5.xyz;
        _Y0628 = dot(_diff0628, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0628 = 5.31519055E-01*(_diff0628.z - _Y0628);
        _Cr0628 = 6.78149998E-01*(_diff0628.x - _Y0628);
        _a0632 = _Y0628*_Y0628 + _Cb0628*_Cb0628 + _Cr0628*_Cr0628;
        _TMP211 = inversesqrt(_a0632);
        _TMP627 = 1.00000000E+00/_TMP211;
        _haveShallowLine10218 = 2.20000005E+00*_TMP619 <= _TMP627 && _TMP263 != _TMP279 && _TMP283 != _TMP279;
        _haveSteepLine10218 = 2.20000005E+00*_TMP627 <= _TMP619 && _TMP263 != _TMP295 && _TMP291 != _TMP295;
        _needBlend10218 = _blendResult0218.z != 0;
        _diff0638 = _TMP7.xyz - _TMP9.xyz;
        _Y0638 = dot(_diff0638, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0638 = 5.31519055E-01*(_diff0638.z - _Y0638);
        _Cr0638 = 6.78149998E-01*(_diff0638.x - _Y0638);
        _a0642 = _Y0638*_Y0638 + _Cb0638*_Cb0638 + _Cr0638*_Cr0638;
        _TMP211 = inversesqrt(_a0642);
        _TMP637 = 1.00000000E+00/_TMP211;
        _TMP69 = _TMP637 < 1.17647059E-01;
        _diff0648 = _TMP7.xyz - _TMP5.xyz;
        _Y0648 = dot(_diff0648, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0648 = 5.31519055E-01*(_diff0648.z - _Y0648);
        _Cr0648 = 6.78149998E-01*(_diff0648.x - _Y0648);
        _a0652 = _Y0648*_Y0648 + _Cb0648*_Cb0648 + _Cr0648*_Cr0648;
        _TMP211 = inversesqrt(_a0652);
        _TMP647 = 1.00000000E+00/_TMP211;
        _TMP70 = _TMP647 < 1.17647059E-01;
        _diff0658 = _TMP9.xyz - _TMP10.xyz;
        _Y0658 = dot(_diff0658, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0658 = 5.31519055E-01*(_diff0658.z - _Y0658);
        _Cr0658 = 6.78149998E-01*(_diff0658.x - _Y0658);
        _a0662 = _Y0658*_Y0658 + _Cb0658*_Cb0658 + _Cr0658*_Cr0658;
        _TMP211 = inversesqrt(_a0662);
        _TMP657 = 1.00000000E+00/_TMP211;
        _TMP71 = _TMP657 < 1.17647059E-01;
        _diff0668 = _TMP10.xyz - _TMP11.xyz;
        _Y0668 = dot(_diff0668, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0668 = 5.31519055E-01*(_diff0668.z - _Y0668);
        _Cr0668 = 6.78149998E-01*(_diff0668.x - _Y0668);
        _a0672 = _Y0668*_Y0668 + _Cb0668*_Cb0668 + _Cr0668*_Cr0668;
        _TMP211 = inversesqrt(_a0672);
        _TMP667 = 1.00000000E+00/_TMP211;
        _TMP72 = _TMP667 < 1.17647059E-01;
        _diff0678 = _TMP11.xyz - _TMP8.xyz;
        _Y0678 = dot(_diff0678, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0678 = 5.31519055E-01*(_diff0678.z - _Y0678);
        _Cr0678 = 6.78149998E-01*(_diff0678.x - _Y0678);
        _a0682 = _Y0678*_Y0678 + _Cb0678*_Cb0678 + _Cr0678*_Cr0678;
        _TMP211 = inversesqrt(_a0682);
        _TMP677 = 1.00000000E+00/_TMP211;
        _TMP73 = _TMP677 < 1.17647059E-01;
        _diff0688 = _TMP8.xyz - _TMP5.xyz;
        _Y0688 = dot(_diff0688, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0688 = 5.31519055E-01*(_diff0688.z - _Y0688);
        _Cr0688 = 6.78149998E-01*(_diff0688.x - _Y0688);
        _a0692 = _Y0688*_Y0688 + _Cb0688*_Cb0688 + _Cr0688*_Cr0688;
        _TMP211 = inversesqrt(_a0692);
        _TMP687 = 1.00000000E+00/_TMP211;
        _TMP74 = _TMP687 < 1.17647059E-01;
        _diff0698 = _TMP7.xyz - _TMP11.xyz;
        _Y0698 = dot(_diff0698, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0698 = 5.31519055E-01*(_diff0698.z - _Y0698);
        _Cr0698 = 6.78149998E-01*(_diff0698.x - _Y0698);
        _a0702 = _Y0698*_Y0698 + _Cb0698*_Cb0698 + _Cr0698*_Cr0698;
        _TMP211 = inversesqrt(_a0702);
        _TMP697 = 1.00000000E+00/_TMP211;
        _TMP75 = _TMP697 < 1.17647059E-01;
        _doLineBlend10218 = _blendResult0218.z >= 2 || !(_blendResult0218.y != 0 && !_TMP69 || _blendResult0218.w != 0 && !_TMP70 || _TMP71 && _TMP72 && _TMP73 && _TMP74 && !_TMP75);
        _diff0706 = _TMP7.xyz - _TMP8.xyz;
        _Y0706 = dot(_diff0706, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0706 = 5.31519055E-01*(_diff0706.z - _Y0706);
        _Cr0706 = 6.78149998E-01*(_diff0706.x - _Y0706);
        _a0710 = _Y0706*_Y0706 + _Cb0706*_Cb0706 + _Cr0706*_Cr0706;
        _TMP211 = inversesqrt(_a0710);
        _TMP705 = 1.00000000E+00/_TMP211;
        _diff0714 = _TMP7.xyz - _TMP10.xyz;
        _Y0714 = dot(_diff0714, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0714 = 5.31519055E-01*(_diff0714.z - _Y0714);
        _Cr0714 = 6.78149998E-01*(_diff0714.x - _Y0714);
        _a0718 = _Y0714*_Y0714 + _Cb0714*_Cb0714 + _Cr0714*_Cr0714;
        _TMP211 = inversesqrt(_a0718);
        _TMP713 = 1.00000000E+00/_TMP211;
        if (_TMP705 <= _TMP713) { // if begin
            _TMP76 = _TMP8.xyz;
        } else {
            _TMP76 = _TMP10.xyz;
        } // end if
        if (_needBlend10218 && _doLineBlend10218) { // if begin
            if (_haveShallowLine10218) { // if begin
                if (_haveSteepLine10218) { // if begin
                    _TMP81 = 3.33333343E-01;
                } else {
                    _TMP81 = 2.50000000E-01;
                } // end if
                _TMP80 = _TMP81;
            } else {
                if (_haveSteepLine10218) { // if begin
                    _TMP82 = 2.50000000E-01;
                } else {
                    _TMP82 = 0.00000000E+00;
                } // end if
                _TMP80 = _TMP82;
            } // end if
            _TMP79 = _TMP80;
        } else {
            _TMP79 = 0.00000000E+00;
        } // end if
        _t0722 = float(_TMP79);
        _dst0218[2] = _TMP7.xyz + _t0722*(_TMP76 - _TMP7.xyz);
        if (_needBlend10218 && _doLineBlend10218 && _haveSteepLine10218) { // if begin
            _TMP83 = 2.50000000E-01;
        } else {
            _TMP83 = 0.00000000E+00;
        } // end if
        _t0724 = float(_TMP83);
        _dst0218[9] = _TMP7.xyz + _t0724*(_TMP76 - _TMP7.xyz);
        if (_needBlend10218 && _doLineBlend10218 && _haveSteepLine10218) { // if begin
            _TMP84 = 7.50000000E-01;
        } else {
            _TMP84 = 0.00000000E+00;
        } // end if
        _t0726 = float(_TMP84);
        _dst0218[10] = _TMP7.xyz + _t0726*(_TMP76 - _TMP7.xyz);
        if (_needBlend10218) { // if begin
            if (_doLineBlend10218) { // if begin
                if (_haveSteepLine10218) { // if begin
                    _TMP87 = 1.00000000E+00;
                } else {
                    if (_haveShallowLine10218) { // if begin
                        _TMP88 = 7.50000000E-01;
                    } else {
                        _TMP88 = 5.00000000E-01;
                    } // end if
                    _TMP87 = _TMP88;
                } // end if
                _TMP86 = _TMP87;
            } else {
                _TMP86 = 8.67770463E-02;
            } // end if
            _TMP85 = _TMP86;
        } else {
            _TMP85 = 0.00000000E+00;
        } // end if
        _t0728 = float(_TMP85);
        _dst0218[11] = _TMP7.xyz + _t0728*(_TMP76 - _TMP7.xyz);
        if (_needBlend10218) { // if begin
            if (_doLineBlend10218) { // if begin
                _TMP90 = 1.00000000E+00;
            } else {
                _TMP90 = 6.84853256E-01;
            } // end if
            _TMP89 = _TMP90;
        } else {
            _TMP89 = 0.00000000E+00;
        } // end if
        _t0730 = float(_TMP89);
        _dst0218[12] = _TMP7.xyz + _t0730*(_TMP76 - _TMP7.xyz);
        if (_needBlend10218) { // if begin
            if (_doLineBlend10218) { // if begin
                if (_haveShallowLine10218) { // if begin
                    _TMP93 = 1.00000000E+00;
                } else {
                    if (_haveSteepLine10218) { // if begin
                        _TMP94 = 7.50000000E-01;
                    } else {
                        _TMP94 = 5.00000000E-01;
                    } // end if
                    _TMP93 = _TMP94;
                } // end if
                _TMP92 = _TMP93;
            } else {
                _TMP92 = 8.67770463E-02;
            } // end if
            _TMP91 = _TMP92;
        } else {
            _TMP91 = 0.00000000E+00;
        } // end if
        _t0732 = float(_TMP91);
        _dst0218[13] = _TMP7.xyz + _t0732*(_TMP76 - _TMP7.xyz);
        if (_needBlend10218 && _doLineBlend10218 && _haveShallowLine10218) { // if begin
            _TMP95 = 7.50000000E-01;
        } else {
            _TMP95 = 0.00000000E+00;
        } // end if
        _t0734 = float(_TMP95);
        _dst0218[14] = _TMP7.xyz + _t0734*(_TMP76 - _TMP7.xyz);
        if (_needBlend10218 && _doLineBlend10218 && _haveShallowLine10218) { // if begin
            _TMP96 = 2.50000000E-01;
        } else {
            _TMP96 = 0.00000000E+00;
        } // end if
        _t0736 = float(_TMP96);
        _dst0218[15] = _TMP7.xyz + _t0736*(_TMP76 - _TMP7.xyz);
        _diff0738 = _TMP4.xyz - _TMP11.xyz;
        _Y0738 = dot(_diff0738, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0738 = 5.31519055E-01*(_diff0738.z - _Y0738);
        _Cr0738 = 6.78149998E-01*(_diff0738.x - _Y0738);
        _a0742 = _Y0738*_Y0738 + _Cb0738*_Cb0738 + _Cr0738*_Cr0738;
        _TMP211 = inversesqrt(_a0742);
        _TMP737 = 1.00000000E+00/_TMP211;
        _diff0746 = _TMP8.xyz - _TMP3.xyz;
        _Y0746 = dot(_diff0746, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0746 = 5.31519055E-01*(_diff0746.z - _Y0746);
        _Cr0746 = 6.78149998E-01*(_diff0746.x - _Y0746);
        _a0750 = _Y0746*_Y0746 + _Cb0746*_Cb0746 + _Cr0746*_Cr0746;
        _TMP211 = inversesqrt(_a0750);
        _TMP745 = 1.00000000E+00/_TMP211;
        _haveShallowLine10218 = 2.20000005E+00*_TMP737 <= _TMP745 && _TMP263 != _TMP271 && _TMP275 != _TMP271;
        _haveSteepLine10218 = 2.20000005E+00*_TMP745 <= _TMP737 && _TMP263 != _TMP287 && _TMP283 != _TMP287;
        _needBlend10218 = _blendResult0218.y != 0;
        _diff0756 = _TMP7.xyz - _TMP11.xyz;
        _Y0756 = dot(_diff0756, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0756 = 5.31519055E-01*(_diff0756.z - _Y0756);
        _Cr0756 = 6.78149998E-01*(_diff0756.x - _Y0756);
        _a0760 = _Y0756*_Y0756 + _Cb0756*_Cb0756 + _Cr0756*_Cr0756;
        _TMP211 = inversesqrt(_a0760);
        _TMP755 = 1.00000000E+00/_TMP211;
        _TMP97 = _TMP755 < 1.17647059E-01;
        _diff0766 = _TMP7.xyz - _TMP3.xyz;
        _Y0766 = dot(_diff0766, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0766 = 5.31519055E-01*(_diff0766.z - _Y0766);
        _Cr0766 = 6.78149998E-01*(_diff0766.x - _Y0766);
        _a0770 = _Y0766*_Y0766 + _Cb0766*_Cb0766 + _Cr0766*_Cr0766;
        _TMP211 = inversesqrt(_a0770);
        _TMP765 = 1.00000000E+00/_TMP211;
        _TMP98 = _TMP765 < 1.17647059E-01;
        _diff0776 = _TMP11.xyz - _TMP8.xyz;
        _Y0776 = dot(_diff0776, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0776 = 5.31519055E-01*(_diff0776.z - _Y0776);
        _Cr0776 = 6.78149998E-01*(_diff0776.x - _Y0776);
        _a0780 = _Y0776*_Y0776 + _Cb0776*_Cb0776 + _Cr0776*_Cr0776;
        _TMP211 = inversesqrt(_a0780);
        _TMP775 = 1.00000000E+00/_TMP211;
        _TMP99 = _TMP775 < 1.17647059E-01;
        _diff0786 = _TMP8.xyz - _TMP5.xyz;
        _Y0786 = dot(_diff0786, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0786 = 5.31519055E-01*(_diff0786.z - _Y0786);
        _Cr0786 = 6.78149998E-01*(_diff0786.x - _Y0786);
        _a0790 = _Y0786*_Y0786 + _Cb0786*_Cb0786 + _Cr0786*_Cr0786;
        _TMP211 = inversesqrt(_a0790);
        _TMP785 = 1.00000000E+00/_TMP211;
        _TMP100 = _TMP785 < 1.17647059E-01;
        _diff0796 = _TMP5.xyz - _TMP4.xyz;
        _Y0796 = dot(_diff0796, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0796 = 5.31519055E-01*(_diff0796.z - _Y0796);
        _Cr0796 = 6.78149998E-01*(_diff0796.x - _Y0796);
        _a0800 = _Y0796*_Y0796 + _Cb0796*_Cb0796 + _Cr0796*_Cr0796;
        _TMP211 = inversesqrt(_a0800);
        _TMP795 = 1.00000000E+00/_TMP211;
        _TMP101 = _TMP795 < 1.17647059E-01;
        _diff0806 = _TMP4.xyz - _TMP3.xyz;
        _Y0806 = dot(_diff0806, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0806 = 5.31519055E-01*(_diff0806.z - _Y0806);
        _Cr0806 = 6.78149998E-01*(_diff0806.x - _Y0806);
        _a0810 = _Y0806*_Y0806 + _Cb0806*_Cb0806 + _Cr0806*_Cr0806;
        _TMP211 = inversesqrt(_a0810);
        _TMP805 = 1.00000000E+00/_TMP211;
        _TMP102 = _TMP805 < 1.17647059E-01;
        _diff0816 = _TMP7.xyz - _TMP5.xyz;
        _Y0816 = dot(_diff0816, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0816 = 5.31519055E-01*(_diff0816.z - _Y0816);
        _Cr0816 = 6.78149998E-01*(_diff0816.x - _Y0816);
        _a0820 = _Y0816*_Y0816 + _Cb0816*_Cb0816 + _Cr0816*_Cr0816;
        _TMP211 = inversesqrt(_a0820);
        _TMP815 = 1.00000000E+00/_TMP211;
        _TMP103 = _TMP815 < 1.17647059E-01;
        _doLineBlend10218 = _blendResult0218.y >= 2 || !(_blendResult0218.x != 0 && !_TMP97 || _blendResult0218.z != 0 && !_TMP98 || _TMP99 && _TMP100 && _TMP101 && _TMP102 && !_TMP103);
        _diff0824 = _TMP7.xyz - _TMP4.xyz;
        _Y0824 = dot(_diff0824, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0824 = 5.31519055E-01*(_diff0824.z - _Y0824);
        _Cr0824 = 6.78149998E-01*(_diff0824.x - _Y0824);
        _a0828 = _Y0824*_Y0824 + _Cb0824*_Cb0824 + _Cr0824*_Cr0824;
        _TMP211 = inversesqrt(_a0828);
        _TMP823 = 1.00000000E+00/_TMP211;
        _diff0832 = _TMP7.xyz - _TMP8.xyz;
        _Y0832 = dot(_diff0832, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0832 = 5.31519055E-01*(_diff0832.z - _Y0832);
        _Cr0832 = 6.78149998E-01*(_diff0832.x - _Y0832);
        _a0836 = _Y0832*_Y0832 + _Cb0832*_Cb0832 + _Cr0832*_Cr0832;
        _TMP211 = inversesqrt(_a0836);
        _TMP831 = 1.00000000E+00/_TMP211;
        if (_TMP823 <= _TMP831) { // if begin
            _TMP104 = _TMP4.xyz;
        } else {
            _TMP104 = _TMP8.xyz;
        } // end if
        if (_needBlend10218 && _doLineBlend10218) { // if begin
            if (_haveShallowLine10218) { // if begin
                if (_haveSteepLine10218) { // if begin
                    _TMP109 = 3.33333343E-01;
                } else {
                    _TMP109 = 2.50000000E-01;
                } // end if
                _TMP108 = _TMP109;
            } else {
                if (_haveSteepLine10218) { // if begin
                    _TMP110 = 2.50000000E-01;
                } else {
                    _TMP110 = 0.00000000E+00;
                } // end if
                _TMP108 = _TMP110;
            } // end if
            _TMP107 = _TMP108;
        } else {
            _TMP107 = 0.00000000E+00;
        } // end if
        _t0840 = float(_TMP107);
        _dst0218[1] = _TMP7.xyz + _t0840*(_TMP104 - _TMP7.xyz);
        if (_needBlend10218 && _doLineBlend10218 && _haveSteepLine10218) { // if begin
            _TMP111 = 2.50000000E-01;
        } else {
            _TMP111 = 0.00000000E+00;
        } // end if
        _t0842 = float(_TMP111);
        _dst0218[6] = _TMP7.xyz + _t0842*(_TMP104 - _TMP7.xyz);
        if (_needBlend10218 && _doLineBlend10218 && _haveSteepLine10218) { // if begin
            _TMP112 = 7.50000000E-01;
        } else {
            _TMP112 = 0.00000000E+00;
        } // end if
        _t0844 = float(_TMP112);
        _dst0218[7] = _TMP7.xyz + _t0844*(_TMP104 - _TMP7.xyz);
        if (_needBlend10218) { // if begin
            if (_doLineBlend10218) { // if begin
                if (_haveSteepLine10218) { // if begin
                    _TMP115 = 1.00000000E+00;
                } else {
                    if (_haveShallowLine10218) { // if begin
                        _TMP116 = 7.50000000E-01;
                    } else {
                        _TMP116 = 5.00000000E-01;
                    } // end if
                    _TMP115 = _TMP116;
                } // end if
                _TMP114 = _TMP115;
            } else {
                _TMP114 = 8.67770463E-02;
            } // end if
            _TMP113 = _TMP114;
        } else {
            _TMP113 = 0.00000000E+00;
        } // end if
        _t0846 = float(_TMP113);
        _dst0218[8] = _TMP7.xyz + _t0846*(_TMP104 - _TMP7.xyz);
        if (_needBlend10218) { // if begin
            if (_doLineBlend10218) { // if begin
                _TMP118 = 1.00000000E+00;
            } else {
                _TMP118 = 6.84853256E-01;
            } // end if
            _TMP117 = _TMP118;
        } else {
            _TMP117 = 0.00000000E+00;
        } // end if
        _t0848 = float(_TMP117);
        _dst0218[9] = _dst0218[9] + _t0848*(_TMP104 - _dst0218[9]);
        if (_needBlend10218) { // if begin
            if (_doLineBlend10218) { // if begin
                if (_haveShallowLine10218) { // if begin
                    _TMP121 = 1.00000000E+00;
                } else {
                    if (_haveSteepLine10218) { // if begin
                        _TMP122 = 7.50000000E-01;
                    } else {
                        _TMP122 = 5.00000000E-01;
                    } // end if
                    _TMP121 = _TMP122;
                } // end if
                _TMP120 = _TMP121;
            } else {
                _TMP120 = 8.67770463E-02;
            } // end if
            _TMP119 = _TMP120;
        } else {
            _TMP119 = 0.00000000E+00;
        } // end if
        _t0850 = float(_TMP119);
        _dst0218[10] = _dst0218[10] + _t0850*(_TMP104 - _dst0218[10]);
        if (_needBlend10218 && _doLineBlend10218 && _haveShallowLine10218) { // if begin
            _TMP123 = 7.50000000E-01;
        } else {
            _TMP123 = 0.00000000E+00;
        } // end if
        _t0852 = float(_TMP123);
        _dst0218[11] = _dst0218[11] + _t0852*(_TMP104 - _dst0218[11]);
        if (_needBlend10218 && _doLineBlend10218 && _haveShallowLine10218) { // if begin
            _TMP124 = 2.50000000E-01;
        } else {
            _TMP124 = 0.00000000E+00;
        } // end if
        _t0854 = float(_TMP124);
        _dst0218[12] = _dst0218[12] + _t0854*(_TMP104 - _dst0218[12]);
        _diff0856 = _TMP6.xyz - _TMP5.xyz;
        _Y0856 = dot(_diff0856, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0856 = 5.31519055E-01*(_diff0856.z - _Y0856);
        _Cr0856 = 6.78149998E-01*(_diff0856.x - _Y0856);
        _a0860 = _Y0856*_Y0856 + _Cb0856*_Cb0856 + _Cr0856*_Cr0856;
        _TMP211 = inversesqrt(_a0860);
        _TMP855 = 1.00000000E+00/_TMP211;
        _diff0864 = _TMP4.xyz - _TMP9.xyz;
        _Y0864 = dot(_diff0864, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0864 = 5.31519055E-01*(_diff0864.z - _Y0864);
        _Cr0864 = 6.78149998E-01*(_diff0864.x - _Y0864);
        _a0868 = _Y0864*_Y0864 + _Cb0864*_Cb0864 + _Cr0864*_Cr0864;
        _TMP211 = inversesqrt(_a0868);
        _TMP863 = 1.00000000E+00/_TMP211;
        _haveShallowLine10218 = 2.20000005E+00*_TMP855 <= _TMP863 && _TMP263 != _TMP295 && _TMP267 != _TMP295;
        _haveSteepLine10218 = 2.20000005E+00*_TMP863 <= _TMP855 && _TMP263 != _TMP279 && _TMP275 != _TMP279;
        _needBlend10218 = _blendResult0218.x != 0;
        _diff0874 = _TMP7.xyz - _TMP5.xyz;
        _Y0874 = dot(_diff0874, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0874 = 5.31519055E-01*(_diff0874.z - _Y0874);
        _Cr0874 = 6.78149998E-01*(_diff0874.x - _Y0874);
        _a0878 = _Y0874*_Y0874 + _Cb0874*_Cb0874 + _Cr0874*_Cr0874;
        _TMP211 = inversesqrt(_a0878);
        _TMP873 = 1.00000000E+00/_TMP211;
        _TMP125 = _TMP873 < 1.17647059E-01;
        _diff0884 = _TMP7.xyz - _TMP9.xyz;
        _Y0884 = dot(_diff0884, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0884 = 5.31519055E-01*(_diff0884.z - _Y0884);
        _Cr0884 = 6.78149998E-01*(_diff0884.x - _Y0884);
        _a0888 = _Y0884*_Y0884 + _Cb0884*_Cb0884 + _Cr0884*_Cr0884;
        _TMP211 = inversesqrt(_a0888);
        _TMP883 = 1.00000000E+00/_TMP211;
        _TMP126 = _TMP883 < 1.17647059E-01;
        _diff0894 = _TMP5.xyz - _TMP4.xyz;
        _Y0894 = dot(_diff0894, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0894 = 5.31519055E-01*(_diff0894.z - _Y0894);
        _Cr0894 = 6.78149998E-01*(_diff0894.x - _Y0894);
        _a0898 = _Y0894*_Y0894 + _Cb0894*_Cb0894 + _Cr0894*_Cr0894;
        _TMP211 = inversesqrt(_a0898);
        _TMP893 = 1.00000000E+00/_TMP211;
        _TMP127 = _TMP893 < 1.17647059E-01;
        _diff0904 = _TMP4.xyz - _TMP3.xyz;
        _Y0904 = dot(_diff0904, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0904 = 5.31519055E-01*(_diff0904.z - _Y0904);
        _Cr0904 = 6.78149998E-01*(_diff0904.x - _Y0904);
        _a0908 = _Y0904*_Y0904 + _Cb0904*_Cb0904 + _Cr0904*_Cr0904;
        _TMP211 = inversesqrt(_a0908);
        _TMP903 = 1.00000000E+00/_TMP211;
        _TMP128 = _TMP903 < 1.17647059E-01;
        _diff0914 = _TMP3.xyz - _TMP6.xyz;
        _Y0914 = dot(_diff0914, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0914 = 5.31519055E-01*(_diff0914.z - _Y0914);
        _Cr0914 = 6.78149998E-01*(_diff0914.x - _Y0914);
        _a0918 = _Y0914*_Y0914 + _Cb0914*_Cb0914 + _Cr0914*_Cr0914;
        _TMP211 = inversesqrt(_a0918);
        _TMP913 = 1.00000000E+00/_TMP211;
        _TMP129 = _TMP913 < 1.17647059E-01;
        _diff0924 = _TMP6.xyz - _TMP9.xyz;
        _Y0924 = dot(_diff0924, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0924 = 5.31519055E-01*(_diff0924.z - _Y0924);
        _Cr0924 = 6.78149998E-01*(_diff0924.x - _Y0924);
        _a0928 = _Y0924*_Y0924 + _Cb0924*_Cb0924 + _Cr0924*_Cr0924;
        _TMP211 = inversesqrt(_a0928);
        _TMP923 = 1.00000000E+00/_TMP211;
        _TMP130 = _TMP923 < 1.17647059E-01;
        _diff0934 = _TMP7.xyz - _TMP3.xyz;
        _Y0934 = dot(_diff0934, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0934 = 5.31519055E-01*(_diff0934.z - _Y0934);
        _Cr0934 = 6.78149998E-01*(_diff0934.x - _Y0934);
        _a0938 = _Y0934*_Y0934 + _Cb0934*_Cb0934 + _Cr0934*_Cr0934;
        _TMP211 = inversesqrt(_a0938);
        _TMP933 = 1.00000000E+00/_TMP211;
        _TMP131 = _TMP933 < 1.17647059E-01;
        _doLineBlend10218 = _blendResult0218.x >= 2 || !(_blendResult0218.w != 0 && !_TMP125 || _blendResult0218.y != 0 && !_TMP126 || _TMP127 && _TMP128 && _TMP129 && _TMP130 && !_TMP131);
        _diff0942 = _TMP7.xyz - _TMP6.xyz;
        _Y0942 = dot(_diff0942, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0942 = 5.31519055E-01*(_diff0942.z - _Y0942);
        _Cr0942 = 6.78149998E-01*(_diff0942.x - _Y0942);
        _a0946 = _Y0942*_Y0942 + _Cb0942*_Cb0942 + _Cr0942*_Cr0942;
        _TMP211 = inversesqrt(_a0946);
        _TMP941 = 1.00000000E+00/_TMP211;
        _diff0950 = _TMP7.xyz - _TMP4.xyz;
        _Y0950 = dot(_diff0950, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0950 = 5.31519055E-01*(_diff0950.z - _Y0950);
        _Cr0950 = 6.78149998E-01*(_diff0950.x - _Y0950);
        _a0954 = _Y0950*_Y0950 + _Cb0950*_Cb0950 + _Cr0950*_Cr0950;
        _TMP211 = inversesqrt(_a0954);
        _TMP949 = 1.00000000E+00/_TMP211;
        if (_TMP941 <= _TMP949) { // if begin
            _TMP132 = _TMP6.xyz;
        } else {
            _TMP132 = _TMP4.xyz;
        } // end if
        if (_needBlend10218 && _doLineBlend10218) { // if begin
            if (_haveShallowLine10218) { // if begin
                if (_haveSteepLine10218) { // if begin
                    _TMP137 = 3.33333343E-01;
                } else {
                    _TMP137 = 2.50000000E-01;
                } // end if
                _TMP136 = _TMP137;
            } else {
                if (_haveSteepLine10218) { // if begin
                    _TMP138 = 2.50000000E-01;
                } else {
                    _TMP138 = 0.00000000E+00;
                } // end if
                _TMP136 = _TMP138;
            } // end if
            _TMP135 = _TMP136;
        } else {
            _TMP135 = 0.00000000E+00;
        } // end if
        _t0958 = float(_TMP135);
        _dst0218[0] = _TMP7.xyz + _t0958*(_TMP132 - _TMP7.xyz);
        if (_needBlend10218 && _doLineBlend10218 && _haveSteepLine10218) { // if begin
            _TMP139 = 2.50000000E-01;
        } else {
            _TMP139 = 0.00000000E+00;
        } // end if
        _t0960 = float(_TMP139);
        _dst0218[15] = _dst0218[15] + _t0960*(_TMP132 - _dst0218[15]);
        if (_needBlend10218 && _doLineBlend10218 && _haveSteepLine10218) { // if begin
            _TMP140 = 7.50000000E-01;
        } else {
            _TMP140 = 0.00000000E+00;
        } // end if
        _t0962 = float(_TMP140);
        _dst0218[4] = _TMP7.xyz + _t0962*(_TMP132 - _TMP7.xyz);
        if (_needBlend10218) { // if begin
            if (_doLineBlend10218) { // if begin
                if (_haveSteepLine10218) { // if begin
                    _TMP143 = 1.00000000E+00;
                } else {
                    if (_haveShallowLine10218) { // if begin
                        _TMP144 = 7.50000000E-01;
                    } else {
                        _TMP144 = 5.00000000E-01;
                    } // end if
                    _TMP143 = _TMP144;
                } // end if
                _TMP142 = _TMP143;
            } else {
                _TMP142 = 8.67770463E-02;
            } // end if
            _TMP141 = _TMP142;
        } else {
            _TMP141 = 0.00000000E+00;
        } // end if
        _t0964 = float(_TMP141);
        _dst0218[5] = _TMP7.xyz + _t0964*(_TMP132 - _TMP7.xyz);
        if (_needBlend10218) { // if begin
            if (_doLineBlend10218) { // if begin
                _TMP146 = 1.00000000E+00;
            } else {
                _TMP146 = 6.84853256E-01;
            } // end if
            _TMP145 = _TMP146;
        } else {
            _TMP145 = 0.00000000E+00;
        } // end if
        _t0966 = float(_TMP145);
        _dst0218[6] = _dst0218[6] + _t0966*(_TMP132 - _dst0218[6]);
        if (_needBlend10218) { // if begin
            if (_doLineBlend10218) { // if begin
                if (_haveShallowLine10218) { // if begin
                    _TMP149 = 1.00000000E+00;
                } else {
                    if (_haveSteepLine10218) { // if begin
                        _TMP150 = 7.50000000E-01;
                    } else {
                        _TMP150 = 5.00000000E-01;
                    } // end if
                    _TMP149 = _TMP150;
                } // end if
                _TMP148 = _TMP149;
            } else {
                _TMP148 = 8.67770463E-02;
            } // end if
            _TMP147 = _TMP148;
        } else {
            _TMP147 = 0.00000000E+00;
        } // end if
        _t0968 = float(_TMP147);
        _dst0218[7] = _dst0218[7] + _t0968*(_TMP132 - _dst0218[7]);
        if (_needBlend10218 && _doLineBlend10218 && _haveShallowLine10218) { // if begin
            _TMP151 = 7.50000000E-01;
        } else {
            _TMP151 = 0.00000000E+00;
        } // end if
        _t0970 = float(_TMP151);
        _dst0218[8] = _dst0218[8] + _t0970*(_TMP132 - _dst0218[8]);
        if (_needBlend10218 && _doLineBlend10218 && _haveShallowLine10218) { // if begin
            _TMP152 = 2.50000000E-01;
        } else {
            _TMP152 = 0.00000000E+00;
        } // end if
        _t0972 = float(_TMP152);
        _dst0218[9] = _dst0218[9] + _t0972*(_TMP132 - _dst0218[9]);
        _diff0974 = _TMP10.xyz - _TMP3.xyz;
        _Y0974 = dot(_diff0974, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0974 = 5.31519055E-01*(_diff0974.z - _Y0974);
        _Cr0974 = 6.78149998E-01*(_diff0974.x - _Y0974);
        _a0978 = _Y0974*_Y0974 + _Cb0974*_Cb0974 + _Cr0974*_Cr0974;
        _TMP211 = inversesqrt(_a0978);
        _TMP973 = 1.00000000E+00/_TMP211;
        _diff0982 = _TMP6.xyz - _TMP11.xyz;
        _Y0982 = dot(_diff0982, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0982 = 5.31519055E-01*(_diff0982.z - _Y0982);
        _Cr0982 = 6.78149998E-01*(_diff0982.x - _Y0982);
        _a0986 = _Y0982*_Y0982 + _Cb0982*_Cb0982 + _Cr0982*_Cr0982;
        _TMP211 = inversesqrt(_a0986);
        _TMP981 = 1.00000000E+00/_TMP211;
        _haveShallowLine10218 = 2.20000005E+00*_TMP973 <= _TMP981 && _TMP263 != _TMP287 && _TMP291 != _TMP287;
        _haveSteepLine10218 = 2.20000005E+00*_TMP981 <= _TMP973 && _TMP263 != _TMP271 && _TMP267 != _TMP271;
        _needBlend10218 = _blendResult0218.w != 0;
        _diff0992 = _TMP7.xyz - _TMP3.xyz;
        _Y0992 = dot(_diff0992, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0992 = 5.31519055E-01*(_diff0992.z - _Y0992);
        _Cr0992 = 6.78149998E-01*(_diff0992.x - _Y0992);
        _a0996 = _Y0992*_Y0992 + _Cb0992*_Cb0992 + _Cr0992*_Cr0992;
        _TMP211 = inversesqrt(_a0996);
        _TMP991 = 1.00000000E+00/_TMP211;
        _TMP153 = _TMP991 < 1.17647059E-01;
        _diff1002 = _TMP7.xyz - _TMP11.xyz;
        _Y1002 = dot(_diff1002, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1002 = 5.31519055E-01*(_diff1002.z - _Y1002);
        _Cr1002 = 6.78149998E-01*(_diff1002.x - _Y1002);
        _a1006 = _Y1002*_Y1002 + _Cb1002*_Cb1002 + _Cr1002*_Cr1002;
        _TMP211 = inversesqrt(_a1006);
        _TMP1001 = 1.00000000E+00/_TMP211;
        _TMP154 = _TMP1001 < 1.17647059E-01;
        _diff1012 = _TMP3.xyz - _TMP6.xyz;
        _Y1012 = dot(_diff1012, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1012 = 5.31519055E-01*(_diff1012.z - _Y1012);
        _Cr1012 = 6.78149998E-01*(_diff1012.x - _Y1012);
        _a1016 = _Y1012*_Y1012 + _Cb1012*_Cb1012 + _Cr1012*_Cr1012;
        _TMP211 = inversesqrt(_a1016);
        _TMP1011 = 1.00000000E+00/_TMP211;
        _TMP155 = _TMP1011 < 1.17647059E-01;
        _diff1022 = _TMP6.xyz - _TMP9.xyz;
        _Y1022 = dot(_diff1022, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1022 = 5.31519055E-01*(_diff1022.z - _Y1022);
        _Cr1022 = 6.78149998E-01*(_diff1022.x - _Y1022);
        _a1026 = _Y1022*_Y1022 + _Cb1022*_Cb1022 + _Cr1022*_Cr1022;
        _TMP211 = inversesqrt(_a1026);
        _TMP1021 = 1.00000000E+00/_TMP211;
        _TMP156 = _TMP1021 < 1.17647059E-01;
        _diff1032 = _TMP9.xyz - _TMP10.xyz;
        _Y1032 = dot(_diff1032, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1032 = 5.31519055E-01*(_diff1032.z - _Y1032);
        _Cr1032 = 6.78149998E-01*(_diff1032.x - _Y1032);
        _a1036 = _Y1032*_Y1032 + _Cb1032*_Cb1032 + _Cr1032*_Cr1032;
        _TMP211 = inversesqrt(_a1036);
        _TMP1031 = 1.00000000E+00/_TMP211;
        _TMP157 = _TMP1031 < 1.17647059E-01;
        _diff1042 = _TMP10.xyz - _TMP11.xyz;
        _Y1042 = dot(_diff1042, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1042 = 5.31519055E-01*(_diff1042.z - _Y1042);
        _Cr1042 = 6.78149998E-01*(_diff1042.x - _Y1042);
        _a1046 = _Y1042*_Y1042 + _Cb1042*_Cb1042 + _Cr1042*_Cr1042;
        _TMP211 = inversesqrt(_a1046);
        _TMP1041 = 1.00000000E+00/_TMP211;
        _TMP158 = _TMP1041 < 1.17647059E-01;
        _diff1052 = _TMP7.xyz - _TMP9.xyz;
        _Y1052 = dot(_diff1052, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1052 = 5.31519055E-01*(_diff1052.z - _Y1052);
        _Cr1052 = 6.78149998E-01*(_diff1052.x - _Y1052);
        _a1056 = _Y1052*_Y1052 + _Cb1052*_Cb1052 + _Cr1052*_Cr1052;
        _TMP211 = inversesqrt(_a1056);
        _TMP1051 = 1.00000000E+00/_TMP211;
        _TMP159 = _TMP1051 < 1.17647059E-01;
        _doLineBlend10218 = _blendResult0218.w >= 2 || !(_blendResult0218.z != 0 && !_TMP153 || _blendResult0218.x != 0 && !_TMP154 || _TMP155 && _TMP156 && _TMP157 && _TMP158 && !_TMP159);
        _diff1060 = _TMP7.xyz - _TMP10.xyz;
        _Y1060 = dot(_diff1060, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1060 = 5.31519055E-01*(_diff1060.z - _Y1060);
        _Cr1060 = 6.78149998E-01*(_diff1060.x - _Y1060);
        _a1064 = _Y1060*_Y1060 + _Cb1060*_Cb1060 + _Cr1060*_Cr1060;
        _TMP211 = inversesqrt(_a1064);
        _TMP1059 = 1.00000000E+00/_TMP211;
        _diff1068 = _TMP7.xyz - _TMP6.xyz;
        _Y1068 = dot(_diff1068, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1068 = 5.31519055E-01*(_diff1068.z - _Y1068);
        _Cr1068 = 6.78149998E-01*(_diff1068.x - _Y1068);
        _a1072 = _Y1068*_Y1068 + _Cb1068*_Cb1068 + _Cr1068*_Cr1068;
        _TMP211 = inversesqrt(_a1072);
        _TMP1067 = 1.00000000E+00/_TMP211;
        if (_TMP1059 <= _TMP1067) { // if begin
            _TMP160 = _TMP10.xyz;
        } else {
            _TMP160 = _TMP6.xyz;
        } // end if
        if (_needBlend10218 && _doLineBlend10218) { // if begin
            if (_haveShallowLine10218) { // if begin
                if (_haveSteepLine10218) { // if begin
                    _TMP165 = 3.33333343E-01;
                } else {
                    _TMP165 = 2.50000000E-01;
                } // end if
                _TMP164 = _TMP165;
            } else {
                if (_haveSteepLine10218) { // if begin
                    _TMP166 = 2.50000000E-01;
                } else {
                    _TMP166 = 0.00000000E+00;
                } // end if
                _TMP164 = _TMP166;
            } // end if
            _TMP163 = _TMP164;
        } else {
            _TMP163 = 0.00000000E+00;
        } // end if
        _t1076 = float(_TMP163);
        _dst0218[3] = _TMP7.xyz + _t1076*(_TMP160 - _TMP7.xyz);
        if (_needBlend10218 && _doLineBlend10218 && _haveSteepLine10218) { // if begin
            _TMP167 = 2.50000000E-01;
        } else {
            _TMP167 = 0.00000000E+00;
        } // end if
        _t1078 = float(_TMP167);
        _dst0218[12] = _dst0218[12] + _t1078*(_TMP160 - _dst0218[12]);
        if (_needBlend10218 && _doLineBlend10218 && _haveSteepLine10218) { // if begin
            _TMP168 = 7.50000000E-01;
        } else {
            _TMP168 = 0.00000000E+00;
        } // end if
        _t1080 = float(_TMP168);
        _dst0218[13] = _dst0218[13] + _t1080*(_TMP160 - _dst0218[13]);
        if (_needBlend10218) { // if begin
            if (_doLineBlend10218) { // if begin
                if (_haveSteepLine10218) { // if begin
                    _TMP171 = 1.00000000E+00;
                } else {
                    if (_haveShallowLine10218) { // if begin
                        _TMP172 = 7.50000000E-01;
                    } else {
                        _TMP172 = 5.00000000E-01;
                    } // end if
                    _TMP171 = _TMP172;
                } // end if
                _TMP170 = _TMP171;
            } else {
                _TMP170 = 8.67770463E-02;
            } // end if
            _TMP169 = _TMP170;
        } else {
            _TMP169 = 0.00000000E+00;
        } // end if
        _t1082 = float(_TMP169);
        _dst0218[14] = _dst0218[14] + _t1082*(_TMP160 - _dst0218[14]);
        if (_needBlend10218) { // if begin
            if (_doLineBlend10218) { // if begin
                _TMP174 = 1.00000000E+00;
            } else {
                _TMP174 = 6.84853256E-01;
            } // end if
            _TMP173 = _TMP174;
        } else {
            _TMP173 = 0.00000000E+00;
        } // end if
        _t1084 = float(_TMP173);
        _dst0218[15] = _dst0218[15] + _t1084*(_TMP160 - _dst0218[15]);
        if (_needBlend10218) { // if begin
            if (_doLineBlend10218) { // if begin
                if (_haveShallowLine10218) { // if begin
                    _TMP177 = 1.00000000E+00;
                } else {
                    if (_haveSteepLine10218) { // if begin
                        _TMP178 = 7.50000000E-01;
                    } else {
                        _TMP178 = 5.00000000E-01;
                    } // end if
                    _TMP177 = _TMP178;
                } // end if
                _TMP176 = _TMP177;
            } else {
                _TMP176 = 8.67770463E-02;
            } // end if
            _TMP175 = _TMP176;
        } else {
            _TMP175 = 0.00000000E+00;
        } // end if
        _t1086 = float(_TMP175);
        _dst0218[4] = _dst0218[4] + _t1086*(_TMP160 - _dst0218[4]);
        if (_needBlend10218 && _doLineBlend10218 && _haveShallowLine10218) { // if begin
            _TMP179 = 7.50000000E-01;
        } else {
            _TMP179 = 0.00000000E+00;
        } // end if
        _t1088 = float(_TMP179);
        _dst0218[5] = _dst0218[5] + _t1088*(_TMP160 - _dst0218[5]);
        if (_needBlend10218 && _doLineBlend10218 && _haveShallowLine10218) { // if begin
            _TMP180 = 2.50000000E-01;
        } else {
            _TMP180 = 0.00000000E+00;
        } // end if
        _t1090 = float(_TMP180);
        _dst0218[6] = _dst0218[6] + _t1090*(_TMP160 - _dst0218[6]);
    } // end if
    _TMP181 = float((_f0218.x >= 2.50000000E-01));
    _TMP182 = _dst0218[6] + _TMP181*(_dst0218[7] - _dst0218[6]);
    _TMP183 = float((_f0218.x >= 7.50000000E-01));
    _TMP184 = _dst0218[8] + _TMP183*(_dst0218[9] - _dst0218[8]);
    _TMP185 = float((_f0218.x >= 5.00000000E-01));
    _TMP186 = _TMP182 + _TMP185*(_TMP184 - _TMP182);
    _TMP187 = float((_f0218.x >= 2.50000000E-01));
    _TMP188 = _dst0218[5] + _TMP187*(_dst0218[0] - _dst0218[5]);
    _TMP189 = float((_f0218.x >= 7.50000000E-01));
    _TMP190 = _dst0218[1] + _TMP189*(_dst0218[10] - _dst0218[1]);
    _TMP191 = float((_f0218.x >= 5.00000000E-01));
    _TMP192 = _TMP188 + _TMP191*(_TMP190 - _TMP188);
    _TMP193 = float((_f0218.y >= 2.50000000E-01));
    _TMP194 = _TMP186 + _TMP193*(_TMP192 - _TMP186);
    _TMP195 = float((_f0218.x >= 2.50000000E-01));
    _TMP196 = _dst0218[4] + _TMP195*(_dst0218[3] - _dst0218[4]);
    _TMP197 = float((_f0218.x >= 7.50000000E-01));
    _TMP198 = _dst0218[2] + _TMP197*(_dst0218[11] - _dst0218[2]);
    _TMP199 = float((_f0218.x >= 5.00000000E-01));
    _TMP200 = _TMP196 + _TMP199*(_TMP198 - _TMP196);
    _TMP201 = float((_f0218.x >= 2.50000000E-01));
    _TMP202 = _dst0218[15] + _TMP201*(_dst0218[14] - _dst0218[15]);
    _TMP203 = float((_f0218.x >= 7.50000000E-01));
    _TMP204 = _dst0218[13] + _TMP203*(_dst0218[12] - _dst0218[13]);
    _TMP205 = float((_f0218.x >= 5.00000000E-01));
    _TMP206 = _TMP202 + _TMP205*(_TMP204 - _TMP202);
    _TMP207 = float((_f0218.y >= 7.50000000E-01));
    _TMP208 = _TMP200 + _TMP207*(_TMP206 - _TMP200);
    _TMP209 = float((_f0218.y >= 5.00000000E-01));
    _res0218 = _TMP194 + _TMP209*(_TMP208 - _TMP194);
    _ret_0 = vec4(_res0218.x, _res0218.y, _res0218.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
