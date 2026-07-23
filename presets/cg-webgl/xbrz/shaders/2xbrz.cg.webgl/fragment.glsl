// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbrz/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbrz/shaders/2xbrz.cg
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
vec3 _TMP71;
vec3 _TMP70;
vec2 _TMP69;
float _TMP88;
float _TMP83;
float _TMP84;
float _TMP85;
float _TMP87;
float _TMP86;
float _TMP82;
vec3 _TMP79;
float _TMP89;
bool _TMP78;
bool _TMP77;
bool _TMP76;
bool _TMP75;
bool _TMP74;
bool _TMP73;
bool _TMP72;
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
ivec4 _blendResult0097;
float _dist_03_0110097;
float _dist_00_0210097;
bool _dominantGradient10097;
float _dist_04_0010097;
float _dist_05_0310097;
bool _dominantGradient20097;
float _dist_00_0810097;
float _dist_07_0110097;
bool _dominantGradient30097;
float _dist_05_0710097;
float _dist_06_0010097;
bool _dominantGradient40097;
vec3 _dst0097[4];
vec2 _f0097;
vec3 _res0097;
float _TMP140;
float _TMP144;
float _TMP148;
float _TMP152;
float _TMP156;
float _TMP160;
float _TMP164;
float _TMP168;
float _TMP172;
float _TMP176;
vec3 _diff0177;
float _Y0177;
float _Cb0177;
float _Cr0177;
float _a0181;
float _TMP184;
vec3 _diff0185;
float _Y0185;
float _Cb0185;
float _Cr0185;
float _a0189;
float _TMP192;
vec3 _diff0193;
float _Y0193;
float _Cb0193;
float _Cr0193;
float _a0197;
float _TMP200;
vec3 _diff0201;
float _Y0201;
float _Cb0201;
float _Cr0201;
float _a0205;
float _TMP208;
vec3 _diff0209;
float _Y0209;
float _Cb0209;
float _Cr0209;
float _a0213;
float _TMP216;
vec3 _diff0217;
float _Y0217;
float _Cb0217;
float _Cr0217;
float _a0221;
float _TMP224;
vec3 _diff0225;
float _Y0225;
float _Cb0225;
float _Cr0225;
float _a0229;
float _TMP232;
vec3 _diff0233;
float _Y0233;
float _Cb0233;
float _Cr0233;
float _a0237;
float _TMP240;
vec3 _diff0241;
float _Y0241;
float _Cb0241;
float _Cr0241;
float _a0245;
float _TMP248;
vec3 _diff0249;
float _Y0249;
float _Cb0249;
float _Cr0249;
float _a0253;
float _TMP256;
vec3 _diff0257;
float _Y0257;
float _Cb0257;
float _Cr0257;
float _a0261;
float _TMP264;
vec3 _diff0265;
float _Y0265;
float _Cb0265;
float _Cr0265;
float _a0269;
float _TMP272;
vec3 _diff0273;
float _Y0273;
float _Cb0273;
float _Cr0273;
float _a0277;
float _TMP280;
vec3 _diff0281;
float _Y0281;
float _Cb0281;
float _Cr0281;
float _a0285;
float _TMP288;
vec3 _diff0289;
float _Y0289;
float _Cb0289;
float _Cr0289;
float _a0293;
float _TMP296;
vec3 _diff0297;
float _Y0297;
float _Cb0297;
float _Cr0297;
float _a0301;
float _TMP304;
vec3 _diff0305;
float _Y0305;
float _Cb0305;
float _Cr0305;
float _a0309;
float _TMP312;
vec3 _diff0313;
float _Y0313;
float _Cb0313;
float _Cr0313;
float _a0317;
float _TMP320;
vec3 _diff0321;
float _Y0321;
float _Cb0321;
float _Cr0321;
float _a0325;
float _TMP328;
vec3 _diff0329;
float _Y0329;
float _Cb0329;
float _Cr0329;
float _a0333;
float _TMP336;
vec3 _diff0337;
float _Y0337;
float _Cb0337;
float _Cr0337;
float _a0341;
float _TMP344;
vec3 _diff0345;
float _Y0345;
float _Cb0345;
float _Cr0345;
float _a0349;
float _TMP352;
vec3 _diff0353;
float _Y0353;
float _Cb0353;
float _Cr0353;
float _a0357;
float _TMP360;
vec3 _diff0361;
float _Y0361;
float _Cb0361;
float _Cr0361;
float _a0365;
float _TMP368;
vec3 _diff0369;
float _Y0369;
float _Cb0369;
float _Cr0369;
float _a0373;
float _TMP376;
vec3 _diff0377;
float _Y0377;
float _Cb0377;
float _Cr0377;
float _a0381;
float _TMP384;
vec3 _diff0385;
float _Y0385;
float _Cb0385;
float _Cr0385;
float _a0389;
float _TMP392;
vec3 _diff0393;
float _Y0393;
float _Cb0393;
float _Cr0393;
float _a0397;
float _TMP400;
vec3 _diff0401;
float _Y0401;
float _Cb0401;
float _Cr0401;
float _a0405;
float _TMP408;
vec3 _diff0409;
float _Y0409;
float _Cb0409;
float _Cr0409;
float _a0413;
float _TMP416;
vec3 _diff0417;
float _Y0417;
float _Cb0417;
float _Cr0417;
float _a0421;
float _TMP424;
vec3 _diff0425;
float _Y0425;
float _Cb0425;
float _Cr0425;
float _a0429;
float _TMP432;
vec3 _diff0433;
float _Y0433;
float _Cb0433;
float _Cr0433;
float _a0437;
float _TMP440;
vec3 _diff0441;
float _Y0441;
float _Cb0441;
float _Cr0441;
float _a0445;
float _TMP448;
vec3 _diff0449;
float _Y0449;
float _Cb0449;
float _Cr0449;
float _a0453;
float _TMP456;
vec3 _diff0457;
float _Y0457;
float _Cb0457;
float _Cr0457;
float _a0461;
float _TMP464;
vec3 _diff0465;
float _Y0465;
float _Cb0465;
float _Cr0465;
float _a0469;
float _TMP472;
vec3 _diff0473;
float _Y0473;
float _Cb0473;
float _Cr0473;
float _a0477;
float _TMP480;
vec3 _diff0481;
float _Y0481;
float _Cb0481;
float _Cr0481;
float _a0485;
float _TMP488;
vec3 _diff0489;
float _Y0489;
float _Cb0489;
float _Cr0489;
float _a0493;
bool _haveShallowLine0496;
bool _haveSteepLine0496;
bool _needBlend0496;
bool _doLineBlend0496;
vec3 _dst0496[4];
float _TMP497;
float _TMP501;
float _TMP505;
float _TMP509;
float _TMP513;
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
float _TMP535;
vec3 _diff0536;
float _Y0536;
float _Cb0536;
float _Cr0536;
float _a0540;
float _TMP545;
vec3 _diff0546;
float _Y0546;
float _Cb0546;
float _Cr0546;
float _a0550;
float _TMP555;
vec3 _diff0556;
float _Y0556;
float _Cb0556;
float _Cr0556;
float _a0560;
float _TMP565;
vec3 _diff0566;
float _Y0566;
float _Cb0566;
float _Cr0566;
float _a0570;
float _TMP575;
vec3 _diff0576;
float _Y0576;
float _Cb0576;
float _Cr0576;
float _a0580;
float _TMP585;
vec3 _diff0586;
float _Y0586;
float _Cb0586;
float _Cr0586;
float _a0590;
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
float _t0620;
float _t0622;
float _t0624;
bool _haveShallowLine0625;
bool _haveSteepLine0625;
bool _needBlend0625;
bool _doLineBlend0625;
vec3 _dst0625[4];
float _TMP626;
float _TMP630;
float _TMP634;
float _TMP638;
float _TMP642;
float _TMP646;
vec3 _diff0647;
float _Y0647;
float _Cb0647;
float _Cr0647;
float _a0651;
float _TMP654;
vec3 _diff0655;
float _Y0655;
float _Cb0655;
float _Cr0655;
float _a0659;
float _TMP664;
vec3 _diff0665;
float _Y0665;
float _Cb0665;
float _Cr0665;
float _a0669;
float _TMP674;
vec3 _diff0675;
float _Y0675;
float _Cb0675;
float _Cr0675;
float _a0679;
float _TMP684;
vec3 _diff0685;
float _Y0685;
float _Cb0685;
float _Cr0685;
float _a0689;
float _TMP694;
vec3 _diff0695;
float _Y0695;
float _Cb0695;
float _Cr0695;
float _a0699;
float _TMP704;
vec3 _diff0705;
float _Y0705;
float _Cb0705;
float _Cr0705;
float _a0709;
float _TMP714;
vec3 _diff0715;
float _Y0715;
float _Cb0715;
float _Cr0715;
float _a0719;
float _TMP724;
vec3 _diff0725;
float _Y0725;
float _Cb0725;
float _Cr0725;
float _a0729;
float _TMP732;
vec3 _diff0733;
float _Y0733;
float _Cb0733;
float _Cr0733;
float _a0737;
float _TMP740;
vec3 _diff0741;
float _Y0741;
float _Cb0741;
float _Cr0741;
float _a0745;
float _t0749;
float _t0751;
float _t0753;
bool _haveShallowLine0754;
bool _haveSteepLine0754;
bool _needBlend0754;
bool _doLineBlend0754;
vec3 _dst0754[4];
float _TMP755;
float _TMP759;
float _TMP763;
float _TMP767;
float _TMP771;
float _TMP775;
vec3 _diff0776;
float _Y0776;
float _Cb0776;
float _Cr0776;
float _a0780;
float _TMP783;
vec3 _diff0784;
float _Y0784;
float _Cb0784;
float _Cr0784;
float _a0788;
float _TMP793;
vec3 _diff0794;
float _Y0794;
float _Cb0794;
float _Cr0794;
float _a0798;
float _TMP803;
vec3 _diff0804;
float _Y0804;
float _Cb0804;
float _Cr0804;
float _a0808;
float _TMP813;
vec3 _diff0814;
float _Y0814;
float _Cb0814;
float _Cr0814;
float _a0818;
float _TMP823;
vec3 _diff0824;
float _Y0824;
float _Cb0824;
float _Cr0824;
float _a0828;
float _TMP833;
vec3 _diff0834;
float _Y0834;
float _Cb0834;
float _Cr0834;
float _a0838;
float _TMP843;
vec3 _diff0844;
float _Y0844;
float _Cb0844;
float _Cr0844;
float _a0848;
float _TMP853;
vec3 _diff0854;
float _Y0854;
float _Cb0854;
float _Cr0854;
float _a0858;
float _TMP861;
vec3 _diff0862;
float _Y0862;
float _Cb0862;
float _Cr0862;
float _a0866;
float _TMP869;
vec3 _diff0870;
float _Y0870;
float _Cb0870;
float _Cr0870;
float _a0874;
float _t0878;
float _t0880;
float _t0882;
bool _haveShallowLine0883;
bool _haveSteepLine0883;
bool _needBlend0883;
bool _doLineBlend0883;
vec3 _dst0883[4];
float _TMP884;
float _TMP888;
float _TMP892;
float _TMP896;
float _TMP900;
float _TMP904;
vec3 _diff0905;
float _Y0905;
float _Cb0905;
float _Cr0905;
float _a0909;
float _TMP912;
vec3 _diff0913;
float _Y0913;
float _Cb0913;
float _Cr0913;
float _a0917;
float _TMP922;
vec3 _diff0923;
float _Y0923;
float _Cb0923;
float _Cr0923;
float _a0927;
float _TMP932;
vec3 _diff0933;
float _Y0933;
float _Cb0933;
float _Cr0933;
float _a0937;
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
float _TMP990;
vec3 _diff0991;
float _Y0991;
float _Cb0991;
float _Cr0991;
float _a0995;
float _TMP998;
vec3 _diff0999;
float _Y0999;
float _Cb0999;
float _Cr0999;
float _a1003;
float _t1007;
float _t1009;
float _t1011;
bool _TMP1012;
bvec4 _a1015;
vec2 _x1017;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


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
    _TMP140 = dot(_TMP7.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP144 = dot(_TMP8.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP148 = dot(_TMP11.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP152 = dot(_TMP10.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP156 = dot(_TMP9.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP160 = dot(_TMP6.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP164 = dot(_TMP3.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP168 = dot(_TMP4.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _TMP172 = dot(_TMP5.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
    _blendResult0097 = ivec4(0, 0, 0, 0);
    if (!(_TMP140 == _TMP144 && _TMP152 == _TMP148 || _TMP140 == _TMP152 && _TMP144 == _TMP148)) { // if begin
        _diff0177 = _TMP9.xyz - _TMP7.xyz;
        _Y0177 = dot(_diff0177, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0177 = 5.31519055E-01*(_diff0177.z - _Y0177);
        _Cr0177 = 6.78149998E-01*(_diff0177.x - _Y0177);
        _a0181 = _Y0177*_Y0177 + _Cb0177*_Cb0177 + _Cr0177*_Cr0177;
        _TMP89 = inversesqrt(_a0181);
        _TMP176 = 1.00000000E+00/_TMP89;
        _diff0185 = _TMP7.xyz - _TMP5.xyz;
        _Y0185 = dot(_diff0185, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0185 = 5.31519055E-01*(_diff0185.z - _Y0185);
        _Cr0185 = 6.78149998E-01*(_diff0185.x - _Y0185);
        _a0189 = _Y0185*_Y0185 + _Cb0185*_Cb0185 + _Cr0185*_Cr0185;
        _TMP89 = inversesqrt(_a0189);
        _TMP184 = 1.00000000E+00/_TMP89;
        _diff0193 = _TMP13.xyz - _TMP11.xyz;
        _Y0193 = dot(_diff0193, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0193 = 5.31519055E-01*(_diff0193.z - _Y0193);
        _Cr0193 = 6.78149998E-01*(_diff0193.x - _Y0193);
        _a0197 = _Y0193*_Y0193 + _Cb0193*_Cb0193 + _Cr0193*_Cr0193;
        _TMP89 = inversesqrt(_a0197);
        _TMP192 = 1.00000000E+00/_TMP89;
        _diff0201 = _TMP11.xyz - _TMP19.xyz;
        _Y0201 = dot(_diff0201, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0201 = 5.31519055E-01*(_diff0201.z - _Y0201);
        _Cr0201 = 6.78149998E-01*(_diff0201.x - _Y0201);
        _a0205 = _Y0201*_Y0201 + _Cb0201*_Cb0201 + _Cr0201*_Cr0201;
        _TMP89 = inversesqrt(_a0205);
        _TMP200 = 1.00000000E+00/_TMP89;
        _diff0209 = _TMP10.xyz - _TMP8.xyz;
        _Y0209 = dot(_diff0209, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0209 = 5.31519055E-01*(_diff0209.z - _Y0209);
        _Cr0209 = 6.78149998E-01*(_diff0209.x - _Y0209);
        _a0213 = _Y0209*_Y0209 + _Cb0209*_Cb0209 + _Cr0209*_Cr0209;
        _TMP89 = inversesqrt(_a0213);
        _TMP208 = 1.00000000E+00/_TMP89;
        _dist_03_0110097 = _TMP176 + _TMP184 + _TMP192 + _TMP200 + 4.00000000E+00*_TMP208;
        _diff0217 = _TMP6.xyz - _TMP10.xyz;
        _Y0217 = dot(_diff0217, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0217 = 5.31519055E-01*(_diff0217.z - _Y0217);
        _Cr0217 = 6.78149998E-01*(_diff0217.x - _Y0217);
        _a0221 = _Y0217*_Y0217 + _Cb0217*_Cb0217 + _Cr0217*_Cr0217;
        _TMP89 = inversesqrt(_a0221);
        _TMP216 = 1.00000000E+00/_TMP89;
        _diff0225 = _TMP10.xyz - _TMP14.xyz;
        _Y0225 = dot(_diff0225, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0225 = 5.31519055E-01*(_diff0225.z - _Y0225);
        _Cr0225 = 6.78149998E-01*(_diff0225.x - _Y0225);
        _a0229 = _Y0225*_Y0225 + _Cb0225*_Cb0225 + _Cr0225*_Cr0225;
        _TMP89 = inversesqrt(_a0229);
        _TMP224 = 1.00000000E+00/_TMP89;
        _diff0233 = _TMP4.xyz - _TMP8.xyz;
        _Y0233 = dot(_diff0233, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0233 = 5.31519055E-01*(_diff0233.z - _Y0233);
        _Cr0233 = 6.78149998E-01*(_diff0233.x - _Y0233);
        _a0237 = _Y0233*_Y0233 + _Cb0233*_Cb0233 + _Cr0233*_Cr0233;
        _TMP89 = inversesqrt(_a0237);
        _TMP232 = 1.00000000E+00/_TMP89;
        _diff0241 = _TMP8.xyz - _TMP20.xyz;
        _Y0241 = dot(_diff0241, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0241 = 5.31519055E-01*(_diff0241.z - _Y0241);
        _Cr0241 = 6.78149998E-01*(_diff0241.x - _Y0241);
        _a0245 = _Y0241*_Y0241 + _Cb0241*_Cb0241 + _Cr0241*_Cr0241;
        _TMP89 = inversesqrt(_a0245);
        _TMP240 = 1.00000000E+00/_TMP89;
        _diff0249 = _TMP7.xyz - _TMP11.xyz;
        _Y0249 = dot(_diff0249, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0249 = 5.31519055E-01*(_diff0249.z - _Y0249);
        _Cr0249 = 6.78149998E-01*(_diff0249.x - _Y0249);
        _a0253 = _Y0249*_Y0249 + _Cb0249*_Cb0249 + _Cr0249*_Cr0249;
        _TMP89 = inversesqrt(_a0253);
        _TMP248 = 1.00000000E+00/_TMP89;
        _dist_00_0210097 = _TMP216 + _TMP224 + _TMP232 + _TMP240 + 4.00000000E+00*_TMP248;
        _dominantGradient10097 = 3.59999990E+00*_dist_03_0110097 < _dist_00_0210097;
        if (_dist_03_0110097 < _dist_00_0210097 && _TMP140 != _TMP144 && _TMP140 != _TMP152) { // if begin
            if (_dominantGradient10097) { // if begin
                _TMP32 = 2;
            } else {
                _TMP32 = 1;
            } // end if
            _TMP31 = _TMP32;
        } else {
            _TMP31 = 0;
        } // end if
        _blendResult0097.z = _TMP31;
    } // end if
    if (!(_TMP160 == _TMP140 && _TMP156 == _TMP152 || _TMP160 == _TMP156 && _TMP140 == _TMP152)) { // if begin
        _diff0257 = _TMP17.xyz - _TMP6.xyz;
        _Y0257 = dot(_diff0257, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0257 = 5.31519055E-01*(_diff0257.z - _Y0257);
        _Cr0257 = 6.78149998E-01*(_diff0257.x - _Y0257);
        _a0261 = _Y0257*_Y0257 + _Cb0257*_Cb0257 + _Cr0257*_Cr0257;
        _TMP89 = inversesqrt(_a0261);
        _TMP256 = 1.00000000E+00/_TMP89;
        _diff0265 = _TMP6.xyz - _TMP4.xyz;
        _Y0265 = dot(_diff0265, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0265 = 5.31519055E-01*(_diff0265.z - _Y0265);
        _Cr0265 = 6.78149998E-01*(_diff0265.x - _Y0265);
        _a0269 = _Y0265*_Y0265 + _Cb0265*_Cb0265 + _Cr0265*_Cr0265;
        _TMP89 = inversesqrt(_a0269);
        _TMP264 = 1.00000000E+00/_TMP89;
        _diff0273 = _TMP12.xyz - _TMP10.xyz;
        _Y0273 = dot(_diff0273, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0273 = 5.31519055E-01*(_diff0273.z - _Y0273);
        _Cr0273 = 6.78149998E-01*(_diff0273.x - _Y0273);
        _a0277 = _Y0273*_Y0273 + _Cb0273*_Cb0273 + _Cr0273*_Cr0273;
        _TMP89 = inversesqrt(_a0277);
        _TMP272 = 1.00000000E+00/_TMP89;
        _diff0281 = _TMP10.xyz - _TMP8.xyz;
        _Y0281 = dot(_diff0281, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0281 = 5.31519055E-01*(_diff0281.z - _Y0281);
        _Cr0281 = 6.78149998E-01*(_diff0281.x - _Y0281);
        _a0285 = _Y0281*_Y0281 + _Cb0281*_Cb0281 + _Cr0281*_Cr0281;
        _TMP89 = inversesqrt(_a0285);
        _TMP280 = 1.00000000E+00/_TMP89;
        _diff0289 = _TMP9.xyz - _TMP7.xyz;
        _Y0289 = dot(_diff0289, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0289 = 5.31519055E-01*(_diff0289.z - _Y0289);
        _Cr0289 = 6.78149998E-01*(_diff0289.x - _Y0289);
        _a0293 = _Y0289*_Y0289 + _Cb0289*_Cb0289 + _Cr0289*_Cr0289;
        _TMP89 = inversesqrt(_a0293);
        _TMP288 = 1.00000000E+00/_TMP89;
        _dist_04_0010097 = _TMP256 + _TMP264 + _TMP272 + _TMP280 + 4.00000000E+00*_TMP288;
        _diff0297 = _TMP16.xyz - _TMP9.xyz;
        _Y0297 = dot(_diff0297, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0297 = 5.31519055E-01*(_diff0297.z - _Y0297);
        _Cr0297 = 6.78149998E-01*(_diff0297.x - _Y0297);
        _a0301 = _Y0297*_Y0297 + _Cb0297*_Cb0297 + _Cr0297*_Cr0297;
        _TMP89 = inversesqrt(_a0301);
        _TMP296 = 1.00000000E+00/_TMP89;
        _diff0305 = _TMP9.xyz - _TMP13.xyz;
        _Y0305 = dot(_diff0305, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0305 = 5.31519055E-01*(_diff0305.z - _Y0305);
        _Cr0305 = 6.78149998E-01*(_diff0305.x - _Y0305);
        _a0309 = _Y0305*_Y0305 + _Cb0305*_Cb0305 + _Cr0305*_Cr0305;
        _TMP89 = inversesqrt(_a0309);
        _TMP304 = 1.00000000E+00/_TMP89;
        _diff0313 = _TMP3.xyz - _TMP7.xyz;
        _Y0313 = dot(_diff0313, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0313 = 5.31519055E-01*(_diff0313.z - _Y0313);
        _Cr0313 = 6.78149998E-01*(_diff0313.x - _Y0313);
        _a0317 = _Y0313*_Y0313 + _Cb0313*_Cb0313 + _Cr0313*_Cr0313;
        _TMP89 = inversesqrt(_a0317);
        _TMP312 = 1.00000000E+00/_TMP89;
        _diff0321 = _TMP7.xyz - _TMP11.xyz;
        _Y0321 = dot(_diff0321, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0321 = 5.31519055E-01*(_diff0321.z - _Y0321);
        _Cr0321 = 6.78149998E-01*(_diff0321.x - _Y0321);
        _a0325 = _Y0321*_Y0321 + _Cb0321*_Cb0321 + _Cr0321*_Cr0321;
        _TMP89 = inversesqrt(_a0325);
        _TMP320 = 1.00000000E+00/_TMP89;
        _diff0329 = _TMP6.xyz - _TMP10.xyz;
        _Y0329 = dot(_diff0329, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0329 = 5.31519055E-01*(_diff0329.z - _Y0329);
        _Cr0329 = 6.78149998E-01*(_diff0329.x - _Y0329);
        _a0333 = _Y0329*_Y0329 + _Cb0329*_Cb0329 + _Cr0329*_Cr0329;
        _TMP89 = inversesqrt(_a0333);
        _TMP328 = 1.00000000E+00/_TMP89;
        _dist_05_0310097 = _TMP296 + _TMP304 + _TMP312 + _TMP320 + 4.00000000E+00*_TMP328;
        _dominantGradient20097 = 3.59999990E+00*_dist_05_0310097 < _dist_04_0010097;
        if (_dist_04_0010097 > _dist_05_0310097 && _TMP140 != _TMP160 && _TMP140 != _TMP152) { // if begin
            if (_dominantGradient20097) { // if begin
                _TMP44 = 2;
            } else {
                _TMP44 = 1;
            } // end if
            _TMP43 = _TMP44;
        } else {
            _TMP43 = 0;
        } // end if
        _blendResult0097.w = _TMP43;
    } // end if
    if (!(_TMP168 == _TMP172 && _TMP140 == _TMP144 || _TMP168 == _TMP140 && _TMP172 == _TMP144)) { // if begin
        _diff0337 = _TMP6.xyz - _TMP4.xyz;
        _Y0337 = dot(_diff0337, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0337 = 5.31519055E-01*(_diff0337.z - _Y0337);
        _Cr0337 = 6.78149998E-01*(_diff0337.x - _Y0337);
        _a0341 = _Y0337*_Y0337 + _Cb0337*_Cb0337 + _Cr0337*_Cr0337;
        _TMP89 = inversesqrt(_a0341);
        _TMP336 = 1.00000000E+00/_TMP89;
        _diff0345 = _TMP4.xyz - _TMP2.xyz;
        _Y0345 = dot(_diff0345, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0345 = 5.31519055E-01*(_diff0345.z - _Y0345);
        _Cr0345 = 6.78149998E-01*(_diff0345.x - _Y0345);
        _a0349 = _Y0345*_Y0345 + _Cb0345*_Cb0345 + _Cr0345*_Cr0345;
        _TMP89 = inversesqrt(_a0349);
        _TMP344 = 1.00000000E+00/_TMP89;
        _diff0353 = _TMP10.xyz - _TMP8.xyz;
        _Y0353 = dot(_diff0353, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0353 = 5.31519055E-01*(_diff0353.z - _Y0353);
        _Cr0353 = 6.78149998E-01*(_diff0353.x - _Y0353);
        _a0357 = _Y0353*_Y0353 + _Cb0353*_Cb0353 + _Cr0353*_Cr0353;
        _TMP89 = inversesqrt(_a0357);
        _TMP352 = 1.00000000E+00/_TMP89;
        _diff0361 = _TMP8.xyz - _TMP18.xyz;
        _Y0361 = dot(_diff0361, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0361 = 5.31519055E-01*(_diff0361.z - _Y0361);
        _Cr0361 = 6.78149998E-01*(_diff0361.x - _Y0361);
        _a0365 = _Y0361*_Y0361 + _Cb0361*_Cb0361 + _Cr0361*_Cr0361;
        _TMP89 = inversesqrt(_a0365);
        _TMP360 = 1.00000000E+00/_TMP89;
        _diff0369 = _TMP7.xyz - _TMP5.xyz;
        _Y0369 = dot(_diff0369, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0369 = 5.31519055E-01*(_diff0369.z - _Y0369);
        _Cr0369 = 6.78149998E-01*(_diff0369.x - _Y0369);
        _a0373 = _Y0369*_Y0369 + _Cb0369*_Cb0369 + _Cr0369*_Cr0369;
        _TMP89 = inversesqrt(_a0373);
        _TMP368 = 1.00000000E+00/_TMP89;
        _dist_00_0810097 = _TMP336 + _TMP344 + _TMP352 + _TMP360 + 4.00000000E+00*_TMP368;
        _diff0377 = _TMP3.xyz - _TMP7.xyz;
        _Y0377 = dot(_diff0377, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0377 = 5.31519055E-01*(_diff0377.z - _Y0377);
        _Cr0377 = 6.78149998E-01*(_diff0377.x - _Y0377);
        _a0381 = _Y0377*_Y0377 + _Cb0377*_Cb0377 + _Cr0377*_Cr0377;
        _TMP89 = inversesqrt(_a0381);
        _TMP376 = 1.00000000E+00/_TMP89;
        _diff0385 = _TMP7.xyz - _TMP11.xyz;
        _Y0385 = dot(_diff0385, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0385 = 5.31519055E-01*(_diff0385.z - _Y0385);
        _Cr0385 = 6.78149998E-01*(_diff0385.x - _Y0385);
        _a0389 = _Y0385*_Y0385 + _Cb0385*_Cb0385 + _Cr0385*_Cr0385;
        _TMP89 = inversesqrt(_a0389);
        _TMP384 = 1.00000000E+00/_TMP89;
        _diff0393 = _TMP1.xyz - _TMP5.xyz;
        _Y0393 = dot(_diff0393, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0393 = 5.31519055E-01*(_diff0393.z - _Y0393);
        _Cr0393 = 6.78149998E-01*(_diff0393.x - _Y0393);
        _a0397 = _Y0393*_Y0393 + _Cb0393*_Cb0393 + _Cr0393*_Cr0393;
        _TMP89 = inversesqrt(_a0397);
        _TMP392 = 1.00000000E+00/_TMP89;
        _diff0401 = _TMP5.xyz - _TMP19.xyz;
        _Y0401 = dot(_diff0401, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0401 = 5.31519055E-01*(_diff0401.z - _Y0401);
        _Cr0401 = 6.78149998E-01*(_diff0401.x - _Y0401);
        _a0405 = _Y0401*_Y0401 + _Cb0401*_Cb0401 + _Cr0401*_Cr0401;
        _TMP89 = inversesqrt(_a0405);
        _TMP400 = 1.00000000E+00/_TMP89;
        _diff0409 = _TMP4.xyz - _TMP8.xyz;
        _Y0409 = dot(_diff0409, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0409 = 5.31519055E-01*(_diff0409.z - _Y0409);
        _Cr0409 = 6.78149998E-01*(_diff0409.x - _Y0409);
        _a0413 = _Y0409*_Y0409 + _Cb0409*_Cb0409 + _Cr0409*_Cr0409;
        _TMP89 = inversesqrt(_a0413);
        _TMP408 = 1.00000000E+00/_TMP89;
        _dist_07_0110097 = _TMP376 + _TMP384 + _TMP392 + _TMP400 + 4.00000000E+00*_TMP408;
        _dominantGradient30097 = 3.59999990E+00*_dist_07_0110097 < _dist_00_0810097;
        if (_dist_00_0810097 > _dist_07_0110097 && _TMP140 != _TMP168 && _TMP140 != _TMP144) { // if begin
            if (_dominantGradient30097) { // if begin
                _TMP56 = 2;
            } else {
                _TMP56 = 1;
            } // end if
            _TMP55 = _TMP56;
        } else {
            _TMP55 = 0;
        } // end if
        _blendResult0097.y = _TMP55;
    } // end if
    if (!(_TMP164 == _TMP168 && _TMP160 == _TMP140 || _TMP164 == _TMP160 && _TMP168 == _TMP140)) { // if begin
        _diff0417 = _TMP16.xyz - _TMP3.xyz;
        _Y0417 = dot(_diff0417, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0417 = 5.31519055E-01*(_diff0417.z - _Y0417);
        _Cr0417 = 6.78149998E-01*(_diff0417.x - _Y0417);
        _a0421 = _Y0417*_Y0417 + _Cb0417*_Cb0417 + _Cr0417*_Cr0417;
        _TMP89 = inversesqrt(_a0421);
        _TMP416 = 1.00000000E+00/_TMP89;
        _diff0425 = _TMP3.xyz - _TMP1.xyz;
        _Y0425 = dot(_diff0425, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0425 = 5.31519055E-01*(_diff0425.z - _Y0425);
        _Cr0425 = 6.78149998E-01*(_diff0425.x - _Y0425);
        _a0429 = _Y0425*_Y0425 + _Cb0425*_Cb0425 + _Cr0425*_Cr0425;
        _TMP89 = inversesqrt(_a0429);
        _TMP424 = 1.00000000E+00/_TMP89;
        _diff0433 = _TMP9.xyz - _TMP7.xyz;
        _Y0433 = dot(_diff0433, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0433 = 5.31519055E-01*(_diff0433.z - _Y0433);
        _Cr0433 = 6.78149998E-01*(_diff0433.x - _Y0433);
        _a0437 = _Y0433*_Y0433 + _Cb0433*_Cb0433 + _Cr0433*_Cr0433;
        _TMP89 = inversesqrt(_a0437);
        _TMP432 = 1.00000000E+00/_TMP89;
        _diff0441 = _TMP7.xyz - _TMP5.xyz;
        _Y0441 = dot(_diff0441, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0441 = 5.31519055E-01*(_diff0441.z - _Y0441);
        _Cr0441 = 6.78149998E-01*(_diff0441.x - _Y0441);
        _a0445 = _Y0441*_Y0441 + _Cb0441*_Cb0441 + _Cr0441*_Cr0441;
        _TMP89 = inversesqrt(_a0445);
        _TMP440 = 1.00000000E+00/_TMP89;
        _diff0449 = _TMP6.xyz - _TMP4.xyz;
        _Y0449 = dot(_diff0449, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0449 = 5.31519055E-01*(_diff0449.z - _Y0449);
        _Cr0449 = 6.78149998E-01*(_diff0449.x - _Y0449);
        _a0453 = _Y0449*_Y0449 + _Cb0449*_Cb0449 + _Cr0449*_Cr0449;
        _TMP89 = inversesqrt(_a0453);
        _TMP448 = 1.00000000E+00/_TMP89;
        _dist_05_0710097 = _TMP416 + _TMP424 + _TMP432 + _TMP440 + 4.00000000E+00*_TMP448;
        _diff0457 = _TMP15.xyz - _TMP6.xyz;
        _Y0457 = dot(_diff0457, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0457 = 5.31519055E-01*(_diff0457.z - _Y0457);
        _Cr0457 = 6.78149998E-01*(_diff0457.x - _Y0457);
        _a0461 = _Y0457*_Y0457 + _Cb0457*_Cb0457 + _Cr0457*_Cr0457;
        _TMP89 = inversesqrt(_a0461);
        _TMP456 = 1.00000000E+00/_TMP89;
        _diff0465 = _TMP6.xyz - _TMP10.xyz;
        _Y0465 = dot(_diff0465, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0465 = 5.31519055E-01*(_diff0465.z - _Y0465);
        _Cr0465 = 6.78149998E-01*(_diff0465.x - _Y0465);
        _a0469 = _Y0465*_Y0465 + _Cb0465*_Cb0465 + _Cr0465*_Cr0465;
        _TMP89 = inversesqrt(_a0469);
        _TMP464 = 1.00000000E+00/_TMP89;
        _diff0473 = _TMP0.xyz - _TMP4.xyz;
        _Y0473 = dot(_diff0473, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0473 = 5.31519055E-01*(_diff0473.z - _Y0473);
        _Cr0473 = 6.78149998E-01*(_diff0473.x - _Y0473);
        _a0477 = _Y0473*_Y0473 + _Cb0473*_Cb0473 + _Cr0473*_Cr0473;
        _TMP89 = inversesqrt(_a0477);
        _TMP472 = 1.00000000E+00/_TMP89;
        _diff0481 = _TMP4.xyz - _TMP8.xyz;
        _Y0481 = dot(_diff0481, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0481 = 5.31519055E-01*(_diff0481.z - _Y0481);
        _Cr0481 = 6.78149998E-01*(_diff0481.x - _Y0481);
        _a0485 = _Y0481*_Y0481 + _Cb0481*_Cb0481 + _Cr0481*_Cr0481;
        _TMP89 = inversesqrt(_a0485);
        _TMP480 = 1.00000000E+00/_TMP89;
        _diff0489 = _TMP3.xyz - _TMP7.xyz;
        _Y0489 = dot(_diff0489, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0489 = 5.31519055E-01*(_diff0489.z - _Y0489);
        _Cr0489 = 6.78149998E-01*(_diff0489.x - _Y0489);
        _a0493 = _Y0489*_Y0489 + _Cb0489*_Cb0489 + _Cr0489*_Cr0489;
        _TMP89 = inversesqrt(_a0493);
        _TMP488 = 1.00000000E+00/_TMP89;
        _dist_06_0010097 = _TMP456 + _TMP464 + _TMP472 + _TMP480 + 4.00000000E+00*_TMP488;
        _dominantGradient40097 = 3.59999990E+00*_dist_05_0710097 < _dist_06_0010097;
        if (_dist_05_0710097 < _dist_06_0010097 && _TMP140 != _TMP160 && _TMP140 != _TMP168) { // if begin
            if (_dominantGradient40097) { // if begin
                _TMP68 = 2;
            } else {
                _TMP68 = 1;
            } // end if
            _TMP67 = _TMP68;
        } else {
            _TMP67 = 0;
        } // end if
        _blendResult0097.x = _TMP67;
    } // end if
    _dst0097[0] = _TMP7.xyz;
    _dst0097[1] = _TMP7.xyz;
    _dst0097[2] = _TMP7.xyz;
    _dst0097[3] = _TMP7.xyz;
    _a1015 = bvec4(!(_blendResult0097.x == 0), !(_blendResult0097.y == 0), !(_blendResult0097.z == 0), !(_blendResult0097.w == 0));
    _TMP1012 = _a1015.x || _a1015.y || _a1015.z || _a1015.w;
    if (_TMP1012) { // if begin
        _TMP497 = dot(_TMP7.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP501 = dot(_TMP9.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP505 = dot(_TMP6.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP509 = dot(_TMP4.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP513 = dot(_TMP5.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _diff0518 = _TMP8.xyz - _TMP9.xyz;
        _Y0518 = dot(_diff0518, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0518 = 5.31519055E-01*(_diff0518.z - _Y0518);
        _Cr0518 = 6.78149998E-01*(_diff0518.x - _Y0518);
        _a0522 = _Y0518*_Y0518 + _Cb0518*_Cb0518 + _Cr0518*_Cr0518;
        _TMP89 = inversesqrt(_a0522);
        _TMP517 = 1.00000000E+00/_TMP89;
        _diff0526 = _TMP10.xyz - _TMP5.xyz;
        _Y0526 = dot(_diff0526, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0526 = 5.31519055E-01*(_diff0526.z - _Y0526);
        _Cr0526 = 6.78149998E-01*(_diff0526.x - _Y0526);
        _a0530 = _Y0526*_Y0526 + _Cb0526*_Cb0526 + _Cr0526*_Cr0526;
        _TMP89 = inversesqrt(_a0530);
        _TMP525 = 1.00000000E+00/_TMP89;
        _haveShallowLine0496 = 2.20000005E+00*_TMP517 <= _TMP525 && _TMP497 != _TMP501 && _TMP505 != _TMP501;
        _haveSteepLine0496 = 2.20000005E+00*_TMP525 <= _TMP517 && _TMP497 != _TMP513 && _TMP509 != _TMP513;
        _needBlend0496 = _blendResult0097.z != 0;
        _diff0536 = _TMP7.xyz - _TMP9.xyz;
        _Y0536 = dot(_diff0536, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0536 = 5.31519055E-01*(_diff0536.z - _Y0536);
        _Cr0536 = 6.78149998E-01*(_diff0536.x - _Y0536);
        _a0540 = _Y0536*_Y0536 + _Cb0536*_Cb0536 + _Cr0536*_Cr0536;
        _TMP89 = inversesqrt(_a0540);
        _TMP535 = 1.00000000E+00/_TMP89;
        _TMP72 = _TMP535 < 1.17647059E-01;
        _diff0546 = _TMP7.xyz - _TMP5.xyz;
        _Y0546 = dot(_diff0546, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0546 = 5.31519055E-01*(_diff0546.z - _Y0546);
        _Cr0546 = 6.78149998E-01*(_diff0546.x - _Y0546);
        _a0550 = _Y0546*_Y0546 + _Cb0546*_Cb0546 + _Cr0546*_Cr0546;
        _TMP89 = inversesqrt(_a0550);
        _TMP545 = 1.00000000E+00/_TMP89;
        _TMP73 = _TMP545 < 1.17647059E-01;
        _diff0556 = _TMP9.xyz - _TMP10.xyz;
        _Y0556 = dot(_diff0556, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0556 = 5.31519055E-01*(_diff0556.z - _Y0556);
        _Cr0556 = 6.78149998E-01*(_diff0556.x - _Y0556);
        _a0560 = _Y0556*_Y0556 + _Cb0556*_Cb0556 + _Cr0556*_Cr0556;
        _TMP89 = inversesqrt(_a0560);
        _TMP555 = 1.00000000E+00/_TMP89;
        _TMP74 = _TMP555 < 1.17647059E-01;
        _diff0566 = _TMP10.xyz - _TMP11.xyz;
        _Y0566 = dot(_diff0566, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0566 = 5.31519055E-01*(_diff0566.z - _Y0566);
        _Cr0566 = 6.78149998E-01*(_diff0566.x - _Y0566);
        _a0570 = _Y0566*_Y0566 + _Cb0566*_Cb0566 + _Cr0566*_Cr0566;
        _TMP89 = inversesqrt(_a0570);
        _TMP565 = 1.00000000E+00/_TMP89;
        _TMP75 = _TMP565 < 1.17647059E-01;
        _diff0576 = _TMP11.xyz - _TMP8.xyz;
        _Y0576 = dot(_diff0576, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0576 = 5.31519055E-01*(_diff0576.z - _Y0576);
        _Cr0576 = 6.78149998E-01*(_diff0576.x - _Y0576);
        _a0580 = _Y0576*_Y0576 + _Cb0576*_Cb0576 + _Cr0576*_Cr0576;
        _TMP89 = inversesqrt(_a0580);
        _TMP575 = 1.00000000E+00/_TMP89;
        _TMP76 = _TMP575 < 1.17647059E-01;
        _diff0586 = _TMP8.xyz - _TMP5.xyz;
        _Y0586 = dot(_diff0586, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0586 = 5.31519055E-01*(_diff0586.z - _Y0586);
        _Cr0586 = 6.78149998E-01*(_diff0586.x - _Y0586);
        _a0590 = _Y0586*_Y0586 + _Cb0586*_Cb0586 + _Cr0586*_Cr0586;
        _TMP89 = inversesqrt(_a0590);
        _TMP585 = 1.00000000E+00/_TMP89;
        _TMP77 = _TMP585 < 1.17647059E-01;
        _diff0596 = _TMP7.xyz - _TMP11.xyz;
        _Y0596 = dot(_diff0596, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0596 = 5.31519055E-01*(_diff0596.z - _Y0596);
        _Cr0596 = 6.78149998E-01*(_diff0596.x - _Y0596);
        _a0600 = _Y0596*_Y0596 + _Cb0596*_Cb0596 + _Cr0596*_Cr0596;
        _TMP89 = inversesqrt(_a0600);
        _TMP595 = 1.00000000E+00/_TMP89;
        _TMP78 = _TMP595 < 1.17647059E-01;
        _doLineBlend0496 = _blendResult0097.z >= 2 || !(_blendResult0097.y != 0 && !_TMP72 || _blendResult0097.w != 0 && !_TMP73 || _TMP74 && _TMP75 && _TMP76 && _TMP77 && !_TMP78);
        _diff0604 = _TMP7.xyz - _TMP8.xyz;
        _Y0604 = dot(_diff0604, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0604 = 5.31519055E-01*(_diff0604.z - _Y0604);
        _Cr0604 = 6.78149998E-01*(_diff0604.x - _Y0604);
        _a0608 = _Y0604*_Y0604 + _Cb0604*_Cb0604 + _Cr0604*_Cr0604;
        _TMP89 = inversesqrt(_a0608);
        _TMP603 = 1.00000000E+00/_TMP89;
        _diff0612 = _TMP7.xyz - _TMP10.xyz;
        _Y0612 = dot(_diff0612, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0612 = 5.31519055E-01*(_diff0612.z - _Y0612);
        _Cr0612 = 6.78149998E-01*(_diff0612.x - _Y0612);
        _a0616 = _Y0612*_Y0612 + _Cb0612*_Cb0612 + _Cr0612*_Cr0612;
        _TMP89 = inversesqrt(_a0616);
        _TMP611 = 1.00000000E+00/_TMP89;
        if (_TMP603 <= _TMP611) { // if begin
            _TMP79 = _TMP8.xyz;
        } else {
            _TMP79 = _TMP10.xyz;
        } // end if
        if (_needBlend0496 && _doLineBlend0496 && _haveSteepLine0496) { // if begin
            _TMP82 = 2.50000000E-01;
        } else {
            _TMP82 = 0.00000000E+00;
        } // end if
        _t0620 = float(_TMP82);
        _dst0496[1] = _TMP7.xyz + _t0620*(_TMP79 - _TMP7.xyz);
        if (_needBlend0496) { // if begin
            if (_doLineBlend0496) { // if begin
                if (_haveShallowLine0496) { // if begin
                    if (_haveSteepLine0496) { // if begin
                        _TMP86 = 8.33333313E-01;
                    } else {
                        _TMP86 = 7.50000000E-01;
                    } // end if
                    _TMP85 = _TMP86;
                } else {
                    if (_haveSteepLine0496) { // if begin
                        _TMP87 = 7.50000000E-01;
                    } else {
                        _TMP87 = 5.00000000E-01;
                    } // end if
                    _TMP85 = _TMP87;
                } // end if
                _TMP84 = _TMP85;
            } else {
                _TMP84 = 2.14601815E-01;
            } // end if
            _TMP83 = _TMP84;
        } else {
            _TMP83 = 0.00000000E+00;
        } // end if
        _t0622 = float(_TMP83);
        _dst0496[2] = _TMP7.xyz + _t0622*(_TMP79 - _TMP7.xyz);
        if (_needBlend0496 && _doLineBlend0496 && _haveShallowLine0496) { // if begin
            _TMP88 = 2.50000000E-01;
        } else {
            _TMP88 = 0.00000000E+00;
        } // end if
        _t0624 = float(_TMP88);
        _dst0496[3] = _TMP7.xyz + _t0624*(_TMP79 - _TMP7.xyz);
        _TMP626 = dot(_TMP7.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP630 = dot(_TMP11.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP634 = dot(_TMP10.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP638 = dot(_TMP6.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP642 = dot(_TMP3.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _diff0647 = _TMP4.xyz - _TMP11.xyz;
        _Y0647 = dot(_diff0647, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0647 = 5.31519055E-01*(_diff0647.z - _Y0647);
        _Cr0647 = 6.78149998E-01*(_diff0647.x - _Y0647);
        _a0651 = _Y0647*_Y0647 + _Cb0647*_Cb0647 + _Cr0647*_Cr0647;
        _TMP89 = inversesqrt(_a0651);
        _TMP646 = 1.00000000E+00/_TMP89;
        _diff0655 = _TMP8.xyz - _TMP3.xyz;
        _Y0655 = dot(_diff0655, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0655 = 5.31519055E-01*(_diff0655.z - _Y0655);
        _Cr0655 = 6.78149998E-01*(_diff0655.x - _Y0655);
        _a0659 = _Y0655*_Y0655 + _Cb0655*_Cb0655 + _Cr0655*_Cr0655;
        _TMP89 = inversesqrt(_a0659);
        _TMP654 = 1.00000000E+00/_TMP89;
        _haveShallowLine0625 = 2.20000005E+00*_TMP646 <= _TMP654 && _TMP626 != _TMP630 && _TMP634 != _TMP630;
        _haveSteepLine0625 = 2.20000005E+00*_TMP654 <= _TMP646 && _TMP626 != _TMP642 && _TMP638 != _TMP642;
        _needBlend0625 = _blendResult0097.y != 0;
        _diff0665 = _TMP7.xyz - _TMP11.xyz;
        _Y0665 = dot(_diff0665, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0665 = 5.31519055E-01*(_diff0665.z - _Y0665);
        _Cr0665 = 6.78149998E-01*(_diff0665.x - _Y0665);
        _a0669 = _Y0665*_Y0665 + _Cb0665*_Cb0665 + _Cr0665*_Cr0665;
        _TMP89 = inversesqrt(_a0669);
        _TMP664 = 1.00000000E+00/_TMP89;
        _TMP72 = _TMP664 < 1.17647059E-01;
        _diff0675 = _TMP7.xyz - _TMP3.xyz;
        _Y0675 = dot(_diff0675, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0675 = 5.31519055E-01*(_diff0675.z - _Y0675);
        _Cr0675 = 6.78149998E-01*(_diff0675.x - _Y0675);
        _a0679 = _Y0675*_Y0675 + _Cb0675*_Cb0675 + _Cr0675*_Cr0675;
        _TMP89 = inversesqrt(_a0679);
        _TMP674 = 1.00000000E+00/_TMP89;
        _TMP73 = _TMP674 < 1.17647059E-01;
        _diff0685 = _TMP11.xyz - _TMP8.xyz;
        _Y0685 = dot(_diff0685, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0685 = 5.31519055E-01*(_diff0685.z - _Y0685);
        _Cr0685 = 6.78149998E-01*(_diff0685.x - _Y0685);
        _a0689 = _Y0685*_Y0685 + _Cb0685*_Cb0685 + _Cr0685*_Cr0685;
        _TMP89 = inversesqrt(_a0689);
        _TMP684 = 1.00000000E+00/_TMP89;
        _TMP74 = _TMP684 < 1.17647059E-01;
        _diff0695 = _TMP8.xyz - _TMP5.xyz;
        _Y0695 = dot(_diff0695, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0695 = 5.31519055E-01*(_diff0695.z - _Y0695);
        _Cr0695 = 6.78149998E-01*(_diff0695.x - _Y0695);
        _a0699 = _Y0695*_Y0695 + _Cb0695*_Cb0695 + _Cr0695*_Cr0695;
        _TMP89 = inversesqrt(_a0699);
        _TMP694 = 1.00000000E+00/_TMP89;
        _TMP75 = _TMP694 < 1.17647059E-01;
        _diff0705 = _TMP5.xyz - _TMP4.xyz;
        _Y0705 = dot(_diff0705, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0705 = 5.31519055E-01*(_diff0705.z - _Y0705);
        _Cr0705 = 6.78149998E-01*(_diff0705.x - _Y0705);
        _a0709 = _Y0705*_Y0705 + _Cb0705*_Cb0705 + _Cr0705*_Cr0705;
        _TMP89 = inversesqrt(_a0709);
        _TMP704 = 1.00000000E+00/_TMP89;
        _TMP76 = _TMP704 < 1.17647059E-01;
        _diff0715 = _TMP4.xyz - _TMP3.xyz;
        _Y0715 = dot(_diff0715, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0715 = 5.31519055E-01*(_diff0715.z - _Y0715);
        _Cr0715 = 6.78149998E-01*(_diff0715.x - _Y0715);
        _a0719 = _Y0715*_Y0715 + _Cb0715*_Cb0715 + _Cr0715*_Cr0715;
        _TMP89 = inversesqrt(_a0719);
        _TMP714 = 1.00000000E+00/_TMP89;
        _TMP77 = _TMP714 < 1.17647059E-01;
        _diff0725 = _TMP7.xyz - _TMP5.xyz;
        _Y0725 = dot(_diff0725, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0725 = 5.31519055E-01*(_diff0725.z - _Y0725);
        _Cr0725 = 6.78149998E-01*(_diff0725.x - _Y0725);
        _a0729 = _Y0725*_Y0725 + _Cb0725*_Cb0725 + _Cr0725*_Cr0725;
        _TMP89 = inversesqrt(_a0729);
        _TMP724 = 1.00000000E+00/_TMP89;
        _TMP78 = _TMP724 < 1.17647059E-01;
        _doLineBlend0625 = _blendResult0097.y >= 2 || !(_blendResult0097.x != 0 && !_TMP72 || _blendResult0097.z != 0 && !_TMP73 || _TMP74 && _TMP75 && _TMP76 && _TMP77 && !_TMP78);
        _diff0733 = _TMP7.xyz - _TMP4.xyz;
        _Y0733 = dot(_diff0733, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0733 = 5.31519055E-01*(_diff0733.z - _Y0733);
        _Cr0733 = 6.78149998E-01*(_diff0733.x - _Y0733);
        _a0737 = _Y0733*_Y0733 + _Cb0733*_Cb0733 + _Cr0733*_Cr0733;
        _TMP89 = inversesqrt(_a0737);
        _TMP732 = 1.00000000E+00/_TMP89;
        _diff0741 = _TMP7.xyz - _TMP8.xyz;
        _Y0741 = dot(_diff0741, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0741 = 5.31519055E-01*(_diff0741.z - _Y0741);
        _Cr0741 = 6.78149998E-01*(_diff0741.x - _Y0741);
        _a0745 = _Y0741*_Y0741 + _Cb0741*_Cb0741 + _Cr0741*_Cr0741;
        _TMP89 = inversesqrt(_a0745);
        _TMP740 = 1.00000000E+00/_TMP89;
        if (_TMP732 <= _TMP740) { // if begin
            _TMP79 = _TMP4.xyz;
        } else {
            _TMP79 = _TMP8.xyz;
        } // end if
        if (_needBlend0625 && _doLineBlend0625 && _haveSteepLine0625) { // if begin
            _TMP82 = 2.50000000E-01;
        } else {
            _TMP82 = 0.00000000E+00;
        } // end if
        _t0749 = float(_TMP82);
        _dst0625[1] = _TMP7.xyz + _t0749*(_TMP79 - _TMP7.xyz);
        if (_needBlend0625) { // if begin
            if (_doLineBlend0625) { // if begin
                if (_haveShallowLine0625) { // if begin
                    if (_haveSteepLine0625) { // if begin
                        _TMP86 = 8.33333313E-01;
                    } else {
                        _TMP86 = 7.50000000E-01;
                    } // end if
                    _TMP85 = _TMP86;
                } else {
                    if (_haveSteepLine0625) { // if begin
                        _TMP87 = 7.50000000E-01;
                    } else {
                        _TMP87 = 5.00000000E-01;
                    } // end if
                    _TMP85 = _TMP87;
                } // end if
                _TMP84 = _TMP85;
            } else {
                _TMP84 = 2.14601815E-01;
            } // end if
            _TMP83 = _TMP84;
        } else {
            _TMP83 = 0.00000000E+00;
        } // end if
        _t0751 = float(_TMP83);
        _dst0625[2] = _dst0496[1] + _t0751*(_TMP79 - _dst0496[1]);
        if (_needBlend0625 && _doLineBlend0625 && _haveShallowLine0625) { // if begin
            _TMP88 = 2.50000000E-01;
        } else {
            _TMP88 = 0.00000000E+00;
        } // end if
        _t0753 = float(_TMP88);
        _dst0625[3] = _dst0496[2] + _t0753*(_TMP79 - _dst0496[2]);
        _TMP755 = dot(_TMP7.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP759 = dot(_TMP5.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP763 = dot(_TMP8.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP767 = dot(_TMP10.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP771 = dot(_TMP9.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _diff0776 = _TMP6.xyz - _TMP5.xyz;
        _Y0776 = dot(_diff0776, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0776 = 5.31519055E-01*(_diff0776.z - _Y0776);
        _Cr0776 = 6.78149998E-01*(_diff0776.x - _Y0776);
        _a0780 = _Y0776*_Y0776 + _Cb0776*_Cb0776 + _Cr0776*_Cr0776;
        _TMP89 = inversesqrt(_a0780);
        _TMP775 = 1.00000000E+00/_TMP89;
        _diff0784 = _TMP4.xyz - _TMP9.xyz;
        _Y0784 = dot(_diff0784, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0784 = 5.31519055E-01*(_diff0784.z - _Y0784);
        _Cr0784 = 6.78149998E-01*(_diff0784.x - _Y0784);
        _a0788 = _Y0784*_Y0784 + _Cb0784*_Cb0784 + _Cr0784*_Cr0784;
        _TMP89 = inversesqrt(_a0788);
        _TMP783 = 1.00000000E+00/_TMP89;
        _haveShallowLine0754 = 2.20000005E+00*_TMP775 <= _TMP783 && _TMP755 != _TMP759 && _TMP763 != _TMP759;
        _haveSteepLine0754 = 2.20000005E+00*_TMP783 <= _TMP775 && _TMP755 != _TMP771 && _TMP767 != _TMP771;
        _needBlend0754 = _blendResult0097.x != 0;
        _diff0794 = _TMP7.xyz - _TMP5.xyz;
        _Y0794 = dot(_diff0794, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0794 = 5.31519055E-01*(_diff0794.z - _Y0794);
        _Cr0794 = 6.78149998E-01*(_diff0794.x - _Y0794);
        _a0798 = _Y0794*_Y0794 + _Cb0794*_Cb0794 + _Cr0794*_Cr0794;
        _TMP89 = inversesqrt(_a0798);
        _TMP793 = 1.00000000E+00/_TMP89;
        _TMP72 = _TMP793 < 1.17647059E-01;
        _diff0804 = _TMP7.xyz - _TMP9.xyz;
        _Y0804 = dot(_diff0804, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0804 = 5.31519055E-01*(_diff0804.z - _Y0804);
        _Cr0804 = 6.78149998E-01*(_diff0804.x - _Y0804);
        _a0808 = _Y0804*_Y0804 + _Cb0804*_Cb0804 + _Cr0804*_Cr0804;
        _TMP89 = inversesqrt(_a0808);
        _TMP803 = 1.00000000E+00/_TMP89;
        _TMP73 = _TMP803 < 1.17647059E-01;
        _diff0814 = _TMP5.xyz - _TMP4.xyz;
        _Y0814 = dot(_diff0814, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0814 = 5.31519055E-01*(_diff0814.z - _Y0814);
        _Cr0814 = 6.78149998E-01*(_diff0814.x - _Y0814);
        _a0818 = _Y0814*_Y0814 + _Cb0814*_Cb0814 + _Cr0814*_Cr0814;
        _TMP89 = inversesqrt(_a0818);
        _TMP813 = 1.00000000E+00/_TMP89;
        _TMP74 = _TMP813 < 1.17647059E-01;
        _diff0824 = _TMP4.xyz - _TMP3.xyz;
        _Y0824 = dot(_diff0824, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0824 = 5.31519055E-01*(_diff0824.z - _Y0824);
        _Cr0824 = 6.78149998E-01*(_diff0824.x - _Y0824);
        _a0828 = _Y0824*_Y0824 + _Cb0824*_Cb0824 + _Cr0824*_Cr0824;
        _TMP89 = inversesqrt(_a0828);
        _TMP823 = 1.00000000E+00/_TMP89;
        _TMP75 = _TMP823 < 1.17647059E-01;
        _diff0834 = _TMP3.xyz - _TMP6.xyz;
        _Y0834 = dot(_diff0834, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0834 = 5.31519055E-01*(_diff0834.z - _Y0834);
        _Cr0834 = 6.78149998E-01*(_diff0834.x - _Y0834);
        _a0838 = _Y0834*_Y0834 + _Cb0834*_Cb0834 + _Cr0834*_Cr0834;
        _TMP89 = inversesqrt(_a0838);
        _TMP833 = 1.00000000E+00/_TMP89;
        _TMP76 = _TMP833 < 1.17647059E-01;
        _diff0844 = _TMP6.xyz - _TMP9.xyz;
        _Y0844 = dot(_diff0844, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0844 = 5.31519055E-01*(_diff0844.z - _Y0844);
        _Cr0844 = 6.78149998E-01*(_diff0844.x - _Y0844);
        _a0848 = _Y0844*_Y0844 + _Cb0844*_Cb0844 + _Cr0844*_Cr0844;
        _TMP89 = inversesqrt(_a0848);
        _TMP843 = 1.00000000E+00/_TMP89;
        _TMP77 = _TMP843 < 1.17647059E-01;
        _diff0854 = _TMP7.xyz - _TMP3.xyz;
        _Y0854 = dot(_diff0854, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0854 = 5.31519055E-01*(_diff0854.z - _Y0854);
        _Cr0854 = 6.78149998E-01*(_diff0854.x - _Y0854);
        _a0858 = _Y0854*_Y0854 + _Cb0854*_Cb0854 + _Cr0854*_Cr0854;
        _TMP89 = inversesqrt(_a0858);
        _TMP853 = 1.00000000E+00/_TMP89;
        _TMP78 = _TMP853 < 1.17647059E-01;
        _doLineBlend0754 = _blendResult0097.x >= 2 || !(_blendResult0097.w != 0 && !_TMP72 || _blendResult0097.y != 0 && !_TMP73 || _TMP74 && _TMP75 && _TMP76 && _TMP77 && !_TMP78);
        _diff0862 = _TMP7.xyz - _TMP6.xyz;
        _Y0862 = dot(_diff0862, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0862 = 5.31519055E-01*(_diff0862.z - _Y0862);
        _Cr0862 = 6.78149998E-01*(_diff0862.x - _Y0862);
        _a0866 = _Y0862*_Y0862 + _Cb0862*_Cb0862 + _Cr0862*_Cr0862;
        _TMP89 = inversesqrt(_a0866);
        _TMP861 = 1.00000000E+00/_TMP89;
        _diff0870 = _TMP7.xyz - _TMP4.xyz;
        _Y0870 = dot(_diff0870, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0870 = 5.31519055E-01*(_diff0870.z - _Y0870);
        _Cr0870 = 6.78149998E-01*(_diff0870.x - _Y0870);
        _a0874 = _Y0870*_Y0870 + _Cb0870*_Cb0870 + _Cr0870*_Cr0870;
        _TMP89 = inversesqrt(_a0874);
        _TMP869 = 1.00000000E+00/_TMP89;
        if (_TMP861 <= _TMP869) { // if begin
            _TMP79 = _TMP6.xyz;
        } else {
            _TMP79 = _TMP4.xyz;
        } // end if
        if (_needBlend0754 && _doLineBlend0754 && _haveSteepLine0754) { // if begin
            _TMP82 = 2.50000000E-01;
        } else {
            _TMP82 = 0.00000000E+00;
        } // end if
        _t0878 = float(_TMP82);
        _dst0754[1] = _dst0496[3] + _t0878*(_TMP79 - _dst0496[3]);
        if (_needBlend0754) { // if begin
            if (_doLineBlend0754) { // if begin
                if (_haveShallowLine0754) { // if begin
                    if (_haveSteepLine0754) { // if begin
                        _TMP86 = 8.33333313E-01;
                    } else {
                        _TMP86 = 7.50000000E-01;
                    } // end if
                    _TMP85 = _TMP86;
                } else {
                    if (_haveSteepLine0754) { // if begin
                        _TMP87 = 7.50000000E-01;
                    } else {
                        _TMP87 = 5.00000000E-01;
                    } // end if
                    _TMP85 = _TMP87;
                } // end if
                _TMP84 = _TMP85;
            } else {
                _TMP84 = 2.14601815E-01;
            } // end if
            _TMP83 = _TMP84;
        } else {
            _TMP83 = 0.00000000E+00;
        } // end if
        _t0880 = float(_TMP83);
        _dst0754[2] = _dst0625[1] + _t0880*(_TMP79 - _dst0625[1]);
        if (_needBlend0754 && _doLineBlend0754 && _haveShallowLine0754) { // if begin
            _TMP88 = 2.50000000E-01;
        } else {
            _TMP88 = 0.00000000E+00;
        } // end if
        _t0882 = float(_TMP88);
        _dst0754[3] = _dst0625[2] + _t0882*(_TMP79 - _dst0625[2]);
        _TMP884 = dot(_TMP7.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP888 = dot(_TMP3.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP892 = dot(_TMP4.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP896 = dot(_TMP8.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _TMP900 = dot(_TMP11.xyz, vec3( 6.55360000E+04, 2.56000000E+02, 1.00000000E+00));
        _diff0905 = _TMP10.xyz - _TMP3.xyz;
        _Y0905 = dot(_diff0905, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0905 = 5.31519055E-01*(_diff0905.z - _Y0905);
        _Cr0905 = 6.78149998E-01*(_diff0905.x - _Y0905);
        _a0909 = _Y0905*_Y0905 + _Cb0905*_Cb0905 + _Cr0905*_Cr0905;
        _TMP89 = inversesqrt(_a0909);
        _TMP904 = 1.00000000E+00/_TMP89;
        _diff0913 = _TMP6.xyz - _TMP11.xyz;
        _Y0913 = dot(_diff0913, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0913 = 5.31519055E-01*(_diff0913.z - _Y0913);
        _Cr0913 = 6.78149998E-01*(_diff0913.x - _Y0913);
        _a0917 = _Y0913*_Y0913 + _Cb0913*_Cb0913 + _Cr0913*_Cr0913;
        _TMP89 = inversesqrt(_a0917);
        _TMP912 = 1.00000000E+00/_TMP89;
        _haveShallowLine0883 = 2.20000005E+00*_TMP904 <= _TMP912 && _TMP884 != _TMP888 && _TMP892 != _TMP888;
        _haveSteepLine0883 = 2.20000005E+00*_TMP912 <= _TMP904 && _TMP884 != _TMP900 && _TMP896 != _TMP900;
        _needBlend0883 = _blendResult0097.w != 0;
        _diff0923 = _TMP7.xyz - _TMP3.xyz;
        _Y0923 = dot(_diff0923, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0923 = 5.31519055E-01*(_diff0923.z - _Y0923);
        _Cr0923 = 6.78149998E-01*(_diff0923.x - _Y0923);
        _a0927 = _Y0923*_Y0923 + _Cb0923*_Cb0923 + _Cr0923*_Cr0923;
        _TMP89 = inversesqrt(_a0927);
        _TMP922 = 1.00000000E+00/_TMP89;
        _TMP72 = _TMP922 < 1.17647059E-01;
        _diff0933 = _TMP7.xyz - _TMP11.xyz;
        _Y0933 = dot(_diff0933, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0933 = 5.31519055E-01*(_diff0933.z - _Y0933);
        _Cr0933 = 6.78149998E-01*(_diff0933.x - _Y0933);
        _a0937 = _Y0933*_Y0933 + _Cb0933*_Cb0933 + _Cr0933*_Cr0933;
        _TMP89 = inversesqrt(_a0937);
        _TMP932 = 1.00000000E+00/_TMP89;
        _TMP73 = _TMP932 < 1.17647059E-01;
        _diff0943 = _TMP3.xyz - _TMP6.xyz;
        _Y0943 = dot(_diff0943, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0943 = 5.31519055E-01*(_diff0943.z - _Y0943);
        _Cr0943 = 6.78149998E-01*(_diff0943.x - _Y0943);
        _a0947 = _Y0943*_Y0943 + _Cb0943*_Cb0943 + _Cr0943*_Cr0943;
        _TMP89 = inversesqrt(_a0947);
        _TMP942 = 1.00000000E+00/_TMP89;
        _TMP74 = _TMP942 < 1.17647059E-01;
        _diff0953 = _TMP6.xyz - _TMP9.xyz;
        _Y0953 = dot(_diff0953, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0953 = 5.31519055E-01*(_diff0953.z - _Y0953);
        _Cr0953 = 6.78149998E-01*(_diff0953.x - _Y0953);
        _a0957 = _Y0953*_Y0953 + _Cb0953*_Cb0953 + _Cr0953*_Cr0953;
        _TMP89 = inversesqrt(_a0957);
        _TMP952 = 1.00000000E+00/_TMP89;
        _TMP75 = _TMP952 < 1.17647059E-01;
        _diff0963 = _TMP9.xyz - _TMP10.xyz;
        _Y0963 = dot(_diff0963, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0963 = 5.31519055E-01*(_diff0963.z - _Y0963);
        _Cr0963 = 6.78149998E-01*(_diff0963.x - _Y0963);
        _a0967 = _Y0963*_Y0963 + _Cb0963*_Cb0963 + _Cr0963*_Cr0963;
        _TMP89 = inversesqrt(_a0967);
        _TMP962 = 1.00000000E+00/_TMP89;
        _TMP76 = _TMP962 < 1.17647059E-01;
        _diff0973 = _TMP10.xyz - _TMP11.xyz;
        _Y0973 = dot(_diff0973, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0973 = 5.31519055E-01*(_diff0973.z - _Y0973);
        _Cr0973 = 6.78149998E-01*(_diff0973.x - _Y0973);
        _a0977 = _Y0973*_Y0973 + _Cb0973*_Cb0973 + _Cr0973*_Cr0973;
        _TMP89 = inversesqrt(_a0977);
        _TMP972 = 1.00000000E+00/_TMP89;
        _TMP77 = _TMP972 < 1.17647059E-01;
        _diff0983 = _TMP7.xyz - _TMP9.xyz;
        _Y0983 = dot(_diff0983, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0983 = 5.31519055E-01*(_diff0983.z - _Y0983);
        _Cr0983 = 6.78149998E-01*(_diff0983.x - _Y0983);
        _a0987 = _Y0983*_Y0983 + _Cb0983*_Cb0983 + _Cr0983*_Cr0983;
        _TMP89 = inversesqrt(_a0987);
        _TMP982 = 1.00000000E+00/_TMP89;
        _TMP78 = _TMP982 < 1.17647059E-01;
        _doLineBlend0883 = _blendResult0097.w >= 2 || !(_blendResult0097.z != 0 && !_TMP72 || _blendResult0097.x != 0 && !_TMP73 || _TMP74 && _TMP75 && _TMP76 && _TMP77 && !_TMP78);
        _diff0991 = _TMP7.xyz - _TMP10.xyz;
        _Y0991 = dot(_diff0991, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0991 = 5.31519055E-01*(_diff0991.z - _Y0991);
        _Cr0991 = 6.78149998E-01*(_diff0991.x - _Y0991);
        _a0995 = _Y0991*_Y0991 + _Cb0991*_Cb0991 + _Cr0991*_Cr0991;
        _TMP89 = inversesqrt(_a0995);
        _TMP990 = 1.00000000E+00/_TMP89;
        _diff0999 = _TMP7.xyz - _TMP6.xyz;
        _Y0999 = dot(_diff0999, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0999 = 5.31519055E-01*(_diff0999.z - _Y0999);
        _Cr0999 = 6.78149998E-01*(_diff0999.x - _Y0999);
        _a1003 = _Y0999*_Y0999 + _Cb0999*_Cb0999 + _Cr0999*_Cr0999;
        _TMP89 = inversesqrt(_a1003);
        _TMP998 = 1.00000000E+00/_TMP89;
        if (_TMP990 <= _TMP998) { // if begin
            _TMP79 = _TMP10.xyz;
        } else {
            _TMP79 = _TMP6.xyz;
        } // end if
        if (_needBlend0883 && _doLineBlend0883 && _haveSteepLine0883) { // if begin
            _TMP82 = 2.50000000E-01;
        } else {
            _TMP82 = 0.00000000E+00;
        } // end if
        _t1007 = float(_TMP82);
        _dst0883[1] = _dst0625[3] + _t1007*(_TMP79 - _dst0625[3]);
        if (_needBlend0883) { // if begin
            if (_doLineBlend0883) { // if begin
                if (_haveShallowLine0883) { // if begin
                    if (_haveSteepLine0883) { // if begin
                        _TMP86 = 8.33333313E-01;
                    } else {
                        _TMP86 = 7.50000000E-01;
                    } // end if
                    _TMP85 = _TMP86;
                } else {
                    if (_haveSteepLine0883) { // if begin
                        _TMP87 = 7.50000000E-01;
                    } else {
                        _TMP87 = 5.00000000E-01;
                    } // end if
                    _TMP85 = _TMP87;
                } // end if
                _TMP84 = _TMP85;
            } else {
                _TMP84 = 2.14601815E-01;
            } // end if
            _TMP83 = _TMP84;
        } else {
            _TMP83 = 0.00000000E+00;
        } // end if
        _t1009 = float(_TMP83);
        _dst0883[2] = _dst0754[1] + _t1009*(_TMP79 - _dst0754[1]);
        if (_needBlend0883 && _doLineBlend0883 && _haveShallowLine0883) { // if begin
            _TMP88 = 2.50000000E-01;
        } else {
            _TMP88 = 0.00000000E+00;
        } // end if
        _t1011 = float(_TMP88);
        _dst0883[3] = _dst0754[2] + _t1011*(_TMP79 - _dst0754[2]);
        _dst0097[3] = _dst0883[2];
        _dst0097[2] = _dst0883[1];
        _dst0097[1] = _dst0754[3];
        _dst0097[0] = _dst0883[3];
    } // end if
    _x1017 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _TMP69 = fract(_x1017);
    _f0097 = vec2(float((_TMP69.x >= 5.00000000E-01)), float((_TMP69.y >= 5.00000000E-01)));
    _TMP70 = _dst0097[0] + _f0097.x*(_dst0097[1] - _dst0097[0]);
    _TMP71 = _dst0097[3] + _f0097.x*(_dst0097[2] - _dst0097[3]);
    _res0097 = _TMP70 + _f0097.y*(_TMP71 - _TMP70);
    _ret_0 = vec4(_res0097.x, _res0097.y, _res0097.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
