// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/ntsc/shaders/artifact-colors -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: ntsc/shaders/artifact-colors/artifact-colors2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic F_COL
//semantic SATURATION
//semantic BRIGHTNESS
//semantic F_LUMA_LP
//semantic HUE
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic pi
//semantic tau
//semantic yiq2rgb
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size1 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float SATURATION :  : _SATURATION : -1 : 1
//var float BRIGHTNESS :  : _BRIGHTNESS : -1 : 1
//var float F_LUMA_LP :  : _F_LUMA_LP : -1 : 1
//var float HUE :  : _HUE : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float pi :  : _pi : -1 : 1
//var float tau :  : _tau : -1 : 1
//var float3x3 yiq2rgb :  : _yiq2rgb[0], 3 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1
//default pi = 3.141593
//default tau = 6.283185
//default yiq2rgb[0] = 1 1 1
//default yiq2rgb[1] = 0.956 -0.272 -1.106
//default yiq2rgb[2] = 0.621 -0.647 1.703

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
float _TMP35;
float _TMP34;
float _TMP33;
float _TMP32;
float _TMP38;
float _TMP39;
float _TMP37;
float _TMP36;
uniform input _IN1;
vec4 _TMP57;
vec2 _c0060;
float _wc0062;
float _wnd0064;
float _a0066;
float _a0068;
float _x0070;
float _a0072;
vec4 _TMP73;
vec2 _uv0074;
vec2 _c0076;
float _wc0078;
float _wnd0080;
float _a0082;
float _a0084;
float _x0086;
float _a0088;
vec4 _TMP89;
vec2 _uv0090;
vec2 _c0092;
float _wc0094;
float _wnd0096;
float _a0098;
float _a0100;
float _x0102;
float _a0104;
vec4 _TMP105;
vec2 _uv0106;
vec2 _c0108;
float _wc0110;
float _wnd0112;
float _a0114;
float _a0116;
float _x0118;
float _a0120;
vec4 _TMP121;
vec2 _uv0122;
vec2 _c0124;
float _wc0126;
float _wnd0128;
float _a0130;
float _a0132;
float _x0134;
float _a0136;
vec4 _TMP137;
vec2 _uv0138;
vec2 _c0140;
float _wc0142;
float _wnd0144;
float _a0146;
float _a0148;
float _x0150;
float _a0152;
vec4 _TMP153;
vec2 _uv0154;
vec2 _c0156;
float _wc0158;
float _wnd0160;
float _a0162;
float _a0164;
float _x0166;
float _a0168;
vec4 _TMP169;
vec2 _uv0170;
vec2 _c0172;
float _wc0174;
float _wnd0176;
float _a0178;
float _a0180;
float _x0182;
float _a0184;
vec4 _TMP185;
vec2 _uv0186;
vec2 _c0188;
float _wc0190;
float _wnd0192;
float _a0194;
float _a0196;
float _x0198;
float _a0200;
vec4 _TMP201;
vec2 _uv0202;
vec2 _c0204;
float _wc0206;
float _wnd0208;
float _a0210;
float _a0212;
float _x0214;
float _a0216;
vec4 _TMP217;
vec2 _uv0218;
vec2 _c0220;
float _wc0222;
float _wnd0224;
float _a0226;
float _a0228;
float _x0230;
float _a0232;
vec4 _TMP233;
vec2 _uv0234;
vec2 _c0236;
float _wc0238;
float _wnd0240;
float _a0242;
float _a0244;
float _x0246;
float _a0248;
vec4 _TMP249;
vec2 _uv0250;
vec2 _c0252;
float _wc0254;
float _wnd0256;
float _a0258;
float _a0260;
float _x0262;
float _a0264;
vec4 _TMP265;
vec2 _uv0266;
vec2 _c0268;
float _wc0270;
float _wnd0272;
float _a0274;
float _a0276;
float _x0278;
float _a0280;
vec4 _TMP281;
vec2 _uv0282;
vec2 _c0284;
float _wc0286;
float _wnd0288;
float _a0290;
float _a0292;
vec4 _TMP297;
vec2 _uv0298;
vec2 _c0300;
float _wc0302;
float _wnd0304;
float _a0306;
float _a0308;
float _x0310;
float _a0312;
vec4 _TMP313;
vec2 _uv0314;
vec2 _c0316;
float _wc0318;
float _wnd0320;
float _a0322;
float _a0324;
float _x0326;
float _a0328;
vec4 _TMP329;
vec2 _uv0330;
vec2 _c0332;
float _wc0334;
float _wnd0336;
float _a0338;
float _a0340;
float _x0342;
float _a0344;
vec4 _TMP345;
vec2 _uv0346;
vec2 _c0348;
float _wc0350;
float _wnd0352;
float _a0354;
float _a0356;
float _x0358;
float _a0360;
vec4 _TMP361;
vec2 _uv0362;
vec2 _c0364;
float _wc0366;
float _wnd0368;
float _a0370;
float _a0372;
float _x0374;
float _a0376;
vec4 _TMP377;
vec2 _uv0378;
vec2 _c0380;
float _wc0382;
float _wnd0384;
float _a0386;
float _a0388;
float _x0390;
float _a0392;
vec4 _TMP393;
vec2 _uv0394;
vec2 _c0396;
float _wc0398;
float _wnd0400;
float _a0402;
float _a0404;
float _x0406;
float _a0408;
vec4 _TMP409;
vec2 _uv0410;
vec2 _c0412;
float _wc0414;
float _wnd0416;
float _a0418;
float _a0420;
float _x0422;
float _a0424;
vec4 _TMP425;
vec2 _uv0426;
vec2 _c0428;
float _wc0430;
float _wnd0432;
float _a0434;
float _a0436;
float _x0438;
float _a0440;
vec4 _TMP441;
vec2 _uv0442;
vec2 _c0444;
float _wc0446;
float _wnd0448;
float _a0450;
float _a0452;
float _x0454;
float _a0456;
vec4 _TMP457;
vec2 _uv0458;
vec2 _c0460;
float _wc0462;
float _wnd0464;
float _a0466;
float _a0468;
float _x0470;
float _a0472;
vec4 _TMP473;
vec2 _uv0474;
vec2 _c0476;
float _wc0478;
float _wnd0480;
float _a0482;
float _a0484;
float _x0486;
float _a0488;
vec4 _TMP489;
vec2 _uv0490;
vec2 _c0492;
float _wc0494;
float _wnd0496;
float _a0498;
float _a0500;
float _x0502;
float _a0504;
vec4 _TMP505;
vec2 _uv0506;
vec2 _c0508;
float _wc0510;
float _wnd0512;
float _x0518;
float _a0520;
vec4 _TMP521;
vec2 _uv0522;
vec2 _c0524;
float _a0526;
vec2 _TMP540526[2];
vec2 _r0536;
vec3 _r0542;
vec3 _v0542;
uniform float _SATURATION;
uniform float _BRIGHTNESS;
uniform float _F_LUMA_LP;
uniform float _HUE;
uniform sampler2D _decal;
uniform float _pi;
uniform float _tau;
uniform vec3 _yiq2rgb[3];

 // main procedure, the original name was main_fragment
void main()
{

    float _Flumlp;
    vec2 _fc;
    vec2 _uv1;
    vec2 _chroma;
    float _lp;
    vec2 _TMP53;

    _Flumlp = _IN1._video_size1.x*_F_LUMA_LP;
    _fc = gl_TexCoord[0].xy*_IN1._output_size1.xy*(_IN1._texture_size1.xy/_IN1._video_size1.xy);
    _uv1 = _fc.xy/(_IN1._output_size1.xy/_IN1._video_size1.xy);
    _c0060 = _uv1/_IN1._texture_size1.xy;
    _TMP57 = texture2D(_decal, _c0060);
    _wc0062 = _Flumlp/_IN1._video_size1.x;
    _a0066 = 2.00000000E+00*_pi;
    _TMP36 = cos(_a0066);
    _wnd0064 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0068 = 4.00000000E+00*_pi;
    _TMP37 = cos(_a0068);
    _wnd0064 = _wnd0064 + 7.99999982E-02*_TMP37;
    _x0070 = 2.00000000E+00*_wc0062*1.40000000E+01;
    if (_x0070 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0072 = _x0070*_pi;
        _TMP39 = sin(_a0072);
        _TMP38 = _TMP39/(_x0070*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0062*_wnd0064*_TMP38;
    _uv0074 = _uv1 - vec2( -1.45000000E+01, 0.00000000E+00);
    _c0076 = _uv0074/_IN1._texture_size1.xy;
    _TMP73 = texture2D(_decal, _c0076);
    _chroma = _TMP73.yz*_lp;
    _wc0078 = _Flumlp/_IN1._video_size1.x;
    _a0082 = 2.00000000E+00*_pi*9.64285731E-01;
    _TMP36 = cos(_a0082);
    _wnd0080 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0084 = 4.00000000E+00*_pi*9.64285731E-01;
    _TMP37 = cos(_a0084);
    _wnd0080 = _wnd0080 + 7.99999982E-02*_TMP37;
    _x0086 = 2.00000000E+00*_wc0078*1.30000000E+01;
    if (_x0086 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0088 = _x0086*_pi;
        _TMP39 = sin(_a0088);
        _TMP38 = _TMP39/(_x0086*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0078*_wnd0080*_TMP38;
    _uv0090 = _uv1 - vec2( -1.35000000E+01, 0.00000000E+00);
    _c0092 = _uv0090/_IN1._texture_size1.xy;
    _TMP89 = texture2D(_decal, _c0092);
    _chroma = _chroma + _TMP89.yz*_lp;
    _wc0094 = _Flumlp/_IN1._video_size1.x;
    _a0098 = 2.00000000E+00*_pi*9.28571403E-01;
    _TMP36 = cos(_a0098);
    _wnd0096 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0100 = 4.00000000E+00*_pi*9.28571403E-01;
    _TMP37 = cos(_a0100);
    _wnd0096 = _wnd0096 + 7.99999982E-02*_TMP37;
    _x0102 = 2.00000000E+00*_wc0094*1.20000000E+01;
    if (_x0102 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0104 = _x0102*_pi;
        _TMP39 = sin(_a0104);
        _TMP38 = _TMP39/(_x0102*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0094*_wnd0096*_TMP38;
    _uv0106 = _uv1 - vec2( -1.25000000E+01, 0.00000000E+00);
    _c0108 = _uv0106/_IN1._texture_size1.xy;
    _TMP105 = texture2D(_decal, _c0108);
    _chroma = _chroma + _TMP105.yz*_lp;
    _wc0110 = _Flumlp/_IN1._video_size1.x;
    _a0114 = 2.00000000E+00*_pi*8.92857134E-01;
    _TMP36 = cos(_a0114);
    _wnd0112 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0116 = 4.00000000E+00*_pi*8.92857134E-01;
    _TMP37 = cos(_a0116);
    _wnd0112 = _wnd0112 + 7.99999982E-02*_TMP37;
    _x0118 = 2.00000000E+00*_wc0110*1.10000000E+01;
    if (_x0118 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0120 = _x0118*_pi;
        _TMP39 = sin(_a0120);
        _TMP38 = _TMP39/(_x0118*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0110*_wnd0112*_TMP38;
    _uv0122 = _uv1 - vec2( -1.15000000E+01, 0.00000000E+00);
    _c0124 = _uv0122/_IN1._texture_size1.xy;
    _TMP121 = texture2D(_decal, _c0124);
    _chroma = _chroma + _TMP121.yz*_lp;
    _wc0126 = _Flumlp/_IN1._video_size1.x;
    _a0130 = 2.00000000E+00*_pi*8.57142866E-01;
    _TMP36 = cos(_a0130);
    _wnd0128 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0132 = 4.00000000E+00*_pi*8.57142866E-01;
    _TMP37 = cos(_a0132);
    _wnd0128 = _wnd0128 + 7.99999982E-02*_TMP37;
    _x0134 = 2.00000000E+00*_wc0126*1.00000000E+01;
    if (_x0134 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0136 = _x0134*_pi;
        _TMP39 = sin(_a0136);
        _TMP38 = _TMP39/(_x0134*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0126*_wnd0128*_TMP38;
    _uv0138 = _uv1 - vec2( -1.05000000E+01, 0.00000000E+00);
    _c0140 = _uv0138/_IN1._texture_size1.xy;
    _TMP137 = texture2D(_decal, _c0140);
    _chroma = _chroma + _TMP137.yz*_lp;
    _wc0142 = _Flumlp/_IN1._video_size1.x;
    _a0146 = 2.00000000E+00*_pi*8.21428597E-01;
    _TMP36 = cos(_a0146);
    _wnd0144 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0148 = 4.00000000E+00*_pi*8.21428597E-01;
    _TMP37 = cos(_a0148);
    _wnd0144 = _wnd0144 + 7.99999982E-02*_TMP37;
    _x0150 = 2.00000000E+00*_wc0142*9.00000000E+00;
    if (_x0150 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0152 = _x0150*_pi;
        _TMP39 = sin(_a0152);
        _TMP38 = _TMP39/(_x0150*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0142*_wnd0144*_TMP38;
    _uv0154 = _uv1 - vec2( -9.50000000E+00, 0.00000000E+00);
    _c0156 = _uv0154/_IN1._texture_size1.xy;
    _TMP153 = texture2D(_decal, _c0156);
    _chroma = _chroma + _TMP153.yz*_lp;
    _wc0158 = _Flumlp/_IN1._video_size1.x;
    _a0162 = 2.00000000E+00*_pi*7.85714269E-01;
    _TMP36 = cos(_a0162);
    _wnd0160 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0164 = 4.00000000E+00*_pi*7.85714269E-01;
    _TMP37 = cos(_a0164);
    _wnd0160 = _wnd0160 + 7.99999982E-02*_TMP37;
    _x0166 = 2.00000000E+00*_wc0158*8.00000000E+00;
    if (_x0166 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0168 = _x0166*_pi;
        _TMP39 = sin(_a0168);
        _TMP38 = _TMP39/(_x0166*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0158*_wnd0160*_TMP38;
    _uv0170 = _uv1 - vec2( -8.50000000E+00, 0.00000000E+00);
    _c0172 = _uv0170/_IN1._texture_size1.xy;
    _TMP169 = texture2D(_decal, _c0172);
    _chroma = _chroma + _TMP169.yz*_lp;
    _wc0174 = _Flumlp/_IN1._video_size1.x;
    _a0178 = 2.00000000E+00*_pi*7.50000000E-01;
    _TMP36 = cos(_a0178);
    _wnd0176 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0180 = 4.00000000E+00*_pi*7.50000000E-01;
    _TMP37 = cos(_a0180);
    _wnd0176 = _wnd0176 + 7.99999982E-02*_TMP37;
    _x0182 = 2.00000000E+00*_wc0174*7.00000000E+00;
    if (_x0182 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0184 = _x0182*_pi;
        _TMP39 = sin(_a0184);
        _TMP38 = _TMP39/(_x0182*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0174*_wnd0176*_TMP38;
    _uv0186 = _uv1 - vec2( -7.50000000E+00, 0.00000000E+00);
    _c0188 = _uv0186/_IN1._texture_size1.xy;
    _TMP185 = texture2D(_decal, _c0188);
    _chroma = _chroma + _TMP185.yz*_lp;
    _wc0190 = _Flumlp/_IN1._video_size1.x;
    _a0194 = 2.00000000E+00*_pi*7.14285731E-01;
    _TMP36 = cos(_a0194);
    _wnd0192 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0196 = 4.00000000E+00*_pi*7.14285731E-01;
    _TMP37 = cos(_a0196);
    _wnd0192 = _wnd0192 + 7.99999982E-02*_TMP37;
    _x0198 = 2.00000000E+00*_wc0190*6.00000000E+00;
    if (_x0198 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0200 = _x0198*_pi;
        _TMP39 = sin(_a0200);
        _TMP38 = _TMP39/(_x0198*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0190*_wnd0192*_TMP38;
    _uv0202 = _uv1 - vec2( -6.50000000E+00, 0.00000000E+00);
    _c0204 = _uv0202/_IN1._texture_size1.xy;
    _TMP201 = texture2D(_decal, _c0204);
    _chroma = _chroma + _TMP201.yz*_lp;
    _wc0206 = _Flumlp/_IN1._video_size1.x;
    _a0210 = 2.00000000E+00*_pi*6.78571403E-01;
    _TMP36 = cos(_a0210);
    _wnd0208 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0212 = 4.00000000E+00*_pi*6.78571403E-01;
    _TMP37 = cos(_a0212);
    _wnd0208 = _wnd0208 + 7.99999982E-02*_TMP37;
    _x0214 = 2.00000000E+00*_wc0206*5.00000000E+00;
    if (_x0214 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0216 = _x0214*_pi;
        _TMP39 = sin(_a0216);
        _TMP38 = _TMP39/(_x0214*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0206*_wnd0208*_TMP38;
    _uv0218 = _uv1 - vec2( -5.50000000E+00, 0.00000000E+00);
    _c0220 = _uv0218/_IN1._texture_size1.xy;
    _TMP217 = texture2D(_decal, _c0220);
    _chroma = _chroma + _TMP217.yz*_lp;
    _wc0222 = _Flumlp/_IN1._video_size1.x;
    _a0226 = 2.00000000E+00*_pi*6.42857134E-01;
    _TMP36 = cos(_a0226);
    _wnd0224 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0228 = 4.00000000E+00*_pi*6.42857134E-01;
    _TMP37 = cos(_a0228);
    _wnd0224 = _wnd0224 + 7.99999982E-02*_TMP37;
    _x0230 = 2.00000000E+00*_wc0222*4.00000000E+00;
    if (_x0230 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0232 = _x0230*_pi;
        _TMP39 = sin(_a0232);
        _TMP38 = _TMP39/(_x0230*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0222*_wnd0224*_TMP38;
    _uv0234 = _uv1 - vec2( -4.50000000E+00, 0.00000000E+00);
    _c0236 = _uv0234/_IN1._texture_size1.xy;
    _TMP233 = texture2D(_decal, _c0236);
    _chroma = _chroma + _TMP233.yz*_lp;
    _wc0238 = _Flumlp/_IN1._video_size1.x;
    _a0242 = 2.00000000E+00*_pi*6.07142866E-01;
    _TMP36 = cos(_a0242);
    _wnd0240 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0244 = 4.00000000E+00*_pi*6.07142866E-01;
    _TMP37 = cos(_a0244);
    _wnd0240 = _wnd0240 + 7.99999982E-02*_TMP37;
    _x0246 = 2.00000000E+00*_wc0238*3.00000000E+00;
    if (_x0246 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0248 = _x0246*_pi;
        _TMP39 = sin(_a0248);
        _TMP38 = _TMP39/(_x0246*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0238*_wnd0240*_TMP38;
    _uv0250 = _uv1 - vec2( -3.50000000E+00, 0.00000000E+00);
    _c0252 = _uv0250/_IN1._texture_size1.xy;
    _TMP249 = texture2D(_decal, _c0252);
    _chroma = _chroma + _TMP249.yz*_lp;
    _wc0254 = _Flumlp/_IN1._video_size1.x;
    _a0258 = 2.00000000E+00*_pi*5.71428597E-01;
    _TMP36 = cos(_a0258);
    _wnd0256 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0260 = 4.00000000E+00*_pi*5.71428597E-01;
    _TMP37 = cos(_a0260);
    _wnd0256 = _wnd0256 + 7.99999982E-02*_TMP37;
    _x0262 = 2.00000000E+00*_wc0254*2.00000000E+00;
    if (_x0262 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0264 = _x0262*_pi;
        _TMP39 = sin(_a0264);
        _TMP38 = _TMP39/(_x0262*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0254*_wnd0256*_TMP38;
    _uv0266 = _uv1 - vec2( -2.50000000E+00, 0.00000000E+00);
    _c0268 = _uv0266/_IN1._texture_size1.xy;
    _TMP265 = texture2D(_decal, _c0268);
    _chroma = _chroma + _TMP265.yz*_lp;
    _wc0270 = _Flumlp/_IN1._video_size1.x;
    _a0274 = 2.00000000E+00*_pi*5.35714269E-01;
    _TMP36 = cos(_a0274);
    _wnd0272 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0276 = 4.00000000E+00*_pi*5.35714269E-01;
    _TMP37 = cos(_a0276);
    _wnd0272 = _wnd0272 + 7.99999982E-02*_TMP37;
    _x0278 = 2.00000000E+00*_wc0270;
    if (_x0278 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0280 = _x0278*_pi;
        _TMP39 = sin(_a0280);
        _TMP38 = _TMP39/(_x0278*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0270*_wnd0272*_TMP38;
    _uv0282 = _uv1 - vec2( -1.50000000E+00, 0.00000000E+00);
    _c0284 = _uv0282/_IN1._texture_size1.xy;
    _TMP281 = texture2D(_decal, _c0284);
    _chroma = _chroma + _TMP281.yz*_lp;
    _wc0286 = _Flumlp/_IN1._video_size1.x;
    _a0290 = 2.00000000E+00*_pi*5.00000000E-01;
    _TMP36 = cos(_a0290);
    _wnd0288 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0292 = 4.00000000E+00*_pi*5.00000000E-01;
    _TMP37 = cos(_a0292);
    _wnd0288 = _wnd0288 + 7.99999982E-02*_TMP37;
    _lp = 2.00000000E+00*_wc0286*_wnd0288;
    _uv0298 = _uv1 - vec2( -5.00000000E-01, 0.00000000E+00);
    _c0300 = _uv0298/_IN1._texture_size1.xy;
    _TMP297 = texture2D(_decal, _c0300);
    _chroma = _chroma + _TMP297.yz*_lp;
    _wc0302 = _Flumlp/_IN1._video_size1.x;
    _a0306 = 2.00000000E+00*_pi*4.64285702E-01;
    _TMP36 = cos(_a0306);
    _wnd0304 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0308 = 4.00000000E+00*_pi*4.64285702E-01;
    _TMP37 = cos(_a0308);
    _wnd0304 = _wnd0304 + 7.99999982E-02*_TMP37;
    _x0310 = -(2.00000000E+00*_wc0302);
    if (_x0310 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0312 = _x0310*_pi;
        _TMP39 = sin(_a0312);
        _TMP38 = _TMP39/(_x0310*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0302*_wnd0304*_TMP38;
    _uv0314 = _uv1 - vec2( 5.00000000E-01, 0.00000000E+00);
    _c0316 = _uv0314/_IN1._texture_size1.xy;
    _TMP313 = texture2D(_decal, _c0316);
    _chroma = _chroma + _TMP313.yz*_lp;
    _wc0318 = _Flumlp/_IN1._video_size1.x;
    _a0322 = 2.00000000E+00*_pi*4.28571433E-01;
    _TMP36 = cos(_a0322);
    _wnd0320 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0324 = 4.00000000E+00*_pi*4.28571433E-01;
    _TMP37 = cos(_a0324);
    _wnd0320 = _wnd0320 + 7.99999982E-02*_TMP37;
    _x0326 = 2.00000000E+00*_wc0318*-2.00000000E+00;
    if (_x0326 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0328 = _x0326*_pi;
        _TMP39 = sin(_a0328);
        _TMP38 = _TMP39/(_x0326*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0318*_wnd0320*_TMP38;
    _uv0330 = _uv1 - vec2( 1.50000000E+00, 0.00000000E+00);
    _c0332 = _uv0330/_IN1._texture_size1.xy;
    _TMP329 = texture2D(_decal, _c0332);
    _chroma = _chroma + _TMP329.yz*_lp;
    _wc0334 = _Flumlp/_IN1._video_size1.x;
    _a0338 = 2.00000000E+00*_pi*3.92857134E-01;
    _TMP36 = cos(_a0338);
    _wnd0336 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0340 = 4.00000000E+00*_pi*3.92857134E-01;
    _TMP37 = cos(_a0340);
    _wnd0336 = _wnd0336 + 7.99999982E-02*_TMP37;
    _x0342 = 2.00000000E+00*_wc0334*-3.00000000E+00;
    if (_x0342 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0344 = _x0342*_pi;
        _TMP39 = sin(_a0344);
        _TMP38 = _TMP39/(_x0342*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0334*_wnd0336*_TMP38;
    _uv0346 = _uv1 - vec2( 2.50000000E+00, 0.00000000E+00);
    _c0348 = _uv0346/_IN1._texture_size1.xy;
    _TMP345 = texture2D(_decal, _c0348);
    _chroma = _chroma + _TMP345.yz*_lp;
    _wc0350 = _Flumlp/_IN1._video_size1.x;
    _a0354 = 2.00000000E+00*_pi*3.57142866E-01;
    _TMP36 = cos(_a0354);
    _wnd0352 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0356 = 4.00000000E+00*_pi*3.57142866E-01;
    _TMP37 = cos(_a0356);
    _wnd0352 = _wnd0352 + 7.99999982E-02*_TMP37;
    _x0358 = 2.00000000E+00*_wc0350*-4.00000000E+00;
    if (_x0358 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0360 = _x0358*_pi;
        _TMP39 = sin(_a0360);
        _TMP38 = _TMP39/(_x0358*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0350*_wnd0352*_TMP38;
    _uv0362 = _uv1 - vec2( 3.50000000E+00, 0.00000000E+00);
    _c0364 = _uv0362/_IN1._texture_size1.xy;
    _TMP361 = texture2D(_decal, _c0364);
    _chroma = _chroma + _TMP361.yz*_lp;
    _wc0366 = _Flumlp/_IN1._video_size1.x;
    _a0370 = 2.00000000E+00*_pi*3.21428567E-01;
    _TMP36 = cos(_a0370);
    _wnd0368 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0372 = 4.00000000E+00*_pi*3.21428567E-01;
    _TMP37 = cos(_a0372);
    _wnd0368 = _wnd0368 + 7.99999982E-02*_TMP37;
    _x0374 = 2.00000000E+00*_wc0366*-5.00000000E+00;
    if (_x0374 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0376 = _x0374*_pi;
        _TMP39 = sin(_a0376);
        _TMP38 = _TMP39/(_x0374*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0366*_wnd0368*_TMP38;
    _uv0378 = _uv1 - vec2( 4.50000000E+00, 0.00000000E+00);
    _c0380 = _uv0378/_IN1._texture_size1.xy;
    _TMP377 = texture2D(_decal, _c0380);
    _chroma = _chroma + _TMP377.yz*_lp;
    _wc0382 = _Flumlp/_IN1._video_size1.x;
    _a0386 = 2.00000000E+00*_pi*2.85714298E-01;
    _TMP36 = cos(_a0386);
    _wnd0384 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0388 = 4.00000000E+00*_pi*2.85714298E-01;
    _TMP37 = cos(_a0388);
    _wnd0384 = _wnd0384 + 7.99999982E-02*_TMP37;
    _x0390 = 2.00000000E+00*_wc0382*-6.00000000E+00;
    if (_x0390 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0392 = _x0390*_pi;
        _TMP39 = sin(_a0392);
        _TMP38 = _TMP39/(_x0390*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0382*_wnd0384*_TMP38;
    _uv0394 = _uv1 - vec2( 5.50000000E+00, 0.00000000E+00);
    _c0396 = _uv0394/_IN1._texture_size1.xy;
    _TMP393 = texture2D(_decal, _c0396);
    _chroma = _chroma + _TMP393.yz*_lp;
    _wc0398 = _Flumlp/_IN1._video_size1.x;
    _a0402 = 2.00000000E+00*_pi*2.50000000E-01;
    _TMP36 = cos(_a0402);
    _wnd0400 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0404 = 4.00000000E+00*_pi*2.50000000E-01;
    _TMP37 = cos(_a0404);
    _wnd0400 = _wnd0400 + 7.99999982E-02*_TMP37;
    _x0406 = 2.00000000E+00*_wc0398*-7.00000000E+00;
    if (_x0406 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0408 = _x0406*_pi;
        _TMP39 = sin(_a0408);
        _TMP38 = _TMP39/(_x0406*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0398*_wnd0400*_TMP38;
    _uv0410 = _uv1 - vec2( 6.50000000E+00, 0.00000000E+00);
    _c0412 = _uv0410/_IN1._texture_size1.xy;
    _TMP409 = texture2D(_decal, _c0412);
    _chroma = _chroma + _TMP409.yz*_lp;
    _wc0414 = _Flumlp/_IN1._video_size1.x;
    _a0418 = 2.00000000E+00*_pi*2.14285716E-01;
    _TMP36 = cos(_a0418);
    _wnd0416 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0420 = 4.00000000E+00*_pi*2.14285716E-01;
    _TMP37 = cos(_a0420);
    _wnd0416 = _wnd0416 + 7.99999982E-02*_TMP37;
    _x0422 = 2.00000000E+00*_wc0414*-8.00000000E+00;
    if (_x0422 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0424 = _x0422*_pi;
        _TMP39 = sin(_a0424);
        _TMP38 = _TMP39/(_x0422*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0414*_wnd0416*_TMP38;
    _uv0426 = _uv1 - vec2( 7.50000000E+00, 0.00000000E+00);
    _c0428 = _uv0426/_IN1._texture_size1.xy;
    _TMP425 = texture2D(_decal, _c0428);
    _chroma = _chroma + _TMP425.yz*_lp;
    _wc0430 = _Flumlp/_IN1._video_size1.x;
    _a0434 = 2.00000000E+00*_pi*1.78571433E-01;
    _TMP36 = cos(_a0434);
    _wnd0432 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0436 = 4.00000000E+00*_pi*1.78571433E-01;
    _TMP37 = cos(_a0436);
    _wnd0432 = _wnd0432 + 7.99999982E-02*_TMP37;
    _x0438 = 2.00000000E+00*_wc0430*-9.00000000E+00;
    if (_x0438 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0440 = _x0438*_pi;
        _TMP39 = sin(_a0440);
        _TMP38 = _TMP39/(_x0438*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0430*_wnd0432*_TMP38;
    _uv0442 = _uv1 - vec2( 8.50000000E+00, 0.00000000E+00);
    _c0444 = _uv0442/_IN1._texture_size1.xy;
    _TMP441 = texture2D(_decal, _c0444);
    _chroma = _chroma + _TMP441.yz*_lp;
    _wc0446 = _Flumlp/_IN1._video_size1.x;
    _a0450 = 2.00000000E+00*_pi*1.42857149E-01;
    _TMP36 = cos(_a0450);
    _wnd0448 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0452 = 4.00000000E+00*_pi*1.42857149E-01;
    _TMP37 = cos(_a0452);
    _wnd0448 = _wnd0448 + 7.99999982E-02*_TMP37;
    _x0454 = 2.00000000E+00*_wc0446*-1.00000000E+01;
    if (_x0454 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0456 = _x0454*_pi;
        _TMP39 = sin(_a0456);
        _TMP38 = _TMP39/(_x0454*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0446*_wnd0448*_TMP38;
    _uv0458 = _uv1 - vec2( 9.50000000E+00, 0.00000000E+00);
    _c0460 = _uv0458/_IN1._texture_size1.xy;
    _TMP457 = texture2D(_decal, _c0460);
    _chroma = _chroma + _TMP457.yz*_lp;
    _wc0462 = _Flumlp/_IN1._video_size1.x;
    _a0466 = 2.00000000E+00*_pi*1.07142858E-01;
    _TMP36 = cos(_a0466);
    _wnd0464 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0468 = 4.00000000E+00*_pi*1.07142858E-01;
    _TMP37 = cos(_a0468);
    _wnd0464 = _wnd0464 + 7.99999982E-02*_TMP37;
    _x0470 = 2.00000000E+00*_wc0462*-1.10000000E+01;
    if (_x0470 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0472 = _x0470*_pi;
        _TMP39 = sin(_a0472);
        _TMP38 = _TMP39/(_x0470*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0462*_wnd0464*_TMP38;
    _uv0474 = _uv1 - vec2( 1.05000000E+01, 0.00000000E+00);
    _c0476 = _uv0474/_IN1._texture_size1.xy;
    _TMP473 = texture2D(_decal, _c0476);
    _chroma = _chroma + _TMP473.yz*_lp;
    _wc0478 = _Flumlp/_IN1._video_size1.x;
    _a0482 = 2.00000000E+00*_pi*7.14285746E-02;
    _TMP36 = cos(_a0482);
    _wnd0480 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0484 = 4.00000000E+00*_pi*7.14285746E-02;
    _TMP37 = cos(_a0484);
    _wnd0480 = _wnd0480 + 7.99999982E-02*_TMP37;
    _x0486 = 2.00000000E+00*_wc0478*-1.20000000E+01;
    if (_x0486 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0488 = _x0486*_pi;
        _TMP39 = sin(_a0488);
        _TMP38 = _TMP39/(_x0486*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0478*_wnd0480*_TMP38;
    _uv0490 = _uv1 - vec2( 1.15000000E+01, 0.00000000E+00);
    _c0492 = _uv0490/_IN1._texture_size1.xy;
    _TMP489 = texture2D(_decal, _c0492);
    _chroma = _chroma + _TMP489.yz*_lp;
    _wc0494 = _Flumlp/_IN1._video_size1.x;
    _a0498 = 2.00000000E+00*_pi*3.57142873E-02;
    _TMP36 = cos(_a0498);
    _wnd0496 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _a0500 = 4.00000000E+00*_pi*3.57142873E-02;
    _TMP37 = cos(_a0500);
    _wnd0496 = _wnd0496 + 7.99999982E-02*_TMP37;
    _x0502 = 2.00000000E+00*_wc0494*-1.30000000E+01;
    if (_x0502 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0504 = _x0502*_pi;
        _TMP39 = sin(_a0504);
        _TMP38 = _TMP39/(_x0502*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0494*_wnd0496*_TMP38;
    _uv0506 = _uv1 - vec2( 1.25000000E+01, 0.00000000E+00);
    _c0508 = _uv0506/_IN1._texture_size1.xy;
    _TMP505 = texture2D(_decal, _c0508);
    _chroma = _chroma + _TMP505.yz*_lp;
    _wc0510 = _Flumlp/_IN1._video_size1.x;
    _TMP36 = cos(0.00000000E+00);
    _wnd0512 = 4.20000017E-01 - 5.00000000E-01*_TMP36;
    _TMP37 = cos(0.00000000E+00);
    _wnd0512 = _wnd0512 + 7.99999982E-02*_TMP37;
    _x0518 = 2.00000000E+00*_wc0510*-1.40000000E+01;
    if (_x0518 == 0.00000000E+00) { // if begin
        _TMP38 = 1.00000000E+00;
    } else {
        _a0520 = _x0518*_pi;
        _TMP39 = sin(_a0520);
        _TMP38 = _TMP39/(_x0518*_pi);
    } // end if
    _lp = 2.00000000E+00*_wc0510*_wnd0512*_TMP38;
    _uv0522 = _uv1 - vec2( 1.35000000E+01, 0.00000000E+00);
    _c0524 = _uv0522/_IN1._texture_size1.xy;
    _TMP521 = texture2D(_decal, _c0524);
    _chroma = _chroma + _TMP521.yz*_lp;
    _a0526 = _tau*_HUE;
    _TMP32 = cos(_a0526);
    _TMP33 = sin(_a0526);
    _TMP34 = sin(_a0526);
    _TMP35 = cos(_a0526);
    _TMP540526[0] = vec2(_TMP32, _TMP33);
    _TMP540526[1] = vec2(-_TMP34, _TMP35);
    _r0536.x = dot(_TMP540526[0], _chroma);
    _r0536.y = dot(_TMP540526[1], _chroma);
    _TMP53 = _r0536*_SATURATION;
    _v0542 = vec3(_BRIGHTNESS*_TMP57.x, _TMP53.x, _TMP53.y);
    _r0542 = _v0542.x*_yiq2rgb[0];
    _r0542 = _r0542 + _v0542.y*_yiq2rgb[1];
    _r0542 = _r0542 + _v0542.z*_yiq2rgb[2];
    _ret_0 = vec4(_r0542.x, _r0542.y, _r0542.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
