// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/super-xbr -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/super-xbr/super-xbr-pass0.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.IN
//semantic XBR_EDGE_STR
//semantic XBR_WEIGHT
//semantic XBR_EDGE_SHP
//semantic XBR_TEXTURE_SHP
//semantic XBR_ANTI_RINGING
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 1 : 1
//var float XBR_EDGE_STR :  : _XBR_EDGE_STR : -1 : 1
//var float XBR_WEIGHT :  : _XBR_WEIGHT : -1 : 1
//var float XBR_ANTI_RINGING :  : _XBR_ANTI_RINGING : -1 : 1
//var float4 VAR.color : $vin.COLOR :  : 0 : 0
//var float2 VAR.texCoord : $vin.TEXCOORD0 :  : 0 : 0
//var float4 VAR.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VAR.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VAR.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VAR.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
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
vec3 _TMP30;
float _TMP29;
vec3 _TMP53;
vec3 _TMP52;
vec3 _TMP27;
float _TMP26;
vec3 _TMP51;
vec3 _TMP50;
vec3 _TMP24;
vec3 _TMP22;
float _TMP23;
float _TMP21;
float _TMP20;
float _TMP55;
float _TMP19;
float _TMP18;
float _TMP17;
float _TMP16;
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
vec4 _TMP0;
uniform sampler2D _s01;
float _TMP101;
float _TMP105;
float _TMP109;
float _TMP113;
float _TMP117;
float _TMP121;
float _TMP125;
float _TMP129;
float _TMP133;
float _TMP137;
float _TMP141;
float _TMP145;
float _TMP149;
float _TMP153;
float _TMP157;
float _TMP161;
float _TMP167;
float _a0170;
float _TMP171;
float _a0174;
float _TMP175;
float _a0178;
float _TMP179;
float _a0182;
float _TMP183;
float _a0186;
float _TMP187;
float _a0190;
float _TMP191;
float _a0194;
float _TMP195;
float _a0198;
float _TMP199;
float _a0202;
float _TMP203;
float _a0206;
float _TMP207;
float _a0210;
float _TMP211;
float _a0214;
float _TMP215;
float _a0218;
float _TMP221;
float _a0224;
float _TMP225;
float _a0228;
float _TMP229;
float _a0232;
float _TMP233;
float _a0236;
float _TMP237;
float _a0240;
float _TMP241;
float _a0244;
float _TMP245;
float _a0248;
float _TMP249;
float _a0252;
float _TMP253;
float _a0256;
float _TMP257;
float _a0260;
float _TMP261;
float _a0264;
float _TMP265;
float _a0268;
float _TMP269;
float _a0272;
float _TMP275;
float _a0278;
float _TMP279;
float _a0282;
float _TMP283;
float _a0286;
float _TMP287;
float _a0290;
float _TMP291;
float _a0294;
float _TMP295;
float _a0298;
float _TMP301;
float _a0304;
float _TMP305;
float _a0308;
float _TMP309;
float _a0312;
float _TMP313;
float _a0316;
float _TMP317;
float _a0320;
float _TMP321;
float _a0324;
float _x0330;
float _TMP331;
vec3 _r0338;
vec3 _r0340;
vec3 _r0342;
vec3 _r0344;
float _t0354;
vec3 _TMP355;
vec3 _a0366;
vec3 _b0366;
vec3 _TMP367;
vec3 _a0378;
vec3 _b0378;
vec3 _TMP379;
uniform float _XBR_EDGE_STR;
uniform float _XBR_WEIGHT;
uniform float _XBR_ANTI_RINGING;

 // main procedure, the original name was main_fragment
void main()
{

    float _d_edge;
    float _hv_edge;
    float _limits;
    float _edge_strength;
    vec4 _w1;
    vec4 _w2;
    vec3 _color1;
    vec3 _min_sample;
    vec3 _max_sample;
    vec3 _TMP65[4];
    vec3 _TMP66[4];

    _TMP0 = texture2D(_s01, gl_TexCoord[1].xy);
    _TMP1 = texture2D(_s01, gl_TexCoord[1].zy);
    _TMP2 = texture2D(_s01, gl_TexCoord[1].xw);
    _TMP3 = texture2D(_s01, gl_TexCoord[1].zw);
    _TMP4 = texture2D(_s01, gl_TexCoord[2].xy);
    _TMP5 = texture2D(_s01, gl_TexCoord[2].zy);
    _TMP6 = texture2D(_s01, gl_TexCoord[2].xw);
    _TMP7 = texture2D(_s01, gl_TexCoord[2].zw);
    _TMP8 = texture2D(_s01, gl_TexCoord[3].xy);
    _TMP9 = texture2D(_s01, gl_TexCoord[3].zy);
    _TMP10 = texture2D(_s01, gl_TexCoord[3].xw);
    _TMP11 = texture2D(_s01, gl_TexCoord[3].zw);
    _TMP12 = texture2D(_s01, gl_TexCoord[4].xy);
    _TMP13 = texture2D(_s01, gl_TexCoord[4].zy);
    _TMP14 = texture2D(_s01, gl_TexCoord[4].xw);
    _TMP15 = texture2D(_s01, gl_TexCoord[4].zw);
    _TMP101 = dot(_TMP4.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP105 = dot(_TMP5.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP109 = dot(_TMP8.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP113 = dot(_TMP12.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP117 = dot(_TMP13.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP121 = dot(_TMP10.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP125 = dot(_TMP14.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP129 = dot(_TMP15.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP133 = dot(_TMP11.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP137 = dot(_TMP0.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP141 = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP145 = dot(_TMP1.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP149 = dot(_TMP6.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP153 = dot(_TMP2.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP157 = dot(_TMP9.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP161 = dot(_TMP3.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _a0170 = _TMP113 - _TMP105;
    _TMP167 = abs(_a0170);
    _a0174 = _TMP113 - _TMP121;
    _TMP171 = abs(_a0174);
    _a0178 = _TMP129 - _TMP149;
    _TMP175 = abs(_a0178);
    _a0182 = _TMP129 - _TMP157;
    _TMP179 = abs(_a0182);
    _a0186 = _TMP117 - _TMP145;
    _TMP183 = abs(_a0186);
    _a0190 = _TMP153 - _TMP125;
    _TMP187 = abs(_a0190);
    _a0194 = _TMP125 - _TMP145;
    _TMP191 = abs(_a0194);
    _a0198 = _TMP153 - _TMP117;
    _TMP195 = abs(_a0198);
    _a0202 = _TMP125 - _TMP117;
    _TMP199 = abs(_a0202);
    _a0206 = _TMP121 - _TMP105;
    _TMP203 = abs(_a0206);
    _a0210 = _TMP149 - _TMP157;
    _TMP207 = abs(_a0210);
    _a0214 = _TMP109 - _TMP101;
    _TMP211 = abs(_a0214);
    _a0218 = _TMP141 - _TMP133;
    _TMP215 = abs(_a0218);
    _TMP16 = 2.00000000E+00*(_TMP167 + _TMP171 + _TMP175 + _TMP179) + _TMP183 + _TMP187 + -(_TMP191 + _TMP195) + 4.00000000E+00*_TMP199 + -(_TMP203 + _TMP207) + _TMP211 + _TMP215;
    _a0224 = _TMP117 - _TMP133;
    _TMP221 = abs(_a0224);
    _a0228 = _TMP117 - _TMP101;
    _TMP225 = abs(_a0228);
    _a0232 = _TMP125 - _TMP109;
    _TMP229 = abs(_a0232);
    _a0236 = _TMP125 - _TMP141;
    _TMP233 = abs(_a0236);
    _a0240 = _TMP129 - _TMP161;
    _TMP237 = abs(_a0240);
    _a0244 = _TMP137 - _TMP113;
    _TMP241 = abs(_a0244);
    _a0248 = _TMP113 - _TMP161;
    _TMP245 = abs(_a0248);
    _a0252 = _TMP137 - _TMP129;
    _TMP249 = abs(_a0252);
    _a0256 = _TMP113 - _TMP129;
    _TMP253 = abs(_a0256);
    _a0260 = _TMP101 - _TMP133;
    _TMP257 = abs(_a0260);
    _a0264 = _TMP109 - _TMP141;
    _TMP261 = abs(_a0264);
    _a0268 = _TMP105 - _TMP157;
    _TMP265 = abs(_a0268);
    _a0272 = _TMP121 - _TMP149;
    _TMP269 = abs(_a0272);
    _TMP17 = 2.00000000E+00*(_TMP221 + _TMP225 + _TMP229 + _TMP233) + _TMP237 + _TMP241 + -(_TMP245 + _TMP249) + 4.00000000E+00*_TMP253 + -(_TMP257 + _TMP261) + _TMP265 + _TMP269;
    _d_edge = _TMP16 - _TMP17;
    _a0278 = _TMP117 - _TMP129;
    _TMP275 = abs(_a0278);
    _a0282 = _TMP113 - _TMP125;
    _TMP279 = abs(_a0282);
    _a0286 = _TMP117 - _TMP105;
    _TMP283 = abs(_a0286);
    _a0290 = _TMP129 - _TMP141;
    _TMP287 = abs(_a0290);
    _a0294 = _TMP113 - _TMP101;
    _TMP291 = abs(_a0294);
    _a0298 = _TMP125 - _TMP149;
    _TMP295 = abs(_a0298);
    _TMP18 = 4.00000000E+00*(_TMP275 + _TMP279) + 2.00000000E+00*(_TMP283 + _TMP287 + _TMP291 + _TMP295);
    _a0304 = _TMP113 - _TMP117;
    _TMP301 = abs(_a0304);
    _a0308 = _TMP125 - _TMP129;
    _TMP305 = abs(_a0308);
    _a0312 = _TMP113 - _TMP109;
    _TMP309 = abs(_a0312);
    _a0316 = _TMP117 - _TMP157;
    _TMP313 = abs(_a0316);
    _a0320 = _TMP125 - _TMP121;
    _TMP317 = abs(_a0320);
    _a0324 = _TMP129 - _TMP133;
    _TMP321 = abs(_a0324);
    _TMP19 = 4.00000000E+00*(_TMP301 + _TMP305) + 2.00000000E+00*(_TMP309 + _TMP313 + _TMP317 + _TMP321);
    _hv_edge = _TMP18 - _TMP19;
    _limits = _XBR_EDGE_STR + 9.99999997E-07;
    _TMP20 = abs(_d_edge);
    _x0330 = _TMP20/_limits;
    _TMP55 = min(1.00000000E+00, _x0330);
    _TMP331 = max(0.00000000E+00, _TMP55);
    _edge_strength = _TMP331*_TMP331*(3.00000000E+00 - 2.00000000E+00*_TMP331);
    _w1 = vec4(-((_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01), (_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01 + 5.00000000E-01, (_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01 + 5.00000000E-01, -((_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01));
    _w2 = vec4(-(((_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01)/2.00000000E+00), ((_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01)/2.00000000E+00 + 2.50000000E-01, ((_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01)/2.00000000E+00 + 2.50000000E-01, -(((_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01)/2.00000000E+00));
    _r0338 = _w1.x*_TMP2.xyz;
    _r0338 = _r0338 + _w1.y*_TMP14.xyz;
    _r0338 = _r0338 + _w1.z*_TMP13.xyz;
    _r0338 = _r0338 + _w1.w*_TMP1.xyz;
    _r0340 = _w1.x*_TMP0.xyz;
    _r0340 = _r0340 + _w1.y*_TMP12.xyz;
    _r0340 = _r0340 + _w1.z*_TMP15.xyz;
    _r0340 = _r0340 + _w1.w*_TMP3.xyz;
    _TMP66[0] = _TMP8.xyz + _TMP10.xyz;
    _TMP66[1] = _TMP12.xyz + _TMP14.xyz;
    _TMP66[2] = _TMP13.xyz + _TMP15.xyz;
    _TMP66[3] = _TMP9.xyz + _TMP11.xyz;
    _r0342 = _w2.x*_TMP66[0];
    _r0342 = _r0342 + _w2.y*_TMP66[1];
    _r0342 = _r0342 + _w2.z*_TMP66[2];
    _r0342 = _r0342 + _w2.w*_TMP66[3];
    _TMP65[0] = _TMP5.xyz + _TMP4.xyz;
    _TMP65[1] = _TMP13.xyz + _TMP12.xyz;
    _TMP65[2] = _TMP15.xyz + _TMP14.xyz;
    _TMP65[3] = _TMP7.xyz + _TMP6.xyz;
    _r0344 = _w2.x*_TMP65[0];
    _r0344 = _r0344 + _w2.y*_TMP65[1];
    _r0344 = _r0344 + _w2.z*_TMP65[2];
    _r0344 = _r0344 + _w2.w*_TMP65[3];
    _TMP21 = float((_d_edge >= 0.00000000E+00));
    _TMP22 = _r0338 + _TMP21*(_r0340 - _r0338);
    _TMP23 = float((_hv_edge >= 0.00000000E+00));
    _TMP24 = _r0342 + _TMP23*(_r0344 - _r0342);
    _t0354 = 1.00000000E+00 - _edge_strength;
    _color1 = _TMP22 + _t0354*(_TMP24 - _TMP22);
    _TMP50 = min(_TMP14.xyz, _TMP15.xyz);
    _TMP51 = min(_TMP13.xyz, _TMP50);
    _TMP355 = min(_TMP12.xyz, _TMP51);
    _TMP26 = float((_d_edge >= 0.00000000E+00));
    _a0366 = (_TMP2.xyz - _TMP14.xyz)*(_TMP13.xyz - _TMP1.xyz);
    _b0366 = (_TMP0.xyz - _TMP12.xyz)*(_TMP15.xyz - _TMP3.xyz);
    _TMP27 = _a0366 + _TMP26*(_b0366 - _a0366);
    _min_sample = _TMP355 + (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP27;
    _TMP52 = max(_TMP14.xyz, _TMP15.xyz);
    _TMP53 = max(_TMP13.xyz, _TMP52);
    _TMP367 = max(_TMP12.xyz, _TMP53);
    _TMP29 = float((_d_edge >= 0.00000000E+00));
    _a0378 = (_TMP2.xyz - _TMP14.xyz)*(_TMP13.xyz - _TMP1.xyz);
    _b0378 = (_TMP0.xyz - _TMP12.xyz)*(_TMP15.xyz - _TMP3.xyz);
    _TMP30 = _a0378 + _TMP29*(_b0378 - _a0378);
    _max_sample = _TMP367 - (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP30;
    _TMP54 = min(_max_sample, _color1);
    _TMP379 = max(_min_sample, _TMP54);
    _ret_0 = vec4(_TMP379.x, _TMP379.y, _TMP379.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
