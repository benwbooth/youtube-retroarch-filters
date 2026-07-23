// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/super-xbr -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/super-xbr/super-xbr-pass1.cg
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
//var float XBR_WEIGHT :  : _XBR_WEIGHT : -1 : 1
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
vec3 _TMP57;
vec3 _TMP33;
float _TMP32;
vec3 _TMP56;
vec3 _TMP55;
vec3 _TMP30;
float _TMP29;
vec3 _TMP54;
vec3 _TMP53;
vec3 _TMP27;
vec3 _TMP25;
float _TMP26;
float _TMP24;
float _TMP23;
float _TMP58;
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
vec2 _x0074;
vec2 _c0080;
vec2 _c0082;
vec2 _c0084;
vec2 _c0086;
vec2 _c0088;
vec2 _c0090;
vec2 _c0092;
vec2 _c0094;
vec2 _c0096;
vec2 _c0098;
vec2 _c0100;
vec2 _c0102;
vec2 _c0104;
vec2 _c0106;
vec2 _c0108;
vec2 _c0110;
float _TMP111;
float _TMP115;
float _TMP119;
float _TMP123;
float _TMP127;
float _TMP131;
float _TMP135;
float _TMP139;
float _TMP143;
float _TMP151;
float _TMP159;
float _TMP167;
float _TMP177;
float _a0180;
float _TMP181;
float _a0184;
float _TMP185;
float _a0188;
float _TMP189;
float _a0192;
float _TMP231;
float _a0234;
float _TMP235;
float _a0238;
float _TMP239;
float _a0242;
float _TMP243;
float _a0246;
float _TMP293;
float _a0296;
float _TMP297;
float _a0300;
float _TMP301;
float _a0304;
float _TMP305;
float _a0308;
float _TMP319;
float _a0322;
float _TMP323;
float _a0326;
float _TMP327;
float _a0330;
float _TMP331;
float _a0334;
float _x0340;
float _TMP341;
vec3 _r0348;
vec3 _r0350;
vec3 _r0352;
vec3 _r0354;
float _t0364;
vec3 _TMP365;
vec3 _a0376;
vec3 _b0376;
vec3 _TMP377;
vec3 _a0388;
vec3 _b0388;
vec3 _TMP389;
uniform float _XBR_EDGE_STR;
uniform float _XBR_WEIGHT;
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
    vec4 _w1;
    vec4 _w2;
    vec3 _color1;
    vec3 _min_sample;
    vec3 _max_sample;
    vec3 _TMP69[4];
    vec3 _TMP70[4];

    _x0074 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _fp = fract(_x0074);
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
    _c0080 = gl_TexCoord[0].xy - 3.00000000E+00*_TMP1;
    _TMP3 = texture2D(_PASSPREV2, _c0080);
    _c0082 = gl_TexCoord[0].xy - 3.00000000E+00*_TMP2;
    _TMP4 = texture2D(_s01, _c0082);
    _c0084 = gl_TexCoord[0].xy + 3.00000000E+00*_TMP2;
    _TMP5 = texture2D(_s01, _c0084);
    _c0086 = gl_TexCoord[0].xy + 3.00000000E+00*_TMP1;
    _TMP6 = texture2D(_PASSPREV2, _c0086);
    _c0088 = (gl_TexCoord[0].xy - 2.00000000E+00*_TMP1) - _TMP2;
    _TMP7 = texture2D(_s01, _c0088);
    _c0090 = (gl_TexCoord[0].xy - _TMP1) - 2.00000000E+00*_TMP2;
    _TMP8 = texture2D(_PASSPREV2, _c0090);
    _c0092 = (gl_TexCoord[0].xy - 2.00000000E+00*_TMP1) + _TMP2;
    _TMP9 = texture2D(_s01, _c0092);
    _c0094 = gl_TexCoord[0].xy - _TMP1;
    _TMP10 = texture2D(_PASSPREV2, _c0094);
    _c0096 = gl_TexCoord[0].xy - _TMP2;
    _TMP11 = texture2D(_s01, _c0096);
    _c0098 = (gl_TexCoord[0].xy - _TMP1) + 2.00000000E+00*_TMP2;
    _TMP12 = texture2D(_PASSPREV2, _c0098);
    _c0100 = gl_TexCoord[0].xy + _TMP2;
    _TMP13 = texture2D(_s01, _c0100);
    _c0102 = gl_TexCoord[0].xy + _TMP1;
    _TMP14 = texture2D(_PASSPREV2, _c0102);
    _c0104 = (gl_TexCoord[0].xy + _TMP1) - 2.00000000E+00*_TMP2;
    _TMP15 = texture2D(_PASSPREV2, _c0104);
    _c0106 = (gl_TexCoord[0].xy + 2.00000000E+00*_TMP1) - _TMP2;
    _TMP16 = texture2D(_s01, _c0106);
    _c0108 = gl_TexCoord[0].xy + _TMP1 + 2.00000000E+00*_TMP2;
    _TMP17 = texture2D(_PASSPREV2, _c0108);
    _c0110 = gl_TexCoord[0].xy + 2.00000000E+00*_TMP1 + _TMP2;
    _TMP18 = texture2D(_s01, _c0110);
    _TMP111 = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP115 = dot(_TMP8.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP119 = dot(_TMP9.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP123 = dot(_TMP10.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP127 = dot(_TMP11.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP131 = dot(_TMP12.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP135 = dot(_TMP13.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP139 = dot(_TMP14.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP143 = dot(_TMP16.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP151 = dot(_TMP18.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP159 = dot(_TMP17.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP167 = dot(_TMP15.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _a0180 = _TMP123 - _TMP115;
    _TMP177 = abs(_a0180);
    _a0184 = _TMP123 - _TMP131;
    _TMP181 = abs(_a0184);
    _a0188 = _TMP139 - _TMP159;
    _TMP185 = abs(_a0188);
    _a0192 = _TMP139 - _TMP167;
    _TMP189 = abs(_a0192);
    _TMP19 = 8.00000000E+00*(_TMP177 + _TMP181 + _TMP185 + _TMP189);
    _a0234 = _TMP127 - _TMP143;
    _TMP231 = abs(_a0234);
    _a0238 = _TMP127 - _TMP111;
    _TMP235 = abs(_a0238);
    _a0242 = _TMP135 - _TMP119;
    _TMP239 = abs(_a0242);
    _a0246 = _TMP135 - _TMP151;
    _TMP243 = abs(_a0246);
    _TMP20 = 8.00000000E+00*(_TMP231 + _TMP235 + _TMP239 + _TMP243);
    _d_edge = _TMP19 - _TMP20;
    _a0296 = _TMP127 - _TMP115;
    _TMP293 = abs(_a0296);
    _a0300 = _TMP139 - _TMP151;
    _TMP297 = abs(_a0300);
    _a0304 = _TMP123 - _TMP111;
    _TMP301 = abs(_a0304);
    _a0308 = _TMP135 - _TMP159;
    _TMP305 = abs(_a0308);
    _TMP21 = 8.00000000E+00*(_TMP293 + _TMP297 + _TMP301 + _TMP305);
    _a0322 = _TMP123 - _TMP119;
    _TMP319 = abs(_a0322);
    _a0326 = _TMP127 - _TMP167;
    _TMP323 = abs(_a0326);
    _a0330 = _TMP135 - _TMP131;
    _TMP327 = abs(_a0330);
    _a0334 = _TMP139 - _TMP143;
    _TMP331 = abs(_a0334);
    _TMP22 = 8.00000000E+00*(_TMP319 + _TMP323 + _TMP327 + _TMP331);
    _hv_edge = _TMP21 - _TMP22;
    _limits = _XBR_EDGE_STR + 9.99999997E-07;
    _TMP23 = abs(_d_edge);
    _x0340 = _TMP23/_limits;
    _TMP58 = min(1.00000000E+00, _x0340);
    _TMP341 = max(0.00000000E+00, _TMP58);
    _edge_strength = _TMP341*_TMP341*(3.00000000E+00 - 2.00000000E+00*_TMP341);
    _w1 = vec4(-((_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01), (_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01 + 5.00000000E-01, (_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01 + 5.00000000E-01, -((_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01));
    _w2 = vec4(-(((_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01)/2.00000000E+00), ((_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01)/2.00000000E+00 + 2.50000000E-01, ((_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01)/2.00000000E+00 + 2.50000000E-01, -(((_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01)/2.00000000E+00));
    _r0348 = _w1.x*_TMP5.xyz;
    _r0348 = _r0348 + _w1.y*_TMP13.xyz;
    _r0348 = _r0348 + _w1.z*_TMP11.xyz;
    _r0348 = _r0348 + _w1.w*_TMP4.xyz;
    _r0350 = _w1.x*_TMP3.xyz;
    _r0350 = _r0350 + _w1.y*_TMP10.xyz;
    _r0350 = _r0350 + _w1.z*_TMP14.xyz;
    _r0350 = _r0350 + _w1.w*_TMP6.xyz;
    _TMP70[0] = _TMP9.xyz + _TMP12.xyz;
    _TMP70[1] = _TMP10.xyz + _TMP13.xyz;
    _TMP70[2] = _TMP11.xyz + _TMP14.xyz;
    _TMP70[3] = _TMP15.xyz + _TMP16.xyz;
    _r0352 = _w2.x*_TMP70[0];
    _r0352 = _r0352 + _w2.y*_TMP70[1];
    _r0352 = _r0352 + _w2.z*_TMP70[2];
    _r0352 = _r0352 + _w2.w*_TMP70[3];
    _TMP69[0] = _TMP8.xyz + _TMP7.xyz;
    _TMP69[1] = _TMP11.xyz + _TMP10.xyz;
    _TMP69[2] = _TMP14.xyz + _TMP13.xyz;
    _TMP69[3] = _TMP18.xyz + _TMP17.xyz;
    _r0354 = _w2.x*_TMP69[0];
    _r0354 = _r0354 + _w2.y*_TMP69[1];
    _r0354 = _r0354 + _w2.z*_TMP69[2];
    _r0354 = _r0354 + _w2.w*_TMP69[3];
    _TMP24 = float((_d_edge >= 0.00000000E+00));
    _TMP25 = _r0348 + _TMP24*(_r0350 - _r0348);
    _TMP26 = float((_hv_edge >= 0.00000000E+00));
    _TMP27 = _r0352 + _TMP26*(_r0354 - _r0352);
    _t0364 = 1.00000000E+00 - _edge_strength;
    _color1 = _TMP25 + _t0364*(_TMP27 - _TMP25);
    _TMP53 = min(_TMP13.xyz, _TMP14.xyz);
    _TMP54 = min(_TMP11.xyz, _TMP53);
    _TMP365 = min(_TMP10.xyz, _TMP54);
    _TMP29 = float((_d_edge >= 0.00000000E+00));
    _a0376 = (_TMP5.xyz - _TMP13.xyz)*(_TMP11.xyz - _TMP4.xyz);
    _b0376 = (_TMP3.xyz - _TMP10.xyz)*(_TMP14.xyz - _TMP6.xyz);
    _TMP30 = _a0376 + _TMP29*(_b0376 - _a0376);
    _min_sample = _TMP365 + (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP30;
    _TMP55 = max(_TMP13.xyz, _TMP14.xyz);
    _TMP56 = max(_TMP11.xyz, _TMP55);
    _TMP377 = max(_TMP10.xyz, _TMP56);
    _TMP32 = float((_d_edge >= 0.00000000E+00));
    _a0388 = (_TMP5.xyz - _TMP13.xyz)*(_TMP11.xyz - _TMP4.xyz);
    _b0388 = (_TMP3.xyz - _TMP10.xyz)*(_TMP14.xyz - _TMP6.xyz);
    _TMP33 = _a0388 + _TMP32*(_b0388 - _a0388);
    _max_sample = _TMP377 - (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP33;
    _TMP57 = min(_max_sample, _color1);
    _TMP389 = max(_min_sample, _TMP57);
    _ret_0 = vec4(_TMP389.x, _TMP389.y, _TMP389.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
