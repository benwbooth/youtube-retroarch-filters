// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/windowed/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: windowed/shaders/lanczos2-sharp-3d.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic LANCZOS2_WINDOW_SINC
//semantic LANCZOS2_SINC
//semantic LANCZOS2_AR_STRENGTH
//semantic LANCZOS2_RES
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float LANCZOS2_WINDOW_SINC :  : _LANCZOS2_WINDOW_SINC : -1 : 1
//var float LANCZOS2_SINC :  : _LANCZOS2_SINC : -1 : 1
//var float LANCZOS2_AR_STRENGTH :  : _LANCZOS2_AR_STRENGTH : -1 : 1
//var float LANCZOS2_RES :  : _LANCZOS2_RES : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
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
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP51;
vec3 _TMP59;
float _TMP50;
vec3 _TMP58;
vec3 _TMP57;
vec3 _TMP56;
vec3 _TMP55;
bool _TMP45;
bool _TMP44;
vec4 _TMP43;
vec4 _TMP42;
vec4 _TMP41;
vec4 _TMP40;
vec4 _TMP39;
vec4 _TMP38;
vec4 _TMP37;
vec4 _TMP36;
vec4 _TMP34;
vec4 _TMP33;
vec4 _TMP32;
vec4 _TMP31;
vec4 _TMP30;
vec4 _TMP29;
vec4 _TMP28;
vec4 _TMP27;
vec4 _TMP26;
vec4 _TMP25;
vec4 _TMP24;
vec4 _TMP23;
vec4 _TMP22;
vec4 _TMP21;
vec4 _TMP20;
vec4 _TMP19;
vec4 _TMP18;
vec4 _TMP54;
vec4 _TMP53;
float _TMP64;
float _TMP63;
float _TMP62;
float _TMP61;
float _TMP52;
float _TMP60;
vec2 _TMP1;
vec2 _TMP0;
uniform input _IN1;
vec2 _dx0080;
vec2 _dy0080;
vec2 _pc0080;
vec2 _tex0080;
vec2 _tc0080;
vec3 _color0080;
bool _block_3d0080;
vec2 _x0084;
float _TMP85;
vec2 _v0086;
vec2 _pt20086;
float _TMP93;
vec2 _v0094;
vec2 _pt20094;
float _TMP101;
vec2 _v0102;
vec2 _pt20102;
float _TMP109;
vec2 _v0110;
vec2 _pt20110;
vec4 _x0118;
vec4 _res0118;
vec4 _x0120;
vec4 _x0130;
float _TMP139;
vec2 _v0140;
vec2 _pt20140;
float _TMP147;
vec2 _v0148;
float _TMP155;
vec2 _v0156;
vec2 _pt20156;
float _TMP163;
vec2 _v0164;
vec2 _pt20164;
vec4 _x0172;
vec4 _res0172;
vec4 _x0174;
vec4 _x0184;
float _TMP193;
vec2 _v0194;
vec2 _pt20194;
float _TMP201;
vec2 _v0202;
vec2 _pt20202;
float _TMP209;
vec2 _v0210;
vec2 _pt20210;
float _TMP217;
vec2 _v0218;
vec2 _pt20218;
vec4 _x0226;
vec4 _res0226;
vec4 _x0228;
vec4 _x0238;
float _TMP247;
vec2 _v0248;
vec2 _pt20248;
float _TMP255;
vec2 _v0256;
vec2 _pt20256;
float _TMP263;
vec2 _v0264;
vec2 _pt20264;
float _TMP271;
vec2 _v0272;
vec2 _pt20272;
vec4 _x0280;
vec4 _res0280;
vec4 _x0282;
vec4 _x0292;
vec2 _c0302;
vec2 _c0304;
vec2 _c0306;
vec2 _c0308;
vec2 _c0310;
vec2 _c0314;
vec2 _c0316;
vec2 _c0318;
vec2 _c0320;
vec2 _c0322;
vec2 _c0324;
vec2 _c0326;
vec2 _c0328;
vec2 _c0330;
vec2 _c0332;
vec2 _c0336;
vec2 _c0338;
vec2 _c0340;
vec2 _c0342;
vec2 _c0344;
vec2 _c0346;
vec2 _c0348;
vec2 _c0350;
vec4 _r0354;
vec4 _r0366;
bvec3 _a0376;
bvec3 _a0378;
vec3 _TMP379;
vec3 _TMP387;
vec3 _r0396;
vec3 _r0398;
vec3 _r0400;
vec3 _r0402;
vec4 _r0404;
vec3 _TMP415;
uniform float _LANCZOS2_WINDOW_SINC;
uniform float _LANCZOS2_SINC;
uniform float _LANCZOS2_AR_STRENGTH;
uniform float _LANCZOS2_RES;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _pc0080 = (gl_TexCoord[0].xy*_IN1._texture_size1)/_LANCZOS2_RES;
    _TMP0 = floor(_pc0080);
    _tex0080 = ((_TMP0 + vec2( 5.00000000E-01, 5.00000000E-01))*_LANCZOS2_RES)/_IN1._texture_size1;
    _x0084 = _pc0080 - vec2( 5.00000000E-01, 5.00000000E-01);
    _TMP1 = floor(_x0084);
    _tc0080 = _TMP1 + vec2( 5.00000000E-01, 5.00000000E-01);
    _pt20086 = (_tc0080 - vec2( 1.00000000E+00, 0.00000000E+00)) - vec2( 0.00000000E+00, 1.00000000E+00);
    _v0086 = _pt20086 - _pc0080;
    _TMP52 = dot(_v0086, _v0086);
    _TMP60 = inversesqrt(_TMP52);
    _TMP85 = 1.00000000E+00/_TMP60;
    _pt20094 = _tc0080 - vec2( 0.00000000E+00, 1.00000000E+00);
    _v0094 = _pt20094 - _pc0080;
    _TMP52 = dot(_v0094, _v0094);
    _TMP60 = inversesqrt(_TMP52);
    _TMP93 = 1.00000000E+00/_TMP60;
    _pt20102 = (_tc0080 + vec2( 1.00000000E+00, 0.00000000E+00)) - vec2( 0.00000000E+00, 1.00000000E+00);
    _v0102 = _pt20102 - _pc0080;
    _TMP52 = dot(_v0102, _v0102);
    _TMP60 = inversesqrt(_TMP52);
    _TMP101 = 1.00000000E+00/_TMP60;
    _pt20110 = (_tc0080 + vec2( 2.00000000E+00, 0.00000000E+00)) - vec2( 0.00000000E+00, 1.00000000E+00);
    _v0110 = _pt20110 - _pc0080;
    _TMP52 = dot(_v0110, _v0110);
    _TMP60 = inversesqrt(_TMP52);
    _TMP109 = 1.00000000E+00/_TMP60;
    _x0118 = vec4(_TMP85, _TMP93, _TMP101, _TMP109);
    _x0120 = _x0118*(_LANCZOS2_WINDOW_SINC*3.14159274E+00);
    _TMP61 = sin(_x0120.x);
    _TMP62 = sin(_x0120.y);
    _TMP63 = sin(_x0120.z);
    _TMP64 = sin(_x0120.w);
    _TMP53 = vec4(_TMP61, _TMP62, _TMP63, _TMP64);
    _x0130 = _x0118*(_LANCZOS2_SINC*3.14159274E+00);
    _TMP61 = sin(_x0130.x);
    _TMP62 = sin(_x0130.y);
    _TMP63 = sin(_x0130.z);
    _TMP64 = sin(_x0130.w);
    _TMP54 = vec4(_TMP61, _TMP62, _TMP63, _TMP64);
    _res0118 = vec4(_x0118.x == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP53*_TMP54)/(_x0118*_x0118)).x, _x0118.y == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP53*_TMP54)/(_x0118*_x0118)).y, _x0118.z == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP53*_TMP54)/(_x0118*_x0118)).z, _x0118.w == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP53*_TMP54)/(_x0118*_x0118)).w);
    _pt20140 = _tc0080 - vec2( 1.00000000E+00, 0.00000000E+00);
    _v0140 = _pt20140 - _pc0080;
    _TMP52 = dot(_v0140, _v0140);
    _TMP60 = inversesqrt(_TMP52);
    _TMP139 = 1.00000000E+00/_TMP60;
    _v0148 = _tc0080 - _pc0080;
    _TMP52 = dot(_v0148, _v0148);
    _TMP60 = inversesqrt(_TMP52);
    _TMP147 = 1.00000000E+00/_TMP60;
    _pt20156 = _tc0080 + vec2( 1.00000000E+00, 0.00000000E+00);
    _v0156 = _pt20156 - _pc0080;
    _TMP52 = dot(_v0156, _v0156);
    _TMP60 = inversesqrt(_TMP52);
    _TMP155 = 1.00000000E+00/_TMP60;
    _pt20164 = _tc0080 + vec2( 2.00000000E+00, 0.00000000E+00);
    _v0164 = _pt20164 - _pc0080;
    _TMP52 = dot(_v0164, _v0164);
    _TMP60 = inversesqrt(_TMP52);
    _TMP163 = 1.00000000E+00/_TMP60;
    _x0172 = vec4(_TMP139, _TMP147, _TMP155, _TMP163);
    _x0174 = _x0172*(_LANCZOS2_WINDOW_SINC*3.14159274E+00);
    _TMP61 = sin(_x0174.x);
    _TMP62 = sin(_x0174.y);
    _TMP63 = sin(_x0174.z);
    _TMP64 = sin(_x0174.w);
    _TMP53 = vec4(_TMP61, _TMP62, _TMP63, _TMP64);
    _x0184 = _x0172*(_LANCZOS2_SINC*3.14159274E+00);
    _TMP61 = sin(_x0184.x);
    _TMP62 = sin(_x0184.y);
    _TMP63 = sin(_x0184.z);
    _TMP64 = sin(_x0184.w);
    _TMP54 = vec4(_TMP61, _TMP62, _TMP63, _TMP64);
    _res0172 = vec4(_x0172.x == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP53*_TMP54)/(_x0172*_x0172)).x, _x0172.y == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP53*_TMP54)/(_x0172*_x0172)).y, _x0172.z == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP53*_TMP54)/(_x0172*_x0172)).z, _x0172.w == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP53*_TMP54)/(_x0172*_x0172)).w);
    _pt20194 = (_tc0080 - vec2( 1.00000000E+00, 0.00000000E+00)) + vec2( 0.00000000E+00, 1.00000000E+00);
    _v0194 = _pt20194 - _pc0080;
    _TMP52 = dot(_v0194, _v0194);
    _TMP60 = inversesqrt(_TMP52);
    _TMP193 = 1.00000000E+00/_TMP60;
    _pt20202 = _tc0080 + vec2( 0.00000000E+00, 1.00000000E+00);
    _v0202 = _pt20202 - _pc0080;
    _TMP52 = dot(_v0202, _v0202);
    _TMP60 = inversesqrt(_TMP52);
    _TMP201 = 1.00000000E+00/_TMP60;
    _pt20210 = _tc0080 + vec2( 1.00000000E+00, 0.00000000E+00) + vec2( 0.00000000E+00, 1.00000000E+00);
    _v0210 = _pt20210 - _pc0080;
    _TMP52 = dot(_v0210, _v0210);
    _TMP60 = inversesqrt(_TMP52);
    _TMP209 = 1.00000000E+00/_TMP60;
    _pt20218 = _tc0080 + vec2( 2.00000000E+00, 0.00000000E+00) + vec2( 0.00000000E+00, 1.00000000E+00);
    _v0218 = _pt20218 - _pc0080;
    _TMP52 = dot(_v0218, _v0218);
    _TMP60 = inversesqrt(_TMP52);
    _TMP217 = 1.00000000E+00/_TMP60;
    _x0226 = vec4(_TMP193, _TMP201, _TMP209, _TMP217);
    _x0228 = _x0226*(_LANCZOS2_WINDOW_SINC*3.14159274E+00);
    _TMP61 = sin(_x0228.x);
    _TMP62 = sin(_x0228.y);
    _TMP63 = sin(_x0228.z);
    _TMP64 = sin(_x0228.w);
    _TMP53 = vec4(_TMP61, _TMP62, _TMP63, _TMP64);
    _x0238 = _x0226*(_LANCZOS2_SINC*3.14159274E+00);
    _TMP61 = sin(_x0238.x);
    _TMP62 = sin(_x0238.y);
    _TMP63 = sin(_x0238.z);
    _TMP64 = sin(_x0238.w);
    _TMP54 = vec4(_TMP61, _TMP62, _TMP63, _TMP64);
    _res0226 = vec4(_x0226.x == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP53*_TMP54)/(_x0226*_x0226)).x, _x0226.y == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP53*_TMP54)/(_x0226*_x0226)).y, _x0226.z == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP53*_TMP54)/(_x0226*_x0226)).z, _x0226.w == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP53*_TMP54)/(_x0226*_x0226)).w);
    _pt20248 = (_tc0080 - vec2( 1.00000000E+00, 0.00000000E+00)) + vec2( 0.00000000E+00, 2.00000000E+00);
    _v0248 = _pt20248 - _pc0080;
    _TMP52 = dot(_v0248, _v0248);
    _TMP60 = inversesqrt(_TMP52);
    _TMP247 = 1.00000000E+00/_TMP60;
    _pt20256 = _tc0080 + vec2( 0.00000000E+00, 2.00000000E+00);
    _v0256 = _pt20256 - _pc0080;
    _TMP52 = dot(_v0256, _v0256);
    _TMP60 = inversesqrt(_TMP52);
    _TMP255 = 1.00000000E+00/_TMP60;
    _pt20264 = _tc0080 + vec2( 1.00000000E+00, 0.00000000E+00) + vec2( 0.00000000E+00, 2.00000000E+00);
    _v0264 = _pt20264 - _pc0080;
    _TMP52 = dot(_v0264, _v0264);
    _TMP60 = inversesqrt(_TMP52);
    _TMP263 = 1.00000000E+00/_TMP60;
    _pt20272 = _tc0080 + vec2( 2.00000000E+00, 0.00000000E+00) + vec2( 0.00000000E+00, 2.00000000E+00);
    _v0272 = _pt20272 - _pc0080;
    _TMP52 = dot(_v0272, _v0272);
    _TMP60 = inversesqrt(_TMP52);
    _TMP271 = 1.00000000E+00/_TMP60;
    _x0280 = vec4(_TMP247, _TMP255, _TMP263, _TMP271);
    _x0282 = _x0280*(_LANCZOS2_WINDOW_SINC*3.14159274E+00);
    _TMP61 = sin(_x0282.x);
    _TMP62 = sin(_x0282.y);
    _TMP63 = sin(_x0282.z);
    _TMP64 = sin(_x0282.w);
    _TMP53 = vec4(_TMP61, _TMP62, _TMP63, _TMP64);
    _x0292 = _x0280*(_LANCZOS2_SINC*3.14159274E+00);
    _TMP61 = sin(_x0292.x);
    _TMP62 = sin(_x0292.y);
    _TMP63 = sin(_x0292.z);
    _TMP64 = sin(_x0292.w);
    _TMP54 = vec4(_TMP61, _TMP62, _TMP63, _TMP64);
    _res0280 = vec4(_x0280.x == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP53*_TMP54)/(_x0280*_x0280)).x, _x0280.y == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP53*_TMP54)/(_x0280*_x0280)).y, _x0280.z == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP53*_TMP54)/(_x0280*_x0280)).z, _x0280.w == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP53*_TMP54)/(_x0280*_x0280)).w);
    _dx0080 = (vec2( 1.00000000E+00, 0.00000000E+00)*_LANCZOS2_RES)/_IN1._texture_size1;
    _dy0080 = (vec2( 0.00000000E+00, 1.00000000E+00)*_LANCZOS2_RES)/_IN1._texture_size1;
    _tc0080 = (_tc0080*_LANCZOS2_RES)/_IN1._texture_size1;
    _c0302 = (_tc0080 - _dx0080) - _dy0080;
    _TMP18 = texture2D(_decal, _c0302);
    _c0304 = _tc0080 - _dy0080;
    _TMP19 = texture2D(_decal, _c0304);
    _c0306 = (_tc0080 + _dx0080) - _dy0080;
    _TMP20 = texture2D(_decal, _c0306);
    _c0308 = (_tc0080 + 2.00000000E+00*_dx0080) - _dy0080;
    _TMP21 = texture2D(_decal, _c0308);
    _c0310 = _tc0080 - _dx0080;
    _TMP22 = texture2D(_decal, _c0310);
    _TMP23 = texture2D(_decal, _tc0080);
    _c0314 = _tc0080 + _dx0080;
    _TMP24 = texture2D(_decal, _c0314);
    _c0316 = _tc0080 + 2.00000000E+00*_dx0080;
    _TMP25 = texture2D(_decal, _c0316);
    _c0318 = (_tc0080 - _dx0080) + _dy0080;
    _TMP26 = texture2D(_decal, _c0318);
    _c0320 = _tc0080 + _dy0080;
    _TMP27 = texture2D(_decal, _c0320);
    _c0322 = _tc0080 + _dx0080 + _dy0080;
    _TMP28 = texture2D(_decal, _c0322);
    _c0324 = _tc0080 + 2.00000000E+00*_dx0080 + _dy0080;
    _TMP29 = texture2D(_decal, _c0324);
    _c0326 = (_tc0080 - _dx0080) + 2.00000000E+00*_dy0080;
    _TMP30 = texture2D(_decal, _c0326);
    _c0328 = _tc0080 + 2.00000000E+00*_dy0080;
    _TMP31 = texture2D(_decal, _c0328);
    _c0330 = _tc0080 + _dx0080 + 2.00000000E+00*_dy0080;
    _TMP32 = texture2D(_decal, _c0330);
    _c0332 = _tc0080 + 2.00000000E+00*_dx0080 + 2.00000000E+00*_dy0080;
    _TMP33 = texture2D(_decal, _c0332);
    _TMP34 = texture2D(_decal, gl_TexCoord[0].xy);
    _c0336 = _tex0080 + _dx0080 + 2.50000000E-01*_dx0080 + 2.50000000E-01*_dy0080;
    _TMP36 = texture2D(_decal, _c0336);
    _c0338 = (_tex0080 + _dx0080 + 2.50000000E-01*_dx0080) - 2.50000000E-01*_dy0080;
    _TMP37 = texture2D(_decal, _c0338);
    _c0340 = ((_tex0080 + _dx0080) - 2.50000000E-01*_dx0080) - 2.50000000E-01*_dy0080;
    _TMP38 = texture2D(_decal, _c0340);
    _c0342 = ((_tex0080 + _dx0080) - 2.50000000E-01*_dx0080) + 2.50000000E-01*_dy0080;
    _TMP39 = texture2D(_decal, _c0342);
    _c0344 = _tex0080 + 2.50000000E-01*_dx0080 + 2.50000000E-01*_dy0080 + _dy0080;
    _TMP40 = texture2D(_decal, _c0344);
    _c0346 = ((_tex0080 + 2.50000000E-01*_dx0080) - 2.50000000E-01*_dy0080) + _dy0080;
    _TMP41 = texture2D(_decal, _c0346);
    _c0348 = ((_tex0080 - 2.50000000E-01*_dx0080) - 2.50000000E-01*_dy0080) + _dy0080;
    _TMP42 = texture2D(_decal, _c0348);
    _c0350 = (_tex0080 - 2.50000000E-01*_dx0080) + 2.50000000E-01*_dy0080 + _dy0080;
    _TMP43 = texture2D(_decal, _c0350);
    _r0354.x = dot(_TMP36.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0354.y = dot(_TMP37.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0354.z = dot(_TMP38.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0354.w = dot(_TMP39.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0366.x = dot(_TMP40.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0366.y = dot(_TMP41.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0366.z = dot(_TMP42.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0366.w = dot(_TMP43.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _a0376 = bvec3(_r0354.x == _r0354.y, _r0354.y == _r0354.z, _r0354.z == _r0354.w);
    _TMP44 = _a0376.x && _a0376.y && _a0376.z;
    _a0378 = bvec3(_r0366.x == _r0366.y, _r0366.y == _r0366.z, _r0366.z == _r0366.w);
    _TMP45 = _a0378.x && _a0378.y && _a0378.z;
    _block_3d0080 = _TMP44 && _TMP45;
    _TMP55 = min(_TMP27.xyz, _TMP28.xyz);
    _TMP56 = min(_TMP24.xyz, _TMP55);
    _TMP379 = min(_TMP23.xyz, _TMP56);
    _TMP57 = max(_TMP27.xyz, _TMP28.xyz);
    _TMP58 = max(_TMP24.xyz, _TMP57);
    _TMP387 = max(_TMP23.xyz, _TMP58);
    _r0396 = _res0118.x*_TMP18.xyz;
    _r0396 = _r0396 + _res0118.y*_TMP19.xyz;
    _r0396 = _r0396 + _res0118.z*_TMP20.xyz;
    _r0396 = _r0396 + _res0118.w*_TMP21.xyz;
    _r0398 = _res0172.x*_TMP22.xyz;
    _r0398 = _r0398 + _res0172.y*_TMP23.xyz;
    _r0398 = _r0398 + _res0172.z*_TMP24.xyz;
    _r0398 = _r0398 + _res0172.w*_TMP25.xyz;
    _color0080 = _r0396 + _r0398;
    _r0400 = _res0226.x*_TMP26.xyz;
    _r0400 = _r0400 + _res0226.y*_TMP27.xyz;
    _r0400 = _r0400 + _res0226.z*_TMP28.xyz;
    _r0400 = _r0400 + _res0226.w*_TMP29.xyz;
    _color0080 = _color0080 + _r0400;
    _r0402 = _res0280.x*_TMP30.xyz;
    _r0402 = _r0402 + _res0280.y*_TMP31.xyz;
    _r0402 = _r0402 + _res0280.z*_TMP32.xyz;
    _r0402 = _r0402 + _res0280.w*_TMP33.xyz;
    _color0080 = _color0080 + _r0402;
    _r0404.x = dot(_res0118, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _r0404.y = dot(_res0172, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _r0404.z = dot(_res0226, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _r0404.w = dot(_res0280, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP50 = dot(_r0404, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _color0080 = _color0080/_TMP50;
    _TMP59 = min(_TMP387, _color0080);
    _TMP415 = max(_TMP379, _TMP59);
    _color0080 = _color0080 + _LANCZOS2_AR_STRENGTH*(_TMP415 - _color0080);
    if (_block_3d0080) { // if begin
        _TMP51 = _color0080;
    } else {
        _TMP51 = _TMP34.xyz;
    } // end if
    _ret_0 = vec4(_TMP51.x, _TMP51.y, _TMP51.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
