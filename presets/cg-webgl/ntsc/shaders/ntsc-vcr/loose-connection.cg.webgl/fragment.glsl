// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/ntsc/shaders/ntsc-vcr -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: ntsc/shaders/ntsc-vcr/loose-connection.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic magnitude
//semantic always_on
//semantic decal : TEXUNIT0
//semantic overlay : TEXUNIT1
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  : _IN1._frame_count1 : 1 : 1
//var float IN.frame_direction :  :  : 1 : 0
//var float magnitude :  : _magnitude : -1 : 1
//var float always_on :  : _always_on : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var sampler2D overlay : TEXUNIT1 : _overlay 1 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count1;
    float _frame_direction;
};

struct orig {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size3;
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

vec3 _TMP40;
float _TMP39;
float _TMP4;
vec4 _TMP7;
float _TMP38;
float _TMP37;
float _TMP36;
float _TMP35;
float _TMP18;
float _TMP17;
float _TMP16;
float _TMP15;
float _TMP42;
float _TMP41;
float _TMP13;
float _TMP11;
float _TMP9;
vec4 _TMP3;
vec4 _TMP30;
vec4 _TMP29;
vec4 _TMP28;
float _TMP27;
float _TMP43;
float _TMP23;
float _TMP58;
float _TMP57;
float _TMP50;
float _TMP56;
float _TMP53;
float _TMP59;
float _TMP49;
float _TMP46;
uniform input _IN1;
vec2 _LUTeffectiveCoord0069;
vec3 _res0069;
vec3 _play0069;
vec4 _final0069;
vec3 _TMP670069;
vec2 _x0071;
vec2 _look0073;
float _window0073;
float _vShift0073;
float _a0075;
float _c0075;
float _a0083;
float _c0083;
float _a0091;
float _TMP92;
float _a0095;
float _a0097;
float _a0101;
float _TMP102;
float _a0105;
float _a0107;
float _a0113;
float _a0115;
float _a0119;
float _c0119;
float _mag0127;
vec2 _offset_x0127;
float _c0129;
float _a0131;
float _TMP136;
float _dt0137;
vec2 _co0137;
float _c0141;
float _a0143;
float _x0151;
float _c0153;
float _a0155;
float _TMP160;
float _dt0161;
vec2 _co0161;
float _c0165;
float _a0167;
float _x0175;
float _c0179;
float _a0181;
float _TMP186;
float _dt0187;
vec2 _co0187;
float _c0191;
float _a0193;
float _x0201;
float _c0203;
float _a0205;
float _a0211;
vec2 _c0213;
vec2 _c0215;
vec2 _p0219;
float _v0219;
float _a0221;
float _c0221;
float _a0223;
vec3 _p0229;
vec3 _x0229;
vec3 _f0229;
float _n0229;
float _res0229;
float _TMP234;
float _x0239;
float _TMP240;
float _n0241;
float _x0245;
float _TMP248;
float _n0249;
float _x0253;
float _TMP254;
float _n0255;
float _x0259;
float _TMP264;
float _n0265;
float _x0269;
float _TMP270;
float _n0271;
float _x0275;
float _TMP278;
float _n0279;
float _x0283;
float _TMP284;
float _n0285;
float _x0289;
vec3 _p0297;
vec3 _x0297;
vec3 _f0297;
float _n0297;
float _res0297;
float _TMP302;
float _x0307;
float _TMP308;
float _n0309;
float _x0313;
float _TMP316;
float _n0317;
float _x0321;
float _TMP322;
float _n0323;
float _x0327;
float _TMP332;
float _n0333;
float _x0337;
float _TMP338;
float _n0339;
float _x0343;
float _TMP346;
float _n0347;
float _x0351;
float _TMP352;
float _n0353;
float _x0357;
vec3 _p0365;
vec3 _x0365;
vec3 _f0365;
float _n0365;
float _res0365;
float _TMP370;
float _x0375;
float _TMP376;
float _n0377;
float _x0381;
float _TMP384;
float _n0385;
float _x0389;
float _TMP390;
float _n0391;
float _x0395;
float _TMP400;
float _n0401;
float _x0405;
float _TMP406;
float _n0407;
float _x0411;
float _TMP414;
float _n0415;
float _x0419;
float _TMP420;
float _n0421;
float _x0425;
vec4 _TMP432;
vec4 _p40433;
vec2 _p0433;
vec4 _x0435;
vec4 _b0437;
vec4 _x0439;
vec2 _look0441;
float _window0441;
float _vShift0441;
float _a0443;
float _c0443;
float _a0451;
float _c0451;
float _a0459;
float _TMP460;
float _a0463;
float _a0465;
float _a0469;
float _TMP470;
float _a0473;
float _a0475;
float _a0481;
float _a0483;
float _a0487;
float _c0487;
float _mag0495;
vec2 _offset_x0495;
float _c0497;
float _a0499;
float _TMP504;
float _dt0505;
vec2 _co0505;
float _c0509;
float _a0511;
float _x0519;
float _c0521;
float _a0523;
float _TMP528;
float _dt0529;
vec2 _co0529;
float _c0533;
float _a0535;
float _x0543;
float _c0547;
float _a0549;
float _TMP554;
float _dt0555;
vec2 _co0555;
float _c0559;
float _a0561;
float _x0569;
float _c0571;
float _a0573;
float _a0579;
vec2 _c0581;
vec2 _c0583;
vec2 _look0587;
float _window0587;
float _vShift0587;
float _a0589;
float _c0589;
float _a0597;
float _c0597;
float _a0605;
float _TMP606;
float _a0609;
float _a0611;
float _a0615;
float _TMP616;
float _a0619;
float _a0621;
float _a0627;
float _a0629;
float _a0633;
float _c0633;
float _c0643;
float _a0645;
vec2 _look0651;
float _window0651;
float _vShift0651;
float _a0653;
float _c0653;
float _a0661;
float _c0661;
float _a0669;
float _TMP670;
float _a0673;
float _a0675;
float _a0679;
float _TMP680;
float _a0683;
float _a0685;
float _a0691;
float _a0693;
float _a0697;
float _c0697;
float _TMP706;
float _x0707;
vec3 _TMP714;
vec3 _x0715;
uniform float _magnitude;
uniform float _always_on;
uniform sampler2D _decal;
uniform sampler2D _overlay;

 // main procedure, the original name was main_fragment
void main()
{


    _x0071 = (gl_TexCoord[0].xy*_IN1._texture_size1.xy)/_IN1._video_size1.xy;
    _LUTeffectiveCoord0069 = fract(_x0071);
    _a0075 = _IN1._frame_count1/4.00000000E+00;
    _TMP35 = abs(_a0075);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(1.00000000E+00);
    _c0075 = _TMP36*_TMP37;
    if (_a0075 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0075;
    } else {
        _TMP38 = _c0075;
    } // end if
    _TMP9 = _TMP38;
    _a0083 = _IN1._frame_count1/4.00000000E+00;
    _TMP35 = abs(_a0083);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(1.00000000E+00);
    _c0083 = _TMP36*_TMP37;
    if (_a0083 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0083;
    } else {
        _TMP38 = _c0083;
    } // end if
    _window0073 = 1.00000000E+00/(1.00000000E+00 + 8.00000000E+01*(gl_TexCoord[0].y - _TMP9)*(gl_TexCoord[0].y - _TMP38));
    _a0091 = gl_TexCoord[0].y*1.00000000E+01 + _IN1._frame_count1;
    _TMP11 = sin(_a0091);
    _a0095 = _IN1._frame_count1*1.00000005E-03*4.00000000E+00;
    _TMP41 = cos(_a0095);
    _a0097 = _IN1._frame_count1*1.00000005E-03 + 4.00000000E+00*_TMP41;
    _TMP42 = sin(_a0097);
    _TMP92 = float((_TMP42 >= 3.00000012E-01));
    _a0101 = _IN1._frame_count1*2.00000000E+01;
    _TMP13 = cos(_a0101);
    _look0073.x = gl_TexCoord[0].x + ((5.00000007E-02*_TMP11)/2.00000000E+01)*_TMP92*(5.00000000E-01 + _TMP13)*_window0073;
    _a0105 = _IN1._frame_count1*1.00000005E-03*3.00000000E+00;
    _TMP41 = cos(_a0105);
    _a0107 = _IN1._frame_count1*1.00000005E-03 + 2.00000000E+00*_TMP41;
    _TMP42 = sin(_a0107);
    _TMP102 = float((_TMP42 >= 8.99999976E-01));
    _TMP15 = sin(_IN1._frame_count1);
    _a0113 = _IN1._frame_count1*2.00000000E+01;
    _TMP16 = sin(_a0113);
    _a0115 = _IN1._frame_count1*2.00000000E+02;
    _TMP17 = sin(_a0115);
    _TMP18 = cos(_IN1._frame_count1);
    _vShift0073 = 4.00000006E-01*_TMP102*(_TMP15*_TMP16 + 5.00000000E-01 + 1.00000001E-01*_TMP17*_TMP18);
    _a0119 = gl_TexCoord[0].y - 9.99999978E-03*_vShift0073;
    _TMP35 = abs(_a0119);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(1.00000000E+00);
    _c0119 = _TMP36*_TMP37;
    if (_a0119 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0119;
    } else {
        _TMP38 = _c0119;
    } // end if
    _look0073.y = _TMP38;
    _mag0127 = _magnitude*9.99999975E-05;
    _offset_x0127 = vec2(_look0073.x, _look0073.x);
    _a0131 = _IN1._frame_count1/9.84700000E+03;
    _TMP35 = abs(_a0131);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(9.84700000E+03);
    _c0129 = _TMP36*_TMP37;
    if (_IN1._frame_count1 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0129;
    } else {
        _TMP38 = _c0129;
    } // end if
    _co0137 = vec2(_TMP38*2.99999993E-02, _look0073.y*4.19999987E-01);
    _dt0137 = dot(_co0137.xy, vec2( 1.29898005E+01, 7.82330017E+01));
    _a0143 = _dt0137/3.14000010E+00;
    _TMP35 = abs(_a0143);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(3.14000010E+00);
    _c0141 = _TMP36*_TMP37;
    if (_dt0137 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0141;
    } else {
        _TMP38 = _c0141;
    } // end if
    _TMP43 = sin(_TMP38);
    _x0151 = _TMP43*4.37585469E+04;
    _TMP136 = fract(_x0151);
    _a0155 = _IN1._frame_count1/5.58300000E+03;
    _TMP35 = abs(_a0155);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(5.58300000E+03);
    _c0153 = _TMP36*_TMP37;
    if (_IN1._frame_count1 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0153;
    } else {
        _TMP38 = _c0153;
    } // end if
    _co0161 = vec2(_TMP38*2.00000003E-01, _look0073.y);
    _dt0161 = dot(_co0161.xy, vec2( 1.29898005E+01, 7.82330017E+01));
    _a0167 = _dt0161/3.14000010E+00;
    _TMP35 = abs(_a0167);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(3.14000010E+00);
    _c0165 = _TMP36*_TMP37;
    if (_dt0161 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0165;
    } else {
        _TMP38 = _c0165;
    } // end if
    _TMP43 = sin(_TMP38);
    _x0175 = _TMP43*4.37585469E+04;
    _TMP160 = fract(_x0175);
    _TMP23 = sin(_TMP160);
    _offset_x0127.x = _offset_x0127.x + _TMP136*1.00000005E-03 + _TMP23*_mag0127;
    _a0181 = _IN1._frame_count1/5.58300000E+03;
    _TMP35 = abs(_a0181);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(5.58300000E+03);
    _c0179 = _TMP36*_TMP37;
    if (_IN1._frame_count1 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0179;
    } else {
        _TMP38 = _c0179;
    } // end if
    _co0187 = vec2(_TMP38*4.00000019E-03, _look0073.y*2.00000009E-03);
    _dt0187 = dot(_co0187.xy, vec2( 1.29898005E+01, 7.82330017E+01));
    _a0193 = _dt0187/3.14000010E+00;
    _TMP35 = abs(_a0193);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(3.14000010E+00);
    _c0191 = _TMP36*_TMP37;
    if (_dt0187 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0191;
    } else {
        _TMP38 = _c0191;
    } // end if
    _TMP43 = sin(_TMP38);
    _x0201 = _TMP43*4.37585469E+04;
    _TMP186 = fract(_x0201);
    _a0205 = _IN1._frame_count1/9.84700000E+03;
    _TMP35 = abs(_a0205);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(9.84700000E+03);
    _c0203 = _TMP36*_TMP37;
    if (_IN1._frame_count1 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0203;
    } else {
        _TMP38 = _c0203;
    } // end if
    _a0211 = _TMP38*9.00000000E+00;
    _TMP27 = sin(_a0211);
    _offset_x0127.y = _offset_x0127.y + _TMP186*4.00000019E-03 + _TMP27*_mag0127;
    _c0213 = vec2(_offset_x0127.x, _look0073.y);
    _TMP28 = texture2D(_decal, _c0213);
    _c0215 = vec2(_offset_x0127.y, _look0073.y);
    _TMP29 = texture2D(_decal, _c0215);
    _TMP30 = texture2D(_decal, _look0073);
    _res0069 = vec3(_TMP28.x, _TMP29.y, _TMP30.z);
    _p0219 = -gl_TexCoord[0].xy*_IN1._video_size1.y*4.00000000E+00;
    _a0221 = _IN1._frame_count1*1.50000006E-01;
    _a0223 = _a0221/4.83700000E+03;
    _TMP35 = abs(_a0223);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(4.83700000E+03);
    _c0221 = _TMP36*_TMP37;
    if (_a0221 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0221;
    } else {
        _TMP38 = _c0221;
    } // end if
    _x0229 = vec3(_p0219.y*9.99999978E-03 + _TMP38, 1.00000000E+00, 1.00000000E+00);
    _p0229 = floor(_x0229);
    _f0229 = fract(_x0229);
    _f0229 = _f0229*_f0229*(3.00000000E+00 - 2.00000000E+00*_f0229);
    _n0229 = _p0229.x + _p0229.y*5.70000000E+01 + 1.13000000E+02*_p0229.z;
    _TMP59 = sin(_n0229);
    _x0239 = _TMP59*4.37585469E+04;
    _TMP234 = fract(_x0239);
    _n0241 = _n0229 + 1.00000000E+00;
    _TMP59 = sin(_n0241);
    _x0245 = _TMP59*4.37585469E+04;
    _TMP240 = fract(_x0245);
    _TMP46 = _TMP234 + _f0229.x*(_TMP240 - _TMP234);
    _n0249 = _n0229 + 5.70000000E+01;
    _TMP59 = sin(_n0249);
    _x0253 = _TMP59*4.37585469E+04;
    _TMP248 = fract(_x0253);
    _n0255 = _n0229 + 5.80000000E+01;
    _TMP59 = sin(_n0255);
    _x0259 = _TMP59*4.37585469E+04;
    _TMP254 = fract(_x0259);
    _TMP49 = _TMP248 + _f0229.x*(_TMP254 - _TMP248);
    _TMP50 = _TMP46 + _f0229.y*(_TMP49 - _TMP46);
    _n0265 = _n0229 + 1.13000000E+02;
    _TMP59 = sin(_n0265);
    _x0269 = _TMP59*4.37585469E+04;
    _TMP264 = fract(_x0269);
    _n0271 = _n0229 + 1.14000000E+02;
    _TMP59 = sin(_n0271);
    _x0275 = _TMP59*4.37585469E+04;
    _TMP270 = fract(_x0275);
    _TMP53 = _TMP264 + _f0229.x*(_TMP270 - _TMP264);
    _n0279 = _n0229 + 1.70000000E+02;
    _TMP59 = sin(_n0279);
    _x0283 = _TMP59*4.37585469E+04;
    _TMP278 = fract(_x0283);
    _n0285 = _n0229 + 1.71000000E+02;
    _TMP59 = sin(_n0285);
    _x0289 = _TMP59*4.37585469E+04;
    _TMP284 = fract(_x0289);
    _TMP56 = _TMP278 + _f0229.x*(_TMP284 - _TMP278);
    _TMP57 = _TMP53 + _f0229.y*(_TMP56 - _TMP53);
    _res0229 = _TMP50 + _f0229.z*(_TMP57 - _TMP50);
    _x0297 = vec3(_p0219.y*1.09999999E-02 + 1.00000000E+03 + _TMP38, 1.00000000E+00, 1.00000000E+00);
    _p0297 = floor(_x0297);
    _f0297 = fract(_x0297);
    _f0297 = _f0297*_f0297*(3.00000000E+00 - 2.00000000E+00*_f0297);
    _n0297 = _p0297.x + _p0297.y*5.70000000E+01 + 1.13000000E+02*_p0297.z;
    _TMP59 = sin(_n0297);
    _x0307 = _TMP59*4.37585469E+04;
    _TMP302 = fract(_x0307);
    _n0309 = _n0297 + 1.00000000E+00;
    _TMP59 = sin(_n0309);
    _x0313 = _TMP59*4.37585469E+04;
    _TMP308 = fract(_x0313);
    _TMP46 = _TMP302 + _f0297.x*(_TMP308 - _TMP302);
    _n0317 = _n0297 + 5.70000000E+01;
    _TMP59 = sin(_n0317);
    _x0321 = _TMP59*4.37585469E+04;
    _TMP316 = fract(_x0321);
    _n0323 = _n0297 + 5.80000000E+01;
    _TMP59 = sin(_n0323);
    _x0327 = _TMP59*4.37585469E+04;
    _TMP322 = fract(_x0327);
    _TMP49 = _TMP316 + _f0297.x*(_TMP322 - _TMP316);
    _TMP50 = _TMP46 + _f0297.y*(_TMP49 - _TMP46);
    _n0333 = _n0297 + 1.13000000E+02;
    _TMP59 = sin(_n0333);
    _x0337 = _TMP59*4.37585469E+04;
    _TMP332 = fract(_x0337);
    _n0339 = _n0297 + 1.14000000E+02;
    _TMP59 = sin(_n0339);
    _x0343 = _TMP59*4.37585469E+04;
    _TMP338 = fract(_x0343);
    _TMP53 = _TMP332 + _f0297.x*(_TMP338 - _TMP332);
    _n0347 = _n0297 + 1.70000000E+02;
    _TMP59 = sin(_n0347);
    _x0351 = _TMP59*4.37585469E+04;
    _TMP346 = fract(_x0351);
    _n0353 = _n0297 + 1.71000000E+02;
    _TMP59 = sin(_n0353);
    _x0357 = _TMP59*4.37585469E+04;
    _TMP352 = fract(_x0357);
    _TMP56 = _TMP346 + _f0297.x*(_TMP352 - _TMP346);
    _TMP57 = _TMP53 + _f0297.y*(_TMP56 - _TMP53);
    _res0297 = _TMP50 + _f0297.z*(_TMP57 - _TMP50);
    _x0365 = vec3(_p0219.y*5.09999990E-01 + 4.21000000E+02 + _TMP38, 1.00000000E+00, 1.00000000E+00);
    _p0365 = floor(_x0365);
    _f0365 = fract(_x0365);
    _f0365 = _f0365*_f0365*(3.00000000E+00 - 2.00000000E+00*_f0365);
    _n0365 = _p0365.x + _p0365.y*5.70000000E+01 + 1.13000000E+02*_p0365.z;
    _TMP59 = sin(_n0365);
    _x0375 = _TMP59*4.37585469E+04;
    _TMP370 = fract(_x0375);
    _n0377 = _n0365 + 1.00000000E+00;
    _TMP59 = sin(_n0377);
    _x0381 = _TMP59*4.37585469E+04;
    _TMP376 = fract(_x0381);
    _TMP46 = _TMP370 + _f0365.x*(_TMP376 - _TMP370);
    _n0385 = _n0365 + 5.70000000E+01;
    _TMP59 = sin(_n0385);
    _x0389 = _TMP59*4.37585469E+04;
    _TMP384 = fract(_x0389);
    _n0391 = _n0365 + 5.80000000E+01;
    _TMP59 = sin(_n0391);
    _x0395 = _TMP59*4.37585469E+04;
    _TMP390 = fract(_x0395);
    _TMP49 = _TMP384 + _f0365.x*(_TMP390 - _TMP384);
    _TMP50 = _TMP46 + _f0365.y*(_TMP49 - _TMP46);
    _n0401 = _n0365 + 1.13000000E+02;
    _TMP59 = sin(_n0401);
    _x0405 = _TMP59*4.37585469E+04;
    _TMP400 = fract(_x0405);
    _n0407 = _n0365 + 1.14000000E+02;
    _TMP59 = sin(_n0407);
    _x0411 = _TMP59*4.37585469E+04;
    _TMP406 = fract(_x0411);
    _TMP53 = _TMP400 + _f0365.x*(_TMP406 - _TMP400);
    _n0415 = _n0365 + 1.70000000E+02;
    _TMP59 = sin(_n0415);
    _x0419 = _TMP59*4.37585469E+04;
    _TMP414 = fract(_x0419);
    _n0421 = _n0365 + 1.71000000E+02;
    _TMP59 = sin(_n0421);
    _x0425 = _TMP59*4.37585469E+04;
    _TMP420 = fract(_x0425);
    _TMP56 = _TMP414 + _f0365.x*(_TMP420 - _TMP414);
    _TMP57 = _TMP53 + _f0365.y*(_TMP56 - _TMP53);
    _res0365 = _TMP50 + _f0365.z*(_TMP57 - _TMP50);
    _v0219 = _res0229*_res0297*_res0365;
    _p0433 = vec2(_p0219.x + _IN1._frame_count1*9.99999978E-03, _p0219.y);
    _x0435 = _p0433.xyxy*vec4( 4.43897491E+02, 3.97297302E+02, 4.91187103E+02, 4.70782715E+02);
    _p40433 = fract(_x0435);
    _b0437 = _p40433 + 1.91900005E+01;
    _TMP58 = dot(_p40433.wzxy, _b0437);
    _p40433 = _p40433 + _TMP58;
    _x0439 = vec4(_p40433.x*_p40433.y, _p40433.x*_p40433.z, _p40433.y*_p40433.w, _p40433.x*_p40433.w);
    _TMP432 = fract(_x0439);
    _v0219 = _v0219*(_TMP432.x + 3.00000012E-01);
    _v0219 = _v0219 + 3.00000012E-01;
    if (_v0219 < 9.90000010E-01) { // if begin
        _v0219 = 0.00000000E+00;
    } // end if
    _a0443 = _IN1._frame_count1/4.00000000E+00;
    _TMP35 = abs(_a0443);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(1.00000000E+00);
    _c0443 = _TMP36*_TMP37;
    if (_a0443 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0443;
    } else {
        _TMP38 = _c0443;
    } // end if
    _TMP9 = _TMP38;
    _a0451 = _IN1._frame_count1/4.00000000E+00;
    _TMP35 = abs(_a0451);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(1.00000000E+00);
    _c0451 = _TMP36*_TMP37;
    if (_a0451 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0451;
    } else {
        _TMP38 = _c0451;
    } // end if
    _window0441 = 1.00000000E+00/(1.00000000E+00 + 8.00000000E+01*(_LUTeffectiveCoord0069.y - _TMP9)*(_LUTeffectiveCoord0069.y - _TMP38));
    _a0459 = _LUTeffectiveCoord0069.y*1.00000000E+01 + _IN1._frame_count1;
    _TMP11 = sin(_a0459);
    _a0463 = _IN1._frame_count1*1.00000005E-03*4.00000000E+00;
    _TMP41 = cos(_a0463);
    _a0465 = _IN1._frame_count1*1.00000005E-03 + 4.00000000E+00*_TMP41;
    _TMP42 = sin(_a0465);
    _TMP460 = float((_TMP42 >= 3.00000012E-01));
    _a0469 = _IN1._frame_count1*2.00000000E+01;
    _TMP13 = cos(_a0469);
    _look0441.x = _LUTeffectiveCoord0069.x + ((5.00000007E-02*_TMP11)/2.00000000E+01)*_TMP460*(5.00000000E-01 + _TMP13)*_window0441;
    _a0473 = _IN1._frame_count1*1.00000005E-03*3.00000000E+00;
    _TMP41 = cos(_a0473);
    _a0475 = _IN1._frame_count1*1.00000005E-03 + 2.00000000E+00*_TMP41;
    _TMP42 = sin(_a0475);
    _TMP470 = float((_TMP42 >= 8.99999976E-01));
    _TMP15 = sin(_IN1._frame_count1);
    _a0481 = _IN1._frame_count1*2.00000000E+01;
    _TMP16 = sin(_a0481);
    _a0483 = _IN1._frame_count1*2.00000000E+02;
    _TMP17 = sin(_a0483);
    _TMP18 = cos(_IN1._frame_count1);
    _vShift0441 = 4.00000006E-01*_TMP470*(_TMP15*_TMP16 + 5.00000000E-01 + 1.00000001E-01*_TMP17*_TMP18);
    _a0487 = _LUTeffectiveCoord0069.y - 9.99999978E-03*_vShift0441;
    _TMP35 = abs(_a0487);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(1.00000000E+00);
    _c0487 = _TMP36*_TMP37;
    if (_a0487 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0487;
    } else {
        _TMP38 = _c0487;
    } // end if
    _look0441.y = _TMP38;
    _mag0495 = _magnitude*9.99999975E-05;
    _offset_x0495 = vec2(_look0441.x, _look0441.x);
    _a0499 = _IN1._frame_count1/9.84700000E+03;
    _TMP35 = abs(_a0499);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(9.84700000E+03);
    _c0497 = _TMP36*_TMP37;
    if (_IN1._frame_count1 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0497;
    } else {
        _TMP38 = _c0497;
    } // end if
    _co0505 = vec2(_TMP38*2.99999993E-02, _look0441.y*4.19999987E-01);
    _dt0505 = dot(_co0505.xy, vec2( 1.29898005E+01, 7.82330017E+01));
    _a0511 = _dt0505/3.14000010E+00;
    _TMP35 = abs(_a0511);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(3.14000010E+00);
    _c0509 = _TMP36*_TMP37;
    if (_dt0505 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0509;
    } else {
        _TMP38 = _c0509;
    } // end if
    _TMP43 = sin(_TMP38);
    _x0519 = _TMP43*4.37585469E+04;
    _TMP504 = fract(_x0519);
    _a0523 = _IN1._frame_count1/5.58300000E+03;
    _TMP35 = abs(_a0523);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(5.58300000E+03);
    _c0521 = _TMP36*_TMP37;
    if (_IN1._frame_count1 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0521;
    } else {
        _TMP38 = _c0521;
    } // end if
    _co0529 = vec2(_TMP38*2.00000003E-01, _look0441.y);
    _dt0529 = dot(_co0529.xy, vec2( 1.29898005E+01, 7.82330017E+01));
    _a0535 = _dt0529/3.14000010E+00;
    _TMP35 = abs(_a0535);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(3.14000010E+00);
    _c0533 = _TMP36*_TMP37;
    if (_dt0529 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0533;
    } else {
        _TMP38 = _c0533;
    } // end if
    _TMP43 = sin(_TMP38);
    _x0543 = _TMP43*4.37585469E+04;
    _TMP528 = fract(_x0543);
    _TMP23 = sin(_TMP528);
    _offset_x0495.x = _offset_x0495.x + _TMP504*1.00000005E-03 + _TMP23*_mag0495;
    _a0549 = _IN1._frame_count1/5.58300000E+03;
    _TMP35 = abs(_a0549);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(5.58300000E+03);
    _c0547 = _TMP36*_TMP37;
    if (_IN1._frame_count1 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0547;
    } else {
        _TMP38 = _c0547;
    } // end if
    _co0555 = vec2(_TMP38*4.00000019E-03, _look0441.y*2.00000009E-03);
    _dt0555 = dot(_co0555.xy, vec2( 1.29898005E+01, 7.82330017E+01));
    _a0561 = _dt0555/3.14000010E+00;
    _TMP35 = abs(_a0561);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(3.14000010E+00);
    _c0559 = _TMP36*_TMP37;
    if (_dt0555 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0559;
    } else {
        _TMP38 = _c0559;
    } // end if
    _TMP43 = sin(_TMP38);
    _x0569 = _TMP43*4.37585469E+04;
    _TMP554 = fract(_x0569);
    _a0573 = _IN1._frame_count1/9.84700000E+03;
    _TMP35 = abs(_a0573);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(9.84700000E+03);
    _c0571 = _TMP36*_TMP37;
    if (_IN1._frame_count1 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0571;
    } else {
        _TMP38 = _c0571;
    } // end if
    _a0579 = _TMP38*9.00000000E+00;
    _TMP27 = sin(_a0579);
    _offset_x0495.y = _offset_x0495.y + _TMP554*4.00000019E-03 + _TMP27*_mag0495;
    _c0581 = vec2(_offset_x0495.x, _look0441.y);
    _TMP28 = texture2D(_overlay, _c0581);
    _c0583 = vec2(_offset_x0495.y, _look0441.y);
    _TMP29 = texture2D(_overlay, _c0583);
    _TMP30 = texture2D(_overlay, _look0441);
    _play0069 = vec3(_TMP28.x, _TMP29.y, _TMP30.z);
    _a0589 = _IN1._frame_count1/4.00000000E+00;
    _TMP35 = abs(_a0589);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(1.00000000E+00);
    _c0589 = _TMP36*_TMP37;
    if (_a0589 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0589;
    } else {
        _TMP38 = _c0589;
    } // end if
    _TMP9 = _TMP38;
    _a0597 = _IN1._frame_count1/4.00000000E+00;
    _TMP35 = abs(_a0597);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(1.00000000E+00);
    _c0597 = _TMP36*_TMP37;
    if (_a0597 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0597;
    } else {
        _TMP38 = _c0597;
    } // end if
    _window0587 = 1.00000000E+00/(1.00000000E+00 + 8.00000000E+01*(_LUTeffectiveCoord0069.y - _TMP9)*(_LUTeffectiveCoord0069.y - _TMP38));
    _a0605 = _LUTeffectiveCoord0069.y*1.00000000E+01 + _IN1._frame_count1;
    _TMP11 = sin(_a0605);
    _a0609 = _IN1._frame_count1*1.00000005E-03*4.00000000E+00;
    _TMP41 = cos(_a0609);
    _a0611 = _IN1._frame_count1*1.00000005E-03 + 4.00000000E+00*_TMP41;
    _TMP42 = sin(_a0611);
    _TMP606 = float((_TMP42 >= 3.00000012E-01));
    _a0615 = _IN1._frame_count1*2.00000000E+01;
    _TMP13 = cos(_a0615);
    _look0587.x = _LUTeffectiveCoord0069.x + ((5.00000007E-02*_TMP11)/2.00000000E+01)*_TMP606*(5.00000000E-01 + _TMP13)*_window0587;
    _a0619 = _IN1._frame_count1*1.00000005E-03*3.00000000E+00;
    _TMP41 = cos(_a0619);
    _a0621 = _IN1._frame_count1*1.00000005E-03 + 2.00000000E+00*_TMP41;
    _TMP42 = sin(_a0621);
    _TMP616 = float((_TMP42 >= 8.99999976E-01));
    _TMP15 = sin(_IN1._frame_count1);
    _a0627 = _IN1._frame_count1*2.00000000E+01;
    _TMP16 = sin(_a0627);
    _a0629 = _IN1._frame_count1*2.00000000E+02;
    _TMP17 = sin(_a0629);
    _TMP18 = cos(_IN1._frame_count1);
    _vShift0587 = 4.00000006E-01*_TMP616*(_TMP15*_TMP16 + 5.00000000E-01 + 1.00000001E-01*_TMP17*_TMP18);
    _a0633 = _LUTeffectiveCoord0069.y - 9.99999978E-03*_vShift0587;
    _TMP35 = abs(_a0633);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(1.00000000E+00);
    _c0633 = _TMP36*_TMP37;
    if (_a0633 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0633;
    } else {
        _TMP38 = _c0633;
    } // end if
    _look0587.y = _TMP38;
    _TMP3 = texture2D(_overlay, _look0587);
    _a0645 = _IN1._frame_count1/1.00000000E+02;
    _TMP35 = abs(_a0645);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(1.00000000E+02);
    _c0643 = _TMP36*_TMP37;
    if (_IN1._frame_count1 < 0.00000000E+00) { // if begin
        _TMP38 = -_c0643;
    } else {
        _TMP38 = _c0643;
    } // end if
    if (_TMP38 < 5.00000000E+01 && _IN1._frame_count1 < 5.00000000E+02) { // if begin
        _a0653 = _IN1._frame_count1/4.00000000E+00;
        _TMP35 = abs(_a0653);
        _TMP36 = fract(_TMP35);
        _TMP37 = abs(1.00000000E+00);
        _c0653 = _TMP36*_TMP37;
        if (_a0653 < 0.00000000E+00) { // if begin
            _TMP38 = -_c0653;
        } else {
            _TMP38 = _c0653;
        } // end if
        _TMP9 = _TMP38;
        _a0661 = _IN1._frame_count1/4.00000000E+00;
        _TMP35 = abs(_a0661);
        _TMP36 = fract(_TMP35);
        _TMP37 = abs(1.00000000E+00);
        _c0661 = _TMP36*_TMP37;
        if (_a0661 < 0.00000000E+00) { // if begin
            _TMP38 = -_c0661;
        } else {
            _TMP38 = _c0661;
        } // end if
        _window0651 = 1.00000000E+00/(1.00000000E+00 + 8.00000000E+01*(_LUTeffectiveCoord0069.y - _TMP9)*(_LUTeffectiveCoord0069.y - _TMP38));
        _a0669 = _LUTeffectiveCoord0069.y*1.00000000E+01 + _IN1._frame_count1;
        _TMP11 = sin(_a0669);
        _a0673 = _IN1._frame_count1*1.00000005E-03*4.00000000E+00;
        _TMP41 = cos(_a0673);
        _a0675 = _IN1._frame_count1*1.00000005E-03 + 4.00000000E+00*_TMP41;
        _TMP42 = sin(_a0675);
        _TMP670 = float((_TMP42 >= 3.00000012E-01));
        _a0679 = _IN1._frame_count1*2.00000000E+01;
        _TMP13 = cos(_a0679);
        _look0651.x = _LUTeffectiveCoord0069.x + ((5.00000007E-02*_TMP11)/2.00000000E+01)*_TMP670*(5.00000000E-01 + _TMP13)*_window0651;
        _a0683 = _IN1._frame_count1*1.00000005E-03*3.00000000E+00;
        _TMP41 = cos(_a0683);
        _a0685 = _IN1._frame_count1*1.00000005E-03 + 2.00000000E+00*_TMP41;
        _TMP42 = sin(_a0685);
        _TMP680 = float((_TMP42 >= 8.99999976E-01));
        _TMP15 = sin(_IN1._frame_count1);
        _a0691 = _IN1._frame_count1*2.00000000E+01;
        _TMP16 = sin(_a0691);
        _a0693 = _IN1._frame_count1*2.00000000E+02;
        _TMP17 = sin(_a0693);
        _TMP18 = cos(_IN1._frame_count1);
        _vShift0651 = 4.00000006E-01*_TMP680*(_TMP15*_TMP16 + 5.00000000E-01 + 1.00000001E-01*_TMP17*_TMP18);
        _a0697 = _LUTeffectiveCoord0069.y - 9.99999978E-03*_vShift0651;
        _TMP35 = abs(_a0697);
        _TMP36 = fract(_TMP35);
        _TMP37 = abs(1.00000000E+00);
        _c0697 = _TMP36*_TMP37;
        if (_a0697 < 0.00000000E+00) { // if begin
            _TMP38 = -_c0697;
        } else {
            _TMP38 = _c0697;
        } // end if
        _look0651.y = _TMP38;
        _TMP7 = texture2D(_overlay, _look0651);
        _TMP4 = _TMP7.w;
    } else {
        _TMP4 = 0.00000000E+00;
    } // end if
    _x0707 = _TMP4 + _always_on*_TMP3.w;
    _TMP39 = min(1.00000000E+00, _x0707);
    _TMP706 = max(0.00000000E+00, _TMP39);
    _res0069 = _res0069 + _TMP706*(_play0069 - _res0069);
    _x0715 = vec3(_v0219, _v0219, _v0219);
    _TMP40 = min(vec3( 5.00000000E-01, 5.00000000E-01, 5.00000000E-01), _x0715);
    _TMP714 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP40);
    _TMP670069 = _res0069 + _TMP714;
    _final0069 = vec4(_TMP670069.x, _TMP670069.y, _TMP670069.z, 1.00000000E+00);
    gl_FragColor = _final0069;
    return;
} // main end
