// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbrz/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbrz/shaders/5xbrz.cg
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
float _TMP251;
vec3 _TMP250;
vec3 _TMP212;
float _TMP249;
vec3 _TMP248;
vec3 _TMP230;
float _TMP247;
vec3 _TMP246;
vec3 _TMP238;
float _TMP245;
vec3 _TMP244;
float _TMP243;
vec3 _TMP242;
vec3 _TMP240;
float _TMP241;
float _TMP239;
float _TMP237;
vec3 _TMP236;
float _TMP235;
vec3 _TMP234;
vec3 _TMP232;
float _TMP233;
float _TMP231;
float _TMP229;
vec3 _TMP228;
vec3 _TMP220;
float _TMP227;
vec3 _TMP226;
float _TMP225;
vec3 _TMP224;
vec3 _TMP222;
float _TMP223;
float _TMP221;
float _TMP219;
vec3 _TMP218;
float _TMP217;
vec3 _TMP216;
vec3 _TMP214;
float _TMP215;
float _TMP213;
float _TMP211;
vec3 _TMP210;
float _TMP209;
vec3 _TMP208;
vec3 _TMP206;
float _TMP207;
float _TMP205;
float _TMP204;
float _TMP203;
float _TMP202;
float _TMP199;
float _TMP200;
float _TMP201;
float _TMP196;
float _TMP197;
float _TMP198;
float _TMP194;
float _TMP195;
float _TMP191;
float _TMP192;
float _TMP193;
float _TMP188;
float _TMP189;
float _TMP190;
float _TMP187;
float _TMP186;
float _TMP182;
float _TMP183;
float _TMP185;
float _TMP184;
float _TMP181;
vec3 _TMP178;
float _TMP253;
bool _TMP177;
bool _TMP176;
bool _TMP175;
bool _TMP174;
bool _TMP173;
bool _TMP172;
bool _TMP171;
float _TMP170;
float _TMP169;
float _TMP168;
float _TMP165;
float _TMP166;
float _TMP167;
float _TMP162;
float _TMP163;
float _TMP164;
float _TMP160;
float _TMP161;
float _TMP157;
float _TMP158;
float _TMP159;
float _TMP154;
float _TMP155;
float _TMP156;
float _TMP153;
float _TMP152;
float _TMP148;
float _TMP149;
float _TMP151;
float _TMP150;
float _TMP147;
vec3 _TMP144;
bool _TMP143;
bool _TMP142;
bool _TMP141;
bool _TMP140;
bool _TMP139;
bool _TMP138;
bool _TMP137;
float _TMP136;
float _TMP135;
float _TMP134;
float _TMP131;
float _TMP132;
float _TMP133;
float _TMP128;
float _TMP129;
float _TMP130;
float _TMP126;
float _TMP127;
float _TMP123;
float _TMP124;
float _TMP125;
float _TMP120;
float _TMP121;
float _TMP122;
float _TMP119;
float _TMP118;
float _TMP114;
float _TMP115;
float _TMP117;
float _TMP116;
float _TMP113;
vec3 _TMP110;
bool _TMP109;
bool _TMP108;
bool _TMP107;
bool _TMP106;
bool _TMP105;
bool _TMP104;
bool _TMP103;
float _TMP102;
float _TMP101;
float _TMP100;
float _TMP97;
float _TMP98;
float _TMP99;
float _TMP94;
float _TMP95;
float _TMP96;
float _TMP92;
float _TMP93;
float _TMP89;
float _TMP90;
float _TMP91;
float _TMP86;
float _TMP87;
float _TMP88;
float _TMP85;
float _TMP84;
float _TMP80;
float _TMP81;
float _TMP83;
float _TMP82;
float _TMP79;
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
vec2 _f0260;
ivec4 _blendResult0260;
float _dist_03_0110260;
float _dist_00_0210260;
bool _dominantGradient10260;
float _dist_04_0010260;
float _dist_05_0310260;
bool _dominantGradient20260;
float _dist_00_0810260;
float _dist_07_0110260;
bool _dominantGradient30260;
float _dist_05_0710260;
float _dist_06_0010260;
bool _dominantGradient40260;
vec3 _dst0260[25];
bool _haveShallowLine10260;
bool _haveSteepLine10260;
bool _needBlend10260;
bool _doLineBlend10260;
vec3 _res0260;
vec2 _x0262;
float _TMP305;
float _TMP309;
float _TMP313;
float _TMP317;
float _TMP321;
float _TMP325;
float _TMP329;
float _TMP333;
float _TMP337;
float _TMP341;
vec3 _diff0342;
float _Y0342;
float _Cb0342;
float _Cr0342;
float _a0346;
float _TMP349;
vec3 _diff0350;
float _Y0350;
float _Cb0350;
float _Cr0350;
float _a0354;
float _TMP357;
vec3 _diff0358;
float _Y0358;
float _Cb0358;
float _Cr0358;
float _a0362;
float _TMP365;
vec3 _diff0366;
float _Y0366;
float _Cb0366;
float _Cr0366;
float _a0370;
float _TMP373;
vec3 _diff0374;
float _Y0374;
float _Cb0374;
float _Cr0374;
float _a0378;
float _TMP381;
vec3 _diff0382;
float _Y0382;
float _Cb0382;
float _Cr0382;
float _a0386;
float _TMP389;
vec3 _diff0390;
float _Y0390;
float _Cb0390;
float _Cr0390;
float _a0394;
float _TMP397;
vec3 _diff0398;
float _Y0398;
float _Cb0398;
float _Cr0398;
float _a0402;
float _TMP405;
vec3 _diff0406;
float _Y0406;
float _Cb0406;
float _Cr0406;
float _a0410;
float _TMP413;
vec3 _diff0414;
float _Y0414;
float _Cb0414;
float _Cr0414;
float _a0418;
float _TMP421;
vec3 _diff0422;
float _Y0422;
float _Cb0422;
float _Cr0422;
float _a0426;
float _TMP429;
vec3 _diff0430;
float _Y0430;
float _Cb0430;
float _Cr0430;
float _a0434;
float _TMP437;
vec3 _diff0438;
float _Y0438;
float _Cb0438;
float _Cr0438;
float _a0442;
float _TMP445;
vec3 _diff0446;
float _Y0446;
float _Cb0446;
float _Cr0446;
float _a0450;
float _TMP453;
vec3 _diff0454;
float _Y0454;
float _Cb0454;
float _Cr0454;
float _a0458;
float _TMP461;
vec3 _diff0462;
float _Y0462;
float _Cb0462;
float _Cr0462;
float _a0466;
float _TMP469;
vec3 _diff0470;
float _Y0470;
float _Cb0470;
float _Cr0470;
float _a0474;
float _TMP477;
vec3 _diff0478;
float _Y0478;
float _Cb0478;
float _Cr0478;
float _a0482;
float _TMP485;
vec3 _diff0486;
float _Y0486;
float _Cb0486;
float _Cr0486;
float _a0490;
float _TMP493;
vec3 _diff0494;
float _Y0494;
float _Cb0494;
float _Cr0494;
float _a0498;
float _TMP501;
vec3 _diff0502;
float _Y0502;
float _Cb0502;
float _Cr0502;
float _a0506;
float _TMP509;
vec3 _diff0510;
float _Y0510;
float _Cb0510;
float _Cr0510;
float _a0514;
float _TMP517;
vec3 _diff0518;
float _Y0518;
float _Cb0518;
float _Cr0518;
float _a0522;
float _TMP525;
vec3 _diff0526;
float _Y0526;
float _Cb0526;
float _Cr0526;
float _a0530;
float _TMP533;
vec3 _diff0534;
float _Y0534;
float _Cb0534;
float _Cr0534;
float _a0538;
float _TMP541;
vec3 _diff0542;
float _Y0542;
float _Cb0542;
float _Cr0542;
float _a0546;
float _TMP549;
vec3 _diff0550;
float _Y0550;
float _Cb0550;
float _Cr0550;
float _a0554;
float _TMP557;
vec3 _diff0558;
float _Y0558;
float _Cb0558;
float _Cr0558;
float _a0562;
float _TMP565;
vec3 _diff0566;
float _Y0566;
float _Cb0566;
float _Cr0566;
float _a0570;
float _TMP573;
vec3 _diff0574;
float _Y0574;
float _Cb0574;
float _Cr0574;
float _a0578;
float _TMP581;
vec3 _diff0582;
float _Y0582;
float _Cb0582;
float _Cr0582;
float _a0586;
float _TMP589;
vec3 _diff0590;
float _Y0590;
float _Cb0590;
float _Cr0590;
float _a0594;
float _TMP597;
vec3 _diff0598;
float _Y0598;
float _Cb0598;
float _Cr0598;
float _a0602;
float _TMP605;
vec3 _diff0606;
float _Y0606;
float _Cb0606;
float _Cr0606;
float _a0610;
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
float _TMP637;
vec3 _diff0638;
float _Y0638;
float _Cb0638;
float _Cr0638;
float _a0642;
float _TMP645;
vec3 _diff0646;
float _Y0646;
float _Cb0646;
float _Cr0646;
float _a0650;
float _TMP653;
vec3 _diff0654;
float _Y0654;
float _Cb0654;
float _Cr0654;
float _a0658;
float _TMP661;
vec3 _diff0662;
float _Y0662;
float _Cb0662;
float _Cr0662;
float _a0666;
float _TMP669;
vec3 _diff0670;
float _Y0670;
float _Cb0670;
float _Cr0670;
float _a0674;
float _TMP679;
vec3 _diff0680;
float _Y0680;
float _Cb0680;
float _Cr0680;
float _a0684;
float _TMP689;
vec3 _diff0690;
float _Y0690;
float _Cb0690;
float _Cr0690;
float _a0694;
float _TMP699;
vec3 _diff0700;
float _Y0700;
float _Cb0700;
float _Cr0700;
float _a0704;
float _TMP709;
vec3 _diff0710;
float _Y0710;
float _Cb0710;
float _Cr0710;
float _a0714;
float _TMP719;
vec3 _diff0720;
float _Y0720;
float _Cb0720;
float _Cr0720;
float _a0724;
float _TMP729;
vec3 _diff0730;
float _Y0730;
float _Cb0730;
float _Cr0730;
float _a0734;
float _TMP739;
vec3 _diff0740;
float _Y0740;
float _Cb0740;
float _Cr0740;
float _a0744;
float _TMP747;
vec3 _diff0748;
float _Y0748;
float _Cb0748;
float _Cr0748;
float _a0752;
float _TMP755;
vec3 _diff0756;
float _Y0756;
float _Cb0756;
float _Cr0756;
float _a0760;
float _t0764;
float _t0766;
float _t0768;
float _t0770;
float _t0772;
float _t0774;
float _t0776;
float _t0778;
float _t0780;
float _t0782;
float _t0784;
float _t0786;
float _TMP787;
vec3 _diff0788;
float _Y0788;
float _Cb0788;
float _Cr0788;
float _a0792;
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
float _TMP825;
vec3 _diff0826;
float _Y0826;
float _Cb0826;
float _Cr0826;
float _a0830;
float _TMP835;
vec3 _diff0836;
float _Y0836;
float _Cb0836;
float _Cr0836;
float _a0840;
float _TMP845;
vec3 _diff0846;
float _Y0846;
float _Cb0846;
float _Cr0846;
float _a0850;
float _TMP855;
vec3 _diff0856;
float _Y0856;
float _Cb0856;
float _Cr0856;
float _a0860;
float _TMP865;
vec3 _diff0866;
float _Y0866;
float _Cb0866;
float _Cr0866;
float _a0870;
float _TMP873;
vec3 _diff0874;
float _Y0874;
float _Cb0874;
float _Cr0874;
float _a0878;
float _TMP881;
vec3 _diff0882;
float _Y0882;
float _Cb0882;
float _Cr0882;
float _a0886;
float _t0890;
float _t0892;
float _t0894;
float _t0896;
float _t0898;
float _t0900;
float _t0902;
float _t0904;
float _t0906;
float _t0908;
float _t0910;
float _t0912;
float _TMP913;
vec3 _diff0914;
float _Y0914;
float _Cb0914;
float _Cr0914;
float _a0918;
float _TMP921;
vec3 _diff0922;
float _Y0922;
float _Cb0922;
float _Cr0922;
float _a0926;
float _TMP931;
vec3 _diff0932;
float _Y0932;
float _Cb0932;
float _Cr0932;
float _a0936;
float _TMP941;
vec3 _diff0942;
float _Y0942;
float _Cb0942;
float _Cr0942;
float _a0946;
float _TMP951;
vec3 _diff0952;
float _Y0952;
float _Cb0952;
float _Cr0952;
float _a0956;
float _TMP961;
vec3 _diff0962;
float _Y0962;
float _Cb0962;
float _Cr0962;
float _a0966;
float _TMP971;
vec3 _diff0972;
float _Y0972;
float _Cb0972;
float _Cr0972;
float _a0976;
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
float _TMP999;
vec3 _diff1000;
float _Y1000;
float _Cb1000;
float _Cr1000;
float _a1004;
float _TMP1007;
vec3 _diff1008;
float _Y1008;
float _Cb1008;
float _Cr1008;
float _a1012;
float _t1016;
float _t1018;
float _t1020;
float _t1022;
float _t1024;
float _t1026;
float _t1028;
float _t1030;
float _t1032;
float _t1034;
float _t1036;
float _t1038;
float _TMP1039;
vec3 _diff1040;
float _Y1040;
float _Cb1040;
float _Cr1040;
float _a1044;
float _TMP1047;
vec3 _diff1048;
float _Y1048;
float _Cb1048;
float _Cr1048;
float _a1052;
float _TMP1057;
vec3 _diff1058;
float _Y1058;
float _Cb1058;
float _Cr1058;
float _a1062;
float _TMP1067;
vec3 _diff1068;
float _Y1068;
float _Cb1068;
float _Cr1068;
float _a1072;
float _TMP1077;
vec3 _diff1078;
float _Y1078;
float _Cb1078;
float _Cr1078;
float _a1082;
float _TMP1087;
vec3 _diff1088;
float _Y1088;
float _Cb1088;
float _Cr1088;
float _a1092;
float _TMP1097;
vec3 _diff1098;
float _Y1098;
float _Cb1098;
float _Cr1098;
float _a1102;
float _TMP1107;
vec3 _diff1108;
float _Y1108;
float _Cb1108;
float _Cr1108;
float _a1112;
float _TMP1117;
vec3 _diff1118;
float _Y1118;
float _Cb1118;
float _Cr1118;
float _a1122;
float _TMP1125;
vec3 _diff1126;
float _Y1126;
float _Cb1126;
float _Cr1126;
float _a1130;
float _TMP1133;
vec3 _diff1134;
float _Y1134;
float _Cb1134;
float _Cr1134;
float _a1138;
float _t1142;
float _t1144;
float _t1146;
float _t1148;
float _t1150;
float _t1152;
float _t1154;
float _t1156;
float _t1158;
float _t1160;
float _t1162;
float _t1164;
bool _TMP1165;
bvec4 _a1168;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0262 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _f0260 = fract(_x0262);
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
    _TMP305 = dot(_TMP7.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP309 = dot(_TMP8.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP313 = dot(_TMP11.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP317 = dot(_TMP10.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP321 = dot(_TMP9.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP325 = dot(_TMP6.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP329 = dot(_TMP3.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP333 = dot(_TMP4.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP337 = dot(_TMP5.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _blendResult0260 = ivec4(0, 0, 0, 0);
    if (!(_TMP305 == _TMP309 && _TMP317 == _TMP313 || _TMP305 == _TMP317 && _TMP309 == _TMP313)) { // if begin
        _diff0342 = _TMP9.xyz - _TMP7.xyz;
        _Y0342 = dot(_diff0342, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0342 = 5.31519055E-01*(_diff0342.z - _Y0342);
        _Cr0342 = 6.78149998E-01*(_diff0342.x - _Y0342);
        _a0346 = _Y0342*_Y0342 + _Cb0342*_Cb0342 + _Cr0342*_Cr0342;
        _TMP253 = inversesqrt(_a0346);
        _TMP341 = 1.00000000E+00/_TMP253;
        _diff0350 = _TMP7.xyz - _TMP5.xyz;
        _Y0350 = dot(_diff0350, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0350 = 5.31519055E-01*(_diff0350.z - _Y0350);
        _Cr0350 = 6.78149998E-01*(_diff0350.x - _Y0350);
        _a0354 = _Y0350*_Y0350 + _Cb0350*_Cb0350 + _Cr0350*_Cr0350;
        _TMP253 = inversesqrt(_a0354);
        _TMP349 = 1.00000000E+00/_TMP253;
        _diff0358 = _TMP13.xyz - _TMP11.xyz;
        _Y0358 = dot(_diff0358, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0358 = 5.31519055E-01*(_diff0358.z - _Y0358);
        _Cr0358 = 6.78149998E-01*(_diff0358.x - _Y0358);
        _a0362 = _Y0358*_Y0358 + _Cb0358*_Cb0358 + _Cr0358*_Cr0358;
        _TMP253 = inversesqrt(_a0362);
        _TMP357 = 1.00000000E+00/_TMP253;
        _diff0366 = _TMP11.xyz - _TMP19.xyz;
        _Y0366 = dot(_diff0366, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0366 = 5.31519055E-01*(_diff0366.z - _Y0366);
        _Cr0366 = 6.78149998E-01*(_diff0366.x - _Y0366);
        _a0370 = _Y0366*_Y0366 + _Cb0366*_Cb0366 + _Cr0366*_Cr0366;
        _TMP253 = inversesqrt(_a0370);
        _TMP365 = 1.00000000E+00/_TMP253;
        _diff0374 = _TMP10.xyz - _TMP8.xyz;
        _Y0374 = dot(_diff0374, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0374 = 5.31519055E-01*(_diff0374.z - _Y0374);
        _Cr0374 = 6.78149998E-01*(_diff0374.x - _Y0374);
        _a0378 = _Y0374*_Y0374 + _Cb0374*_Cb0374 + _Cr0374*_Cr0374;
        _TMP253 = inversesqrt(_a0378);
        _TMP373 = 1.00000000E+00/_TMP253;
        _dist_03_0110260 = _TMP341 + _TMP349 + _TMP357 + _TMP365 + 4.00000000E+00*_TMP373;
        _diff0382 = _TMP6.xyz - _TMP10.xyz;
        _Y0382 = dot(_diff0382, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0382 = 5.31519055E-01*(_diff0382.z - _Y0382);
        _Cr0382 = 6.78149998E-01*(_diff0382.x - _Y0382);
        _a0386 = _Y0382*_Y0382 + _Cb0382*_Cb0382 + _Cr0382*_Cr0382;
        _TMP253 = inversesqrt(_a0386);
        _TMP381 = 1.00000000E+00/_TMP253;
        _diff0390 = _TMP10.xyz - _TMP14.xyz;
        _Y0390 = dot(_diff0390, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0390 = 5.31519055E-01*(_diff0390.z - _Y0390);
        _Cr0390 = 6.78149998E-01*(_diff0390.x - _Y0390);
        _a0394 = _Y0390*_Y0390 + _Cb0390*_Cb0390 + _Cr0390*_Cr0390;
        _TMP253 = inversesqrt(_a0394);
        _TMP389 = 1.00000000E+00/_TMP253;
        _diff0398 = _TMP4.xyz - _TMP8.xyz;
        _Y0398 = dot(_diff0398, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0398 = 5.31519055E-01*(_diff0398.z - _Y0398);
        _Cr0398 = 6.78149998E-01*(_diff0398.x - _Y0398);
        _a0402 = _Y0398*_Y0398 + _Cb0398*_Cb0398 + _Cr0398*_Cr0398;
        _TMP253 = inversesqrt(_a0402);
        _TMP397 = 1.00000000E+00/_TMP253;
        _diff0406 = _TMP8.xyz - _TMP20.xyz;
        _Y0406 = dot(_diff0406, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0406 = 5.31519055E-01*(_diff0406.z - _Y0406);
        _Cr0406 = 6.78149998E-01*(_diff0406.x - _Y0406);
        _a0410 = _Y0406*_Y0406 + _Cb0406*_Cb0406 + _Cr0406*_Cr0406;
        _TMP253 = inversesqrt(_a0410);
        _TMP405 = 1.00000000E+00/_TMP253;
        _diff0414 = _TMP7.xyz - _TMP11.xyz;
        _Y0414 = dot(_diff0414, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0414 = 5.31519055E-01*(_diff0414.z - _Y0414);
        _Cr0414 = 6.78149998E-01*(_diff0414.x - _Y0414);
        _a0418 = _Y0414*_Y0414 + _Cb0414*_Cb0414 + _Cr0414*_Cr0414;
        _TMP253 = inversesqrt(_a0418);
        _TMP413 = 1.00000000E+00/_TMP253;
        _dist_00_0210260 = _TMP381 + _TMP389 + _TMP397 + _TMP405 + 4.00000000E+00*_TMP413;
        _dominantGradient10260 = 3.59999990E+00*_dist_03_0110260 < _dist_00_0210260;
        if (_dist_03_0110260 < _dist_00_0210260 && _TMP305 != _TMP309 && _TMP305 != _TMP317) { // if begin
            if (_dominantGradient10260) { // if begin
                _TMP32 = 2;
            } else {
                _TMP32 = 1;
            } // end if
            _TMP31 = _TMP32;
        } else {
            _TMP31 = 0;
        } // end if
        _blendResult0260.z = _TMP31;
    } // end if
    if (!(_TMP325 == _TMP305 && _TMP321 == _TMP317 || _TMP325 == _TMP321 && _TMP305 == _TMP317)) { // if begin
        _diff0422 = _TMP17.xyz - _TMP6.xyz;
        _Y0422 = dot(_diff0422, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0422 = 5.31519055E-01*(_diff0422.z - _Y0422);
        _Cr0422 = 6.78149998E-01*(_diff0422.x - _Y0422);
        _a0426 = _Y0422*_Y0422 + _Cb0422*_Cb0422 + _Cr0422*_Cr0422;
        _TMP253 = inversesqrt(_a0426);
        _TMP421 = 1.00000000E+00/_TMP253;
        _diff0430 = _TMP6.xyz - _TMP4.xyz;
        _Y0430 = dot(_diff0430, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0430 = 5.31519055E-01*(_diff0430.z - _Y0430);
        _Cr0430 = 6.78149998E-01*(_diff0430.x - _Y0430);
        _a0434 = _Y0430*_Y0430 + _Cb0430*_Cb0430 + _Cr0430*_Cr0430;
        _TMP253 = inversesqrt(_a0434);
        _TMP429 = 1.00000000E+00/_TMP253;
        _diff0438 = _TMP12.xyz - _TMP10.xyz;
        _Y0438 = dot(_diff0438, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0438 = 5.31519055E-01*(_diff0438.z - _Y0438);
        _Cr0438 = 6.78149998E-01*(_diff0438.x - _Y0438);
        _a0442 = _Y0438*_Y0438 + _Cb0438*_Cb0438 + _Cr0438*_Cr0438;
        _TMP253 = inversesqrt(_a0442);
        _TMP437 = 1.00000000E+00/_TMP253;
        _diff0446 = _TMP10.xyz - _TMP8.xyz;
        _Y0446 = dot(_diff0446, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0446 = 5.31519055E-01*(_diff0446.z - _Y0446);
        _Cr0446 = 6.78149998E-01*(_diff0446.x - _Y0446);
        _a0450 = _Y0446*_Y0446 + _Cb0446*_Cb0446 + _Cr0446*_Cr0446;
        _TMP253 = inversesqrt(_a0450);
        _TMP445 = 1.00000000E+00/_TMP253;
        _diff0454 = _TMP9.xyz - _TMP7.xyz;
        _Y0454 = dot(_diff0454, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0454 = 5.31519055E-01*(_diff0454.z - _Y0454);
        _Cr0454 = 6.78149998E-01*(_diff0454.x - _Y0454);
        _a0458 = _Y0454*_Y0454 + _Cb0454*_Cb0454 + _Cr0454*_Cr0454;
        _TMP253 = inversesqrt(_a0458);
        _TMP453 = 1.00000000E+00/_TMP253;
        _dist_04_0010260 = _TMP421 + _TMP429 + _TMP437 + _TMP445 + 4.00000000E+00*_TMP453;
        _diff0462 = _TMP16.xyz - _TMP9.xyz;
        _Y0462 = dot(_diff0462, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0462 = 5.31519055E-01*(_diff0462.z - _Y0462);
        _Cr0462 = 6.78149998E-01*(_diff0462.x - _Y0462);
        _a0466 = _Y0462*_Y0462 + _Cb0462*_Cb0462 + _Cr0462*_Cr0462;
        _TMP253 = inversesqrt(_a0466);
        _TMP461 = 1.00000000E+00/_TMP253;
        _diff0470 = _TMP9.xyz - _TMP13.xyz;
        _Y0470 = dot(_diff0470, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0470 = 5.31519055E-01*(_diff0470.z - _Y0470);
        _Cr0470 = 6.78149998E-01*(_diff0470.x - _Y0470);
        _a0474 = _Y0470*_Y0470 + _Cb0470*_Cb0470 + _Cr0470*_Cr0470;
        _TMP253 = inversesqrt(_a0474);
        _TMP469 = 1.00000000E+00/_TMP253;
        _diff0478 = _TMP3.xyz - _TMP7.xyz;
        _Y0478 = dot(_diff0478, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0478 = 5.31519055E-01*(_diff0478.z - _Y0478);
        _Cr0478 = 6.78149998E-01*(_diff0478.x - _Y0478);
        _a0482 = _Y0478*_Y0478 + _Cb0478*_Cb0478 + _Cr0478*_Cr0478;
        _TMP253 = inversesqrt(_a0482);
        _TMP477 = 1.00000000E+00/_TMP253;
        _diff0486 = _TMP7.xyz - _TMP11.xyz;
        _Y0486 = dot(_diff0486, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0486 = 5.31519055E-01*(_diff0486.z - _Y0486);
        _Cr0486 = 6.78149998E-01*(_diff0486.x - _Y0486);
        _a0490 = _Y0486*_Y0486 + _Cb0486*_Cb0486 + _Cr0486*_Cr0486;
        _TMP253 = inversesqrt(_a0490);
        _TMP485 = 1.00000000E+00/_TMP253;
        _diff0494 = _TMP6.xyz - _TMP10.xyz;
        _Y0494 = dot(_diff0494, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0494 = 5.31519055E-01*(_diff0494.z - _Y0494);
        _Cr0494 = 6.78149998E-01*(_diff0494.x - _Y0494);
        _a0498 = _Y0494*_Y0494 + _Cb0494*_Cb0494 + _Cr0494*_Cr0494;
        _TMP253 = inversesqrt(_a0498);
        _TMP493 = 1.00000000E+00/_TMP253;
        _dist_05_0310260 = _TMP461 + _TMP469 + _TMP477 + _TMP485 + 4.00000000E+00*_TMP493;
        _dominantGradient20260 = 3.59999990E+00*_dist_05_0310260 < _dist_04_0010260;
        if (_dist_04_0010260 > _dist_05_0310260 && _TMP305 != _TMP325 && _TMP305 != _TMP317) { // if begin
            if (_dominantGradient20260) { // if begin
                _TMP44 = 2;
            } else {
                _TMP44 = 1;
            } // end if
            _TMP43 = _TMP44;
        } else {
            _TMP43 = 0;
        } // end if
        _blendResult0260.w = _TMP43;
    } // end if
    if (!(_TMP333 == _TMP337 && _TMP305 == _TMP309 || _TMP333 == _TMP305 && _TMP337 == _TMP309)) { // if begin
        _diff0502 = _TMP6.xyz - _TMP4.xyz;
        _Y0502 = dot(_diff0502, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0502 = 5.31519055E-01*(_diff0502.z - _Y0502);
        _Cr0502 = 6.78149998E-01*(_diff0502.x - _Y0502);
        _a0506 = _Y0502*_Y0502 + _Cb0502*_Cb0502 + _Cr0502*_Cr0502;
        _TMP253 = inversesqrt(_a0506);
        _TMP501 = 1.00000000E+00/_TMP253;
        _diff0510 = _TMP4.xyz - _TMP2.xyz;
        _Y0510 = dot(_diff0510, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0510 = 5.31519055E-01*(_diff0510.z - _Y0510);
        _Cr0510 = 6.78149998E-01*(_diff0510.x - _Y0510);
        _a0514 = _Y0510*_Y0510 + _Cb0510*_Cb0510 + _Cr0510*_Cr0510;
        _TMP253 = inversesqrt(_a0514);
        _TMP509 = 1.00000000E+00/_TMP253;
        _diff0518 = _TMP10.xyz - _TMP8.xyz;
        _Y0518 = dot(_diff0518, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0518 = 5.31519055E-01*(_diff0518.z - _Y0518);
        _Cr0518 = 6.78149998E-01*(_diff0518.x - _Y0518);
        _a0522 = _Y0518*_Y0518 + _Cb0518*_Cb0518 + _Cr0518*_Cr0518;
        _TMP253 = inversesqrt(_a0522);
        _TMP517 = 1.00000000E+00/_TMP253;
        _diff0526 = _TMP8.xyz - _TMP18.xyz;
        _Y0526 = dot(_diff0526, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0526 = 5.31519055E-01*(_diff0526.z - _Y0526);
        _Cr0526 = 6.78149998E-01*(_diff0526.x - _Y0526);
        _a0530 = _Y0526*_Y0526 + _Cb0526*_Cb0526 + _Cr0526*_Cr0526;
        _TMP253 = inversesqrt(_a0530);
        _TMP525 = 1.00000000E+00/_TMP253;
        _diff0534 = _TMP7.xyz - _TMP5.xyz;
        _Y0534 = dot(_diff0534, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0534 = 5.31519055E-01*(_diff0534.z - _Y0534);
        _Cr0534 = 6.78149998E-01*(_diff0534.x - _Y0534);
        _a0538 = _Y0534*_Y0534 + _Cb0534*_Cb0534 + _Cr0534*_Cr0534;
        _TMP253 = inversesqrt(_a0538);
        _TMP533 = 1.00000000E+00/_TMP253;
        _dist_00_0810260 = _TMP501 + _TMP509 + _TMP517 + _TMP525 + 4.00000000E+00*_TMP533;
        _diff0542 = _TMP3.xyz - _TMP7.xyz;
        _Y0542 = dot(_diff0542, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0542 = 5.31519055E-01*(_diff0542.z - _Y0542);
        _Cr0542 = 6.78149998E-01*(_diff0542.x - _Y0542);
        _a0546 = _Y0542*_Y0542 + _Cb0542*_Cb0542 + _Cr0542*_Cr0542;
        _TMP253 = inversesqrt(_a0546);
        _TMP541 = 1.00000000E+00/_TMP253;
        _diff0550 = _TMP7.xyz - _TMP11.xyz;
        _Y0550 = dot(_diff0550, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0550 = 5.31519055E-01*(_diff0550.z - _Y0550);
        _Cr0550 = 6.78149998E-01*(_diff0550.x - _Y0550);
        _a0554 = _Y0550*_Y0550 + _Cb0550*_Cb0550 + _Cr0550*_Cr0550;
        _TMP253 = inversesqrt(_a0554);
        _TMP549 = 1.00000000E+00/_TMP253;
        _diff0558 = _TMP1.xyz - _TMP5.xyz;
        _Y0558 = dot(_diff0558, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0558 = 5.31519055E-01*(_diff0558.z - _Y0558);
        _Cr0558 = 6.78149998E-01*(_diff0558.x - _Y0558);
        _a0562 = _Y0558*_Y0558 + _Cb0558*_Cb0558 + _Cr0558*_Cr0558;
        _TMP253 = inversesqrt(_a0562);
        _TMP557 = 1.00000000E+00/_TMP253;
        _diff0566 = _TMP5.xyz - _TMP19.xyz;
        _Y0566 = dot(_diff0566, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0566 = 5.31519055E-01*(_diff0566.z - _Y0566);
        _Cr0566 = 6.78149998E-01*(_diff0566.x - _Y0566);
        _a0570 = _Y0566*_Y0566 + _Cb0566*_Cb0566 + _Cr0566*_Cr0566;
        _TMP253 = inversesqrt(_a0570);
        _TMP565 = 1.00000000E+00/_TMP253;
        _diff0574 = _TMP4.xyz - _TMP8.xyz;
        _Y0574 = dot(_diff0574, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0574 = 5.31519055E-01*(_diff0574.z - _Y0574);
        _Cr0574 = 6.78149998E-01*(_diff0574.x - _Y0574);
        _a0578 = _Y0574*_Y0574 + _Cb0574*_Cb0574 + _Cr0574*_Cr0574;
        _TMP253 = inversesqrt(_a0578);
        _TMP573 = 1.00000000E+00/_TMP253;
        _dist_07_0110260 = _TMP541 + _TMP549 + _TMP557 + _TMP565 + 4.00000000E+00*_TMP573;
        _dominantGradient30260 = 3.59999990E+00*_dist_07_0110260 < _dist_00_0810260;
        if (_dist_00_0810260 > _dist_07_0110260 && _TMP305 != _TMP333 && _TMP305 != _TMP309) { // if begin
            if (_dominantGradient30260) { // if begin
                _TMP56 = 2;
            } else {
                _TMP56 = 1;
            } // end if
            _TMP55 = _TMP56;
        } else {
            _TMP55 = 0;
        } // end if
        _blendResult0260.y = _TMP55;
    } // end if
    if (!(_TMP329 == _TMP333 && _TMP325 == _TMP305 || _TMP329 == _TMP325 && _TMP333 == _TMP305)) { // if begin
        _diff0582 = _TMP16.xyz - _TMP3.xyz;
        _Y0582 = dot(_diff0582, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0582 = 5.31519055E-01*(_diff0582.z - _Y0582);
        _Cr0582 = 6.78149998E-01*(_diff0582.x - _Y0582);
        _a0586 = _Y0582*_Y0582 + _Cb0582*_Cb0582 + _Cr0582*_Cr0582;
        _TMP253 = inversesqrt(_a0586);
        _TMP581 = 1.00000000E+00/_TMP253;
        _diff0590 = _TMP3.xyz - _TMP1.xyz;
        _Y0590 = dot(_diff0590, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0590 = 5.31519055E-01*(_diff0590.z - _Y0590);
        _Cr0590 = 6.78149998E-01*(_diff0590.x - _Y0590);
        _a0594 = _Y0590*_Y0590 + _Cb0590*_Cb0590 + _Cr0590*_Cr0590;
        _TMP253 = inversesqrt(_a0594);
        _TMP589 = 1.00000000E+00/_TMP253;
        _diff0598 = _TMP9.xyz - _TMP7.xyz;
        _Y0598 = dot(_diff0598, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0598 = 5.31519055E-01*(_diff0598.z - _Y0598);
        _Cr0598 = 6.78149998E-01*(_diff0598.x - _Y0598);
        _a0602 = _Y0598*_Y0598 + _Cb0598*_Cb0598 + _Cr0598*_Cr0598;
        _TMP253 = inversesqrt(_a0602);
        _TMP597 = 1.00000000E+00/_TMP253;
        _diff0606 = _TMP7.xyz - _TMP5.xyz;
        _Y0606 = dot(_diff0606, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0606 = 5.31519055E-01*(_diff0606.z - _Y0606);
        _Cr0606 = 6.78149998E-01*(_diff0606.x - _Y0606);
        _a0610 = _Y0606*_Y0606 + _Cb0606*_Cb0606 + _Cr0606*_Cr0606;
        _TMP253 = inversesqrt(_a0610);
        _TMP605 = 1.00000000E+00/_TMP253;
        _diff0614 = _TMP6.xyz - _TMP4.xyz;
        _Y0614 = dot(_diff0614, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0614 = 5.31519055E-01*(_diff0614.z - _Y0614);
        _Cr0614 = 6.78149998E-01*(_diff0614.x - _Y0614);
        _a0618 = _Y0614*_Y0614 + _Cb0614*_Cb0614 + _Cr0614*_Cr0614;
        _TMP253 = inversesqrt(_a0618);
        _TMP613 = 1.00000000E+00/_TMP253;
        _dist_05_0710260 = _TMP581 + _TMP589 + _TMP597 + _TMP605 + 4.00000000E+00*_TMP613;
        _diff0622 = _TMP15.xyz - _TMP6.xyz;
        _Y0622 = dot(_diff0622, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0622 = 5.31519055E-01*(_diff0622.z - _Y0622);
        _Cr0622 = 6.78149998E-01*(_diff0622.x - _Y0622);
        _a0626 = _Y0622*_Y0622 + _Cb0622*_Cb0622 + _Cr0622*_Cr0622;
        _TMP253 = inversesqrt(_a0626);
        _TMP621 = 1.00000000E+00/_TMP253;
        _diff0630 = _TMP6.xyz - _TMP10.xyz;
        _Y0630 = dot(_diff0630, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0630 = 5.31519055E-01*(_diff0630.z - _Y0630);
        _Cr0630 = 6.78149998E-01*(_diff0630.x - _Y0630);
        _a0634 = _Y0630*_Y0630 + _Cb0630*_Cb0630 + _Cr0630*_Cr0630;
        _TMP253 = inversesqrt(_a0634);
        _TMP629 = 1.00000000E+00/_TMP253;
        _diff0638 = _TMP0.xyz - _TMP4.xyz;
        _Y0638 = dot(_diff0638, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0638 = 5.31519055E-01*(_diff0638.z - _Y0638);
        _Cr0638 = 6.78149998E-01*(_diff0638.x - _Y0638);
        _a0642 = _Y0638*_Y0638 + _Cb0638*_Cb0638 + _Cr0638*_Cr0638;
        _TMP253 = inversesqrt(_a0642);
        _TMP637 = 1.00000000E+00/_TMP253;
        _diff0646 = _TMP4.xyz - _TMP8.xyz;
        _Y0646 = dot(_diff0646, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0646 = 5.31519055E-01*(_diff0646.z - _Y0646);
        _Cr0646 = 6.78149998E-01*(_diff0646.x - _Y0646);
        _a0650 = _Y0646*_Y0646 + _Cb0646*_Cb0646 + _Cr0646*_Cr0646;
        _TMP253 = inversesqrt(_a0650);
        _TMP645 = 1.00000000E+00/_TMP253;
        _diff0654 = _TMP3.xyz - _TMP7.xyz;
        _Y0654 = dot(_diff0654, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0654 = 5.31519055E-01*(_diff0654.z - _Y0654);
        _Cr0654 = 6.78149998E-01*(_diff0654.x - _Y0654);
        _a0658 = _Y0654*_Y0654 + _Cb0654*_Cb0654 + _Cr0654*_Cr0654;
        _TMP253 = inversesqrt(_a0658);
        _TMP653 = 1.00000000E+00/_TMP253;
        _dist_06_0010260 = _TMP621 + _TMP629 + _TMP637 + _TMP645 + 4.00000000E+00*_TMP653;
        _dominantGradient40260 = 3.59999990E+00*_dist_05_0710260 < _dist_06_0010260;
        if (_dist_05_0710260 < _dist_06_0010260 && _TMP305 != _TMP325 && _TMP305 != _TMP333) { // if begin
            if (_dominantGradient40260) { // if begin
                _TMP68 = 2;
            } else {
                _TMP68 = 1;
            } // end if
            _TMP67 = _TMP68;
        } else {
            _TMP67 = 0;
        } // end if
        _blendResult0260.x = _TMP67;
    } // end if
    _dst0260[1] = _TMP7.xyz;
    _dst0260[2] = _TMP7.xyz;
    _dst0260[3] = _TMP7.xyz;
    _dst0260[4] = _TMP7.xyz;
    _dst0260[5] = _TMP7.xyz;
    _dst0260[6] = _TMP7.xyz;
    _dst0260[7] = _TMP7.xyz;
    _dst0260[8] = _TMP7.xyz;
    _dst0260[9] = _TMP7.xyz;
    _dst0260[10] = _TMP7.xyz;
    _dst0260[11] = _TMP7.xyz;
    _dst0260[12] = _TMP7.xyz;
    _dst0260[13] = _TMP7.xyz;
    _dst0260[14] = _TMP7.xyz;
    _dst0260[15] = _TMP7.xyz;
    _dst0260[16] = _TMP7.xyz;
    _dst0260[17] = _TMP7.xyz;
    _dst0260[18] = _TMP7.xyz;
    _dst0260[19] = _TMP7.xyz;
    _dst0260[20] = _TMP7.xyz;
    _dst0260[21] = _TMP7.xyz;
    _dst0260[22] = _TMP7.xyz;
    _dst0260[23] = _TMP7.xyz;
    _dst0260[24] = _TMP7.xyz;
    _a1168 = bvec4(!(_blendResult0260.x == 0), !(_blendResult0260.y == 0), !(_blendResult0260.z == 0), !(_blendResult0260.w == 0));
    _TMP1165 = _a1168.x || _a1168.y || _a1168.z || _a1168.w;
    if (_TMP1165) { // if begin
        _diff0662 = _TMP8.xyz - _TMP9.xyz;
        _Y0662 = dot(_diff0662, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0662 = 5.31519055E-01*(_diff0662.z - _Y0662);
        _Cr0662 = 6.78149998E-01*(_diff0662.x - _Y0662);
        _a0666 = _Y0662*_Y0662 + _Cb0662*_Cb0662 + _Cr0662*_Cr0662;
        _TMP253 = inversesqrt(_a0666);
        _TMP661 = 1.00000000E+00/_TMP253;
        _diff0670 = _TMP10.xyz - _TMP5.xyz;
        _Y0670 = dot(_diff0670, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0670 = 5.31519055E-01*(_diff0670.z - _Y0670);
        _Cr0670 = 6.78149998E-01*(_diff0670.x - _Y0670);
        _a0674 = _Y0670*_Y0670 + _Cb0670*_Cb0670 + _Cr0670*_Cr0670;
        _TMP253 = inversesqrt(_a0674);
        _TMP669 = 1.00000000E+00/_TMP253;
        _haveShallowLine10260 = 2.20000005E+00*_TMP661 <= _TMP669 && _TMP305 != _TMP321 && _TMP325 != _TMP321;
        _haveSteepLine10260 = 2.20000005E+00*_TMP669 <= _TMP661 && _TMP305 != _TMP337 && _TMP333 != _TMP337;
        _needBlend10260 = _blendResult0260.z != 0;
        _diff0680 = _TMP7.xyz - _TMP9.xyz;
        _Y0680 = dot(_diff0680, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0680 = 5.31519055E-01*(_diff0680.z - _Y0680);
        _Cr0680 = 6.78149998E-01*(_diff0680.x - _Y0680);
        _a0684 = _Y0680*_Y0680 + _Cb0680*_Cb0680 + _Cr0680*_Cr0680;
        _TMP253 = inversesqrt(_a0684);
        _TMP679 = 1.00000000E+00/_TMP253;
        _TMP69 = _TMP679 < 1.17647059E-01;
        _diff0690 = _TMP7.xyz - _TMP5.xyz;
        _Y0690 = dot(_diff0690, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0690 = 5.31519055E-01*(_diff0690.z - _Y0690);
        _Cr0690 = 6.78149998E-01*(_diff0690.x - _Y0690);
        _a0694 = _Y0690*_Y0690 + _Cb0690*_Cb0690 + _Cr0690*_Cr0690;
        _TMP253 = inversesqrt(_a0694);
        _TMP689 = 1.00000000E+00/_TMP253;
        _TMP70 = _TMP689 < 1.17647059E-01;
        _diff0700 = _TMP9.xyz - _TMP10.xyz;
        _Y0700 = dot(_diff0700, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0700 = 5.31519055E-01*(_diff0700.z - _Y0700);
        _Cr0700 = 6.78149998E-01*(_diff0700.x - _Y0700);
        _a0704 = _Y0700*_Y0700 + _Cb0700*_Cb0700 + _Cr0700*_Cr0700;
        _TMP253 = inversesqrt(_a0704);
        _TMP699 = 1.00000000E+00/_TMP253;
        _TMP71 = _TMP699 < 1.17647059E-01;
        _diff0710 = _TMP10.xyz - _TMP11.xyz;
        _Y0710 = dot(_diff0710, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0710 = 5.31519055E-01*(_diff0710.z - _Y0710);
        _Cr0710 = 6.78149998E-01*(_diff0710.x - _Y0710);
        _a0714 = _Y0710*_Y0710 + _Cb0710*_Cb0710 + _Cr0710*_Cr0710;
        _TMP253 = inversesqrt(_a0714);
        _TMP709 = 1.00000000E+00/_TMP253;
        _TMP72 = _TMP709 < 1.17647059E-01;
        _diff0720 = _TMP11.xyz - _TMP8.xyz;
        _Y0720 = dot(_diff0720, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0720 = 5.31519055E-01*(_diff0720.z - _Y0720);
        _Cr0720 = 6.78149998E-01*(_diff0720.x - _Y0720);
        _a0724 = _Y0720*_Y0720 + _Cb0720*_Cb0720 + _Cr0720*_Cr0720;
        _TMP253 = inversesqrt(_a0724);
        _TMP719 = 1.00000000E+00/_TMP253;
        _TMP73 = _TMP719 < 1.17647059E-01;
        _diff0730 = _TMP8.xyz - _TMP5.xyz;
        _Y0730 = dot(_diff0730, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0730 = 5.31519055E-01*(_diff0730.z - _Y0730);
        _Cr0730 = 6.78149998E-01*(_diff0730.x - _Y0730);
        _a0734 = _Y0730*_Y0730 + _Cb0730*_Cb0730 + _Cr0730*_Cr0730;
        _TMP253 = inversesqrt(_a0734);
        _TMP729 = 1.00000000E+00/_TMP253;
        _TMP74 = _TMP729 < 1.17647059E-01;
        _diff0740 = _TMP7.xyz - _TMP11.xyz;
        _Y0740 = dot(_diff0740, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0740 = 5.31519055E-01*(_diff0740.z - _Y0740);
        _Cr0740 = 6.78149998E-01*(_diff0740.x - _Y0740);
        _a0744 = _Y0740*_Y0740 + _Cb0740*_Cb0740 + _Cr0740*_Cr0740;
        _TMP253 = inversesqrt(_a0744);
        _TMP739 = 1.00000000E+00/_TMP253;
        _TMP75 = _TMP739 < 1.17647059E-01;
        _doLineBlend10260 = _blendResult0260.z >= 2 || !(_blendResult0260.y != 0 && !_TMP69 || _blendResult0260.w != 0 && !_TMP70 || _TMP71 && _TMP72 && _TMP73 && _TMP74 && !_TMP75);
        _diff0748 = _TMP7.xyz - _TMP8.xyz;
        _Y0748 = dot(_diff0748, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0748 = 5.31519055E-01*(_diff0748.z - _Y0748);
        _Cr0748 = 6.78149998E-01*(_diff0748.x - _Y0748);
        _a0752 = _Y0748*_Y0748 + _Cb0748*_Cb0748 + _Cr0748*_Cr0748;
        _TMP253 = inversesqrt(_a0752);
        _TMP747 = 1.00000000E+00/_TMP253;
        _diff0756 = _TMP7.xyz - _TMP10.xyz;
        _Y0756 = dot(_diff0756, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0756 = 5.31519055E-01*(_diff0756.z - _Y0756);
        _Cr0756 = 6.78149998E-01*(_diff0756.x - _Y0756);
        _a0760 = _Y0756*_Y0756 + _Cb0756*_Cb0756 + _Cr0756*_Cr0756;
        _TMP253 = inversesqrt(_a0760);
        _TMP755 = 1.00000000E+00/_TMP253;
        if (_TMP747 <= _TMP755) { // if begin
            _TMP76 = _TMP8.xyz;
        } else {
            _TMP76 = _TMP10.xyz;
        } // end if
        if (_needBlend10260 && _doLineBlend10260 && _haveSteepLine10260) { // if begin
            _TMP79 = 2.50000000E-01;
        } else {
            _TMP79 = 0.00000000E+00;
        } // end if
        _t0764 = float(_TMP79);
        _dst0260[1] = _TMP7.xyz + _t0764*(_TMP76 - _TMP7.xyz);
        if (_needBlend10260 && _doLineBlend10260) { // if begin
            if (_haveShallowLine10260) { // if begin
                if (_haveSteepLine10260) { // if begin
                    _TMP82 = 6.66666687E-01;
                } else {
                    _TMP82 = 7.50000000E-01;
                } // end if
                _TMP81 = _TMP82;
            } else {
                if (_haveSteepLine10260) { // if begin
                    _TMP83 = 7.50000000E-01;
                } else {
                    _TMP83 = 1.25000000E-01;
                } // end if
                _TMP81 = _TMP83;
            } // end if
            _TMP80 = _TMP81;
        } else {
            _TMP80 = 0.00000000E+00;
        } // end if
        _t0766 = float(_TMP80);
        _dst0260[2] = _TMP7.xyz + _t0766*(_TMP76 - _TMP7.xyz);
        if (_needBlend10260 && _doLineBlend10260 && _haveShallowLine10260) { // if begin
            _TMP84 = 2.50000000E-01;
        } else {
            _TMP84 = 0.00000000E+00;
        } // end if
        _t0768 = float(_TMP84);
        _dst0260[3] = _TMP7.xyz + _t0768*(_TMP76 - _TMP7.xyz);
        if (_needBlend10260 && _doLineBlend10260 && _haveSteepLine10260) { // if begin
            _TMP85 = 7.50000000E-01;
        } else {
            _TMP85 = 0.00000000E+00;
        } // end if
        _t0770 = float(_TMP85);
        _dst0260[9] = _TMP7.xyz + _t0770*(_TMP76 - _TMP7.xyz);
        if (_needBlend10260 && _doLineBlend10260) { // if begin
            if (_haveSteepLine10260) { // if begin
                _TMP87 = 1.00000000E+00;
            } else {
                if (_haveShallowLine10260) { // if begin
                    _TMP88 = 2.50000000E-01;
                } else {
                    _TMP88 = 1.25000000E-01;
                } // end if
                _TMP87 = _TMP88;
            } // end if
            _TMP86 = _TMP87;
        } else {
            _TMP86 = 0.00000000E+00;
        } // end if
        _t0772 = float(_TMP86);
        _dst0260[10] = _TMP7.xyz + _t0772*(_TMP76 - _TMP7.xyz);
        if (_needBlend10260) { // if begin
            if (_doLineBlend10260) { // if begin
                if (!_haveShallowLine10260 && !_haveSteepLine10260) { // if begin
                    _TMP91 = 8.75000000E-01;
                } else {
                    _TMP91 = 1.00000000E+00;
                } // end if
                _TMP90 = _TMP91;
            } else {
                _TMP90 = 2.30674967E-01;
            } // end if
            _TMP89 = _TMP90;
        } else {
            _TMP89 = 0.00000000E+00;
        } // end if
        _t0774 = float(_TMP89);
        _dst0260[11] = _TMP7.xyz + _t0774*(_TMP76 - _TMP7.xyz);
        if (_needBlend10260) { // if begin
            if (_doLineBlend10260) { // if begin
                _TMP93 = 1.00000000E+00;
            } else {
                _TMP93 = 8.63143384E-01;
            } // end if
            _TMP92 = _TMP93;
        } else {
            _TMP92 = 0.00000000E+00;
        } // end if
        _t0776 = float(_TMP92);
        _dst0260[12] = _TMP7.xyz + _t0776*(_TMP76 - _TMP7.xyz);
        if (_needBlend10260) { // if begin
            if (_doLineBlend10260) { // if begin
                if (!_haveShallowLine10260 && !_haveSteepLine10260) { // if begin
                    _TMP96 = 8.75000000E-01;
                } else {
                    _TMP96 = 1.00000000E+00;
                } // end if
                _TMP95 = _TMP96;
            } else {
                _TMP95 = 2.30674967E-01;
            } // end if
            _TMP94 = _TMP95;
        } else {
            _TMP94 = 0.00000000E+00;
        } // end if
        _t0778 = float(_TMP94);
        _dst0260[13] = _TMP7.xyz + _t0778*(_TMP76 - _TMP7.xyz);
        if (_needBlend10260 && _doLineBlend10260) { // if begin
            if (_haveShallowLine10260) { // if begin
                _TMP98 = 1.00000000E+00;
            } else {
                if (_haveSteepLine10260) { // if begin
                    _TMP99 = 2.50000000E-01;
                } else {
                    _TMP99 = 1.25000000E-01;
                } // end if
                _TMP98 = _TMP99;
            } // end if
            _TMP97 = _TMP98;
        } else {
            _TMP97 = 0.00000000E+00;
        } // end if
        _t0780 = float(_TMP97);
        _dst0260[14] = _TMP7.xyz + _t0780*(_TMP76 - _TMP7.xyz);
        if (_needBlend10260 && _doLineBlend10260 && _haveShallowLine10260) { // if begin
            _TMP100 = 7.50000000E-01;
        } else {
            _TMP100 = 0.00000000E+00;
        } // end if
        _t0782 = float(_TMP100);
        _dst0260[15] = _TMP7.xyz + _t0782*(_TMP76 - _TMP7.xyz);
        if (_needBlend10260 && _doLineBlend10260 && _haveShallowLine10260) { // if begin
            _TMP101 = 2.50000000E-01;
        } else {
            _TMP101 = 0.00000000E+00;
        } // end if
        _t0784 = float(_TMP101);
        _dst0260[16] = _TMP7.xyz + _t0784*(_TMP76 - _TMP7.xyz);
        if (_needBlend10260 && _doLineBlend10260 && _haveSteepLine10260) { // if begin
            _TMP102 = 2.50000000E-01;
        } else {
            _TMP102 = 0.00000000E+00;
        } // end if
        _t0786 = float(_TMP102);
        _dst0260[24] = _TMP7.xyz + _t0786*(_TMP76 - _TMP7.xyz);
        _diff0788 = _TMP4.xyz - _TMP11.xyz;
        _Y0788 = dot(_diff0788, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0788 = 5.31519055E-01*(_diff0788.z - _Y0788);
        _Cr0788 = 6.78149998E-01*(_diff0788.x - _Y0788);
        _a0792 = _Y0788*_Y0788 + _Cb0788*_Cb0788 + _Cr0788*_Cr0788;
        _TMP253 = inversesqrt(_a0792);
        _TMP787 = 1.00000000E+00/_TMP253;
        _diff0796 = _TMP8.xyz - _TMP3.xyz;
        _Y0796 = dot(_diff0796, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0796 = 5.31519055E-01*(_diff0796.z - _Y0796);
        _Cr0796 = 6.78149998E-01*(_diff0796.x - _Y0796);
        _a0800 = _Y0796*_Y0796 + _Cb0796*_Cb0796 + _Cr0796*_Cr0796;
        _TMP253 = inversesqrt(_a0800);
        _TMP795 = 1.00000000E+00/_TMP253;
        _haveShallowLine10260 = 2.20000005E+00*_TMP787 <= _TMP795 && _TMP305 != _TMP313 && _TMP317 != _TMP313;
        _haveSteepLine10260 = 2.20000005E+00*_TMP795 <= _TMP787 && _TMP305 != _TMP329 && _TMP325 != _TMP329;
        _needBlend10260 = _blendResult0260.y != 0;
        _diff0806 = _TMP7.xyz - _TMP11.xyz;
        _Y0806 = dot(_diff0806, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0806 = 5.31519055E-01*(_diff0806.z - _Y0806);
        _Cr0806 = 6.78149998E-01*(_diff0806.x - _Y0806);
        _a0810 = _Y0806*_Y0806 + _Cb0806*_Cb0806 + _Cr0806*_Cr0806;
        _TMP253 = inversesqrt(_a0810);
        _TMP805 = 1.00000000E+00/_TMP253;
        _TMP103 = _TMP805 < 1.17647059E-01;
        _diff0816 = _TMP7.xyz - _TMP3.xyz;
        _Y0816 = dot(_diff0816, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0816 = 5.31519055E-01*(_diff0816.z - _Y0816);
        _Cr0816 = 6.78149998E-01*(_diff0816.x - _Y0816);
        _a0820 = _Y0816*_Y0816 + _Cb0816*_Cb0816 + _Cr0816*_Cr0816;
        _TMP253 = inversesqrt(_a0820);
        _TMP815 = 1.00000000E+00/_TMP253;
        _TMP104 = _TMP815 < 1.17647059E-01;
        _diff0826 = _TMP11.xyz - _TMP8.xyz;
        _Y0826 = dot(_diff0826, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0826 = 5.31519055E-01*(_diff0826.z - _Y0826);
        _Cr0826 = 6.78149998E-01*(_diff0826.x - _Y0826);
        _a0830 = _Y0826*_Y0826 + _Cb0826*_Cb0826 + _Cr0826*_Cr0826;
        _TMP253 = inversesqrt(_a0830);
        _TMP825 = 1.00000000E+00/_TMP253;
        _TMP105 = _TMP825 < 1.17647059E-01;
        _diff0836 = _TMP8.xyz - _TMP5.xyz;
        _Y0836 = dot(_diff0836, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0836 = 5.31519055E-01*(_diff0836.z - _Y0836);
        _Cr0836 = 6.78149998E-01*(_diff0836.x - _Y0836);
        _a0840 = _Y0836*_Y0836 + _Cb0836*_Cb0836 + _Cr0836*_Cr0836;
        _TMP253 = inversesqrt(_a0840);
        _TMP835 = 1.00000000E+00/_TMP253;
        _TMP106 = _TMP835 < 1.17647059E-01;
        _diff0846 = _TMP5.xyz - _TMP4.xyz;
        _Y0846 = dot(_diff0846, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0846 = 5.31519055E-01*(_diff0846.z - _Y0846);
        _Cr0846 = 6.78149998E-01*(_diff0846.x - _Y0846);
        _a0850 = _Y0846*_Y0846 + _Cb0846*_Cb0846 + _Cr0846*_Cr0846;
        _TMP253 = inversesqrt(_a0850);
        _TMP845 = 1.00000000E+00/_TMP253;
        _TMP107 = _TMP845 < 1.17647059E-01;
        _diff0856 = _TMP4.xyz - _TMP3.xyz;
        _Y0856 = dot(_diff0856, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0856 = 5.31519055E-01*(_diff0856.z - _Y0856);
        _Cr0856 = 6.78149998E-01*(_diff0856.x - _Y0856);
        _a0860 = _Y0856*_Y0856 + _Cb0856*_Cb0856 + _Cr0856*_Cr0856;
        _TMP253 = inversesqrt(_a0860);
        _TMP855 = 1.00000000E+00/_TMP253;
        _TMP108 = _TMP855 < 1.17647059E-01;
        _diff0866 = _TMP7.xyz - _TMP5.xyz;
        _Y0866 = dot(_diff0866, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0866 = 5.31519055E-01*(_diff0866.z - _Y0866);
        _Cr0866 = 6.78149998E-01*(_diff0866.x - _Y0866);
        _a0870 = _Y0866*_Y0866 + _Cb0866*_Cb0866 + _Cr0866*_Cr0866;
        _TMP253 = inversesqrt(_a0870);
        _TMP865 = 1.00000000E+00/_TMP253;
        _TMP109 = _TMP865 < 1.17647059E-01;
        _doLineBlend10260 = _blendResult0260.y >= 2 || !(_blendResult0260.x != 0 && !_TMP103 || _blendResult0260.z != 0 && !_TMP104 || _TMP105 && _TMP106 && _TMP107 && _TMP108 && !_TMP109);
        _diff0874 = _TMP7.xyz - _TMP4.xyz;
        _Y0874 = dot(_diff0874, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0874 = 5.31519055E-01*(_diff0874.z - _Y0874);
        _Cr0874 = 6.78149998E-01*(_diff0874.x - _Y0874);
        _a0878 = _Y0874*_Y0874 + _Cb0874*_Cb0874 + _Cr0874*_Cr0874;
        _TMP253 = inversesqrt(_a0878);
        _TMP873 = 1.00000000E+00/_TMP253;
        _diff0882 = _TMP7.xyz - _TMP8.xyz;
        _Y0882 = dot(_diff0882, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0882 = 5.31519055E-01*(_diff0882.z - _Y0882);
        _Cr0882 = 6.78149998E-01*(_diff0882.x - _Y0882);
        _a0886 = _Y0882*_Y0882 + _Cb0882*_Cb0882 + _Cr0882*_Cr0882;
        _TMP253 = inversesqrt(_a0886);
        _TMP881 = 1.00000000E+00/_TMP253;
        if (_TMP873 <= _TMP881) { // if begin
            _TMP110 = _TMP4.xyz;
        } else {
            _TMP110 = _TMP8.xyz;
        } // end if
        if (_needBlend10260 && _doLineBlend10260 && _haveSteepLine10260) { // if begin
            _TMP113 = 2.50000000E-01;
        } else {
            _TMP113 = 0.00000000E+00;
        } // end if
        _t0890 = float(_TMP113);
        _dst0260[7] = _TMP7.xyz + _t0890*(_TMP110 - _TMP7.xyz);
        if (_needBlend10260 && _doLineBlend10260) { // if begin
            if (_haveShallowLine10260) { // if begin
                if (_haveSteepLine10260) { // if begin
                    _TMP116 = 6.66666687E-01;
                } else {
                    _TMP116 = 7.50000000E-01;
                } // end if
                _TMP115 = _TMP116;
            } else {
                if (_haveSteepLine10260) { // if begin
                    _TMP117 = 7.50000000E-01;
                } else {
                    _TMP117 = 1.25000000E-01;
                } // end if
                _TMP115 = _TMP117;
            } // end if
            _TMP114 = _TMP115;
        } else {
            _TMP114 = 0.00000000E+00;
        } // end if
        _t0892 = float(_TMP114);
        _dst0260[8] = _TMP7.xyz + _t0892*(_TMP110 - _TMP7.xyz);
        if (_needBlend10260 && _doLineBlend10260 && _haveShallowLine10260) { // if begin
            _TMP118 = 2.50000000E-01;
        } else {
            _TMP118 = 0.00000000E+00;
        } // end if
        _t0894 = float(_TMP118);
        _dst0260[1] = _dst0260[1] + _t0894*(_TMP110 - _dst0260[1]);
        if (_needBlend10260 && _doLineBlend10260 && _haveSteepLine10260) { // if begin
            _TMP119 = 7.50000000E-01;
        } else {
            _TMP119 = 0.00000000E+00;
        } // end if
        _t0896 = float(_TMP119);
        _dst0260[21] = _TMP7.xyz + _t0896*(_TMP110 - _TMP7.xyz);
        if (_needBlend10260 && _doLineBlend10260) { // if begin
            if (_haveSteepLine10260) { // if begin
                _TMP121 = 1.00000000E+00;
            } else {
                if (_haveShallowLine10260) { // if begin
                    _TMP122 = 2.50000000E-01;
                } else {
                    _TMP122 = 1.25000000E-01;
                } // end if
                _TMP121 = _TMP122;
            } // end if
            _TMP120 = _TMP121;
        } else {
            _TMP120 = 0.00000000E+00;
        } // end if
        _t0898 = float(_TMP120);
        _dst0260[22] = _TMP7.xyz + _t0898*(_TMP110 - _TMP7.xyz);
        if (_needBlend10260) { // if begin
            if (_doLineBlend10260) { // if begin
                if (!_haveShallowLine10260 && !_haveSteepLine10260) { // if begin
                    _TMP125 = 8.75000000E-01;
                } else {
                    _TMP125 = 1.00000000E+00;
                } // end if
                _TMP124 = _TMP125;
            } else {
                _TMP124 = 2.30674967E-01;
            } // end if
            _TMP123 = _TMP124;
        } else {
            _TMP123 = 0.00000000E+00;
        } // end if
        _t0900 = float(_TMP123);
        _dst0260[23] = _TMP7.xyz + _t0900*(_TMP110 - _TMP7.xyz);
        if (_needBlend10260) { // if begin
            if (_doLineBlend10260) { // if begin
                _TMP127 = 1.00000000E+00;
            } else {
                _TMP127 = 8.63143384E-01;
            } // end if
            _TMP126 = _TMP127;
        } else {
            _TMP126 = 0.00000000E+00;
        } // end if
        _t0902 = float(_TMP126);
        _dst0260[24] = _dst0260[24] + _t0902*(_TMP110 - _dst0260[24]);
        if (_needBlend10260) { // if begin
            if (_doLineBlend10260) { // if begin
                if (!_haveShallowLine10260 && !_haveSteepLine10260) { // if begin
                    _TMP130 = 8.75000000E-01;
                } else {
                    _TMP130 = 1.00000000E+00;
                } // end if
                _TMP129 = _TMP130;
            } else {
                _TMP129 = 2.30674967E-01;
            } // end if
            _TMP128 = _TMP129;
        } else {
            _TMP128 = 0.00000000E+00;
        } // end if
        _t0904 = float(_TMP128);
        _dst0260[9] = _dst0260[9] + _t0904*(_TMP110 - _dst0260[9]);
        if (_needBlend10260 && _doLineBlend10260) { // if begin
            if (_haveShallowLine10260) { // if begin
                _TMP132 = 1.00000000E+00;
            } else {
                if (_haveSteepLine10260) { // if begin
                    _TMP133 = 2.50000000E-01;
                } else {
                    _TMP133 = 1.25000000E-01;
                } // end if
                _TMP132 = _TMP133;
            } // end if
            _TMP131 = _TMP132;
        } else {
            _TMP131 = 0.00000000E+00;
        } // end if
        _t0906 = float(_TMP131);
        _dst0260[10] = _dst0260[10] + _t0906*(_TMP110 - _dst0260[10]);
        if (_needBlend10260 && _doLineBlend10260 && _haveShallowLine10260) { // if begin
            _TMP134 = 7.50000000E-01;
        } else {
            _TMP134 = 0.00000000E+00;
        } // end if
        _t0908 = float(_TMP134);
        _dst0260[11] = _dst0260[11] + _t0908*(_TMP110 - _dst0260[11]);
        if (_needBlend10260 && _doLineBlend10260 && _haveShallowLine10260) { // if begin
            _TMP135 = 2.50000000E-01;
        } else {
            _TMP135 = 0.00000000E+00;
        } // end if
        _t0910 = float(_TMP135);
        _dst0260[12] = _dst0260[12] + _t0910*(_TMP110 - _dst0260[12]);
        if (_needBlend10260 && _doLineBlend10260 && _haveSteepLine10260) { // if begin
            _TMP136 = 2.50000000E-01;
        } else {
            _TMP136 = 0.00000000E+00;
        } // end if
        _t0912 = float(_TMP136);
        _dst0260[20] = _TMP7.xyz + _t0912*(_TMP110 - _TMP7.xyz);
        _diff0914 = _TMP6.xyz - _TMP5.xyz;
        _Y0914 = dot(_diff0914, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0914 = 5.31519055E-01*(_diff0914.z - _Y0914);
        _Cr0914 = 6.78149998E-01*(_diff0914.x - _Y0914);
        _a0918 = _Y0914*_Y0914 + _Cb0914*_Cb0914 + _Cr0914*_Cr0914;
        _TMP253 = inversesqrt(_a0918);
        _TMP913 = 1.00000000E+00/_TMP253;
        _diff0922 = _TMP4.xyz - _TMP9.xyz;
        _Y0922 = dot(_diff0922, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0922 = 5.31519055E-01*(_diff0922.z - _Y0922);
        _Cr0922 = 6.78149998E-01*(_diff0922.x - _Y0922);
        _a0926 = _Y0922*_Y0922 + _Cb0922*_Cb0922 + _Cr0922*_Cr0922;
        _TMP253 = inversesqrt(_a0926);
        _TMP921 = 1.00000000E+00/_TMP253;
        _haveShallowLine10260 = 2.20000005E+00*_TMP913 <= _TMP921 && _TMP305 != _TMP337 && _TMP309 != _TMP337;
        _haveSteepLine10260 = 2.20000005E+00*_TMP921 <= _TMP913 && _TMP305 != _TMP321 && _TMP317 != _TMP321;
        _needBlend10260 = _blendResult0260.x != 0;
        _diff0932 = _TMP7.xyz - _TMP5.xyz;
        _Y0932 = dot(_diff0932, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0932 = 5.31519055E-01*(_diff0932.z - _Y0932);
        _Cr0932 = 6.78149998E-01*(_diff0932.x - _Y0932);
        _a0936 = _Y0932*_Y0932 + _Cb0932*_Cb0932 + _Cr0932*_Cr0932;
        _TMP253 = inversesqrt(_a0936);
        _TMP931 = 1.00000000E+00/_TMP253;
        _TMP137 = _TMP931 < 1.17647059E-01;
        _diff0942 = _TMP7.xyz - _TMP9.xyz;
        _Y0942 = dot(_diff0942, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0942 = 5.31519055E-01*(_diff0942.z - _Y0942);
        _Cr0942 = 6.78149998E-01*(_diff0942.x - _Y0942);
        _a0946 = _Y0942*_Y0942 + _Cb0942*_Cb0942 + _Cr0942*_Cr0942;
        _TMP253 = inversesqrt(_a0946);
        _TMP941 = 1.00000000E+00/_TMP253;
        _TMP138 = _TMP941 < 1.17647059E-01;
        _diff0952 = _TMP5.xyz - _TMP4.xyz;
        _Y0952 = dot(_diff0952, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0952 = 5.31519055E-01*(_diff0952.z - _Y0952);
        _Cr0952 = 6.78149998E-01*(_diff0952.x - _Y0952);
        _a0956 = _Y0952*_Y0952 + _Cb0952*_Cb0952 + _Cr0952*_Cr0952;
        _TMP253 = inversesqrt(_a0956);
        _TMP951 = 1.00000000E+00/_TMP253;
        _TMP139 = _TMP951 < 1.17647059E-01;
        _diff0962 = _TMP4.xyz - _TMP3.xyz;
        _Y0962 = dot(_diff0962, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0962 = 5.31519055E-01*(_diff0962.z - _Y0962);
        _Cr0962 = 6.78149998E-01*(_diff0962.x - _Y0962);
        _a0966 = _Y0962*_Y0962 + _Cb0962*_Cb0962 + _Cr0962*_Cr0962;
        _TMP253 = inversesqrt(_a0966);
        _TMP961 = 1.00000000E+00/_TMP253;
        _TMP140 = _TMP961 < 1.17647059E-01;
        _diff0972 = _TMP3.xyz - _TMP6.xyz;
        _Y0972 = dot(_diff0972, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0972 = 5.31519055E-01*(_diff0972.z - _Y0972);
        _Cr0972 = 6.78149998E-01*(_diff0972.x - _Y0972);
        _a0976 = _Y0972*_Y0972 + _Cb0972*_Cb0972 + _Cr0972*_Cr0972;
        _TMP253 = inversesqrt(_a0976);
        _TMP971 = 1.00000000E+00/_TMP253;
        _TMP141 = _TMP971 < 1.17647059E-01;
        _diff0982 = _TMP6.xyz - _TMP9.xyz;
        _Y0982 = dot(_diff0982, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0982 = 5.31519055E-01*(_diff0982.z - _Y0982);
        _Cr0982 = 6.78149998E-01*(_diff0982.x - _Y0982);
        _a0986 = _Y0982*_Y0982 + _Cb0982*_Cb0982 + _Cr0982*_Cr0982;
        _TMP253 = inversesqrt(_a0986);
        _TMP981 = 1.00000000E+00/_TMP253;
        _TMP142 = _TMP981 < 1.17647059E-01;
        _diff0992 = _TMP7.xyz - _TMP3.xyz;
        _Y0992 = dot(_diff0992, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0992 = 5.31519055E-01*(_diff0992.z - _Y0992);
        _Cr0992 = 6.78149998E-01*(_diff0992.x - _Y0992);
        _a0996 = _Y0992*_Y0992 + _Cb0992*_Cb0992 + _Cr0992*_Cr0992;
        _TMP253 = inversesqrt(_a0996);
        _TMP991 = 1.00000000E+00/_TMP253;
        _TMP143 = _TMP991 < 1.17647059E-01;
        _doLineBlend10260 = _blendResult0260.x >= 2 || !(_blendResult0260.w != 0 && !_TMP137 || _blendResult0260.y != 0 && !_TMP138 || _TMP139 && _TMP140 && _TMP141 && _TMP142 && !_TMP143);
        _diff1000 = _TMP7.xyz - _TMP6.xyz;
        _Y1000 = dot(_diff1000, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1000 = 5.31519055E-01*(_diff1000.z - _Y1000);
        _Cr1000 = 6.78149998E-01*(_diff1000.x - _Y1000);
        _a1004 = _Y1000*_Y1000 + _Cb1000*_Cb1000 + _Cr1000*_Cr1000;
        _TMP253 = inversesqrt(_a1004);
        _TMP999 = 1.00000000E+00/_TMP253;
        _diff1008 = _TMP7.xyz - _TMP4.xyz;
        _Y1008 = dot(_diff1008, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1008 = 5.31519055E-01*(_diff1008.z - _Y1008);
        _Cr1008 = 6.78149998E-01*(_diff1008.x - _Y1008);
        _a1012 = _Y1008*_Y1008 + _Cb1008*_Cb1008 + _Cr1008*_Cr1008;
        _TMP253 = inversesqrt(_a1012);
        _TMP1007 = 1.00000000E+00/_TMP253;
        if (_TMP999 <= _TMP1007) { // if begin
            _TMP144 = _TMP6.xyz;
        } else {
            _TMP144 = _TMP4.xyz;
        } // end if
        if (_needBlend10260 && _doLineBlend10260 && _haveSteepLine10260) { // if begin
            _TMP147 = 2.50000000E-01;
        } else {
            _TMP147 = 0.00000000E+00;
        } // end if
        _t1016 = float(_TMP147);
        _dst0260[5] = _TMP7.xyz + _t1016*(_TMP144 - _TMP7.xyz);
        if (_needBlend10260 && _doLineBlend10260) { // if begin
            if (_haveShallowLine10260) { // if begin
                if (_haveSteepLine10260) { // if begin
                    _TMP150 = 6.66666687E-01;
                } else {
                    _TMP150 = 7.50000000E-01;
                } // end if
                _TMP149 = _TMP150;
            } else {
                if (_haveSteepLine10260) { // if begin
                    _TMP151 = 7.50000000E-01;
                } else {
                    _TMP151 = 1.25000000E-01;
                } // end if
                _TMP149 = _TMP151;
            } // end if
            _TMP148 = _TMP149;
        } else {
            _TMP148 = 0.00000000E+00;
        } // end if
        _t1018 = float(_TMP148);
        _dst0260[6] = _TMP7.xyz + _t1018*(_TMP144 - _TMP7.xyz);
        if (_needBlend10260 && _doLineBlend10260 && _haveShallowLine10260) { // if begin
            _TMP152 = 2.50000000E-01;
        } else {
            _TMP152 = 0.00000000E+00;
        } // end if
        _t1020 = float(_TMP152);
        _dst0260[7] = _dst0260[7] + _t1020*(_TMP144 - _dst0260[7]);
        if (_needBlend10260 && _doLineBlend10260 && _haveSteepLine10260) { // if begin
            _TMP153 = 7.50000000E-01;
        } else {
            _TMP153 = 0.00000000E+00;
        } // end if
        _t1022 = float(_TMP153);
        _dst0260[17] = _TMP7.xyz + _t1022*(_TMP144 - _TMP7.xyz);
        if (_needBlend10260 && _doLineBlend10260) { // if begin
            if (_haveSteepLine10260) { // if begin
                _TMP155 = 1.00000000E+00;
            } else {
                if (_haveShallowLine10260) { // if begin
                    _TMP156 = 2.50000000E-01;
                } else {
                    _TMP156 = 1.25000000E-01;
                } // end if
                _TMP155 = _TMP156;
            } // end if
            _TMP154 = _TMP155;
        } else {
            _TMP154 = 0.00000000E+00;
        } // end if
        _t1024 = float(_TMP154);
        _dst0260[18] = _TMP7.xyz + _t1024*(_TMP144 - _TMP7.xyz);
        if (_needBlend10260) { // if begin
            if (_doLineBlend10260) { // if begin
                if (!_haveShallowLine10260 && !_haveSteepLine10260) { // if begin
                    _TMP159 = 8.75000000E-01;
                } else {
                    _TMP159 = 1.00000000E+00;
                } // end if
                _TMP158 = _TMP159;
            } else {
                _TMP158 = 2.30674967E-01;
            } // end if
            _TMP157 = _TMP158;
        } else {
            _TMP157 = 0.00000000E+00;
        } // end if
        _t1026 = float(_TMP157);
        _dst0260[19] = _TMP7.xyz + _t1026*(_TMP144 - _TMP7.xyz);
        if (_needBlend10260) { // if begin
            if (_doLineBlend10260) { // if begin
                _TMP161 = 1.00000000E+00;
            } else {
                _TMP161 = 8.63143384E-01;
            } // end if
            _TMP160 = _TMP161;
        } else {
            _TMP160 = 0.00000000E+00;
        } // end if
        _t1028 = float(_TMP160);
        _dst0260[20] = _dst0260[20] + _t1028*(_TMP144 - _dst0260[20]);
        if (_needBlend10260) { // if begin
            if (_doLineBlend10260) { // if begin
                if (!_haveShallowLine10260 && !_haveSteepLine10260) { // if begin
                    _TMP164 = 8.75000000E-01;
                } else {
                    _TMP164 = 1.00000000E+00;
                } // end if
                _TMP163 = _TMP164;
            } else {
                _TMP163 = 2.30674967E-01;
            } // end if
            _TMP162 = _TMP163;
        } else {
            _TMP162 = 0.00000000E+00;
        } // end if
        _t1030 = float(_TMP162);
        _dst0260[21] = _dst0260[21] + _t1030*(_TMP144 - _dst0260[21]);
        if (_needBlend10260 && _doLineBlend10260) { // if begin
            if (_haveShallowLine10260) { // if begin
                _TMP166 = 1.00000000E+00;
            } else {
                if (_haveSteepLine10260) { // if begin
                    _TMP167 = 2.50000000E-01;
                } else {
                    _TMP167 = 1.25000000E-01;
                } // end if
                _TMP166 = _TMP167;
            } // end if
            _TMP165 = _TMP166;
        } else {
            _TMP165 = 0.00000000E+00;
        } // end if
        _t1032 = float(_TMP165);
        _dst0260[22] = _dst0260[22] + _t1032*(_TMP144 - _dst0260[22]);
        if (_needBlend10260 && _doLineBlend10260 && _haveShallowLine10260) { // if begin
            _TMP168 = 7.50000000E-01;
        } else {
            _TMP168 = 0.00000000E+00;
        } // end if
        _t1034 = float(_TMP168);
        _dst0260[23] = _dst0260[23] + _t1034*(_TMP144 - _dst0260[23]);
        if (_needBlend10260 && _doLineBlend10260 && _haveShallowLine10260) { // if begin
            _TMP169 = 2.50000000E-01;
        } else {
            _TMP169 = 0.00000000E+00;
        } // end if
        _t1036 = float(_TMP169);
        _dst0260[24] = _dst0260[24] + _t1036*(_TMP144 - _dst0260[24]);
        if (_needBlend10260 && _doLineBlend10260 && _haveSteepLine10260) { // if begin
            _TMP170 = 2.50000000E-01;
        } else {
            _TMP170 = 0.00000000E+00;
        } // end if
        _t1038 = float(_TMP170);
        _dst0260[16] = _dst0260[16] + _t1038*(_TMP144 - _dst0260[16]);
        _diff1040 = _TMP10.xyz - _TMP3.xyz;
        _Y1040 = dot(_diff1040, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1040 = 5.31519055E-01*(_diff1040.z - _Y1040);
        _Cr1040 = 6.78149998E-01*(_diff1040.x - _Y1040);
        _a1044 = _Y1040*_Y1040 + _Cb1040*_Cb1040 + _Cr1040*_Cr1040;
        _TMP253 = inversesqrt(_a1044);
        _TMP1039 = 1.00000000E+00/_TMP253;
        _diff1048 = _TMP6.xyz - _TMP11.xyz;
        _Y1048 = dot(_diff1048, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1048 = 5.31519055E-01*(_diff1048.z - _Y1048);
        _Cr1048 = 6.78149998E-01*(_diff1048.x - _Y1048);
        _a1052 = _Y1048*_Y1048 + _Cb1048*_Cb1048 + _Cr1048*_Cr1048;
        _TMP253 = inversesqrt(_a1052);
        _TMP1047 = 1.00000000E+00/_TMP253;
        _haveShallowLine10260 = 2.20000005E+00*_TMP1039 <= _TMP1047 && _TMP305 != _TMP329 && _TMP333 != _TMP329;
        _haveSteepLine10260 = 2.20000005E+00*_TMP1047 <= _TMP1039 && _TMP305 != _TMP313 && _TMP309 != _TMP313;
        _needBlend10260 = _blendResult0260.w != 0;
        _diff1058 = _TMP7.xyz - _TMP3.xyz;
        _Y1058 = dot(_diff1058, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1058 = 5.31519055E-01*(_diff1058.z - _Y1058);
        _Cr1058 = 6.78149998E-01*(_diff1058.x - _Y1058);
        _a1062 = _Y1058*_Y1058 + _Cb1058*_Cb1058 + _Cr1058*_Cr1058;
        _TMP253 = inversesqrt(_a1062);
        _TMP1057 = 1.00000000E+00/_TMP253;
        _TMP171 = _TMP1057 < 1.17647059E-01;
        _diff1068 = _TMP7.xyz - _TMP11.xyz;
        _Y1068 = dot(_diff1068, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1068 = 5.31519055E-01*(_diff1068.z - _Y1068);
        _Cr1068 = 6.78149998E-01*(_diff1068.x - _Y1068);
        _a1072 = _Y1068*_Y1068 + _Cb1068*_Cb1068 + _Cr1068*_Cr1068;
        _TMP253 = inversesqrt(_a1072);
        _TMP1067 = 1.00000000E+00/_TMP253;
        _TMP172 = _TMP1067 < 1.17647059E-01;
        _diff1078 = _TMP3.xyz - _TMP6.xyz;
        _Y1078 = dot(_diff1078, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1078 = 5.31519055E-01*(_diff1078.z - _Y1078);
        _Cr1078 = 6.78149998E-01*(_diff1078.x - _Y1078);
        _a1082 = _Y1078*_Y1078 + _Cb1078*_Cb1078 + _Cr1078*_Cr1078;
        _TMP253 = inversesqrt(_a1082);
        _TMP1077 = 1.00000000E+00/_TMP253;
        _TMP173 = _TMP1077 < 1.17647059E-01;
        _diff1088 = _TMP6.xyz - _TMP9.xyz;
        _Y1088 = dot(_diff1088, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1088 = 5.31519055E-01*(_diff1088.z - _Y1088);
        _Cr1088 = 6.78149998E-01*(_diff1088.x - _Y1088);
        _a1092 = _Y1088*_Y1088 + _Cb1088*_Cb1088 + _Cr1088*_Cr1088;
        _TMP253 = inversesqrt(_a1092);
        _TMP1087 = 1.00000000E+00/_TMP253;
        _TMP174 = _TMP1087 < 1.17647059E-01;
        _diff1098 = _TMP9.xyz - _TMP10.xyz;
        _Y1098 = dot(_diff1098, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1098 = 5.31519055E-01*(_diff1098.z - _Y1098);
        _Cr1098 = 6.78149998E-01*(_diff1098.x - _Y1098);
        _a1102 = _Y1098*_Y1098 + _Cb1098*_Cb1098 + _Cr1098*_Cr1098;
        _TMP253 = inversesqrt(_a1102);
        _TMP1097 = 1.00000000E+00/_TMP253;
        _TMP175 = _TMP1097 < 1.17647059E-01;
        _diff1108 = _TMP10.xyz - _TMP11.xyz;
        _Y1108 = dot(_diff1108, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1108 = 5.31519055E-01*(_diff1108.z - _Y1108);
        _Cr1108 = 6.78149998E-01*(_diff1108.x - _Y1108);
        _a1112 = _Y1108*_Y1108 + _Cb1108*_Cb1108 + _Cr1108*_Cr1108;
        _TMP253 = inversesqrt(_a1112);
        _TMP1107 = 1.00000000E+00/_TMP253;
        _TMP176 = _TMP1107 < 1.17647059E-01;
        _diff1118 = _TMP7.xyz - _TMP9.xyz;
        _Y1118 = dot(_diff1118, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1118 = 5.31519055E-01*(_diff1118.z - _Y1118);
        _Cr1118 = 6.78149998E-01*(_diff1118.x - _Y1118);
        _a1122 = _Y1118*_Y1118 + _Cb1118*_Cb1118 + _Cr1118*_Cr1118;
        _TMP253 = inversesqrt(_a1122);
        _TMP1117 = 1.00000000E+00/_TMP253;
        _TMP177 = _TMP1117 < 1.17647059E-01;
        _doLineBlend10260 = _blendResult0260.w >= 2 || !(_blendResult0260.z != 0 && !_TMP171 || _blendResult0260.x != 0 && !_TMP172 || _TMP173 && _TMP174 && _TMP175 && _TMP176 && !_TMP177);
        _diff1126 = _TMP7.xyz - _TMP10.xyz;
        _Y1126 = dot(_diff1126, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1126 = 5.31519055E-01*(_diff1126.z - _Y1126);
        _Cr1126 = 6.78149998E-01*(_diff1126.x - _Y1126);
        _a1130 = _Y1126*_Y1126 + _Cb1126*_Cb1126 + _Cr1126*_Cr1126;
        _TMP253 = inversesqrt(_a1130);
        _TMP1125 = 1.00000000E+00/_TMP253;
        _diff1134 = _TMP7.xyz - _TMP6.xyz;
        _Y1134 = dot(_diff1134, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1134 = 5.31519055E-01*(_diff1134.z - _Y1134);
        _Cr1134 = 6.78149998E-01*(_diff1134.x - _Y1134);
        _a1138 = _Y1134*_Y1134 + _Cb1134*_Cb1134 + _Cr1134*_Cr1134;
        _TMP253 = inversesqrt(_a1138);
        _TMP1133 = 1.00000000E+00/_TMP253;
        if (_TMP1125 <= _TMP1133) { // if begin
            _TMP178 = _TMP10.xyz;
        } else {
            _TMP178 = _TMP6.xyz;
        } // end if
        if (_needBlend10260 && _doLineBlend10260 && _haveSteepLine10260) { // if begin
            _TMP181 = 2.50000000E-01;
        } else {
            _TMP181 = 0.00000000E+00;
        } // end if
        _t1142 = float(_TMP181);
        _dst0260[3] = _dst0260[3] + _t1142*(_TMP178 - _dst0260[3]);
        if (_needBlend10260 && _doLineBlend10260) { // if begin
            if (_haveShallowLine10260) { // if begin
                if (_haveSteepLine10260) { // if begin
                    _TMP184 = 6.66666687E-01;
                } else {
                    _TMP184 = 7.50000000E-01;
                } // end if
                _TMP183 = _TMP184;
            } else {
                if (_haveSteepLine10260) { // if begin
                    _TMP185 = 7.50000000E-01;
                } else {
                    _TMP185 = 1.25000000E-01;
                } // end if
                _TMP183 = _TMP185;
            } // end if
            _TMP182 = _TMP183;
        } else {
            _TMP182 = 0.00000000E+00;
        } // end if
        _t1144 = float(_TMP182);
        _dst0260[4] = _TMP7.xyz + _t1144*(_TMP178 - _TMP7.xyz);
        if (_needBlend10260 && _doLineBlend10260 && _haveShallowLine10260) { // if begin
            _TMP186 = 2.50000000E-01;
        } else {
            _TMP186 = 0.00000000E+00;
        } // end if
        _t1146 = float(_TMP186);
        _dst0260[5] = _dst0260[5] + _t1146*(_TMP178 - _dst0260[5]);
        if (_needBlend10260 && _doLineBlend10260 && _haveSteepLine10260) { // if begin
            _TMP187 = 7.50000000E-01;
        } else {
            _TMP187 = 0.00000000E+00;
        } // end if
        _t1148 = float(_TMP187);
        _dst0260[13] = _dst0260[13] + _t1148*(_TMP178 - _dst0260[13]);
        if (_needBlend10260 && _doLineBlend10260) { // if begin
            if (_haveSteepLine10260) { // if begin
                _TMP189 = 1.00000000E+00;
            } else {
                if (_haveShallowLine10260) { // if begin
                    _TMP190 = 2.50000000E-01;
                } else {
                    _TMP190 = 1.25000000E-01;
                } // end if
                _TMP189 = _TMP190;
            } // end if
            _TMP188 = _TMP189;
        } else {
            _TMP188 = 0.00000000E+00;
        } // end if
        _t1150 = float(_TMP188);
        _dst0260[14] = _dst0260[14] + _t1150*(_TMP178 - _dst0260[14]);
        if (_needBlend10260) { // if begin
            if (_doLineBlend10260) { // if begin
                if (!_haveShallowLine10260 && !_haveSteepLine10260) { // if begin
                    _TMP193 = 8.75000000E-01;
                } else {
                    _TMP193 = 1.00000000E+00;
                } // end if
                _TMP192 = _TMP193;
            } else {
                _TMP192 = 2.30674967E-01;
            } // end if
            _TMP191 = _TMP192;
        } else {
            _TMP191 = 0.00000000E+00;
        } // end if
        _t1152 = float(_TMP191);
        _dst0260[15] = _dst0260[15] + _t1152*(_TMP178 - _dst0260[15]);
        if (_needBlend10260) { // if begin
            if (_doLineBlend10260) { // if begin
                _TMP195 = 1.00000000E+00;
            } else {
                _TMP195 = 8.63143384E-01;
            } // end if
            _TMP194 = _TMP195;
        } else {
            _TMP194 = 0.00000000E+00;
        } // end if
        _t1154 = float(_TMP194);
        _dst0260[16] = _dst0260[16] + _t1154*(_TMP178 - _dst0260[16]);
        if (_needBlend10260) { // if begin
            if (_doLineBlend10260) { // if begin
                if (!_haveShallowLine10260 && !_haveSteepLine10260) { // if begin
                    _TMP198 = 8.75000000E-01;
                } else {
                    _TMP198 = 1.00000000E+00;
                } // end if
                _TMP197 = _TMP198;
            } else {
                _TMP197 = 2.30674967E-01;
            } // end if
            _TMP196 = _TMP197;
        } else {
            _TMP196 = 0.00000000E+00;
        } // end if
        _t1156 = float(_TMP196);
        _dst0260[17] = _dst0260[17] + _t1156*(_TMP178 - _dst0260[17]);
        if (_needBlend10260 && _doLineBlend10260) { // if begin
            if (_haveShallowLine10260) { // if begin
                _TMP200 = 1.00000000E+00;
            } else {
                if (_haveSteepLine10260) { // if begin
                    _TMP201 = 2.50000000E-01;
                } else {
                    _TMP201 = 1.25000000E-01;
                } // end if
                _TMP200 = _TMP201;
            } // end if
            _TMP199 = _TMP200;
        } else {
            _TMP199 = 0.00000000E+00;
        } // end if
        _t1158 = float(_TMP199);
        _dst0260[18] = _dst0260[18] + _t1158*(_TMP178 - _dst0260[18]);
        if (_needBlend10260 && _doLineBlend10260 && _haveShallowLine10260) { // if begin
            _TMP202 = 7.50000000E-01;
        } else {
            _TMP202 = 0.00000000E+00;
        } // end if
        _t1160 = float(_TMP202);
        _dst0260[19] = _dst0260[19] + _t1160*(_TMP178 - _dst0260[19]);
        if (_needBlend10260 && _doLineBlend10260 && _haveShallowLine10260) { // if begin
            _TMP203 = 2.50000000E-01;
        } else {
            _TMP203 = 0.00000000E+00;
        } // end if
        _t1162 = float(_TMP203);
        _dst0260[20] = _dst0260[20] + _t1162*(_TMP178 - _dst0260[20]);
        if (_needBlend10260 && _doLineBlend10260 && _haveSteepLine10260) { // if begin
            _TMP204 = 2.50000000E-01;
        } else {
            _TMP204 = 0.00000000E+00;
        } // end if
        _t1164 = float(_TMP204);
        _dst0260[12] = _dst0260[12] + _t1164*(_TMP178 - _dst0260[12]);
    } // end if
    _TMP205 = float((_f0260.x >= 4.00000006E-01));
    _TMP206 = _dst0260[21] + _TMP205*(_dst0260[22] - _dst0260[21]);
    _TMP207 = float((_f0260.x >= 8.00000012E-01));
    _TMP208 = _dst0260[23] + _TMP207*(_dst0260[24] - _dst0260[23]);
    _TMP209 = float((_f0260.x >= 6.00000024E-01));
    _TMP210 = _TMP206 + _TMP209*(_TMP208 - _TMP206);
    _TMP211 = float((_f0260.x >= 2.00000003E-01));
    _TMP212 = _dst0260[20] + _TMP211*(_TMP210 - _dst0260[20]);
    _TMP213 = float((_f0260.x >= 4.00000006E-01));
    _TMP214 = _dst0260[6] + _TMP213*(_dst0260[7] - _dst0260[6]);
    _TMP215 = float((_f0260.x >= 8.00000012E-01));
    _TMP216 = _dst0260[8] + _TMP215*(_dst0260[9] - _dst0260[8]);
    _TMP217 = float((_f0260.x >= 6.00000024E-01));
    _TMP218 = _TMP214 + _TMP217*(_TMP216 - _TMP214);
    _TMP219 = float((_f0260.x >= 2.00000003E-01));
    _TMP220 = _dst0260[19] + _TMP219*(_TMP218 - _dst0260[19]);
    _TMP221 = float((_f0260.x >= 4.00000006E-01));
    _TMP222 = _dst0260[5] + _TMP221*(_TMP7.xyz - _dst0260[5]);
    _TMP223 = float((_f0260.x >= 8.00000012E-01));
    _TMP224 = _dst0260[1] + _TMP223*(_dst0260[10] - _dst0260[1]);
    _TMP225 = float((_f0260.x >= 6.00000024E-01));
    _TMP226 = _TMP222 + _TMP225*(_TMP224 - _TMP222);
    _TMP227 = float((_f0260.x >= 2.00000003E-01));
    _TMP228 = _dst0260[18] + _TMP227*(_TMP226 - _dst0260[18]);
    _TMP229 = float((_f0260.y >= 4.00000006E-01));
    _TMP230 = _TMP220 + _TMP229*(_TMP228 - _TMP220);
    _TMP231 = float((_f0260.x >= 4.00000006E-01));
    _TMP232 = _dst0260[4] + _TMP231*(_dst0260[3] - _dst0260[4]);
    _TMP233 = float((_f0260.x >= 8.00000012E-01));
    _TMP234 = _dst0260[2] + _TMP233*(_dst0260[11] - _dst0260[2]);
    _TMP235 = float((_f0260.x >= 6.00000024E-01));
    _TMP236 = _TMP232 + _TMP235*(_TMP234 - _TMP232);
    _TMP237 = float((_f0260.x >= 2.00000003E-01));
    _TMP238 = _dst0260[17] + _TMP237*(_TMP236 - _dst0260[17]);
    _TMP239 = float((_f0260.x >= 4.00000006E-01));
    _TMP240 = _dst0260[15] + _TMP239*(_dst0260[14] - _dst0260[15]);
    _TMP241 = float((_f0260.x >= 8.00000012E-01));
    _TMP242 = _dst0260[13] + _TMP241*(_dst0260[12] - _dst0260[13]);
    _TMP243 = float((_f0260.x >= 6.00000024E-01));
    _TMP244 = _TMP240 + _TMP243*(_TMP242 - _TMP240);
    _TMP245 = float((_f0260.x >= 2.00000003E-01));
    _TMP246 = _dst0260[16] + _TMP245*(_TMP244 - _dst0260[16]);
    _TMP247 = float((_f0260.y >= 8.00000012E-01));
    _TMP248 = _TMP238 + _TMP247*(_TMP246 - _TMP238);
    _TMP249 = float((_f0260.y >= 6.00000024E-01));
    _TMP250 = _TMP230 + _TMP249*(_TMP248 - _TMP230);
    _TMP251 = float((_f0260.y >= 2.00000003E-01));
    _res0260 = _TMP212 + _TMP251*(_TMP250 - _TMP212);
    _ret_0 = vec4(_res0260.x, _res0260.y, _res0260.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
