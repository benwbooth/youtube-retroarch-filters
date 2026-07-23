// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-lv3.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic XBR_Y_WEIGHT
//semantic XBR_EQ_THRESHOLD
//semantic XBR_EQ_THRESHOLD2
//semantic XBR_LV2_COEFFICIENT
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float XBR_Y_WEIGHT :  : _XBR_Y_WEIGHT : -1 : 1
//var float XBR_EQ_THRESHOLD :  : _XBR_EQ_THRESHOLD : -1 : 1
//var float XBR_EQ_THRESHOLD2 :  : _XBR_EQ_THRESHOLD2 : -1 : 1
//var float XBR_LV2_COEFFICIENT :  : _XBR_LV2_COEFFICIENT : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VOUT.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VOUT.t5 : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float4 VOUT.t6 : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
//var float4 VOUT.t7 : $vin.TEXCOORD7 : TEXCOORD7 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord;
    vec4 _t1;
    vec4 _t2;
    vec4 _t3;
    vec4 _t4;
    vec4 _t5;
    vec4 _t6;
    vec4 _t7;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP57;
float _TMP56;
float _TMP55;
vec3 _TMP54;
vec3 _TMP53;
vec3 _TMP52;
vec3 _TMP51;
vec3 _TMP50;
vec3 _TMP49;
vec3 _TMP48;
vec3 _TMP47;
vec4 _TMP46;
vec4 _TMP45;
vec4 _TMP44;
vec4 _TMP37;
vec4 _TMP36;
vec4 _TMP65;
bvec4 _TMP35;
bvec4 _TMP34;
bvec4 _TMP33;
bvec4 _TMP32;
bvec4 _TMP31;
bvec4 _TMP30;
bvec4 _TMP29;
bvec4 _TMP28;
bvec4 _TMP27;
bvec4 _TMP26;
bvec4 _TMP25;
bvec4 _TMP24;
bvec4 _TMP23;
bvec4 _TMP22;
bvec4 _TMP21;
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
vec4 _TMP0;
uniform input _IN1;
vec2 _x0083;
vec4 _r0127;
vec3 _v0127;
vec4 _r0137;
vec3 _v0137;
vec4 _r0147;
vec3 _v0147;
vec4 _r0157;
vec3 _v0157;
vec4 _r0167;
vec3 _v0167;
vec4 _r0177;
vec3 _v0177;
vec4 _TMP188;
vec4 _a0191;
vec4 _TMP194;
vec4 _a0197;
vec4 _TMP200;
vec4 _a0203;
vec4 _TMP206;
vec4 _a0209;
vec4 _TMP212;
vec4 _a0215;
vec4 _TMP218;
vec4 _a0221;
vec4 _TMP224;
vec4 _a0227;
vec4 _TMP230;
vec4 _a0233;
vec4 _TMP236;
vec4 _a0239;
vec4 _TMP242;
vec4 _a0245;
vec4 _TMP248;
vec4 _a0251;
vec4 _TMP254;
vec4 _a0257;
vec4 _TMP260;
vec4 _a0263;
vec4 _TMP266;
vec4 _a0269;
vec4 _TMP272;
vec4 _a0275;
vec4 _x0279;
vec4 _TMP280;
vec4 _x0289;
vec4 _TMP290;
vec4 _x0299;
vec4 _TMP300;
vec4 _x0309;
vec4 _TMP310;
vec4 _x0319;
vec4 _TMP320;
vec4 _TMP328;
vec4 _a0331;
vec4 _TMP332;
vec4 _a0335;
vec4 _TMP336;
vec4 _a0339;
vec4 _TMP340;
vec4 _a0343;
vec4 _TMP344;
vec4 _a0347;
vec4 _TMP350;
vec4 _a0353;
vec4 _TMP354;
vec4 _a0357;
vec4 _TMP358;
vec4 _a0361;
vec4 _TMP362;
vec4 _a0365;
vec4 _TMP366;
vec4 _a0369;
vec4 _TMP370;
vec4 _a0373;
vec4 _TMP374;
vec4 _a0377;
vec4 _TMP378;
vec4 _a0381;
vec4 _TMP382;
vec4 _a0385;
vec4 _TMP386;
vec4 _a0389;
vec4 _TMP390;
vec4 _a0393;
vec3 _df0407;
vec3 _a0409;
vec3 _df0411;
vec3 _a0413;
uniform float _XBR_Y_WEIGHT;
uniform float _XBR_EQ_THRESHOLD;
uniform float _XBR_EQ_THRESHOLD2;
uniform float _XBR_LV2_COEFFICIENT;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{

    bvec4 _edr;
    bvec4 _edr_left;
    bvec4 _edr_up;
    bvec4 _px;
    bvec4 _interp_restriction_lv1;
    bvec4 _interp_restriction_lv2_left;
    bvec4 _interp_restriction_lv2_up;
    bvec4 _interp_restriction_lv3_left;
    bvec4 _interp_restriction_lv3_up;
    bvec4 _nc;
    bvec4 _nc30;
    bvec4 _nc60;
    bvec4 _nc45;
    bvec4 _nc15;
    bvec4 _nc75;
    vec4 _fx;
    vec4 _fx_left;
    vec4 _fx_up;
    vec4 _fx3_left;
    vec4 _fx3_up;
    vec3 _res1;
    vec3 _res2;
    vec3 _pix1;
    vec3 _pix2;
    float _blend1;
    float _blend2;
    vec2 _fp;
    vec4 _fx45;
    vec4 _fx30;
    vec4 _fx60;
    vec4 _fx15;
    vec4 _fx75;
    vec4 _final45;
    vec4 _final30;
    vec4 _final60;
    vec4 _final15;
    vec4 _final75;
    vec4 _maximo;
    vec3 _res;

    _x0083 = gl_TexCoord[0].xy*_IN1._texture_size;
    _fp = fract(_x0083);
    _TMP0 = texture2D(_decal, gl_TexCoord[1].xw);
    _TMP1 = texture2D(_decal, gl_TexCoord[1].yw);
    _TMP2 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP3 = texture2D(_decal, gl_TexCoord[2].xw);
    _TMP4 = texture2D(_decal, gl_TexCoord[2].yw);
    _TMP5 = texture2D(_decal, gl_TexCoord[2].zw);
    _TMP6 = texture2D(_decal, gl_TexCoord[3].xw);
    _TMP7 = texture2D(_decal, gl_TexCoord[3].yw);
    _TMP8 = texture2D(_decal, gl_TexCoord[3].zw);
    _TMP9 = texture2D(_decal, gl_TexCoord[4].xw);
    _TMP10 = texture2D(_decal, gl_TexCoord[4].yw);
    _TMP11 = texture2D(_decal, gl_TexCoord[4].zw);
    _TMP12 = texture2D(_decal, gl_TexCoord[5].xw);
    _TMP13 = texture2D(_decal, gl_TexCoord[5].yw);
    _TMP14 = texture2D(_decal, gl_TexCoord[5].zw);
    _TMP15 = texture2D(_decal, gl_TexCoord[6].xy);
    _TMP16 = texture2D(_decal, gl_TexCoord[6].xz);
    _TMP17 = texture2D(_decal, gl_TexCoord[6].xw);
    _TMP18 = texture2D(_decal, gl_TexCoord[7].xy);
    _TMP19 = texture2D(_decal, gl_TexCoord[7].xz);
    _TMP20 = texture2D(_decal, gl_TexCoord[7].xw);
    _v0127 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _r0127.x = dot(_TMP4.xyz, _v0127);
    _r0127.y = dot(_TMP6.xyz, _v0127);
    _r0127.z = dot(_TMP10.xyz, _v0127);
    _r0127.w = dot(_TMP8.xyz, _v0127);
    _v0137 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _r0137.x = dot(_TMP5.xyz, _v0137);
    _r0137.y = dot(_TMP3.xyz, _v0137);
    _r0137.z = dot(_TMP9.xyz, _v0137);
    _r0137.w = dot(_TMP11.xyz, _v0137);
    _v0147 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _r0147.x = dot(_TMP7.xyz, _v0147);
    _r0147.y = dot(_TMP7.xyz, _v0147);
    _r0147.z = dot(_TMP7.xyz, _v0147);
    _r0147.w = dot(_TMP7.xyz, _v0147);
    _v0157 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _r0157.x = dot(_TMP20.xyz, _v0157);
    _r0157.y = dot(_TMP2.xyz, _v0157);
    _r0157.z = dot(_TMP15.xyz, _v0157);
    _r0157.w = dot(_TMP12.xyz, _v0157);
    _v0167 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _r0167.x = dot(_TMP14.xyz, _v0167);
    _r0167.y = dot(_TMP18.xyz, _v0167);
    _r0167.z = dot(_TMP0.xyz, _v0167);
    _r0167.w = dot(_TMP17.xyz, _v0167);
    _v0177 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _r0177.x = dot(_TMP13.xyz, _v0177);
    _r0177.y = dot(_TMP19.xyz, _v0177);
    _r0177.z = dot(_TMP1.xyz, _v0177);
    _r0177.w = dot(_TMP16.xyz, _v0177);
    _fx = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp.x;
    _fx_left = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp.x;
    _fx_up = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp.x;
    _fx3_left = vec4( 6.00000000E+00, -2.00000000E+00, -6.00000000E+00, 2.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 6.00000000E+00, -2.00000000E+00, -6.00000000E+00)*_fp.x;
    _fx3_up = vec4( 2.00000000E+00, -6.00000000E+00, -2.00000000E+00, 6.00000000E+00)*_fp.y + vec4( 6.00000000E+00, 2.00000000E+00, -6.00000000E+00, -2.00000000E+00)*_fp.x;
    _a0191 = _r0127.wxyz - _r0127;
    _TMP188 = abs(_a0191);
    _TMP21 = bvec4(_TMP188.x < _XBR_EQ_THRESHOLD, _TMP188.y < _XBR_EQ_THRESHOLD, _TMP188.z < _XBR_EQ_THRESHOLD, _TMP188.w < _XBR_EQ_THRESHOLD);
    _a0197 = _r0127.wxyz - _r0137;
    _TMP194 = abs(_a0197);
    _TMP22 = bvec4(_TMP194.x < _XBR_EQ_THRESHOLD, _TMP194.y < _XBR_EQ_THRESHOLD, _TMP194.z < _XBR_EQ_THRESHOLD, _TMP194.w < _XBR_EQ_THRESHOLD);
    _a0203 = _r0127.zwxy - _r0127.yzwx;
    _TMP200 = abs(_a0203);
    _TMP23 = bvec4(_TMP200.x < _XBR_EQ_THRESHOLD, _TMP200.y < _XBR_EQ_THRESHOLD, _TMP200.z < _XBR_EQ_THRESHOLD, _TMP200.w < _XBR_EQ_THRESHOLD);
    _a0209 = _r0127.zwxy - _r0137.zwxy;
    _TMP206 = abs(_a0209);
    _TMP24 = bvec4(_TMP206.x < _XBR_EQ_THRESHOLD, _TMP206.y < _XBR_EQ_THRESHOLD, _TMP206.z < _XBR_EQ_THRESHOLD, _TMP206.w < _XBR_EQ_THRESHOLD);
    _a0215 = _r0147 - _r0137.wxyz;
    _TMP212 = abs(_a0215);
    _TMP25 = bvec4(_TMP212.x < _XBR_EQ_THRESHOLD, _TMP212.y < _XBR_EQ_THRESHOLD, _TMP212.z < _XBR_EQ_THRESHOLD, _TMP212.w < _XBR_EQ_THRESHOLD);
    _a0221 = _r0127.wxyz - _r0177.yzwx;
    _TMP218 = abs(_a0221);
    _TMP26 = bvec4(_TMP218.x < _XBR_EQ_THRESHOLD, _TMP218.y < _XBR_EQ_THRESHOLD, _TMP218.z < _XBR_EQ_THRESHOLD, _TMP218.w < _XBR_EQ_THRESHOLD);
    _a0227 = _r0127.wxyz - _r0157;
    _TMP224 = abs(_a0227);
    _TMP27 = bvec4(_TMP224.x < _XBR_EQ_THRESHOLD, _TMP224.y < _XBR_EQ_THRESHOLD, _TMP224.z < _XBR_EQ_THRESHOLD, _TMP224.w < _XBR_EQ_THRESHOLD);
    _a0233 = _r0127.zwxy - _r0177;
    _TMP230 = abs(_a0233);
    _TMP28 = bvec4(_TMP230.x < _XBR_EQ_THRESHOLD, _TMP230.y < _XBR_EQ_THRESHOLD, _TMP230.z < _XBR_EQ_THRESHOLD, _TMP230.w < _XBR_EQ_THRESHOLD);
    _a0239 = _r0127.zwxy - _r0167;
    _TMP236 = abs(_a0239);
    _TMP29 = bvec4(_TMP236.x < _XBR_EQ_THRESHOLD, _TMP236.y < _XBR_EQ_THRESHOLD, _TMP236.z < _XBR_EQ_THRESHOLD, _TMP236.w < _XBR_EQ_THRESHOLD);
    _a0245 = _r0147 - _r0137.zwxy;
    _TMP242 = abs(_a0245);
    _TMP30 = bvec4(_TMP242.x < _XBR_EQ_THRESHOLD, _TMP242.y < _XBR_EQ_THRESHOLD, _TMP242.z < _XBR_EQ_THRESHOLD, _TMP242.w < _XBR_EQ_THRESHOLD);
    _a0251 = _r0147 - _r0137;
    _TMP248 = abs(_a0251);
    _TMP31 = bvec4(_TMP248.x < _XBR_EQ_THRESHOLD, _TMP248.y < _XBR_EQ_THRESHOLD, _TMP248.z < _XBR_EQ_THRESHOLD, _TMP248.w < _XBR_EQ_THRESHOLD);
    _interp_restriction_lv1 = bvec4(_r0147.x != _r0127.w && _r0147.x != _r0127.z && (!_TMP21.x && !_TMP22.x || !_TMP23.x && !_TMP24.x || _TMP25.x && (!_TMP26.x && !_TMP27.x || !_TMP28.x && !_TMP29.x) || _TMP30.x || _TMP31.x), _r0147.y != _r0127.x && _r0147.y != _r0127.w && (!_TMP21.y && !_TMP22.y || !_TMP23.y && !_TMP24.y || _TMP25.y && (!_TMP26.y && !_TMP27.y || !_TMP28.y && !_TMP29.y) || _TMP30.y || _TMP31.y), _r0147.z != _r0127.y && _r0147.z != _r0127.x && (!_TMP21.z && !_TMP22.z || !_TMP23.z && !_TMP24.z || _TMP25.z && (!_TMP26.z && !_TMP27.z || !_TMP28.z && !_TMP29.z) || _TMP30.z || _TMP31.z), _r0147.w != _r0127.z && _r0147.w != _r0127.y && (!_TMP21.w && !_TMP22.w || !_TMP23.w && !_TMP24.w || _TMP25.w && (!_TMP26.w && !_TMP27.w || !_TMP28.w && !_TMP29.w) || _TMP30.w || _TMP31.w));
    _interp_restriction_lv2_left = bvec4(_r0147.x != _r0137.z && _r0127.y != _r0137.z, _r0147.y != _r0137.w && _r0127.z != _r0137.w, _r0147.z != _r0137.x && _r0127.w != _r0137.x, _r0147.w != _r0137.y && _r0127.x != _r0137.y);
    _interp_restriction_lv2_up = bvec4(_r0147.x != _r0137.x && _r0127.x != _r0137.x, _r0147.y != _r0137.y && _r0127.y != _r0137.y, _r0147.z != _r0137.z && _r0127.z != _r0137.z, _r0147.w != _r0137.w && _r0127.w != _r0137.w);
    _a0257 = _r0137.zwxy - _r0167.wxyz;
    _TMP254 = abs(_a0257);
    _TMP32 = bvec4(_TMP254.x < _XBR_EQ_THRESHOLD2, _TMP254.y < _XBR_EQ_THRESHOLD2, _TMP254.z < _XBR_EQ_THRESHOLD2, _TMP254.w < _XBR_EQ_THRESHOLD2);
    _a0263 = _r0177.wxyz - _r0167.wxyz;
    _TMP260 = abs(_a0263);
    _TMP33 = bvec4(_TMP260.x < _XBR_EQ_THRESHOLD2, _TMP260.y < _XBR_EQ_THRESHOLD2, _TMP260.z < _XBR_EQ_THRESHOLD2, _TMP260.w < _XBR_EQ_THRESHOLD2);
    _interp_restriction_lv3_left = bvec4(_TMP32.x && !_TMP33.x, _TMP32.y && !_TMP33.y, _TMP32.z && !_TMP33.z, _TMP32.w && !_TMP33.w);
    _a0269 = _r0137 - _r0157.yzwx;
    _TMP266 = abs(_a0269);
    _TMP34 = bvec4(_TMP266.x < _XBR_EQ_THRESHOLD2, _TMP266.y < _XBR_EQ_THRESHOLD2, _TMP266.z < _XBR_EQ_THRESHOLD2, _TMP266.w < _XBR_EQ_THRESHOLD2);
    _a0275 = _r0177.zwxy - _r0157.yzwx;
    _TMP272 = abs(_a0275);
    _TMP35 = bvec4(_TMP272.x < _XBR_EQ_THRESHOLD2, _TMP272.y < _XBR_EQ_THRESHOLD2, _TMP272.z < _XBR_EQ_THRESHOLD2, _TMP272.w < _XBR_EQ_THRESHOLD2);
    _interp_restriction_lv3_up = bvec4(_TMP34.x && !_TMP35.x, _TMP34.y && !_TMP35.y, _TMP34.z && !_TMP35.z, _TMP34.w && !_TMP35.w);
    _x0279 = (_fx - vec4( 1.10000002E+00, 9.99999940E-02, -8.99999976E-01, 9.99999940E-02))/vec4( 7.99999952E-01, 7.99999952E-01, 7.99999952E-01, 7.99999952E-01);
    _TMP65 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0279);
    _TMP280 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP65);
    _fx45 = _TMP280*_TMP280*(3.00000000E+00 - 2.00000000E+00*_TMP280);
    _x0289 = (_fx_left - vec4( 6.00000024E-01, 6.00000024E-01, -8.99999976E-01, -4.00000006E-01))/vec4( 7.99999952E-01, 7.99999952E-01, 7.99999952E-01, 8.00000012E-01);
    _TMP65 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0289);
    _TMP290 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP65);
    _fx30 = _TMP290*_TMP290*(3.00000000E+00 - 2.00000000E+00*_TMP290);
    _x0299 = (_fx_up - vec4( 1.60000002E+00, -4.00000006E-01, -1.39999998E+00, 9.99999940E-02))/vec4( 8.00000072E-01, 8.00000012E-01, 7.99999952E-01, 7.99999952E-01);
    _TMP65 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0299);
    _TMP300 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP65);
    _fx60 = _TMP300*_TMP300*(3.00000000E+00 - 2.00000000E+00*_TMP300);
    _x0309 = (_fx3_left - vec4( 4.59999990E+00, 2.59999990E+00, -3.40000010E+00, -1.39999998E+00))/vec4( 8.00000191E-01, 8.00000191E-01, 8.00000191E-01, 7.99999952E-01);
    _TMP65 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0309);
    _TMP310 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP65);
    _fx15 = _TMP310*_TMP310*(3.00000000E+00 - 2.00000000E+00*_TMP310);
    _x0319 = (_fx3_up - vec4( 4.59999990E+00, -1.39999998E+00, -3.40000010E+00, 2.59999990E+00))/vec4( 8.00000191E-01, 7.99999952E-01, 8.00000191E-01, 8.00000191E-01);
    _TMP65 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0319);
    _TMP320 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP65);
    _fx75 = _TMP320*_TMP320*(3.00000000E+00 - 2.00000000E+00*_TMP320);
    _a0331 = _r0147 - _r0137;
    _TMP328 = abs(_a0331);
    _a0335 = _r0147 - _r0137.zwxy;
    _TMP332 = abs(_a0335);
    _a0339 = _r0137.wxyz - _r0177;
    _TMP336 = abs(_a0339);
    _a0343 = _r0137.wxyz - _r0177.yzwx;
    _TMP340 = abs(_a0343);
    _a0347 = _r0127.zwxy - _r0127.wxyz;
    _TMP344 = abs(_a0347);
    _TMP36 = _TMP328 + _TMP332 + _TMP336 + _TMP340 + 4.00000000E+00*_TMP344;
    _a0353 = _r0127.zwxy - _r0127.yzwx;
    _TMP350 = abs(_a0353);
    _a0357 = _r0127.zwxy - _r0167;
    _TMP354 = abs(_a0357);
    _a0361 = _r0127.wxyz - _r0157;
    _TMP358 = abs(_a0361);
    _a0365 = _r0127.wxyz - _r0127;
    _TMP362 = abs(_a0365);
    _a0369 = _r0147 - _r0137.wxyz;
    _TMP366 = abs(_a0369);
    _TMP37 = _TMP350 + _TMP354 + _TMP358 + _TMP362 + 4.00000000E+00*_TMP366;
    _edr = bvec4(_TMP36.x < _TMP37.x && _interp_restriction_lv1.x, _TMP36.y < _TMP37.y && _interp_restriction_lv1.y, _TMP36.z < _TMP37.z && _interp_restriction_lv1.z, _TMP36.w < _TMP37.w && _interp_restriction_lv1.w);
    _a0373 = _r0127.wxyz - _r0137.zwxy;
    _TMP370 = abs(_a0373);
    _a0377 = _r0127.zwxy - _r0137;
    _TMP374 = abs(_a0377);
    _edr_left = bvec4((_XBR_LV2_COEFFICIENT*_TMP370).x <= _TMP374.x && _interp_restriction_lv2_left.x, (_XBR_LV2_COEFFICIENT*_TMP370).y <= _TMP374.y && _interp_restriction_lv2_left.y, (_XBR_LV2_COEFFICIENT*_TMP370).z <= _TMP374.z && _interp_restriction_lv2_left.z, (_XBR_LV2_COEFFICIENT*_TMP370).w <= _TMP374.w && _interp_restriction_lv2_left.w);
    _a0381 = _r0127.wxyz - _r0137.zwxy;
    _TMP378 = abs(_a0381);
    _a0385 = _r0127.zwxy - _r0137;
    _TMP382 = abs(_a0385);
    _edr_up = bvec4(_TMP378.x >= (_XBR_LV2_COEFFICIENT*_TMP382).x && _interp_restriction_lv2_up.x, _TMP378.y >= (_XBR_LV2_COEFFICIENT*_TMP382).y && _interp_restriction_lv2_up.y, _TMP378.z >= (_XBR_LV2_COEFFICIENT*_TMP382).z && _interp_restriction_lv2_up.z, _TMP378.w >= (_XBR_LV2_COEFFICIENT*_TMP382).w && _interp_restriction_lv2_up.w);
    _nc45 = bvec4(_edr.x && bool(_fx45.x), _edr.y && bool(_fx45.y), _edr.z && bool(_fx45.z), _edr.w && bool(_fx45.w));
    _nc30 = bvec4(_edr.x && _edr_left.x && bool(_fx30.x), _edr.y && _edr_left.y && bool(_fx30.y), _edr.z && _edr_left.z && bool(_fx30.z), _edr.w && _edr_left.w && bool(_fx30.w));
    _nc60 = bvec4(_edr.x && _edr_up.x && bool(_fx60.x), _edr.y && _edr_up.y && bool(_fx60.y), _edr.z && _edr_up.z && bool(_fx60.z), _edr.w && _edr_up.w && bool(_fx60.w));
    _nc15 = bvec4(_edr.x && _edr_left.x && _interp_restriction_lv3_left.x && bool(_fx15.x), _edr.y && _edr_left.y && _interp_restriction_lv3_left.y && bool(_fx15.y), _edr.z && _edr_left.z && _interp_restriction_lv3_left.z && bool(_fx15.z), _edr.w && _edr_left.w && _interp_restriction_lv3_left.w && bool(_fx15.w));
    _nc75 = bvec4(_edr.x && _edr_up.x && _interp_restriction_lv3_up.x && bool(_fx75.x), _edr.y && _edr_up.y && _interp_restriction_lv3_up.y && bool(_fx75.y), _edr.z && _edr_up.z && _interp_restriction_lv3_up.z && bool(_fx75.z), _edr.w && _edr_up.w && _interp_restriction_lv3_up.w && bool(_fx75.w));
    _a0389 = _r0147 - _r0127.wxyz;
    _TMP386 = abs(_a0389);
    _a0393 = _r0147 - _r0127.zwxy;
    _TMP390 = abs(_a0393);
    _px = bvec4(_TMP386.x <= _TMP390.x, _TMP386.y <= _TMP390.y, _TMP386.z <= _TMP390.z, _TMP386.w <= _TMP390.w);
    _nc = bvec4(_nc75.x || _nc15.x || _nc30.x || _nc60.x || _nc45.x, _nc75.y || _nc15.y || _nc30.y || _nc60.y || _nc45.y, _nc75.z || _nc15.z || _nc30.z || _nc60.z || _nc45.z, _nc75.w || _nc15.w || _nc30.w || _nc60.w || _nc45.w);
    _final45 = vec4(float(_nc45.x), float(_nc45.y), float(_nc45.z), float(_nc45.w))*_fx45;
    _final30 = vec4(float(_nc30.x), float(_nc30.y), float(_nc30.z), float(_nc30.w))*_fx30;
    _final60 = vec4(float(_nc60.x), float(_nc60.y), float(_nc60.z), float(_nc60.w))*_fx60;
    _final15 = vec4(float(_nc15.x), float(_nc15.y), float(_nc15.z), float(_nc15.w))*_fx15;
    _final75 = vec4(float(_nc75.x), float(_nc75.y), float(_nc75.z), float(_nc75.w))*_fx75;
    _TMP44 = max(_final15, _final75);
    _TMP45 = max(_final30, _final60);
    _TMP46 = max(_TMP44, _TMP45);
    _maximo = max(_TMP46, _final45);
    if (_nc.x) { // if begin
        if (_px.x) { // if begin
            _TMP47 = _TMP8.xyz;
        } else {
            _TMP47 = _TMP10.xyz;
        } // end if
        _pix1 = _TMP47;
        _blend1 = _maximo.x;
    } else {
        if (_nc.y) { // if begin
            if (_px.y) { // if begin
                _TMP48 = _TMP4.xyz;
            } else {
                _TMP48 = _TMP8.xyz;
            } // end if
            _pix1 = _TMP48;
            _blend1 = _maximo.y;
        } else {
            if (_nc.z) { // if begin
                if (_px.z) { // if begin
                    _TMP49 = _TMP6.xyz;
                } else {
                    _TMP49 = _TMP4.xyz;
                } // end if
                _pix1 = _TMP49;
                _blend1 = _maximo.z;
            } else {
                if (_nc.w) { // if begin
                    if (_px.w) { // if begin
                        _TMP50 = _TMP10.xyz;
                    } else {
                        _TMP50 = _TMP6.xyz;
                    } // end if
                    _pix1 = _TMP50;
                    _blend1 = _maximo.w;
                } // end if
            } // end if
        } // end if
    } // end if
    if (_nc.w) { // if begin
        if (_px.w) { // if begin
            _TMP51 = _TMP10.xyz;
        } else {
            _TMP51 = _TMP6.xyz;
        } // end if
        _pix2 = _TMP51;
        _blend2 = _maximo.w;
    } else {
        if (_nc.z) { // if begin
            if (_px.z) { // if begin
                _TMP52 = _TMP6.xyz;
            } else {
                _TMP52 = _TMP4.xyz;
            } // end if
            _pix2 = _TMP52;
            _blend2 = _maximo.z;
        } else {
            if (_nc.y) { // if begin
                if (_px.y) { // if begin
                    _TMP53 = _TMP4.xyz;
                } else {
                    _TMP53 = _TMP8.xyz;
                } // end if
                _pix2 = _TMP53;
                _blend2 = _maximo.y;
            } else {
                if (_nc.x) { // if begin
                    if (_px.x) { // if begin
                        _TMP54 = _TMP8.xyz;
                    } else {
                        _TMP54 = _TMP10.xyz;
                    } // end if
                    _pix2 = _TMP54;
                    _blend2 = _maximo.x;
                } // end if
            } // end if
        } // end if
    } // end if
    _res1 = _TMP7.xyz + _blend1*(_pix1 - _TMP7.xyz);
    _res2 = _TMP7.xyz + _blend2*(_pix2 - _TMP7.xyz);
    _a0409 = _TMP7.xyz - _res1;
    _df0407 = abs(_a0409);
    _TMP55 = _df0407.x + _df0407.y + _df0407.z;
    _a0413 = _TMP7.xyz - _res2;
    _df0411 = abs(_a0413);
    _TMP56 = _df0411.x + _df0411.y + _df0411.z;
    _TMP57 = float((_TMP56 >= _TMP55));
    _res = _res1 + _TMP57*(_res2 - _res1);
    _ret_0 = vec4(_res.x, _res.y, _res.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
