// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/super-xbr -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/super-xbr/super-xbr-adaptive-pass1.cg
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
//var float2 PASSPREV2.video_size :  :  : 2 : 0
//var float2 PASSPREV2.texture_size :  :  : 2 : 0
//var sampler2D PASSPREV2.texture :  : _PASSPREV2 : 2 : 1
//var float2 IN.video_size :  :  : 3 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 3 : 1
//var float2 IN.output_size :  :  : 3 : 0
//var float IN.frame_count :  :  : 3 : 0
//var float IN.frame_direction :  :  : 3 : 0
//var float IN.frame_rotation :  :  : 3 : 0
//var float XBR_EDGE_STR :  : _XBR_EDGE_STR : -1 : 1
//var float XBR_EDGE_SHP :  : _XBR_EDGE_SHP : -1 : 1
//var float XBR_TEXTURE_SHP :  : _XBR_TEXTURE_SHP : -1 : 1
//var float XBR_ANTI_RINGING :  : _XBR_ANTI_RINGING : -1 : 1
//var float4 VAR.color : $vin.COLOR :  : 0 : 0
//var float2 VAR.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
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
    vec4 _color2;
    vec2 _texCoord;
};

vec4 _ret_0;
vec3 _TMP70;
vec3 _TMP46;
float _TMP45;
vec3 _TMP67;
vec3 _TMP66;
vec3 _TMP43;
float _TMP42;
vec3 _TMP69;
vec3 _TMP68;
vec3 _TMP40;
vec3 _TMP38;
float _TMP39;
float _TMP37;
float _TMP34;
float _TMP71;
float _TMP33;
float _TMP31;
float _TMP23;
float _TMP22;
float _TMP21;
float _TMP20;
float _TMP19;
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
vec2 _TMP2;
vec2 _TMP1;
vec4 _TMP0;
uniform sampler2D _s01;
uniform prev _PASSPREV21;
uniform input _IN1;
vec2 _x0087;
vec2 _c0093;
vec2 _c0095;
vec2 _c0097;
vec2 _c0099;
vec2 _c0101;
vec2 _c0103;
vec2 _c0105;
vec2 _c0107;
vec2 _c0109;
vec2 _c0111;
vec2 _c0113;
vec2 _c0115;
vec2 _c0117;
vec2 _c0119;
vec2 _c0121;
vec2 _c0123;
float _TMP124;
float _TMP128;
float _TMP132;
float _TMP136;
float _TMP140;
float _TMP144;
float _TMP148;
float _TMP152;
float _TMP156;
float _TMP164;
float _TMP172;
float _TMP180;
float _TMP190;
float _a0193;
float _TMP194;
float _a0197;
float _TMP198;
float _a0201;
float _TMP202;
float _a0205;
float _TMP244;
float _a0247;
float _TMP248;
float _a0251;
float _TMP252;
float _a0255;
float _TMP256;
float _a0259;
float _TMP306;
float _a0309;
float _TMP310;
float _a0313;
float _TMP314;
float _a0317;
float _TMP318;
float _a0321;
float _TMP332;
float _a0335;
float _TMP336;
float _a0339;
float _TMP340;
float _a0343;
float _TMP344;
float _a0347;
float _x0353;
float _TMP354;
float _TMP360;
float _a0363;
float _TMP364;
float _a0367;
float _TMP368;
float _a0371;
float _TMP372;
float _a0375;
vec3 _TMP376;
float _TMP384;
float _a0387;
float _TMP388;
float _a0391;
vec3 _TMP394;
float _x0401;
float _TMP402;
float _x0411;
float _TMP412;
vec3 _r0419;
vec3 _r0421;
vec3 _r0423;
vec3 _r0425;
float _t0435;
vec3 _TMP436;
vec3 _a0447;
vec3 _b0447;
vec3 _TMP448;
vec3 _a0459;
vec3 _b0459;
vec3 _TMP460;
uniform float _XBR_EDGE_STR;
uniform float _XBR_EDGE_SHP;
uniform float _XBR_TEXTURE_SHP;
uniform float _XBR_ANTI_RINGING;
uniform sampler2D _PASSPREV2;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _fp;
    vec2 _dir;
    float _d_edge;
    float _hv_edge;
    float _limits;
    float _edge_strength;
    float _contrast;
    float _wgt1;
    float _wgt2;
    vec4 _w1;
    vec4 _w2;
    vec3 _c31;
    vec3 _c41;
    vec3 _color1;
    vec3 _min_sample;
    vec3 _max_sample;
    vec3 _TMP82[4];
    vec3 _TMP83[4];

    _x0087 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _fp = fract(_x0087);
    _dir = _fp - vec2( 5.00000000E-01, 5.00000000E-01);
    if (_dir.x*_dir.y > 0.00000000E+00) { // if begin
        if (_fp.x > 5.00000000E-01) { // if begin
            _TMP0 = texture2D(_s01, gl_TexCoord[0].xy);
        } else {
            _TMP0 = texture2D(_PASSPREV2, gl_TexCoord[0].xy);
        } // end if
        gl_FragColor = _TMP0;
        return;
    } // end if
    if (_fp.x > 5.00000000E-01) { // if begin
        _TMP1 = vec2(5.00000000E-01/_IN1._texture_size1.x, 0.00000000E+00);
    } else {
        _TMP1 = vec2(0.00000000E+00, 5.00000000E-01/_IN1._texture_size1.y);
    } // end if
    if (_fp.x > 5.00000000E-01) { // if begin
        _TMP2 = vec2(0.00000000E+00, 5.00000000E-01/_IN1._texture_size1.y);
    } else {
        _TMP2 = vec2(5.00000000E-01/_IN1._texture_size1.x, 0.00000000E+00);
    } // end if
    _c0093 = gl_TexCoord[0].xy - 3.00000000E+00*_TMP1;
    _TMP3 = texture2D(_PASSPREV2, _c0093);
    _c0095 = gl_TexCoord[0].xy - 3.00000000E+00*_TMP2;
    _TMP4 = texture2D(_s01, _c0095);
    _c0097 = gl_TexCoord[0].xy + 3.00000000E+00*_TMP2;
    _TMP5 = texture2D(_s01, _c0097);
    _c0099 = gl_TexCoord[0].xy + 3.00000000E+00*_TMP1;
    _TMP6 = texture2D(_PASSPREV2, _c0099);
    _c0101 = (gl_TexCoord[0].xy - 2.00000000E+00*_TMP1) - _TMP2;
    _TMP7 = texture2D(_s01, _c0101);
    _c0103 = (gl_TexCoord[0].xy - _TMP1) - 2.00000000E+00*_TMP2;
    _TMP8 = texture2D(_PASSPREV2, _c0103);
    _c0105 = (gl_TexCoord[0].xy - 2.00000000E+00*_TMP1) + _TMP2;
    _TMP9 = texture2D(_s01, _c0105);
    _c0107 = gl_TexCoord[0].xy - _TMP1;
    _TMP10 = texture2D(_PASSPREV2, _c0107);
    _c0109 = gl_TexCoord[0].xy - _TMP2;
    _TMP11 = texture2D(_s01, _c0109);
    _c0111 = (gl_TexCoord[0].xy - _TMP1) + 2.00000000E+00*_TMP2;
    _TMP12 = texture2D(_PASSPREV2, _c0111);
    _c0113 = gl_TexCoord[0].xy + _TMP2;
    _TMP13 = texture2D(_s01, _c0113);
    _c0115 = gl_TexCoord[0].xy + _TMP1;
    _TMP14 = texture2D(_PASSPREV2, _c0115);
    _c0117 = (gl_TexCoord[0].xy + _TMP1) - 2.00000000E+00*_TMP2;
    _TMP15 = texture2D(_PASSPREV2, _c0117);
    _c0119 = (gl_TexCoord[0].xy + 2.00000000E+00*_TMP1) - _TMP2;
    _TMP16 = texture2D(_s01, _c0119);
    _c0121 = gl_TexCoord[0].xy + _TMP1 + 2.00000000E+00*_TMP2;
    _TMP17 = texture2D(_PASSPREV2, _c0121);
    _c0123 = gl_TexCoord[0].xy + 2.00000000E+00*_TMP1 + _TMP2;
    _TMP18 = texture2D(_s01, _c0123);
    _TMP124 = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP128 = dot(_TMP8.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP132 = dot(_TMP9.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP136 = dot(_TMP10.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP140 = dot(_TMP11.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP144 = dot(_TMP12.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP148 = dot(_TMP13.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP152 = dot(_TMP14.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP156 = dot(_TMP16.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP164 = dot(_TMP18.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP172 = dot(_TMP17.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP180 = dot(_TMP15.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _a0193 = _TMP136 - _TMP128;
    _TMP190 = abs(_a0193);
    _a0197 = _TMP136 - _TMP144;
    _TMP194 = abs(_a0197);
    _a0201 = _TMP152 - _TMP172;
    _TMP198 = abs(_a0201);
    _a0205 = _TMP152 - _TMP180;
    _TMP202 = abs(_a0205);
    _TMP19 = 8.00000000E+00*(_TMP190 + _TMP194 + _TMP198 + _TMP202);
    _a0247 = _TMP140 - _TMP156;
    _TMP244 = abs(_a0247);
    _a0251 = _TMP140 - _TMP124;
    _TMP248 = abs(_a0251);
    _a0255 = _TMP148 - _TMP132;
    _TMP252 = abs(_a0255);
    _a0259 = _TMP148 - _TMP164;
    _TMP256 = abs(_a0259);
    _TMP20 = 8.00000000E+00*(_TMP244 + _TMP248 + _TMP252 + _TMP256);
    _d_edge = _TMP19 - _TMP20;
    _a0309 = _TMP140 - _TMP128;
    _TMP306 = abs(_a0309);
    _a0313 = _TMP152 - _TMP164;
    _TMP310 = abs(_a0313);
    _a0317 = _TMP136 - _TMP124;
    _TMP314 = abs(_a0317);
    _a0321 = _TMP148 - _TMP172;
    _TMP318 = abs(_a0321);
    _TMP21 = 8.00000000E+00*(_TMP306 + _TMP310 + _TMP314 + _TMP318);
    _a0335 = _TMP136 - _TMP132;
    _TMP332 = abs(_a0335);
    _a0339 = _TMP140 - _TMP180;
    _TMP336 = abs(_a0339);
    _a0343 = _TMP148 - _TMP144;
    _TMP340 = abs(_a0343);
    _a0347 = _TMP152 - _TMP156;
    _TMP344 = abs(_a0347);
    _TMP22 = 8.00000000E+00*(_TMP332 + _TMP336 + _TMP340 + _TMP344);
    _hv_edge = _TMP21 - _TMP22;
    _limits = _XBR_EDGE_STR + 9.99999997E-07;
    _TMP23 = abs(_d_edge);
    _x0353 = _TMP23/_limits;
    _TMP71 = min(1.00000000E+00, _x0353);
    _TMP354 = max(0.00000000E+00, _TMP71);
    _edge_strength = _TMP354*_TMP354*(3.00000000E+00 - 2.00000000E+00*_TMP354);
    _a0363 = _TMP136 - _TMP140;
    _TMP360 = abs(_a0363);
    _a0367 = _TMP136 - _TMP152;
    _TMP364 = abs(_a0367);
    _a0371 = _TMP136 - _TMP148;
    _TMP368 = abs(_a0371);
    _a0375 = _TMP140 - _TMP148;
    _TMP372 = abs(_a0375);
    _TMP66 = max(vec3(_TMP368, _TMP368, _TMP368), vec3(_TMP372, _TMP372, _TMP372));
    _TMP67 = max(vec3(_TMP364, _TMP364, _TMP364), _TMP66);
    _TMP376 = max(vec3(_TMP360, _TMP360, _TMP360), _TMP67);
    _a0387 = _TMP140 - _TMP152;
    _TMP384 = abs(_a0387);
    _a0391 = _TMP148 - _TMP152;
    _TMP388 = abs(_a0391);
    _TMP31 = max(_TMP384, _TMP388);
    _TMP394 = max(_TMP376, vec3(_TMP31, _TMP31, _TMP31));
    _contrast = (_TMP394/(_TMP136 + 1.00000005E-03)).x;
    _x0401 = _contrast/6.00000024E-01;
    _TMP71 = min(1.00000000E+00, _x0401);
    _TMP402 = max(0.00000000E+00, _TMP71);
    _TMP33 = _TMP402*_TMP402*(3.00000000E+00 - 2.00000000E+00*_TMP402);
    _wgt1 = 1.75067991E-01*(_TMP33*_XBR_EDGE_SHP + _XBR_TEXTURE_SHP);
    _x0411 = _contrast/6.00000024E-01;
    _TMP71 = min(1.00000000E+00, _x0411);
    _TMP412 = max(0.00000000E+00, _TMP71);
    _TMP34 = _TMP412*_TMP412*(3.00000000E+00 - 2.00000000E+00*_TMP412);
    _wgt2 = 6.48164973E-02*(_TMP34*_XBR_EDGE_SHP + _XBR_TEXTURE_SHP);
    _w1 = vec4(-_wgt1, _wgt1 + 5.00000000E-01, _wgt1 + 5.00000000E-01, -_wgt1);
    _w2 = vec4(-_wgt2, _wgt2 + 2.50000000E-01, _wgt2 + 2.50000000E-01, -_wgt2);
    _r0419 = _w1.x*_TMP5.xyz;
    _r0419 = _r0419 + _w1.y*_TMP13.xyz;
    _r0419 = _r0419 + _w1.z*_TMP11.xyz;
    _r0419 = _r0419 + _w1.w*_TMP4.xyz;
    _r0421 = _w1.x*_TMP3.xyz;
    _r0421 = _r0421 + _w1.y*_TMP10.xyz;
    _r0421 = _r0421 + _w1.z*_TMP14.xyz;
    _r0421 = _r0421 + _w1.w*_TMP6.xyz;
    _TMP83[0] = _TMP3.xyz + 2.00000000E+00*(_TMP9.xyz + _TMP12.xyz) + _TMP5.xyz;
    _TMP83[1] = _TMP7.xyz + 2.00000000E+00*(_TMP10.xyz + _TMP13.xyz) + _TMP17.xyz;
    _TMP83[2] = _TMP8.xyz + 2.00000000E+00*(_TMP11.xyz + _TMP14.xyz) + _TMP18.xyz;
    _TMP83[3] = _TMP4.xyz + 2.00000000E+00*(_TMP15.xyz + _TMP16.xyz) + _TMP6.xyz;
    _r0423 = _w2.x*_TMP83[0];
    _r0423 = _r0423 + _w2.y*_TMP83[1];
    _r0423 = _r0423 + _w2.z*_TMP83[2];
    _r0423 = _r0423 + _w2.w*_TMP83[3];
    _c31 = _r0423/3.00000000E+00;
    _TMP82[0] = _TMP3.xyz + 2.00000000E+00*(_TMP8.xyz + _TMP7.xyz) + _TMP4.xyz;
    _TMP82[1] = _TMP9.xyz + 2.00000000E+00*(_TMP11.xyz + _TMP10.xyz) + _TMP15.xyz;
    _TMP82[2] = _TMP12.xyz + 2.00000000E+00*(_TMP14.xyz + _TMP13.xyz) + _TMP16.xyz;
    _TMP82[3] = _TMP5.xyz + 2.00000000E+00*(_TMP18.xyz + _TMP17.xyz) + _TMP6.xyz;
    _r0425 = _w2.x*_TMP82[0];
    _r0425 = _r0425 + _w2.y*_TMP82[1];
    _r0425 = _r0425 + _w2.z*_TMP82[2];
    _r0425 = _r0425 + _w2.w*_TMP82[3];
    _c41 = _r0425/3.00000000E+00;
    _TMP37 = float((_d_edge >= 0.00000000E+00));
    _TMP38 = _r0419 + _TMP37*(_r0421 - _r0419);
    _TMP39 = float((_hv_edge >= 0.00000000E+00));
    _TMP40 = _c31 + _TMP39*(_c41 - _c31);
    _t0435 = 1.00000000E+00 - _edge_strength;
    _color1 = _TMP38 + _t0435*(_TMP40 - _TMP38);
    _TMP68 = min(_TMP13.xyz, _TMP14.xyz);
    _TMP69 = min(_TMP11.xyz, _TMP68);
    _TMP436 = min(_TMP10.xyz, _TMP69);
    _TMP42 = float((_d_edge >= 0.00000000E+00));
    _a0447 = (_TMP5.xyz - _TMP13.xyz)*(_TMP11.xyz - _TMP4.xyz);
    _b0447 = (_TMP3.xyz - _TMP10.xyz)*(_TMP14.xyz - _TMP6.xyz);
    _TMP43 = _a0447 + _TMP42*(_b0447 - _a0447);
    _min_sample = _TMP436 + (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP43;
    _TMP66 = max(_TMP13.xyz, _TMP14.xyz);
    _TMP67 = max(_TMP11.xyz, _TMP66);
    _TMP448 = max(_TMP10.xyz, _TMP67);
    _TMP45 = float((_d_edge >= 0.00000000E+00));
    _a0459 = (_TMP5.xyz - _TMP13.xyz)*(_TMP11.xyz - _TMP4.xyz);
    _b0459 = (_TMP3.xyz - _TMP10.xyz)*(_TMP14.xyz - _TMP6.xyz);
    _TMP46 = _a0459 + _TMP45*(_b0459 - _a0459);
    _max_sample = _TMP448 - (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP46;
    _TMP70 = min(_max_sample, _color1);
    _TMP460 = max(_min_sample, _TMP70);
    _ret_0 = vec4(_TMP460.x, _TMP460.y, _TMP460.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
