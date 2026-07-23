// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/super-xbr -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/super-xbr/super-xbr-adaptive-pass2.cg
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
//var float XBR_EDGE_SHP :  : _XBR_EDGE_SHP : -1 : 1
//var float XBR_TEXTURE_SHP :  : _XBR_TEXTURE_SHP : -1 : 1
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
vec3 _TMP67;
vec3 _TMP43;
float _TMP42;
vec3 _TMP64;
vec3 _TMP63;
vec3 _TMP40;
float _TMP39;
vec3 _TMP66;
vec3 _TMP65;
vec3 _TMP37;
vec3 _TMP35;
float _TMP36;
float _TMP34;
float _TMP31;
float _TMP68;
float _TMP30;
float _TMP28;
float _TMP20;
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
float _TMP114;
float _TMP118;
float _TMP122;
float _TMP126;
float _TMP130;
float _TMP134;
float _TMP138;
float _TMP142;
float _TMP146;
float _TMP150;
float _TMP154;
float _TMP158;
float _TMP162;
float _TMP166;
float _TMP170;
float _TMP174;
float _TMP180;
float _a0183;
float _TMP184;
float _a0187;
float _TMP188;
float _a0191;
float _TMP192;
float _a0195;
float _TMP204;
float _a0207;
float _TMP208;
float _a0211;
float _TMP212;
float _a0215;
float _TMP216;
float _a0219;
float _TMP220;
float _a0223;
float _TMP234;
float _a0237;
float _TMP238;
float _a0241;
float _TMP242;
float _a0245;
float _TMP246;
float _a0249;
float _TMP258;
float _a0261;
float _TMP262;
float _a0265;
float _TMP266;
float _a0269;
float _TMP270;
float _a0273;
float _TMP274;
float _a0277;
float _TMP288;
float _a0291;
float _TMP292;
float _a0295;
float _TMP296;
float _a0299;
float _TMP300;
float _a0303;
float _TMP304;
float _a0307;
float _TMP308;
float _a0311;
float _TMP314;
float _a0317;
float _TMP318;
float _a0321;
float _TMP322;
float _a0325;
float _TMP326;
float _a0329;
float _TMP330;
float _a0333;
float _TMP334;
float _a0337;
float _x0343;
float _TMP344;
float _TMP350;
float _a0353;
float _TMP354;
float _a0357;
float _TMP358;
float _a0361;
float _TMP362;
float _a0365;
vec3 _TMP366;
float _TMP374;
float _a0377;
float _TMP378;
float _a0381;
vec3 _TMP384;
float _x0391;
float _TMP392;
float _x0401;
float _TMP402;
vec3 _r0409;
vec3 _r0411;
vec3 _r0413;
vec3 _r0415;
float _t0425;
vec3 _TMP426;
vec3 _a0437;
vec3 _b0437;
vec3 _TMP438;
vec3 _a0449;
vec3 _b0449;
vec3 _TMP450;
uniform float _XBR_EDGE_STR;
uniform float _XBR_EDGE_SHP;
uniform float _XBR_TEXTURE_SHP;
uniform float _XBR_ANTI_RINGING;

 // main procedure, the original name was main_fragment
void main()
{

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
    vec3 _TMP78[4];
    vec3 _TMP79[4];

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
    _TMP114 = dot(_TMP4.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP118 = dot(_TMP5.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP122 = dot(_TMP8.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP126 = dot(_TMP12.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP130 = dot(_TMP13.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP134 = dot(_TMP10.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP138 = dot(_TMP14.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP142 = dot(_TMP15.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP146 = dot(_TMP11.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP150 = dot(_TMP0.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP154 = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP158 = dot(_TMP1.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP162 = dot(_TMP6.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP166 = dot(_TMP2.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP170 = dot(_TMP9.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP174 = dot(_TMP3.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _a0183 = _TMP126 - _TMP118;
    _TMP180 = abs(_a0183);
    _a0187 = _TMP126 - _TMP134;
    _TMP184 = abs(_a0187);
    _a0191 = _TMP142 - _TMP162;
    _TMP188 = abs(_a0191);
    _a0195 = _TMP142 - _TMP170;
    _TMP192 = abs(_a0195);
    _a0207 = _TMP138 - _TMP158;
    _TMP204 = abs(_a0207);
    _a0211 = _TMP166 - _TMP130;
    _TMP208 = abs(_a0211);
    _a0215 = _TMP138 - _TMP130;
    _TMP212 = abs(_a0215);
    _a0219 = _TMP134 - _TMP118;
    _TMP216 = abs(_a0219);
    _a0223 = _TMP162 - _TMP170;
    _TMP220 = abs(_a0223);
    _TMP16 = _TMP180 + _TMP184 + _TMP188 + _TMP192 + _TMP204 + _TMP208 + 3.00000000E+00*_TMP212 + -2.00000000E+00*(_TMP216 + _TMP220);
    _a0237 = _TMP130 - _TMP146;
    _TMP234 = abs(_a0237);
    _a0241 = _TMP130 - _TMP114;
    _TMP238 = abs(_a0241);
    _a0245 = _TMP138 - _TMP122;
    _TMP242 = abs(_a0245);
    _a0249 = _TMP138 - _TMP154;
    _TMP246 = abs(_a0249);
    _a0261 = _TMP126 - _TMP174;
    _TMP258 = abs(_a0261);
    _a0265 = _TMP150 - _TMP142;
    _TMP262 = abs(_a0265);
    _a0269 = _TMP126 - _TMP142;
    _TMP266 = abs(_a0269);
    _a0273 = _TMP114 - _TMP146;
    _TMP270 = abs(_a0273);
    _a0277 = _TMP122 - _TMP154;
    _TMP274 = abs(_a0277);
    _TMP17 = _TMP234 + _TMP238 + _TMP242 + _TMP246 + _TMP258 + _TMP262 + 3.00000000E+00*_TMP266 + -2.00000000E+00*(_TMP270 + _TMP274);
    _d_edge = _TMP16 - _TMP17;
    _a0291 = _TMP130 - _TMP142;
    _TMP288 = abs(_a0291);
    _a0295 = _TMP126 - _TMP138;
    _TMP292 = abs(_a0295);
    _a0299 = _TMP130 - _TMP118;
    _TMP296 = abs(_a0299);
    _a0303 = _TMP142 - _TMP154;
    _TMP300 = abs(_a0303);
    _a0307 = _TMP126 - _TMP114;
    _TMP304 = abs(_a0307);
    _a0311 = _TMP138 - _TMP162;
    _TMP308 = abs(_a0311);
    _TMP18 = 3.00000000E+00*(_TMP288 + _TMP292) + _TMP296 + _TMP300 + _TMP304 + _TMP308;
    _a0317 = _TMP126 - _TMP130;
    _TMP314 = abs(_a0317);
    _a0321 = _TMP138 - _TMP142;
    _TMP318 = abs(_a0321);
    _a0325 = _TMP126 - _TMP122;
    _TMP322 = abs(_a0325);
    _a0329 = _TMP130 - _TMP170;
    _TMP326 = abs(_a0329);
    _a0333 = _TMP138 - _TMP134;
    _TMP330 = abs(_a0333);
    _a0337 = _TMP142 - _TMP146;
    _TMP334 = abs(_a0337);
    _TMP19 = 3.00000000E+00*(_TMP314 + _TMP318) + _TMP322 + _TMP326 + _TMP330 + _TMP334;
    _hv_edge = _TMP18 - _TMP19;
    _limits = _XBR_EDGE_STR + 9.99999997E-07;
    _TMP20 = abs(_d_edge);
    _x0343 = _TMP20/_limits;
    _TMP68 = min(1.00000000E+00, _x0343);
    _TMP344 = max(0.00000000E+00, _TMP68);
    _edge_strength = _TMP344*_TMP344*(3.00000000E+00 - 2.00000000E+00*_TMP344);
    _a0353 = _TMP126 - _TMP130;
    _TMP350 = abs(_a0353);
    _a0357 = _TMP126 - _TMP142;
    _TMP354 = abs(_a0357);
    _a0361 = _TMP126 - _TMP138;
    _TMP358 = abs(_a0361);
    _a0365 = _TMP130 - _TMP138;
    _TMP362 = abs(_a0365);
    _TMP63 = max(vec3(_TMP358, _TMP358, _TMP358), vec3(_TMP362, _TMP362, _TMP362));
    _TMP64 = max(vec3(_TMP354, _TMP354, _TMP354), _TMP63);
    _TMP366 = max(vec3(_TMP350, _TMP350, _TMP350), _TMP64);
    _a0377 = _TMP130 - _TMP142;
    _TMP374 = abs(_a0377);
    _a0381 = _TMP138 - _TMP142;
    _TMP378 = abs(_a0381);
    _TMP28 = max(_TMP374, _TMP378);
    _TMP384 = max(_TMP366, vec3(_TMP28, _TMP28, _TMP28));
    _contrast = (_TMP384/(_TMP126 + 1.00000005E-03)).x;
    _x0391 = _contrast/6.00000024E-01;
    _TMP68 = min(1.00000000E+00, _x0391);
    _TMP392 = max(0.00000000E+00, _TMP68);
    _TMP30 = _TMP392*_TMP392*(3.00000000E+00 - 2.00000000E+00*_TMP392);
    _wgt1 = 1.29632995E-01*(_TMP30*_XBR_EDGE_SHP + _XBR_TEXTURE_SHP);
    _x0401 = _contrast/6.00000024E-01;
    _TMP68 = min(1.00000000E+00, _x0401);
    _TMP402 = max(0.00000000E+00, _TMP68);
    _TMP31 = _TMP402*_TMP402*(3.00000000E+00 - 2.00000000E+00*_TMP402);
    _wgt2 = 8.75339955E-02*(_TMP31*_XBR_EDGE_SHP + _XBR_TEXTURE_SHP);
    _w1 = vec4(-_wgt1, _wgt1 + 5.00000000E-01, _wgt1 + 5.00000000E-01, -_wgt1);
    _w2 = vec4(-_wgt2, _wgt2 + 2.50000000E-01, _wgt2 + 2.50000000E-01, -_wgt2);
    _r0409 = _w1.x*_TMP2.xyz;
    _r0409 = _r0409 + _w1.y*_TMP14.xyz;
    _r0409 = _r0409 + _w1.z*_TMP13.xyz;
    _r0409 = _r0409 + _w1.w*_TMP1.xyz;
    _r0411 = _w1.x*_TMP0.xyz;
    _r0411 = _r0411 + _w1.y*_TMP12.xyz;
    _r0411 = _r0411 + _w1.z*_TMP15.xyz;
    _r0411 = _r0411 + _w1.w*_TMP3.xyz;
    _TMP79[0] = _TMP0.xyz + 2.00000000E+00*(_TMP8.xyz + _TMP10.xyz) + _TMP2.xyz;
    _TMP79[1] = _TMP4.xyz + 2.00000000E+00*(_TMP12.xyz + _TMP14.xyz) + _TMP6.xyz;
    _TMP79[2] = _TMP5.xyz + 2.00000000E+00*(_TMP13.xyz + _TMP15.xyz) + _TMP7.xyz;
    _TMP79[3] = _TMP1.xyz + 2.00000000E+00*(_TMP9.xyz + _TMP11.xyz) + _TMP3.xyz;
    _r0413 = _w2.x*_TMP79[0];
    _r0413 = _r0413 + _w2.y*_TMP79[1];
    _r0413 = _r0413 + _w2.z*_TMP79[2];
    _r0413 = _r0413 + _w2.w*_TMP79[3];
    _c31 = _r0413/3.00000000E+00;
    _TMP78[0] = _TMP0.xyz + 2.00000000E+00*(_TMP5.xyz + _TMP4.xyz) + _TMP1.xyz;
    _TMP78[1] = _TMP8.xyz + 2.00000000E+00*(_TMP13.xyz + _TMP12.xyz) + _TMP9.xyz;
    _TMP78[2] = _TMP10.xyz + 2.00000000E+00*(_TMP15.xyz + _TMP14.xyz) + _TMP11.xyz;
    _TMP78[3] = _TMP2.xyz + 2.00000000E+00*(_TMP7.xyz + _TMP6.xyz) + _TMP3.xyz;
    _r0415 = _w2.x*_TMP78[0];
    _r0415 = _r0415 + _w2.y*_TMP78[1];
    _r0415 = _r0415 + _w2.z*_TMP78[2];
    _r0415 = _r0415 + _w2.w*_TMP78[3];
    _c41 = _r0415/3.00000000E+00;
    _TMP34 = float((_d_edge >= 0.00000000E+00));
    _TMP35 = _r0409 + _TMP34*(_r0411 - _r0409);
    _TMP36 = float((_hv_edge >= 0.00000000E+00));
    _TMP37 = _c31 + _TMP36*(_c41 - _c31);
    _t0425 = 1.00000000E+00 - _edge_strength;
    _color1 = _TMP35 + _t0425*(_TMP37 - _TMP35);
    _TMP65 = min(_TMP14.xyz, _TMP15.xyz);
    _TMP66 = min(_TMP13.xyz, _TMP65);
    _TMP426 = min(_TMP12.xyz, _TMP66);
    _TMP39 = float((_d_edge >= 0.00000000E+00));
    _a0437 = (_TMP2.xyz - _TMP14.xyz)*(_TMP13.xyz - _TMP1.xyz);
    _b0437 = (_TMP0.xyz - _TMP12.xyz)*(_TMP15.xyz - _TMP3.xyz);
    _TMP40 = _a0437 + _TMP39*(_b0437 - _a0437);
    _min_sample = _TMP426 + (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP40;
    _TMP63 = max(_TMP14.xyz, _TMP15.xyz);
    _TMP64 = max(_TMP13.xyz, _TMP63);
    _TMP438 = max(_TMP12.xyz, _TMP64);
    _TMP42 = float((_d_edge >= 0.00000000E+00));
    _a0449 = (_TMP2.xyz - _TMP14.xyz)*(_TMP13.xyz - _TMP1.xyz);
    _b0449 = (_TMP0.xyz - _TMP12.xyz)*(_TMP15.xyz - _TMP3.xyz);
    _TMP43 = _a0449 + _TMP42*(_b0449 - _a0449);
    _max_sample = _TMP438 - (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP43;
    _TMP67 = min(_max_sample, _color1);
    _TMP450 = max(_min_sample, _TMP67);
    _ret_0 = vec4(_TMP450.x, _TMP450.y, _TMP450.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
