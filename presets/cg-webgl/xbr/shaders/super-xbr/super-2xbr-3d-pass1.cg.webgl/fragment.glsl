// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/super-xbr -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/super-xbr/super-2xbr-3d-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.PASSPREV2
//semantic main_fragment.IN
//semantic XBR_EDGE_STR
//semantic XBR_WEIGHT
//semantic XBR_EDGE_SHP
//semantic XBR_TEXTURE_SHP
//semantic XBR_ANTI_RINGING
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 1 : 1
//var float2 PASSPREV2.tex_coord : $vin. :  : 2 : 0
//var float2 PASSPREV2.texture_size :  :  : 2 : 0
//var sampler2D PASSPREV2.texture :  : _PASSPREV2 : 2 : 1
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
//var float2 PASSPREV2.tex_coord : $vin. :  : 2 : 0
//var float2 PASSPREV2.texture_size :  :  : 2 : 0
//var sampler2D PASSPREV2.texture :  : _PASSPREV2 : 2 : 1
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
};

vec4 _ret_0;
vec3 _TMP55;
vec3 _TMP80;
vec3 _TMP54;
float _TMP53;
vec3 _TMP79;
vec3 _TMP78;
vec3 _TMP51;
float _TMP50;
vec3 _TMP77;
vec3 _TMP76;
vec3 _TMP48;
vec3 _TMP46;
float _TMP47;
float _TMP45;
float _TMP33;
float _TMP81;
float _TMP32;
float _TMP31;
float _TMP30;
float _TMP29;
bool _TMP28;
bool _TMP27;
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
vec2 _TMP1;
vec2 _TMP0;
uniform sampler2D _s01;
uniform prev _PASSPREV21;
uniform input _IN1;
vec2 _x0098;
vec2 _x0102;
vec2 _c0104;
vec2 _c0106;
vec2 _c0108;
vec2 _c0110;
vec2 _c0112;
vec2 _c0114;
vec2 _c0116;
vec2 _c0118;
vec2 _c0120;
vec2 _c0122;
vec2 _c0124;
vec2 _c0126;
vec2 _c0128;
vec2 _c0130;
vec2 _c0132;
vec2 _c0134;
vec2 _c0138;
vec2 _c0140;
vec2 _c0142;
vec2 _c0144;
vec2 _c0146;
vec2 _c0148;
vec2 _c0150;
vec2 _c0152;
vec4 _r0156;
vec4 _r0168;
bvec3 _a0178;
bvec3 _a0180;
float _TMP181;
float _TMP185;
float _TMP189;
float _TMP193;
float _TMP197;
float _TMP201;
float _TMP205;
float _TMP209;
float _TMP213;
float _TMP221;
float _TMP229;
float _TMP237;
float _TMP247;
float _a0250;
float _TMP251;
float _a0254;
float _TMP255;
float _a0258;
float _TMP259;
float _a0262;
float _TMP301;
float _a0304;
float _TMP305;
float _a0308;
float _TMP309;
float _a0312;
float _TMP313;
float _a0316;
float _TMP363;
float _a0366;
float _TMP367;
float _a0370;
float _TMP371;
float _a0374;
float _TMP375;
float _a0378;
float _TMP389;
float _a0392;
float _TMP393;
float _a0396;
float _TMP397;
float _a0400;
float _TMP401;
float _a0404;
float _x0410;
float _TMP411;
vec3 _r0418;
vec3 _r0420;
vec3 _r0422;
vec3 _r0424;
float _t0500;
vec3 _TMP501;
vec3 _a0512;
vec3 _b0512;
vec3 _TMP513;
vec3 _a0524;
vec3 _b0524;
vec3 _TMP525;
uniform float _XBR_EDGE_STR;
uniform float _XBR_WEIGHT;
uniform float _XBR_ANTI_RINGING;
uniform sampler2D _PASSPREV2;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _dir;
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
    vec3 _TMP92[4];
    vec3 _TMP93[4];

    _x0098 = (gl_TexCoord[0].xy*_IN1._texture_size1)/2.00000000E+00;
    _TMP0 = fract(_x0098);
    _dir = _TMP0 - vec2( 5.00000000E-01, 5.00000000E-01);
    if (_dir.x*_dir.y > 0.00000000E+00) { // if begin
        _ret_0 = texture2D(_s01, gl_TexCoord[0].xy);
        gl_FragColor = _ret_0;
        return;
    } // end if
    _x0102 = (gl_TexCoord[0].xy*_IN1._texture_size1)/2.00000000E+00;
    _TMP1 = floor(_x0102);
    _tex = ((_TMP1 + vec2( 5.00000000E-01, 5.00000000E-01))*2.00000000E+00)/_IN1._texture_size1;
    _g1 = vec2(1.00000000E+00/_IN1._texture_size1.x, 0.00000000E+00);
    _g2 = vec2(0.00000000E+00, 1.00000000E+00/_IN1._texture_size1.y);
    _c0104 = gl_TexCoord[0].xy - 3.00000000E+00*_g1;
    _TMP2 = texture2D(_s01, _c0104);
    _c0106 = gl_TexCoord[0].xy - 3.00000000E+00*_g2;
    _TMP3 = texture2D(_s01, _c0106);
    _c0108 = gl_TexCoord[0].xy + 3.00000000E+00*_g2;
    _TMP4 = texture2D(_s01, _c0108);
    _c0110 = gl_TexCoord[0].xy + 3.00000000E+00*_g1;
    _TMP5 = texture2D(_s01, _c0110);
    _c0112 = (gl_TexCoord[0].xy - 2.00000000E+00*_g1) - _g2;
    _TMP6 = texture2D(_s01, _c0112);
    _c0114 = (gl_TexCoord[0].xy - _g1) - 2.00000000E+00*_g2;
    _TMP7 = texture2D(_s01, _c0114);
    _c0116 = (gl_TexCoord[0].xy - 2.00000000E+00*_g1) + _g2;
    _TMP8 = texture2D(_s01, _c0116);
    _c0118 = gl_TexCoord[0].xy - _g1;
    _TMP9 = texture2D(_s01, _c0118);
    _c0120 = gl_TexCoord[0].xy - _g2;
    _TMP10 = texture2D(_s01, _c0120);
    _c0122 = (gl_TexCoord[0].xy - _g1) + 2.00000000E+00*_g2;
    _TMP11 = texture2D(_s01, _c0122);
    _c0124 = gl_TexCoord[0].xy + _g2;
    _TMP12 = texture2D(_s01, _c0124);
    _c0126 = gl_TexCoord[0].xy + _g1;
    _TMP13 = texture2D(_s01, _c0126);
    _c0128 = (gl_TexCoord[0].xy + _g1) - 2.00000000E+00*_g2;
    _TMP14 = texture2D(_s01, _c0128);
    _c0130 = (gl_TexCoord[0].xy + 2.00000000E+00*_g1) - _g2;
    _TMP15 = texture2D(_s01, _c0130);
    _c0132 = gl_TexCoord[0].xy + _g1 + 2.00000000E+00*_g2;
    _TMP16 = texture2D(_s01, _c0132);
    _c0134 = gl_TexCoord[0].xy + 2.00000000E+00*_g1 + _g2;
    _TMP17 = texture2D(_s01, _c0134);
    _TMP18 = texture2D(_s01, gl_TexCoord[0].xy);
    _g1 = _g1*2.00000000E+00;
    _g2 = _g2*2.00000000E+00;
    _c0138 = _tex + _g1 + 2.50000000E-01*_g1 + 2.50000000E-01*_g2;
    _TMP19 = texture2D(_PASSPREV2, _c0138);
    _c0140 = (_tex + _g1 + 2.50000000E-01*_g1) - 2.50000000E-01*_g2;
    _TMP20 = texture2D(_PASSPREV2, _c0140);
    _c0142 = ((_tex + _g1) - 2.50000000E-01*_g1) - 2.50000000E-01*_g2;
    _TMP21 = texture2D(_PASSPREV2, _c0142);
    _c0144 = ((_tex + _g1) - 2.50000000E-01*_g1) + 2.50000000E-01*_g2;
    _TMP22 = texture2D(_PASSPREV2, _c0144);
    _c0146 = _tex + 2.50000000E-01*_g1 + 2.50000000E-01*_g2 + _g2;
    _TMP23 = texture2D(_PASSPREV2, _c0146);
    _c0148 = ((_tex + 2.50000000E-01*_g1) - 2.50000000E-01*_g2) + _g2;
    _TMP24 = texture2D(_PASSPREV2, _c0148);
    _c0150 = ((_tex - 2.50000000E-01*_g1) - 2.50000000E-01*_g2) + _g2;
    _TMP25 = texture2D(_PASSPREV2, _c0150);
    _c0152 = (_tex - 2.50000000E-01*_g1) + 2.50000000E-01*_g2 + _g2;
    _TMP26 = texture2D(_PASSPREV2, _c0152);
    _r0156.x = dot(_TMP19.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0156.y = dot(_TMP20.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0156.z = dot(_TMP21.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0156.w = dot(_TMP22.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0168.x = dot(_TMP23.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0168.y = dot(_TMP24.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0168.z = dot(_TMP25.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _r0168.w = dot(_TMP26.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _a0178 = bvec3(_r0156.x == _r0156.y, _r0156.y == _r0156.z, _r0156.z == _r0156.w);
    _TMP27 = _a0178.x && _a0178.y && _a0178.z;
    _a0180 = bvec3(_r0168.x == _r0168.y, _r0168.y == _r0168.z, _r0168.z == _r0168.w);
    _TMP28 = _a0180.x && _a0180.y && _a0180.z;
    _block_3d = _TMP27 && _TMP28;
    _TMP181 = dot(_TMP6.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP185 = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP189 = dot(_TMP8.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP193 = dot(_TMP9.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP197 = dot(_TMP10.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP201 = dot(_TMP11.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP205 = dot(_TMP12.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP209 = dot(_TMP13.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP213 = dot(_TMP15.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP221 = dot(_TMP17.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP229 = dot(_TMP16.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP237 = dot(_TMP14.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _a0250 = _TMP193 - _TMP185;
    _TMP247 = abs(_a0250);
    _a0254 = _TMP193 - _TMP201;
    _TMP251 = abs(_a0254);
    _a0258 = _TMP209 - _TMP229;
    _TMP255 = abs(_a0258);
    _a0262 = _TMP209 - _TMP237;
    _TMP259 = abs(_a0262);
    _TMP29 = 8.00000000E+00*(_TMP247 + _TMP251 + _TMP255 + _TMP259);
    _a0304 = _TMP197 - _TMP213;
    _TMP301 = abs(_a0304);
    _a0308 = _TMP197 - _TMP181;
    _TMP305 = abs(_a0308);
    _a0312 = _TMP205 - _TMP189;
    _TMP309 = abs(_a0312);
    _a0316 = _TMP205 - _TMP221;
    _TMP313 = abs(_a0316);
    _TMP30 = 8.00000000E+00*(_TMP301 + _TMP305 + _TMP309 + _TMP313);
    _d_edge = _TMP29 - _TMP30;
    _a0366 = _TMP197 - _TMP185;
    _TMP363 = abs(_a0366);
    _a0370 = _TMP209 - _TMP221;
    _TMP367 = abs(_a0370);
    _a0374 = _TMP193 - _TMP181;
    _TMP371 = abs(_a0374);
    _a0378 = _TMP205 - _TMP229;
    _TMP375 = abs(_a0378);
    _TMP31 = 8.00000000E+00*(_TMP363 + _TMP367 + _TMP371 + _TMP375);
    _a0392 = _TMP193 - _TMP189;
    _TMP389 = abs(_a0392);
    _a0396 = _TMP197 - _TMP237;
    _TMP393 = abs(_a0396);
    _a0400 = _TMP205 - _TMP201;
    _TMP397 = abs(_a0400);
    _a0404 = _TMP209 - _TMP213;
    _TMP401 = abs(_a0404);
    _TMP32 = 8.00000000E+00*(_TMP389 + _TMP393 + _TMP397 + _TMP401);
    _hv_edge = _TMP31 - _TMP32;
    _limits = _XBR_EDGE_STR + 9.99999997E-07;
    _TMP33 = abs(_d_edge);
    _x0410 = _TMP33/_limits;
    _TMP81 = min(1.00000000E+00, _x0410);
    _TMP411 = max(0.00000000E+00, _TMP81);
    _edge_strength = _TMP411*_TMP411*(3.00000000E+00 - 2.00000000E+00*_TMP411);
    _w1 = vec4(-((_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01), (_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01 + 5.00000000E-01, (_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01 + 5.00000000E-01, -((_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01));
    _w2 = vec4(-(((_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01)/2.00000000E+00), ((_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01)/2.00000000E+00 + 2.50000000E-01, ((_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01)/2.00000000E+00 + 2.50000000E-01, -(((_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01)/2.00000000E+00));
    _r0418 = _w1.x*_TMP4.xyz;
    _r0418 = _r0418 + _w1.y*_TMP12.xyz;
    _r0418 = _r0418 + _w1.z*_TMP10.xyz;
    _r0418 = _r0418 + _w1.w*_TMP3.xyz;
    _r0420 = _w1.x*_TMP2.xyz;
    _r0420 = _r0420 + _w1.y*_TMP9.xyz;
    _r0420 = _r0420 + _w1.z*_TMP13.xyz;
    _r0420 = _r0420 + _w1.w*_TMP5.xyz;
    _TMP93[0] = _TMP8.xyz + _TMP11.xyz;
    _TMP93[1] = _TMP9.xyz + _TMP12.xyz;
    _TMP93[2] = _TMP10.xyz + _TMP13.xyz;
    _TMP93[3] = _TMP14.xyz + _TMP15.xyz;
    _r0422 = _w2.x*_TMP93[0];
    _r0422 = _r0422 + _w2.y*_TMP93[1];
    _r0422 = _r0422 + _w2.z*_TMP93[2];
    _r0422 = _r0422 + _w2.w*_TMP93[3];
    _TMP92[0] = _TMP7.xyz + _TMP6.xyz;
    _TMP92[1] = _TMP10.xyz + _TMP9.xyz;
    _TMP92[2] = _TMP13.xyz + _TMP12.xyz;
    _TMP92[3] = _TMP17.xyz + _TMP16.xyz;
    _r0424 = _w2.x*_TMP92[0];
    _r0424 = _r0424 + _w2.y*_TMP92[1];
    _r0424 = _r0424 + _w2.z*_TMP92[2];
    _r0424 = _r0424 + _w2.w*_TMP92[3];
    _TMP45 = float((_d_edge >= 0.00000000E+00));
    _TMP46 = _r0418 + _TMP45*(_r0420 - _r0418);
    _TMP47 = float((_hv_edge >= 0.00000000E+00));
    _TMP48 = _r0422 + _TMP47*(_r0424 - _r0422);
    _t0500 = 1.00000000E+00 - _edge_strength;
    _color1 = _TMP46 + _t0500*(_TMP48 - _TMP46);
    _TMP76 = min(_TMP12.xyz, _TMP13.xyz);
    _TMP77 = min(_TMP10.xyz, _TMP76);
    _TMP501 = min(_TMP9.xyz, _TMP77);
    _TMP50 = float((_d_edge >= 0.00000000E+00));
    _a0512 = (_TMP4.xyz - _TMP12.xyz)*(_TMP10.xyz - _TMP3.xyz);
    _b0512 = (_TMP2.xyz - _TMP9.xyz)*(_TMP13.xyz - _TMP5.xyz);
    _TMP51 = _a0512 + _TMP50*(_b0512 - _a0512);
    _min_sample = _TMP501 + (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP51;
    _TMP78 = max(_TMP12.xyz, _TMP13.xyz);
    _TMP79 = max(_TMP10.xyz, _TMP78);
    _TMP513 = max(_TMP9.xyz, _TMP79);
    _TMP53 = float((_d_edge >= 0.00000000E+00));
    _a0524 = (_TMP4.xyz - _TMP12.xyz)*(_TMP10.xyz - _TMP3.xyz);
    _b0524 = (_TMP2.xyz - _TMP9.xyz)*(_TMP13.xyz - _TMP5.xyz);
    _TMP54 = _a0524 + _TMP53*(_b0524 - _a0524);
    _max_sample = _TMP513 - (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP54;
    _TMP80 = min(_max_sample, _color1);
    _TMP525 = max(_min_sample, _TMP80);
    if (_block_3d) { // if begin
        _TMP55 = _TMP525;
    } else {
        _TMP55 = _TMP18.xyz;
    } // end if
    _ret_0 = vec4(_TMP55.x, _TMP55.y, _TMP55.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
