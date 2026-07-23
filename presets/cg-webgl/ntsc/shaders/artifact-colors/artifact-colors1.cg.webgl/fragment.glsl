// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/ntsc/shaders/artifact-colors -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: ntsc/shaders/artifact-colors/artifact-colors1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic F_COL
//semantic F_LUMA_LP
//semantic F_COL_BW
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic pi
//semantic tau
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size1 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float F_COL :  : _F_COL : -1 : 1
//var float F_LUMA_LP :  : _F_LUMA_LP : -1 : 1
//var float F_COL_BW :  : _F_COL_BW : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float pi :  : _pi : -1 : 1
//var float tau :  : _tau : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1
//default pi = 3.141593
//default tau = 6.283185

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
    vec2 _texCoord1;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP62;
float _TMP66;
float _TMP67;
float _TMP65;
float _TMP64;
float _TMP60;
float _TMP59;
float _TMP58;
uniform input _IN1;
float _phase0081;
float _wc0089;
float _wnd0091;
float _a0093;
float _a0095;
float _x0097;
float _a0099;
float _wa0101;
float _Fa0101;
float _wb0101;
float _Fb0101;
float _wnd0103;
float _a0105;
float _a0107;
float _x0109;
float _a0111;
float _x0113;
float _a0115;
vec4 _TMP116;
vec2 _uv0117;
vec2 _c0119;
vec4 _TMP120;
vec2 _uv0121;
vec2 _c0123;
float _wc0125;
float _wnd0127;
float _a0129;
float _a0131;
float _x0133;
float _a0135;
float _wa0137;
float _Fa0137;
float _wb0137;
float _Fb0137;
float _wnd0139;
float _a0141;
float _a0143;
float _x0145;
float _a0147;
float _x0149;
float _a0151;
vec4 _TMP152;
vec2 _uv0153;
vec2 _c0155;
vec4 _TMP156;
vec2 _uv0157;
vec2 _c0159;
float _wc0161;
float _wnd0163;
float _a0165;
float _a0167;
float _x0169;
float _a0171;
float _wa0173;
float _Fa0173;
float _wb0173;
float _Fb0173;
float _wnd0175;
float _a0177;
float _a0179;
float _x0181;
float _a0183;
float _x0185;
float _a0187;
vec4 _TMP188;
vec2 _uv0189;
vec2 _c0191;
vec4 _TMP192;
vec2 _uv0193;
vec2 _c0195;
float _wc0197;
float _wnd0199;
float _a0201;
float _a0203;
float _x0205;
float _a0207;
float _wa0209;
float _Fa0209;
float _wb0209;
float _Fb0209;
float _wnd0211;
float _a0213;
float _a0215;
float _x0217;
float _a0219;
float _x0221;
float _a0223;
vec4 _TMP224;
vec2 _uv0225;
vec2 _c0227;
vec4 _TMP228;
vec2 _uv0229;
vec2 _c0231;
float _wc0233;
float _wnd0235;
float _a0237;
float _a0239;
float _x0241;
float _a0243;
float _wa0245;
float _Fa0245;
float _wb0245;
float _Fb0245;
float _wnd0247;
float _a0249;
float _a0251;
float _x0253;
float _a0255;
float _x0257;
float _a0259;
vec4 _TMP260;
vec2 _uv0261;
vec2 _c0263;
vec4 _TMP264;
vec2 _uv0265;
vec2 _c0267;
float _wc0269;
float _wnd0271;
float _a0273;
float _a0275;
float _x0277;
float _a0279;
float _wa0281;
float _Fa0281;
float _wb0281;
float _Fb0281;
float _wnd0283;
float _a0285;
float _a0287;
float _x0289;
float _a0291;
float _x0293;
float _a0295;
vec4 _TMP296;
vec2 _uv0297;
vec2 _c0299;
vec4 _TMP300;
vec2 _uv0301;
vec2 _c0303;
float _wc0305;
float _wnd0307;
float _a0309;
float _a0311;
float _x0313;
float _a0315;
float _wa0317;
float _Fa0317;
float _wb0317;
float _Fb0317;
float _wnd0319;
float _a0321;
float _a0323;
float _x0325;
float _a0327;
float _x0329;
float _a0331;
vec4 _TMP332;
vec2 _uv0333;
vec2 _c0335;
vec4 _TMP336;
vec2 _uv0337;
vec2 _c0339;
float _wc0341;
float _wnd0343;
float _a0345;
float _a0347;
float _x0349;
float _a0351;
float _wa0353;
float _Fa0353;
float _wb0353;
float _Fb0353;
float _wnd0355;
float _a0357;
float _a0359;
float _x0361;
float _a0363;
float _x0365;
float _a0367;
vec4 _TMP368;
vec2 _uv0369;
vec2 _c0371;
vec4 _TMP372;
vec2 _uv0373;
vec2 _c0375;
float _wc0377;
float _wnd0379;
float _a0381;
float _a0383;
float _x0385;
float _a0387;
float _wa0389;
float _Fa0389;
float _wb0389;
float _Fb0389;
float _wnd0391;
float _a0393;
float _a0395;
float _x0397;
float _a0399;
float _x0401;
float _a0403;
vec4 _TMP404;
vec2 _uv0405;
vec2 _c0407;
vec4 _TMP408;
vec2 _uv0409;
vec2 _c0411;
float _wc0413;
float _wnd0415;
float _a0417;
float _a0419;
float _x0421;
float _a0423;
float _wa0425;
float _Fa0425;
float _wb0425;
float _Fb0425;
float _wnd0427;
float _a0429;
float _a0431;
float _x0433;
float _a0435;
float _x0437;
float _a0439;
vec4 _TMP440;
vec2 _uv0441;
vec2 _c0443;
vec4 _TMP444;
vec2 _uv0445;
vec2 _c0447;
float _wc0449;
float _wnd0451;
float _a0453;
float _a0455;
float _x0457;
float _a0459;
float _wa0461;
float _Fa0461;
float _wb0461;
float _Fb0461;
float _wnd0463;
float _a0465;
float _a0467;
float _x0469;
float _a0471;
float _x0473;
float _a0475;
vec4 _TMP476;
vec2 _uv0477;
vec2 _c0479;
vec4 _TMP480;
vec2 _uv0481;
vec2 _c0483;
float _wc0485;
float _wnd0487;
float _a0489;
float _a0491;
float _x0493;
float _a0495;
float _wa0497;
float _Fa0497;
float _wb0497;
float _Fb0497;
float _wnd0499;
float _a0501;
float _a0503;
float _x0505;
float _a0507;
float _x0509;
float _a0511;
vec4 _TMP512;
vec2 _uv0513;
vec2 _c0515;
vec4 _TMP516;
vec2 _uv0517;
vec2 _c0519;
float _wc0521;
float _wnd0523;
float _a0525;
float _a0527;
float _x0529;
float _a0531;
float _wa0533;
float _Fa0533;
float _wb0533;
float _Fb0533;
float _wnd0535;
float _a0537;
float _a0539;
float _x0541;
float _a0543;
float _x0545;
float _a0547;
vec4 _TMP548;
vec2 _uv0549;
vec2 _c0551;
vec4 _TMP552;
vec2 _uv0553;
vec2 _c0555;
float _wc0557;
float _wnd0559;
float _a0561;
float _a0563;
float _x0565;
float _a0567;
float _wa0569;
float _Fa0569;
float _wb0569;
float _Fb0569;
float _wnd0571;
float _a0573;
float _a0575;
float _x0577;
float _a0579;
float _x0581;
float _a0583;
vec4 _TMP584;
vec2 _uv0585;
vec2 _c0587;
vec4 _TMP588;
vec2 _uv0589;
vec2 _c0591;
float _wc0593;
float _wnd0595;
float _a0597;
float _a0599;
vec4 _TMP620;
vec2 _uv0621;
vec2 _c0623;
float _wc0629;
float _wnd0631;
float _a0633;
float _a0635;
float _x0637;
float _a0639;
float _wa0641;
float _Fa0641;
float _wb0641;
float _Fb0641;
float _wnd0643;
float _a0645;
float _a0647;
float _x0649;
float _a0651;
float _x0653;
float _a0655;
vec4 _TMP656;
vec2 _uv0657;
vec2 _c0659;
vec4 _TMP660;
vec2 _uv0661;
vec2 _c0663;
float _wc0665;
float _wnd0667;
float _a0669;
float _a0671;
float _x0673;
float _a0675;
float _wa0677;
float _Fa0677;
float _wb0677;
float _Fb0677;
float _wnd0679;
float _a0681;
float _a0683;
float _x0685;
float _a0687;
float _x0689;
float _a0691;
vec4 _TMP692;
vec2 _uv0693;
vec2 _c0695;
vec4 _TMP696;
vec2 _uv0697;
vec2 _c0699;
float _wc0701;
float _wnd0703;
float _a0705;
float _a0707;
float _x0709;
float _a0711;
float _wa0713;
float _Fa0713;
float _wb0713;
float _Fb0713;
float _wnd0715;
float _a0717;
float _a0719;
float _x0721;
float _a0723;
float _x0725;
float _a0727;
vec4 _TMP728;
vec2 _uv0729;
vec2 _c0731;
vec4 _TMP732;
vec2 _uv0733;
vec2 _c0735;
float _wc0737;
float _wnd0739;
float _a0741;
float _a0743;
float _x0745;
float _a0747;
float _wa0749;
float _Fa0749;
float _wb0749;
float _Fb0749;
float _wnd0751;
float _a0753;
float _a0755;
float _x0757;
float _a0759;
float _x0761;
float _a0763;
vec4 _TMP764;
vec2 _uv0765;
vec2 _c0767;
vec4 _TMP768;
vec2 _uv0769;
vec2 _c0771;
float _wc0773;
float _wnd0775;
float _a0777;
float _a0779;
float _x0781;
float _a0783;
float _wa0785;
float _Fa0785;
float _wb0785;
float _Fb0785;
float _wnd0787;
float _a0789;
float _a0791;
float _x0793;
float _a0795;
float _x0797;
float _a0799;
vec4 _TMP800;
vec2 _uv0801;
vec2 _c0803;
vec4 _TMP804;
vec2 _uv0805;
vec2 _c0807;
float _wc0809;
float _wnd0811;
float _a0813;
float _a0815;
float _x0817;
float _a0819;
float _wa0821;
float _Fa0821;
float _wb0821;
float _Fb0821;
float _wnd0823;
float _a0825;
float _a0827;
float _x0829;
float _a0831;
float _x0833;
float _a0835;
vec4 _TMP836;
vec2 _uv0837;
vec2 _c0839;
vec4 _TMP840;
vec2 _uv0841;
vec2 _c0843;
float _wc0845;
float _wnd0847;
float _a0849;
float _a0851;
float _x0853;
float _a0855;
float _wa0857;
float _Fa0857;
float _wb0857;
float _Fb0857;
float _wnd0859;
float _a0861;
float _a0863;
float _x0865;
float _a0867;
float _x0869;
float _a0871;
vec4 _TMP872;
vec2 _uv0873;
vec2 _c0875;
vec4 _TMP876;
vec2 _uv0877;
vec2 _c0879;
float _wc0881;
float _wnd0883;
float _a0885;
float _a0887;
float _x0889;
float _a0891;
float _wa0893;
float _Fa0893;
float _wb0893;
float _Fb0893;
float _wnd0895;
float _a0897;
float _a0899;
float _x0901;
float _a0903;
float _x0905;
float _a0907;
vec4 _TMP908;
vec2 _uv0909;
vec2 _c0911;
vec4 _TMP912;
vec2 _uv0913;
vec2 _c0915;
float _wc0917;
float _wnd0919;
float _a0921;
float _a0923;
float _x0925;
float _a0927;
float _wa0929;
float _Fa0929;
float _wb0929;
float _Fb0929;
float _wnd0931;
float _a0933;
float _a0935;
float _x0937;
float _a0939;
float _x0941;
float _a0943;
vec4 _TMP944;
vec2 _uv0945;
vec2 _c0947;
vec4 _TMP948;
vec2 _uv0949;
vec2 _c0951;
float _wc0953;
float _wnd0955;
float _a0957;
float _a0959;
float _x0961;
float _a0963;
float _wa0965;
float _Fa0965;
float _wb0965;
float _Fb0965;
float _wnd0967;
float _a0969;
float _a0971;
float _x0973;
float _a0975;
float _x0977;
float _a0979;
vec4 _TMP980;
vec2 _uv0981;
vec2 _c0983;
vec4 _TMP984;
vec2 _uv0985;
vec2 _c0987;
float _wc0989;
float _wnd0991;
float _a0993;
float _a0995;
float _x0997;
float _a0999;
float _wa1001;
float _Fa1001;
float _wb1001;
float _Fb1001;
float _wnd1003;
float _a1005;
float _a1007;
float _x1009;
float _a1011;
float _x1013;
float _a1015;
vec4 _TMP1016;
vec2 _uv1017;
vec2 _c1019;
vec4 _TMP1020;
vec2 _uv1021;
vec2 _c1023;
float _wc1025;
float _wnd1027;
float _a1029;
float _a1031;
float _x1033;
float _a1035;
float _wa1037;
float _Fa1037;
float _wb1037;
float _Fb1037;
float _wnd1039;
float _a1041;
float _a1043;
float _x1045;
float _a1047;
float _x1049;
float _a1051;
vec4 _TMP1052;
vec2 _uv1053;
vec2 _c1055;
vec4 _TMP1056;
vec2 _uv1057;
vec2 _c1059;
float _wc1061;
float _wnd1063;
float _a1065;
float _a1067;
float _x1069;
float _a1071;
float _wa1073;
float _Fa1073;
float _wb1073;
float _Fb1073;
float _wnd1075;
float _a1077;
float _a1079;
float _x1081;
float _a1083;
float _x1085;
float _a1087;
vec4 _TMP1088;
vec2 _uv1089;
vec2 _c1091;
vec4 _TMP1092;
vec2 _uv1093;
vec2 _c1095;
float _wc1097;
float _wnd1099;
float _x1105;
float _a1107;
float _wa1109;
float _Fa1109;
float _wb1109;
float _Fb1109;
float _wnd1111;
float _x1117;
float _a1119;
float _x1121;
float _a1123;
vec4 _TMP1124;
vec2 _uv1125;
vec2 _c1127;
vec4 _TMP1128;
vec2 _uv1129;
vec2 _c1131;
vec2 _a1133;
uniform float _F_COL;
uniform float _F_LUMA_LP;
uniform float _F_COL_BW;
uniform sampler2D _decal;
uniform float _pi;
uniform float _tau;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _fc;
    float _Fcol;
    float _Fcolbw;
    float _Flumlp;
    float _n;
    float _y_sig;
    float _iq_sig;
    vec2 _cOsc;
    float _lp;
    float _bp;
    vec2 _iq_sig_mix;

    _fc = gl_TexCoord[0].xy*_IN1._output_size1.xy*(_IN1._texture_size1.xy/_IN1._video_size1.xy);
    _Fcol = _IN1._video_size1.x*_F_COL;
    _Fcolbw = _IN1._video_size1.x*(1.00000000E+00/_F_COL_BW);
    _Flumlp = _IN1._video_size1.x*_F_LUMA_LP;
    _n = floor(_fc.x);
    _TMP58 = floor(_n);
    _phase0081 = (_tau*_Fcol*_TMP58)/_IN1._video_size1.x;
    _TMP59 = cos(_phase0081);
    _TMP60 = sin(_phase0081);
    _cOsc = vec2(_TMP59, _TMP60);
    _n = _n + 1.45000000E+01;
    _wc0089 = _Flumlp/_IN1._video_size1.x;
    _a0093 = 2.00000000E+00*_pi;
    _TMP64 = cos(_a0093);
    _wnd0091 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0095 = 4.00000000E+00*_pi;
    _TMP65 = cos(_a0095);
    _wnd0091 = _wnd0091 + 7.99999982E-02*_TMP65;
    _x0097 = 2.00000000E+00*_wc0089*1.40000000E+01;
    if (_x0097 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0099 = _x0097*_pi;
        _TMP67 = sin(_a0099);
        _TMP66 = _TMP67/(_x0097*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0089*_wnd0091*_TMP66;
    _Fa0101 = _Fcol - _Fcolbw;
    _Fb0101 = _Fcol + _Fcolbw;
    _wa0101 = _Fa0101/_IN1._video_size1.x;
    _wb0101 = _Fb0101/_IN1._video_size1.x;
    _a0105 = 2.00000000E+00*_pi;
    _TMP64 = cos(_a0105);
    _wnd0103 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0107 = 4.00000000E+00*_pi;
    _TMP65 = cos(_a0107);
    _wnd0103 = _wnd0103 + 7.99999982E-02*_TMP65;
    _x0109 = 2.00000000E+00*_wb0101*1.40000000E+01;
    if (_x0109 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0111 = _x0109*_pi;
        _TMP67 = sin(_a0111);
        _TMP66 = _TMP67/(_x0109*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0113 = 2.00000000E+00*_wa0101*1.40000000E+01;
    if (_x0113 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0115 = _x0113*_pi;
        _TMP67 = sin(_a0115);
        _TMP66 = _TMP67/(_x0113*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0101 - _wa0101)*_wnd0103*(_TMP62 - _TMP66);
    _uv0117 = vec2(_n, _fc.y);
    _c0119 = _uv0117/_IN1._texture_size1.xy;
    _TMP116 = texture2D(_decal, _c0119);
    _y_sig = _TMP116.x*_lp;
    _uv0121 = vec2(_n, _fc.y);
    _c0123 = _uv0121/_IN1._texture_size1.xy;
    _TMP120 = texture2D(_decal, _c0123);
    _iq_sig = _TMP120.x*_bp;
    _wc0125 = _Flumlp/_IN1._video_size1.x;
    _a0129 = 2.00000000E+00*_pi*9.64285731E-01;
    _TMP64 = cos(_a0129);
    _wnd0127 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0131 = 4.00000000E+00*_pi*9.64285731E-01;
    _TMP65 = cos(_a0131);
    _wnd0127 = _wnd0127 + 7.99999982E-02*_TMP65;
    _x0133 = 2.00000000E+00*_wc0125*1.30000000E+01;
    if (_x0133 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0135 = _x0133*_pi;
        _TMP67 = sin(_a0135);
        _TMP66 = _TMP67/(_x0133*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0125*_wnd0127*_TMP66;
    _Fa0137 = _Fcol - _Fcolbw;
    _Fb0137 = _Fcol + _Fcolbw;
    _wa0137 = _Fa0137/_IN1._video_size1.x;
    _wb0137 = _Fb0137/_IN1._video_size1.x;
    _a0141 = 2.00000000E+00*_pi*9.64285731E-01;
    _TMP64 = cos(_a0141);
    _wnd0139 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0143 = 4.00000000E+00*_pi*9.64285731E-01;
    _TMP65 = cos(_a0143);
    _wnd0139 = _wnd0139 + 7.99999982E-02*_TMP65;
    _x0145 = 2.00000000E+00*_wb0137*1.30000000E+01;
    if (_x0145 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0147 = _x0145*_pi;
        _TMP67 = sin(_a0147);
        _TMP66 = _TMP67/(_x0145*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0149 = 2.00000000E+00*_wa0137*1.30000000E+01;
    if (_x0149 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0151 = _x0149*_pi;
        _TMP67 = sin(_a0151);
        _TMP66 = _TMP67/(_x0149*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0137 - _wa0137)*_wnd0139*(_TMP62 - _TMP66);
    _uv0153 = vec2(_n - 1.00000000E+00, _fc.y);
    _c0155 = _uv0153/_IN1._texture_size1.xy;
    _TMP152 = texture2D(_decal, _c0155);
    _y_sig = _y_sig + _TMP152.x*_lp;
    _uv0157 = vec2(_n - 1.00000000E+00, _fc.y);
    _c0159 = _uv0157/_IN1._texture_size1.xy;
    _TMP156 = texture2D(_decal, _c0159);
    _iq_sig = _iq_sig + _TMP156.x*_bp;
    _wc0161 = _Flumlp/_IN1._video_size1.x;
    _a0165 = 2.00000000E+00*_pi*9.28571403E-01;
    _TMP64 = cos(_a0165);
    _wnd0163 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0167 = 4.00000000E+00*_pi*9.28571403E-01;
    _TMP65 = cos(_a0167);
    _wnd0163 = _wnd0163 + 7.99999982E-02*_TMP65;
    _x0169 = 2.00000000E+00*_wc0161*1.20000000E+01;
    if (_x0169 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0171 = _x0169*_pi;
        _TMP67 = sin(_a0171);
        _TMP66 = _TMP67/(_x0169*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0161*_wnd0163*_TMP66;
    _Fa0173 = _Fcol - _Fcolbw;
    _Fb0173 = _Fcol + _Fcolbw;
    _wa0173 = _Fa0173/_IN1._video_size1.x;
    _wb0173 = _Fb0173/_IN1._video_size1.x;
    _a0177 = 2.00000000E+00*_pi*9.28571403E-01;
    _TMP64 = cos(_a0177);
    _wnd0175 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0179 = 4.00000000E+00*_pi*9.28571403E-01;
    _TMP65 = cos(_a0179);
    _wnd0175 = _wnd0175 + 7.99999982E-02*_TMP65;
    _x0181 = 2.00000000E+00*_wb0173*1.20000000E+01;
    if (_x0181 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0183 = _x0181*_pi;
        _TMP67 = sin(_a0183);
        _TMP66 = _TMP67/(_x0181*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0185 = 2.00000000E+00*_wa0173*1.20000000E+01;
    if (_x0185 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0187 = _x0185*_pi;
        _TMP67 = sin(_a0187);
        _TMP66 = _TMP67/(_x0185*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0173 - _wa0173)*_wnd0175*(_TMP62 - _TMP66);
    _uv0189 = vec2(_n - 2.00000000E+00, _fc.y);
    _c0191 = _uv0189/_IN1._texture_size1.xy;
    _TMP188 = texture2D(_decal, _c0191);
    _y_sig = _y_sig + _TMP188.x*_lp;
    _uv0193 = vec2(_n - 2.00000000E+00, _fc.y);
    _c0195 = _uv0193/_IN1._texture_size1.xy;
    _TMP192 = texture2D(_decal, _c0195);
    _iq_sig = _iq_sig + _TMP192.x*_bp;
    _wc0197 = _Flumlp/_IN1._video_size1.x;
    _a0201 = 2.00000000E+00*_pi*8.92857134E-01;
    _TMP64 = cos(_a0201);
    _wnd0199 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0203 = 4.00000000E+00*_pi*8.92857134E-01;
    _TMP65 = cos(_a0203);
    _wnd0199 = _wnd0199 + 7.99999982E-02*_TMP65;
    _x0205 = 2.00000000E+00*_wc0197*1.10000000E+01;
    if (_x0205 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0207 = _x0205*_pi;
        _TMP67 = sin(_a0207);
        _TMP66 = _TMP67/(_x0205*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0197*_wnd0199*_TMP66;
    _Fa0209 = _Fcol - _Fcolbw;
    _Fb0209 = _Fcol + _Fcolbw;
    _wa0209 = _Fa0209/_IN1._video_size1.x;
    _wb0209 = _Fb0209/_IN1._video_size1.x;
    _a0213 = 2.00000000E+00*_pi*8.92857134E-01;
    _TMP64 = cos(_a0213);
    _wnd0211 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0215 = 4.00000000E+00*_pi*8.92857134E-01;
    _TMP65 = cos(_a0215);
    _wnd0211 = _wnd0211 + 7.99999982E-02*_TMP65;
    _x0217 = 2.00000000E+00*_wb0209*1.10000000E+01;
    if (_x0217 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0219 = _x0217*_pi;
        _TMP67 = sin(_a0219);
        _TMP66 = _TMP67/(_x0217*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0221 = 2.00000000E+00*_wa0209*1.10000000E+01;
    if (_x0221 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0223 = _x0221*_pi;
        _TMP67 = sin(_a0223);
        _TMP66 = _TMP67/(_x0221*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0209 - _wa0209)*_wnd0211*(_TMP62 - _TMP66);
    _uv0225 = vec2(_n - 3.00000000E+00, _fc.y);
    _c0227 = _uv0225/_IN1._texture_size1.xy;
    _TMP224 = texture2D(_decal, _c0227);
    _y_sig = _y_sig + _TMP224.x*_lp;
    _uv0229 = vec2(_n - 3.00000000E+00, _fc.y);
    _c0231 = _uv0229/_IN1._texture_size1.xy;
    _TMP228 = texture2D(_decal, _c0231);
    _iq_sig = _iq_sig + _TMP228.x*_bp;
    _wc0233 = _Flumlp/_IN1._video_size1.x;
    _a0237 = 2.00000000E+00*_pi*8.57142866E-01;
    _TMP64 = cos(_a0237);
    _wnd0235 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0239 = 4.00000000E+00*_pi*8.57142866E-01;
    _TMP65 = cos(_a0239);
    _wnd0235 = _wnd0235 + 7.99999982E-02*_TMP65;
    _x0241 = 2.00000000E+00*_wc0233*1.00000000E+01;
    if (_x0241 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0243 = _x0241*_pi;
        _TMP67 = sin(_a0243);
        _TMP66 = _TMP67/(_x0241*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0233*_wnd0235*_TMP66;
    _Fa0245 = _Fcol - _Fcolbw;
    _Fb0245 = _Fcol + _Fcolbw;
    _wa0245 = _Fa0245/_IN1._video_size1.x;
    _wb0245 = _Fb0245/_IN1._video_size1.x;
    _a0249 = 2.00000000E+00*_pi*8.57142866E-01;
    _TMP64 = cos(_a0249);
    _wnd0247 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0251 = 4.00000000E+00*_pi*8.57142866E-01;
    _TMP65 = cos(_a0251);
    _wnd0247 = _wnd0247 + 7.99999982E-02*_TMP65;
    _x0253 = 2.00000000E+00*_wb0245*1.00000000E+01;
    if (_x0253 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0255 = _x0253*_pi;
        _TMP67 = sin(_a0255);
        _TMP66 = _TMP67/(_x0253*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0257 = 2.00000000E+00*_wa0245*1.00000000E+01;
    if (_x0257 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0259 = _x0257*_pi;
        _TMP67 = sin(_a0259);
        _TMP66 = _TMP67/(_x0257*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0245 - _wa0245)*_wnd0247*(_TMP62 - _TMP66);
    _uv0261 = vec2(_n - 4.00000000E+00, _fc.y);
    _c0263 = _uv0261/_IN1._texture_size1.xy;
    _TMP260 = texture2D(_decal, _c0263);
    _y_sig = _y_sig + _TMP260.x*_lp;
    _uv0265 = vec2(_n - 4.00000000E+00, _fc.y);
    _c0267 = _uv0265/_IN1._texture_size1.xy;
    _TMP264 = texture2D(_decal, _c0267);
    _iq_sig = _iq_sig + _TMP264.x*_bp;
    _wc0269 = _Flumlp/_IN1._video_size1.x;
    _a0273 = 2.00000000E+00*_pi*8.21428597E-01;
    _TMP64 = cos(_a0273);
    _wnd0271 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0275 = 4.00000000E+00*_pi*8.21428597E-01;
    _TMP65 = cos(_a0275);
    _wnd0271 = _wnd0271 + 7.99999982E-02*_TMP65;
    _x0277 = 2.00000000E+00*_wc0269*9.00000000E+00;
    if (_x0277 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0279 = _x0277*_pi;
        _TMP67 = sin(_a0279);
        _TMP66 = _TMP67/(_x0277*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0269*_wnd0271*_TMP66;
    _Fa0281 = _Fcol - _Fcolbw;
    _Fb0281 = _Fcol + _Fcolbw;
    _wa0281 = _Fa0281/_IN1._video_size1.x;
    _wb0281 = _Fb0281/_IN1._video_size1.x;
    _a0285 = 2.00000000E+00*_pi*8.21428597E-01;
    _TMP64 = cos(_a0285);
    _wnd0283 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0287 = 4.00000000E+00*_pi*8.21428597E-01;
    _TMP65 = cos(_a0287);
    _wnd0283 = _wnd0283 + 7.99999982E-02*_TMP65;
    _x0289 = 2.00000000E+00*_wb0281*9.00000000E+00;
    if (_x0289 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0291 = _x0289*_pi;
        _TMP67 = sin(_a0291);
        _TMP66 = _TMP67/(_x0289*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0293 = 2.00000000E+00*_wa0281*9.00000000E+00;
    if (_x0293 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0295 = _x0293*_pi;
        _TMP67 = sin(_a0295);
        _TMP66 = _TMP67/(_x0293*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0281 - _wa0281)*_wnd0283*(_TMP62 - _TMP66);
    _uv0297 = vec2(_n - 5.00000000E+00, _fc.y);
    _c0299 = _uv0297/_IN1._texture_size1.xy;
    _TMP296 = texture2D(_decal, _c0299);
    _y_sig = _y_sig + _TMP296.x*_lp;
    _uv0301 = vec2(_n - 5.00000000E+00, _fc.y);
    _c0303 = _uv0301/_IN1._texture_size1.xy;
    _TMP300 = texture2D(_decal, _c0303);
    _iq_sig = _iq_sig + _TMP300.x*_bp;
    _wc0305 = _Flumlp/_IN1._video_size1.x;
    _a0309 = 2.00000000E+00*_pi*7.85714269E-01;
    _TMP64 = cos(_a0309);
    _wnd0307 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0311 = 4.00000000E+00*_pi*7.85714269E-01;
    _TMP65 = cos(_a0311);
    _wnd0307 = _wnd0307 + 7.99999982E-02*_TMP65;
    _x0313 = 2.00000000E+00*_wc0305*8.00000000E+00;
    if (_x0313 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0315 = _x0313*_pi;
        _TMP67 = sin(_a0315);
        _TMP66 = _TMP67/(_x0313*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0305*_wnd0307*_TMP66;
    _Fa0317 = _Fcol - _Fcolbw;
    _Fb0317 = _Fcol + _Fcolbw;
    _wa0317 = _Fa0317/_IN1._video_size1.x;
    _wb0317 = _Fb0317/_IN1._video_size1.x;
    _a0321 = 2.00000000E+00*_pi*7.85714269E-01;
    _TMP64 = cos(_a0321);
    _wnd0319 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0323 = 4.00000000E+00*_pi*7.85714269E-01;
    _TMP65 = cos(_a0323);
    _wnd0319 = _wnd0319 + 7.99999982E-02*_TMP65;
    _x0325 = 2.00000000E+00*_wb0317*8.00000000E+00;
    if (_x0325 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0327 = _x0325*_pi;
        _TMP67 = sin(_a0327);
        _TMP66 = _TMP67/(_x0325*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0329 = 2.00000000E+00*_wa0317*8.00000000E+00;
    if (_x0329 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0331 = _x0329*_pi;
        _TMP67 = sin(_a0331);
        _TMP66 = _TMP67/(_x0329*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0317 - _wa0317)*_wnd0319*(_TMP62 - _TMP66);
    _uv0333 = vec2(_n - 6.00000000E+00, _fc.y);
    _c0335 = _uv0333/_IN1._texture_size1.xy;
    _TMP332 = texture2D(_decal, _c0335);
    _y_sig = _y_sig + _TMP332.x*_lp;
    _uv0337 = vec2(_n - 6.00000000E+00, _fc.y);
    _c0339 = _uv0337/_IN1._texture_size1.xy;
    _TMP336 = texture2D(_decal, _c0339);
    _iq_sig = _iq_sig + _TMP336.x*_bp;
    _wc0341 = _Flumlp/_IN1._video_size1.x;
    _a0345 = 2.00000000E+00*_pi*7.50000000E-01;
    _TMP64 = cos(_a0345);
    _wnd0343 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0347 = 4.00000000E+00*_pi*7.50000000E-01;
    _TMP65 = cos(_a0347);
    _wnd0343 = _wnd0343 + 7.99999982E-02*_TMP65;
    _x0349 = 2.00000000E+00*_wc0341*7.00000000E+00;
    if (_x0349 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0351 = _x0349*_pi;
        _TMP67 = sin(_a0351);
        _TMP66 = _TMP67/(_x0349*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0341*_wnd0343*_TMP66;
    _Fa0353 = _Fcol - _Fcolbw;
    _Fb0353 = _Fcol + _Fcolbw;
    _wa0353 = _Fa0353/_IN1._video_size1.x;
    _wb0353 = _Fb0353/_IN1._video_size1.x;
    _a0357 = 2.00000000E+00*_pi*7.50000000E-01;
    _TMP64 = cos(_a0357);
    _wnd0355 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0359 = 4.00000000E+00*_pi*7.50000000E-01;
    _TMP65 = cos(_a0359);
    _wnd0355 = _wnd0355 + 7.99999982E-02*_TMP65;
    _x0361 = 2.00000000E+00*_wb0353*7.00000000E+00;
    if (_x0361 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0363 = _x0361*_pi;
        _TMP67 = sin(_a0363);
        _TMP66 = _TMP67/(_x0361*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0365 = 2.00000000E+00*_wa0353*7.00000000E+00;
    if (_x0365 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0367 = _x0365*_pi;
        _TMP67 = sin(_a0367);
        _TMP66 = _TMP67/(_x0365*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0353 - _wa0353)*_wnd0355*(_TMP62 - _TMP66);
    _uv0369 = vec2(_n - 7.00000000E+00, _fc.y);
    _c0371 = _uv0369/_IN1._texture_size1.xy;
    _TMP368 = texture2D(_decal, _c0371);
    _y_sig = _y_sig + _TMP368.x*_lp;
    _uv0373 = vec2(_n - 7.00000000E+00, _fc.y);
    _c0375 = _uv0373/_IN1._texture_size1.xy;
    _TMP372 = texture2D(_decal, _c0375);
    _iq_sig = _iq_sig + _TMP372.x*_bp;
    _wc0377 = _Flumlp/_IN1._video_size1.x;
    _a0381 = 2.00000000E+00*_pi*7.14285731E-01;
    _TMP64 = cos(_a0381);
    _wnd0379 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0383 = 4.00000000E+00*_pi*7.14285731E-01;
    _TMP65 = cos(_a0383);
    _wnd0379 = _wnd0379 + 7.99999982E-02*_TMP65;
    _x0385 = 2.00000000E+00*_wc0377*6.00000000E+00;
    if (_x0385 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0387 = _x0385*_pi;
        _TMP67 = sin(_a0387);
        _TMP66 = _TMP67/(_x0385*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0377*_wnd0379*_TMP66;
    _Fa0389 = _Fcol - _Fcolbw;
    _Fb0389 = _Fcol + _Fcolbw;
    _wa0389 = _Fa0389/_IN1._video_size1.x;
    _wb0389 = _Fb0389/_IN1._video_size1.x;
    _a0393 = 2.00000000E+00*_pi*7.14285731E-01;
    _TMP64 = cos(_a0393);
    _wnd0391 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0395 = 4.00000000E+00*_pi*7.14285731E-01;
    _TMP65 = cos(_a0395);
    _wnd0391 = _wnd0391 + 7.99999982E-02*_TMP65;
    _x0397 = 2.00000000E+00*_wb0389*6.00000000E+00;
    if (_x0397 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0399 = _x0397*_pi;
        _TMP67 = sin(_a0399);
        _TMP66 = _TMP67/(_x0397*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0401 = 2.00000000E+00*_wa0389*6.00000000E+00;
    if (_x0401 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0403 = _x0401*_pi;
        _TMP67 = sin(_a0403);
        _TMP66 = _TMP67/(_x0401*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0389 - _wa0389)*_wnd0391*(_TMP62 - _TMP66);
    _uv0405 = vec2(_n - 8.00000000E+00, _fc.y);
    _c0407 = _uv0405/_IN1._texture_size1.xy;
    _TMP404 = texture2D(_decal, _c0407);
    _y_sig = _y_sig + _TMP404.x*_lp;
    _uv0409 = vec2(_n - 8.00000000E+00, _fc.y);
    _c0411 = _uv0409/_IN1._texture_size1.xy;
    _TMP408 = texture2D(_decal, _c0411);
    _iq_sig = _iq_sig + _TMP408.x*_bp;
    _wc0413 = _Flumlp/_IN1._video_size1.x;
    _a0417 = 2.00000000E+00*_pi*6.78571403E-01;
    _TMP64 = cos(_a0417);
    _wnd0415 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0419 = 4.00000000E+00*_pi*6.78571403E-01;
    _TMP65 = cos(_a0419);
    _wnd0415 = _wnd0415 + 7.99999982E-02*_TMP65;
    _x0421 = 2.00000000E+00*_wc0413*5.00000000E+00;
    if (_x0421 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0423 = _x0421*_pi;
        _TMP67 = sin(_a0423);
        _TMP66 = _TMP67/(_x0421*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0413*_wnd0415*_TMP66;
    _Fa0425 = _Fcol - _Fcolbw;
    _Fb0425 = _Fcol + _Fcolbw;
    _wa0425 = _Fa0425/_IN1._video_size1.x;
    _wb0425 = _Fb0425/_IN1._video_size1.x;
    _a0429 = 2.00000000E+00*_pi*6.78571403E-01;
    _TMP64 = cos(_a0429);
    _wnd0427 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0431 = 4.00000000E+00*_pi*6.78571403E-01;
    _TMP65 = cos(_a0431);
    _wnd0427 = _wnd0427 + 7.99999982E-02*_TMP65;
    _x0433 = 2.00000000E+00*_wb0425*5.00000000E+00;
    if (_x0433 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0435 = _x0433*_pi;
        _TMP67 = sin(_a0435);
        _TMP66 = _TMP67/(_x0433*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0437 = 2.00000000E+00*_wa0425*5.00000000E+00;
    if (_x0437 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0439 = _x0437*_pi;
        _TMP67 = sin(_a0439);
        _TMP66 = _TMP67/(_x0437*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0425 - _wa0425)*_wnd0427*(_TMP62 - _TMP66);
    _uv0441 = vec2(_n - 9.00000000E+00, _fc.y);
    _c0443 = _uv0441/_IN1._texture_size1.xy;
    _TMP440 = texture2D(_decal, _c0443);
    _y_sig = _y_sig + _TMP440.x*_lp;
    _uv0445 = vec2(_n - 9.00000000E+00, _fc.y);
    _c0447 = _uv0445/_IN1._texture_size1.xy;
    _TMP444 = texture2D(_decal, _c0447);
    _iq_sig = _iq_sig + _TMP444.x*_bp;
    _wc0449 = _Flumlp/_IN1._video_size1.x;
    _a0453 = 2.00000000E+00*_pi*6.42857134E-01;
    _TMP64 = cos(_a0453);
    _wnd0451 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0455 = 4.00000000E+00*_pi*6.42857134E-01;
    _TMP65 = cos(_a0455);
    _wnd0451 = _wnd0451 + 7.99999982E-02*_TMP65;
    _x0457 = 2.00000000E+00*_wc0449*4.00000000E+00;
    if (_x0457 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0459 = _x0457*_pi;
        _TMP67 = sin(_a0459);
        _TMP66 = _TMP67/(_x0457*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0449*_wnd0451*_TMP66;
    _Fa0461 = _Fcol - _Fcolbw;
    _Fb0461 = _Fcol + _Fcolbw;
    _wa0461 = _Fa0461/_IN1._video_size1.x;
    _wb0461 = _Fb0461/_IN1._video_size1.x;
    _a0465 = 2.00000000E+00*_pi*6.42857134E-01;
    _TMP64 = cos(_a0465);
    _wnd0463 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0467 = 4.00000000E+00*_pi*6.42857134E-01;
    _TMP65 = cos(_a0467);
    _wnd0463 = _wnd0463 + 7.99999982E-02*_TMP65;
    _x0469 = 2.00000000E+00*_wb0461*4.00000000E+00;
    if (_x0469 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0471 = _x0469*_pi;
        _TMP67 = sin(_a0471);
        _TMP66 = _TMP67/(_x0469*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0473 = 2.00000000E+00*_wa0461*4.00000000E+00;
    if (_x0473 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0475 = _x0473*_pi;
        _TMP67 = sin(_a0475);
        _TMP66 = _TMP67/(_x0473*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0461 - _wa0461)*_wnd0463*(_TMP62 - _TMP66);
    _uv0477 = vec2(_n - 1.00000000E+01, _fc.y);
    _c0479 = _uv0477/_IN1._texture_size1.xy;
    _TMP476 = texture2D(_decal, _c0479);
    _y_sig = _y_sig + _TMP476.x*_lp;
    _uv0481 = vec2(_n - 1.00000000E+01, _fc.y);
    _c0483 = _uv0481/_IN1._texture_size1.xy;
    _TMP480 = texture2D(_decal, _c0483);
    _iq_sig = _iq_sig + _TMP480.x*_bp;
    _wc0485 = _Flumlp/_IN1._video_size1.x;
    _a0489 = 2.00000000E+00*_pi*6.07142866E-01;
    _TMP64 = cos(_a0489);
    _wnd0487 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0491 = 4.00000000E+00*_pi*6.07142866E-01;
    _TMP65 = cos(_a0491);
    _wnd0487 = _wnd0487 + 7.99999982E-02*_TMP65;
    _x0493 = 2.00000000E+00*_wc0485*3.00000000E+00;
    if (_x0493 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0495 = _x0493*_pi;
        _TMP67 = sin(_a0495);
        _TMP66 = _TMP67/(_x0493*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0485*_wnd0487*_TMP66;
    _Fa0497 = _Fcol - _Fcolbw;
    _Fb0497 = _Fcol + _Fcolbw;
    _wa0497 = _Fa0497/_IN1._video_size1.x;
    _wb0497 = _Fb0497/_IN1._video_size1.x;
    _a0501 = 2.00000000E+00*_pi*6.07142866E-01;
    _TMP64 = cos(_a0501);
    _wnd0499 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0503 = 4.00000000E+00*_pi*6.07142866E-01;
    _TMP65 = cos(_a0503);
    _wnd0499 = _wnd0499 + 7.99999982E-02*_TMP65;
    _x0505 = 2.00000000E+00*_wb0497*3.00000000E+00;
    if (_x0505 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0507 = _x0505*_pi;
        _TMP67 = sin(_a0507);
        _TMP66 = _TMP67/(_x0505*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0509 = 2.00000000E+00*_wa0497*3.00000000E+00;
    if (_x0509 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0511 = _x0509*_pi;
        _TMP67 = sin(_a0511);
        _TMP66 = _TMP67/(_x0509*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0497 - _wa0497)*_wnd0499*(_TMP62 - _TMP66);
    _uv0513 = vec2(_n - 1.10000000E+01, _fc.y);
    _c0515 = _uv0513/_IN1._texture_size1.xy;
    _TMP512 = texture2D(_decal, _c0515);
    _y_sig = _y_sig + _TMP512.x*_lp;
    _uv0517 = vec2(_n - 1.10000000E+01, _fc.y);
    _c0519 = _uv0517/_IN1._texture_size1.xy;
    _TMP516 = texture2D(_decal, _c0519);
    _iq_sig = _iq_sig + _TMP516.x*_bp;
    _wc0521 = _Flumlp/_IN1._video_size1.x;
    _a0525 = 2.00000000E+00*_pi*5.71428597E-01;
    _TMP64 = cos(_a0525);
    _wnd0523 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0527 = 4.00000000E+00*_pi*5.71428597E-01;
    _TMP65 = cos(_a0527);
    _wnd0523 = _wnd0523 + 7.99999982E-02*_TMP65;
    _x0529 = 2.00000000E+00*_wc0521*2.00000000E+00;
    if (_x0529 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0531 = _x0529*_pi;
        _TMP67 = sin(_a0531);
        _TMP66 = _TMP67/(_x0529*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0521*_wnd0523*_TMP66;
    _Fa0533 = _Fcol - _Fcolbw;
    _Fb0533 = _Fcol + _Fcolbw;
    _wa0533 = _Fa0533/_IN1._video_size1.x;
    _wb0533 = _Fb0533/_IN1._video_size1.x;
    _a0537 = 2.00000000E+00*_pi*5.71428597E-01;
    _TMP64 = cos(_a0537);
    _wnd0535 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0539 = 4.00000000E+00*_pi*5.71428597E-01;
    _TMP65 = cos(_a0539);
    _wnd0535 = _wnd0535 + 7.99999982E-02*_TMP65;
    _x0541 = 2.00000000E+00*_wb0533*2.00000000E+00;
    if (_x0541 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0543 = _x0541*_pi;
        _TMP67 = sin(_a0543);
        _TMP66 = _TMP67/(_x0541*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0545 = 2.00000000E+00*_wa0533*2.00000000E+00;
    if (_x0545 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0547 = _x0545*_pi;
        _TMP67 = sin(_a0547);
        _TMP66 = _TMP67/(_x0545*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0533 - _wa0533)*_wnd0535*(_TMP62 - _TMP66);
    _uv0549 = vec2(_n - 1.20000000E+01, _fc.y);
    _c0551 = _uv0549/_IN1._texture_size1.xy;
    _TMP548 = texture2D(_decal, _c0551);
    _y_sig = _y_sig + _TMP548.x*_lp;
    _uv0553 = vec2(_n - 1.20000000E+01, _fc.y);
    _c0555 = _uv0553/_IN1._texture_size1.xy;
    _TMP552 = texture2D(_decal, _c0555);
    _iq_sig = _iq_sig + _TMP552.x*_bp;
    _wc0557 = _Flumlp/_IN1._video_size1.x;
    _a0561 = 2.00000000E+00*_pi*5.35714269E-01;
    _TMP64 = cos(_a0561);
    _wnd0559 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0563 = 4.00000000E+00*_pi*5.35714269E-01;
    _TMP65 = cos(_a0563);
    _wnd0559 = _wnd0559 + 7.99999982E-02*_TMP65;
    _x0565 = 2.00000000E+00*_wc0557;
    if (_x0565 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0567 = _x0565*_pi;
        _TMP67 = sin(_a0567);
        _TMP66 = _TMP67/(_x0565*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0557*_wnd0559*_TMP66;
    _Fa0569 = _Fcol - _Fcolbw;
    _Fb0569 = _Fcol + _Fcolbw;
    _wa0569 = _Fa0569/_IN1._video_size1.x;
    _wb0569 = _Fb0569/_IN1._video_size1.x;
    _a0573 = 2.00000000E+00*_pi*5.35714269E-01;
    _TMP64 = cos(_a0573);
    _wnd0571 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0575 = 4.00000000E+00*_pi*5.35714269E-01;
    _TMP65 = cos(_a0575);
    _wnd0571 = _wnd0571 + 7.99999982E-02*_TMP65;
    _x0577 = 2.00000000E+00*_wb0569;
    if (_x0577 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0579 = _x0577*_pi;
        _TMP67 = sin(_a0579);
        _TMP66 = _TMP67/(_x0577*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0581 = 2.00000000E+00*_wa0569;
    if (_x0581 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0583 = _x0581*_pi;
        _TMP67 = sin(_a0583);
        _TMP66 = _TMP67/(_x0581*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0569 - _wa0569)*_wnd0571*(_TMP62 - _TMP66);
    _uv0585 = vec2(_n - 1.30000000E+01, _fc.y);
    _c0587 = _uv0585/_IN1._texture_size1.xy;
    _TMP584 = texture2D(_decal, _c0587);
    _y_sig = _y_sig + _TMP584.x*_lp;
    _uv0589 = vec2(_n - 1.30000000E+01, _fc.y);
    _c0591 = _uv0589/_IN1._texture_size1.xy;
    _TMP588 = texture2D(_decal, _c0591);
    _iq_sig = _iq_sig + _TMP588.x*_bp;
    _wc0593 = _Flumlp/_IN1._video_size1.x;
    _a0597 = 2.00000000E+00*_pi*5.00000000E-01;
    _TMP64 = cos(_a0597);
    _wnd0595 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0599 = 4.00000000E+00*_pi*5.00000000E-01;
    _TMP65 = cos(_a0599);
    _wnd0595 = _wnd0595 + 7.99999982E-02*_TMP65;
    _lp = 2.00000000E+00*_wc0593*_wnd0595;
    _uv0621 = vec2(_n - 1.40000000E+01, _fc.y);
    _c0623 = _uv0621/_IN1._texture_size1.xy;
    _TMP620 = texture2D(_decal, _c0623);
    _y_sig = _y_sig + _TMP620.x*_lp;
    _wc0629 = _Flumlp/_IN1._video_size1.x;
    _a0633 = 2.00000000E+00*_pi*4.64285702E-01;
    _TMP64 = cos(_a0633);
    _wnd0631 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0635 = 4.00000000E+00*_pi*4.64285702E-01;
    _TMP65 = cos(_a0635);
    _wnd0631 = _wnd0631 + 7.99999982E-02*_TMP65;
    _x0637 = -(2.00000000E+00*_wc0629);
    if (_x0637 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0639 = _x0637*_pi;
        _TMP67 = sin(_a0639);
        _TMP66 = _TMP67/(_x0637*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0629*_wnd0631*_TMP66;
    _Fa0641 = _Fcol - _Fcolbw;
    _Fb0641 = _Fcol + _Fcolbw;
    _wa0641 = _Fa0641/_IN1._video_size1.x;
    _wb0641 = _Fb0641/_IN1._video_size1.x;
    _a0645 = 2.00000000E+00*_pi*4.64285702E-01;
    _TMP64 = cos(_a0645);
    _wnd0643 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0647 = 4.00000000E+00*_pi*4.64285702E-01;
    _TMP65 = cos(_a0647);
    _wnd0643 = _wnd0643 + 7.99999982E-02*_TMP65;
    _x0649 = -(2.00000000E+00*_wb0641);
    if (_x0649 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0651 = _x0649*_pi;
        _TMP67 = sin(_a0651);
        _TMP66 = _TMP67/(_x0649*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0653 = -(2.00000000E+00*_wa0641);
    if (_x0653 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0655 = _x0653*_pi;
        _TMP67 = sin(_a0655);
        _TMP66 = _TMP67/(_x0653*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0641 - _wa0641)*_wnd0643*(_TMP62 - _TMP66);
    _uv0657 = vec2(_n - 1.50000000E+01, _fc.y);
    _c0659 = _uv0657/_IN1._texture_size1.xy;
    _TMP656 = texture2D(_decal, _c0659);
    _y_sig = _y_sig + _TMP656.x*_lp;
    _uv0661 = vec2(_n - 1.50000000E+01, _fc.y);
    _c0663 = _uv0661/_IN1._texture_size1.xy;
    _TMP660 = texture2D(_decal, _c0663);
    _iq_sig = _iq_sig + _TMP660.x*_bp;
    _wc0665 = _Flumlp/_IN1._video_size1.x;
    _a0669 = 2.00000000E+00*_pi*4.28571433E-01;
    _TMP64 = cos(_a0669);
    _wnd0667 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0671 = 4.00000000E+00*_pi*4.28571433E-01;
    _TMP65 = cos(_a0671);
    _wnd0667 = _wnd0667 + 7.99999982E-02*_TMP65;
    _x0673 = 2.00000000E+00*_wc0665*-2.00000000E+00;
    if (_x0673 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0675 = _x0673*_pi;
        _TMP67 = sin(_a0675);
        _TMP66 = _TMP67/(_x0673*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0665*_wnd0667*_TMP66;
    _Fa0677 = _Fcol - _Fcolbw;
    _Fb0677 = _Fcol + _Fcolbw;
    _wa0677 = _Fa0677/_IN1._video_size1.x;
    _wb0677 = _Fb0677/_IN1._video_size1.x;
    _a0681 = 2.00000000E+00*_pi*4.28571433E-01;
    _TMP64 = cos(_a0681);
    _wnd0679 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0683 = 4.00000000E+00*_pi*4.28571433E-01;
    _TMP65 = cos(_a0683);
    _wnd0679 = _wnd0679 + 7.99999982E-02*_TMP65;
    _x0685 = 2.00000000E+00*_wb0677*-2.00000000E+00;
    if (_x0685 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0687 = _x0685*_pi;
        _TMP67 = sin(_a0687);
        _TMP66 = _TMP67/(_x0685*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0689 = 2.00000000E+00*_wa0677*-2.00000000E+00;
    if (_x0689 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0691 = _x0689*_pi;
        _TMP67 = sin(_a0691);
        _TMP66 = _TMP67/(_x0689*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0677 - _wa0677)*_wnd0679*(_TMP62 - _TMP66);
    _uv0693 = vec2(_n - 1.60000000E+01, _fc.y);
    _c0695 = _uv0693/_IN1._texture_size1.xy;
    _TMP692 = texture2D(_decal, _c0695);
    _y_sig = _y_sig + _TMP692.x*_lp;
    _uv0697 = vec2(_n - 1.60000000E+01, _fc.y);
    _c0699 = _uv0697/_IN1._texture_size1.xy;
    _TMP696 = texture2D(_decal, _c0699);
    _iq_sig = _iq_sig + _TMP696.x*_bp;
    _wc0701 = _Flumlp/_IN1._video_size1.x;
    _a0705 = 2.00000000E+00*_pi*3.92857134E-01;
    _TMP64 = cos(_a0705);
    _wnd0703 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0707 = 4.00000000E+00*_pi*3.92857134E-01;
    _TMP65 = cos(_a0707);
    _wnd0703 = _wnd0703 + 7.99999982E-02*_TMP65;
    _x0709 = 2.00000000E+00*_wc0701*-3.00000000E+00;
    if (_x0709 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0711 = _x0709*_pi;
        _TMP67 = sin(_a0711);
        _TMP66 = _TMP67/(_x0709*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0701*_wnd0703*_TMP66;
    _Fa0713 = _Fcol - _Fcolbw;
    _Fb0713 = _Fcol + _Fcolbw;
    _wa0713 = _Fa0713/_IN1._video_size1.x;
    _wb0713 = _Fb0713/_IN1._video_size1.x;
    _a0717 = 2.00000000E+00*_pi*3.92857134E-01;
    _TMP64 = cos(_a0717);
    _wnd0715 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0719 = 4.00000000E+00*_pi*3.92857134E-01;
    _TMP65 = cos(_a0719);
    _wnd0715 = _wnd0715 + 7.99999982E-02*_TMP65;
    _x0721 = 2.00000000E+00*_wb0713*-3.00000000E+00;
    if (_x0721 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0723 = _x0721*_pi;
        _TMP67 = sin(_a0723);
        _TMP66 = _TMP67/(_x0721*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0725 = 2.00000000E+00*_wa0713*-3.00000000E+00;
    if (_x0725 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0727 = _x0725*_pi;
        _TMP67 = sin(_a0727);
        _TMP66 = _TMP67/(_x0725*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0713 - _wa0713)*_wnd0715*(_TMP62 - _TMP66);
    _uv0729 = vec2(_n - 1.70000000E+01, _fc.y);
    _c0731 = _uv0729/_IN1._texture_size1.xy;
    _TMP728 = texture2D(_decal, _c0731);
    _y_sig = _y_sig + _TMP728.x*_lp;
    _uv0733 = vec2(_n - 1.70000000E+01, _fc.y);
    _c0735 = _uv0733/_IN1._texture_size1.xy;
    _TMP732 = texture2D(_decal, _c0735);
    _iq_sig = _iq_sig + _TMP732.x*_bp;
    _wc0737 = _Flumlp/_IN1._video_size1.x;
    _a0741 = 2.00000000E+00*_pi*3.57142866E-01;
    _TMP64 = cos(_a0741);
    _wnd0739 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0743 = 4.00000000E+00*_pi*3.57142866E-01;
    _TMP65 = cos(_a0743);
    _wnd0739 = _wnd0739 + 7.99999982E-02*_TMP65;
    _x0745 = 2.00000000E+00*_wc0737*-4.00000000E+00;
    if (_x0745 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0747 = _x0745*_pi;
        _TMP67 = sin(_a0747);
        _TMP66 = _TMP67/(_x0745*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0737*_wnd0739*_TMP66;
    _Fa0749 = _Fcol - _Fcolbw;
    _Fb0749 = _Fcol + _Fcolbw;
    _wa0749 = _Fa0749/_IN1._video_size1.x;
    _wb0749 = _Fb0749/_IN1._video_size1.x;
    _a0753 = 2.00000000E+00*_pi*3.57142866E-01;
    _TMP64 = cos(_a0753);
    _wnd0751 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0755 = 4.00000000E+00*_pi*3.57142866E-01;
    _TMP65 = cos(_a0755);
    _wnd0751 = _wnd0751 + 7.99999982E-02*_TMP65;
    _x0757 = 2.00000000E+00*_wb0749*-4.00000000E+00;
    if (_x0757 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0759 = _x0757*_pi;
        _TMP67 = sin(_a0759);
        _TMP66 = _TMP67/(_x0757*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0761 = 2.00000000E+00*_wa0749*-4.00000000E+00;
    if (_x0761 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0763 = _x0761*_pi;
        _TMP67 = sin(_a0763);
        _TMP66 = _TMP67/(_x0761*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0749 - _wa0749)*_wnd0751*(_TMP62 - _TMP66);
    _uv0765 = vec2(_n - 1.80000000E+01, _fc.y);
    _c0767 = _uv0765/_IN1._texture_size1.xy;
    _TMP764 = texture2D(_decal, _c0767);
    _y_sig = _y_sig + _TMP764.x*_lp;
    _uv0769 = vec2(_n - 1.80000000E+01, _fc.y);
    _c0771 = _uv0769/_IN1._texture_size1.xy;
    _TMP768 = texture2D(_decal, _c0771);
    _iq_sig = _iq_sig + _TMP768.x*_bp;
    _wc0773 = _Flumlp/_IN1._video_size1.x;
    _a0777 = 2.00000000E+00*_pi*3.21428567E-01;
    _TMP64 = cos(_a0777);
    _wnd0775 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0779 = 4.00000000E+00*_pi*3.21428567E-01;
    _TMP65 = cos(_a0779);
    _wnd0775 = _wnd0775 + 7.99999982E-02*_TMP65;
    _x0781 = 2.00000000E+00*_wc0773*-5.00000000E+00;
    if (_x0781 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0783 = _x0781*_pi;
        _TMP67 = sin(_a0783);
        _TMP66 = _TMP67/(_x0781*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0773*_wnd0775*_TMP66;
    _Fa0785 = _Fcol - _Fcolbw;
    _Fb0785 = _Fcol + _Fcolbw;
    _wa0785 = _Fa0785/_IN1._video_size1.x;
    _wb0785 = _Fb0785/_IN1._video_size1.x;
    _a0789 = 2.00000000E+00*_pi*3.21428567E-01;
    _TMP64 = cos(_a0789);
    _wnd0787 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0791 = 4.00000000E+00*_pi*3.21428567E-01;
    _TMP65 = cos(_a0791);
    _wnd0787 = _wnd0787 + 7.99999982E-02*_TMP65;
    _x0793 = 2.00000000E+00*_wb0785*-5.00000000E+00;
    if (_x0793 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0795 = _x0793*_pi;
        _TMP67 = sin(_a0795);
        _TMP66 = _TMP67/(_x0793*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0797 = 2.00000000E+00*_wa0785*-5.00000000E+00;
    if (_x0797 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0799 = _x0797*_pi;
        _TMP67 = sin(_a0799);
        _TMP66 = _TMP67/(_x0797*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0785 - _wa0785)*_wnd0787*(_TMP62 - _TMP66);
    _uv0801 = vec2(_n - 1.90000000E+01, _fc.y);
    _c0803 = _uv0801/_IN1._texture_size1.xy;
    _TMP800 = texture2D(_decal, _c0803);
    _y_sig = _y_sig + _TMP800.x*_lp;
    _uv0805 = vec2(_n - 1.90000000E+01, _fc.y);
    _c0807 = _uv0805/_IN1._texture_size1.xy;
    _TMP804 = texture2D(_decal, _c0807);
    _iq_sig = _iq_sig + _TMP804.x*_bp;
    _wc0809 = _Flumlp/_IN1._video_size1.x;
    _a0813 = 2.00000000E+00*_pi*2.85714298E-01;
    _TMP64 = cos(_a0813);
    _wnd0811 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0815 = 4.00000000E+00*_pi*2.85714298E-01;
    _TMP65 = cos(_a0815);
    _wnd0811 = _wnd0811 + 7.99999982E-02*_TMP65;
    _x0817 = 2.00000000E+00*_wc0809*-6.00000000E+00;
    if (_x0817 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0819 = _x0817*_pi;
        _TMP67 = sin(_a0819);
        _TMP66 = _TMP67/(_x0817*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0809*_wnd0811*_TMP66;
    _Fa0821 = _Fcol - _Fcolbw;
    _Fb0821 = _Fcol + _Fcolbw;
    _wa0821 = _Fa0821/_IN1._video_size1.x;
    _wb0821 = _Fb0821/_IN1._video_size1.x;
    _a0825 = 2.00000000E+00*_pi*2.85714298E-01;
    _TMP64 = cos(_a0825);
    _wnd0823 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0827 = 4.00000000E+00*_pi*2.85714298E-01;
    _TMP65 = cos(_a0827);
    _wnd0823 = _wnd0823 + 7.99999982E-02*_TMP65;
    _x0829 = 2.00000000E+00*_wb0821*-6.00000000E+00;
    if (_x0829 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0831 = _x0829*_pi;
        _TMP67 = sin(_a0831);
        _TMP66 = _TMP67/(_x0829*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0833 = 2.00000000E+00*_wa0821*-6.00000000E+00;
    if (_x0833 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0835 = _x0833*_pi;
        _TMP67 = sin(_a0835);
        _TMP66 = _TMP67/(_x0833*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0821 - _wa0821)*_wnd0823*(_TMP62 - _TMP66);
    _uv0837 = vec2(_n - 2.00000000E+01, _fc.y);
    _c0839 = _uv0837/_IN1._texture_size1.xy;
    _TMP836 = texture2D(_decal, _c0839);
    _y_sig = _y_sig + _TMP836.x*_lp;
    _uv0841 = vec2(_n - 2.00000000E+01, _fc.y);
    _c0843 = _uv0841/_IN1._texture_size1.xy;
    _TMP840 = texture2D(_decal, _c0843);
    _iq_sig = _iq_sig + _TMP840.x*_bp;
    _wc0845 = _Flumlp/_IN1._video_size1.x;
    _a0849 = 2.00000000E+00*_pi*2.50000000E-01;
    _TMP64 = cos(_a0849);
    _wnd0847 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0851 = 4.00000000E+00*_pi*2.50000000E-01;
    _TMP65 = cos(_a0851);
    _wnd0847 = _wnd0847 + 7.99999982E-02*_TMP65;
    _x0853 = 2.00000000E+00*_wc0845*-7.00000000E+00;
    if (_x0853 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0855 = _x0853*_pi;
        _TMP67 = sin(_a0855);
        _TMP66 = _TMP67/(_x0853*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0845*_wnd0847*_TMP66;
    _Fa0857 = _Fcol - _Fcolbw;
    _Fb0857 = _Fcol + _Fcolbw;
    _wa0857 = _Fa0857/_IN1._video_size1.x;
    _wb0857 = _Fb0857/_IN1._video_size1.x;
    _a0861 = 2.00000000E+00*_pi*2.50000000E-01;
    _TMP64 = cos(_a0861);
    _wnd0859 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0863 = 4.00000000E+00*_pi*2.50000000E-01;
    _TMP65 = cos(_a0863);
    _wnd0859 = _wnd0859 + 7.99999982E-02*_TMP65;
    _x0865 = 2.00000000E+00*_wb0857*-7.00000000E+00;
    if (_x0865 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0867 = _x0865*_pi;
        _TMP67 = sin(_a0867);
        _TMP66 = _TMP67/(_x0865*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0869 = 2.00000000E+00*_wa0857*-7.00000000E+00;
    if (_x0869 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0871 = _x0869*_pi;
        _TMP67 = sin(_a0871);
        _TMP66 = _TMP67/(_x0869*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0857 - _wa0857)*_wnd0859*(_TMP62 - _TMP66);
    _uv0873 = vec2(_n - 2.10000000E+01, _fc.y);
    _c0875 = _uv0873/_IN1._texture_size1.xy;
    _TMP872 = texture2D(_decal, _c0875);
    _y_sig = _y_sig + _TMP872.x*_lp;
    _uv0877 = vec2(_n - 2.10000000E+01, _fc.y);
    _c0879 = _uv0877/_IN1._texture_size1.xy;
    _TMP876 = texture2D(_decal, _c0879);
    _iq_sig = _iq_sig + _TMP876.x*_bp;
    _wc0881 = _Flumlp/_IN1._video_size1.x;
    _a0885 = 2.00000000E+00*_pi*2.14285716E-01;
    _TMP64 = cos(_a0885);
    _wnd0883 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0887 = 4.00000000E+00*_pi*2.14285716E-01;
    _TMP65 = cos(_a0887);
    _wnd0883 = _wnd0883 + 7.99999982E-02*_TMP65;
    _x0889 = 2.00000000E+00*_wc0881*-8.00000000E+00;
    if (_x0889 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0891 = _x0889*_pi;
        _TMP67 = sin(_a0891);
        _TMP66 = _TMP67/(_x0889*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0881*_wnd0883*_TMP66;
    _Fa0893 = _Fcol - _Fcolbw;
    _Fb0893 = _Fcol + _Fcolbw;
    _wa0893 = _Fa0893/_IN1._video_size1.x;
    _wb0893 = _Fb0893/_IN1._video_size1.x;
    _a0897 = 2.00000000E+00*_pi*2.14285716E-01;
    _TMP64 = cos(_a0897);
    _wnd0895 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0899 = 4.00000000E+00*_pi*2.14285716E-01;
    _TMP65 = cos(_a0899);
    _wnd0895 = _wnd0895 + 7.99999982E-02*_TMP65;
    _x0901 = 2.00000000E+00*_wb0893*-8.00000000E+00;
    if (_x0901 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0903 = _x0901*_pi;
        _TMP67 = sin(_a0903);
        _TMP66 = _TMP67/(_x0901*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0905 = 2.00000000E+00*_wa0893*-8.00000000E+00;
    if (_x0905 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0907 = _x0905*_pi;
        _TMP67 = sin(_a0907);
        _TMP66 = _TMP67/(_x0905*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0893 - _wa0893)*_wnd0895*(_TMP62 - _TMP66);
    _uv0909 = vec2(_n - 2.20000000E+01, _fc.y);
    _c0911 = _uv0909/_IN1._texture_size1.xy;
    _TMP908 = texture2D(_decal, _c0911);
    _y_sig = _y_sig + _TMP908.x*_lp;
    _uv0913 = vec2(_n - 2.20000000E+01, _fc.y);
    _c0915 = _uv0913/_IN1._texture_size1.xy;
    _TMP912 = texture2D(_decal, _c0915);
    _iq_sig = _iq_sig + _TMP912.x*_bp;
    _wc0917 = _Flumlp/_IN1._video_size1.x;
    _a0921 = 2.00000000E+00*_pi*1.78571433E-01;
    _TMP64 = cos(_a0921);
    _wnd0919 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0923 = 4.00000000E+00*_pi*1.78571433E-01;
    _TMP65 = cos(_a0923);
    _wnd0919 = _wnd0919 + 7.99999982E-02*_TMP65;
    _x0925 = 2.00000000E+00*_wc0917*-9.00000000E+00;
    if (_x0925 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0927 = _x0925*_pi;
        _TMP67 = sin(_a0927);
        _TMP66 = _TMP67/(_x0925*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0917*_wnd0919*_TMP66;
    _Fa0929 = _Fcol - _Fcolbw;
    _Fb0929 = _Fcol + _Fcolbw;
    _wa0929 = _Fa0929/_IN1._video_size1.x;
    _wb0929 = _Fb0929/_IN1._video_size1.x;
    _a0933 = 2.00000000E+00*_pi*1.78571433E-01;
    _TMP64 = cos(_a0933);
    _wnd0931 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0935 = 4.00000000E+00*_pi*1.78571433E-01;
    _TMP65 = cos(_a0935);
    _wnd0931 = _wnd0931 + 7.99999982E-02*_TMP65;
    _x0937 = 2.00000000E+00*_wb0929*-9.00000000E+00;
    if (_x0937 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0939 = _x0937*_pi;
        _TMP67 = sin(_a0939);
        _TMP66 = _TMP67/(_x0937*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0941 = 2.00000000E+00*_wa0929*-9.00000000E+00;
    if (_x0941 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0943 = _x0941*_pi;
        _TMP67 = sin(_a0943);
        _TMP66 = _TMP67/(_x0941*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0929 - _wa0929)*_wnd0931*(_TMP62 - _TMP66);
    _uv0945 = vec2(_n - 2.30000000E+01, _fc.y);
    _c0947 = _uv0945/_IN1._texture_size1.xy;
    _TMP944 = texture2D(_decal, _c0947);
    _y_sig = _y_sig + _TMP944.x*_lp;
    _uv0949 = vec2(_n - 2.30000000E+01, _fc.y);
    _c0951 = _uv0949/_IN1._texture_size1.xy;
    _TMP948 = texture2D(_decal, _c0951);
    _iq_sig = _iq_sig + _TMP948.x*_bp;
    _wc0953 = _Flumlp/_IN1._video_size1.x;
    _a0957 = 2.00000000E+00*_pi*1.42857149E-01;
    _TMP64 = cos(_a0957);
    _wnd0955 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0959 = 4.00000000E+00*_pi*1.42857149E-01;
    _TMP65 = cos(_a0959);
    _wnd0955 = _wnd0955 + 7.99999982E-02*_TMP65;
    _x0961 = 2.00000000E+00*_wc0953*-1.00000000E+01;
    if (_x0961 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0963 = _x0961*_pi;
        _TMP67 = sin(_a0963);
        _TMP66 = _TMP67/(_x0961*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0953*_wnd0955*_TMP66;
    _Fa0965 = _Fcol - _Fcolbw;
    _Fb0965 = _Fcol + _Fcolbw;
    _wa0965 = _Fa0965/_IN1._video_size1.x;
    _wb0965 = _Fb0965/_IN1._video_size1.x;
    _a0969 = 2.00000000E+00*_pi*1.42857149E-01;
    _TMP64 = cos(_a0969);
    _wnd0967 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0971 = 4.00000000E+00*_pi*1.42857149E-01;
    _TMP65 = cos(_a0971);
    _wnd0967 = _wnd0967 + 7.99999982E-02*_TMP65;
    _x0973 = 2.00000000E+00*_wb0965*-1.00000000E+01;
    if (_x0973 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0975 = _x0973*_pi;
        _TMP67 = sin(_a0975);
        _TMP66 = _TMP67/(_x0973*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x0977 = 2.00000000E+00*_wa0965*-1.00000000E+01;
    if (_x0977 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0979 = _x0977*_pi;
        _TMP67 = sin(_a0979);
        _TMP66 = _TMP67/(_x0977*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb0965 - _wa0965)*_wnd0967*(_TMP62 - _TMP66);
    _uv0981 = vec2(_n - 2.40000000E+01, _fc.y);
    _c0983 = _uv0981/_IN1._texture_size1.xy;
    _TMP980 = texture2D(_decal, _c0983);
    _y_sig = _y_sig + _TMP980.x*_lp;
    _uv0985 = vec2(_n - 2.40000000E+01, _fc.y);
    _c0987 = _uv0985/_IN1._texture_size1.xy;
    _TMP984 = texture2D(_decal, _c0987);
    _iq_sig = _iq_sig + _TMP984.x*_bp;
    _wc0989 = _Flumlp/_IN1._video_size1.x;
    _a0993 = 2.00000000E+00*_pi*1.07142858E-01;
    _TMP64 = cos(_a0993);
    _wnd0991 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a0995 = 4.00000000E+00*_pi*1.07142858E-01;
    _TMP65 = cos(_a0995);
    _wnd0991 = _wnd0991 + 7.99999982E-02*_TMP65;
    _x0997 = 2.00000000E+00*_wc0989*-1.10000000E+01;
    if (_x0997 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a0999 = _x0997*_pi;
        _TMP67 = sin(_a0999);
        _TMP66 = _TMP67/(_x0997*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0989*_wnd0991*_TMP66;
    _Fa1001 = _Fcol - _Fcolbw;
    _Fb1001 = _Fcol + _Fcolbw;
    _wa1001 = _Fa1001/_IN1._video_size1.x;
    _wb1001 = _Fb1001/_IN1._video_size1.x;
    _a1005 = 2.00000000E+00*_pi*1.07142858E-01;
    _TMP64 = cos(_a1005);
    _wnd1003 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a1007 = 4.00000000E+00*_pi*1.07142858E-01;
    _TMP65 = cos(_a1007);
    _wnd1003 = _wnd1003 + 7.99999982E-02*_TMP65;
    _x1009 = 2.00000000E+00*_wb1001*-1.10000000E+01;
    if (_x1009 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a1011 = _x1009*_pi;
        _TMP67 = sin(_a1011);
        _TMP66 = _TMP67/(_x1009*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x1013 = 2.00000000E+00*_wa1001*-1.10000000E+01;
    if (_x1013 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a1015 = _x1013*_pi;
        _TMP67 = sin(_a1015);
        _TMP66 = _TMP67/(_x1013*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb1001 - _wa1001)*_wnd1003*(_TMP62 - _TMP66);
    _uv1017 = vec2(_n - 2.50000000E+01, _fc.y);
    _c1019 = _uv1017/_IN1._texture_size1.xy;
    _TMP1016 = texture2D(_decal, _c1019);
    _y_sig = _y_sig + _TMP1016.x*_lp;
    _uv1021 = vec2(_n - 2.50000000E+01, _fc.y);
    _c1023 = _uv1021/_IN1._texture_size1.xy;
    _TMP1020 = texture2D(_decal, _c1023);
    _iq_sig = _iq_sig + _TMP1020.x*_bp;
    _wc1025 = _Flumlp/_IN1._video_size1.x;
    _a1029 = 2.00000000E+00*_pi*7.14285746E-02;
    _TMP64 = cos(_a1029);
    _wnd1027 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a1031 = 4.00000000E+00*_pi*7.14285746E-02;
    _TMP65 = cos(_a1031);
    _wnd1027 = _wnd1027 + 7.99999982E-02*_TMP65;
    _x1033 = 2.00000000E+00*_wc1025*-1.20000000E+01;
    if (_x1033 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a1035 = _x1033*_pi;
        _TMP67 = sin(_a1035);
        _TMP66 = _TMP67/(_x1033*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc1025*_wnd1027*_TMP66;
    _Fa1037 = _Fcol - _Fcolbw;
    _Fb1037 = _Fcol + _Fcolbw;
    _wa1037 = _Fa1037/_IN1._video_size1.x;
    _wb1037 = _Fb1037/_IN1._video_size1.x;
    _a1041 = 2.00000000E+00*_pi*7.14285746E-02;
    _TMP64 = cos(_a1041);
    _wnd1039 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a1043 = 4.00000000E+00*_pi*7.14285746E-02;
    _TMP65 = cos(_a1043);
    _wnd1039 = _wnd1039 + 7.99999982E-02*_TMP65;
    _x1045 = 2.00000000E+00*_wb1037*-1.20000000E+01;
    if (_x1045 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a1047 = _x1045*_pi;
        _TMP67 = sin(_a1047);
        _TMP66 = _TMP67/(_x1045*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x1049 = 2.00000000E+00*_wa1037*-1.20000000E+01;
    if (_x1049 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a1051 = _x1049*_pi;
        _TMP67 = sin(_a1051);
        _TMP66 = _TMP67/(_x1049*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb1037 - _wa1037)*_wnd1039*(_TMP62 - _TMP66);
    _uv1053 = vec2(_n - 2.60000000E+01, _fc.y);
    _c1055 = _uv1053/_IN1._texture_size1.xy;
    _TMP1052 = texture2D(_decal, _c1055);
    _y_sig = _y_sig + _TMP1052.x*_lp;
    _uv1057 = vec2(_n - 2.60000000E+01, _fc.y);
    _c1059 = _uv1057/_IN1._texture_size1.xy;
    _TMP1056 = texture2D(_decal, _c1059);
    _iq_sig = _iq_sig + _TMP1056.x*_bp;
    _wc1061 = _Flumlp/_IN1._video_size1.x;
    _a1065 = 2.00000000E+00*_pi*3.57142873E-02;
    _TMP64 = cos(_a1065);
    _wnd1063 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a1067 = 4.00000000E+00*_pi*3.57142873E-02;
    _TMP65 = cos(_a1067);
    _wnd1063 = _wnd1063 + 7.99999982E-02*_TMP65;
    _x1069 = 2.00000000E+00*_wc1061*-1.30000000E+01;
    if (_x1069 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a1071 = _x1069*_pi;
        _TMP67 = sin(_a1071);
        _TMP66 = _TMP67/(_x1069*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc1061*_wnd1063*_TMP66;
    _Fa1073 = _Fcol - _Fcolbw;
    _Fb1073 = _Fcol + _Fcolbw;
    _wa1073 = _Fa1073/_IN1._video_size1.x;
    _wb1073 = _Fb1073/_IN1._video_size1.x;
    _a1077 = 2.00000000E+00*_pi*3.57142873E-02;
    _TMP64 = cos(_a1077);
    _wnd1075 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _a1079 = 4.00000000E+00*_pi*3.57142873E-02;
    _TMP65 = cos(_a1079);
    _wnd1075 = _wnd1075 + 7.99999982E-02*_TMP65;
    _x1081 = 2.00000000E+00*_wb1073*-1.30000000E+01;
    if (_x1081 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a1083 = _x1081*_pi;
        _TMP67 = sin(_a1083);
        _TMP66 = _TMP67/(_x1081*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x1085 = 2.00000000E+00*_wa1073*-1.30000000E+01;
    if (_x1085 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a1087 = _x1085*_pi;
        _TMP67 = sin(_a1087);
        _TMP66 = _TMP67/(_x1085*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb1073 - _wa1073)*_wnd1075*(_TMP62 - _TMP66);
    _uv1089 = vec2(_n - 2.70000000E+01, _fc.y);
    _c1091 = _uv1089/_IN1._texture_size1.xy;
    _TMP1088 = texture2D(_decal, _c1091);
    _y_sig = _y_sig + _TMP1088.x*_lp;
    _uv1093 = vec2(_n - 2.70000000E+01, _fc.y);
    _c1095 = _uv1093/_IN1._texture_size1.xy;
    _TMP1092 = texture2D(_decal, _c1095);
    _iq_sig = _iq_sig + _TMP1092.x*_bp;
    _wc1097 = _Flumlp/_IN1._video_size1.x;
    _TMP64 = cos(0.00000000E+00);
    _wnd1099 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _TMP65 = cos(0.00000000E+00);
    _wnd1099 = _wnd1099 + 7.99999982E-02*_TMP65;
    _x1105 = 2.00000000E+00*_wc1097*-1.40000000E+01;
    if (_x1105 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a1107 = _x1105*_pi;
        _TMP67 = sin(_a1107);
        _TMP66 = _TMP67/(_x1105*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc1097*_wnd1099*_TMP66;
    _Fa1109 = _Fcol - _Fcolbw;
    _Fb1109 = _Fcol + _Fcolbw;
    _wa1109 = _Fa1109/_IN1._video_size1.x;
    _wb1109 = _Fb1109/_IN1._video_size1.x;
    _TMP64 = cos(0.00000000E+00);
    _wnd1111 = 4.20000017E-01 - 5.00000000E-01*_TMP64;
    _TMP65 = cos(0.00000000E+00);
    _wnd1111 = _wnd1111 + 7.99999982E-02*_TMP65;
    _x1117 = 2.00000000E+00*_wb1109*-1.40000000E+01;
    if (_x1117 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a1119 = _x1117*_pi;
        _TMP67 = sin(_a1119);
        _TMP66 = _TMP67/(_x1117*_pi);
    } // end if
    _TMP62 = _TMP66;
    _x1121 = 2.00000000E+00*_wa1109*-1.40000000E+01;
    if (_x1121 == 0.00000000E+00) { // if begin
        _TMP66 = 1.00000000E+00;
    } else {
        _a1123 = _x1121*_pi;
        _TMP67 = sin(_a1123);
        _TMP66 = _TMP67/(_x1121*_pi);
    } // end if
    _bp = 2.00000000E+00*(_wb1109 - _wa1109)*_wnd1111*(_TMP62 - _TMP66);
    _uv1125 = vec2(_n - 2.80000000E+01, _fc.y);
    _c1127 = _uv1125/_IN1._texture_size1.xy;
    _TMP1124 = texture2D(_decal, _c1127);
    _y_sig = _y_sig + _TMP1124.x*_lp;
    _uv1129 = vec2(_n - 2.80000000E+01, _fc.y);
    _c1131 = _uv1129/_IN1._texture_size1.xy;
    _TMP1128 = texture2D(_decal, _c1131);
    _iq_sig = _iq_sig + _TMP1128.x*_bp;
    _a1133 = vec2(_iq_sig, 0.00000000E+00);
    _iq_sig_mix = vec2(_a1133.x*_cOsc.x - _a1133.y*_cOsc.y, _a1133.x*_cOsc.y + _a1133.y*_cOsc.x);
    _ret_0 = vec4(_y_sig, _iq_sig_mix.x, _iq_sig_mix.y, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
