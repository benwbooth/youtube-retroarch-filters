// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-lottes.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic hardScan
//semantic hardPix
//semantic warpX
//semantic warpY
//semantic maskDark
//semantic maskLight
//semantic scaleInLinearGamma
//semantic shadowMask
//semantic brightboost
//semantic hardBloomScan
//semantic hardBloomPix
//semantic bloomAmount
//semantic shape
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size10 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size1 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float hardScan :  : _hardScan : -1 : 1
//var float hardPix :  : _hardPix : -1 : 1
//var float warpX :  : _warpX : -1 : 1
//var float warpY :  : _warpY : -1 : 1
//var float maskDark :  : _maskDark : -1 : 1
//var float maskLight :  : _maskLight : -1 : 1
//var float scaleInLinearGamma :  : _scaleInLinearGamma : -1 : 1
//var float shadowMask :  : _shadowMask : -1 : 1
//var float brightboost :  : _brightboost : -1 : 1
//var float hardBloomScan :  : _hardBloomScan : -1 : 1
//var float hardBloomPix :  : _hardBloomPix : -1 : 1
//var float bloomAmount :  : _bloomAmount : -1 : 1
//var float shape :  : _shape : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size1;
    vec2 _texture_size10;
    vec2 _output_size1;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size2;
    vec2 _texture_size11;
    vec2 _output_size2;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size3;
    vec2 _texture_size12;
    vec2 _output_size3;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP15;
float _TMP16;
vec2 _TMP2;
float _TMP6;
float _TMP5;
vec3 _TMP1;
float _TMP21;
float _TMP20;
vec2 _TMP14;
vec2 _TMP19;
vec2 _TMP11;
vec4 _TMP18;
float _TMP25;
vec2 _TMP17;
vec2 _TMP13;
vec2 _TMP12;
vec2 _TMP10;
vec2 _TMP0;
uniform input _IN1;
vec2 _pos0045;
vec3 _outColor0045;
vec2 _pos0047;
vec3 _a0049;
vec3 _b0049;
vec3 _c0049;
vec2 _pos0053;
vec2 _x0055;
vec3 _TMP58;
vec3 _c0059;
bool _TMP60;
float _TMP61;
bool _TMP63;
float _x0065;
float _TMP66;
bool _TMP68;
float _x0070;
float _TMP71;
bool _TMP73;
float _x0075;
vec2 _pos0077;
vec2 _x0079;
vec3 _TMP82;
vec3 _c0083;
bool _TMP84;
float _TMP85;
bool _TMP87;
float _x0089;
float _TMP90;
bool _TMP92;
float _x0094;
float _TMP95;
bool _TMP97;
float _x0099;
vec2 _pos0101;
vec2 _x0103;
vec3 _TMP106;
vec3 _c0107;
bool _TMP108;
float _TMP109;
bool _TMP111;
float _x0113;
float _TMP114;
bool _TMP116;
float _x0118;
float _TMP119;
bool _TMP121;
float _x0123;
vec2 _pos0125;
float _TMP128;
float _pos0129;
float _x0135;
float _TMP136;
float _x0143;
float _TMP144;
float _pos0145;
float _x0151;
vec2 _pos0155;
vec2 _x0157;
vec3 _TMP160;
vec3 _c0161;
bool _TMP162;
float _TMP163;
bool _TMP165;
float _x0167;
float _TMP168;
bool _TMP170;
float _x0172;
float _TMP173;
bool _TMP175;
float _x0177;
vec2 _pos0179;
vec2 _x0181;
vec3 _TMP184;
vec3 _c0185;
bool _TMP186;
float _TMP187;
bool _TMP189;
float _x0191;
float _TMP192;
bool _TMP194;
float _x0196;
float _TMP197;
bool _TMP199;
float _x0201;
vec2 _pos0203;
vec2 _x0205;
vec3 _TMP208;
vec3 _c0209;
bool _TMP210;
float _TMP211;
bool _TMP213;
float _x0215;
float _TMP216;
bool _TMP218;
float _x0220;
float _TMP221;
bool _TMP223;
float _x0225;
vec2 _pos0227;
vec2 _x0229;
vec3 _TMP232;
vec3 _c0233;
bool _TMP234;
float _TMP235;
bool _TMP237;
float _x0239;
float _TMP240;
bool _TMP242;
float _x0244;
float _TMP245;
bool _TMP247;
float _x0249;
vec2 _pos0251;
vec2 _x0253;
vec3 _TMP256;
vec3 _c0257;
bool _TMP258;
float _TMP259;
bool _TMP261;
float _x0263;
float _TMP264;
bool _TMP266;
float _x0268;
float _TMP269;
bool _TMP271;
float _x0273;
vec2 _pos0275;
float _TMP278;
float _pos0279;
float _x0285;
float _TMP286;
float _pos0287;
float _x0293;
float _TMP294;
float _x0301;
float _TMP302;
float _pos0303;
float _x0309;
float _TMP310;
float _pos0311;
float _x0317;
vec2 _pos0321;
vec2 _x0323;
vec3 _TMP326;
vec3 _c0327;
bool _TMP328;
float _TMP329;
bool _TMP331;
float _x0333;
float _TMP334;
bool _TMP336;
float _x0338;
float _TMP339;
bool _TMP341;
float _x0343;
vec2 _pos0345;
vec2 _x0347;
vec3 _TMP350;
vec3 _c0351;
bool _TMP352;
float _TMP353;
bool _TMP355;
float _x0357;
float _TMP358;
bool _TMP360;
float _x0362;
float _TMP363;
bool _TMP365;
float _x0367;
vec2 _pos0369;
vec2 _x0371;
vec3 _TMP374;
vec3 _c0375;
bool _TMP376;
float _TMP377;
bool _TMP379;
float _x0381;
float _TMP382;
bool _TMP384;
float _x0386;
float _TMP387;
bool _TMP389;
float _x0391;
vec2 _pos0393;
float _TMP396;
float _pos0397;
float _x0403;
float _TMP404;
float _x0411;
float _TMP412;
float _pos0413;
float _x0419;
vec2 _pos0423;
float _TMP426;
float _pos0427;
float _x0433;
vec2 _pos0437;
float _TMP440;
float _x0447;
vec2 _pos0451;
float _TMP454;
float _pos0455;
float _x0461;
vec3 _a0463;
vec3 _b0463;
vec3 _c0463;
vec3 _d0463;
vec3 _e0463;
vec2 _pos0467;
vec2 _x0469;
vec3 _TMP472;
vec3 _c0473;
bool _TMP474;
float _TMP475;
bool _TMP477;
float _x0479;
float _TMP480;
bool _TMP482;
float _x0484;
float _TMP485;
bool _TMP487;
float _x0489;
vec2 _pos0491;
vec2 _x0493;
vec3 _TMP496;
vec3 _c0497;
bool _TMP498;
float _TMP499;
bool _TMP501;
float _x0503;
float _TMP504;
bool _TMP506;
float _x0508;
float _TMP509;
bool _TMP511;
float _x0513;
vec2 _pos0515;
vec2 _x0517;
vec3 _TMP520;
vec3 _c0521;
bool _TMP522;
float _TMP523;
bool _TMP525;
float _x0527;
float _TMP528;
bool _TMP530;
float _x0532;
float _TMP533;
bool _TMP535;
float _x0537;
vec2 _pos0539;
vec2 _x0541;
vec3 _TMP544;
vec3 _c0545;
bool _TMP546;
float _TMP547;
bool _TMP549;
float _x0551;
float _TMP552;
bool _TMP554;
float _x0556;
float _TMP557;
bool _TMP559;
float _x0561;
vec2 _pos0563;
vec2 _x0565;
vec3 _TMP568;
vec3 _c0569;
bool _TMP570;
float _TMP571;
bool _TMP573;
float _x0575;
float _TMP576;
bool _TMP578;
float _x0580;
float _TMP581;
bool _TMP583;
float _x0585;
vec2 _pos0587;
float _TMP590;
float _pos0591;
float _x0597;
float _TMP598;
float _pos0599;
float _x0605;
float _TMP606;
float _x0613;
float _TMP614;
float _pos0615;
float _x0621;
float _TMP622;
float _pos0623;
float _x0629;
vec2 _pos0633;
vec2 _x0635;
vec3 _TMP638;
vec3 _c0639;
bool _TMP640;
float _TMP641;
bool _TMP643;
float _x0645;
float _TMP646;
bool _TMP648;
float _x0650;
float _TMP651;
bool _TMP653;
float _x0655;
vec2 _pos0657;
vec2 _x0659;
vec3 _TMP662;
vec3 _c0663;
bool _TMP664;
float _TMP665;
bool _TMP667;
float _x0669;
float _TMP670;
bool _TMP672;
float _x0674;
float _TMP675;
bool _TMP677;
float _x0679;
vec2 _pos0681;
vec2 _x0683;
vec3 _TMP686;
vec3 _c0687;
bool _TMP688;
float _TMP689;
bool _TMP691;
float _x0693;
float _TMP694;
bool _TMP696;
float _x0698;
float _TMP699;
bool _TMP701;
float _x0703;
vec2 _pos0705;
vec2 _x0707;
vec3 _TMP710;
vec3 _c0711;
bool _TMP712;
float _TMP713;
bool _TMP715;
float _x0717;
float _TMP718;
bool _TMP720;
float _x0722;
float _TMP723;
bool _TMP725;
float _x0727;
vec2 _pos0729;
vec2 _x0731;
vec3 _TMP734;
vec3 _c0735;
bool _TMP736;
float _TMP737;
bool _TMP739;
float _x0741;
float _TMP742;
bool _TMP744;
float _x0746;
float _TMP747;
bool _TMP749;
float _x0751;
vec2 _pos0753;
vec2 _x0755;
vec3 _TMP758;
vec3 _c0759;
bool _TMP760;
float _TMP761;
bool _TMP763;
float _x0765;
float _TMP766;
bool _TMP768;
float _x0770;
float _TMP771;
bool _TMP773;
float _x0775;
vec2 _pos0777;
vec2 _x0779;
vec3 _TMP782;
vec3 _c0783;
bool _TMP784;
float _TMP785;
bool _TMP787;
float _x0789;
float _TMP790;
bool _TMP792;
float _x0794;
float _TMP795;
bool _TMP797;
float _x0799;
vec2 _pos0801;
float _TMP804;
float _pos0805;
float _x0811;
float _TMP812;
float _pos0813;
float _x0819;
float _TMP820;
float _pos0821;
float _x0827;
float _TMP828;
float _x0835;
float _TMP836;
float _pos0837;
float _x0843;
float _TMP844;
float _pos0845;
float _x0851;
float _TMP852;
float _pos0853;
float _x0859;
vec2 _pos0863;
vec2 _x0865;
vec3 _TMP868;
vec3 _c0869;
bool _TMP870;
float _TMP871;
bool _TMP873;
float _x0875;
float _TMP876;
bool _TMP878;
float _x0880;
float _TMP881;
bool _TMP883;
float _x0885;
vec2 _pos0887;
vec2 _x0889;
vec3 _TMP892;
vec3 _c0893;
bool _TMP894;
float _TMP895;
bool _TMP897;
float _x0899;
float _TMP900;
bool _TMP902;
float _x0904;
float _TMP905;
bool _TMP907;
float _x0909;
vec2 _pos0911;
vec2 _x0913;
vec3 _TMP916;
vec3 _c0917;
bool _TMP918;
float _TMP919;
bool _TMP921;
float _x0923;
float _TMP924;
bool _TMP926;
float _x0928;
float _TMP929;
bool _TMP931;
float _x0933;
vec2 _pos0935;
vec2 _x0937;
vec3 _TMP940;
vec3 _c0941;
bool _TMP942;
float _TMP943;
bool _TMP945;
float _x0947;
float _TMP948;
bool _TMP950;
float _x0952;
float _TMP953;
bool _TMP955;
float _x0957;
vec2 _pos0959;
vec2 _x0961;
vec3 _TMP964;
vec3 _c0965;
bool _TMP966;
float _TMP967;
bool _TMP969;
float _x0971;
float _TMP972;
bool _TMP974;
float _x0976;
float _TMP977;
bool _TMP979;
float _x0981;
vec2 _pos0983;
vec2 _x0985;
vec3 _TMP988;
vec3 _c0989;
bool _TMP990;
float _TMP991;
bool _TMP993;
float _x0995;
float _TMP996;
bool _TMP998;
float _x1000;
float _TMP1001;
bool _TMP1003;
float _x1005;
vec2 _pos1007;
vec2 _x1009;
vec3 _TMP1012;
vec3 _c1013;
bool _TMP1014;
float _TMP1015;
bool _TMP1017;
float _x1019;
float _TMP1020;
bool _TMP1022;
float _x1024;
float _TMP1025;
bool _TMP1027;
float _x1029;
vec2 _pos1031;
float _TMP1034;
float _pos1035;
float _x1041;
float _TMP1042;
float _pos1043;
float _x1049;
float _TMP1050;
float _pos1051;
float _x1057;
float _TMP1058;
float _x1065;
float _TMP1066;
float _pos1067;
float _x1073;
float _TMP1074;
float _pos1075;
float _x1081;
float _TMP1082;
float _pos1083;
float _x1089;
vec2 _pos1093;
vec2 _x1095;
vec3 _TMP1098;
vec3 _c1099;
bool _TMP1100;
float _TMP1101;
bool _TMP1103;
float _x1105;
float _TMP1106;
bool _TMP1108;
float _x1110;
float _TMP1111;
bool _TMP1113;
float _x1115;
vec2 _pos1117;
vec2 _x1119;
vec3 _TMP1122;
vec3 _c1123;
bool _TMP1124;
float _TMP1125;
bool _TMP1127;
float _x1129;
float _TMP1130;
bool _TMP1132;
float _x1134;
float _TMP1135;
bool _TMP1137;
float _x1139;
vec2 _pos1141;
vec2 _x1143;
vec3 _TMP1146;
vec3 _c1147;
bool _TMP1148;
float _TMP1149;
bool _TMP1151;
float _x1153;
float _TMP1154;
bool _TMP1156;
float _x1158;
float _TMP1159;
bool _TMP1161;
float _x1163;
vec2 _pos1165;
vec2 _x1167;
vec3 _TMP1170;
vec3 _c1171;
bool _TMP1172;
float _TMP1173;
bool _TMP1175;
float _x1177;
float _TMP1178;
bool _TMP1180;
float _x1182;
float _TMP1183;
bool _TMP1185;
float _x1187;
vec2 _pos1189;
vec2 _x1191;
vec3 _TMP1194;
vec3 _c1195;
bool _TMP1196;
float _TMP1197;
bool _TMP1199;
float _x1201;
float _TMP1202;
bool _TMP1204;
float _x1206;
float _TMP1207;
bool _TMP1209;
float _x1211;
vec2 _pos1213;
vec2 _x1215;
vec3 _TMP1218;
vec3 _c1219;
bool _TMP1220;
float _TMP1221;
bool _TMP1223;
float _x1225;
float _TMP1226;
bool _TMP1228;
float _x1230;
float _TMP1231;
bool _TMP1233;
float _x1235;
vec2 _pos1237;
vec2 _x1239;
vec3 _TMP1242;
vec3 _c1243;
bool _TMP1244;
float _TMP1245;
bool _TMP1247;
float _x1249;
float _TMP1250;
bool _TMP1252;
float _x1254;
float _TMP1255;
bool _TMP1257;
float _x1259;
vec2 _pos1261;
float _TMP1264;
float _pos1265;
float _x1271;
float _TMP1272;
float _pos1273;
float _x1279;
float _TMP1280;
float _pos1281;
float _x1287;
float _TMP1288;
float _x1295;
float _TMP1296;
float _pos1297;
float _x1303;
float _TMP1304;
float _pos1305;
float _x1311;
float _TMP1312;
float _pos1313;
float _x1319;
vec2 _pos1323;
vec2 _x1325;
vec3 _TMP1328;
vec3 _c1329;
bool _TMP1330;
float _TMP1331;
bool _TMP1333;
float _x1335;
float _TMP1336;
bool _TMP1338;
float _x1340;
float _TMP1341;
bool _TMP1343;
float _x1345;
vec2 _pos1347;
vec2 _x1349;
vec3 _TMP1352;
vec3 _c1353;
bool _TMP1354;
float _TMP1355;
bool _TMP1357;
float _x1359;
float _TMP1360;
bool _TMP1362;
float _x1364;
float _TMP1365;
bool _TMP1367;
float _x1369;
vec2 _pos1371;
vec2 _x1373;
vec3 _TMP1376;
vec3 _c1377;
bool _TMP1378;
float _TMP1379;
bool _TMP1381;
float _x1383;
float _TMP1384;
bool _TMP1386;
float _x1388;
float _TMP1389;
bool _TMP1391;
float _x1393;
vec2 _pos1395;
vec2 _x1397;
vec3 _TMP1400;
vec3 _c1401;
bool _TMP1402;
float _TMP1403;
bool _TMP1405;
float _x1407;
float _TMP1408;
bool _TMP1410;
float _x1412;
float _TMP1413;
bool _TMP1415;
float _x1417;
vec2 _pos1419;
vec2 _x1421;
vec3 _TMP1424;
vec3 _c1425;
bool _TMP1426;
float _TMP1427;
bool _TMP1429;
float _x1431;
float _TMP1432;
bool _TMP1434;
float _x1436;
float _TMP1437;
bool _TMP1439;
float _x1441;
vec2 _pos1443;
float _TMP1446;
float _pos1447;
float _x1453;
float _TMP1454;
float _pos1455;
float _x1461;
float _TMP1462;
float _x1469;
float _TMP1470;
float _pos1471;
float _x1477;
float _TMP1478;
float _pos1479;
float _x1485;
vec2 _pos1489;
float _TMP1492;
float _pos1493;
float _x1499;
vec2 _pos1503;
float _TMP1506;
float _pos1507;
float _x1513;
vec2 _pos1517;
float _TMP1520;
float _x1527;
vec2 _pos1531;
float _TMP1534;
float _pos1535;
float _x1541;
vec2 _pos1545;
float _TMP1548;
float _pos1549;
float _x1555;
vec2 _x1557;
vec3 _mask1559;
float _mask_line11559;
float _odd11559;
vec2 _pos1559;
float _x1561;
float _x1563;
float _x1565;
float _x1567;
float _x1569;
vec2 _x1571;
float _x1573;
vec3 _TMP1574;
bool _TMP1576;
float _TMP1577;
bool _TMP1579;
float _TMP1582;
bool _TMP1584;
float _TMP1587;
bool _TMP1589;
uniform float _hardScan;
uniform float _hardPix;
uniform float _warpX;
uniform float _warpY;
uniform float _maskDark;
uniform float _maskLight;
uniform float _scaleInLinearGamma;
uniform float _shadowMask;
uniform float _brightboost;
uniform float _hardBloomScan;
uniform float _hardBloomPix;
uniform float _bloomAmount;
uniform float _shape;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _pos0047 = gl_TexCoord[0].xy*(_IN1._texture_size10.xy/_IN1._video_size1.xy);
    _pos0047 = _pos0047*2.00000000E+00 - 1.00000000E+00;
    _pos0047 = _pos0047*vec2(1.00000000E+00 + _pos0047.y*_pos0047.y*_warpX, 1.00000000E+00 + _pos0047.x*_pos0047.x*_warpY);
    _TMP0 = _pos0047*5.00000000E-01 + 5.00000000E-01;
    _pos0045 = _TMP0*(_IN1._video_size1.xy/_IN1._texture_size10.xy);
    _x0055 = _pos0045*_IN1._texture_size10.xy + vec2( -1.00000000E+00, -1.00000000E+00);
    _TMP17 = floor(_x0055);
    _pos0053 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0053.xy);
    _c0059 = _brightboost*_TMP18.xyz;
    _TMP60 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP58 = _c0059;
        _TMP60 = false;
    } // end if
    if (_TMP60) { // if begin
        _TMP63 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP61 = _c0059.x;
            _TMP63 = false;
        } // end if
        if (_TMP63) { // if begin
            if (_c0059.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0059.x/1.29200001E+01;
            } else {
                _x0065 = (_c0059.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0065, 2.40000010E+00);
            } // end if
            _TMP61 = _TMP25;
        } // end if
        _TMP68 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP66 = _c0059.y;
            _TMP68 = false;
        } // end if
        if (_TMP68) { // if begin
            if (_c0059.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0059.y/1.29200001E+01;
            } else {
                _x0070 = (_c0059.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0070, 2.40000010E+00);
            } // end if
            _TMP66 = _TMP25;
        } // end if
        _TMP73 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP71 = _c0059.z;
            _TMP73 = false;
        } // end if
        if (_TMP73) { // if begin
            if (_c0059.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0059.z/1.29200001E+01;
            } else {
                _x0075 = (_c0059.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0075, 2.40000010E+00);
            } // end if
            _TMP71 = _TMP25;
        } // end if
        _TMP58 = vec3(_TMP61, _TMP66, _TMP71);
    } // end if
    _x0079 = _pos0045*_IN1._texture_size10.xy + vec2( 0.00000000E+00, -1.00000000E+00);
    _TMP17 = floor(_x0079);
    _pos0077 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0077.xy);
    _c0083 = _brightboost*_TMP18.xyz;
    _TMP84 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP82 = _c0083;
        _TMP84 = false;
    } // end if
    if (_TMP84) { // if begin
        _TMP87 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP85 = _c0083.x;
            _TMP87 = false;
        } // end if
        if (_TMP87) { // if begin
            if (_c0083.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0083.x/1.29200001E+01;
            } else {
                _x0089 = (_c0083.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0089, 2.40000010E+00);
            } // end if
            _TMP85 = _TMP25;
        } // end if
        _TMP92 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP90 = _c0083.y;
            _TMP92 = false;
        } // end if
        if (_TMP92) { // if begin
            if (_c0083.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0083.y/1.29200001E+01;
            } else {
                _x0094 = (_c0083.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0094, 2.40000010E+00);
            } // end if
            _TMP90 = _TMP25;
        } // end if
        _TMP97 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP95 = _c0083.z;
            _TMP97 = false;
        } // end if
        if (_TMP97) { // if begin
            if (_c0083.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0083.z/1.29200001E+01;
            } else {
                _x0099 = (_c0083.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0099, 2.40000010E+00);
            } // end if
            _TMP95 = _TMP25;
        } // end if
        _TMP82 = vec3(_TMP85, _TMP90, _TMP95);
    } // end if
    _x0103 = _pos0045*_IN1._texture_size10.xy + vec2( 1.00000000E+00, -1.00000000E+00);
    _TMP17 = floor(_x0103);
    _pos0101 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0101.xy);
    _c0107 = _brightboost*_TMP18.xyz;
    _TMP108 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP106 = _c0107;
        _TMP108 = false;
    } // end if
    if (_TMP108) { // if begin
        _TMP111 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP109 = _c0107.x;
            _TMP111 = false;
        } // end if
        if (_TMP111) { // if begin
            if (_c0107.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0107.x/1.29200001E+01;
            } else {
                _x0113 = (_c0107.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0113, 2.40000010E+00);
            } // end if
            _TMP109 = _TMP25;
        } // end if
        _TMP116 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP114 = _c0107.y;
            _TMP116 = false;
        } // end if
        if (_TMP116) { // if begin
            if (_c0107.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0107.y/1.29200001E+01;
            } else {
                _x0118 = (_c0107.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0118, 2.40000010E+00);
            } // end if
            _TMP114 = _TMP25;
        } // end if
        _TMP121 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP119 = _c0107.z;
            _TMP121 = false;
        } // end if
        if (_TMP121) { // if begin
            if (_c0107.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0107.z/1.29200001E+01;
            } else {
                _x0123 = (_c0107.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0123, 2.40000010E+00);
            } // end if
            _TMP119 = _TMP25;
        } // end if
        _TMP106 = vec3(_TMP109, _TMP114, _TMP119);
    } // end if
    _pos0125 = _pos0045*_IN1._texture_size10.xy;
    _TMP19 = floor(_pos0125);
    _TMP10 = -((_pos0125 - _TMP19) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos0129 = _TMP10.x - 1.00000000E+00;
    _TMP20 = abs(_pos0129);
    _TMP21 = pow(_TMP20, _shape);
    _x0135 = _hardPix*_TMP21;
    _TMP128 = exp2(_x0135);
    _TMP20 = abs(_TMP10.x);
    _TMP21 = pow(_TMP20, _shape);
    _x0143 = _hardPix*_TMP21;
    _TMP136 = exp2(_x0143);
    _pos0145 = _TMP10.x + 1.00000000E+00;
    _TMP20 = abs(_pos0145);
    _TMP21 = pow(_TMP20, _shape);
    _x0151 = _hardPix*_TMP21;
    _TMP144 = exp2(_x0151);
    _a0049 = (_TMP58*_TMP128 + _TMP82*_TMP136 + _TMP106*_TMP144)/(_TMP128 + _TMP136 + _TMP144);
    _x0157 = _pos0045*_IN1._texture_size10.xy + vec2( -2.00000000E+00, 0.00000000E+00);
    _TMP17 = floor(_x0157);
    _pos0155 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0155.xy);
    _c0161 = _brightboost*_TMP18.xyz;
    _TMP162 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP160 = _c0161;
        _TMP162 = false;
    } // end if
    if (_TMP162) { // if begin
        _TMP165 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP163 = _c0161.x;
            _TMP165 = false;
        } // end if
        if (_TMP165) { // if begin
            if (_c0161.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0161.x/1.29200001E+01;
            } else {
                _x0167 = (_c0161.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0167, 2.40000010E+00);
            } // end if
            _TMP163 = _TMP25;
        } // end if
        _TMP170 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP168 = _c0161.y;
            _TMP170 = false;
        } // end if
        if (_TMP170) { // if begin
            if (_c0161.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0161.y/1.29200001E+01;
            } else {
                _x0172 = (_c0161.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0172, 2.40000010E+00);
            } // end if
            _TMP168 = _TMP25;
        } // end if
        _TMP175 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP173 = _c0161.z;
            _TMP175 = false;
        } // end if
        if (_TMP175) { // if begin
            if (_c0161.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0161.z/1.29200001E+01;
            } else {
                _x0177 = (_c0161.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0177, 2.40000010E+00);
            } // end if
            _TMP173 = _TMP25;
        } // end if
        _TMP160 = vec3(_TMP163, _TMP168, _TMP173);
    } // end if
    _x0181 = _pos0045*_IN1._texture_size10.xy + vec2( -1.00000000E+00, 0.00000000E+00);
    _TMP17 = floor(_x0181);
    _pos0179 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0179.xy);
    _c0185 = _brightboost*_TMP18.xyz;
    _TMP186 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP184 = _c0185;
        _TMP186 = false;
    } // end if
    if (_TMP186) { // if begin
        _TMP189 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP187 = _c0185.x;
            _TMP189 = false;
        } // end if
        if (_TMP189) { // if begin
            if (_c0185.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0185.x/1.29200001E+01;
            } else {
                _x0191 = (_c0185.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0191, 2.40000010E+00);
            } // end if
            _TMP187 = _TMP25;
        } // end if
        _TMP194 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP192 = _c0185.y;
            _TMP194 = false;
        } // end if
        if (_TMP194) { // if begin
            if (_c0185.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0185.y/1.29200001E+01;
            } else {
                _x0196 = (_c0185.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0196, 2.40000010E+00);
            } // end if
            _TMP192 = _TMP25;
        } // end if
        _TMP199 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP197 = _c0185.z;
            _TMP199 = false;
        } // end if
        if (_TMP199) { // if begin
            if (_c0185.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0185.z/1.29200001E+01;
            } else {
                _x0201 = (_c0185.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0201, 2.40000010E+00);
            } // end if
            _TMP197 = _TMP25;
        } // end if
        _TMP184 = vec3(_TMP187, _TMP192, _TMP197);
    } // end if
    _x0205 = _pos0045*_IN1._texture_size10.xy;
    _TMP17 = floor(_x0205);
    _pos0203 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0203.xy);
    _c0209 = _brightboost*_TMP18.xyz;
    _TMP210 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP208 = _c0209;
        _TMP210 = false;
    } // end if
    if (_TMP210) { // if begin
        _TMP213 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP211 = _c0209.x;
            _TMP213 = false;
        } // end if
        if (_TMP213) { // if begin
            if (_c0209.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0209.x/1.29200001E+01;
            } else {
                _x0215 = (_c0209.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0215, 2.40000010E+00);
            } // end if
            _TMP211 = _TMP25;
        } // end if
        _TMP218 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP216 = _c0209.y;
            _TMP218 = false;
        } // end if
        if (_TMP218) { // if begin
            if (_c0209.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0209.y/1.29200001E+01;
            } else {
                _x0220 = (_c0209.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0220, 2.40000010E+00);
            } // end if
            _TMP216 = _TMP25;
        } // end if
        _TMP223 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP221 = _c0209.z;
            _TMP223 = false;
        } // end if
        if (_TMP223) { // if begin
            if (_c0209.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0209.z/1.29200001E+01;
            } else {
                _x0225 = (_c0209.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0225, 2.40000010E+00);
            } // end if
            _TMP221 = _TMP25;
        } // end if
        _TMP208 = vec3(_TMP211, _TMP216, _TMP221);
    } // end if
    _x0229 = _pos0045*_IN1._texture_size10.xy + vec2( 1.00000000E+00, 0.00000000E+00);
    _TMP17 = floor(_x0229);
    _pos0227 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0227.xy);
    _c0233 = _brightboost*_TMP18.xyz;
    _TMP234 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP232 = _c0233;
        _TMP234 = false;
    } // end if
    if (_TMP234) { // if begin
        _TMP237 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP235 = _c0233.x;
            _TMP237 = false;
        } // end if
        if (_TMP237) { // if begin
            if (_c0233.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0233.x/1.29200001E+01;
            } else {
                _x0239 = (_c0233.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0239, 2.40000010E+00);
            } // end if
            _TMP235 = _TMP25;
        } // end if
        _TMP242 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP240 = _c0233.y;
            _TMP242 = false;
        } // end if
        if (_TMP242) { // if begin
            if (_c0233.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0233.y/1.29200001E+01;
            } else {
                _x0244 = (_c0233.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0244, 2.40000010E+00);
            } // end if
            _TMP240 = _TMP25;
        } // end if
        _TMP247 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP245 = _c0233.z;
            _TMP247 = false;
        } // end if
        if (_TMP247) { // if begin
            if (_c0233.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0233.z/1.29200001E+01;
            } else {
                _x0249 = (_c0233.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0249, 2.40000010E+00);
            } // end if
            _TMP245 = _TMP25;
        } // end if
        _TMP232 = vec3(_TMP235, _TMP240, _TMP245);
    } // end if
    _x0253 = _pos0045*_IN1._texture_size10.xy + vec2( 2.00000000E+00, 0.00000000E+00);
    _TMP17 = floor(_x0253);
    _pos0251 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0251.xy);
    _c0257 = _brightboost*_TMP18.xyz;
    _TMP258 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP256 = _c0257;
        _TMP258 = false;
    } // end if
    if (_TMP258) { // if begin
        _TMP261 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP259 = _c0257.x;
            _TMP261 = false;
        } // end if
        if (_TMP261) { // if begin
            if (_c0257.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0257.x/1.29200001E+01;
            } else {
                _x0263 = (_c0257.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0263, 2.40000010E+00);
            } // end if
            _TMP259 = _TMP25;
        } // end if
        _TMP266 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP264 = _c0257.y;
            _TMP266 = false;
        } // end if
        if (_TMP266) { // if begin
            if (_c0257.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0257.y/1.29200001E+01;
            } else {
                _x0268 = (_c0257.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0268, 2.40000010E+00);
            } // end if
            _TMP264 = _TMP25;
        } // end if
        _TMP271 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP269 = _c0257.z;
            _TMP271 = false;
        } // end if
        if (_TMP271) { // if begin
            if (_c0257.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0257.z/1.29200001E+01;
            } else {
                _x0273 = (_c0257.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0273, 2.40000010E+00);
            } // end if
            _TMP269 = _TMP25;
        } // end if
        _TMP256 = vec3(_TMP259, _TMP264, _TMP269);
    } // end if
    _pos0275 = _pos0045*_IN1._texture_size10.xy;
    _TMP19 = floor(_pos0275);
    _TMP11 = -((_pos0275 - _TMP19) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos0279 = _TMP11.x - 2.00000000E+00;
    _TMP20 = abs(_pos0279);
    _TMP21 = pow(_TMP20, _shape);
    _x0285 = _hardPix*_TMP21;
    _TMP278 = exp2(_x0285);
    _pos0287 = _TMP11.x - 1.00000000E+00;
    _TMP20 = abs(_pos0287);
    _TMP21 = pow(_TMP20, _shape);
    _x0293 = _hardPix*_TMP21;
    _TMP286 = exp2(_x0293);
    _TMP20 = abs(_TMP11.x);
    _TMP21 = pow(_TMP20, _shape);
    _x0301 = _hardPix*_TMP21;
    _TMP294 = exp2(_x0301);
    _pos0303 = _TMP11.x + 1.00000000E+00;
    _TMP20 = abs(_pos0303);
    _TMP21 = pow(_TMP20, _shape);
    _x0309 = _hardPix*_TMP21;
    _TMP302 = exp2(_x0309);
    _pos0311 = _TMP11.x + 2.00000000E+00;
    _TMP20 = abs(_pos0311);
    _TMP21 = pow(_TMP20, _shape);
    _x0317 = _hardPix*_TMP21;
    _TMP310 = exp2(_x0317);
    _b0049 = (_TMP160*_TMP278 + _TMP184*_TMP286 + _TMP208*_TMP294 + _TMP232*_TMP302 + _TMP256*_TMP310)/(_TMP278 + _TMP286 + _TMP294 + _TMP302 + _TMP310);
    _x0323 = _pos0045*_IN1._texture_size10.xy + vec2( -1.00000000E+00, 1.00000000E+00);
    _TMP17 = floor(_x0323);
    _pos0321 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0321.xy);
    _c0327 = _brightboost*_TMP18.xyz;
    _TMP328 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP326 = _c0327;
        _TMP328 = false;
    } // end if
    if (_TMP328) { // if begin
        _TMP331 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP329 = _c0327.x;
            _TMP331 = false;
        } // end if
        if (_TMP331) { // if begin
            if (_c0327.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0327.x/1.29200001E+01;
            } else {
                _x0333 = (_c0327.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0333, 2.40000010E+00);
            } // end if
            _TMP329 = _TMP25;
        } // end if
        _TMP336 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP334 = _c0327.y;
            _TMP336 = false;
        } // end if
        if (_TMP336) { // if begin
            if (_c0327.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0327.y/1.29200001E+01;
            } else {
                _x0338 = (_c0327.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0338, 2.40000010E+00);
            } // end if
            _TMP334 = _TMP25;
        } // end if
        _TMP341 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP339 = _c0327.z;
            _TMP341 = false;
        } // end if
        if (_TMP341) { // if begin
            if (_c0327.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0327.z/1.29200001E+01;
            } else {
                _x0343 = (_c0327.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0343, 2.40000010E+00);
            } // end if
            _TMP339 = _TMP25;
        } // end if
        _TMP326 = vec3(_TMP329, _TMP334, _TMP339);
    } // end if
    _x0347 = _pos0045*_IN1._texture_size10.xy + vec2( 0.00000000E+00, 1.00000000E+00);
    _TMP17 = floor(_x0347);
    _pos0345 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0345.xy);
    _c0351 = _brightboost*_TMP18.xyz;
    _TMP352 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP350 = _c0351;
        _TMP352 = false;
    } // end if
    if (_TMP352) { // if begin
        _TMP355 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP353 = _c0351.x;
            _TMP355 = false;
        } // end if
        if (_TMP355) { // if begin
            if (_c0351.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0351.x/1.29200001E+01;
            } else {
                _x0357 = (_c0351.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0357, 2.40000010E+00);
            } // end if
            _TMP353 = _TMP25;
        } // end if
        _TMP360 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP358 = _c0351.y;
            _TMP360 = false;
        } // end if
        if (_TMP360) { // if begin
            if (_c0351.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0351.y/1.29200001E+01;
            } else {
                _x0362 = (_c0351.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0362, 2.40000010E+00);
            } // end if
            _TMP358 = _TMP25;
        } // end if
        _TMP365 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP363 = _c0351.z;
            _TMP365 = false;
        } // end if
        if (_TMP365) { // if begin
            if (_c0351.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0351.z/1.29200001E+01;
            } else {
                _x0367 = (_c0351.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0367, 2.40000010E+00);
            } // end if
            _TMP363 = _TMP25;
        } // end if
        _TMP350 = vec3(_TMP353, _TMP358, _TMP363);
    } // end if
    _x0371 = _pos0045*_IN1._texture_size10.xy + vec2( 1.00000000E+00, 1.00000000E+00);
    _TMP17 = floor(_x0371);
    _pos0369 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0369.xy);
    _c0375 = _brightboost*_TMP18.xyz;
    _TMP376 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP374 = _c0375;
        _TMP376 = false;
    } // end if
    if (_TMP376) { // if begin
        _TMP379 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP377 = _c0375.x;
            _TMP379 = false;
        } // end if
        if (_TMP379) { // if begin
            if (_c0375.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0375.x/1.29200001E+01;
            } else {
                _x0381 = (_c0375.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0381, 2.40000010E+00);
            } // end if
            _TMP377 = _TMP25;
        } // end if
        _TMP384 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP382 = _c0375.y;
            _TMP384 = false;
        } // end if
        if (_TMP384) { // if begin
            if (_c0375.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0375.y/1.29200001E+01;
            } else {
                _x0386 = (_c0375.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0386, 2.40000010E+00);
            } // end if
            _TMP382 = _TMP25;
        } // end if
        _TMP389 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP387 = _c0375.z;
            _TMP389 = false;
        } // end if
        if (_TMP389) { // if begin
            if (_c0375.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0375.z/1.29200001E+01;
            } else {
                _x0391 = (_c0375.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0391, 2.40000010E+00);
            } // end if
            _TMP387 = _TMP25;
        } // end if
        _TMP374 = vec3(_TMP377, _TMP382, _TMP387);
    } // end if
    _pos0393 = _pos0045*_IN1._texture_size10.xy;
    _TMP19 = floor(_pos0393);
    _TMP10 = -((_pos0393 - _TMP19) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos0397 = _TMP10.x - 1.00000000E+00;
    _TMP20 = abs(_pos0397);
    _TMP21 = pow(_TMP20, _shape);
    _x0403 = _hardPix*_TMP21;
    _TMP396 = exp2(_x0403);
    _TMP20 = abs(_TMP10.x);
    _TMP21 = pow(_TMP20, _shape);
    _x0411 = _hardPix*_TMP21;
    _TMP404 = exp2(_x0411);
    _pos0413 = _TMP10.x + 1.00000000E+00;
    _TMP20 = abs(_pos0413);
    _TMP21 = pow(_TMP20, _shape);
    _x0419 = _hardPix*_TMP21;
    _TMP412 = exp2(_x0419);
    _c0049 = (_TMP326*_TMP396 + _TMP350*_TMP404 + _TMP374*_TMP412)/(_TMP396 + _TMP404 + _TMP412);
    _pos0423 = _pos0045*_IN1._texture_size10.xy;
    _TMP19 = floor(_pos0423);
    _TMP12 = -((_pos0423 - _TMP19) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos0427 = _TMP12.y + -1.00000000E+00;
    _TMP20 = abs(_pos0427);
    _TMP21 = pow(_TMP20, _shape);
    _x0433 = _hardScan*_TMP21;
    _TMP426 = exp2(_x0433);
    _pos0437 = _pos0045*_IN1._texture_size10.xy;
    _TMP19 = floor(_pos0437);
    _TMP12 = -((_pos0437 - _TMP19) - vec2( 5.00000000E-01, 5.00000000E-01));
    _TMP20 = abs(_TMP12.y);
    _TMP21 = pow(_TMP20, _shape);
    _x0447 = _hardScan*_TMP21;
    _TMP440 = exp2(_x0447);
    _pos0451 = _pos0045*_IN1._texture_size10.xy;
    _TMP19 = floor(_pos0451);
    _TMP12 = -((_pos0451 - _TMP19) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos0455 = _TMP12.y + 1.00000000E+00;
    _TMP20 = abs(_pos0455);
    _TMP21 = pow(_TMP20, _shape);
    _x0461 = _hardScan*_TMP21;
    _TMP454 = exp2(_x0461);
    _outColor0045 = _a0049*_TMP426 + _b0049*_TMP440 + _c0049*_TMP454;
    _x0469 = _pos0045*_IN1._texture_size10.xy + vec2( -2.00000000E+00, -2.00000000E+00);
    _TMP17 = floor(_x0469);
    _pos0467 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0467.xy);
    _c0473 = _brightboost*_TMP18.xyz;
    _TMP474 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP472 = _c0473;
        _TMP474 = false;
    } // end if
    if (_TMP474) { // if begin
        _TMP477 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP475 = _c0473.x;
            _TMP477 = false;
        } // end if
        if (_TMP477) { // if begin
            if (_c0473.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0473.x/1.29200001E+01;
            } else {
                _x0479 = (_c0473.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0479, 2.40000010E+00);
            } // end if
            _TMP475 = _TMP25;
        } // end if
        _TMP482 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP480 = _c0473.y;
            _TMP482 = false;
        } // end if
        if (_TMP482) { // if begin
            if (_c0473.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0473.y/1.29200001E+01;
            } else {
                _x0484 = (_c0473.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0484, 2.40000010E+00);
            } // end if
            _TMP480 = _TMP25;
        } // end if
        _TMP487 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP485 = _c0473.z;
            _TMP487 = false;
        } // end if
        if (_TMP487) { // if begin
            if (_c0473.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0473.z/1.29200001E+01;
            } else {
                _x0489 = (_c0473.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0489, 2.40000010E+00);
            } // end if
            _TMP485 = _TMP25;
        } // end if
        _TMP472 = vec3(_TMP475, _TMP480, _TMP485);
    } // end if
    _x0493 = _pos0045*_IN1._texture_size10.xy + vec2( -1.00000000E+00, -2.00000000E+00);
    _TMP17 = floor(_x0493);
    _pos0491 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0491.xy);
    _c0497 = _brightboost*_TMP18.xyz;
    _TMP498 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP496 = _c0497;
        _TMP498 = false;
    } // end if
    if (_TMP498) { // if begin
        _TMP501 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP499 = _c0497.x;
            _TMP501 = false;
        } // end if
        if (_TMP501) { // if begin
            if (_c0497.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0497.x/1.29200001E+01;
            } else {
                _x0503 = (_c0497.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0503, 2.40000010E+00);
            } // end if
            _TMP499 = _TMP25;
        } // end if
        _TMP506 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP504 = _c0497.y;
            _TMP506 = false;
        } // end if
        if (_TMP506) { // if begin
            if (_c0497.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0497.y/1.29200001E+01;
            } else {
                _x0508 = (_c0497.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0508, 2.40000010E+00);
            } // end if
            _TMP504 = _TMP25;
        } // end if
        _TMP511 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP509 = _c0497.z;
            _TMP511 = false;
        } // end if
        if (_TMP511) { // if begin
            if (_c0497.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0497.z/1.29200001E+01;
            } else {
                _x0513 = (_c0497.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0513, 2.40000010E+00);
            } // end if
            _TMP509 = _TMP25;
        } // end if
        _TMP496 = vec3(_TMP499, _TMP504, _TMP509);
    } // end if
    _x0517 = _pos0045*_IN1._texture_size10.xy + vec2( 0.00000000E+00, -2.00000000E+00);
    _TMP17 = floor(_x0517);
    _pos0515 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0515.xy);
    _c0521 = _brightboost*_TMP18.xyz;
    _TMP522 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP520 = _c0521;
        _TMP522 = false;
    } // end if
    if (_TMP522) { // if begin
        _TMP525 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP523 = _c0521.x;
            _TMP525 = false;
        } // end if
        if (_TMP525) { // if begin
            if (_c0521.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0521.x/1.29200001E+01;
            } else {
                _x0527 = (_c0521.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0527, 2.40000010E+00);
            } // end if
            _TMP523 = _TMP25;
        } // end if
        _TMP530 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP528 = _c0521.y;
            _TMP530 = false;
        } // end if
        if (_TMP530) { // if begin
            if (_c0521.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0521.y/1.29200001E+01;
            } else {
                _x0532 = (_c0521.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0532, 2.40000010E+00);
            } // end if
            _TMP528 = _TMP25;
        } // end if
        _TMP535 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP533 = _c0521.z;
            _TMP535 = false;
        } // end if
        if (_TMP535) { // if begin
            if (_c0521.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0521.z/1.29200001E+01;
            } else {
                _x0537 = (_c0521.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0537, 2.40000010E+00);
            } // end if
            _TMP533 = _TMP25;
        } // end if
        _TMP520 = vec3(_TMP523, _TMP528, _TMP533);
    } // end if
    _x0541 = _pos0045*_IN1._texture_size10.xy + vec2( 1.00000000E+00, -2.00000000E+00);
    _TMP17 = floor(_x0541);
    _pos0539 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0539.xy);
    _c0545 = _brightboost*_TMP18.xyz;
    _TMP546 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP544 = _c0545;
        _TMP546 = false;
    } // end if
    if (_TMP546) { // if begin
        _TMP549 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP547 = _c0545.x;
            _TMP549 = false;
        } // end if
        if (_TMP549) { // if begin
            if (_c0545.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0545.x/1.29200001E+01;
            } else {
                _x0551 = (_c0545.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0551, 2.40000010E+00);
            } // end if
            _TMP547 = _TMP25;
        } // end if
        _TMP554 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP552 = _c0545.y;
            _TMP554 = false;
        } // end if
        if (_TMP554) { // if begin
            if (_c0545.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0545.y/1.29200001E+01;
            } else {
                _x0556 = (_c0545.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0556, 2.40000010E+00);
            } // end if
            _TMP552 = _TMP25;
        } // end if
        _TMP559 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP557 = _c0545.z;
            _TMP559 = false;
        } // end if
        if (_TMP559) { // if begin
            if (_c0545.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0545.z/1.29200001E+01;
            } else {
                _x0561 = (_c0545.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0561, 2.40000010E+00);
            } // end if
            _TMP557 = _TMP25;
        } // end if
        _TMP544 = vec3(_TMP547, _TMP552, _TMP557);
    } // end if
    _x0565 = _pos0045*_IN1._texture_size10.xy + vec2( 2.00000000E+00, -2.00000000E+00);
    _TMP17 = floor(_x0565);
    _pos0563 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0563.xy);
    _c0569 = _brightboost*_TMP18.xyz;
    _TMP570 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP568 = _c0569;
        _TMP570 = false;
    } // end if
    if (_TMP570) { // if begin
        _TMP573 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP571 = _c0569.x;
            _TMP573 = false;
        } // end if
        if (_TMP573) { // if begin
            if (_c0569.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0569.x/1.29200001E+01;
            } else {
                _x0575 = (_c0569.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0575, 2.40000010E+00);
            } // end if
            _TMP571 = _TMP25;
        } // end if
        _TMP578 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP576 = _c0569.y;
            _TMP578 = false;
        } // end if
        if (_TMP578) { // if begin
            if (_c0569.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0569.y/1.29200001E+01;
            } else {
                _x0580 = (_c0569.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0580, 2.40000010E+00);
            } // end if
            _TMP576 = _TMP25;
        } // end if
        _TMP583 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP581 = _c0569.z;
            _TMP583 = false;
        } // end if
        if (_TMP583) { // if begin
            if (_c0569.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0569.z/1.29200001E+01;
            } else {
                _x0585 = (_c0569.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0585, 2.40000010E+00);
            } // end if
            _TMP581 = _TMP25;
        } // end if
        _TMP568 = vec3(_TMP571, _TMP576, _TMP581);
    } // end if
    _pos0587 = _pos0045*_IN1._texture_size10.xy;
    _TMP19 = floor(_pos0587);
    _TMP11 = -((_pos0587 - _TMP19) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos0591 = _TMP11.x - 2.00000000E+00;
    _TMP20 = abs(_pos0591);
    _TMP21 = pow(_TMP20, _shape);
    _x0597 = _hardPix*_TMP21;
    _TMP590 = exp2(_x0597);
    _pos0599 = _TMP11.x - 1.00000000E+00;
    _TMP20 = abs(_pos0599);
    _TMP21 = pow(_TMP20, _shape);
    _x0605 = _hardPix*_TMP21;
    _TMP598 = exp2(_x0605);
    _TMP20 = abs(_TMP11.x);
    _TMP21 = pow(_TMP20, _shape);
    _x0613 = _hardPix*_TMP21;
    _TMP606 = exp2(_x0613);
    _pos0615 = _TMP11.x + 1.00000000E+00;
    _TMP20 = abs(_pos0615);
    _TMP21 = pow(_TMP20, _shape);
    _x0621 = _hardPix*_TMP21;
    _TMP614 = exp2(_x0621);
    _pos0623 = _TMP11.x + 2.00000000E+00;
    _TMP20 = abs(_pos0623);
    _TMP21 = pow(_TMP20, _shape);
    _x0629 = _hardPix*_TMP21;
    _TMP622 = exp2(_x0629);
    _a0463 = (_TMP472*_TMP590 + _TMP496*_TMP598 + _TMP520*_TMP606 + _TMP544*_TMP614 + _TMP568*_TMP622)/(_TMP590 + _TMP598 + _TMP606 + _TMP614 + _TMP622);
    _x0635 = _pos0045*_IN1._texture_size10.xy + vec2( -3.00000000E+00, -1.00000000E+00);
    _TMP17 = floor(_x0635);
    _pos0633 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0633.xy);
    _c0639 = _brightboost*_TMP18.xyz;
    _TMP640 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP638 = _c0639;
        _TMP640 = false;
    } // end if
    if (_TMP640) { // if begin
        _TMP643 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP641 = _c0639.x;
            _TMP643 = false;
        } // end if
        if (_TMP643) { // if begin
            if (_c0639.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0639.x/1.29200001E+01;
            } else {
                _x0645 = (_c0639.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0645, 2.40000010E+00);
            } // end if
            _TMP641 = _TMP25;
        } // end if
        _TMP648 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP646 = _c0639.y;
            _TMP648 = false;
        } // end if
        if (_TMP648) { // if begin
            if (_c0639.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0639.y/1.29200001E+01;
            } else {
                _x0650 = (_c0639.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0650, 2.40000010E+00);
            } // end if
            _TMP646 = _TMP25;
        } // end if
        _TMP653 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP651 = _c0639.z;
            _TMP653 = false;
        } // end if
        if (_TMP653) { // if begin
            if (_c0639.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0639.z/1.29200001E+01;
            } else {
                _x0655 = (_c0639.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0655, 2.40000010E+00);
            } // end if
            _TMP651 = _TMP25;
        } // end if
        _TMP638 = vec3(_TMP641, _TMP646, _TMP651);
    } // end if
    _x0659 = _pos0045*_IN1._texture_size10.xy + vec2( -2.00000000E+00, -1.00000000E+00);
    _TMP17 = floor(_x0659);
    _pos0657 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0657.xy);
    _c0663 = _brightboost*_TMP18.xyz;
    _TMP664 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP662 = _c0663;
        _TMP664 = false;
    } // end if
    if (_TMP664) { // if begin
        _TMP667 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP665 = _c0663.x;
            _TMP667 = false;
        } // end if
        if (_TMP667) { // if begin
            if (_c0663.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0663.x/1.29200001E+01;
            } else {
                _x0669 = (_c0663.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0669, 2.40000010E+00);
            } // end if
            _TMP665 = _TMP25;
        } // end if
        _TMP672 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP670 = _c0663.y;
            _TMP672 = false;
        } // end if
        if (_TMP672) { // if begin
            if (_c0663.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0663.y/1.29200001E+01;
            } else {
                _x0674 = (_c0663.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0674, 2.40000010E+00);
            } // end if
            _TMP670 = _TMP25;
        } // end if
        _TMP677 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP675 = _c0663.z;
            _TMP677 = false;
        } // end if
        if (_TMP677) { // if begin
            if (_c0663.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0663.z/1.29200001E+01;
            } else {
                _x0679 = (_c0663.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0679, 2.40000010E+00);
            } // end if
            _TMP675 = _TMP25;
        } // end if
        _TMP662 = vec3(_TMP665, _TMP670, _TMP675);
    } // end if
    _x0683 = _pos0045*_IN1._texture_size10.xy + vec2( -1.00000000E+00, -1.00000000E+00);
    _TMP17 = floor(_x0683);
    _pos0681 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0681.xy);
    _c0687 = _brightboost*_TMP18.xyz;
    _TMP688 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP686 = _c0687;
        _TMP688 = false;
    } // end if
    if (_TMP688) { // if begin
        _TMP691 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP689 = _c0687.x;
            _TMP691 = false;
        } // end if
        if (_TMP691) { // if begin
            if (_c0687.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0687.x/1.29200001E+01;
            } else {
                _x0693 = (_c0687.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0693, 2.40000010E+00);
            } // end if
            _TMP689 = _TMP25;
        } // end if
        _TMP696 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP694 = _c0687.y;
            _TMP696 = false;
        } // end if
        if (_TMP696) { // if begin
            if (_c0687.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0687.y/1.29200001E+01;
            } else {
                _x0698 = (_c0687.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0698, 2.40000010E+00);
            } // end if
            _TMP694 = _TMP25;
        } // end if
        _TMP701 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP699 = _c0687.z;
            _TMP701 = false;
        } // end if
        if (_TMP701) { // if begin
            if (_c0687.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0687.z/1.29200001E+01;
            } else {
                _x0703 = (_c0687.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0703, 2.40000010E+00);
            } // end if
            _TMP699 = _TMP25;
        } // end if
        _TMP686 = vec3(_TMP689, _TMP694, _TMP699);
    } // end if
    _x0707 = _pos0045*_IN1._texture_size10.xy + vec2( 0.00000000E+00, -1.00000000E+00);
    _TMP17 = floor(_x0707);
    _pos0705 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0705.xy);
    _c0711 = _brightboost*_TMP18.xyz;
    _TMP712 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP710 = _c0711;
        _TMP712 = false;
    } // end if
    if (_TMP712) { // if begin
        _TMP715 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP713 = _c0711.x;
            _TMP715 = false;
        } // end if
        if (_TMP715) { // if begin
            if (_c0711.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0711.x/1.29200001E+01;
            } else {
                _x0717 = (_c0711.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0717, 2.40000010E+00);
            } // end if
            _TMP713 = _TMP25;
        } // end if
        _TMP720 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP718 = _c0711.y;
            _TMP720 = false;
        } // end if
        if (_TMP720) { // if begin
            if (_c0711.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0711.y/1.29200001E+01;
            } else {
                _x0722 = (_c0711.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0722, 2.40000010E+00);
            } // end if
            _TMP718 = _TMP25;
        } // end if
        _TMP725 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP723 = _c0711.z;
            _TMP725 = false;
        } // end if
        if (_TMP725) { // if begin
            if (_c0711.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0711.z/1.29200001E+01;
            } else {
                _x0727 = (_c0711.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0727, 2.40000010E+00);
            } // end if
            _TMP723 = _TMP25;
        } // end if
        _TMP710 = vec3(_TMP713, _TMP718, _TMP723);
    } // end if
    _x0731 = _pos0045*_IN1._texture_size10.xy + vec2( 1.00000000E+00, -1.00000000E+00);
    _TMP17 = floor(_x0731);
    _pos0729 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0729.xy);
    _c0735 = _brightboost*_TMP18.xyz;
    _TMP736 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP734 = _c0735;
        _TMP736 = false;
    } // end if
    if (_TMP736) { // if begin
        _TMP739 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP737 = _c0735.x;
            _TMP739 = false;
        } // end if
        if (_TMP739) { // if begin
            if (_c0735.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0735.x/1.29200001E+01;
            } else {
                _x0741 = (_c0735.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0741, 2.40000010E+00);
            } // end if
            _TMP737 = _TMP25;
        } // end if
        _TMP744 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP742 = _c0735.y;
            _TMP744 = false;
        } // end if
        if (_TMP744) { // if begin
            if (_c0735.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0735.y/1.29200001E+01;
            } else {
                _x0746 = (_c0735.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0746, 2.40000010E+00);
            } // end if
            _TMP742 = _TMP25;
        } // end if
        _TMP749 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP747 = _c0735.z;
            _TMP749 = false;
        } // end if
        if (_TMP749) { // if begin
            if (_c0735.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0735.z/1.29200001E+01;
            } else {
                _x0751 = (_c0735.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0751, 2.40000010E+00);
            } // end if
            _TMP747 = _TMP25;
        } // end if
        _TMP734 = vec3(_TMP737, _TMP742, _TMP747);
    } // end if
    _x0755 = _pos0045*_IN1._texture_size10.xy + vec2( 2.00000000E+00, -1.00000000E+00);
    _TMP17 = floor(_x0755);
    _pos0753 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0753.xy);
    _c0759 = _brightboost*_TMP18.xyz;
    _TMP760 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP758 = _c0759;
        _TMP760 = false;
    } // end if
    if (_TMP760) { // if begin
        _TMP763 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP761 = _c0759.x;
            _TMP763 = false;
        } // end if
        if (_TMP763) { // if begin
            if (_c0759.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0759.x/1.29200001E+01;
            } else {
                _x0765 = (_c0759.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0765, 2.40000010E+00);
            } // end if
            _TMP761 = _TMP25;
        } // end if
        _TMP768 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP766 = _c0759.y;
            _TMP768 = false;
        } // end if
        if (_TMP768) { // if begin
            if (_c0759.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0759.y/1.29200001E+01;
            } else {
                _x0770 = (_c0759.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0770, 2.40000010E+00);
            } // end if
            _TMP766 = _TMP25;
        } // end if
        _TMP773 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP771 = _c0759.z;
            _TMP773 = false;
        } // end if
        if (_TMP773) { // if begin
            if (_c0759.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0759.z/1.29200001E+01;
            } else {
                _x0775 = (_c0759.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0775, 2.40000010E+00);
            } // end if
            _TMP771 = _TMP25;
        } // end if
        _TMP758 = vec3(_TMP761, _TMP766, _TMP771);
    } // end if
    _x0779 = _pos0045*_IN1._texture_size10.xy + vec2( 3.00000000E+00, -1.00000000E+00);
    _TMP17 = floor(_x0779);
    _pos0777 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0777.xy);
    _c0783 = _brightboost*_TMP18.xyz;
    _TMP784 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP782 = _c0783;
        _TMP784 = false;
    } // end if
    if (_TMP784) { // if begin
        _TMP787 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP785 = _c0783.x;
            _TMP787 = false;
        } // end if
        if (_TMP787) { // if begin
            if (_c0783.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0783.x/1.29200001E+01;
            } else {
                _x0789 = (_c0783.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0789, 2.40000010E+00);
            } // end if
            _TMP785 = _TMP25;
        } // end if
        _TMP792 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP790 = _c0783.y;
            _TMP792 = false;
        } // end if
        if (_TMP792) { // if begin
            if (_c0783.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0783.y/1.29200001E+01;
            } else {
                _x0794 = (_c0783.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0794, 2.40000010E+00);
            } // end if
            _TMP790 = _TMP25;
        } // end if
        _TMP797 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP795 = _c0783.z;
            _TMP797 = false;
        } // end if
        if (_TMP797) { // if begin
            if (_c0783.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0783.z/1.29200001E+01;
            } else {
                _x0799 = (_c0783.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0799, 2.40000010E+00);
            } // end if
            _TMP795 = _TMP25;
        } // end if
        _TMP782 = vec3(_TMP785, _TMP790, _TMP795);
    } // end if
    _pos0801 = _pos0045*_IN1._texture_size10.xy;
    _TMP19 = floor(_pos0801);
    _TMP13 = -((_pos0801 - _TMP19) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos0805 = _TMP13.x - 3.00000000E+00;
    _TMP20 = abs(_pos0805);
    _TMP21 = pow(_TMP20, _shape);
    _x0811 = _hardBloomPix*_TMP21;
    _TMP804 = exp2(_x0811);
    _pos0813 = _TMP13.x - 2.00000000E+00;
    _TMP20 = abs(_pos0813);
    _TMP21 = pow(_TMP20, _shape);
    _x0819 = _hardBloomPix*_TMP21;
    _TMP812 = exp2(_x0819);
    _pos0821 = _TMP13.x - 1.00000000E+00;
    _TMP20 = abs(_pos0821);
    _TMP21 = pow(_TMP20, _shape);
    _x0827 = _hardBloomPix*_TMP21;
    _TMP820 = exp2(_x0827);
    _TMP20 = abs(_TMP13.x);
    _TMP21 = pow(_TMP20, _shape);
    _x0835 = _hardBloomPix*_TMP21;
    _TMP828 = exp2(_x0835);
    _pos0837 = _TMP13.x + 1.00000000E+00;
    _TMP20 = abs(_pos0837);
    _TMP21 = pow(_TMP20, _shape);
    _x0843 = _hardBloomPix*_TMP21;
    _TMP836 = exp2(_x0843);
    _pos0845 = _TMP13.x + 2.00000000E+00;
    _TMP20 = abs(_pos0845);
    _TMP21 = pow(_TMP20, _shape);
    _x0851 = _hardBloomPix*_TMP21;
    _TMP844 = exp2(_x0851);
    _pos0853 = _TMP13.x + 3.00000000E+00;
    _TMP20 = abs(_pos0853);
    _TMP21 = pow(_TMP20, _shape);
    _x0859 = _hardBloomPix*_TMP21;
    _TMP852 = exp2(_x0859);
    _b0463 = (_TMP638*_TMP804 + _TMP662*_TMP812 + _TMP686*_TMP820 + _TMP710*_TMP828 + _TMP734*_TMP836 + _TMP758*_TMP844 + _TMP782*_TMP852)/(_TMP804 + _TMP812 + _TMP820 + _TMP828 + _TMP836 + _TMP844 + _TMP852);
    _x0865 = _pos0045*_IN1._texture_size10.xy + vec2( -3.00000000E+00, 0.00000000E+00);
    _TMP17 = floor(_x0865);
    _pos0863 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0863.xy);
    _c0869 = _brightboost*_TMP18.xyz;
    _TMP870 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP868 = _c0869;
        _TMP870 = false;
    } // end if
    if (_TMP870) { // if begin
        _TMP873 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP871 = _c0869.x;
            _TMP873 = false;
        } // end if
        if (_TMP873) { // if begin
            if (_c0869.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0869.x/1.29200001E+01;
            } else {
                _x0875 = (_c0869.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0875, 2.40000010E+00);
            } // end if
            _TMP871 = _TMP25;
        } // end if
        _TMP878 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP876 = _c0869.y;
            _TMP878 = false;
        } // end if
        if (_TMP878) { // if begin
            if (_c0869.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0869.y/1.29200001E+01;
            } else {
                _x0880 = (_c0869.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0880, 2.40000010E+00);
            } // end if
            _TMP876 = _TMP25;
        } // end if
        _TMP883 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP881 = _c0869.z;
            _TMP883 = false;
        } // end if
        if (_TMP883) { // if begin
            if (_c0869.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0869.z/1.29200001E+01;
            } else {
                _x0885 = (_c0869.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0885, 2.40000010E+00);
            } // end if
            _TMP881 = _TMP25;
        } // end if
        _TMP868 = vec3(_TMP871, _TMP876, _TMP881);
    } // end if
    _x0889 = _pos0045*_IN1._texture_size10.xy + vec2( -2.00000000E+00, 0.00000000E+00);
    _TMP17 = floor(_x0889);
    _pos0887 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0887.xy);
    _c0893 = _brightboost*_TMP18.xyz;
    _TMP894 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP892 = _c0893;
        _TMP894 = false;
    } // end if
    if (_TMP894) { // if begin
        _TMP897 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP895 = _c0893.x;
            _TMP897 = false;
        } // end if
        if (_TMP897) { // if begin
            if (_c0893.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0893.x/1.29200001E+01;
            } else {
                _x0899 = (_c0893.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0899, 2.40000010E+00);
            } // end if
            _TMP895 = _TMP25;
        } // end if
        _TMP902 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP900 = _c0893.y;
            _TMP902 = false;
        } // end if
        if (_TMP902) { // if begin
            if (_c0893.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0893.y/1.29200001E+01;
            } else {
                _x0904 = (_c0893.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0904, 2.40000010E+00);
            } // end if
            _TMP900 = _TMP25;
        } // end if
        _TMP907 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP905 = _c0893.z;
            _TMP907 = false;
        } // end if
        if (_TMP907) { // if begin
            if (_c0893.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0893.z/1.29200001E+01;
            } else {
                _x0909 = (_c0893.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0909, 2.40000010E+00);
            } // end if
            _TMP905 = _TMP25;
        } // end if
        _TMP892 = vec3(_TMP895, _TMP900, _TMP905);
    } // end if
    _x0913 = _pos0045*_IN1._texture_size10.xy + vec2( -1.00000000E+00, 0.00000000E+00);
    _TMP17 = floor(_x0913);
    _pos0911 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0911.xy);
    _c0917 = _brightboost*_TMP18.xyz;
    _TMP918 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP916 = _c0917;
        _TMP918 = false;
    } // end if
    if (_TMP918) { // if begin
        _TMP921 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP919 = _c0917.x;
            _TMP921 = false;
        } // end if
        if (_TMP921) { // if begin
            if (_c0917.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0917.x/1.29200001E+01;
            } else {
                _x0923 = (_c0917.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0923, 2.40000010E+00);
            } // end if
            _TMP919 = _TMP25;
        } // end if
        _TMP926 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP924 = _c0917.y;
            _TMP926 = false;
        } // end if
        if (_TMP926) { // if begin
            if (_c0917.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0917.y/1.29200001E+01;
            } else {
                _x0928 = (_c0917.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0928, 2.40000010E+00);
            } // end if
            _TMP924 = _TMP25;
        } // end if
        _TMP931 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP929 = _c0917.z;
            _TMP931 = false;
        } // end if
        if (_TMP931) { // if begin
            if (_c0917.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0917.z/1.29200001E+01;
            } else {
                _x0933 = (_c0917.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0933, 2.40000010E+00);
            } // end if
            _TMP929 = _TMP25;
        } // end if
        _TMP916 = vec3(_TMP919, _TMP924, _TMP929);
    } // end if
    _x0937 = _pos0045*_IN1._texture_size10.xy;
    _TMP17 = floor(_x0937);
    _pos0935 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0935.xy);
    _c0941 = _brightboost*_TMP18.xyz;
    _TMP942 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP940 = _c0941;
        _TMP942 = false;
    } // end if
    if (_TMP942) { // if begin
        _TMP945 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP943 = _c0941.x;
            _TMP945 = false;
        } // end if
        if (_TMP945) { // if begin
            if (_c0941.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0941.x/1.29200001E+01;
            } else {
                _x0947 = (_c0941.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0947, 2.40000010E+00);
            } // end if
            _TMP943 = _TMP25;
        } // end if
        _TMP950 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP948 = _c0941.y;
            _TMP950 = false;
        } // end if
        if (_TMP950) { // if begin
            if (_c0941.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0941.y/1.29200001E+01;
            } else {
                _x0952 = (_c0941.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0952, 2.40000010E+00);
            } // end if
            _TMP948 = _TMP25;
        } // end if
        _TMP955 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP953 = _c0941.z;
            _TMP955 = false;
        } // end if
        if (_TMP955) { // if begin
            if (_c0941.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0941.z/1.29200001E+01;
            } else {
                _x0957 = (_c0941.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0957, 2.40000010E+00);
            } // end if
            _TMP953 = _TMP25;
        } // end if
        _TMP940 = vec3(_TMP943, _TMP948, _TMP953);
    } // end if
    _x0961 = _pos0045*_IN1._texture_size10.xy + vec2( 1.00000000E+00, 0.00000000E+00);
    _TMP17 = floor(_x0961);
    _pos0959 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0959.xy);
    _c0965 = _brightboost*_TMP18.xyz;
    _TMP966 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP964 = _c0965;
        _TMP966 = false;
    } // end if
    if (_TMP966) { // if begin
        _TMP969 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP967 = _c0965.x;
            _TMP969 = false;
        } // end if
        if (_TMP969) { // if begin
            if (_c0965.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0965.x/1.29200001E+01;
            } else {
                _x0971 = (_c0965.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0971, 2.40000010E+00);
            } // end if
            _TMP967 = _TMP25;
        } // end if
        _TMP974 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP972 = _c0965.y;
            _TMP974 = false;
        } // end if
        if (_TMP974) { // if begin
            if (_c0965.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0965.y/1.29200001E+01;
            } else {
                _x0976 = (_c0965.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0976, 2.40000010E+00);
            } // end if
            _TMP972 = _TMP25;
        } // end if
        _TMP979 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP977 = _c0965.z;
            _TMP979 = false;
        } // end if
        if (_TMP979) { // if begin
            if (_c0965.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0965.z/1.29200001E+01;
            } else {
                _x0981 = (_c0965.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0981, 2.40000010E+00);
            } // end if
            _TMP977 = _TMP25;
        } // end if
        _TMP964 = vec3(_TMP967, _TMP972, _TMP977);
    } // end if
    _x0985 = _pos0045*_IN1._texture_size10.xy + vec2( 2.00000000E+00, 0.00000000E+00);
    _TMP17 = floor(_x0985);
    _pos0983 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos0983.xy);
    _c0989 = _brightboost*_TMP18.xyz;
    _TMP990 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP988 = _c0989;
        _TMP990 = false;
    } // end if
    if (_TMP990) { // if begin
        _TMP993 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP991 = _c0989.x;
            _TMP993 = false;
        } // end if
        if (_TMP993) { // if begin
            if (_c0989.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c0989.x/1.29200001E+01;
            } else {
                _x0995 = (_c0989.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x0995, 2.40000010E+00);
            } // end if
            _TMP991 = _TMP25;
        } // end if
        _TMP998 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP996 = _c0989.y;
            _TMP998 = false;
        } // end if
        if (_TMP998) { // if begin
            if (_c0989.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c0989.y/1.29200001E+01;
            } else {
                _x1000 = (_c0989.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1000, 2.40000010E+00);
            } // end if
            _TMP996 = _TMP25;
        } // end if
        _TMP1003 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1001 = _c0989.z;
            _TMP1003 = false;
        } // end if
        if (_TMP1003) { // if begin
            if (_c0989.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c0989.z/1.29200001E+01;
            } else {
                _x1005 = (_c0989.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1005, 2.40000010E+00);
            } // end if
            _TMP1001 = _TMP25;
        } // end if
        _TMP988 = vec3(_TMP991, _TMP996, _TMP1001);
    } // end if
    _x1009 = _pos0045*_IN1._texture_size10.xy + vec2( 3.00000000E+00, 0.00000000E+00);
    _TMP17 = floor(_x1009);
    _pos1007 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos1007.xy);
    _c1013 = _brightboost*_TMP18.xyz;
    _TMP1014 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP1012 = _c1013;
        _TMP1014 = false;
    } // end if
    if (_TMP1014) { // if begin
        _TMP1017 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1015 = _c1013.x;
            _TMP1017 = false;
        } // end if
        if (_TMP1017) { // if begin
            if (_c1013.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c1013.x/1.29200001E+01;
            } else {
                _x1019 = (_c1013.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1019, 2.40000010E+00);
            } // end if
            _TMP1015 = _TMP25;
        } // end if
        _TMP1022 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1020 = _c1013.y;
            _TMP1022 = false;
        } // end if
        if (_TMP1022) { // if begin
            if (_c1013.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c1013.y/1.29200001E+01;
            } else {
                _x1024 = (_c1013.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1024, 2.40000010E+00);
            } // end if
            _TMP1020 = _TMP25;
        } // end if
        _TMP1027 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1025 = _c1013.z;
            _TMP1027 = false;
        } // end if
        if (_TMP1027) { // if begin
            if (_c1013.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c1013.z/1.29200001E+01;
            } else {
                _x1029 = (_c1013.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1029, 2.40000010E+00);
            } // end if
            _TMP1025 = _TMP25;
        } // end if
        _TMP1012 = vec3(_TMP1015, _TMP1020, _TMP1025);
    } // end if
    _pos1031 = _pos0045*_IN1._texture_size10.xy;
    _TMP19 = floor(_pos1031);
    _TMP13 = -((_pos1031 - _TMP19) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos1035 = _TMP13.x - 3.00000000E+00;
    _TMP20 = abs(_pos1035);
    _TMP21 = pow(_TMP20, _shape);
    _x1041 = _hardBloomPix*_TMP21;
    _TMP1034 = exp2(_x1041);
    _pos1043 = _TMP13.x - 2.00000000E+00;
    _TMP20 = abs(_pos1043);
    _TMP21 = pow(_TMP20, _shape);
    _x1049 = _hardBloomPix*_TMP21;
    _TMP1042 = exp2(_x1049);
    _pos1051 = _TMP13.x - 1.00000000E+00;
    _TMP20 = abs(_pos1051);
    _TMP21 = pow(_TMP20, _shape);
    _x1057 = _hardBloomPix*_TMP21;
    _TMP1050 = exp2(_x1057);
    _TMP20 = abs(_TMP13.x);
    _TMP21 = pow(_TMP20, _shape);
    _x1065 = _hardBloomPix*_TMP21;
    _TMP1058 = exp2(_x1065);
    _pos1067 = _TMP13.x + 1.00000000E+00;
    _TMP20 = abs(_pos1067);
    _TMP21 = pow(_TMP20, _shape);
    _x1073 = _hardBloomPix*_TMP21;
    _TMP1066 = exp2(_x1073);
    _pos1075 = _TMP13.x + 2.00000000E+00;
    _TMP20 = abs(_pos1075);
    _TMP21 = pow(_TMP20, _shape);
    _x1081 = _hardBloomPix*_TMP21;
    _TMP1074 = exp2(_x1081);
    _pos1083 = _TMP13.x + 3.00000000E+00;
    _TMP20 = abs(_pos1083);
    _TMP21 = pow(_TMP20, _shape);
    _x1089 = _hardBloomPix*_TMP21;
    _TMP1082 = exp2(_x1089);
    _c0463 = (_TMP868*_TMP1034 + _TMP892*_TMP1042 + _TMP916*_TMP1050 + _TMP940*_TMP1058 + _TMP964*_TMP1066 + _TMP988*_TMP1074 + _TMP1012*_TMP1082)/(_TMP1034 + _TMP1042 + _TMP1050 + _TMP1058 + _TMP1066 + _TMP1074 + _TMP1082);
    _x1095 = _pos0045*_IN1._texture_size10.xy + vec2( -3.00000000E+00, 1.00000000E+00);
    _TMP17 = floor(_x1095);
    _pos1093 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos1093.xy);
    _c1099 = _brightboost*_TMP18.xyz;
    _TMP1100 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP1098 = _c1099;
        _TMP1100 = false;
    } // end if
    if (_TMP1100) { // if begin
        _TMP1103 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1101 = _c1099.x;
            _TMP1103 = false;
        } // end if
        if (_TMP1103) { // if begin
            if (_c1099.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c1099.x/1.29200001E+01;
            } else {
                _x1105 = (_c1099.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1105, 2.40000010E+00);
            } // end if
            _TMP1101 = _TMP25;
        } // end if
        _TMP1108 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1106 = _c1099.y;
            _TMP1108 = false;
        } // end if
        if (_TMP1108) { // if begin
            if (_c1099.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c1099.y/1.29200001E+01;
            } else {
                _x1110 = (_c1099.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1110, 2.40000010E+00);
            } // end if
            _TMP1106 = _TMP25;
        } // end if
        _TMP1113 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1111 = _c1099.z;
            _TMP1113 = false;
        } // end if
        if (_TMP1113) { // if begin
            if (_c1099.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c1099.z/1.29200001E+01;
            } else {
                _x1115 = (_c1099.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1115, 2.40000010E+00);
            } // end if
            _TMP1111 = _TMP25;
        } // end if
        _TMP1098 = vec3(_TMP1101, _TMP1106, _TMP1111);
    } // end if
    _x1119 = _pos0045*_IN1._texture_size10.xy + vec2( -2.00000000E+00, 1.00000000E+00);
    _TMP17 = floor(_x1119);
    _pos1117 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos1117.xy);
    _c1123 = _brightboost*_TMP18.xyz;
    _TMP1124 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP1122 = _c1123;
        _TMP1124 = false;
    } // end if
    if (_TMP1124) { // if begin
        _TMP1127 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1125 = _c1123.x;
            _TMP1127 = false;
        } // end if
        if (_TMP1127) { // if begin
            if (_c1123.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c1123.x/1.29200001E+01;
            } else {
                _x1129 = (_c1123.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1129, 2.40000010E+00);
            } // end if
            _TMP1125 = _TMP25;
        } // end if
        _TMP1132 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1130 = _c1123.y;
            _TMP1132 = false;
        } // end if
        if (_TMP1132) { // if begin
            if (_c1123.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c1123.y/1.29200001E+01;
            } else {
                _x1134 = (_c1123.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1134, 2.40000010E+00);
            } // end if
            _TMP1130 = _TMP25;
        } // end if
        _TMP1137 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1135 = _c1123.z;
            _TMP1137 = false;
        } // end if
        if (_TMP1137) { // if begin
            if (_c1123.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c1123.z/1.29200001E+01;
            } else {
                _x1139 = (_c1123.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1139, 2.40000010E+00);
            } // end if
            _TMP1135 = _TMP25;
        } // end if
        _TMP1122 = vec3(_TMP1125, _TMP1130, _TMP1135);
    } // end if
    _x1143 = _pos0045*_IN1._texture_size10.xy + vec2( -1.00000000E+00, 1.00000000E+00);
    _TMP17 = floor(_x1143);
    _pos1141 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos1141.xy);
    _c1147 = _brightboost*_TMP18.xyz;
    _TMP1148 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP1146 = _c1147;
        _TMP1148 = false;
    } // end if
    if (_TMP1148) { // if begin
        _TMP1151 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1149 = _c1147.x;
            _TMP1151 = false;
        } // end if
        if (_TMP1151) { // if begin
            if (_c1147.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c1147.x/1.29200001E+01;
            } else {
                _x1153 = (_c1147.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1153, 2.40000010E+00);
            } // end if
            _TMP1149 = _TMP25;
        } // end if
        _TMP1156 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1154 = _c1147.y;
            _TMP1156 = false;
        } // end if
        if (_TMP1156) { // if begin
            if (_c1147.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c1147.y/1.29200001E+01;
            } else {
                _x1158 = (_c1147.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1158, 2.40000010E+00);
            } // end if
            _TMP1154 = _TMP25;
        } // end if
        _TMP1161 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1159 = _c1147.z;
            _TMP1161 = false;
        } // end if
        if (_TMP1161) { // if begin
            if (_c1147.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c1147.z/1.29200001E+01;
            } else {
                _x1163 = (_c1147.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1163, 2.40000010E+00);
            } // end if
            _TMP1159 = _TMP25;
        } // end if
        _TMP1146 = vec3(_TMP1149, _TMP1154, _TMP1159);
    } // end if
    _x1167 = _pos0045*_IN1._texture_size10.xy + vec2( 0.00000000E+00, 1.00000000E+00);
    _TMP17 = floor(_x1167);
    _pos1165 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos1165.xy);
    _c1171 = _brightboost*_TMP18.xyz;
    _TMP1172 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP1170 = _c1171;
        _TMP1172 = false;
    } // end if
    if (_TMP1172) { // if begin
        _TMP1175 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1173 = _c1171.x;
            _TMP1175 = false;
        } // end if
        if (_TMP1175) { // if begin
            if (_c1171.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c1171.x/1.29200001E+01;
            } else {
                _x1177 = (_c1171.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1177, 2.40000010E+00);
            } // end if
            _TMP1173 = _TMP25;
        } // end if
        _TMP1180 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1178 = _c1171.y;
            _TMP1180 = false;
        } // end if
        if (_TMP1180) { // if begin
            if (_c1171.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c1171.y/1.29200001E+01;
            } else {
                _x1182 = (_c1171.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1182, 2.40000010E+00);
            } // end if
            _TMP1178 = _TMP25;
        } // end if
        _TMP1185 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1183 = _c1171.z;
            _TMP1185 = false;
        } // end if
        if (_TMP1185) { // if begin
            if (_c1171.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c1171.z/1.29200001E+01;
            } else {
                _x1187 = (_c1171.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1187, 2.40000010E+00);
            } // end if
            _TMP1183 = _TMP25;
        } // end if
        _TMP1170 = vec3(_TMP1173, _TMP1178, _TMP1183);
    } // end if
    _x1191 = _pos0045*_IN1._texture_size10.xy + vec2( 1.00000000E+00, 1.00000000E+00);
    _TMP17 = floor(_x1191);
    _pos1189 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos1189.xy);
    _c1195 = _brightboost*_TMP18.xyz;
    _TMP1196 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP1194 = _c1195;
        _TMP1196 = false;
    } // end if
    if (_TMP1196) { // if begin
        _TMP1199 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1197 = _c1195.x;
            _TMP1199 = false;
        } // end if
        if (_TMP1199) { // if begin
            if (_c1195.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c1195.x/1.29200001E+01;
            } else {
                _x1201 = (_c1195.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1201, 2.40000010E+00);
            } // end if
            _TMP1197 = _TMP25;
        } // end if
        _TMP1204 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1202 = _c1195.y;
            _TMP1204 = false;
        } // end if
        if (_TMP1204) { // if begin
            if (_c1195.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c1195.y/1.29200001E+01;
            } else {
                _x1206 = (_c1195.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1206, 2.40000010E+00);
            } // end if
            _TMP1202 = _TMP25;
        } // end if
        _TMP1209 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1207 = _c1195.z;
            _TMP1209 = false;
        } // end if
        if (_TMP1209) { // if begin
            if (_c1195.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c1195.z/1.29200001E+01;
            } else {
                _x1211 = (_c1195.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1211, 2.40000010E+00);
            } // end if
            _TMP1207 = _TMP25;
        } // end if
        _TMP1194 = vec3(_TMP1197, _TMP1202, _TMP1207);
    } // end if
    _x1215 = _pos0045*_IN1._texture_size10.xy + vec2( 2.00000000E+00, 1.00000000E+00);
    _TMP17 = floor(_x1215);
    _pos1213 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos1213.xy);
    _c1219 = _brightboost*_TMP18.xyz;
    _TMP1220 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP1218 = _c1219;
        _TMP1220 = false;
    } // end if
    if (_TMP1220) { // if begin
        _TMP1223 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1221 = _c1219.x;
            _TMP1223 = false;
        } // end if
        if (_TMP1223) { // if begin
            if (_c1219.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c1219.x/1.29200001E+01;
            } else {
                _x1225 = (_c1219.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1225, 2.40000010E+00);
            } // end if
            _TMP1221 = _TMP25;
        } // end if
        _TMP1228 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1226 = _c1219.y;
            _TMP1228 = false;
        } // end if
        if (_TMP1228) { // if begin
            if (_c1219.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c1219.y/1.29200001E+01;
            } else {
                _x1230 = (_c1219.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1230, 2.40000010E+00);
            } // end if
            _TMP1226 = _TMP25;
        } // end if
        _TMP1233 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1231 = _c1219.z;
            _TMP1233 = false;
        } // end if
        if (_TMP1233) { // if begin
            if (_c1219.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c1219.z/1.29200001E+01;
            } else {
                _x1235 = (_c1219.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1235, 2.40000010E+00);
            } // end if
            _TMP1231 = _TMP25;
        } // end if
        _TMP1218 = vec3(_TMP1221, _TMP1226, _TMP1231);
    } // end if
    _x1239 = _pos0045*_IN1._texture_size10.xy + vec2( 3.00000000E+00, 1.00000000E+00);
    _TMP17 = floor(_x1239);
    _pos1237 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos1237.xy);
    _c1243 = _brightboost*_TMP18.xyz;
    _TMP1244 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP1242 = _c1243;
        _TMP1244 = false;
    } // end if
    if (_TMP1244) { // if begin
        _TMP1247 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1245 = _c1243.x;
            _TMP1247 = false;
        } // end if
        if (_TMP1247) { // if begin
            if (_c1243.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c1243.x/1.29200001E+01;
            } else {
                _x1249 = (_c1243.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1249, 2.40000010E+00);
            } // end if
            _TMP1245 = _TMP25;
        } // end if
        _TMP1252 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1250 = _c1243.y;
            _TMP1252 = false;
        } // end if
        if (_TMP1252) { // if begin
            if (_c1243.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c1243.y/1.29200001E+01;
            } else {
                _x1254 = (_c1243.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1254, 2.40000010E+00);
            } // end if
            _TMP1250 = _TMP25;
        } // end if
        _TMP1257 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1255 = _c1243.z;
            _TMP1257 = false;
        } // end if
        if (_TMP1257) { // if begin
            if (_c1243.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c1243.z/1.29200001E+01;
            } else {
                _x1259 = (_c1243.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1259, 2.40000010E+00);
            } // end if
            _TMP1255 = _TMP25;
        } // end if
        _TMP1242 = vec3(_TMP1245, _TMP1250, _TMP1255);
    } // end if
    _pos1261 = _pos0045*_IN1._texture_size10.xy;
    _TMP19 = floor(_pos1261);
    _TMP13 = -((_pos1261 - _TMP19) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos1265 = _TMP13.x - 3.00000000E+00;
    _TMP20 = abs(_pos1265);
    _TMP21 = pow(_TMP20, _shape);
    _x1271 = _hardBloomPix*_TMP21;
    _TMP1264 = exp2(_x1271);
    _pos1273 = _TMP13.x - 2.00000000E+00;
    _TMP20 = abs(_pos1273);
    _TMP21 = pow(_TMP20, _shape);
    _x1279 = _hardBloomPix*_TMP21;
    _TMP1272 = exp2(_x1279);
    _pos1281 = _TMP13.x - 1.00000000E+00;
    _TMP20 = abs(_pos1281);
    _TMP21 = pow(_TMP20, _shape);
    _x1287 = _hardBloomPix*_TMP21;
    _TMP1280 = exp2(_x1287);
    _TMP20 = abs(_TMP13.x);
    _TMP21 = pow(_TMP20, _shape);
    _x1295 = _hardBloomPix*_TMP21;
    _TMP1288 = exp2(_x1295);
    _pos1297 = _TMP13.x + 1.00000000E+00;
    _TMP20 = abs(_pos1297);
    _TMP21 = pow(_TMP20, _shape);
    _x1303 = _hardBloomPix*_TMP21;
    _TMP1296 = exp2(_x1303);
    _pos1305 = _TMP13.x + 2.00000000E+00;
    _TMP20 = abs(_pos1305);
    _TMP21 = pow(_TMP20, _shape);
    _x1311 = _hardBloomPix*_TMP21;
    _TMP1304 = exp2(_x1311);
    _pos1313 = _TMP13.x + 3.00000000E+00;
    _TMP20 = abs(_pos1313);
    _TMP21 = pow(_TMP20, _shape);
    _x1319 = _hardBloomPix*_TMP21;
    _TMP1312 = exp2(_x1319);
    _d0463 = (_TMP1098*_TMP1264 + _TMP1122*_TMP1272 + _TMP1146*_TMP1280 + _TMP1170*_TMP1288 + _TMP1194*_TMP1296 + _TMP1218*_TMP1304 + _TMP1242*_TMP1312)/(_TMP1264 + _TMP1272 + _TMP1280 + _TMP1288 + _TMP1296 + _TMP1304 + _TMP1312);
    _x1325 = _pos0045*_IN1._texture_size10.xy + vec2( -2.00000000E+00, 2.00000000E+00);
    _TMP17 = floor(_x1325);
    _pos1323 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos1323.xy);
    _c1329 = _brightboost*_TMP18.xyz;
    _TMP1330 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP1328 = _c1329;
        _TMP1330 = false;
    } // end if
    if (_TMP1330) { // if begin
        _TMP1333 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1331 = _c1329.x;
            _TMP1333 = false;
        } // end if
        if (_TMP1333) { // if begin
            if (_c1329.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c1329.x/1.29200001E+01;
            } else {
                _x1335 = (_c1329.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1335, 2.40000010E+00);
            } // end if
            _TMP1331 = _TMP25;
        } // end if
        _TMP1338 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1336 = _c1329.y;
            _TMP1338 = false;
        } // end if
        if (_TMP1338) { // if begin
            if (_c1329.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c1329.y/1.29200001E+01;
            } else {
                _x1340 = (_c1329.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1340, 2.40000010E+00);
            } // end if
            _TMP1336 = _TMP25;
        } // end if
        _TMP1343 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1341 = _c1329.z;
            _TMP1343 = false;
        } // end if
        if (_TMP1343) { // if begin
            if (_c1329.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c1329.z/1.29200001E+01;
            } else {
                _x1345 = (_c1329.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1345, 2.40000010E+00);
            } // end if
            _TMP1341 = _TMP25;
        } // end if
        _TMP1328 = vec3(_TMP1331, _TMP1336, _TMP1341);
    } // end if
    _x1349 = _pos0045*_IN1._texture_size10.xy + vec2( -1.00000000E+00, 2.00000000E+00);
    _TMP17 = floor(_x1349);
    _pos1347 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos1347.xy);
    _c1353 = _brightboost*_TMP18.xyz;
    _TMP1354 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP1352 = _c1353;
        _TMP1354 = false;
    } // end if
    if (_TMP1354) { // if begin
        _TMP1357 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1355 = _c1353.x;
            _TMP1357 = false;
        } // end if
        if (_TMP1357) { // if begin
            if (_c1353.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c1353.x/1.29200001E+01;
            } else {
                _x1359 = (_c1353.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1359, 2.40000010E+00);
            } // end if
            _TMP1355 = _TMP25;
        } // end if
        _TMP1362 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1360 = _c1353.y;
            _TMP1362 = false;
        } // end if
        if (_TMP1362) { // if begin
            if (_c1353.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c1353.y/1.29200001E+01;
            } else {
                _x1364 = (_c1353.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1364, 2.40000010E+00);
            } // end if
            _TMP1360 = _TMP25;
        } // end if
        _TMP1367 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1365 = _c1353.z;
            _TMP1367 = false;
        } // end if
        if (_TMP1367) { // if begin
            if (_c1353.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c1353.z/1.29200001E+01;
            } else {
                _x1369 = (_c1353.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1369, 2.40000010E+00);
            } // end if
            _TMP1365 = _TMP25;
        } // end if
        _TMP1352 = vec3(_TMP1355, _TMP1360, _TMP1365);
    } // end if
    _x1373 = _pos0045*_IN1._texture_size10.xy + vec2( 0.00000000E+00, 2.00000000E+00);
    _TMP17 = floor(_x1373);
    _pos1371 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos1371.xy);
    _c1377 = _brightboost*_TMP18.xyz;
    _TMP1378 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP1376 = _c1377;
        _TMP1378 = false;
    } // end if
    if (_TMP1378) { // if begin
        _TMP1381 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1379 = _c1377.x;
            _TMP1381 = false;
        } // end if
        if (_TMP1381) { // if begin
            if (_c1377.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c1377.x/1.29200001E+01;
            } else {
                _x1383 = (_c1377.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1383, 2.40000010E+00);
            } // end if
            _TMP1379 = _TMP25;
        } // end if
        _TMP1386 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1384 = _c1377.y;
            _TMP1386 = false;
        } // end if
        if (_TMP1386) { // if begin
            if (_c1377.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c1377.y/1.29200001E+01;
            } else {
                _x1388 = (_c1377.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1388, 2.40000010E+00);
            } // end if
            _TMP1384 = _TMP25;
        } // end if
        _TMP1391 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1389 = _c1377.z;
            _TMP1391 = false;
        } // end if
        if (_TMP1391) { // if begin
            if (_c1377.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c1377.z/1.29200001E+01;
            } else {
                _x1393 = (_c1377.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1393, 2.40000010E+00);
            } // end if
            _TMP1389 = _TMP25;
        } // end if
        _TMP1376 = vec3(_TMP1379, _TMP1384, _TMP1389);
    } // end if
    _x1397 = _pos0045*_IN1._texture_size10.xy + vec2( 1.00000000E+00, 2.00000000E+00);
    _TMP17 = floor(_x1397);
    _pos1395 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos1395.xy);
    _c1401 = _brightboost*_TMP18.xyz;
    _TMP1402 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP1400 = _c1401;
        _TMP1402 = false;
    } // end if
    if (_TMP1402) { // if begin
        _TMP1405 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1403 = _c1401.x;
            _TMP1405 = false;
        } // end if
        if (_TMP1405) { // if begin
            if (_c1401.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c1401.x/1.29200001E+01;
            } else {
                _x1407 = (_c1401.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1407, 2.40000010E+00);
            } // end if
            _TMP1403 = _TMP25;
        } // end if
        _TMP1410 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1408 = _c1401.y;
            _TMP1410 = false;
        } // end if
        if (_TMP1410) { // if begin
            if (_c1401.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c1401.y/1.29200001E+01;
            } else {
                _x1412 = (_c1401.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1412, 2.40000010E+00);
            } // end if
            _TMP1408 = _TMP25;
        } // end if
        _TMP1415 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1413 = _c1401.z;
            _TMP1415 = false;
        } // end if
        if (_TMP1415) { // if begin
            if (_c1401.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c1401.z/1.29200001E+01;
            } else {
                _x1417 = (_c1401.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1417, 2.40000010E+00);
            } // end if
            _TMP1413 = _TMP25;
        } // end if
        _TMP1400 = vec3(_TMP1403, _TMP1408, _TMP1413);
    } // end if
    _x1421 = _pos0045*_IN1._texture_size10.xy + vec2( 2.00000000E+00, 2.00000000E+00);
    _TMP17 = floor(_x1421);
    _pos1419 = (_TMP17 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size10.xy;
    _TMP18 = texture2D(_decal, _pos1419.xy);
    _c1425 = _brightboost*_TMP18.xyz;
    _TMP1426 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP1424 = _c1425;
        _TMP1426 = false;
    } // end if
    if (_TMP1426) { // if begin
        _TMP1429 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1427 = _c1425.x;
            _TMP1429 = false;
        } // end if
        if (_TMP1429) { // if begin
            if (_c1425.x <= 4.04499993E-02) { // if begin
                _TMP25 = _c1425.x/1.29200001E+01;
            } else {
                _x1431 = (_c1425.x + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1431, 2.40000010E+00);
            } // end if
            _TMP1427 = _TMP25;
        } // end if
        _TMP1434 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1432 = _c1425.y;
            _TMP1434 = false;
        } // end if
        if (_TMP1434) { // if begin
            if (_c1425.y <= 4.04499993E-02) { // if begin
                _TMP25 = _c1425.y/1.29200001E+01;
            } else {
                _x1436 = (_c1425.y + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1436, 2.40000010E+00);
            } // end if
            _TMP1432 = _TMP25;
        } // end if
        _TMP1439 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1437 = _c1425.z;
            _TMP1439 = false;
        } // end if
        if (_TMP1439) { // if begin
            if (_c1425.z <= 4.04499993E-02) { // if begin
                _TMP25 = _c1425.z/1.29200001E+01;
            } else {
                _x1441 = (_c1425.z + 5.49999997E-02)/1.05499995E+00;
                _TMP25 = pow(_x1441, 2.40000010E+00);
            } // end if
            _TMP1437 = _TMP25;
        } // end if
        _TMP1424 = vec3(_TMP1427, _TMP1432, _TMP1437);
    } // end if
    _pos1443 = _pos0045*_IN1._texture_size10.xy;
    _TMP19 = floor(_pos1443);
    _TMP11 = -((_pos1443 - _TMP19) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos1447 = _TMP11.x - 2.00000000E+00;
    _TMP20 = abs(_pos1447);
    _TMP21 = pow(_TMP20, _shape);
    _x1453 = _hardPix*_TMP21;
    _TMP1446 = exp2(_x1453);
    _pos1455 = _TMP11.x - 1.00000000E+00;
    _TMP20 = abs(_pos1455);
    _TMP21 = pow(_TMP20, _shape);
    _x1461 = _hardPix*_TMP21;
    _TMP1454 = exp2(_x1461);
    _TMP20 = abs(_TMP11.x);
    _TMP21 = pow(_TMP20, _shape);
    _x1469 = _hardPix*_TMP21;
    _TMP1462 = exp2(_x1469);
    _pos1471 = _TMP11.x + 1.00000000E+00;
    _TMP20 = abs(_pos1471);
    _TMP21 = pow(_TMP20, _shape);
    _x1477 = _hardPix*_TMP21;
    _TMP1470 = exp2(_x1477);
    _pos1479 = _TMP11.x + 2.00000000E+00;
    _TMP20 = abs(_pos1479);
    _TMP21 = pow(_TMP20, _shape);
    _x1485 = _hardPix*_TMP21;
    _TMP1478 = exp2(_x1485);
    _e0463 = (_TMP1328*_TMP1446 + _TMP1352*_TMP1454 + _TMP1376*_TMP1462 + _TMP1400*_TMP1470 + _TMP1424*_TMP1478)/(_TMP1446 + _TMP1454 + _TMP1462 + _TMP1470 + _TMP1478);
    _pos1489 = _pos0045*_IN1._texture_size10.xy;
    _TMP19 = floor(_pos1489);
    _TMP14 = -((_pos1489 - _TMP19) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos1493 = _TMP14.y + -2.00000000E+00;
    _TMP20 = abs(_pos1493);
    _TMP21 = pow(_TMP20, _shape);
    _x1499 = _hardBloomScan*_TMP21;
    _TMP1492 = exp2(_x1499);
    _pos1503 = _pos0045*_IN1._texture_size10.xy;
    _TMP19 = floor(_pos1503);
    _TMP14 = -((_pos1503 - _TMP19) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos1507 = _TMP14.y + -1.00000000E+00;
    _TMP20 = abs(_pos1507);
    _TMP21 = pow(_TMP20, _shape);
    _x1513 = _hardBloomScan*_TMP21;
    _TMP1506 = exp2(_x1513);
    _pos1517 = _pos0045*_IN1._texture_size10.xy;
    _TMP19 = floor(_pos1517);
    _TMP14 = -((_pos1517 - _TMP19) - vec2( 5.00000000E-01, 5.00000000E-01));
    _TMP20 = abs(_TMP14.y);
    _TMP21 = pow(_TMP20, _shape);
    _x1527 = _hardBloomScan*_TMP21;
    _TMP1520 = exp2(_x1527);
    _pos1531 = _pos0045*_IN1._texture_size10.xy;
    _TMP19 = floor(_pos1531);
    _TMP14 = -((_pos1531 - _TMP19) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos1535 = _TMP14.y + 1.00000000E+00;
    _TMP20 = abs(_pos1535);
    _TMP21 = pow(_TMP20, _shape);
    _x1541 = _hardBloomScan*_TMP21;
    _TMP1534 = exp2(_x1541);
    _pos1545 = _pos0045*_IN1._texture_size10.xy;
    _TMP19 = floor(_pos1545);
    _TMP14 = -((_pos1545 - _TMP19) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos1549 = _TMP14.y + 2.00000000E+00;
    _TMP20 = abs(_pos1549);
    _TMP21 = pow(_TMP20, _shape);
    _x1555 = _hardBloomScan*_TMP21;
    _TMP1548 = exp2(_x1555);
    _TMP1 = _a0463*_TMP1492 + _b0463*_TMP1506 + _c0463*_TMP1520 + _d0463*_TMP1534 + _e0463*_TMP1548;
    _outColor0045.xyz = _outColor0045.xyz + _TMP1*_bloomAmount;
    if (bool(_shadowMask)) { // if begin
        _x1557 = gl_TexCoord[0].xy*(_IN1._texture_size10.xy/_IN1._video_size1.xy)*_IN1._output_size1.xy;
        _TMP2 = floor(_x1557);
        _pos1559 = _TMP2 + vec2( 5.00000000E-01, 5.00000000E-01);
        _mask1559 = vec3(_maskDark, _maskDark, _maskDark);
        if (_shadowMask == 1.00000000E+00) { // if begin
            _mask_line11559 = _maskLight;
            _odd11559 = 0.00000000E+00;
            _x1561 = _pos1559.x/6.00000000E+00;
            _TMP5 = fract(_x1561);
            if (_TMP5 < 5.00000000E-01) { // if begin
                _odd11559 = 1.00000000E+00;
            } // end if
            _x1563 = (_pos1559.y + _odd11559)/2.00000000E+00;
            _TMP6 = fract(_x1563);
            if (_TMP6 < 5.00000000E-01) { // if begin
                _mask_line11559 = _maskDark;
            } // end if
            _x1565 = _pos1559.x/3.00000000E+00;
            _pos1559.x = fract(_x1565);
            if (_pos1559.x < 3.33000004E-01) { // if begin
                _mask1559.x = _maskLight;
            } else {
                if (_pos1559.x < 6.66000009E-01) { // if begin
                    _mask1559.y = _maskLight;
                } else {
                    _mask1559.z = _maskLight;
                } // end if
            } // end if
            _mask1559 = _mask1559*_mask_line11559;
        } else {
            if (_shadowMask == 2.00000000E+00) { // if begin
                _x1567 = _pos1559.x/3.00000000E+00;
                _pos1559.x = fract(_x1567);
                if (_pos1559.x < 3.33000004E-01) { // if begin
                    _mask1559.x = _maskLight;
                } else {
                    if (_pos1559.x < 6.66000009E-01) { // if begin
                        _mask1559.y = _maskLight;
                    } else {
                        _mask1559.z = _maskLight;
                    } // end if
                } // end if
            } else {
                if (_shadowMask == 3.00000000E+00) { // if begin
                    _pos1559.x = _pos1559.x + _pos1559.y*3.00000000E+00;
                    _x1569 = _pos1559.x/6.00000000E+00;
                    _pos1559.x = fract(_x1569);
                    if (_pos1559.x < 3.33000004E-01) { // if begin
                        _mask1559.x = _maskLight;
                    } else {
                        if (_pos1559.x < 6.66000009E-01) { // if begin
                            _mask1559.y = _maskLight;
                        } else {
                            _mask1559.z = _maskLight;
                        } // end if
                    } // end if
                } else {
                    if (_shadowMask == 4.00000000E+00) { // if begin
                        _x1571 = _pos1559.xy*vec2( 1.00000000E+00, 5.00000000E-01);
                        _pos1559.xy = floor(_x1571);
                        _pos1559.x = _pos1559.x + _pos1559.y*3.00000000E+00;
                        _x1573 = _pos1559.x/6.00000000E+00;
                        _pos1559.x = fract(_x1573);
                        if (_pos1559.x < 3.33000004E-01) { // if begin
                            _mask1559.x = _maskLight;
                        } else {
                            if (_pos1559.x < 6.66000009E-01) { // if begin
                                _mask1559.y = _maskLight;
                            } else {
                                _mask1559.z = _maskLight;
                            } // end if
                        } // end if
                    } // end if
                } // end if
            } // end if
        } // end if
        _outColor0045.xyz = _outColor0045.xyz*_mask1559;
    } // end if
    _TMP1576 = true;
    if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
        _TMP1574 = _outColor0045.xyz;
        _TMP1576 = false;
    } // end if
    if (_TMP1576) { // if begin
        _TMP1579 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1577 = _outColor0045.x;
            _TMP1579 = false;
        } // end if
        if (_TMP1579) { // if begin
            if (_outColor0045.x < 3.13080009E-03) { // if begin
                _TMP15 = _outColor0045.x*1.29200001E+01;
            } else {
                _TMP16 = pow(_outColor0045.x, 4.16660011E-01);
                _TMP15 = 1.05499995E+00*_TMP16 - 5.49999997E-02;
            } // end if
            _TMP1577 = _TMP15;
        } // end if
        _TMP1584 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1582 = _outColor0045.y;
            _TMP1584 = false;
        } // end if
        if (_TMP1584) { // if begin
            if (_outColor0045.y < 3.13080009E-03) { // if begin
                _TMP15 = _outColor0045.y*1.29200001E+01;
            } else {
                _TMP16 = pow(_outColor0045.y, 4.16660011E-01);
                _TMP15 = 1.05499995E+00*_TMP16 - 5.49999997E-02;
            } // end if
            _TMP1582 = _TMP15;
        } // end if
        _TMP1589 = true;
        if (_scaleInLinearGamma == 0.00000000E+00) { // if begin
            _TMP1587 = _outColor0045.z;
            _TMP1589 = false;
        } // end if
        if (_TMP1589) { // if begin
            if (_outColor0045.z < 3.13080009E-03) { // if begin
                _TMP15 = _outColor0045.z*1.29200001E+01;
            } else {
                _TMP16 = pow(_outColor0045.z, 4.16660011E-01);
                _TMP15 = 1.05499995E+00*_TMP16 - 5.49999997E-02;
            } // end if
            _TMP1587 = _TMP15;
        } // end if
        _TMP1574 = vec3(_TMP1577, _TMP1582, _TMP1587);
    } // end if
    _ret_0 = vec4(_TMP1574.x, _TMP1574.y, _TMP1574.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
