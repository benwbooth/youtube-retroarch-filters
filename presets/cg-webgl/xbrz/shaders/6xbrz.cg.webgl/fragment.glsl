// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbrz/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbrz/shaders/6xbrz.cg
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
float _TMP297;
vec3 _TMP296;
vec3 _TMP262;
float _TMP295;
vec3 _TMP294;
vec3 _TMP284;
float _TMP293;
vec3 _TMP292;
vec3 _TMP288;
float _TMP291;
vec3 _TMP290;
float _TMP289;
float _TMP287;
vec3 _TMP286;
float _TMP285;
float _TMP283;
vec3 _TMP282;
vec3 _TMP272;
float _TMP281;
vec3 _TMP280;
vec3 _TMP276;
float _TMP279;
vec3 _TMP278;
float _TMP277;
float _TMP275;
vec3 _TMP274;
float _TMP273;
float _TMP271;
vec3 _TMP270;
vec3 _TMP266;
float _TMP269;
vec3 _TMP268;
float _TMP267;
float _TMP265;
vec3 _TMP264;
float _TMP263;
float _TMP261;
vec3 _TMP260;
vec3 _TMP250;
float _TMP259;
vec3 _TMP258;
vec3 _TMP254;
float _TMP257;
vec3 _TMP256;
float _TMP255;
float _TMP253;
vec3 _TMP252;
float _TMP251;
float _TMP249;
vec3 _TMP248;
vec3 _TMP238;
float _TMP247;
vec3 _TMP246;
vec3 _TMP242;
float _TMP245;
vec3 _TMP244;
float _TMP243;
float _TMP241;
vec3 _TMP240;
float _TMP239;
float _TMP237;
vec3 _TMP236;
vec3 _TMP232;
float _TMP235;
vec3 _TMP234;
float _TMP233;
float _TMP231;
vec3 _TMP230;
float _TMP229;
float _TMP228;
float _TMP227;
float _TMP226;
float _TMP222;
float _TMP223;
float _TMP224;
float _TMP225;
float _TMP220;
float _TMP221;
float _TMP218;
float _TMP219;
float _TMP216;
float _TMP217;
float _TMP212;
float _TMP213;
float _TMP214;
float _TMP215;
float _TMP211;
float _TMP210;
float _TMP209;
float _TMP208;
float _TMP205;
float _TMP206;
float _TMP207;
float _TMP203;
float _TMP204;
float _TMP200;
float _TMP201;
float _TMP202;
float _TMP199;
vec3 _TMP196;
float _TMP299;
bool _TMP195;
bool _TMP194;
bool _TMP193;
bool _TMP192;
bool _TMP191;
bool _TMP190;
bool _TMP189;
float _TMP188;
float _TMP187;
float _TMP186;
float _TMP182;
float _TMP183;
float _TMP184;
float _TMP185;
float _TMP180;
float _TMP181;
float _TMP178;
float _TMP179;
float _TMP176;
float _TMP177;
float _TMP172;
float _TMP173;
float _TMP174;
float _TMP175;
float _TMP171;
float _TMP170;
float _TMP169;
float _TMP168;
float _TMP165;
float _TMP166;
float _TMP167;
float _TMP163;
float _TMP164;
float _TMP160;
float _TMP161;
float _TMP162;
float _TMP159;
vec3 _TMP156;
bool _TMP155;
bool _TMP154;
bool _TMP153;
bool _TMP152;
bool _TMP151;
bool _TMP150;
bool _TMP149;
float _TMP148;
float _TMP147;
float _TMP146;
float _TMP142;
float _TMP143;
float _TMP144;
float _TMP145;
float _TMP140;
float _TMP141;
float _TMP138;
float _TMP139;
float _TMP136;
float _TMP137;
float _TMP132;
float _TMP133;
float _TMP134;
float _TMP135;
float _TMP131;
float _TMP130;
float _TMP129;
float _TMP128;
float _TMP125;
float _TMP126;
float _TMP127;
float _TMP123;
float _TMP124;
float _TMP120;
float _TMP121;
float _TMP122;
float _TMP119;
vec3 _TMP116;
bool _TMP115;
bool _TMP114;
bool _TMP113;
bool _TMP112;
bool _TMP111;
bool _TMP110;
bool _TMP109;
float _TMP108;
float _TMP107;
float _TMP106;
float _TMP102;
float _TMP103;
float _TMP104;
float _TMP105;
float _TMP100;
float _TMP101;
float _TMP98;
float _TMP99;
float _TMP96;
float _TMP97;
float _TMP92;
float _TMP93;
float _TMP94;
float _TMP95;
float _TMP91;
float _TMP90;
float _TMP89;
float _TMP88;
float _TMP85;
float _TMP86;
float _TMP87;
float _TMP83;
float _TMP84;
float _TMP80;
float _TMP81;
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
vec2 _f0306;
ivec4 _blendResult0306;
float _dist_03_0110306;
float _dist_00_0210306;
bool _dominantGradient10306;
float _dist_04_0010306;
float _dist_05_0310306;
bool _dominantGradient20306;
float _dist_00_0810306;
float _dist_07_0110306;
bool _dominantGradient30306;
float _dist_05_0710306;
float _dist_06_0010306;
bool _dominantGradient40306;
vec3 _dst0306[36];
bool _haveShallowLine10306;
bool _haveSteepLine10306;
bool _needBlend10306;
bool _doLineBlend10306;
vec3 _res0306;
vec2 _x0308;
float _TMP351;
float _TMP355;
float _TMP359;
float _TMP363;
float _TMP367;
float _TMP371;
float _TMP375;
float _TMP379;
float _TMP383;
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
float _TMP635;
vec3 _diff0636;
float _Y0636;
float _Cb0636;
float _Cr0636;
float _a0640;
float _TMP643;
vec3 _diff0644;
float _Y0644;
float _Cb0644;
float _Cr0644;
float _a0648;
float _TMP651;
vec3 _diff0652;
float _Y0652;
float _Cb0652;
float _Cr0652;
float _a0656;
float _TMP659;
vec3 _diff0660;
float _Y0660;
float _Cb0660;
float _Cr0660;
float _a0664;
float _TMP667;
vec3 _diff0668;
float _Y0668;
float _Cb0668;
float _Cr0668;
float _a0672;
float _TMP675;
vec3 _diff0676;
float _Y0676;
float _Cb0676;
float _Cr0676;
float _a0680;
float _TMP683;
vec3 _diff0684;
float _Y0684;
float _Cb0684;
float _Cr0684;
float _a0688;
float _TMP691;
vec3 _diff0692;
float _Y0692;
float _Cb0692;
float _Cr0692;
float _a0696;
float _TMP699;
vec3 _diff0700;
float _Y0700;
float _Cb0700;
float _Cr0700;
float _a0704;
float _TMP707;
vec3 _diff0708;
float _Y0708;
float _Cb0708;
float _Cr0708;
float _a0712;
float _TMP715;
vec3 _diff0716;
float _Y0716;
float _Cb0716;
float _Cr0716;
float _a0720;
float _TMP725;
vec3 _diff0726;
float _Y0726;
float _Cb0726;
float _Cr0726;
float _a0730;
float _TMP735;
vec3 _diff0736;
float _Y0736;
float _Cb0736;
float _Cr0736;
float _a0740;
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
float _TMP793;
vec3 _diff0794;
float _Y0794;
float _Cb0794;
float _Cr0794;
float _a0798;
float _TMP801;
vec3 _diff0802;
float _Y0802;
float _Cb0802;
float _Cr0802;
float _a0806;
float _t0810;
float _t0812;
float _t0814;
float _t0816;
float _t0818;
float _t0820;
float _t0822;
float _t0824;
float _t0826;
float _t0828;
float _t0830;
float _t0832;
float _t0834;
float _t0836;
float _t0838;
float _t0840;
float _TMP841;
vec3 _diff0842;
float _Y0842;
float _Cb0842;
float _Cr0842;
float _a0846;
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
float _TMP889;
vec3 _diff0890;
float _Y0890;
float _Cb0890;
float _Cr0890;
float _a0894;
float _TMP899;
vec3 _diff0900;
float _Y0900;
float _Cb0900;
float _Cr0900;
float _a0904;
float _TMP909;
vec3 _diff0910;
float _Y0910;
float _Cb0910;
float _Cr0910;
float _a0914;
float _TMP919;
vec3 _diff0920;
float _Y0920;
float _Cb0920;
float _Cr0920;
float _a0924;
float _TMP927;
vec3 _diff0928;
float _Y0928;
float _Cb0928;
float _Cr0928;
float _a0932;
float _TMP935;
vec3 _diff0936;
float _Y0936;
float _Cb0936;
float _Cr0936;
float _a0940;
float _t0944;
float _t0946;
float _t0948;
float _t0950;
float _t0952;
float _t0954;
float _t0956;
float _t0958;
float _t0960;
float _t0962;
float _t0964;
float _t0966;
float _t0968;
float _t0970;
float _t0972;
float _t0974;
float _TMP975;
vec3 _diff0976;
float _Y0976;
float _Cb0976;
float _Cr0976;
float _a0980;
float _TMP983;
vec3 _diff0984;
float _Y0984;
float _Cb0984;
float _Cr0984;
float _a0988;
float _TMP993;
vec3 _diff0994;
float _Y0994;
float _Cb0994;
float _Cr0994;
float _a0998;
float _TMP1003;
vec3 _diff1004;
float _Y1004;
float _Cb1004;
float _Cr1004;
float _a1008;
float _TMP1013;
vec3 _diff1014;
float _Y1014;
float _Cb1014;
float _Cr1014;
float _a1018;
float _TMP1023;
vec3 _diff1024;
float _Y1024;
float _Cb1024;
float _Cr1024;
float _a1028;
float _TMP1033;
vec3 _diff1034;
float _Y1034;
float _Cb1034;
float _Cr1034;
float _a1038;
float _TMP1043;
vec3 _diff1044;
float _Y1044;
float _Cb1044;
float _Cr1044;
float _a1048;
float _TMP1053;
vec3 _diff1054;
float _Y1054;
float _Cb1054;
float _Cr1054;
float _a1058;
float _TMP1061;
vec3 _diff1062;
float _Y1062;
float _Cb1062;
float _Cr1062;
float _a1066;
float _TMP1069;
vec3 _diff1070;
float _Y1070;
float _Cb1070;
float _Cr1070;
float _a1074;
float _t1078;
float _t1080;
float _t1082;
float _t1084;
float _t1086;
float _t1088;
float _t1090;
float _t1092;
float _t1094;
float _t1096;
float _t1098;
float _t1100;
float _t1102;
float _t1104;
float _t1106;
float _t1108;
float _TMP1109;
vec3 _diff1110;
float _Y1110;
float _Cb1110;
float _Cr1110;
float _a1114;
float _TMP1117;
vec3 _diff1118;
float _Y1118;
float _Cb1118;
float _Cr1118;
float _a1122;
float _TMP1127;
vec3 _diff1128;
float _Y1128;
float _Cb1128;
float _Cr1128;
float _a1132;
float _TMP1137;
vec3 _diff1138;
float _Y1138;
float _Cb1138;
float _Cr1138;
float _a1142;
float _TMP1147;
vec3 _diff1148;
float _Y1148;
float _Cb1148;
float _Cr1148;
float _a1152;
float _TMP1157;
vec3 _diff1158;
float _Y1158;
float _Cb1158;
float _Cr1158;
float _a1162;
float _TMP1167;
vec3 _diff1168;
float _Y1168;
float _Cb1168;
float _Cr1168;
float _a1172;
float _TMP1177;
vec3 _diff1178;
float _Y1178;
float _Cb1178;
float _Cr1178;
float _a1182;
float _TMP1187;
vec3 _diff1188;
float _Y1188;
float _Cb1188;
float _Cr1188;
float _a1192;
float _TMP1195;
vec3 _diff1196;
float _Y1196;
float _Cb1196;
float _Cr1196;
float _a1200;
float _TMP1203;
vec3 _diff1204;
float _Y1204;
float _Cb1204;
float _Cr1204;
float _a1208;
float _t1212;
float _t1214;
float _t1216;
float _t1218;
float _t1220;
float _t1222;
float _t1224;
float _t1226;
float _t1228;
float _t1230;
float _t1232;
float _t1234;
float _t1236;
float _t1238;
float _t1240;
float _t1242;
bool _TMP1243;
bvec4 _a1246;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0308 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _f0306 = fract(_x0308);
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
    _TMP351 = dot(_TMP7.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP355 = dot(_TMP8.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP359 = dot(_TMP11.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP363 = dot(_TMP10.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP367 = dot(_TMP9.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP371 = dot(_TMP6.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP375 = dot(_TMP3.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP379 = dot(_TMP4.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP383 = dot(_TMP5.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _blendResult0306 = ivec4(0, 0, 0, 0);
    if (!(_TMP351 == _TMP355 && _TMP363 == _TMP359 || _TMP351 == _TMP363 && _TMP355 == _TMP359)) { // if begin
        _diff0388 = _TMP9.xyz - _TMP7.xyz;
        _Y0388 = dot(_diff0388, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0388 = 5.31519055E-01*(_diff0388.z - _Y0388);
        _Cr0388 = 6.78149998E-01*(_diff0388.x - _Y0388);
        _a0392 = _Y0388*_Y0388 + _Cb0388*_Cb0388 + _Cr0388*_Cr0388;
        _TMP299 = inversesqrt(_a0392);
        _TMP387 = 1.00000000E+00/_TMP299;
        _diff0396 = _TMP7.xyz - _TMP5.xyz;
        _Y0396 = dot(_diff0396, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0396 = 5.31519055E-01*(_diff0396.z - _Y0396);
        _Cr0396 = 6.78149998E-01*(_diff0396.x - _Y0396);
        _a0400 = _Y0396*_Y0396 + _Cb0396*_Cb0396 + _Cr0396*_Cr0396;
        _TMP299 = inversesqrt(_a0400);
        _TMP395 = 1.00000000E+00/_TMP299;
        _diff0404 = _TMP13.xyz - _TMP11.xyz;
        _Y0404 = dot(_diff0404, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0404 = 5.31519055E-01*(_diff0404.z - _Y0404);
        _Cr0404 = 6.78149998E-01*(_diff0404.x - _Y0404);
        _a0408 = _Y0404*_Y0404 + _Cb0404*_Cb0404 + _Cr0404*_Cr0404;
        _TMP299 = inversesqrt(_a0408);
        _TMP403 = 1.00000000E+00/_TMP299;
        _diff0412 = _TMP11.xyz - _TMP19.xyz;
        _Y0412 = dot(_diff0412, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0412 = 5.31519055E-01*(_diff0412.z - _Y0412);
        _Cr0412 = 6.78149998E-01*(_diff0412.x - _Y0412);
        _a0416 = _Y0412*_Y0412 + _Cb0412*_Cb0412 + _Cr0412*_Cr0412;
        _TMP299 = inversesqrt(_a0416);
        _TMP411 = 1.00000000E+00/_TMP299;
        _diff0420 = _TMP10.xyz - _TMP8.xyz;
        _Y0420 = dot(_diff0420, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0420 = 5.31519055E-01*(_diff0420.z - _Y0420);
        _Cr0420 = 6.78149998E-01*(_diff0420.x - _Y0420);
        _a0424 = _Y0420*_Y0420 + _Cb0420*_Cb0420 + _Cr0420*_Cr0420;
        _TMP299 = inversesqrt(_a0424);
        _TMP419 = 1.00000000E+00/_TMP299;
        _dist_03_0110306 = _TMP387 + _TMP395 + _TMP403 + _TMP411 + 4.00000000E+00*_TMP419;
        _diff0428 = _TMP6.xyz - _TMP10.xyz;
        _Y0428 = dot(_diff0428, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0428 = 5.31519055E-01*(_diff0428.z - _Y0428);
        _Cr0428 = 6.78149998E-01*(_diff0428.x - _Y0428);
        _a0432 = _Y0428*_Y0428 + _Cb0428*_Cb0428 + _Cr0428*_Cr0428;
        _TMP299 = inversesqrt(_a0432);
        _TMP427 = 1.00000000E+00/_TMP299;
        _diff0436 = _TMP10.xyz - _TMP14.xyz;
        _Y0436 = dot(_diff0436, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0436 = 5.31519055E-01*(_diff0436.z - _Y0436);
        _Cr0436 = 6.78149998E-01*(_diff0436.x - _Y0436);
        _a0440 = _Y0436*_Y0436 + _Cb0436*_Cb0436 + _Cr0436*_Cr0436;
        _TMP299 = inversesqrt(_a0440);
        _TMP435 = 1.00000000E+00/_TMP299;
        _diff0444 = _TMP4.xyz - _TMP8.xyz;
        _Y0444 = dot(_diff0444, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0444 = 5.31519055E-01*(_diff0444.z - _Y0444);
        _Cr0444 = 6.78149998E-01*(_diff0444.x - _Y0444);
        _a0448 = _Y0444*_Y0444 + _Cb0444*_Cb0444 + _Cr0444*_Cr0444;
        _TMP299 = inversesqrt(_a0448);
        _TMP443 = 1.00000000E+00/_TMP299;
        _diff0452 = _TMP8.xyz - _TMP20.xyz;
        _Y0452 = dot(_diff0452, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0452 = 5.31519055E-01*(_diff0452.z - _Y0452);
        _Cr0452 = 6.78149998E-01*(_diff0452.x - _Y0452);
        _a0456 = _Y0452*_Y0452 + _Cb0452*_Cb0452 + _Cr0452*_Cr0452;
        _TMP299 = inversesqrt(_a0456);
        _TMP451 = 1.00000000E+00/_TMP299;
        _diff0460 = _TMP7.xyz - _TMP11.xyz;
        _Y0460 = dot(_diff0460, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0460 = 5.31519055E-01*(_diff0460.z - _Y0460);
        _Cr0460 = 6.78149998E-01*(_diff0460.x - _Y0460);
        _a0464 = _Y0460*_Y0460 + _Cb0460*_Cb0460 + _Cr0460*_Cr0460;
        _TMP299 = inversesqrt(_a0464);
        _TMP459 = 1.00000000E+00/_TMP299;
        _dist_00_0210306 = _TMP427 + _TMP435 + _TMP443 + _TMP451 + 4.00000000E+00*_TMP459;
        _dominantGradient10306 = 3.59999990E+00*_dist_03_0110306 < _dist_00_0210306;
        if (_dist_03_0110306 < _dist_00_0210306 && _TMP351 != _TMP355 && _TMP351 != _TMP363) { // if begin
            if (_dominantGradient10306) { // if begin
                _TMP32 = 2;
            } else {
                _TMP32 = 1;
            } // end if
            _TMP31 = _TMP32;
        } else {
            _TMP31 = 0;
        } // end if
        _blendResult0306.z = _TMP31;
    } // end if
    if (!(_TMP371 == _TMP351 && _TMP367 == _TMP363 || _TMP371 == _TMP367 && _TMP351 == _TMP363)) { // if begin
        _diff0468 = _TMP17.xyz - _TMP6.xyz;
        _Y0468 = dot(_diff0468, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0468 = 5.31519055E-01*(_diff0468.z - _Y0468);
        _Cr0468 = 6.78149998E-01*(_diff0468.x - _Y0468);
        _a0472 = _Y0468*_Y0468 + _Cb0468*_Cb0468 + _Cr0468*_Cr0468;
        _TMP299 = inversesqrt(_a0472);
        _TMP467 = 1.00000000E+00/_TMP299;
        _diff0476 = _TMP6.xyz - _TMP4.xyz;
        _Y0476 = dot(_diff0476, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0476 = 5.31519055E-01*(_diff0476.z - _Y0476);
        _Cr0476 = 6.78149998E-01*(_diff0476.x - _Y0476);
        _a0480 = _Y0476*_Y0476 + _Cb0476*_Cb0476 + _Cr0476*_Cr0476;
        _TMP299 = inversesqrt(_a0480);
        _TMP475 = 1.00000000E+00/_TMP299;
        _diff0484 = _TMP12.xyz - _TMP10.xyz;
        _Y0484 = dot(_diff0484, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0484 = 5.31519055E-01*(_diff0484.z - _Y0484);
        _Cr0484 = 6.78149998E-01*(_diff0484.x - _Y0484);
        _a0488 = _Y0484*_Y0484 + _Cb0484*_Cb0484 + _Cr0484*_Cr0484;
        _TMP299 = inversesqrt(_a0488);
        _TMP483 = 1.00000000E+00/_TMP299;
        _diff0492 = _TMP10.xyz - _TMP8.xyz;
        _Y0492 = dot(_diff0492, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0492 = 5.31519055E-01*(_diff0492.z - _Y0492);
        _Cr0492 = 6.78149998E-01*(_diff0492.x - _Y0492);
        _a0496 = _Y0492*_Y0492 + _Cb0492*_Cb0492 + _Cr0492*_Cr0492;
        _TMP299 = inversesqrt(_a0496);
        _TMP491 = 1.00000000E+00/_TMP299;
        _diff0500 = _TMP9.xyz - _TMP7.xyz;
        _Y0500 = dot(_diff0500, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0500 = 5.31519055E-01*(_diff0500.z - _Y0500);
        _Cr0500 = 6.78149998E-01*(_diff0500.x - _Y0500);
        _a0504 = _Y0500*_Y0500 + _Cb0500*_Cb0500 + _Cr0500*_Cr0500;
        _TMP299 = inversesqrt(_a0504);
        _TMP499 = 1.00000000E+00/_TMP299;
        _dist_04_0010306 = _TMP467 + _TMP475 + _TMP483 + _TMP491 + 4.00000000E+00*_TMP499;
        _diff0508 = _TMP16.xyz - _TMP9.xyz;
        _Y0508 = dot(_diff0508, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0508 = 5.31519055E-01*(_diff0508.z - _Y0508);
        _Cr0508 = 6.78149998E-01*(_diff0508.x - _Y0508);
        _a0512 = _Y0508*_Y0508 + _Cb0508*_Cb0508 + _Cr0508*_Cr0508;
        _TMP299 = inversesqrt(_a0512);
        _TMP507 = 1.00000000E+00/_TMP299;
        _diff0516 = _TMP9.xyz - _TMP13.xyz;
        _Y0516 = dot(_diff0516, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0516 = 5.31519055E-01*(_diff0516.z - _Y0516);
        _Cr0516 = 6.78149998E-01*(_diff0516.x - _Y0516);
        _a0520 = _Y0516*_Y0516 + _Cb0516*_Cb0516 + _Cr0516*_Cr0516;
        _TMP299 = inversesqrt(_a0520);
        _TMP515 = 1.00000000E+00/_TMP299;
        _diff0524 = _TMP3.xyz - _TMP7.xyz;
        _Y0524 = dot(_diff0524, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0524 = 5.31519055E-01*(_diff0524.z - _Y0524);
        _Cr0524 = 6.78149998E-01*(_diff0524.x - _Y0524);
        _a0528 = _Y0524*_Y0524 + _Cb0524*_Cb0524 + _Cr0524*_Cr0524;
        _TMP299 = inversesqrt(_a0528);
        _TMP523 = 1.00000000E+00/_TMP299;
        _diff0532 = _TMP7.xyz - _TMP11.xyz;
        _Y0532 = dot(_diff0532, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0532 = 5.31519055E-01*(_diff0532.z - _Y0532);
        _Cr0532 = 6.78149998E-01*(_diff0532.x - _Y0532);
        _a0536 = _Y0532*_Y0532 + _Cb0532*_Cb0532 + _Cr0532*_Cr0532;
        _TMP299 = inversesqrt(_a0536);
        _TMP531 = 1.00000000E+00/_TMP299;
        _diff0540 = _TMP6.xyz - _TMP10.xyz;
        _Y0540 = dot(_diff0540, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0540 = 5.31519055E-01*(_diff0540.z - _Y0540);
        _Cr0540 = 6.78149998E-01*(_diff0540.x - _Y0540);
        _a0544 = _Y0540*_Y0540 + _Cb0540*_Cb0540 + _Cr0540*_Cr0540;
        _TMP299 = inversesqrt(_a0544);
        _TMP539 = 1.00000000E+00/_TMP299;
        _dist_05_0310306 = _TMP507 + _TMP515 + _TMP523 + _TMP531 + 4.00000000E+00*_TMP539;
        _dominantGradient20306 = 3.59999990E+00*_dist_05_0310306 < _dist_04_0010306;
        if (_dist_04_0010306 > _dist_05_0310306 && _TMP351 != _TMP371 && _TMP351 != _TMP363) { // if begin
            if (_dominantGradient20306) { // if begin
                _TMP44 = 2;
            } else {
                _TMP44 = 1;
            } // end if
            _TMP43 = _TMP44;
        } else {
            _TMP43 = 0;
        } // end if
        _blendResult0306.w = _TMP43;
    } // end if
    if (!(_TMP379 == _TMP383 && _TMP351 == _TMP355 || _TMP379 == _TMP351 && _TMP383 == _TMP355)) { // if begin
        _diff0548 = _TMP6.xyz - _TMP4.xyz;
        _Y0548 = dot(_diff0548, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0548 = 5.31519055E-01*(_diff0548.z - _Y0548);
        _Cr0548 = 6.78149998E-01*(_diff0548.x - _Y0548);
        _a0552 = _Y0548*_Y0548 + _Cb0548*_Cb0548 + _Cr0548*_Cr0548;
        _TMP299 = inversesqrt(_a0552);
        _TMP547 = 1.00000000E+00/_TMP299;
        _diff0556 = _TMP4.xyz - _TMP2.xyz;
        _Y0556 = dot(_diff0556, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0556 = 5.31519055E-01*(_diff0556.z - _Y0556);
        _Cr0556 = 6.78149998E-01*(_diff0556.x - _Y0556);
        _a0560 = _Y0556*_Y0556 + _Cb0556*_Cb0556 + _Cr0556*_Cr0556;
        _TMP299 = inversesqrt(_a0560);
        _TMP555 = 1.00000000E+00/_TMP299;
        _diff0564 = _TMP10.xyz - _TMP8.xyz;
        _Y0564 = dot(_diff0564, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0564 = 5.31519055E-01*(_diff0564.z - _Y0564);
        _Cr0564 = 6.78149998E-01*(_diff0564.x - _Y0564);
        _a0568 = _Y0564*_Y0564 + _Cb0564*_Cb0564 + _Cr0564*_Cr0564;
        _TMP299 = inversesqrt(_a0568);
        _TMP563 = 1.00000000E+00/_TMP299;
        _diff0572 = _TMP8.xyz - _TMP18.xyz;
        _Y0572 = dot(_diff0572, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0572 = 5.31519055E-01*(_diff0572.z - _Y0572);
        _Cr0572 = 6.78149998E-01*(_diff0572.x - _Y0572);
        _a0576 = _Y0572*_Y0572 + _Cb0572*_Cb0572 + _Cr0572*_Cr0572;
        _TMP299 = inversesqrt(_a0576);
        _TMP571 = 1.00000000E+00/_TMP299;
        _diff0580 = _TMP7.xyz - _TMP5.xyz;
        _Y0580 = dot(_diff0580, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0580 = 5.31519055E-01*(_diff0580.z - _Y0580);
        _Cr0580 = 6.78149998E-01*(_diff0580.x - _Y0580);
        _a0584 = _Y0580*_Y0580 + _Cb0580*_Cb0580 + _Cr0580*_Cr0580;
        _TMP299 = inversesqrt(_a0584);
        _TMP579 = 1.00000000E+00/_TMP299;
        _dist_00_0810306 = _TMP547 + _TMP555 + _TMP563 + _TMP571 + 4.00000000E+00*_TMP579;
        _diff0588 = _TMP3.xyz - _TMP7.xyz;
        _Y0588 = dot(_diff0588, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0588 = 5.31519055E-01*(_diff0588.z - _Y0588);
        _Cr0588 = 6.78149998E-01*(_diff0588.x - _Y0588);
        _a0592 = _Y0588*_Y0588 + _Cb0588*_Cb0588 + _Cr0588*_Cr0588;
        _TMP299 = inversesqrt(_a0592);
        _TMP587 = 1.00000000E+00/_TMP299;
        _diff0596 = _TMP7.xyz - _TMP11.xyz;
        _Y0596 = dot(_diff0596, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0596 = 5.31519055E-01*(_diff0596.z - _Y0596);
        _Cr0596 = 6.78149998E-01*(_diff0596.x - _Y0596);
        _a0600 = _Y0596*_Y0596 + _Cb0596*_Cb0596 + _Cr0596*_Cr0596;
        _TMP299 = inversesqrt(_a0600);
        _TMP595 = 1.00000000E+00/_TMP299;
        _diff0604 = _TMP1.xyz - _TMP5.xyz;
        _Y0604 = dot(_diff0604, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0604 = 5.31519055E-01*(_diff0604.z - _Y0604);
        _Cr0604 = 6.78149998E-01*(_diff0604.x - _Y0604);
        _a0608 = _Y0604*_Y0604 + _Cb0604*_Cb0604 + _Cr0604*_Cr0604;
        _TMP299 = inversesqrt(_a0608);
        _TMP603 = 1.00000000E+00/_TMP299;
        _diff0612 = _TMP5.xyz - _TMP19.xyz;
        _Y0612 = dot(_diff0612, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0612 = 5.31519055E-01*(_diff0612.z - _Y0612);
        _Cr0612 = 6.78149998E-01*(_diff0612.x - _Y0612);
        _a0616 = _Y0612*_Y0612 + _Cb0612*_Cb0612 + _Cr0612*_Cr0612;
        _TMP299 = inversesqrt(_a0616);
        _TMP611 = 1.00000000E+00/_TMP299;
        _diff0620 = _TMP4.xyz - _TMP8.xyz;
        _Y0620 = dot(_diff0620, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0620 = 5.31519055E-01*(_diff0620.z - _Y0620);
        _Cr0620 = 6.78149998E-01*(_diff0620.x - _Y0620);
        _a0624 = _Y0620*_Y0620 + _Cb0620*_Cb0620 + _Cr0620*_Cr0620;
        _TMP299 = inversesqrt(_a0624);
        _TMP619 = 1.00000000E+00/_TMP299;
        _dist_07_0110306 = _TMP587 + _TMP595 + _TMP603 + _TMP611 + 4.00000000E+00*_TMP619;
        _dominantGradient30306 = 3.59999990E+00*_dist_07_0110306 < _dist_00_0810306;
        if (_dist_00_0810306 > _dist_07_0110306 && _TMP351 != _TMP379 && _TMP351 != _TMP355) { // if begin
            if (_dominantGradient30306) { // if begin
                _TMP56 = 2;
            } else {
                _TMP56 = 1;
            } // end if
            _TMP55 = _TMP56;
        } else {
            _TMP55 = 0;
        } // end if
        _blendResult0306.y = _TMP55;
    } // end if
    if (!(_TMP375 == _TMP379 && _TMP371 == _TMP351 || _TMP375 == _TMP371 && _TMP379 == _TMP351)) { // if begin
        _diff0628 = _TMP16.xyz - _TMP3.xyz;
        _Y0628 = dot(_diff0628, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0628 = 5.31519055E-01*(_diff0628.z - _Y0628);
        _Cr0628 = 6.78149998E-01*(_diff0628.x - _Y0628);
        _a0632 = _Y0628*_Y0628 + _Cb0628*_Cb0628 + _Cr0628*_Cr0628;
        _TMP299 = inversesqrt(_a0632);
        _TMP627 = 1.00000000E+00/_TMP299;
        _diff0636 = _TMP3.xyz - _TMP1.xyz;
        _Y0636 = dot(_diff0636, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0636 = 5.31519055E-01*(_diff0636.z - _Y0636);
        _Cr0636 = 6.78149998E-01*(_diff0636.x - _Y0636);
        _a0640 = _Y0636*_Y0636 + _Cb0636*_Cb0636 + _Cr0636*_Cr0636;
        _TMP299 = inversesqrt(_a0640);
        _TMP635 = 1.00000000E+00/_TMP299;
        _diff0644 = _TMP9.xyz - _TMP7.xyz;
        _Y0644 = dot(_diff0644, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0644 = 5.31519055E-01*(_diff0644.z - _Y0644);
        _Cr0644 = 6.78149998E-01*(_diff0644.x - _Y0644);
        _a0648 = _Y0644*_Y0644 + _Cb0644*_Cb0644 + _Cr0644*_Cr0644;
        _TMP299 = inversesqrt(_a0648);
        _TMP643 = 1.00000000E+00/_TMP299;
        _diff0652 = _TMP7.xyz - _TMP5.xyz;
        _Y0652 = dot(_diff0652, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0652 = 5.31519055E-01*(_diff0652.z - _Y0652);
        _Cr0652 = 6.78149998E-01*(_diff0652.x - _Y0652);
        _a0656 = _Y0652*_Y0652 + _Cb0652*_Cb0652 + _Cr0652*_Cr0652;
        _TMP299 = inversesqrt(_a0656);
        _TMP651 = 1.00000000E+00/_TMP299;
        _diff0660 = _TMP6.xyz - _TMP4.xyz;
        _Y0660 = dot(_diff0660, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0660 = 5.31519055E-01*(_diff0660.z - _Y0660);
        _Cr0660 = 6.78149998E-01*(_diff0660.x - _Y0660);
        _a0664 = _Y0660*_Y0660 + _Cb0660*_Cb0660 + _Cr0660*_Cr0660;
        _TMP299 = inversesqrt(_a0664);
        _TMP659 = 1.00000000E+00/_TMP299;
        _dist_05_0710306 = _TMP627 + _TMP635 + _TMP643 + _TMP651 + 4.00000000E+00*_TMP659;
        _diff0668 = _TMP15.xyz - _TMP6.xyz;
        _Y0668 = dot(_diff0668, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0668 = 5.31519055E-01*(_diff0668.z - _Y0668);
        _Cr0668 = 6.78149998E-01*(_diff0668.x - _Y0668);
        _a0672 = _Y0668*_Y0668 + _Cb0668*_Cb0668 + _Cr0668*_Cr0668;
        _TMP299 = inversesqrt(_a0672);
        _TMP667 = 1.00000000E+00/_TMP299;
        _diff0676 = _TMP6.xyz - _TMP10.xyz;
        _Y0676 = dot(_diff0676, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0676 = 5.31519055E-01*(_diff0676.z - _Y0676);
        _Cr0676 = 6.78149998E-01*(_diff0676.x - _Y0676);
        _a0680 = _Y0676*_Y0676 + _Cb0676*_Cb0676 + _Cr0676*_Cr0676;
        _TMP299 = inversesqrt(_a0680);
        _TMP675 = 1.00000000E+00/_TMP299;
        _diff0684 = _TMP0.xyz - _TMP4.xyz;
        _Y0684 = dot(_diff0684, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0684 = 5.31519055E-01*(_diff0684.z - _Y0684);
        _Cr0684 = 6.78149998E-01*(_diff0684.x - _Y0684);
        _a0688 = _Y0684*_Y0684 + _Cb0684*_Cb0684 + _Cr0684*_Cr0684;
        _TMP299 = inversesqrt(_a0688);
        _TMP683 = 1.00000000E+00/_TMP299;
        _diff0692 = _TMP4.xyz - _TMP8.xyz;
        _Y0692 = dot(_diff0692, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0692 = 5.31519055E-01*(_diff0692.z - _Y0692);
        _Cr0692 = 6.78149998E-01*(_diff0692.x - _Y0692);
        _a0696 = _Y0692*_Y0692 + _Cb0692*_Cb0692 + _Cr0692*_Cr0692;
        _TMP299 = inversesqrt(_a0696);
        _TMP691 = 1.00000000E+00/_TMP299;
        _diff0700 = _TMP3.xyz - _TMP7.xyz;
        _Y0700 = dot(_diff0700, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0700 = 5.31519055E-01*(_diff0700.z - _Y0700);
        _Cr0700 = 6.78149998E-01*(_diff0700.x - _Y0700);
        _a0704 = _Y0700*_Y0700 + _Cb0700*_Cb0700 + _Cr0700*_Cr0700;
        _TMP299 = inversesqrt(_a0704);
        _TMP699 = 1.00000000E+00/_TMP299;
        _dist_06_0010306 = _TMP667 + _TMP675 + _TMP683 + _TMP691 + 4.00000000E+00*_TMP699;
        _dominantGradient40306 = 3.59999990E+00*_dist_05_0710306 < _dist_06_0010306;
        if (_dist_05_0710306 < _dist_06_0010306 && _TMP351 != _TMP371 && _TMP351 != _TMP379) { // if begin
            if (_dominantGradient40306) { // if begin
                _TMP68 = 2;
            } else {
                _TMP68 = 1;
            } // end if
            _TMP67 = _TMP68;
        } else {
            _TMP67 = 0;
        } // end if
        _blendResult0306.x = _TMP67;
    } // end if
    _dst0306[4] = _TMP7.xyz;
    _dst0306[5] = _TMP7.xyz;
    _dst0306[6] = _TMP7.xyz;
    _dst0306[7] = _TMP7.xyz;
    _dst0306[8] = _TMP7.xyz;
    _dst0306[9] = _TMP7.xyz;
    _dst0306[10] = _TMP7.xyz;
    _dst0306[11] = _TMP7.xyz;
    _dst0306[12] = _TMP7.xyz;
    _dst0306[13] = _TMP7.xyz;
    _dst0306[14] = _TMP7.xyz;
    _dst0306[15] = _TMP7.xyz;
    _dst0306[16] = _TMP7.xyz;
    _dst0306[17] = _TMP7.xyz;
    _dst0306[18] = _TMP7.xyz;
    _dst0306[19] = _TMP7.xyz;
    _dst0306[20] = _TMP7.xyz;
    _dst0306[21] = _TMP7.xyz;
    _dst0306[22] = _TMP7.xyz;
    _dst0306[23] = _TMP7.xyz;
    _dst0306[24] = _TMP7.xyz;
    _dst0306[25] = _TMP7.xyz;
    _dst0306[26] = _TMP7.xyz;
    _dst0306[27] = _TMP7.xyz;
    _dst0306[28] = _TMP7.xyz;
    _dst0306[29] = _TMP7.xyz;
    _dst0306[30] = _TMP7.xyz;
    _dst0306[31] = _TMP7.xyz;
    _dst0306[32] = _TMP7.xyz;
    _dst0306[33] = _TMP7.xyz;
    _dst0306[34] = _TMP7.xyz;
    _dst0306[35] = _TMP7.xyz;
    _a1246 = bvec4(!(_blendResult0306.x == 0), !(_blendResult0306.y == 0), !(_blendResult0306.z == 0), !(_blendResult0306.w == 0));
    _TMP1243 = _a1246.x || _a1246.y || _a1246.z || _a1246.w;
    if (_TMP1243) { // if begin
        _diff0708 = _TMP8.xyz - _TMP9.xyz;
        _Y0708 = dot(_diff0708, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0708 = 5.31519055E-01*(_diff0708.z - _Y0708);
        _Cr0708 = 6.78149998E-01*(_diff0708.x - _Y0708);
        _a0712 = _Y0708*_Y0708 + _Cb0708*_Cb0708 + _Cr0708*_Cr0708;
        _TMP299 = inversesqrt(_a0712);
        _TMP707 = 1.00000000E+00/_TMP299;
        _diff0716 = _TMP10.xyz - _TMP5.xyz;
        _Y0716 = dot(_diff0716, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0716 = 5.31519055E-01*(_diff0716.z - _Y0716);
        _Cr0716 = 6.78149998E-01*(_diff0716.x - _Y0716);
        _a0720 = _Y0716*_Y0716 + _Cb0716*_Cb0716 + _Cr0716*_Cr0716;
        _TMP299 = inversesqrt(_a0720);
        _TMP715 = 1.00000000E+00/_TMP299;
        _haveShallowLine10306 = 2.20000005E+00*_TMP707 <= _TMP715 && _TMP351 != _TMP367 && _TMP371 != _TMP367;
        _haveSteepLine10306 = 2.20000005E+00*_TMP715 <= _TMP707 && _TMP351 != _TMP383 && _TMP379 != _TMP383;
        _needBlend10306 = _blendResult0306.z != 0;
        _diff0726 = _TMP7.xyz - _TMP9.xyz;
        _Y0726 = dot(_diff0726, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0726 = 5.31519055E-01*(_diff0726.z - _Y0726);
        _Cr0726 = 6.78149998E-01*(_diff0726.x - _Y0726);
        _a0730 = _Y0726*_Y0726 + _Cb0726*_Cb0726 + _Cr0726*_Cr0726;
        _TMP299 = inversesqrt(_a0730);
        _TMP725 = 1.00000000E+00/_TMP299;
        _TMP69 = _TMP725 < 1.17647059E-01;
        _diff0736 = _TMP7.xyz - _TMP5.xyz;
        _Y0736 = dot(_diff0736, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0736 = 5.31519055E-01*(_diff0736.z - _Y0736);
        _Cr0736 = 6.78149998E-01*(_diff0736.x - _Y0736);
        _a0740 = _Y0736*_Y0736 + _Cb0736*_Cb0736 + _Cr0736*_Cr0736;
        _TMP299 = inversesqrt(_a0740);
        _TMP735 = 1.00000000E+00/_TMP299;
        _TMP70 = _TMP735 < 1.17647059E-01;
        _diff0746 = _TMP9.xyz - _TMP10.xyz;
        _Y0746 = dot(_diff0746, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0746 = 5.31519055E-01*(_diff0746.z - _Y0746);
        _Cr0746 = 6.78149998E-01*(_diff0746.x - _Y0746);
        _a0750 = _Y0746*_Y0746 + _Cb0746*_Cb0746 + _Cr0746*_Cr0746;
        _TMP299 = inversesqrt(_a0750);
        _TMP745 = 1.00000000E+00/_TMP299;
        _TMP71 = _TMP745 < 1.17647059E-01;
        _diff0756 = _TMP10.xyz - _TMP11.xyz;
        _Y0756 = dot(_diff0756, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0756 = 5.31519055E-01*(_diff0756.z - _Y0756);
        _Cr0756 = 6.78149998E-01*(_diff0756.x - _Y0756);
        _a0760 = _Y0756*_Y0756 + _Cb0756*_Cb0756 + _Cr0756*_Cr0756;
        _TMP299 = inversesqrt(_a0760);
        _TMP755 = 1.00000000E+00/_TMP299;
        _TMP72 = _TMP755 < 1.17647059E-01;
        _diff0766 = _TMP11.xyz - _TMP8.xyz;
        _Y0766 = dot(_diff0766, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0766 = 5.31519055E-01*(_diff0766.z - _Y0766);
        _Cr0766 = 6.78149998E-01*(_diff0766.x - _Y0766);
        _a0770 = _Y0766*_Y0766 + _Cb0766*_Cb0766 + _Cr0766*_Cr0766;
        _TMP299 = inversesqrt(_a0770);
        _TMP765 = 1.00000000E+00/_TMP299;
        _TMP73 = _TMP765 < 1.17647059E-01;
        _diff0776 = _TMP8.xyz - _TMP5.xyz;
        _Y0776 = dot(_diff0776, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0776 = 5.31519055E-01*(_diff0776.z - _Y0776);
        _Cr0776 = 6.78149998E-01*(_diff0776.x - _Y0776);
        _a0780 = _Y0776*_Y0776 + _Cb0776*_Cb0776 + _Cr0776*_Cr0776;
        _TMP299 = inversesqrt(_a0780);
        _TMP775 = 1.00000000E+00/_TMP299;
        _TMP74 = _TMP775 < 1.17647059E-01;
        _diff0786 = _TMP7.xyz - _TMP11.xyz;
        _Y0786 = dot(_diff0786, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0786 = 5.31519055E-01*(_diff0786.z - _Y0786);
        _Cr0786 = 6.78149998E-01*(_diff0786.x - _Y0786);
        _a0790 = _Y0786*_Y0786 + _Cb0786*_Cb0786 + _Cr0786*_Cr0786;
        _TMP299 = inversesqrt(_a0790);
        _TMP785 = 1.00000000E+00/_TMP299;
        _TMP75 = _TMP785 < 1.17647059E-01;
        _doLineBlend10306 = _blendResult0306.z >= 2 || !(_blendResult0306.y != 0 && !_TMP69 || _blendResult0306.w != 0 && !_TMP70 || _TMP71 && _TMP72 && _TMP73 && _TMP74 && !_TMP75);
        _diff0794 = _TMP7.xyz - _TMP8.xyz;
        _Y0794 = dot(_diff0794, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0794 = 5.31519055E-01*(_diff0794.z - _Y0794);
        _Cr0794 = 6.78149998E-01*(_diff0794.x - _Y0794);
        _a0798 = _Y0794*_Y0794 + _Cb0794*_Cb0794 + _Cr0794*_Cr0794;
        _TMP299 = inversesqrt(_a0798);
        _TMP793 = 1.00000000E+00/_TMP299;
        _diff0802 = _TMP7.xyz - _TMP10.xyz;
        _Y0802 = dot(_diff0802, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0802 = 5.31519055E-01*(_diff0802.z - _Y0802);
        _Cr0802 = 6.78149998E-01*(_diff0802.x - _Y0802);
        _a0806 = _Y0802*_Y0802 + _Cb0802*_Cb0802 + _Cr0802*_Cr0802;
        _TMP299 = inversesqrt(_a0806);
        _TMP801 = 1.00000000E+00/_TMP299;
        if (_TMP793 <= _TMP801) { // if begin
            _TMP76 = _TMP8.xyz;
        } else {
            _TMP76 = _TMP10.xyz;
        } // end if
        if (_needBlend10306 && _doLineBlend10306 && _haveSteepLine10306) { // if begin
            _TMP79 = 2.50000000E-01;
        } else {
            _TMP79 = 0.00000000E+00;
        } // end if
        _t0810 = float(_TMP79);
        _dst0306[10] = _TMP7.xyz + _t0810*(_TMP76 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306) { // if begin
            if (_haveSteepLine10306) { // if begin
                _TMP81 = 7.50000000E-01;
            } else {
                if (_haveShallowLine10306) { // if begin
                    _TMP82 = 2.50000000E-01;
                } else {
                    _TMP82 = 0.00000000E+00;
                } // end if
                _TMP81 = _TMP82;
            } // end if
            _TMP80 = _TMP81;
        } else {
            _TMP80 = 0.00000000E+00;
        } // end if
        _t0812 = float(_TMP80);
        _dst0306[11] = _TMP7.xyz + _t0812*(_TMP76 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306) { // if begin
            if (!_haveShallowLine10306 && !_haveSteepLine10306) { // if begin
                _TMP84 = 5.00000000E-01;
            } else {
                _TMP84 = 1.00000000E+00;
            } // end if
            _TMP83 = _TMP84;
        } else {
            _TMP83 = 0.00000000E+00;
        } // end if
        _t0814 = float(_TMP83);
        _dst0306[12] = _TMP7.xyz + _t0814*(_TMP76 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306) { // if begin
            if (_haveShallowLine10306) { // if begin
                _TMP86 = 7.50000000E-01;
            } else {
                if (_haveSteepLine10306) { // if begin
                    _TMP87 = 2.50000000E-01;
                } else {
                    _TMP87 = 0.00000000E+00;
                } // end if
                _TMP86 = _TMP87;
            } // end if
            _TMP85 = _TMP86;
        } else {
            _TMP85 = 0.00000000E+00;
        } // end if
        _t0816 = float(_TMP85);
        _dst0306[13] = _TMP7.xyz + _t0816*(_TMP76 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306 && _haveShallowLine10306) { // if begin
            _TMP88 = 2.50000000E-01;
        } else {
            _TMP88 = 0.00000000E+00;
        } // end if
        _t0818 = float(_TMP88);
        _dst0306[14] = _TMP7.xyz + _t0818*(_TMP76 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306 && _haveSteepLine10306) { // if begin
            _TMP89 = 2.50000000E-01;
        } else {
            _TMP89 = 0.00000000E+00;
        } // end if
        _t0820 = float(_TMP89);
        _dst0306[25] = _TMP7.xyz + _t0820*(_TMP76 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306 && _haveSteepLine10306) { // if begin
            _TMP90 = 7.50000000E-01;
        } else {
            _TMP90 = 0.00000000E+00;
        } // end if
        _t0822 = float(_TMP90);
        _dst0306[26] = _TMP7.xyz + _t0822*(_TMP76 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306 && _haveSteepLine10306) { // if begin
            _TMP91 = 1.00000000E+00;
        } else {
            _TMP91 = 0.00000000E+00;
        } // end if
        _t0824 = float(_TMP91);
        _dst0306[27] = _TMP7.xyz + _t0824*(_TMP76 - _TMP7.xyz);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                if (_haveSteepLine10306) { // if begin
                    _TMP94 = 1.00000000E+00;
                } else {
                    if (_haveShallowLine10306) { // if begin
                        _TMP95 = 7.50000000E-01;
                    } else {
                        _TMP95 = 5.00000000E-01;
                    } // end if
                    _TMP94 = _TMP95;
                } // end if
                _TMP93 = _TMP94;
            } else {
                _TMP93 = 5.65203466E-02;
            } // end if
            _TMP92 = _TMP93;
        } else {
            _TMP92 = 0.00000000E+00;
        } // end if
        _t0826 = float(_TMP92);
        _dst0306[28] = _TMP7.xyz + _t0826*(_TMP76 - _TMP7.xyz);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                _TMP97 = 1.00000000E+00;
            } else {
                _TMP97 = 4.23637211E-01;
            } // end if
            _TMP96 = _TMP97;
        } else {
            _TMP96 = 0.00000000E+00;
        } // end if
        _t0828 = float(_TMP96);
        _dst0306[29] = _TMP7.xyz + _t0828*(_TMP76 - _TMP7.xyz);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                _TMP99 = 1.00000000E+00;
            } else {
                _TMP99 = 9.71101403E-01;
            } // end if
            _TMP98 = _TMP99;
        } else {
            _TMP98 = 0.00000000E+00;
        } // end if
        _t0830 = float(_TMP98);
        _dst0306[30] = _TMP7.xyz + _t0830*(_TMP76 - _TMP7.xyz);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                _TMP101 = 1.00000000E+00;
            } else {
                _TMP101 = 4.23637211E-01;
            } // end if
            _TMP100 = _TMP101;
        } else {
            _TMP100 = 0.00000000E+00;
        } // end if
        _t0832 = float(_TMP100);
        _dst0306[31] = _TMP7.xyz + _t0832*(_TMP76 - _TMP7.xyz);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                if (_haveShallowLine10306) { // if begin
                    _TMP104 = 1.00000000E+00;
                } else {
                    if (_haveSteepLine10306) { // if begin
                        _TMP105 = 7.50000000E-01;
                    } else {
                        _TMP105 = 5.00000000E-01;
                    } // end if
                    _TMP104 = _TMP105;
                } // end if
                _TMP103 = _TMP104;
            } else {
                _TMP103 = 5.65203466E-02;
            } // end if
            _TMP102 = _TMP103;
        } else {
            _TMP102 = 0.00000000E+00;
        } // end if
        _t0834 = float(_TMP102);
        _dst0306[32] = _TMP7.xyz + _t0834*(_TMP76 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306 && _haveShallowLine10306) { // if begin
            _TMP106 = 1.00000000E+00;
        } else {
            _TMP106 = 0.00000000E+00;
        } // end if
        _t0836 = float(_TMP106);
        _dst0306[33] = _TMP7.xyz + _t0836*(_TMP76 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306 && _haveShallowLine10306) { // if begin
            _TMP107 = 7.50000000E-01;
        } else {
            _TMP107 = 0.00000000E+00;
        } // end if
        _t0838 = float(_TMP107);
        _dst0306[34] = _TMP7.xyz + _t0838*(_TMP76 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306 && _haveShallowLine10306) { // if begin
            _TMP108 = 2.50000000E-01;
        } else {
            _TMP108 = 0.00000000E+00;
        } // end if
        _t0840 = float(_TMP108);
        _dst0306[35] = _TMP7.xyz + _t0840*(_TMP76 - _TMP7.xyz);
        _diff0842 = _TMP4.xyz - _TMP11.xyz;
        _Y0842 = dot(_diff0842, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0842 = 5.31519055E-01*(_diff0842.z - _Y0842);
        _Cr0842 = 6.78149998E-01*(_diff0842.x - _Y0842);
        _a0846 = _Y0842*_Y0842 + _Cb0842*_Cb0842 + _Cr0842*_Cr0842;
        _TMP299 = inversesqrt(_a0846);
        _TMP841 = 1.00000000E+00/_TMP299;
        _diff0850 = _TMP8.xyz - _TMP3.xyz;
        _Y0850 = dot(_diff0850, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0850 = 5.31519055E-01*(_diff0850.z - _Y0850);
        _Cr0850 = 6.78149998E-01*(_diff0850.x - _Y0850);
        _a0854 = _Y0850*_Y0850 + _Cb0850*_Cb0850 + _Cr0850*_Cr0850;
        _TMP299 = inversesqrt(_a0854);
        _TMP849 = 1.00000000E+00/_TMP299;
        _haveShallowLine10306 = 2.20000005E+00*_TMP841 <= _TMP849 && _TMP351 != _TMP359 && _TMP363 != _TMP359;
        _haveSteepLine10306 = 2.20000005E+00*_TMP849 <= _TMP841 && _TMP351 != _TMP375 && _TMP371 != _TMP375;
        _needBlend10306 = _blendResult0306.y != 0;
        _diff0860 = _TMP7.xyz - _TMP11.xyz;
        _Y0860 = dot(_diff0860, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0860 = 5.31519055E-01*(_diff0860.z - _Y0860);
        _Cr0860 = 6.78149998E-01*(_diff0860.x - _Y0860);
        _a0864 = _Y0860*_Y0860 + _Cb0860*_Cb0860 + _Cr0860*_Cr0860;
        _TMP299 = inversesqrt(_a0864);
        _TMP859 = 1.00000000E+00/_TMP299;
        _TMP109 = _TMP859 < 1.17647059E-01;
        _diff0870 = _TMP7.xyz - _TMP3.xyz;
        _Y0870 = dot(_diff0870, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0870 = 5.31519055E-01*(_diff0870.z - _Y0870);
        _Cr0870 = 6.78149998E-01*(_diff0870.x - _Y0870);
        _a0874 = _Y0870*_Y0870 + _Cb0870*_Cb0870 + _Cr0870*_Cr0870;
        _TMP299 = inversesqrt(_a0874);
        _TMP869 = 1.00000000E+00/_TMP299;
        _TMP110 = _TMP869 < 1.17647059E-01;
        _diff0880 = _TMP11.xyz - _TMP8.xyz;
        _Y0880 = dot(_diff0880, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0880 = 5.31519055E-01*(_diff0880.z - _Y0880);
        _Cr0880 = 6.78149998E-01*(_diff0880.x - _Y0880);
        _a0884 = _Y0880*_Y0880 + _Cb0880*_Cb0880 + _Cr0880*_Cr0880;
        _TMP299 = inversesqrt(_a0884);
        _TMP879 = 1.00000000E+00/_TMP299;
        _TMP111 = _TMP879 < 1.17647059E-01;
        _diff0890 = _TMP8.xyz - _TMP5.xyz;
        _Y0890 = dot(_diff0890, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0890 = 5.31519055E-01*(_diff0890.z - _Y0890);
        _Cr0890 = 6.78149998E-01*(_diff0890.x - _Y0890);
        _a0894 = _Y0890*_Y0890 + _Cb0890*_Cb0890 + _Cr0890*_Cr0890;
        _TMP299 = inversesqrt(_a0894);
        _TMP889 = 1.00000000E+00/_TMP299;
        _TMP112 = _TMP889 < 1.17647059E-01;
        _diff0900 = _TMP5.xyz - _TMP4.xyz;
        _Y0900 = dot(_diff0900, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0900 = 5.31519055E-01*(_diff0900.z - _Y0900);
        _Cr0900 = 6.78149998E-01*(_diff0900.x - _Y0900);
        _a0904 = _Y0900*_Y0900 + _Cb0900*_Cb0900 + _Cr0900*_Cr0900;
        _TMP299 = inversesqrt(_a0904);
        _TMP899 = 1.00000000E+00/_TMP299;
        _TMP113 = _TMP899 < 1.17647059E-01;
        _diff0910 = _TMP4.xyz - _TMP3.xyz;
        _Y0910 = dot(_diff0910, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0910 = 5.31519055E-01*(_diff0910.z - _Y0910);
        _Cr0910 = 6.78149998E-01*(_diff0910.x - _Y0910);
        _a0914 = _Y0910*_Y0910 + _Cb0910*_Cb0910 + _Cr0910*_Cr0910;
        _TMP299 = inversesqrt(_a0914);
        _TMP909 = 1.00000000E+00/_TMP299;
        _TMP114 = _TMP909 < 1.17647059E-01;
        _diff0920 = _TMP7.xyz - _TMP5.xyz;
        _Y0920 = dot(_diff0920, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0920 = 5.31519055E-01*(_diff0920.z - _Y0920);
        _Cr0920 = 6.78149998E-01*(_diff0920.x - _Y0920);
        _a0924 = _Y0920*_Y0920 + _Cb0920*_Cb0920 + _Cr0920*_Cr0920;
        _TMP299 = inversesqrt(_a0924);
        _TMP919 = 1.00000000E+00/_TMP299;
        _TMP115 = _TMP919 < 1.17647059E-01;
        _doLineBlend10306 = _blendResult0306.y >= 2 || !(_blendResult0306.x != 0 && !_TMP109 || _blendResult0306.z != 0 && !_TMP110 || _TMP111 && _TMP112 && _TMP113 && _TMP114 && !_TMP115);
        _diff0928 = _TMP7.xyz - _TMP4.xyz;
        _Y0928 = dot(_diff0928, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0928 = 5.31519055E-01*(_diff0928.z - _Y0928);
        _Cr0928 = 6.78149998E-01*(_diff0928.x - _Y0928);
        _a0932 = _Y0928*_Y0928 + _Cb0928*_Cb0928 + _Cr0928*_Cr0928;
        _TMP299 = inversesqrt(_a0932);
        _TMP927 = 1.00000000E+00/_TMP299;
        _diff0936 = _TMP7.xyz - _TMP8.xyz;
        _Y0936 = dot(_diff0936, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0936 = 5.31519055E-01*(_diff0936.z - _Y0936);
        _Cr0936 = 6.78149998E-01*(_diff0936.x - _Y0936);
        _a0940 = _Y0936*_Y0936 + _Cb0936*_Cb0936 + _Cr0936*_Cr0936;
        _TMP299 = inversesqrt(_a0940);
        _TMP935 = 1.00000000E+00/_TMP299;
        if (_TMP927 <= _TMP935) { // if begin
            _TMP116 = _TMP4.xyz;
        } else {
            _TMP116 = _TMP8.xyz;
        } // end if
        if (_needBlend10306 && _doLineBlend10306 && _haveSteepLine10306) { // if begin
            _TMP119 = 2.50000000E-01;
        } else {
            _TMP119 = 0.00000000E+00;
        } // end if
        _t0944 = float(_TMP119);
        _dst0306[7] = _TMP7.xyz + _t0944*(_TMP116 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306) { // if begin
            if (_haveSteepLine10306) { // if begin
                _TMP121 = 7.50000000E-01;
            } else {
                if (_haveShallowLine10306) { // if begin
                    _TMP122 = 2.50000000E-01;
                } else {
                    _TMP122 = 0.00000000E+00;
                } // end if
                _TMP121 = _TMP122;
            } // end if
            _TMP120 = _TMP121;
        } else {
            _TMP120 = 0.00000000E+00;
        } // end if
        _t0946 = float(_TMP120);
        _dst0306[8] = _TMP7.xyz + _t0946*(_TMP116 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306) { // if begin
            if (!_haveShallowLine10306 && !_haveSteepLine10306) { // if begin
                _TMP124 = 5.00000000E-01;
            } else {
                _TMP124 = 1.00000000E+00;
            } // end if
            _TMP123 = _TMP124;
        } else {
            _TMP123 = 0.00000000E+00;
        } // end if
        _t0948 = float(_TMP123);
        _dst0306[9] = _TMP7.xyz + _t0948*(_TMP116 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306) { // if begin
            if (_haveShallowLine10306) { // if begin
                _TMP126 = 7.50000000E-01;
            } else {
                if (_haveSteepLine10306) { // if begin
                    _TMP127 = 2.50000000E-01;
                } else {
                    _TMP127 = 0.00000000E+00;
                } // end if
                _TMP126 = _TMP127;
            } // end if
            _TMP125 = _TMP126;
        } else {
            _TMP125 = 0.00000000E+00;
        } // end if
        _t0950 = float(_TMP125);
        _dst0306[10] = _dst0306[10] + _t0950*(_TMP116 - _dst0306[10]);
        if (_needBlend10306 && _doLineBlend10306 && _haveShallowLine10306) { // if begin
            _TMP128 = 2.50000000E-01;
        } else {
            _TMP128 = 0.00000000E+00;
        } // end if
        _t0952 = float(_TMP128);
        _dst0306[11] = _dst0306[11] + _t0952*(_TMP116 - _dst0306[11]);
        if (_needBlend10306 && _doLineBlend10306 && _haveSteepLine10306) { // if begin
            _TMP129 = 2.50000000E-01;
        } else {
            _TMP129 = 0.00000000E+00;
        } // end if
        _t0954 = float(_TMP129);
        _dst0306[20] = _TMP7.xyz + _t0954*(_TMP116 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306 && _haveSteepLine10306) { // if begin
            _TMP130 = 7.50000000E-01;
        } else {
            _TMP130 = 0.00000000E+00;
        } // end if
        _t0956 = float(_TMP130);
        _dst0306[21] = _TMP7.xyz + _t0956*(_TMP116 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306 && _haveSteepLine10306) { // if begin
            _TMP131 = 1.00000000E+00;
        } else {
            _TMP131 = 0.00000000E+00;
        } // end if
        _t0958 = float(_TMP131);
        _dst0306[22] = _TMP7.xyz + _t0958*(_TMP116 - _TMP7.xyz);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                if (_haveSteepLine10306) { // if begin
                    _TMP134 = 1.00000000E+00;
                } else {
                    if (_haveShallowLine10306) { // if begin
                        _TMP135 = 7.50000000E-01;
                    } else {
                        _TMP135 = 5.00000000E-01;
                    } // end if
                    _TMP134 = _TMP135;
                } // end if
                _TMP133 = _TMP134;
            } else {
                _TMP133 = 5.65203466E-02;
            } // end if
            _TMP132 = _TMP133;
        } else {
            _TMP132 = 0.00000000E+00;
        } // end if
        _t0960 = float(_TMP132);
        _dst0306[23] = _TMP7.xyz + _t0960*(_TMP116 - _TMP7.xyz);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                _TMP137 = 1.00000000E+00;
            } else {
                _TMP137 = 4.23637211E-01;
            } // end if
            _TMP136 = _TMP137;
        } else {
            _TMP136 = 0.00000000E+00;
        } // end if
        _t0962 = float(_TMP136);
        _dst0306[24] = _TMP7.xyz + _t0962*(_TMP116 - _TMP7.xyz);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                _TMP139 = 1.00000000E+00;
            } else {
                _TMP139 = 9.71101403E-01;
            } // end if
            _TMP138 = _TMP139;
        } else {
            _TMP138 = 0.00000000E+00;
        } // end if
        _t0964 = float(_TMP138);
        _dst0306[25] = _dst0306[25] + _t0964*(_TMP116 - _dst0306[25]);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                _TMP141 = 1.00000000E+00;
            } else {
                _TMP141 = 4.23637211E-01;
            } // end if
            _TMP140 = _TMP141;
        } else {
            _TMP140 = 0.00000000E+00;
        } // end if
        _t0966 = float(_TMP140);
        _dst0306[26] = _dst0306[26] + _t0966*(_TMP116 - _dst0306[26]);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                if (_haveShallowLine10306) { // if begin
                    _TMP144 = 1.00000000E+00;
                } else {
                    if (_haveSteepLine10306) { // if begin
                        _TMP145 = 7.50000000E-01;
                    } else {
                        _TMP145 = 5.00000000E-01;
                    } // end if
                    _TMP144 = _TMP145;
                } // end if
                _TMP143 = _TMP144;
            } else {
                _TMP143 = 5.65203466E-02;
            } // end if
            _TMP142 = _TMP143;
        } else {
            _TMP142 = 0.00000000E+00;
        } // end if
        _t0968 = float(_TMP142);
        _dst0306[27] = _dst0306[27] + _t0968*(_TMP116 - _dst0306[27]);
        if (_needBlend10306 && _doLineBlend10306 && _haveShallowLine10306) { // if begin
            _TMP146 = 1.00000000E+00;
        } else {
            _TMP146 = 0.00000000E+00;
        } // end if
        _t0970 = float(_TMP146);
        _dst0306[28] = _dst0306[28] + _t0970*(_TMP116 - _dst0306[28]);
        if (_needBlend10306 && _doLineBlend10306 && _haveShallowLine10306) { // if begin
            _TMP147 = 7.50000000E-01;
        } else {
            _TMP147 = 0.00000000E+00;
        } // end if
        _t0972 = float(_TMP147);
        _dst0306[29] = _dst0306[29] + _t0972*(_TMP116 - _dst0306[29]);
        if (_needBlend10306 && _doLineBlend10306 && _haveShallowLine10306) { // if begin
            _TMP148 = 2.50000000E-01;
        } else {
            _TMP148 = 0.00000000E+00;
        } // end if
        _t0974 = float(_TMP148);
        _dst0306[30] = _dst0306[30] + _t0974*(_TMP116 - _dst0306[30]);
        _diff0976 = _TMP6.xyz - _TMP5.xyz;
        _Y0976 = dot(_diff0976, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0976 = 5.31519055E-01*(_diff0976.z - _Y0976);
        _Cr0976 = 6.78149998E-01*(_diff0976.x - _Y0976);
        _a0980 = _Y0976*_Y0976 + _Cb0976*_Cb0976 + _Cr0976*_Cr0976;
        _TMP299 = inversesqrt(_a0980);
        _TMP975 = 1.00000000E+00/_TMP299;
        _diff0984 = _TMP4.xyz - _TMP9.xyz;
        _Y0984 = dot(_diff0984, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0984 = 5.31519055E-01*(_diff0984.z - _Y0984);
        _Cr0984 = 6.78149998E-01*(_diff0984.x - _Y0984);
        _a0988 = _Y0984*_Y0984 + _Cb0984*_Cb0984 + _Cr0984*_Cr0984;
        _TMP299 = inversesqrt(_a0988);
        _TMP983 = 1.00000000E+00/_TMP299;
        _haveShallowLine10306 = 2.20000005E+00*_TMP975 <= _TMP983 && _TMP351 != _TMP383 && _TMP355 != _TMP383;
        _haveSteepLine10306 = 2.20000005E+00*_TMP983 <= _TMP975 && _TMP351 != _TMP367 && _TMP363 != _TMP367;
        _needBlend10306 = _blendResult0306.x != 0;
        _diff0994 = _TMP7.xyz - _TMP5.xyz;
        _Y0994 = dot(_diff0994, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0994 = 5.31519055E-01*(_diff0994.z - _Y0994);
        _Cr0994 = 6.78149998E-01*(_diff0994.x - _Y0994);
        _a0998 = _Y0994*_Y0994 + _Cb0994*_Cb0994 + _Cr0994*_Cr0994;
        _TMP299 = inversesqrt(_a0998);
        _TMP993 = 1.00000000E+00/_TMP299;
        _TMP149 = _TMP993 < 1.17647059E-01;
        _diff1004 = _TMP7.xyz - _TMP9.xyz;
        _Y1004 = dot(_diff1004, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1004 = 5.31519055E-01*(_diff1004.z - _Y1004);
        _Cr1004 = 6.78149998E-01*(_diff1004.x - _Y1004);
        _a1008 = _Y1004*_Y1004 + _Cb1004*_Cb1004 + _Cr1004*_Cr1004;
        _TMP299 = inversesqrt(_a1008);
        _TMP1003 = 1.00000000E+00/_TMP299;
        _TMP150 = _TMP1003 < 1.17647059E-01;
        _diff1014 = _TMP5.xyz - _TMP4.xyz;
        _Y1014 = dot(_diff1014, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1014 = 5.31519055E-01*(_diff1014.z - _Y1014);
        _Cr1014 = 6.78149998E-01*(_diff1014.x - _Y1014);
        _a1018 = _Y1014*_Y1014 + _Cb1014*_Cb1014 + _Cr1014*_Cr1014;
        _TMP299 = inversesqrt(_a1018);
        _TMP1013 = 1.00000000E+00/_TMP299;
        _TMP151 = _TMP1013 < 1.17647059E-01;
        _diff1024 = _TMP4.xyz - _TMP3.xyz;
        _Y1024 = dot(_diff1024, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1024 = 5.31519055E-01*(_diff1024.z - _Y1024);
        _Cr1024 = 6.78149998E-01*(_diff1024.x - _Y1024);
        _a1028 = _Y1024*_Y1024 + _Cb1024*_Cb1024 + _Cr1024*_Cr1024;
        _TMP299 = inversesqrt(_a1028);
        _TMP1023 = 1.00000000E+00/_TMP299;
        _TMP152 = _TMP1023 < 1.17647059E-01;
        _diff1034 = _TMP3.xyz - _TMP6.xyz;
        _Y1034 = dot(_diff1034, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1034 = 5.31519055E-01*(_diff1034.z - _Y1034);
        _Cr1034 = 6.78149998E-01*(_diff1034.x - _Y1034);
        _a1038 = _Y1034*_Y1034 + _Cb1034*_Cb1034 + _Cr1034*_Cr1034;
        _TMP299 = inversesqrt(_a1038);
        _TMP1033 = 1.00000000E+00/_TMP299;
        _TMP153 = _TMP1033 < 1.17647059E-01;
        _diff1044 = _TMP6.xyz - _TMP9.xyz;
        _Y1044 = dot(_diff1044, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1044 = 5.31519055E-01*(_diff1044.z - _Y1044);
        _Cr1044 = 6.78149998E-01*(_diff1044.x - _Y1044);
        _a1048 = _Y1044*_Y1044 + _Cb1044*_Cb1044 + _Cr1044*_Cr1044;
        _TMP299 = inversesqrt(_a1048);
        _TMP1043 = 1.00000000E+00/_TMP299;
        _TMP154 = _TMP1043 < 1.17647059E-01;
        _diff1054 = _TMP7.xyz - _TMP3.xyz;
        _Y1054 = dot(_diff1054, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1054 = 5.31519055E-01*(_diff1054.z - _Y1054);
        _Cr1054 = 6.78149998E-01*(_diff1054.x - _Y1054);
        _a1058 = _Y1054*_Y1054 + _Cb1054*_Cb1054 + _Cr1054*_Cr1054;
        _TMP299 = inversesqrt(_a1058);
        _TMP1053 = 1.00000000E+00/_TMP299;
        _TMP155 = _TMP1053 < 1.17647059E-01;
        _doLineBlend10306 = _blendResult0306.x >= 2 || !(_blendResult0306.w != 0 && !_TMP149 || _blendResult0306.y != 0 && !_TMP150 || _TMP151 && _TMP152 && _TMP153 && _TMP154 && !_TMP155);
        _diff1062 = _TMP7.xyz - _TMP6.xyz;
        _Y1062 = dot(_diff1062, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1062 = 5.31519055E-01*(_diff1062.z - _Y1062);
        _Cr1062 = 6.78149998E-01*(_diff1062.x - _Y1062);
        _a1066 = _Y1062*_Y1062 + _Cb1062*_Cb1062 + _Cr1062*_Cr1062;
        _TMP299 = inversesqrt(_a1066);
        _TMP1061 = 1.00000000E+00/_TMP299;
        _diff1070 = _TMP7.xyz - _TMP4.xyz;
        _Y1070 = dot(_diff1070, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1070 = 5.31519055E-01*(_diff1070.z - _Y1070);
        _Cr1070 = 6.78149998E-01*(_diff1070.x - _Y1070);
        _a1074 = _Y1070*_Y1070 + _Cb1070*_Cb1070 + _Cr1070*_Cr1070;
        _TMP299 = inversesqrt(_a1074);
        _TMP1069 = 1.00000000E+00/_TMP299;
        if (_TMP1061 <= _TMP1069) { // if begin
            _TMP156 = _TMP6.xyz;
        } else {
            _TMP156 = _TMP4.xyz;
        } // end if
        if (_needBlend10306 && _doLineBlend10306 && _haveSteepLine10306) { // if begin
            _TMP159 = 2.50000000E-01;
        } else {
            _TMP159 = 0.00000000E+00;
        } // end if
        _t1078 = float(_TMP159);
        _dst0306[4] = _TMP7.xyz + _t1078*(_TMP156 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306) { // if begin
            if (_haveSteepLine10306) { // if begin
                _TMP161 = 7.50000000E-01;
            } else {
                if (_haveShallowLine10306) { // if begin
                    _TMP162 = 2.50000000E-01;
                } else {
                    _TMP162 = 0.00000000E+00;
                } // end if
                _TMP161 = _TMP162;
            } // end if
            _TMP160 = _TMP161;
        } else {
            _TMP160 = 0.00000000E+00;
        } // end if
        _t1080 = float(_TMP160);
        _dst0306[5] = _TMP7.xyz + _t1080*(_TMP156 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306) { // if begin
            if (!_haveShallowLine10306 && !_haveSteepLine10306) { // if begin
                _TMP164 = 5.00000000E-01;
            } else {
                _TMP164 = 1.00000000E+00;
            } // end if
            _TMP163 = _TMP164;
        } else {
            _TMP163 = 0.00000000E+00;
        } // end if
        _t1082 = float(_TMP163);
        _dst0306[6] = _TMP7.xyz + _t1082*(_TMP156 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306) { // if begin
            if (_haveShallowLine10306) { // if begin
                _TMP166 = 7.50000000E-01;
            } else {
                if (_haveSteepLine10306) { // if begin
                    _TMP167 = 2.50000000E-01;
                } else {
                    _TMP167 = 0.00000000E+00;
                } // end if
                _TMP166 = _TMP167;
            } // end if
            _TMP165 = _TMP166;
        } else {
            _TMP165 = 0.00000000E+00;
        } // end if
        _t1084 = float(_TMP165);
        _dst0306[7] = _dst0306[7] + _t1084*(_TMP156 - _dst0306[7]);
        if (_needBlend10306 && _doLineBlend10306 && _haveShallowLine10306) { // if begin
            _TMP168 = 2.50000000E-01;
        } else {
            _TMP168 = 0.00000000E+00;
        } // end if
        _t1086 = float(_TMP168);
        _dst0306[8] = _dst0306[8] + _t1086*(_TMP156 - _dst0306[8]);
        if (_needBlend10306 && _doLineBlend10306 && _haveSteepLine10306) { // if begin
            _TMP169 = 2.50000000E-01;
        } else {
            _TMP169 = 0.00000000E+00;
        } // end if
        _t1088 = float(_TMP169);
        _dst0306[35] = _dst0306[35] + _t1088*(_TMP156 - _dst0306[35]);
        if (_needBlend10306 && _doLineBlend10306 && _haveSteepLine10306) { // if begin
            _TMP170 = 7.50000000E-01;
        } else {
            _TMP170 = 0.00000000E+00;
        } // end if
        _t1090 = float(_TMP170);
        _dst0306[16] = _TMP7.xyz + _t1090*(_TMP156 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306 && _haveSteepLine10306) { // if begin
            _TMP171 = 1.00000000E+00;
        } else {
            _TMP171 = 0.00000000E+00;
        } // end if
        _t1092 = float(_TMP171);
        _dst0306[17] = _TMP7.xyz + _t1092*(_TMP156 - _TMP7.xyz);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                if (_haveSteepLine10306) { // if begin
                    _TMP174 = 1.00000000E+00;
                } else {
                    if (_haveShallowLine10306) { // if begin
                        _TMP175 = 7.50000000E-01;
                    } else {
                        _TMP175 = 5.00000000E-01;
                    } // end if
                    _TMP174 = _TMP175;
                } // end if
                _TMP173 = _TMP174;
            } else {
                _TMP173 = 5.65203466E-02;
            } // end if
            _TMP172 = _TMP173;
        } else {
            _TMP172 = 0.00000000E+00;
        } // end if
        _t1094 = float(_TMP172);
        _dst0306[18] = _TMP7.xyz + _t1094*(_TMP156 - _TMP7.xyz);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                _TMP177 = 1.00000000E+00;
            } else {
                _TMP177 = 4.23637211E-01;
            } // end if
            _TMP176 = _TMP177;
        } else {
            _TMP176 = 0.00000000E+00;
        } // end if
        _t1096 = float(_TMP176);
        _dst0306[19] = _TMP7.xyz + _t1096*(_TMP156 - _TMP7.xyz);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                _TMP179 = 1.00000000E+00;
            } else {
                _TMP179 = 9.71101403E-01;
            } // end if
            _TMP178 = _TMP179;
        } else {
            _TMP178 = 0.00000000E+00;
        } // end if
        _t1098 = float(_TMP178);
        _dst0306[20] = _dst0306[20] + _t1098*(_TMP156 - _dst0306[20]);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                _TMP181 = 1.00000000E+00;
            } else {
                _TMP181 = 4.23637211E-01;
            } // end if
            _TMP180 = _TMP181;
        } else {
            _TMP180 = 0.00000000E+00;
        } // end if
        _t1100 = float(_TMP180);
        _dst0306[21] = _dst0306[21] + _t1100*(_TMP156 - _dst0306[21]);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                if (_haveShallowLine10306) { // if begin
                    _TMP184 = 1.00000000E+00;
                } else {
                    if (_haveSteepLine10306) { // if begin
                        _TMP185 = 7.50000000E-01;
                    } else {
                        _TMP185 = 5.00000000E-01;
                    } // end if
                    _TMP184 = _TMP185;
                } // end if
                _TMP183 = _TMP184;
            } else {
                _TMP183 = 5.65203466E-02;
            } // end if
            _TMP182 = _TMP183;
        } else {
            _TMP182 = 0.00000000E+00;
        } // end if
        _t1102 = float(_TMP182);
        _dst0306[22] = _dst0306[22] + _t1102*(_TMP156 - _dst0306[22]);
        if (_needBlend10306 && _doLineBlend10306 && _haveShallowLine10306) { // if begin
            _TMP186 = 1.00000000E+00;
        } else {
            _TMP186 = 0.00000000E+00;
        } // end if
        _t1104 = float(_TMP186);
        _dst0306[23] = _dst0306[23] + _t1104*(_TMP156 - _dst0306[23]);
        if (_needBlend10306 && _doLineBlend10306 && _haveShallowLine10306) { // if begin
            _TMP187 = 7.50000000E-01;
        } else {
            _TMP187 = 0.00000000E+00;
        } // end if
        _t1106 = float(_TMP187);
        _dst0306[24] = _dst0306[24] + _t1106*(_TMP156 - _dst0306[24]);
        if (_needBlend10306 && _doLineBlend10306 && _haveShallowLine10306) { // if begin
            _TMP188 = 2.50000000E-01;
        } else {
            _TMP188 = 0.00000000E+00;
        } // end if
        _t1108 = float(_TMP188);
        _dst0306[25] = _dst0306[25] + _t1108*(_TMP156 - _dst0306[25]);
        _diff1110 = _TMP10.xyz - _TMP3.xyz;
        _Y1110 = dot(_diff1110, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1110 = 5.31519055E-01*(_diff1110.z - _Y1110);
        _Cr1110 = 6.78149998E-01*(_diff1110.x - _Y1110);
        _a1114 = _Y1110*_Y1110 + _Cb1110*_Cb1110 + _Cr1110*_Cr1110;
        _TMP299 = inversesqrt(_a1114);
        _TMP1109 = 1.00000000E+00/_TMP299;
        _diff1118 = _TMP6.xyz - _TMP11.xyz;
        _Y1118 = dot(_diff1118, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1118 = 5.31519055E-01*(_diff1118.z - _Y1118);
        _Cr1118 = 6.78149998E-01*(_diff1118.x - _Y1118);
        _a1122 = _Y1118*_Y1118 + _Cb1118*_Cb1118 + _Cr1118*_Cr1118;
        _TMP299 = inversesqrt(_a1122);
        _TMP1117 = 1.00000000E+00/_TMP299;
        _haveShallowLine10306 = 2.20000005E+00*_TMP1109 <= _TMP1117 && _TMP351 != _TMP375 && _TMP379 != _TMP375;
        _haveSteepLine10306 = 2.20000005E+00*_TMP1117 <= _TMP1109 && _TMP351 != _TMP359 && _TMP355 != _TMP359;
        _needBlend10306 = _blendResult0306.w != 0;
        _diff1128 = _TMP7.xyz - _TMP3.xyz;
        _Y1128 = dot(_diff1128, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1128 = 5.31519055E-01*(_diff1128.z - _Y1128);
        _Cr1128 = 6.78149998E-01*(_diff1128.x - _Y1128);
        _a1132 = _Y1128*_Y1128 + _Cb1128*_Cb1128 + _Cr1128*_Cr1128;
        _TMP299 = inversesqrt(_a1132);
        _TMP1127 = 1.00000000E+00/_TMP299;
        _TMP189 = _TMP1127 < 1.17647059E-01;
        _diff1138 = _TMP7.xyz - _TMP11.xyz;
        _Y1138 = dot(_diff1138, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1138 = 5.31519055E-01*(_diff1138.z - _Y1138);
        _Cr1138 = 6.78149998E-01*(_diff1138.x - _Y1138);
        _a1142 = _Y1138*_Y1138 + _Cb1138*_Cb1138 + _Cr1138*_Cr1138;
        _TMP299 = inversesqrt(_a1142);
        _TMP1137 = 1.00000000E+00/_TMP299;
        _TMP190 = _TMP1137 < 1.17647059E-01;
        _diff1148 = _TMP3.xyz - _TMP6.xyz;
        _Y1148 = dot(_diff1148, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1148 = 5.31519055E-01*(_diff1148.z - _Y1148);
        _Cr1148 = 6.78149998E-01*(_diff1148.x - _Y1148);
        _a1152 = _Y1148*_Y1148 + _Cb1148*_Cb1148 + _Cr1148*_Cr1148;
        _TMP299 = inversesqrt(_a1152);
        _TMP1147 = 1.00000000E+00/_TMP299;
        _TMP191 = _TMP1147 < 1.17647059E-01;
        _diff1158 = _TMP6.xyz - _TMP9.xyz;
        _Y1158 = dot(_diff1158, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1158 = 5.31519055E-01*(_diff1158.z - _Y1158);
        _Cr1158 = 6.78149998E-01*(_diff1158.x - _Y1158);
        _a1162 = _Y1158*_Y1158 + _Cb1158*_Cb1158 + _Cr1158*_Cr1158;
        _TMP299 = inversesqrt(_a1162);
        _TMP1157 = 1.00000000E+00/_TMP299;
        _TMP192 = _TMP1157 < 1.17647059E-01;
        _diff1168 = _TMP9.xyz - _TMP10.xyz;
        _Y1168 = dot(_diff1168, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1168 = 5.31519055E-01*(_diff1168.z - _Y1168);
        _Cr1168 = 6.78149998E-01*(_diff1168.x - _Y1168);
        _a1172 = _Y1168*_Y1168 + _Cb1168*_Cb1168 + _Cr1168*_Cr1168;
        _TMP299 = inversesqrt(_a1172);
        _TMP1167 = 1.00000000E+00/_TMP299;
        _TMP193 = _TMP1167 < 1.17647059E-01;
        _diff1178 = _TMP10.xyz - _TMP11.xyz;
        _Y1178 = dot(_diff1178, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1178 = 5.31519055E-01*(_diff1178.z - _Y1178);
        _Cr1178 = 6.78149998E-01*(_diff1178.x - _Y1178);
        _a1182 = _Y1178*_Y1178 + _Cb1178*_Cb1178 + _Cr1178*_Cr1178;
        _TMP299 = inversesqrt(_a1182);
        _TMP1177 = 1.00000000E+00/_TMP299;
        _TMP194 = _TMP1177 < 1.17647059E-01;
        _diff1188 = _TMP7.xyz - _TMP9.xyz;
        _Y1188 = dot(_diff1188, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1188 = 5.31519055E-01*(_diff1188.z - _Y1188);
        _Cr1188 = 6.78149998E-01*(_diff1188.x - _Y1188);
        _a1192 = _Y1188*_Y1188 + _Cb1188*_Cb1188 + _Cr1188*_Cr1188;
        _TMP299 = inversesqrt(_a1192);
        _TMP1187 = 1.00000000E+00/_TMP299;
        _TMP195 = _TMP1187 < 1.17647059E-01;
        _doLineBlend10306 = _blendResult0306.w >= 2 || !(_blendResult0306.z != 0 && !_TMP189 || _blendResult0306.x != 0 && !_TMP190 || _TMP191 && _TMP192 && _TMP193 && _TMP194 && !_TMP195);
        _diff1196 = _TMP7.xyz - _TMP10.xyz;
        _Y1196 = dot(_diff1196, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1196 = 5.31519055E-01*(_diff1196.z - _Y1196);
        _Cr1196 = 6.78149998E-01*(_diff1196.x - _Y1196);
        _a1200 = _Y1196*_Y1196 + _Cb1196*_Cb1196 + _Cr1196*_Cr1196;
        _TMP299 = inversesqrt(_a1200);
        _TMP1195 = 1.00000000E+00/_TMP299;
        _diff1204 = _TMP7.xyz - _TMP6.xyz;
        _Y1204 = dot(_diff1204, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb1204 = 5.31519055E-01*(_diff1204.z - _Y1204);
        _Cr1204 = 6.78149998E-01*(_diff1204.x - _Y1204);
        _a1208 = _Y1204*_Y1204 + _Cb1204*_Cb1204 + _Cr1204*_Cr1204;
        _TMP299 = inversesqrt(_a1208);
        _TMP1203 = 1.00000000E+00/_TMP299;
        if (_TMP1195 <= _TMP1203) { // if begin
            _TMP196 = _TMP10.xyz;
        } else {
            _TMP196 = _TMP6.xyz;
        } // end if
        if (_needBlend10306 && _doLineBlend10306 && _haveSteepLine10306) { // if begin
            _TMP199 = 2.50000000E-01;
        } else {
            _TMP199 = 0.00000000E+00;
        } // end if
        _t1212 = float(_TMP199);
        _dst0306[13] = _dst0306[13] + _t1212*(_TMP196 - _dst0306[13]);
        if (_needBlend10306 && _doLineBlend10306) { // if begin
            if (_haveSteepLine10306) { // if begin
                _TMP201 = 7.50000000E-01;
            } else {
                if (_haveShallowLine10306) { // if begin
                    _TMP202 = 2.50000000E-01;
                } else {
                    _TMP202 = 0.00000000E+00;
                } // end if
                _TMP201 = _TMP202;
            } // end if
            _TMP200 = _TMP201;
        } else {
            _TMP200 = 0.00000000E+00;
        } // end if
        _t1214 = float(_TMP200);
        _dst0306[14] = _dst0306[14] + _t1214*(_TMP196 - _dst0306[14]);
        if (_needBlend10306 && _doLineBlend10306) { // if begin
            if (!_haveShallowLine10306 && !_haveSteepLine10306) { // if begin
                _TMP204 = 5.00000000E-01;
            } else {
                _TMP204 = 1.00000000E+00;
            } // end if
            _TMP203 = _TMP204;
        } else {
            _TMP203 = 0.00000000E+00;
        } // end if
        _t1216 = float(_TMP203);
        _dst0306[15] = _TMP7.xyz + _t1216*(_TMP196 - _TMP7.xyz);
        if (_needBlend10306 && _doLineBlend10306) { // if begin
            if (_haveShallowLine10306) { // if begin
                _TMP206 = 7.50000000E-01;
            } else {
                if (_haveSteepLine10306) { // if begin
                    _TMP207 = 2.50000000E-01;
                } else {
                    _TMP207 = 0.00000000E+00;
                } // end if
                _TMP206 = _TMP207;
            } // end if
            _TMP205 = _TMP206;
        } else {
            _TMP205 = 0.00000000E+00;
        } // end if
        _t1218 = float(_TMP205);
        _dst0306[4] = _dst0306[4] + _t1218*(_TMP196 - _dst0306[4]);
        if (_needBlend10306 && _doLineBlend10306 && _haveShallowLine10306) { // if begin
            _TMP208 = 2.50000000E-01;
        } else {
            _TMP208 = 0.00000000E+00;
        } // end if
        _t1220 = float(_TMP208);
        _dst0306[5] = _dst0306[5] + _t1220*(_TMP196 - _dst0306[5]);
        if (_needBlend10306 && _doLineBlend10306 && _haveSteepLine10306) { // if begin
            _TMP209 = 2.50000000E-01;
        } else {
            _TMP209 = 0.00000000E+00;
        } // end if
        _t1222 = float(_TMP209);
        _dst0306[30] = _dst0306[30] + _t1222*(_TMP196 - _dst0306[30]);
        if (_needBlend10306 && _doLineBlend10306 && _haveSteepLine10306) { // if begin
            _TMP210 = 7.50000000E-01;
        } else {
            _TMP210 = 0.00000000E+00;
        } // end if
        _t1224 = float(_TMP210);
        _dst0306[31] = _dst0306[31] + _t1224*(_TMP196 - _dst0306[31]);
        if (_needBlend10306 && _doLineBlend10306 && _haveSteepLine10306) { // if begin
            _TMP211 = 1.00000000E+00;
        } else {
            _TMP211 = 0.00000000E+00;
        } // end if
        _t1226 = float(_TMP211);
        _dst0306[32] = _dst0306[32] + _t1226*(_TMP196 - _dst0306[32]);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                if (_haveSteepLine10306) { // if begin
                    _TMP214 = 1.00000000E+00;
                } else {
                    if (_haveShallowLine10306) { // if begin
                        _TMP215 = 7.50000000E-01;
                    } else {
                        _TMP215 = 5.00000000E-01;
                    } // end if
                    _TMP214 = _TMP215;
                } // end if
                _TMP213 = _TMP214;
            } else {
                _TMP213 = 5.65203466E-02;
            } // end if
            _TMP212 = _TMP213;
        } else {
            _TMP212 = 0.00000000E+00;
        } // end if
        _t1228 = float(_TMP212);
        _dst0306[33] = _dst0306[33] + _t1228*(_TMP196 - _dst0306[33]);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                _TMP217 = 1.00000000E+00;
            } else {
                _TMP217 = 4.23637211E-01;
            } // end if
            _TMP216 = _TMP217;
        } else {
            _TMP216 = 0.00000000E+00;
        } // end if
        _t1230 = float(_TMP216);
        _dst0306[34] = _dst0306[34] + _t1230*(_TMP196 - _dst0306[34]);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                _TMP219 = 1.00000000E+00;
            } else {
                _TMP219 = 9.71101403E-01;
            } // end if
            _TMP218 = _TMP219;
        } else {
            _TMP218 = 0.00000000E+00;
        } // end if
        _t1232 = float(_TMP218);
        _dst0306[35] = _dst0306[35] + _t1232*(_TMP196 - _dst0306[35]);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                _TMP221 = 1.00000000E+00;
            } else {
                _TMP221 = 4.23637211E-01;
            } // end if
            _TMP220 = _TMP221;
        } else {
            _TMP220 = 0.00000000E+00;
        } // end if
        _t1234 = float(_TMP220);
        _dst0306[16] = _dst0306[16] + _t1234*(_TMP196 - _dst0306[16]);
        if (_needBlend10306) { // if begin
            if (_doLineBlend10306) { // if begin
                if (_haveShallowLine10306) { // if begin
                    _TMP224 = 1.00000000E+00;
                } else {
                    if (_haveSteepLine10306) { // if begin
                        _TMP225 = 7.50000000E-01;
                    } else {
                        _TMP225 = 5.00000000E-01;
                    } // end if
                    _TMP224 = _TMP225;
                } // end if
                _TMP223 = _TMP224;
            } else {
                _TMP223 = 5.65203466E-02;
            } // end if
            _TMP222 = _TMP223;
        } else {
            _TMP222 = 0.00000000E+00;
        } // end if
        _t1236 = float(_TMP222);
        _dst0306[17] = _dst0306[17] + _t1236*(_TMP196 - _dst0306[17]);
        if (_needBlend10306 && _doLineBlend10306 && _haveShallowLine10306) { // if begin
            _TMP226 = 1.00000000E+00;
        } else {
            _TMP226 = 0.00000000E+00;
        } // end if
        _t1238 = float(_TMP226);
        _dst0306[18] = _dst0306[18] + _t1238*(_TMP196 - _dst0306[18]);
        if (_needBlend10306 && _doLineBlend10306 && _haveShallowLine10306) { // if begin
            _TMP227 = 7.50000000E-01;
        } else {
            _TMP227 = 0.00000000E+00;
        } // end if
        _t1240 = float(_TMP227);
        _dst0306[19] = _dst0306[19] + _t1240*(_TMP196 - _dst0306[19]);
        if (_needBlend10306 && _doLineBlend10306 && _haveShallowLine10306) { // if begin
            _TMP228 = 2.50000000E-01;
        } else {
            _TMP228 = 0.00000000E+00;
        } // end if
        _t1242 = float(_TMP228);
        _dst0306[20] = _dst0306[20] + _t1242*(_TMP196 - _dst0306[20]);
    } // end if
    _TMP229 = float((_f0306.x >= 1.66666672E-01));
    _TMP230 = _dst0306[20] + _TMP229*(_dst0306[21] - _dst0306[20]);
    _TMP231 = float((_f0306.x >= 3.33333343E-01));
    _TMP232 = _TMP230 + _TMP231*(_dst0306[22] - _TMP230);
    _TMP233 = float((_f0306.x >= 6.66666687E-01));
    _TMP234 = _dst0306[23] + _TMP233*(_dst0306[24] - _dst0306[23]);
    _TMP235 = float((_f0306.x >= 8.33333313E-01));
    _TMP236 = _TMP234 + _TMP235*(_dst0306[25] - _TMP234);
    _TMP237 = float((_f0306.x >= 5.00000000E-01));
    _TMP238 = _TMP232 + _TMP237*(_TMP236 - _TMP232);
    _TMP239 = float((_f0306.x >= 1.66666672E-01));
    _TMP240 = _dst0306[19] + _TMP239*(_dst0306[6] - _dst0306[19]);
    _TMP241 = float((_f0306.x >= 3.33333343E-01));
    _TMP242 = _TMP240 + _TMP241*(_dst0306[7] - _TMP240);
    _TMP243 = float((_f0306.x >= 6.66666687E-01));
    _TMP244 = _dst0306[8] + _TMP243*(_dst0306[9] - _dst0306[8]);
    _TMP245 = float((_f0306.x >= 8.33333313E-01));
    _TMP246 = _TMP244 + _TMP245*(_dst0306[26] - _TMP244);
    _TMP247 = float((_f0306.x >= 5.00000000E-01));
    _TMP248 = _TMP242 + _TMP247*(_TMP246 - _TMP242);
    _TMP249 = float((_f0306.y >= 1.66666672E-01));
    _TMP250 = _TMP238 + _TMP249*(_TMP248 - _TMP238);
    _TMP251 = float((_f0306.x >= 1.66666672E-01));
    _TMP252 = _dst0306[18] + _TMP251*(_dst0306[5] - _dst0306[18]);
    _TMP253 = float((_f0306.x >= 3.33333343E-01));
    _TMP254 = _TMP252 + _TMP253*(_TMP7.xyz - _TMP252);
    _TMP255 = float((_f0306.x >= 6.66666687E-01));
    _TMP256 = _TMP7.xyz + _TMP255*(_dst0306[10] - _TMP7.xyz);
    _TMP257 = float((_f0306.x >= 8.33333313E-01));
    _TMP258 = _TMP256 + _TMP257*(_dst0306[27] - _TMP256);
    _TMP259 = float((_f0306.x >= 5.00000000E-01));
    _TMP260 = _TMP254 + _TMP259*(_TMP258 - _TMP254);
    _TMP261 = float((_f0306.y >= 3.33333343E-01));
    _TMP262 = _TMP250 + _TMP261*(_TMP260 - _TMP250);
    _TMP263 = float((_f0306.x >= 1.66666672E-01));
    _TMP264 = _dst0306[17] + _TMP263*(_dst0306[4] - _dst0306[17]);
    _TMP265 = float((_f0306.x >= 3.33333343E-01));
    _TMP266 = _TMP264 + _TMP265*(_TMP7.xyz - _TMP264);
    _TMP267 = float((_f0306.x >= 6.66666687E-01));
    _TMP268 = _TMP7.xyz + _TMP267*(_dst0306[11] - _TMP7.xyz);
    _TMP269 = float((_f0306.x >= 8.33333313E-01));
    _TMP270 = _TMP268 + _TMP269*(_dst0306[28] - _TMP268);
    _TMP271 = float((_f0306.x >= 5.00000000E-01));
    _TMP272 = _TMP266 + _TMP271*(_TMP270 - _TMP266);
    _TMP273 = float((_f0306.x >= 1.66666672E-01));
    _TMP274 = _dst0306[16] + _TMP273*(_dst0306[15] - _dst0306[16]);
    _TMP275 = float((_f0306.x >= 3.33333343E-01));
    _TMP276 = _TMP274 + _TMP275*(_dst0306[14] - _TMP274);
    _TMP277 = float((_f0306.x >= 6.66666687E-01));
    _TMP278 = _dst0306[13] + _TMP277*(_dst0306[12] - _dst0306[13]);
    _TMP279 = float((_f0306.x >= 8.33333313E-01));
    _TMP280 = _TMP278 + _TMP279*(_dst0306[29] - _TMP278);
    _TMP281 = float((_f0306.x >= 5.00000000E-01));
    _TMP282 = _TMP276 + _TMP281*(_TMP280 - _TMP276);
    _TMP283 = float((_f0306.y >= 6.66666687E-01));
    _TMP284 = _TMP272 + _TMP283*(_TMP282 - _TMP272);
    _TMP285 = float((_f0306.x >= 1.66666672E-01));
    _TMP286 = _dst0306[35] + _TMP285*(_dst0306[34] - _dst0306[35]);
    _TMP287 = float((_f0306.x >= 3.33333343E-01));
    _TMP288 = _TMP286 + _TMP287*(_dst0306[33] - _TMP286);
    _TMP289 = float((_f0306.x >= 6.66666687E-01));
    _TMP290 = _dst0306[32] + _TMP289*(_dst0306[31] - _dst0306[32]);
    _TMP291 = float((_f0306.x >= 8.33333313E-01));
    _TMP292 = _TMP290 + _TMP291*(_dst0306[30] - _TMP290);
    _TMP293 = float((_f0306.x >= 5.00000000E-01));
    _TMP294 = _TMP288 + _TMP293*(_TMP292 - _TMP288);
    _TMP295 = float((_f0306.y >= 8.33333313E-01));
    _TMP296 = _TMP284 + _TMP295*(_TMP294 - _TMP284);
    _TMP297 = float((_f0306.y >= 5.00000000E-01));
    _res0306 = _TMP262 + _TMP297*(_TMP296 - _TMP262);
    _ret_0 = vec4(_res0306.x, _res0306.y, _res0306.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
