// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/super-xbr -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/super-xbr/super-2xbr-3d-pass2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.PASSPREV3
//semantic main_fragment.IN
//semantic XBR_EDGE_STR
//semantic XBR_WEIGHT
//semantic XBR_EDGE_SHP
//semantic XBR_TEXTURE_SHP
//semantic XBR_ANTI_RINGING
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 1 : 1
//var float2 PASSPREV3.tex_coord : $vin. :  : 2 : 0
//var float2 PASSPREV3.texture_size :  :  : 2 : 0
//var sampler2D PASSPREV3.texture :  : _PASSPREV3 : 2 : 1
//var float2 IN.video_size :  :  : 3 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 3 : 1
//var float2 IN.output_size :  :  : 3 : 0
//var float IN.frame_count :  :  : 3 : 0
//var float IN.frame_direction :  :  : 3 : 0
//var float IN.frame_rotation :  :  : 3 : 0
//var float XBR_EDGE_STR :  : _XBR_EDGE_STR : -1 : 1
//var float XBR_WEIGHT :  : _XBR_WEIGHT : -1 : 1
//var float XBR_ANTI_RINGING :  : _XBR_ANTI_RINGING : -1 : 1
//var float4 VAR.color : $vin.COLOR :  : 0 : 0
//var float2 VAR.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VAR.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VAR.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VAR.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VAR.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float2 PASSPREV3.tex_coord : $vin. :  : 2 : 0
//var float2 PASSPREV3.texture_size :  :  : 2 : 0
//var sampler2D PASSPREV3.texture :  : _PASSPREV3 : 2 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct prev {
    vec2 _tex_coord;
    vec2 _texture_size;
    sampler2D _texture;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec4 _color2;
    vec2 _texCoord;
    vec4 _t1;
    vec4 _t2;
    vec4 _t3;
    vec4 _t4;
};

vec4 _ret_0;
vec3 _TMP54;
vec3 _TMP79;
vec3 _TMP53;
float _TMP52;
vec3 _TMP78;
vec3 _TMP77;
vec3 _TMP50;
float _TMP49;
vec3 _TMP76;
vec3 _TMP75;
vec3 _TMP47;
vec3 _TMP45;
float _TMP46;
float _TMP44;
float _TMP32;
float _TMP80;
float _TMP31;
float _TMP30;
float _TMP29;
float _TMP28;
bool _TMP27;
bool _TMP26;
vec4 _TMP25;
vec4 _TMP24;
vec4 _TMP23;
vec4 _TMP22;
vec4 _TMP21;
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
vec2 _TMP0;
uniform sampler2D _s01;
uniform prev _PASSPREV31;
uniform input _IN1;
vec2 _x0097;
vec2 _c0133;
vec2 _c0135;
vec2 _c0137;
vec2 _c0139;
vec2 _c0141;
vec2 _c0143;
vec2 _c0145;
vec2 _c0147;
vec4 _r0151;
vec4 _r0163;
bvec3 _a0173;
bvec3 _a0175;
float _TMP176;
float _TMP180;
float _TMP184;
float _TMP188;
float _TMP192;
float _TMP196;
float _TMP200;
float _TMP204;
float _TMP208;
float _TMP212;
float _TMP216;
float _TMP220;
float _TMP224;
float _TMP228;
float _TMP232;
float _TMP236;
float _TMP242;
float _a0245;
float _TMP246;
float _a0249;
float _TMP250;
float _a0253;
float _TMP254;
float _a0257;
float _TMP266;
float _a0269;
float _TMP270;
float _a0273;
float _TMP274;
float _a0277;
float _TMP278;
float _a0281;
float _TMP282;
float _a0285;
float _TMP286;
float _a0289;
float _TMP290;
float _a0293;
float _TMP296;
float _a0299;
float _TMP300;
float _a0303;
float _TMP304;
float _a0307;
float _TMP308;
float _a0311;
float _TMP320;
float _a0323;
float _TMP324;
float _a0327;
float _TMP328;
float _a0331;
float _TMP332;
float _a0335;
float _TMP336;
float _a0339;
float _TMP340;
float _a0343;
float _TMP344;
float _a0347;
float _TMP350;
float _a0353;
float _TMP354;
float _a0357;
float _TMP358;
float _a0361;
float _TMP362;
float _a0365;
float _TMP366;
float _a0369;
float _TMP370;
float _a0373;
float _TMP376;
float _a0379;
float _TMP380;
float _a0383;
float _TMP384;
float _a0387;
float _TMP388;
float _a0391;
float _TMP392;
float _a0395;
float _TMP396;
float _a0399;
float _x0405;
float _TMP406;
vec3 _r0413;
vec3 _r0415;
vec3 _r0417;
vec3 _r0419;
float _t0495;
vec3 _TMP496;
vec3 _a0507;
vec3 _b0507;
vec3 _TMP508;
vec3 _a0519;
vec3 _b0519;
vec3 _TMP520;
uniform float _XBR_EDGE_STR;
uniform float _XBR_WEIGHT;
uniform float _XBR_ANTI_RINGING;
uniform sampler2D _PASSPREV3;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _tex;
    vec2 _g1;
    vec2 _g2;
    bool _block_3d;
    float _d_edge;
    float _hv_edge;
    float _limits;
    float _edge_strength;
    vec4 _w1;
    vec4 _w2;
    vec3 _color1;
    vec3 _min_sample;
    vec3 _max_sample;
    vec3 _TMP91[4];
    vec3 _TMP92[4];

    _x0097 = (gl_TexCoord[0].xy*_IN1._texture_size1)/2.00000000E+00;
    _TMP0 = floor(_x0097);
    _tex = ((_TMP0 + vec2( 5.00000000E-01, 5.00000000E-01))*2.00000000E+00)/_IN1._texture_size1;
    _g1 = vec2(2.00000000E+00/_IN1._texture_size1.x, 0.00000000E+00);
    _g2 = vec2(0.00000000E+00, 2.00000000E+00/_IN1._texture_size1.y);
    _TMP1 = texture2D(_s01, gl_TexCoord[1].xy);
    _TMP2 = texture2D(_s01, gl_TexCoord[1].zy);
    _TMP3 = texture2D(_s01, gl_TexCoord[1].xw);
    _TMP4 = texture2D(_s01, gl_TexCoord[1].zw);
    _TMP5 = texture2D(_s01, gl_TexCoord[2].xy);
    _TMP6 = texture2D(_s01, gl_TexCoord[2].zy);
    _TMP7 = texture2D(_s01, gl_TexCoord[2].xw);
    _TMP8 = texture2D(_s01, gl_TexCoord[2].zw);
    _TMP9 = texture2D(_s01, gl_TexCoord[3].xy);
    _TMP10 = texture2D(_s01, gl_TexCoord[3].zy);
    _TMP11 = texture2D(_s01, gl_TexCoord[3].xw);
    _TMP12 = texture2D(_s01, gl_TexCoord[3].zw);
    _TMP13 = texture2D(_s01, gl_TexCoord[4].xy);
    _TMP14 = texture2D(_s01, gl_TexCoord[4].zy);
    _TMP15 = texture2D(_s01, gl_TexCoord[4].xw);
    _TMP16 = texture2D(_s01, gl_TexCoord[4].zw);
    _TMP17 = texture2D(_s01, gl_TexCoord[0].xy);
    _c0133 = _tex + _g1 + 2.50000000E-01*_g1 + 2.50000000E-01*_g2;
    _TMP18 = texture2D(_PASSPREV3, _c0133);
    _c0135 = (_tex + _g1 + 2.50000000E-01*_g1) - 2.50000000E-01*_g2;
    _TMP19 = texture2D(_PASSPREV3, _c0135);
    _c0137 = ((_tex + _g1) - 2.50000000E-01*_g1) - 2.50000000E-01*_g2;
    _TMP20 = texture2D(_PASSPREV3, _c0137);
    _c0139 = ((_tex + _g1) - 2.50000000E-01*_g1) + 2.50000000E-01*_g2;
    _TMP21 = texture2D(_PASSPREV3, _c0139);
    _c0141 = _tex + 2.50000000E-01*_g1 + 2.50000000E-01*_g2 + _g2;
    _TMP22 = texture2D(_PASSPREV3, _c0141);
    _c0143 = ((_tex + 2.50000000E-01*_g1) - 2.50000000E-01*_g2) + _g2;
    _TMP23 = texture2D(_PASSPREV3, _c0143);
    _c0145 = ((_tex - 2.50000000E-01*_g1) - 2.50000000E-01*_g2) + _g2;
    _TMP24 = texture2D(_PASSPREV3, _c0145);
    _c0147 = (_tex - 2.50000000E-01*_g1) + 2.50000000E-01*_g2 + _g2;
    _TMP25 = texture2D(_PASSPREV3, _c0147);
    _r0151.x = dot(_TMP18.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0151.y = dot(_TMP19.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0151.z = dot(_TMP20.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0151.w = dot(_TMP21.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0163.x = dot(_TMP22.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0163.y = dot(_TMP23.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0163.z = dot(_TMP24.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0163.w = dot(_TMP25.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _a0173 = bvec3(_r0151.x == _r0151.y, _r0151.y == _r0151.z, _r0151.z == _r0151.w);
    _TMP26 = _a0173.x && _a0173.y && _a0173.z;
    _a0175 = bvec3(_r0163.x == _r0163.y, _r0163.y == _r0163.z, _r0163.z == _r0163.w);
    _TMP27 = _a0175.x && _a0175.y && _a0175.z;
    _block_3d = _TMP26 && _TMP27;
    _TMP176 = dot(_TMP5.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP180 = dot(_TMP6.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP184 = dot(_TMP9.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP188 = dot(_TMP13.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP192 = dot(_TMP14.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP196 = dot(_TMP11.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP200 = dot(_TMP15.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP204 = dot(_TMP16.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP208 = dot(_TMP12.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP212 = dot(_TMP1.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP216 = dot(_TMP8.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP220 = dot(_TMP2.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP224 = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP228 = dot(_TMP3.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP232 = dot(_TMP10.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP236 = dot(_TMP4.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _a0245 = _TMP188 - _TMP180;
    _TMP242 = abs(_a0245);
    _a0249 = _TMP188 - _TMP196;
    _TMP246 = abs(_a0249);
    _a0253 = _TMP204 - _TMP224;
    _TMP250 = abs(_a0253);
    _a0257 = _TMP204 - _TMP232;
    _TMP254 = abs(_a0257);
    _a0269 = _TMP200 - _TMP220;
    _TMP266 = abs(_a0269);
    _a0273 = _TMP228 - _TMP192;
    _TMP270 = abs(_a0273);
    _a0277 = _TMP200 - _TMP192;
    _TMP274 = abs(_a0277);
    _a0281 = _TMP196 - _TMP180;
    _TMP278 = abs(_a0281);
    _a0285 = _TMP224 - _TMP232;
    _TMP282 = abs(_a0285);
    _a0289 = _TMP184 - _TMP176;
    _TMP286 = abs(_a0289);
    _a0293 = _TMP216 - _TMP208;
    _TMP290 = abs(_a0293);
    _TMP28 = _TMP242 + _TMP246 + _TMP250 + _TMP254 + 2.00000000E+00*(_TMP266 + _TMP270) + 3.00000000E+00*_TMP274 + -2.00000000E+00*(_TMP278 + _TMP282) + _TMP286 + _TMP290;
    _a0299 = _TMP192 - _TMP208;
    _TMP296 = abs(_a0299);
    _a0303 = _TMP192 - _TMP176;
    _TMP300 = abs(_a0303);
    _a0307 = _TMP200 - _TMP184;
    _TMP304 = abs(_a0307);
    _a0311 = _TMP200 - _TMP216;
    _TMP308 = abs(_a0311);
    _a0323 = _TMP188 - _TMP236;
    _TMP320 = abs(_a0323);
    _a0327 = _TMP212 - _TMP204;
    _TMP324 = abs(_a0327);
    _a0331 = _TMP188 - _TMP204;
    _TMP328 = abs(_a0331);
    _a0335 = _TMP176 - _TMP208;
    _TMP332 = abs(_a0335);
    _a0339 = _TMP184 - _TMP216;
    _TMP336 = abs(_a0339);
    _a0343 = _TMP180 - _TMP232;
    _TMP340 = abs(_a0343);
    _a0347 = _TMP196 - _TMP224;
    _TMP344 = abs(_a0347);
    _TMP29 = _TMP296 + _TMP300 + _TMP304 + _TMP308 + 2.00000000E+00*(_TMP320 + _TMP324) + 3.00000000E+00*_TMP328 + -2.00000000E+00*(_TMP332 + _TMP336) + _TMP340 + _TMP344;
    _d_edge = _TMP28 - _TMP29;
    _a0353 = _TMP192 - _TMP204;
    _TMP350 = abs(_a0353);
    _a0357 = _TMP188 - _TMP200;
    _TMP354 = abs(_a0357);
    _a0361 = _TMP192 - _TMP180;
    _TMP358 = abs(_a0361);
    _a0365 = _TMP204 - _TMP216;
    _TMP362 = abs(_a0365);
    _a0369 = _TMP188 - _TMP176;
    _TMP366 = abs(_a0369);
    _a0373 = _TMP200 - _TMP224;
    _TMP370 = abs(_a0373);
    _TMP30 = 3.00000000E+00*(_TMP350 + _TMP354) + _TMP358 + _TMP362 + _TMP366 + _TMP370;
    _a0379 = _TMP188 - _TMP192;
    _TMP376 = abs(_a0379);
    _a0383 = _TMP200 - _TMP204;
    _TMP380 = abs(_a0383);
    _a0387 = _TMP188 - _TMP184;
    _TMP384 = abs(_a0387);
    _a0391 = _TMP192 - _TMP232;
    _TMP388 = abs(_a0391);
    _a0395 = _TMP200 - _TMP196;
    _TMP392 = abs(_a0395);
    _a0399 = _TMP204 - _TMP208;
    _TMP396 = abs(_a0399);
    _TMP31 = 3.00000000E+00*(_TMP376 + _TMP380) + _TMP384 + _TMP388 + _TMP392 + _TMP396;
    _hv_edge = _TMP30 - _TMP31;
    _limits = _XBR_EDGE_STR + 9.99999997E-07;
    _TMP32 = abs(_d_edge);
    _x0405 = _TMP32/_limits;
    _TMP80 = min(1.00000000E+00, _x0405);
    _TMP406 = max(0.00000000E+00, _TMP80);
    _edge_strength = _TMP406*_TMP406*(3.00000000E+00 - 2.00000000E+00*_TMP406);
    _w1 = vec4(-((_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01), (_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01 + 5.00000000E-01, (_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01 + 5.00000000E-01, -((_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01));
    _w2 = vec4(-(((_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01)/2.00000000E+00), ((_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01)/2.00000000E+00 + 2.50000000E-01, ((_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01)/2.00000000E+00 + 2.50000000E-01, -(((_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01)/2.00000000E+00));
    _r0413 = _w1.x*_TMP3.xyz;
    _r0413 = _r0413 + _w1.y*_TMP15.xyz;
    _r0413 = _r0413 + _w1.z*_TMP14.xyz;
    _r0413 = _r0413 + _w1.w*_TMP2.xyz;
    _r0415 = _w1.x*_TMP1.xyz;
    _r0415 = _r0415 + _w1.y*_TMP13.xyz;
    _r0415 = _r0415 + _w1.z*_TMP16.xyz;
    _r0415 = _r0415 + _w1.w*_TMP4.xyz;
    _TMP92[0] = _TMP9.xyz + _TMP11.xyz;
    _TMP92[1] = _TMP13.xyz + _TMP15.xyz;
    _TMP92[2] = _TMP14.xyz + _TMP16.xyz;
    _TMP92[3] = _TMP10.xyz + _TMP12.xyz;
    _r0417 = _w2.x*_TMP92[0];
    _r0417 = _r0417 + _w2.y*_TMP92[1];
    _r0417 = _r0417 + _w2.z*_TMP92[2];
    _r0417 = _r0417 + _w2.w*_TMP92[3];
    _TMP91[0] = _TMP6.xyz + _TMP5.xyz;
    _TMP91[1] = _TMP14.xyz + _TMP13.xyz;
    _TMP91[2] = _TMP16.xyz + _TMP15.xyz;
    _TMP91[3] = _TMP8.xyz + _TMP7.xyz;
    _r0419 = _w2.x*_TMP91[0];
    _r0419 = _r0419 + _w2.y*_TMP91[1];
    _r0419 = _r0419 + _w2.z*_TMP91[2];
    _r0419 = _r0419 + _w2.w*_TMP91[3];
    _TMP44 = float((_d_edge >= 0.00000000E+00));
    _TMP45 = _r0413 + _TMP44*(_r0415 - _r0413);
    _TMP46 = float((_hv_edge >= 0.00000000E+00));
    _TMP47 = _r0417 + _TMP46*(_r0419 - _r0417);
    _t0495 = 1.00000000E+00 - _edge_strength;
    _color1 = _TMP45 + _t0495*(_TMP47 - _TMP45);
    _TMP75 = min(_TMP15.xyz, _TMP16.xyz);
    _TMP76 = min(_TMP14.xyz, _TMP75);
    _TMP496 = min(_TMP13.xyz, _TMP76);
    _TMP49 = float((_d_edge >= 0.00000000E+00));
    _a0507 = (_TMP3.xyz - _TMP15.xyz)*(_TMP14.xyz - _TMP2.xyz);
    _b0507 = (_TMP1.xyz - _TMP13.xyz)*(_TMP16.xyz - _TMP4.xyz);
    _TMP50 = _a0507 + _TMP49*(_b0507 - _a0507);
    _min_sample = _TMP496 + (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP50;
    _TMP77 = max(_TMP15.xyz, _TMP16.xyz);
    _TMP78 = max(_TMP14.xyz, _TMP77);
    _TMP508 = max(_TMP13.xyz, _TMP78);
    _TMP52 = float((_d_edge >= 0.00000000E+00));
    _a0519 = (_TMP3.xyz - _TMP15.xyz)*(_TMP14.xyz - _TMP2.xyz);
    _b0519 = (_TMP1.xyz - _TMP13.xyz)*(_TMP16.xyz - _TMP4.xyz);
    _TMP53 = _a0519 + _TMP52*(_b0519 - _a0519);
    _max_sample = _TMP508 - (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP53;
    _TMP79 = min(_max_sample, _color1);
    _TMP520 = max(_min_sample, _TMP79);
    if (_block_3d) { // if begin
        _TMP54 = _TMP520;
    } else {
        _TMP54 = _TMP17.xyz;
    } // end if
    _ret_0 = vec4(_TMP54.x, _TMP54.y, _TMP54.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
