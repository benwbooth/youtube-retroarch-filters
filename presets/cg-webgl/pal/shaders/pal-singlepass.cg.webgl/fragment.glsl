// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/pal/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: pal/shaders/pal-singlepass.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic FIR_GAIN
//semantic FIR_INVGAIN
//semantic PHASE_NOISE
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic FIR1
//semantic FIR2
//semantic FIR3
//semantic FIR4
//semantic FIR5
//semantic FIR6
//semantic FIR7
//semantic FIR8
//semantic FIR9
//semantic FIR10
//semantic FIR11
//semantic FIR12
//semantic FIR13
//semantic FIR14
//semantic FIR15
//semantic FIR16
//semantic FIR17
//semantic FIR18
//semantic FIR19
//semantic FIR20
//semantic counts_per_scanline_reciprocal
//semantic invx
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  : _IN1._frame_count1 : 1 : 1
//var float IN.frame_direction :  :  : 1 : 0
//var float FIR_GAIN :  : _FIR_GAIN : -1 : 1
//var float FIR_INVGAIN :  : _FIR_INVGAIN : -1 : 1
//var float PHASE_NOISE :  : _PHASE_NOISE : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float FIR1 :  : _FIR1 : -1 : 1
//var float FIR2 :  : _FIR2 : -1 : 1
//var float FIR3 :  : _FIR3 : -1 : 1
//var float FIR4 :  : _FIR4 : -1 : 1
//var float FIR5 :  : _FIR5 : -1 : 1
//var float FIR6 :  : _FIR6 : -1 : 1
//var float FIR7 :  : _FIR7 : -1 : 1
//var float FIR8 :  : _FIR8 : -1 : 1
//var float FIR9 :  : _FIR9 : -1 : 1
//var float FIR10 :  : _FIR10 : -1 : 1
//var float FIR11 :  : _FIR11 : -1 : 1
//var float FIR12 :  : _FIR12 : -1 : 1
//var float FIR13 :  : _FIR13 : -1 : 1
//var float FIR14 :  : _FIR14 : -1 : 1
//var float FIR15 :  : _FIR15 : -1 : 1
//var float FIR16 :  : _FIR16 : -1 : 1
//var float FIR17 :  : _FIR17 : -1 : 1
//var float FIR18 :  : _FIR18 : -1 : 1
//var float FIR19 :  : _FIR19 : -1 : 1
//var float FIR20 :  : _FIR20 : -1 : 1
//var float counts_per_scanline_reciprocal :  : _counts_per_scanline_reciprocal : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1
//default FIR1 = -0.008030271
//default FIR2 = 0.003107906
//default FIR3 = 0.01684135
//default FIR4 = 0.03254516
//default FIR5 = 0.04936014
//default FIR6 = 0.06625672
//default FIR7 = 0.08212015
//default FIR8 = 0.09584843
//default FIR9 = 0.106453
//default FIR10 = 0.1131514
//default FIR11 = 0.1154418
//default FIR12 = 0.1131514
//default FIR13 = 0.106453
//default FIR14 = 0.09584843
//default FIR15 = 0.08212015
//default FIR16 = 0.06625672
//default FIR17 = 0.04936014
//default FIR18 = 0.03254516
//default FIR19 = 0.01684135
//default FIR20 = 0.003107906
//default counts_per_scanline_reciprocal = 0.003524209

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count1;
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
    vec4 _Color;
};

vec4 _ret_0;
float _TMP11;
vec4 _TMP10;
float _TMP12;
float _TMP13;
vec4 _TMP8;
float _TMP0;
float _TMP7;
float _TMP6;
float _TMP5;
float _TMP4;
uniform input _IN1;
float _width_ratio0048;
float _altv0048;
float _invx0048;
vec2 _filtered0048;
vec2 _uv0048;
float _t0048;
float _wt0048;
float _sinwt0048;
float _coswt0048;
float _luma0048;
vec3 _yuv_result0048;
float _x0050;
float _c0052;
float _a0054;
float _t0060;
float _wt0060;
float _sinwt0060;
float _coswt0060;
vec2 _seed10060;
float _a0064;
vec2 _c0066;
vec3 _r0068;
float _TMP69;
float _x0070;
float _dt0076;
float _sn0076;
float _x0082;
float _TMP85;
float _x0086;
float _a0092;
float _t0094;
float _wt0094;
float _sinwt0094;
float _coswt0094;
vec2 _seed10094;
float _a0098;
vec2 _c0100;
vec3 _r0102;
float _TMP103;
float _x0104;
float _dt0110;
float _sn0110;
float _x0116;
float _TMP119;
float _x0120;
float _a0126;
float _t0128;
float _wt0128;
float _sinwt0128;
float _coswt0128;
vec2 _seed10128;
float _a0132;
vec2 _c0134;
vec3 _r0136;
float _TMP137;
float _x0138;
float _dt0144;
float _sn0144;
float _x0150;
float _TMP153;
float _x0154;
float _a0160;
float _t0162;
float _wt0162;
float _sinwt0162;
float _coswt0162;
vec2 _seed10162;
float _a0166;
vec2 _c0168;
vec3 _r0170;
float _TMP171;
float _x0172;
float _dt0178;
float _sn0178;
float _x0184;
float _TMP187;
float _x0188;
float _a0194;
float _t0196;
float _wt0196;
float _sinwt0196;
float _coswt0196;
vec2 _seed10196;
float _a0200;
vec2 _c0202;
vec3 _r0204;
float _TMP205;
float _x0206;
float _dt0212;
float _sn0212;
float _x0218;
float _TMP221;
float _x0222;
float _a0228;
float _t0230;
float _wt0230;
float _sinwt0230;
float _coswt0230;
vec2 _seed10230;
float _a0234;
vec2 _c0236;
vec3 _r0238;
float _TMP239;
float _x0240;
float _dt0246;
float _sn0246;
float _x0252;
float _TMP255;
float _x0256;
float _a0262;
float _t0264;
float _wt0264;
float _sinwt0264;
float _coswt0264;
vec2 _seed10264;
float _a0268;
vec2 _c0270;
vec3 _r0272;
float _TMP273;
float _x0274;
float _dt0280;
float _sn0280;
float _x0286;
float _TMP289;
float _x0290;
float _a0296;
float _t0298;
float _wt0298;
float _sinwt0298;
float _coswt0298;
vec2 _seed10298;
float _a0302;
vec2 _c0304;
vec3 _r0306;
float _TMP307;
float _x0308;
float _dt0314;
float _sn0314;
float _x0320;
float _TMP323;
float _x0324;
float _a0330;
float _t0332;
float _wt0332;
float _sinwt0332;
float _coswt0332;
vec2 _seed10332;
float _a0336;
vec2 _c0338;
vec3 _r0340;
float _TMP341;
float _x0342;
float _dt0348;
float _sn0348;
float _x0354;
float _TMP357;
float _x0358;
float _a0364;
float _t0366;
float _wt0366;
float _sinwt0366;
float _coswt0366;
vec2 _seed10366;
float _a0370;
vec2 _c0372;
vec3 _r0374;
float _TMP375;
float _x0376;
float _dt0382;
float _sn0382;
float _x0388;
float _TMP391;
float _x0392;
float _a0398;
float _t0400;
float _wt0400;
float _sinwt0400;
float _coswt0400;
vec2 _seed10400;
float _a0404;
vec2 _c0406;
vec3 _r0408;
float _TMP409;
float _x0410;
float _dt0416;
float _sn0416;
float _x0422;
float _TMP425;
float _x0426;
float _a0432;
float _t0434;
float _wt0434;
float _sinwt0434;
float _coswt0434;
vec2 _seed10434;
float _a0438;
vec2 _c0440;
vec3 _r0442;
float _TMP443;
float _x0444;
float _dt0450;
float _sn0450;
float _x0456;
float _TMP459;
float _x0460;
float _a0466;
float _t0468;
float _wt0468;
float _sinwt0468;
float _coswt0468;
vec2 _seed10468;
float _a0472;
vec2 _c0474;
vec3 _r0476;
float _TMP477;
float _x0478;
float _dt0484;
float _sn0484;
float _x0490;
float _TMP493;
float _x0494;
float _a0500;
float _t0502;
float _wt0502;
float _sinwt0502;
float _coswt0502;
vec2 _seed10502;
float _a0506;
vec2 _c0508;
vec3 _r0510;
float _TMP511;
float _x0512;
float _dt0518;
float _sn0518;
float _x0524;
float _TMP527;
float _x0528;
float _a0534;
float _t0536;
float _wt0536;
float _sinwt0536;
float _coswt0536;
vec2 _seed10536;
float _a0540;
vec2 _c0542;
vec3 _r0544;
float _TMP545;
float _x0546;
float _dt0552;
float _sn0552;
float _x0558;
float _TMP561;
float _x0562;
float _a0568;
float _t0570;
float _wt0570;
float _sinwt0570;
float _coswt0570;
vec2 _seed10570;
float _a0574;
vec2 _c0576;
vec3 _r0578;
float _TMP579;
float _x0580;
float _dt0586;
float _sn0586;
float _x0592;
float _TMP595;
float _x0596;
float _a0602;
float _t0604;
float _wt0604;
float _sinwt0604;
float _coswt0604;
vec2 _seed10604;
float _a0608;
vec2 _c0610;
vec3 _r0612;
float _TMP613;
float _x0614;
float _dt0620;
float _sn0620;
float _x0626;
float _TMP629;
float _x0630;
float _a0636;
float _t0638;
float _wt0638;
float _sinwt0638;
float _coswt0638;
vec2 _seed10638;
float _a0642;
vec2 _c0644;
vec3 _r0646;
float _TMP647;
float _x0648;
float _dt0654;
float _sn0654;
float _x0660;
float _TMP663;
float _x0664;
float _a0670;
float _t0672;
float _wt0672;
float _sinwt0672;
float _coswt0672;
vec2 _seed10672;
float _a0676;
vec2 _c0678;
vec3 _r0680;
float _TMP681;
float _x0682;
float _dt0688;
float _sn0688;
float _x0694;
float _TMP697;
float _x0698;
float _a0704;
float _t0706;
float _wt0706;
float _sinwt0706;
float _coswt0706;
vec2 _seed10706;
float _a0710;
vec2 _c0712;
vec3 _r0714;
float _TMP715;
float _x0716;
float _dt0722;
float _sn0722;
float _x0728;
float _TMP731;
float _x0732;
float _a0738;
float _a0742;
vec2 _c0746;
vec3 _r0748;
float _TMP749;
float _x0750;
vec3 _r0756;
uniform float _FIR_GAIN;
uniform float _FIR_INVGAIN;
uniform float _PHASE_NOISE;
uniform sampler2D _decal;
uniform float _FIR1;
uniform float _FIR2;
uniform float _FIR3;
uniform float _FIR4;
uniform float _FIR5;
uniform float _FIR6;
uniform float _FIR7;
uniform float _FIR8;
uniform float _FIR9;
uniform float _FIR10;
uniform float _FIR11;
uniform float _FIR12;
uniform float _FIR13;
uniform float _FIR14;
uniform float _FIR15;
uniform float _FIR16;
uniform float _FIR17;
uniform float _FIR18;
uniform float _FIR19;
uniform float _FIR20;
uniform float _counts_per_scanline_reciprocal;

 // main procedure, the original name was main_fragment
void main()
{


    _width_ratio0048 = _IN1._texture_size1.x*_counts_per_scanline_reciprocal;
    _x0050 = gl_TexCoord[0].y*3.12000000E+02 + 5.00000000E-01;
    _TMP0 = floor(_x0050);
    _a0054 = _TMP0/2.00000000E+00;
    _TMP4 = abs(_a0054);
    _TMP5 = fract(_TMP4);
    _TMP6 = abs(2.00000000E+00);
    _c0052 = _TMP5*_TMP6;
    if (_TMP0 < 0.00000000E+00) { // if begin
        _TMP7 = -_c0052;
    } else {
        _TMP7 = _c0052;
    } // end if
    _altv0048 = _TMP7*3.14159274E+00;
    _invx0048 = 2.50000000E-01*_counts_per_scanline_reciprocal;
    _t0060 = (gl_TexCoord[0].x + -9.00000000E+00*_invx0048)*_IN1._texture_size1.x;
    _wt0060 = (_t0060*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0060 = sin(_wt0060);
    _a0064 = _wt0060 + _altv0048;
    _coswt0060 = cos(_a0064);
    _c0066 = vec2(-9.00000000E+00*_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0066);
    _r0068 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0068 = _r0068 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0068 = _r0068 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0070 = _r0068.x + _r0068.y*_sinwt0060 + _r0068.z*_coswt0060;
    _TMP11 = min(1.00000000E+00, _x0070);
    _TMP69 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10060 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0076 = dot(_seed10060.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0082 = _dt0076/3.14000010E+00;
        _TMP13 = floor(_x0082);
        _sn0076 = _dt0076 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0076);
        _x0086 = _TMP12*4.37585469E+04;
        _TMP85 = fract(_x0086);
        _wt0060 = _wt0060 + _PHASE_NOISE*(_TMP85 - 5.00000000E-01);
        _sinwt0060 = sin(_wt0060);
        _a0092 = _wt0060 + _altv0048;
        _coswt0060 = cos(_a0092);
    } // end if
    _uv0048 = vec2(_TMP69*_sinwt0060, _TMP69*_coswt0060);
    _filtered0048 = (_FIR_GAIN*_uv0048)*_FIR1;
    _t0094 = (gl_TexCoord[0].x + -8.00000000E+00*_invx0048)*_IN1._texture_size1.x;
    _wt0094 = (_t0094*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0094 = sin(_wt0094);
    _a0098 = _wt0094 + _altv0048;
    _coswt0094 = cos(_a0098);
    _c0100 = vec2(-8.00000000E+00*_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0100);
    _r0102 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0102 = _r0102 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0102 = _r0102 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0104 = _r0102.x + _r0102.y*_sinwt0094 + _r0102.z*_coswt0094;
    _TMP11 = min(1.00000000E+00, _x0104);
    _TMP103 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10094 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0110 = dot(_seed10094.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0116 = _dt0110/3.14000010E+00;
        _TMP13 = floor(_x0116);
        _sn0110 = _dt0110 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0110);
        _x0120 = _TMP12*4.37585469E+04;
        _TMP119 = fract(_x0120);
        _wt0094 = _wt0094 + _PHASE_NOISE*(_TMP119 - 5.00000000E-01);
        _sinwt0094 = sin(_wt0094);
        _a0126 = _wt0094 + _altv0048;
        _coswt0094 = cos(_a0126);
    } // end if
    _uv0048 = vec2(_TMP103*_sinwt0094, _TMP103*_coswt0094);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR2;
    _t0128 = (gl_TexCoord[0].x + -7.00000000E+00*_invx0048)*_IN1._texture_size1.x;
    _wt0128 = (_t0128*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0128 = sin(_wt0128);
    _a0132 = _wt0128 + _altv0048;
    _coswt0128 = cos(_a0132);
    _c0134 = vec2(-7.00000000E+00*_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0134);
    _r0136 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0136 = _r0136 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0136 = _r0136 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0138 = _r0136.x + _r0136.y*_sinwt0128 + _r0136.z*_coswt0128;
    _TMP11 = min(1.00000000E+00, _x0138);
    _TMP137 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10128 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0144 = dot(_seed10128.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0150 = _dt0144/3.14000010E+00;
        _TMP13 = floor(_x0150);
        _sn0144 = _dt0144 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0144);
        _x0154 = _TMP12*4.37585469E+04;
        _TMP153 = fract(_x0154);
        _wt0128 = _wt0128 + _PHASE_NOISE*(_TMP153 - 5.00000000E-01);
        _sinwt0128 = sin(_wt0128);
        _a0160 = _wt0128 + _altv0048;
        _coswt0128 = cos(_a0160);
    } // end if
    _uv0048 = vec2(_TMP137*_sinwt0128, _TMP137*_coswt0128);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR3;
    _t0162 = (gl_TexCoord[0].x + -6.00000000E+00*_invx0048)*_IN1._texture_size1.x;
    _wt0162 = (_t0162*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0162 = sin(_wt0162);
    _a0166 = _wt0162 + _altv0048;
    _coswt0162 = cos(_a0166);
    _c0168 = vec2(-6.00000000E+00*_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0168);
    _r0170 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0170 = _r0170 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0170 = _r0170 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0172 = _r0170.x + _r0170.y*_sinwt0162 + _r0170.z*_coswt0162;
    _TMP11 = min(1.00000000E+00, _x0172);
    _TMP171 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10162 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0178 = dot(_seed10162.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0184 = _dt0178/3.14000010E+00;
        _TMP13 = floor(_x0184);
        _sn0178 = _dt0178 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0178);
        _x0188 = _TMP12*4.37585469E+04;
        _TMP187 = fract(_x0188);
        _wt0162 = _wt0162 + _PHASE_NOISE*(_TMP187 - 5.00000000E-01);
        _sinwt0162 = sin(_wt0162);
        _a0194 = _wt0162 + _altv0048;
        _coswt0162 = cos(_a0194);
    } // end if
    _uv0048 = vec2(_TMP171*_sinwt0162, _TMP171*_coswt0162);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR4;
    _t0196 = (gl_TexCoord[0].x + -5.00000000E+00*_invx0048)*_IN1._texture_size1.x;
    _wt0196 = (_t0196*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0196 = sin(_wt0196);
    _a0200 = _wt0196 + _altv0048;
    _coswt0196 = cos(_a0200);
    _c0202 = vec2(-5.00000000E+00*_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0202);
    _r0204 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0204 = _r0204 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0204 = _r0204 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0206 = _r0204.x + _r0204.y*_sinwt0196 + _r0204.z*_coswt0196;
    _TMP11 = min(1.00000000E+00, _x0206);
    _TMP205 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10196 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0212 = dot(_seed10196.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0218 = _dt0212/3.14000010E+00;
        _TMP13 = floor(_x0218);
        _sn0212 = _dt0212 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0212);
        _x0222 = _TMP12*4.37585469E+04;
        _TMP221 = fract(_x0222);
        _wt0196 = _wt0196 + _PHASE_NOISE*(_TMP221 - 5.00000000E-01);
        _sinwt0196 = sin(_wt0196);
        _a0228 = _wt0196 + _altv0048;
        _coswt0196 = cos(_a0228);
    } // end if
    _uv0048 = vec2(_TMP205*_sinwt0196, _TMP205*_coswt0196);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR5;
    _t0230 = (gl_TexCoord[0].x + -4.00000000E+00*_invx0048)*_IN1._texture_size1.x;
    _wt0230 = (_t0230*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0230 = sin(_wt0230);
    _a0234 = _wt0230 + _altv0048;
    _coswt0230 = cos(_a0234);
    _c0236 = vec2(-4.00000000E+00*_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0236);
    _r0238 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0238 = _r0238 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0238 = _r0238 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0240 = _r0238.x + _r0238.y*_sinwt0230 + _r0238.z*_coswt0230;
    _TMP11 = min(1.00000000E+00, _x0240);
    _TMP239 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10230 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0246 = dot(_seed10230.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0252 = _dt0246/3.14000010E+00;
        _TMP13 = floor(_x0252);
        _sn0246 = _dt0246 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0246);
        _x0256 = _TMP12*4.37585469E+04;
        _TMP255 = fract(_x0256);
        _wt0230 = _wt0230 + _PHASE_NOISE*(_TMP255 - 5.00000000E-01);
        _sinwt0230 = sin(_wt0230);
        _a0262 = _wt0230 + _altv0048;
        _coswt0230 = cos(_a0262);
    } // end if
    _uv0048 = vec2(_TMP239*_sinwt0230, _TMP239*_coswt0230);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR6;
    _t0264 = (gl_TexCoord[0].x + -3.00000000E+00*_invx0048)*_IN1._texture_size1.x;
    _wt0264 = (_t0264*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0264 = sin(_wt0264);
    _a0268 = _wt0264 + _altv0048;
    _coswt0264 = cos(_a0268);
    _c0270 = vec2(-3.00000000E+00*_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0270);
    _r0272 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0272 = _r0272 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0272 = _r0272 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0274 = _r0272.x + _r0272.y*_sinwt0264 + _r0272.z*_coswt0264;
    _TMP11 = min(1.00000000E+00, _x0274);
    _TMP273 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10264 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0280 = dot(_seed10264.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0286 = _dt0280/3.14000010E+00;
        _TMP13 = floor(_x0286);
        _sn0280 = _dt0280 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0280);
        _x0290 = _TMP12*4.37585469E+04;
        _TMP289 = fract(_x0290);
        _wt0264 = _wt0264 + _PHASE_NOISE*(_TMP289 - 5.00000000E-01);
        _sinwt0264 = sin(_wt0264);
        _a0296 = _wt0264 + _altv0048;
        _coswt0264 = cos(_a0296);
    } // end if
    _uv0048 = vec2(_TMP273*_sinwt0264, _TMP273*_coswt0264);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR7;
    _t0298 = (gl_TexCoord[0].x + -2.00000000E+00*_invx0048)*_IN1._texture_size1.x;
    _wt0298 = (_t0298*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0298 = sin(_wt0298);
    _a0302 = _wt0298 + _altv0048;
    _coswt0298 = cos(_a0302);
    _c0304 = vec2(-2.00000000E+00*_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0304);
    _r0306 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0306 = _r0306 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0306 = _r0306 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0308 = _r0306.x + _r0306.y*_sinwt0298 + _r0306.z*_coswt0298;
    _TMP11 = min(1.00000000E+00, _x0308);
    _TMP307 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10298 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0314 = dot(_seed10298.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0320 = _dt0314/3.14000010E+00;
        _TMP13 = floor(_x0320);
        _sn0314 = _dt0314 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0314);
        _x0324 = _TMP12*4.37585469E+04;
        _TMP323 = fract(_x0324);
        _wt0298 = _wt0298 + _PHASE_NOISE*(_TMP323 - 5.00000000E-01);
        _sinwt0298 = sin(_wt0298);
        _a0330 = _wt0298 + _altv0048;
        _coswt0298 = cos(_a0330);
    } // end if
    _uv0048 = vec2(_TMP307*_sinwt0298, _TMP307*_coswt0298);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR8;
    _t0332 = (gl_TexCoord[0].x + -_invx0048)*_IN1._texture_size1.x;
    _wt0332 = (_t0332*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0332 = sin(_wt0332);
    _a0336 = _wt0332 + _altv0048;
    _coswt0332 = cos(_a0336);
    _c0338 = vec2(-_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0338);
    _r0340 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0340 = _r0340 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0340 = _r0340 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0342 = _r0340.x + _r0340.y*_sinwt0332 + _r0340.z*_coswt0332;
    _TMP11 = min(1.00000000E+00, _x0342);
    _TMP341 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10332 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0348 = dot(_seed10332.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0354 = _dt0348/3.14000010E+00;
        _TMP13 = floor(_x0354);
        _sn0348 = _dt0348 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0348);
        _x0358 = _TMP12*4.37585469E+04;
        _TMP357 = fract(_x0358);
        _wt0332 = _wt0332 + _PHASE_NOISE*(_TMP357 - 5.00000000E-01);
        _sinwt0332 = sin(_wt0332);
        _a0364 = _wt0332 + _altv0048;
        _coswt0332 = cos(_a0364);
    } // end if
    _uv0048 = vec2(_TMP341*_sinwt0332, _TMP341*_coswt0332);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR9;
    _t0366 = gl_TexCoord[0].x*_IN1._texture_size1.x;
    _wt0366 = (_t0366*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0366 = sin(_wt0366);
    _a0370 = _wt0366 + _altv0048;
    _coswt0366 = cos(_a0370);
    _c0372 = vec2(gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0372);
    _r0374 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0374 = _r0374 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0374 = _r0374 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0376 = _r0374.x + _r0374.y*_sinwt0366 + _r0374.z*_coswt0366;
    _TMP11 = min(1.00000000E+00, _x0376);
    _TMP375 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10366 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0382 = dot(_seed10366.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0388 = _dt0382/3.14000010E+00;
        _TMP13 = floor(_x0388);
        _sn0382 = _dt0382 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0382);
        _x0392 = _TMP12*4.37585469E+04;
        _TMP391 = fract(_x0392);
        _wt0366 = _wt0366 + _PHASE_NOISE*(_TMP391 - 5.00000000E-01);
        _sinwt0366 = sin(_wt0366);
        _a0398 = _wt0366 + _altv0048;
        _coswt0366 = cos(_a0398);
    } // end if
    _uv0048 = vec2(_TMP375*_sinwt0366, _TMP375*_coswt0366);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR10;
    _t0400 = (gl_TexCoord[0].x + _invx0048)*_IN1._texture_size1.x;
    _wt0400 = (_t0400*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0400 = sin(_wt0400);
    _a0404 = _wt0400 + _altv0048;
    _coswt0400 = cos(_a0404);
    _c0406 = vec2(_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0406);
    _r0408 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0408 = _r0408 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0408 = _r0408 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0410 = _r0408.x + _r0408.y*_sinwt0400 + _r0408.z*_coswt0400;
    _TMP11 = min(1.00000000E+00, _x0410);
    _TMP409 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10400 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0416 = dot(_seed10400.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0422 = _dt0416/3.14000010E+00;
        _TMP13 = floor(_x0422);
        _sn0416 = _dt0416 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0416);
        _x0426 = _TMP12*4.37585469E+04;
        _TMP425 = fract(_x0426);
        _wt0400 = _wt0400 + _PHASE_NOISE*(_TMP425 - 5.00000000E-01);
        _sinwt0400 = sin(_wt0400);
        _a0432 = _wt0400 + _altv0048;
        _coswt0400 = cos(_a0432);
    } // end if
    _uv0048 = vec2(_TMP409*_sinwt0400, _TMP409*_coswt0400);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR11;
    _t0434 = (gl_TexCoord[0].x + 2.00000000E+00*_invx0048)*_IN1._texture_size1.x;
    _wt0434 = (_t0434*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0434 = sin(_wt0434);
    _a0438 = _wt0434 + _altv0048;
    _coswt0434 = cos(_a0438);
    _c0440 = vec2(2.00000000E+00*_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0440);
    _r0442 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0442 = _r0442 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0442 = _r0442 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0444 = _r0442.x + _r0442.y*_sinwt0434 + _r0442.z*_coswt0434;
    _TMP11 = min(1.00000000E+00, _x0444);
    _TMP443 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10434 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0450 = dot(_seed10434.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0456 = _dt0450/3.14000010E+00;
        _TMP13 = floor(_x0456);
        _sn0450 = _dt0450 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0450);
        _x0460 = _TMP12*4.37585469E+04;
        _TMP459 = fract(_x0460);
        _wt0434 = _wt0434 + _PHASE_NOISE*(_TMP459 - 5.00000000E-01);
        _sinwt0434 = sin(_wt0434);
        _a0466 = _wt0434 + _altv0048;
        _coswt0434 = cos(_a0466);
    } // end if
    _uv0048 = vec2(_TMP443*_sinwt0434, _TMP443*_coswt0434);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR12;
    _t0468 = (gl_TexCoord[0].x + 3.00000000E+00*_invx0048)*_IN1._texture_size1.x;
    _wt0468 = (_t0468*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0468 = sin(_wt0468);
    _a0472 = _wt0468 + _altv0048;
    _coswt0468 = cos(_a0472);
    _c0474 = vec2(3.00000000E+00*_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0474);
    _r0476 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0476 = _r0476 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0476 = _r0476 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0478 = _r0476.x + _r0476.y*_sinwt0468 + _r0476.z*_coswt0468;
    _TMP11 = min(1.00000000E+00, _x0478);
    _TMP477 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10468 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0484 = dot(_seed10468.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0490 = _dt0484/3.14000010E+00;
        _TMP13 = floor(_x0490);
        _sn0484 = _dt0484 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0484);
        _x0494 = _TMP12*4.37585469E+04;
        _TMP493 = fract(_x0494);
        _wt0468 = _wt0468 + _PHASE_NOISE*(_TMP493 - 5.00000000E-01);
        _sinwt0468 = sin(_wt0468);
        _a0500 = _wt0468 + _altv0048;
        _coswt0468 = cos(_a0500);
    } // end if
    _uv0048 = vec2(_TMP477*_sinwt0468, _TMP477*_coswt0468);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR13;
    _t0502 = (gl_TexCoord[0].x + 4.00000000E+00*_invx0048)*_IN1._texture_size1.x;
    _wt0502 = (_t0502*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0502 = sin(_wt0502);
    _a0506 = _wt0502 + _altv0048;
    _coswt0502 = cos(_a0506);
    _c0508 = vec2(4.00000000E+00*_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0508);
    _r0510 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0510 = _r0510 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0510 = _r0510 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0512 = _r0510.x + _r0510.y*_sinwt0502 + _r0510.z*_coswt0502;
    _TMP11 = min(1.00000000E+00, _x0512);
    _TMP511 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10502 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0518 = dot(_seed10502.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0524 = _dt0518/3.14000010E+00;
        _TMP13 = floor(_x0524);
        _sn0518 = _dt0518 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0518);
        _x0528 = _TMP12*4.37585469E+04;
        _TMP527 = fract(_x0528);
        _wt0502 = _wt0502 + _PHASE_NOISE*(_TMP527 - 5.00000000E-01);
        _sinwt0502 = sin(_wt0502);
        _a0534 = _wt0502 + _altv0048;
        _coswt0502 = cos(_a0534);
    } // end if
    _uv0048 = vec2(_TMP511*_sinwt0502, _TMP511*_coswt0502);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR14;
    _t0536 = (gl_TexCoord[0].x + 5.00000000E+00*_invx0048)*_IN1._texture_size1.x;
    _wt0536 = (_t0536*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0536 = sin(_wt0536);
    _a0540 = _wt0536 + _altv0048;
    _coswt0536 = cos(_a0540);
    _c0542 = vec2(5.00000000E+00*_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0542);
    _r0544 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0544 = _r0544 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0544 = _r0544 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0546 = _r0544.x + _r0544.y*_sinwt0536 + _r0544.z*_coswt0536;
    _TMP11 = min(1.00000000E+00, _x0546);
    _TMP545 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10536 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0552 = dot(_seed10536.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0558 = _dt0552/3.14000010E+00;
        _TMP13 = floor(_x0558);
        _sn0552 = _dt0552 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0552);
        _x0562 = _TMP12*4.37585469E+04;
        _TMP561 = fract(_x0562);
        _wt0536 = _wt0536 + _PHASE_NOISE*(_TMP561 - 5.00000000E-01);
        _sinwt0536 = sin(_wt0536);
        _a0568 = _wt0536 + _altv0048;
        _coswt0536 = cos(_a0568);
    } // end if
    _uv0048 = vec2(_TMP545*_sinwt0536, _TMP545*_coswt0536);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR15;
    _t0570 = (gl_TexCoord[0].x + 6.00000000E+00*_invx0048)*_IN1._texture_size1.x;
    _wt0570 = (_t0570*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0570 = sin(_wt0570);
    _a0574 = _wt0570 + _altv0048;
    _coswt0570 = cos(_a0574);
    _c0576 = vec2(6.00000000E+00*_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0576);
    _r0578 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0578 = _r0578 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0578 = _r0578 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0580 = _r0578.x + _r0578.y*_sinwt0570 + _r0578.z*_coswt0570;
    _TMP11 = min(1.00000000E+00, _x0580);
    _TMP579 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10570 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0586 = dot(_seed10570.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0592 = _dt0586/3.14000010E+00;
        _TMP13 = floor(_x0592);
        _sn0586 = _dt0586 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0586);
        _x0596 = _TMP12*4.37585469E+04;
        _TMP595 = fract(_x0596);
        _wt0570 = _wt0570 + _PHASE_NOISE*(_TMP595 - 5.00000000E-01);
        _sinwt0570 = sin(_wt0570);
        _a0602 = _wt0570 + _altv0048;
        _coswt0570 = cos(_a0602);
    } // end if
    _uv0048 = vec2(_TMP579*_sinwt0570, _TMP579*_coswt0570);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR16;
    _t0604 = (gl_TexCoord[0].x + 7.00000000E+00*_invx0048)*_IN1._texture_size1.x;
    _wt0604 = (_t0604*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0604 = sin(_wt0604);
    _a0608 = _wt0604 + _altv0048;
    _coswt0604 = cos(_a0608);
    _c0610 = vec2(7.00000000E+00*_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0610);
    _r0612 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0612 = _r0612 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0612 = _r0612 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0614 = _r0612.x + _r0612.y*_sinwt0604 + _r0612.z*_coswt0604;
    _TMP11 = min(1.00000000E+00, _x0614);
    _TMP613 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10604 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0620 = dot(_seed10604.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0626 = _dt0620/3.14000010E+00;
        _TMP13 = floor(_x0626);
        _sn0620 = _dt0620 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0620);
        _x0630 = _TMP12*4.37585469E+04;
        _TMP629 = fract(_x0630);
        _wt0604 = _wt0604 + _PHASE_NOISE*(_TMP629 - 5.00000000E-01);
        _sinwt0604 = sin(_wt0604);
        _a0636 = _wt0604 + _altv0048;
        _coswt0604 = cos(_a0636);
    } // end if
    _uv0048 = vec2(_TMP613*_sinwt0604, _TMP613*_coswt0604);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR17;
    _t0638 = (gl_TexCoord[0].x + 8.00000000E+00*_invx0048)*_IN1._texture_size1.x;
    _wt0638 = (_t0638*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0638 = sin(_wt0638);
    _a0642 = _wt0638 + _altv0048;
    _coswt0638 = cos(_a0642);
    _c0644 = vec2(8.00000000E+00*_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0644);
    _r0646 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0646 = _r0646 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0646 = _r0646 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0648 = _r0646.x + _r0646.y*_sinwt0638 + _r0646.z*_coswt0638;
    _TMP11 = min(1.00000000E+00, _x0648);
    _TMP647 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10638 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0654 = dot(_seed10638.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0660 = _dt0654/3.14000010E+00;
        _TMP13 = floor(_x0660);
        _sn0654 = _dt0654 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0654);
        _x0664 = _TMP12*4.37585469E+04;
        _TMP663 = fract(_x0664);
        _wt0638 = _wt0638 + _PHASE_NOISE*(_TMP663 - 5.00000000E-01);
        _sinwt0638 = sin(_wt0638);
        _a0670 = _wt0638 + _altv0048;
        _coswt0638 = cos(_a0670);
    } // end if
    _uv0048 = vec2(_TMP647*_sinwt0638, _TMP647*_coswt0638);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR18;
    _t0672 = (gl_TexCoord[0].x + 9.00000000E+00*_invx0048)*_IN1._texture_size1.x;
    _wt0672 = (_t0672*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0672 = sin(_wt0672);
    _a0676 = _wt0672 + _altv0048;
    _coswt0672 = cos(_a0676);
    _c0678 = vec2(9.00000000E+00*_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0678);
    _r0680 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0680 = _r0680 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0680 = _r0680 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0682 = _r0680.x + _r0680.y*_sinwt0672 + _r0680.z*_coswt0672;
    _TMP11 = min(1.00000000E+00, _x0682);
    _TMP681 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10672 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0688 = dot(_seed10672.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0694 = _dt0688/3.14000010E+00;
        _TMP13 = floor(_x0694);
        _sn0688 = _dt0688 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0688);
        _x0698 = _TMP12*4.37585469E+04;
        _TMP697 = fract(_x0698);
        _wt0672 = _wt0672 + _PHASE_NOISE*(_TMP697 - 5.00000000E-01);
        _sinwt0672 = sin(_wt0672);
        _a0704 = _wt0672 + _altv0048;
        _coswt0672 = cos(_a0704);
    } // end if
    _uv0048 = vec2(_TMP681*_sinwt0672, _TMP681*_coswt0672);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR19;
    _t0706 = (gl_TexCoord[0].x + 1.00000000E+01*_invx0048)*_IN1._texture_size1.x;
    _wt0706 = (_t0706*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0706 = sin(_wt0706);
    _a0710 = _wt0706 + _altv0048;
    _coswt0706 = cos(_a0710);
    _c0712 = vec2(1.00000000E+01*_invx0048 + gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP8 = texture2D(_decal, _c0712);
    _r0714 = _TMP8.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0714 = _r0714 + _TMP8.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0714 = _r0714 + _TMP8.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0716 = _r0714.x + _r0714.y*_sinwt0706 + _r0714.z*_coswt0706;
    _TMP11 = min(1.00000000E+00, _x0716);
    _TMP715 = max(0.00000000E+00, _TMP11);
    if (_PHASE_NOISE != 0.00000000E+00) { // if begin
        _seed10706 = gl_TexCoord[0].yy*_IN1._frame_count1;
        _dt0722 = dot(_seed10706.xy, vec2( 1.29898005E+01, 7.82330017E+01));
        _x0728 = _dt0722/3.14000010E+00;
        _TMP13 = floor(_x0728);
        _sn0722 = _dt0722 - 3.14000010E+00*_TMP13;
        _TMP12 = sin(_sn0722);
        _x0732 = _TMP12*4.37585469E+04;
        _TMP731 = fract(_x0732);
        _wt0706 = _wt0706 + _PHASE_NOISE*(_TMP731 - 5.00000000E-01);
        _sinwt0706 = sin(_wt0706);
        _a0738 = _wt0706 + _altv0048;
        _coswt0706 = cos(_a0738);
    } // end if
    _uv0048 = vec2(_TMP715*_sinwt0706, _TMP715*_coswt0706);
    _filtered0048 = _filtered0048 + (_FIR_GAIN*_uv0048)*_FIR20;
    _t0048 = gl_TexCoord[0].x*_IN1._texture_size1.x;
    _wt0048 = (_t0048*2.00000000E+00*3.14159274E+00)/_width_ratio0048;
    _sinwt0048 = sin(_wt0048);
    _a0742 = _wt0048 + _altv0048;
    _coswt0048 = cos(_a0742);
    _c0746 = vec2(gl_TexCoord[0].x, gl_TexCoord[0].y);
    _TMP10 = texture2D(_decal, _c0746);
    _r0748 = _TMP10.x*vec3( 2.98999995E-01, -1.47129998E-01, 6.15000010E-01);
    _r0748 = _r0748 + _TMP10.y*vec3( 5.87000012E-01, -2.88859993E-01, -5.14990985E-01);
    _r0748 = _r0748 + _TMP10.z*vec3( 1.14000000E-01, 4.35999990E-01, -1.00010000E-01);
    _x0750 = _r0748.x + _r0748.y*_sinwt0048 + _r0748.z*_coswt0048;
    _TMP11 = min(1.00000000E+00, _x0750);
    _TMP749 = max(0.00000000E+00, _TMP11);
    _luma0048 = _TMP749 - _FIR_INVGAIN*(_filtered0048.x*_sinwt0048 + _filtered0048.y*_coswt0048);
    _yuv_result0048 = vec3(_luma0048, _filtered0048.x, _filtered0048.y);
    _r0756 = _yuv_result0048.xxx + _yuv_result0048.y*vec3( 0.00000000E+00, -3.94650012E-01, 2.03210998E+00);
    _r0756 = _r0756 + _yuv_result0048.z*vec3( 1.13982999E+00, -5.80600023E-01, 0.00000000E+00);
    _ret_0 = vec4(_r0756.x, _r0756.y, _r0756.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
