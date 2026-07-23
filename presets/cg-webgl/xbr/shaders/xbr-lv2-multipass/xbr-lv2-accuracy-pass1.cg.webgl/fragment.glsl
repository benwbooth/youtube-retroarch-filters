// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/xbr-lv2-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-lv2-multipass/xbr-lv2-accuracy-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.PASSPREV2
//semantic main_fragment.IN
//semantic XBR_SCALE
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 PASSPREV2.video_size :  :  : 2 : 0
//var float2 PASSPREV2.texture_size :  :  : 2 : 0
//var sampler2D PASSPREV2.texture :  : _PASSPREV2 : 2 : 1
//var float2 IN.video_size :  :  : 3 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 3 : 1
//var float2 IN.output_size :  :  : 3 : 0
//var float IN.frame_count :  :  : 3 : 0
//var float IN.frame_direction :  :  : 3 : 0
//var float IN.frame_rotation :  :  : 3 : 0
//var float XBR_SCALE :  : _XBR_SCALE : -1 : 1
//var float4 co.color : $vin.COLOR :  : 0 : 0
//var float2 co.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 co.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 co.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 co.t3 : $vin.TEXCOORD3 :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct prev {
    vec2 _video_size;
    vec2 _texture_size;
    sampler2D _texture;
};

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec4 _color;
    vec2 _texCoord;
    vec4 _t1;
    vec4 _t2;
    vec4 _t3;
};

vec4 _ret_0;
float _TMP15;
float _TMP24;
float _TMP26;
vec3 _TMP12;
vec3 _TMP11;
vec3 _TMP10;
vec3 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
float _TMP19;
float _TMP27;
float _TMP28;
float _TMP18;
float _TMP17;
vec4 _TMP16;
vec4 _TMP25;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform sampler2D _decal1;
uniform prev _PASSPREV21;
uniform input _IN1;
vec2 _x0041;
vec4 _x0053;
vec4 _TMP54;
vec4 _x0061;
vec4 _TMP62;
vec4 _x0069;
vec4 _TMP70;
vec4 _x0077;
vec4 _TMP78;
vec4 _TMP86;
vec4 _x0091;
vec4 _info0093;
float _x0095;
float _x0099;
float _x0103;
float _x0105;
float _x0109;
float _x0113;
float _x0115;
float _x0119;
float _x0123;
vec4 _info0125;
float _x0127;
float _x0131;
float _x0135;
float _x0137;
float _x0141;
float _x0145;
float _x0147;
float _x0151;
float _x0155;
vec4 _info0157;
float _x0159;
float _x0163;
float _x0167;
float _x0169;
float _x0173;
float _x0177;
float _x0179;
float _x0183;
float _x0187;
vec4 _info0189;
float _x0191;
float _x0195;
float _x0199;
float _x0201;
float _x0205;
float _x0209;
float _x0211;
float _x0215;
float _x0219;
float _TMP222;
float _rmean0223;
vec3 _diff0223;
vec3 _K0223;
vec3 _a0225;
float _TMP230;
float _rmean0231;
vec3 _diff0231;
vec3 _K0231;
vec3 _a0233;
float _TMP238;
float _rmean0239;
vec3 _diff0239;
vec3 _K0239;
vec3 _a0241;
float _TMP246;
float _rmean0247;
vec3 _diff0247;
vec3 _K0247;
vec3 _a0249;
float _TMP256;
float _rmean0257;
vec3 _diff0257;
vec3 _K0257;
vec3 _a0259;
float _TMP264;
float _rmean0265;
vec3 _diff0265;
vec3 _K0265;
vec3 _a0267;
float _TMP272;
float _rmean0273;
vec3 _diff0273;
vec3 _K0273;
vec3 _a0275;
float _TMP280;
float _rmean0281;
vec3 _diff0281;
vec3 _K0281;
vec3 _a0283;
float _t0295;
float _t0299;
float _t0303;
float _t0307;
float _TMP310;
float _rmean0311;
vec3 _diff0311;
vec3 _K0311;
vec3 _a0313;
float _TMP318;
float _rmean0319;
vec3 _diff0319;
vec3 _K0319;
vec3 _a0321;
uniform float _XBR_SCALE;
uniform sampler2D _PASSPREV2;

 // main procedure, the original name was main_fragment
void main()
{

    bvec4 _px;
    vec4 _fx;
    vec4 _fx_left;
    vec4 _fx_up;
    vec3 _res1;
    vec3 _res2;
    vec4 _delta;
    vec4 _deltaL;
    vec2 _fp;
    vec4 _fx45i;
    vec4 _fx45;
    vec4 _fx30;
    vec4 _fx60;
    vec4 _info1;
    vec4 _maximos;
    vec3 _res;

    _delta = vec4(1.00000000E+00/_XBR_SCALE, 1.00000000E+00/_XBR_SCALE, 1.00000000E+00/_XBR_SCALE, 1.00000000E+00/_XBR_SCALE);
    _deltaL = vec4(5.00000000E-01/_XBR_SCALE, 1.00000000E+00/_XBR_SCALE, 5.00000000E-01/_XBR_SCALE, 1.00000000E+00/_XBR_SCALE);
    _x0041 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _fp = fract(_x0041);
    _TMP0 = texture2D(_PASSPREV2, gl_TexCoord[1].xy);
    _TMP1 = texture2D(_PASSPREV2, gl_TexCoord[2].xw);
    _TMP2 = texture2D(_PASSPREV2, gl_TexCoord[2].yw);
    _TMP3 = texture2D(_PASSPREV2, gl_TexCoord[2].zw);
    _TMP4 = texture2D(_PASSPREV2, gl_TexCoord[1].xw);
    _fx = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp.x;
    _fx_left = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp.x;
    _fx_up = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp.x;
    _x0053 = (((_fx + _delta) - vec4( 1.50000000E+00, 5.00000000E-01, -5.00000000E-01, 5.00000000E-01)) - vec4( 2.50000000E-01, 2.50000000E-01, 2.50000000E-01, 2.50000000E-01))/(2.00000000E+00*_delta);
    _TMP25 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0053);
    _TMP54 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP25);
    _x0061 = ((_fx + _delta) - vec4( 1.50000000E+00, 5.00000000E-01, -5.00000000E-01, 5.00000000E-01))/(2.00000000E+00*_delta);
    _TMP25 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0061);
    _TMP62 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP25);
    _x0069 = ((_fx_left + _deltaL) - vec4( 1.00000000E+00, 1.00000000E+00, -5.00000000E-01, 0.00000000E+00))/(2.00000000E+00*_deltaL);
    _TMP25 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0069);
    _TMP70 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP25);
    _x0077 = ((_fx_up + _deltaL.yxwz) - vec4( 2.00000000E+00, 0.00000000E+00, -1.00000000E+00, 5.00000000E-01))/(2.00000000E+00*_deltaL.yxwz);
    _TMP25 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0077);
    _TMP78 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP25);
    _info1 = texture2D(_decal1, gl_TexCoord[0].xy);
    _TMP16 = _info1*vec4( 2.55000000E+02, 2.55000000E+02, 2.55000000E+02, 2.55000000E+02);
    _x0091 = _TMP16 + 5.00000000E-01;
    _TMP86 = floor(_x0091);
    _x0095 = _TMP86.x/2.00000000E+00;
    if (_x0095 < 0.00000000E+00) { // if begin
        _x0099 = -_x0095;
        _TMP28 = floor(_x0099);
        _TMP27 = -_TMP28;
    } else {
        _TMP27 = floor(_x0095);
    } // end if
    _TMP17 = _x0095 - _TMP27;
    _x0103 = _TMP17 + 5.00000000E-01;
    _info0093.w = floor(_x0103);
    _x0105 = _TMP27/2.00000000E+00;
    if (_x0105 < 0.00000000E+00) { // if begin
        _x0109 = -_x0105;
        _TMP28 = floor(_x0109);
        _TMP27 = -_TMP28;
    } else {
        _TMP27 = floor(_x0105);
    } // end if
    _TMP18 = _x0105 - _TMP27;
    _x0113 = _TMP18 + 5.00000000E-01;
    _info0093.z = floor(_x0113);
    _x0115 = _TMP27/2.00000000E+00;
    if (_x0115 < 0.00000000E+00) { // if begin
        _x0119 = -_x0115;
        _TMP28 = floor(_x0119);
        _TMP27 = -_TMP28;
    } else {
        _TMP27 = floor(_x0115);
    } // end if
    _TMP19 = _x0115 - _TMP27;
    _x0123 = _TMP19 + 5.00000000E-01;
    _info0093.y = floor(_x0123);
    _info0093.x = _TMP27;
    _x0127 = _TMP86.y/2.00000000E+00;
    if (_x0127 < 0.00000000E+00) { // if begin
        _x0131 = -_x0127;
        _TMP28 = floor(_x0131);
        _TMP27 = -_TMP28;
    } else {
        _TMP27 = floor(_x0127);
    } // end if
    _TMP17 = _x0127 - _TMP27;
    _x0135 = _TMP17 + 5.00000000E-01;
    _info0125.w = floor(_x0135);
    _x0137 = _TMP27/2.00000000E+00;
    if (_x0137 < 0.00000000E+00) { // if begin
        _x0141 = -_x0137;
        _TMP28 = floor(_x0141);
        _TMP27 = -_TMP28;
    } else {
        _TMP27 = floor(_x0137);
    } // end if
    _TMP18 = _x0137 - _TMP27;
    _x0145 = _TMP18 + 5.00000000E-01;
    _info0125.z = floor(_x0145);
    _x0147 = _TMP27/2.00000000E+00;
    if (_x0147 < 0.00000000E+00) { // if begin
        _x0151 = -_x0147;
        _TMP28 = floor(_x0151);
        _TMP27 = -_TMP28;
    } else {
        _TMP27 = floor(_x0147);
    } // end if
    _TMP19 = _x0147 - _TMP27;
    _x0155 = _TMP19 + 5.00000000E-01;
    _info0125.y = floor(_x0155);
    _info0125.x = _TMP27;
    _x0159 = _TMP86.z/2.00000000E+00;
    if (_x0159 < 0.00000000E+00) { // if begin
        _x0163 = -_x0159;
        _TMP28 = floor(_x0163);
        _TMP27 = -_TMP28;
    } else {
        _TMP27 = floor(_x0159);
    } // end if
    _TMP17 = _x0159 - _TMP27;
    _x0167 = _TMP17 + 5.00000000E-01;
    _info0157.w = floor(_x0167);
    _x0169 = _TMP27/2.00000000E+00;
    if (_x0169 < 0.00000000E+00) { // if begin
        _x0173 = -_x0169;
        _TMP28 = floor(_x0173);
        _TMP27 = -_TMP28;
    } else {
        _TMP27 = floor(_x0169);
    } // end if
    _TMP18 = _x0169 - _TMP27;
    _x0177 = _TMP18 + 5.00000000E-01;
    _info0157.z = floor(_x0177);
    _x0179 = _TMP27/2.00000000E+00;
    if (_x0179 < 0.00000000E+00) { // if begin
        _x0183 = -_x0179;
        _TMP28 = floor(_x0183);
        _TMP27 = -_TMP28;
    } else {
        _TMP27 = floor(_x0179);
    } // end if
    _TMP19 = _x0179 - _TMP27;
    _x0187 = _TMP19 + 5.00000000E-01;
    _info0157.y = floor(_x0187);
    _info0157.x = _TMP27;
    _x0191 = _TMP86.w/2.00000000E+00;
    if (_x0191 < 0.00000000E+00) { // if begin
        _x0195 = -_x0191;
        _TMP28 = floor(_x0195);
        _TMP27 = -_TMP28;
    } else {
        _TMP27 = floor(_x0191);
    } // end if
    _TMP17 = _x0191 - _TMP27;
    _x0199 = _TMP17 + 5.00000000E-01;
    _info0189.w = floor(_x0199);
    _x0201 = _TMP27/2.00000000E+00;
    if (_x0201 < 0.00000000E+00) { // if begin
        _x0205 = -_x0201;
        _TMP28 = floor(_x0205);
        _TMP27 = -_TMP28;
    } else {
        _TMP27 = floor(_x0201);
    } // end if
    _TMP18 = _x0201 - _TMP27;
    _x0209 = _TMP18 + 5.00000000E-01;
    _info0189.z = floor(_x0209);
    _x0211 = _TMP27/2.00000000E+00;
    if (_x0211 < 0.00000000E+00) { // if begin
        _x0215 = -_x0211;
        _TMP28 = floor(_x0215);
        _TMP27 = -_TMP28;
    } else {
        _TMP27 = floor(_x0211);
    } // end if
    _TMP19 = _x0211 - _TMP27;
    _x0219 = _TMP19 + 5.00000000E-01;
    _info0189.y = floor(_x0219);
    _info0189.x = _TMP27;
    _fx45i = _info0189*_TMP54;
    _fx45 = _info0093*_TMP62;
    _fx30 = _info0125*_TMP70;
    _fx60 = _info0157*_TMP78;
    _rmean0223 = (_TMP2.x + _TMP3.x)/2.00000000E+00;
    _diff0223 = _TMP2.xyz - _TMP3.xyz;
    _K0223 = vec3(1.70000000E+01 + _rmean0223, 2.00000000E+01, 3.00000000E+00 - _rmean0223);
    _a0225 = _K0223*_diff0223;
    _TMP24 = dot(_a0225, _diff0223);
    _TMP26 = inversesqrt(_TMP24);
    _TMP222 = 1.00000000E+00/_TMP26;
    _rmean0231 = (_TMP2.x + _TMP0.x)/2.00000000E+00;
    _diff0231 = _TMP2.xyz - _TMP0.xyz;
    _K0231 = vec3(1.70000000E+01 + _rmean0231, 2.00000000E+01, 3.00000000E+00 - _rmean0231);
    _a0233 = _K0231*_diff0231;
    _TMP24 = dot(_a0233, _diff0231);
    _TMP26 = inversesqrt(_TMP24);
    _TMP230 = 1.00000000E+00/_TMP26;
    _rmean0239 = (_TMP2.x + _TMP1.x)/2.00000000E+00;
    _diff0239 = _TMP2.xyz - _TMP1.xyz;
    _K0239 = vec3(1.70000000E+01 + _rmean0239, 2.00000000E+01, 3.00000000E+00 - _rmean0239);
    _a0241 = _K0239*_diff0239;
    _TMP24 = dot(_a0241, _diff0239);
    _TMP26 = inversesqrt(_TMP24);
    _TMP238 = 1.00000000E+00/_TMP26;
    _rmean0247 = (_TMP2.x + _TMP4.x)/2.00000000E+00;
    _diff0247 = _TMP2.xyz - _TMP4.xyz;
    _K0247 = vec3(1.70000000E+01 + _rmean0247, 2.00000000E+01, 3.00000000E+00 - _rmean0247);
    _a0249 = _K0247*_diff0247;
    _TMP24 = dot(_a0249, _diff0247);
    _TMP26 = inversesqrt(_TMP24);
    _TMP246 = 1.00000000E+00/_TMP26;
    _TMP5 = vec4(_TMP222, _TMP230, _TMP238, _TMP246);
    _rmean0257 = (_TMP2.x + _TMP4.x)/2.00000000E+00;
    _diff0257 = _TMP2.xyz - _TMP4.xyz;
    _K0257 = vec3(1.70000000E+01 + _rmean0257, 2.00000000E+01, 3.00000000E+00 - _rmean0257);
    _a0259 = _K0257*_diff0257;
    _TMP24 = dot(_a0259, _diff0257);
    _TMP26 = inversesqrt(_TMP24);
    _TMP256 = 1.00000000E+00/_TMP26;
    _rmean0265 = (_TMP2.x + _TMP3.x)/2.00000000E+00;
    _diff0265 = _TMP2.xyz - _TMP3.xyz;
    _K0265 = vec3(1.70000000E+01 + _rmean0265, 2.00000000E+01, 3.00000000E+00 - _rmean0265);
    _a0267 = _K0265*_diff0265;
    _TMP24 = dot(_a0267, _diff0265);
    _TMP26 = inversesqrt(_TMP24);
    _TMP264 = 1.00000000E+00/_TMP26;
    _rmean0273 = (_TMP2.x + _TMP0.x)/2.00000000E+00;
    _diff0273 = _TMP2.xyz - _TMP0.xyz;
    _K0273 = vec3(1.70000000E+01 + _rmean0273, 2.00000000E+01, 3.00000000E+00 - _rmean0273);
    _a0275 = _K0273*_diff0273;
    _TMP24 = dot(_a0275, _diff0273);
    _TMP26 = inversesqrt(_TMP24);
    _TMP272 = 1.00000000E+00/_TMP26;
    _rmean0281 = (_TMP2.x + _TMP1.x)/2.00000000E+00;
    _diff0281 = _TMP2.xyz - _TMP1.xyz;
    _K0281 = vec3(1.70000000E+01 + _rmean0281, 2.00000000E+01, 3.00000000E+00 - _rmean0281);
    _a0283 = _K0281*_diff0281;
    _TMP24 = dot(_a0283, _diff0281);
    _TMP26 = inversesqrt(_TMP24);
    _TMP280 = 1.00000000E+00/_TMP26;
    _TMP6 = vec4(_TMP256, _TMP264, _TMP272, _TMP280);
    _px = bvec4(_TMP5.x <= _TMP6.x, _TMP5.y <= _TMP6.y, _TMP5.z <= _TMP6.z, _TMP5.w <= _TMP6.w);
    _TMP7 = max(_fx30, _fx60);
    _TMP8 = max(_fx45, _fx45i);
    _maximos = max(_TMP7, _TMP8);
    _t0295 = float(_px.x);
    _TMP9 = _TMP4.xyz + _t0295*(_TMP3.xyz - _TMP4.xyz);
    _res1 = _TMP2.xyz + _maximos.x*(_TMP9 - _TMP2.xyz);
    _t0299 = float(_px.z);
    _TMP10 = _TMP0.xyz + _t0299*(_TMP1.xyz - _TMP0.xyz);
    _res1 = _res1 + _maximos.z*(_TMP10 - _res1);
    _t0303 = float(_px.y);
    _TMP11 = _TMP3.xyz + _t0303*(_TMP0.xyz - _TMP3.xyz);
    _res2 = _TMP2.xyz + _maximos.y*(_TMP11 - _TMP2.xyz);
    _t0307 = float(_px.w);
    _TMP12 = _TMP1.xyz + _t0307*(_TMP4.xyz - _TMP1.xyz);
    _res2 = _res2 + _maximos.w*(_TMP12 - _res2);
    _rmean0311 = (_TMP2.x + _res1.x)/2.00000000E+00;
    _diff0311 = _TMP2.xyz - _res1;
    _K0311 = vec3(1.70000000E+01 + _rmean0311, 2.00000000E+01, 3.00000000E+00 - _rmean0311);
    _a0313 = _K0311*_diff0311;
    _TMP24 = dot(_a0313, _diff0311);
    _TMP26 = inversesqrt(_TMP24);
    _TMP310 = 1.00000000E+00/_TMP26;
    _rmean0319 = (_TMP2.x + _res2.x)/2.00000000E+00;
    _diff0319 = _TMP2.xyz - _res2;
    _K0319 = vec3(1.70000000E+01 + _rmean0319, 2.00000000E+01, 3.00000000E+00 - _rmean0319);
    _a0321 = _K0319*_diff0319;
    _TMP24 = dot(_a0321, _diff0319);
    _TMP26 = inversesqrt(_TMP24);
    _TMP318 = 1.00000000E+00/_TMP26;
    _TMP15 = float((_TMP318 >= _TMP310));
    _res = _res1 + _TMP15*(_res2 - _res1);
    _ret_0 = vec4(_res.x, _res.y, _res.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
