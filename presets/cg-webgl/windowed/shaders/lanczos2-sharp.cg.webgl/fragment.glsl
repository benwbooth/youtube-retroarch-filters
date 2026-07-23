// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/windowed/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: windowed/shaders/lanczos2-sharp.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic LANCZOS2_WINDOW_SINC
//semantic LANCZOS2_SINC
//semantic LANCZOS2_AR_STRENGTH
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
vec3 _TMP45;
float _TMP37;
vec3 _TMP44;
vec3 _TMP43;
vec3 _TMP42;
vec3 _TMP41;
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
vec4 _TMP17;
vec4 _TMP40;
vec4 _TMP39;
float _TMP50;
float _TMP49;
float _TMP48;
float _TMP47;
float _TMP38;
float _TMP46;
vec2 _TMP0;
uniform input _IN1;
vec2 _dx0064;
vec2 _dy0064;
vec2 _pc0064;
vec2 _tc0064;
vec3 _color0064;
vec2 _x0066;
float _TMP67;
vec2 _v0068;
vec2 _pt20068;
float _TMP75;
vec2 _v0076;
vec2 _pt20076;
float _TMP83;
vec2 _v0084;
vec2 _pt20084;
float _TMP91;
vec2 _v0092;
vec2 _pt20092;
vec4 _x0100;
vec4 _res0100;
vec4 _x0102;
vec4 _x0112;
float _TMP121;
vec2 _v0122;
vec2 _pt20122;
float _TMP129;
vec2 _v0130;
float _TMP137;
vec2 _v0138;
vec2 _pt20138;
float _TMP145;
vec2 _v0146;
vec2 _pt20146;
vec4 _x0154;
vec4 _res0154;
vec4 _x0156;
vec4 _x0166;
float _TMP175;
vec2 _v0176;
vec2 _pt20176;
float _TMP183;
vec2 _v0184;
vec2 _pt20184;
float _TMP191;
vec2 _v0192;
vec2 _pt20192;
float _TMP199;
vec2 _v0200;
vec2 _pt20200;
vec4 _x0208;
vec4 _res0208;
vec4 _x0210;
vec4 _x0220;
float _TMP229;
vec2 _v0230;
vec2 _pt20230;
float _TMP237;
vec2 _v0238;
vec2 _pt20238;
float _TMP245;
vec2 _v0246;
vec2 _pt20246;
float _TMP253;
vec2 _v0254;
vec2 _pt20254;
vec4 _x0262;
vec4 _res0262;
vec4 _x0264;
vec4 _x0274;
vec2 _c0284;
vec2 _c0286;
vec2 _c0288;
vec2 _c0290;
vec2 _c0292;
vec2 _c0296;
vec2 _c0298;
vec2 _c0300;
vec2 _c0302;
vec2 _c0304;
vec2 _c0306;
vec2 _c0308;
vec2 _c0310;
vec2 _c0312;
vec2 _c0314;
vec3 _TMP315;
vec3 _TMP323;
vec3 _r0332;
vec3 _r0334;
vec3 _r0336;
vec3 _r0338;
vec4 _r0340;
vec3 _TMP351;
uniform float _LANCZOS2_WINDOW_SINC;
uniform float _LANCZOS2_SINC;
uniform float _LANCZOS2_AR_STRENGTH;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _pc0064 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _x0066 = _pc0064 - vec2( 5.00000000E-01, 5.00000000E-01);
    _TMP0 = floor(_x0066);
    _tc0064 = _TMP0 + vec2( 5.00000000E-01, 5.00000000E-01);
    _pt20068 = (_tc0064 - vec2( 1.00000000E+00, 0.00000000E+00)) - vec2( 0.00000000E+00, 1.00000000E+00);
    _v0068 = _pt20068 - _pc0064;
    _TMP38 = dot(_v0068, _v0068);
    _TMP46 = inversesqrt(_TMP38);
    _TMP67 = 1.00000000E+00/_TMP46;
    _pt20076 = _tc0064 - vec2( 0.00000000E+00, 1.00000000E+00);
    _v0076 = _pt20076 - _pc0064;
    _TMP38 = dot(_v0076, _v0076);
    _TMP46 = inversesqrt(_TMP38);
    _TMP75 = 1.00000000E+00/_TMP46;
    _pt20084 = (_tc0064 + vec2( 1.00000000E+00, 0.00000000E+00)) - vec2( 0.00000000E+00, 1.00000000E+00);
    _v0084 = _pt20084 - _pc0064;
    _TMP38 = dot(_v0084, _v0084);
    _TMP46 = inversesqrt(_TMP38);
    _TMP83 = 1.00000000E+00/_TMP46;
    _pt20092 = (_tc0064 + vec2( 2.00000000E+00, 0.00000000E+00)) - vec2( 0.00000000E+00, 1.00000000E+00);
    _v0092 = _pt20092 - _pc0064;
    _TMP38 = dot(_v0092, _v0092);
    _TMP46 = inversesqrt(_TMP38);
    _TMP91 = 1.00000000E+00/_TMP46;
    _x0100 = vec4(_TMP67, _TMP75, _TMP83, _TMP91);
    _x0102 = _x0100*(_LANCZOS2_WINDOW_SINC*3.14159274E+00);
    _TMP47 = sin(_x0102.x);
    _TMP48 = sin(_x0102.y);
    _TMP49 = sin(_x0102.z);
    _TMP50 = sin(_x0102.w);
    _TMP39 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
    _x0112 = _x0100*(_LANCZOS2_SINC*3.14159274E+00);
    _TMP47 = sin(_x0112.x);
    _TMP48 = sin(_x0112.y);
    _TMP49 = sin(_x0112.z);
    _TMP50 = sin(_x0112.w);
    _TMP40 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
    _res0100 = vec4(_x0100.x == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP39*_TMP40)/(_x0100*_x0100)).x, _x0100.y == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP39*_TMP40)/(_x0100*_x0100)).y, _x0100.z == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP39*_TMP40)/(_x0100*_x0100)).z, _x0100.w == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP39*_TMP40)/(_x0100*_x0100)).w);
    _pt20122 = _tc0064 - vec2( 1.00000000E+00, 0.00000000E+00);
    _v0122 = _pt20122 - _pc0064;
    _TMP38 = dot(_v0122, _v0122);
    _TMP46 = inversesqrt(_TMP38);
    _TMP121 = 1.00000000E+00/_TMP46;
    _v0130 = _tc0064 - _pc0064;
    _TMP38 = dot(_v0130, _v0130);
    _TMP46 = inversesqrt(_TMP38);
    _TMP129 = 1.00000000E+00/_TMP46;
    _pt20138 = _tc0064 + vec2( 1.00000000E+00, 0.00000000E+00);
    _v0138 = _pt20138 - _pc0064;
    _TMP38 = dot(_v0138, _v0138);
    _TMP46 = inversesqrt(_TMP38);
    _TMP137 = 1.00000000E+00/_TMP46;
    _pt20146 = _tc0064 + vec2( 2.00000000E+00, 0.00000000E+00);
    _v0146 = _pt20146 - _pc0064;
    _TMP38 = dot(_v0146, _v0146);
    _TMP46 = inversesqrt(_TMP38);
    _TMP145 = 1.00000000E+00/_TMP46;
    _x0154 = vec4(_TMP121, _TMP129, _TMP137, _TMP145);
    _x0156 = _x0154*(_LANCZOS2_WINDOW_SINC*3.14159274E+00);
    _TMP47 = sin(_x0156.x);
    _TMP48 = sin(_x0156.y);
    _TMP49 = sin(_x0156.z);
    _TMP50 = sin(_x0156.w);
    _TMP39 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
    _x0166 = _x0154*(_LANCZOS2_SINC*3.14159274E+00);
    _TMP47 = sin(_x0166.x);
    _TMP48 = sin(_x0166.y);
    _TMP49 = sin(_x0166.z);
    _TMP50 = sin(_x0166.w);
    _TMP40 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
    _res0154 = vec4(_x0154.x == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP39*_TMP40)/(_x0154*_x0154)).x, _x0154.y == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP39*_TMP40)/(_x0154*_x0154)).y, _x0154.z == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP39*_TMP40)/(_x0154*_x0154)).z, _x0154.w == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP39*_TMP40)/(_x0154*_x0154)).w);
    _pt20176 = (_tc0064 - vec2( 1.00000000E+00, 0.00000000E+00)) + vec2( 0.00000000E+00, 1.00000000E+00);
    _v0176 = _pt20176 - _pc0064;
    _TMP38 = dot(_v0176, _v0176);
    _TMP46 = inversesqrt(_TMP38);
    _TMP175 = 1.00000000E+00/_TMP46;
    _pt20184 = _tc0064 + vec2( 0.00000000E+00, 1.00000000E+00);
    _v0184 = _pt20184 - _pc0064;
    _TMP38 = dot(_v0184, _v0184);
    _TMP46 = inversesqrt(_TMP38);
    _TMP183 = 1.00000000E+00/_TMP46;
    _pt20192 = _tc0064 + vec2( 1.00000000E+00, 0.00000000E+00) + vec2( 0.00000000E+00, 1.00000000E+00);
    _v0192 = _pt20192 - _pc0064;
    _TMP38 = dot(_v0192, _v0192);
    _TMP46 = inversesqrt(_TMP38);
    _TMP191 = 1.00000000E+00/_TMP46;
    _pt20200 = _tc0064 + vec2( 2.00000000E+00, 0.00000000E+00) + vec2( 0.00000000E+00, 1.00000000E+00);
    _v0200 = _pt20200 - _pc0064;
    _TMP38 = dot(_v0200, _v0200);
    _TMP46 = inversesqrt(_TMP38);
    _TMP199 = 1.00000000E+00/_TMP46;
    _x0208 = vec4(_TMP175, _TMP183, _TMP191, _TMP199);
    _x0210 = _x0208*(_LANCZOS2_WINDOW_SINC*3.14159274E+00);
    _TMP47 = sin(_x0210.x);
    _TMP48 = sin(_x0210.y);
    _TMP49 = sin(_x0210.z);
    _TMP50 = sin(_x0210.w);
    _TMP39 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
    _x0220 = _x0208*(_LANCZOS2_SINC*3.14159274E+00);
    _TMP47 = sin(_x0220.x);
    _TMP48 = sin(_x0220.y);
    _TMP49 = sin(_x0220.z);
    _TMP50 = sin(_x0220.w);
    _TMP40 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
    _res0208 = vec4(_x0208.x == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP39*_TMP40)/(_x0208*_x0208)).x, _x0208.y == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP39*_TMP40)/(_x0208*_x0208)).y, _x0208.z == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP39*_TMP40)/(_x0208*_x0208)).z, _x0208.w == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP39*_TMP40)/(_x0208*_x0208)).w);
    _pt20230 = (_tc0064 - vec2( 1.00000000E+00, 0.00000000E+00)) + vec2( 0.00000000E+00, 2.00000000E+00);
    _v0230 = _pt20230 - _pc0064;
    _TMP38 = dot(_v0230, _v0230);
    _TMP46 = inversesqrt(_TMP38);
    _TMP229 = 1.00000000E+00/_TMP46;
    _pt20238 = _tc0064 + vec2( 0.00000000E+00, 2.00000000E+00);
    _v0238 = _pt20238 - _pc0064;
    _TMP38 = dot(_v0238, _v0238);
    _TMP46 = inversesqrt(_TMP38);
    _TMP237 = 1.00000000E+00/_TMP46;
    _pt20246 = _tc0064 + vec2( 1.00000000E+00, 0.00000000E+00) + vec2( 0.00000000E+00, 2.00000000E+00);
    _v0246 = _pt20246 - _pc0064;
    _TMP38 = dot(_v0246, _v0246);
    _TMP46 = inversesqrt(_TMP38);
    _TMP245 = 1.00000000E+00/_TMP46;
    _pt20254 = _tc0064 + vec2( 2.00000000E+00, 0.00000000E+00) + vec2( 0.00000000E+00, 2.00000000E+00);
    _v0254 = _pt20254 - _pc0064;
    _TMP38 = dot(_v0254, _v0254);
    _TMP46 = inversesqrt(_TMP38);
    _TMP253 = 1.00000000E+00/_TMP46;
    _x0262 = vec4(_TMP229, _TMP237, _TMP245, _TMP253);
    _x0264 = _x0262*(_LANCZOS2_WINDOW_SINC*3.14159274E+00);
    _TMP47 = sin(_x0264.x);
    _TMP48 = sin(_x0264.y);
    _TMP49 = sin(_x0264.z);
    _TMP50 = sin(_x0264.w);
    _TMP39 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
    _x0274 = _x0262*(_LANCZOS2_SINC*3.14159274E+00);
    _TMP47 = sin(_x0274.x);
    _TMP48 = sin(_x0274.y);
    _TMP49 = sin(_x0274.z);
    _TMP50 = sin(_x0274.w);
    _TMP40 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
    _res0262 = vec4(_x0262.x == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP39*_TMP40)/(_x0262*_x0262)).x, _x0262.y == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP39*_TMP40)/(_x0262*_x0262)).y, _x0262.z == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP39*_TMP40)/(_x0262*_x0262)).z, _x0262.w == 0.00000000E+00 ? _LANCZOS2_WINDOW_SINC*3.14159274E+00*_LANCZOS2_SINC*3.14159274E+00 : ((_TMP39*_TMP40)/(_x0262*_x0262)).w);
    _dx0064 = vec2( 1.00000000E+00, 0.00000000E+00)/_IN1._texture_size1;
    _dy0064 = vec2( 0.00000000E+00, 1.00000000E+00)/_IN1._texture_size1;
    _tc0064 = _tc0064/_IN1._texture_size1;
    _c0284 = (_tc0064 - _dx0064) - _dy0064;
    _TMP17 = texture2D(_decal, _c0284);
    _c0286 = _tc0064 - _dy0064;
    _TMP18 = texture2D(_decal, _c0286);
    _c0288 = (_tc0064 + _dx0064) - _dy0064;
    _TMP19 = texture2D(_decal, _c0288);
    _c0290 = (_tc0064 + 2.00000000E+00*_dx0064) - _dy0064;
    _TMP20 = texture2D(_decal, _c0290);
    _c0292 = _tc0064 - _dx0064;
    _TMP21 = texture2D(_decal, _c0292);
    _TMP22 = texture2D(_decal, _tc0064);
    _c0296 = _tc0064 + _dx0064;
    _TMP23 = texture2D(_decal, _c0296);
    _c0298 = _tc0064 + 2.00000000E+00*_dx0064;
    _TMP24 = texture2D(_decal, _c0298);
    _c0300 = (_tc0064 - _dx0064) + _dy0064;
    _TMP25 = texture2D(_decal, _c0300);
    _c0302 = _tc0064 + _dy0064;
    _TMP26 = texture2D(_decal, _c0302);
    _c0304 = _tc0064 + _dx0064 + _dy0064;
    _TMP27 = texture2D(_decal, _c0304);
    _c0306 = _tc0064 + 2.00000000E+00*_dx0064 + _dy0064;
    _TMP28 = texture2D(_decal, _c0306);
    _c0308 = (_tc0064 - _dx0064) + 2.00000000E+00*_dy0064;
    _TMP29 = texture2D(_decal, _c0308);
    _c0310 = _tc0064 + 2.00000000E+00*_dy0064;
    _TMP30 = texture2D(_decal, _c0310);
    _c0312 = _tc0064 + _dx0064 + 2.00000000E+00*_dy0064;
    _TMP31 = texture2D(_decal, _c0312);
    _c0314 = _tc0064 + 2.00000000E+00*_dx0064 + 2.00000000E+00*_dy0064;
    _TMP32 = texture2D(_decal, _c0314);
    _TMP41 = min(_TMP26.xyz, _TMP27.xyz);
    _TMP42 = min(_TMP23.xyz, _TMP41);
    _TMP315 = min(_TMP22.xyz, _TMP42);
    _TMP43 = max(_TMP26.xyz, _TMP27.xyz);
    _TMP44 = max(_TMP23.xyz, _TMP43);
    _TMP323 = max(_TMP22.xyz, _TMP44);
    _r0332 = _res0100.x*_TMP17.xyz;
    _r0332 = _r0332 + _res0100.y*_TMP18.xyz;
    _r0332 = _r0332 + _res0100.z*_TMP19.xyz;
    _r0332 = _r0332 + _res0100.w*_TMP20.xyz;
    _r0334 = _res0154.x*_TMP21.xyz;
    _r0334 = _r0334 + _res0154.y*_TMP22.xyz;
    _r0334 = _r0334 + _res0154.z*_TMP23.xyz;
    _r0334 = _r0334 + _res0154.w*_TMP24.xyz;
    _color0064 = _r0332 + _r0334;
    _r0336 = _res0208.x*_TMP25.xyz;
    _r0336 = _r0336 + _res0208.y*_TMP26.xyz;
    _r0336 = _r0336 + _res0208.z*_TMP27.xyz;
    _r0336 = _r0336 + _res0208.w*_TMP28.xyz;
    _color0064 = _color0064 + _r0336;
    _r0338 = _res0262.x*_TMP29.xyz;
    _r0338 = _r0338 + _res0262.y*_TMP30.xyz;
    _r0338 = _r0338 + _res0262.z*_TMP31.xyz;
    _r0338 = _r0338 + _res0262.w*_TMP32.xyz;
    _color0064 = _color0064 + _r0338;
    _r0340.x = dot(_res0100, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _r0340.y = dot(_res0154, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _r0340.z = dot(_res0208, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _r0340.w = dot(_res0262, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP37 = dot(_r0340, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _color0064 = _color0064/_TMP37;
    _TMP45 = min(_TMP323, _color0064);
    _TMP351 = max(_TMP315, _TMP45);
    _color0064 = _color0064 + _LANCZOS2_AR_STRENGTH*(_TMP351 - _color0064);
    _ret_0 = vec4(_color0064.x, _color0064.y, _color0064.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
