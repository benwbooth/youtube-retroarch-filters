// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-lv2-fast.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic XBR_SCALE
//semantic XBR_Y_WEIGHT
//semantic XBR_EQ_THRESHOLD
//semantic XBR_LV2_COEFFICIENT
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float XBR_SCALE :  : _XBR_SCALE : -1 : 1
//var float XBR_Y_WEIGHT :  : _XBR_Y_WEIGHT : -1 : 1
//var float XBR_EQ_THRESHOLD :  : _XBR_EQ_THRESHOLD : -1 : 1
//var float XBR_LV2_COEFFICIENT :  : _XBR_LV2_COEFFICIENT : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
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
    vec4 _Color;
};

vec4 _ret_0;
float _TMP30;
float _TMP29;
float _TMP28;
vec3 _TMP27;
vec3 _TMP26;
vec3 _TMP25;
vec3 _TMP24;
vec4 _TMP23;
vec4 _TMP22;
vec4 _TMP35;
bvec4 _TMP15;
bvec4 _TMP14;
bvec4 _TMP13;
bvec4 _TMP12;
bvec4 _TMP11;
bvec4 _TMP10;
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
vec2 _x0049;
vec4 _r0069;
vec3 _v0069;
vec4 _r0079;
vec3 _v0079;
vec4 _r0089;
vec3 _v0089;
vec4 _TMP100;
vec4 _a0103;
vec4 _TMP106;
vec4 _a0109;
vec4 _TMP112;
vec4 _a0115;
vec4 _TMP118;
vec4 _a0121;
vec4 _TMP124;
vec4 _a0127;
vec4 _TMP130;
vec4 _a0133;
vec4 _x0135;
vec4 _TMP136;
vec4 _x0143;
vec4 _TMP144;
vec4 _x0151;
vec4 _TMP152;
vec4 _x0159;
vec4 _TMP160;
vec4 _TMP168;
vec4 _a0171;
vec4 _TMP172;
vec4 _a0175;
vec4 _TMP176;
vec4 _a0179;
vec4 _TMP182;
vec4 _a0185;
vec4 _TMP186;
vec4 _a0189;
vec4 _TMP190;
vec4 _a0193;
vec4 _TMP194;
vec4 _a0197;
vec4 _TMP198;
vec4 _a0201;
vec4 _TMP202;
vec4 _a0205;
vec4 _TMP206;
vec4 _a0209;
vec4 _TMP210;
vec4 _a0213;
vec4 _TMP214;
vec4 _a0217;
float _t0225;
float _t0229;
float _t0233;
float _t0237;
vec3 _df0241;
vec3 _a0243;
vec3 _df0245;
vec3 _a0247;
uniform float _XBR_SCALE;
uniform float _XBR_Y_WEIGHT;
uniform float _XBR_EQ_THRESHOLD;
uniform float _XBR_LV2_COEFFICIENT;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{

    bvec4 _edri;
    bvec4 _edr;
    bvec4 _edr_left;
    bvec4 _edr_up;
    bvec4 _px;
    bvec4 _interp_restriction_lv0;
    bvec4 _interp_restriction_lv1;
    bvec4 _interp_restriction_lv2_left;
    bvec4 _interp_restriction_lv2_up;
    vec4 _fx;
    vec4 _fx_left;
    vec4 _fx_up;
    vec4 _delta;
    vec4 _deltaL;
    vec2 _fp;
    vec4 _fx45i;
    vec4 _fx45;
    vec4 _fx30;
    vec4 _fx60;
    vec4 _wd1;
    vec4 _wd2;
    vec4 _maximos;
    vec3 _res1;
    vec3 _res2;
    vec3 _res;

    _delta = vec4(1.00000000E+00/_XBR_SCALE, 1.00000000E+00/_XBR_SCALE, 1.00000000E+00/_XBR_SCALE, 1.00000000E+00/_XBR_SCALE);
    _deltaL = vec4(5.00000000E-01/_XBR_SCALE, 1.00000000E+00/_XBR_SCALE, 5.00000000E-01/_XBR_SCALE, 1.00000000E+00/_XBR_SCALE);
    _x0049 = gl_TexCoord[0].xy*_IN1._texture_size;
    _fp = fract(_x0049);
    _TMP0 = texture2D(_decal, gl_TexCoord[1].xw);
    _TMP1 = texture2D(_decal, gl_TexCoord[1].yw);
    _TMP2 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP3 = texture2D(_decal, gl_TexCoord[2].xw);
    _TMP4 = texture2D(_decal, gl_TexCoord[2].yw);
    _TMP5 = texture2D(_decal, gl_TexCoord[2].zw);
    _TMP6 = texture2D(_decal, gl_TexCoord[3].xw);
    _TMP7 = texture2D(_decal, gl_TexCoord[3].yw);
    _TMP8 = texture2D(_decal, gl_TexCoord[3].zw);
    _v0069 = _XBR_Y_WEIGHT*vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02);
    _r0069.x = dot(_TMP1.xyz, _v0069);
    _r0069.y = dot(_TMP3.xyz, _v0069);
    _r0069.z = dot(_TMP7.xyz, _v0069);
    _r0069.w = dot(_TMP5.xyz, _v0069);
    _v0079 = _XBR_Y_WEIGHT*vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02);
    _r0079.x = dot(_TMP2.xyz, _v0079);
    _r0079.y = dot(_TMP0.xyz, _v0079);
    _r0079.z = dot(_TMP6.xyz, _v0079);
    _r0079.w = dot(_TMP8.xyz, _v0079);
    _v0089 = _XBR_Y_WEIGHT*vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02);
    _r0089.x = dot(_TMP4.xyz, _v0089);
    _r0089.y = dot(_TMP4.xyz, _v0089);
    _r0089.z = dot(_TMP4.xyz, _v0089);
    _r0089.w = dot(_TMP4.xyz, _v0089);
    _fx = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp.x;
    _fx_left = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp.x;
    _fx_up = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp.x;
    _interp_restriction_lv0 = bvec4(_r0089.x != _r0069.w && _r0089.x != _r0069.z, _r0089.y != _r0069.x && _r0089.y != _r0069.w, _r0089.z != _r0069.y && _r0089.z != _r0069.x, _r0089.w != _r0069.z && _r0089.w != _r0069.y);
    _a0103 = _r0069.wxyz - _r0069;
    _TMP100 = abs(_a0103);
    _TMP10 = bvec4(_TMP100.x < _XBR_EQ_THRESHOLD, _TMP100.y < _XBR_EQ_THRESHOLD, _TMP100.z < _XBR_EQ_THRESHOLD, _TMP100.w < _XBR_EQ_THRESHOLD);
    _a0109 = _r0069.wxyz - _r0079;
    _TMP106 = abs(_a0109);
    _TMP11 = bvec4(_TMP106.x < _XBR_EQ_THRESHOLD, _TMP106.y < _XBR_EQ_THRESHOLD, _TMP106.z < _XBR_EQ_THRESHOLD, _TMP106.w < _XBR_EQ_THRESHOLD);
    _a0115 = _r0069.zwxy - _r0069.yzwx;
    _TMP112 = abs(_a0115);
    _TMP12 = bvec4(_TMP112.x < _XBR_EQ_THRESHOLD, _TMP112.y < _XBR_EQ_THRESHOLD, _TMP112.z < _XBR_EQ_THRESHOLD, _TMP112.w < _XBR_EQ_THRESHOLD);
    _a0121 = _r0069.zwxy - _r0079.zwxy;
    _TMP118 = abs(_a0121);
    _TMP13 = bvec4(_TMP118.x < _XBR_EQ_THRESHOLD, _TMP118.y < _XBR_EQ_THRESHOLD, _TMP118.z < _XBR_EQ_THRESHOLD, _TMP118.w < _XBR_EQ_THRESHOLD);
    _a0127 = _r0089 - _r0079.zwxy;
    _TMP124 = abs(_a0127);
    _TMP14 = bvec4(_TMP124.x < _XBR_EQ_THRESHOLD, _TMP124.y < _XBR_EQ_THRESHOLD, _TMP124.z < _XBR_EQ_THRESHOLD, _TMP124.w < _XBR_EQ_THRESHOLD);
    _a0133 = _r0089 - _r0079;
    _TMP130 = abs(_a0133);
    _TMP15 = bvec4(_TMP130.x < _XBR_EQ_THRESHOLD, _TMP130.y < _XBR_EQ_THRESHOLD, _TMP130.z < _XBR_EQ_THRESHOLD, _TMP130.w < _XBR_EQ_THRESHOLD);
    _interp_restriction_lv1 = bvec4(_interp_restriction_lv0.x && (!_TMP10.x && !_TMP11.x || !_TMP12.x && !_TMP13.x || _TMP14.x || _TMP15.x), _interp_restriction_lv0.y && (!_TMP10.y && !_TMP11.y || !_TMP12.y && !_TMP13.y || _TMP14.y || _TMP15.y), _interp_restriction_lv0.z && (!_TMP10.z && !_TMP11.z || !_TMP12.z && !_TMP13.z || _TMP14.z || _TMP15.z), _interp_restriction_lv0.w && (!_TMP10.w && !_TMP11.w || !_TMP12.w && !_TMP13.w || _TMP14.w || _TMP15.w));
    _interp_restriction_lv2_left = bvec4(_r0089.x != _r0079.z && _r0069.y != _r0079.z, _r0089.y != _r0079.w && _r0069.z != _r0079.w, _r0089.z != _r0079.x && _r0069.w != _r0079.x, _r0089.w != _r0079.y && _r0069.x != _r0079.y);
    _interp_restriction_lv2_up = bvec4(_r0089.x != _r0079.x && _r0069.x != _r0079.x, _r0089.y != _r0079.y && _r0069.y != _r0079.y, _r0089.z != _r0079.z && _r0069.z != _r0079.z, _r0089.w != _r0079.w && _r0069.w != _r0079.w);
    _x0135 = (((_fx + _delta) - vec4( 1.50000000E+00, 5.00000000E-01, -5.00000000E-01, 5.00000000E-01)) - vec4( 2.50000000E-01, 2.50000000E-01, 2.50000000E-01, 2.50000000E-01))/(2.00000000E+00*_delta);
    _TMP35 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0135);
    _TMP136 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP35);
    _x0143 = ((_fx + _delta) - vec4( 1.50000000E+00, 5.00000000E-01, -5.00000000E-01, 5.00000000E-01))/(2.00000000E+00*_delta);
    _TMP35 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0143);
    _TMP144 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP35);
    _x0151 = ((_fx_left + _deltaL) - vec4( 1.00000000E+00, 1.00000000E+00, -5.00000000E-01, 0.00000000E+00))/(2.00000000E+00*_deltaL);
    _TMP35 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0151);
    _TMP152 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP35);
    _x0159 = ((_fx_up + _deltaL.yxwz) - vec4( 2.00000000E+00, 0.00000000E+00, -1.00000000E+00, 5.00000000E-01))/(2.00000000E+00*_deltaL.yxwz);
    _TMP35 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0159);
    _TMP160 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP35);
    _a0171 = _r0079.zwxy - _r0089;
    _TMP168 = abs(_a0171);
    _a0175 = _r0089 - _r0079;
    _TMP172 = abs(_a0175);
    _a0179 = _r0069.zwxy - _r0069.wxyz;
    _TMP176 = abs(_a0179);
    _wd1 = _TMP168 + _TMP172 + 3.00000000E+00*_TMP176;
    _a0185 = _r0069 - _r0069.wxyz;
    _TMP182 = abs(_a0185);
    _a0189 = _r0069.yzwx - _r0069.zwxy;
    _TMP186 = abs(_a0189);
    _a0193 = _r0089 - _r0079.wxyz;
    _TMP190 = abs(_a0193);
    _wd2 = _TMP182 + _TMP186 + 3.00000000E+00*_TMP190;
    _edri = bvec4(_wd1.x <= _wd2.x && _interp_restriction_lv0.x, _wd1.y <= _wd2.y && _interp_restriction_lv0.y, _wd1.z <= _wd2.z && _interp_restriction_lv0.z, _wd1.w <= _wd2.w && _interp_restriction_lv0.w);
    _edr = bvec4(_wd1.x < _wd2.x && _interp_restriction_lv1.x, _wd1.y < _wd2.y && _interp_restriction_lv1.y, _wd1.z < _wd2.z && _interp_restriction_lv1.z, _wd1.w < _wd2.w && _interp_restriction_lv1.w);
    _a0197 = _r0069.wxyz - _r0079.zwxy;
    _TMP194 = abs(_a0197);
    _a0201 = _r0069.zwxy - _r0079;
    _TMP198 = abs(_a0201);
    _edr_left = bvec4((_XBR_LV2_COEFFICIENT*_TMP194).x <= _TMP198.x && _interp_restriction_lv2_left.x && _edr.x, (_XBR_LV2_COEFFICIENT*_TMP194).y <= _TMP198.y && _interp_restriction_lv2_left.y && _edr.y, (_XBR_LV2_COEFFICIENT*_TMP194).z <= _TMP198.z && _interp_restriction_lv2_left.z && _edr.z, (_XBR_LV2_COEFFICIENT*_TMP194).w <= _TMP198.w && _interp_restriction_lv2_left.w && _edr.w);
    _a0205 = _r0069.wxyz - _r0079.zwxy;
    _TMP202 = abs(_a0205);
    _a0209 = _r0069.zwxy - _r0079;
    _TMP206 = abs(_a0209);
    _edr_up = bvec4(_TMP202.x >= (_XBR_LV2_COEFFICIENT*_TMP206).x && _interp_restriction_lv2_up.x && _edr.x, _TMP202.y >= (_XBR_LV2_COEFFICIENT*_TMP206).y && _interp_restriction_lv2_up.y && _edr.y, _TMP202.z >= (_XBR_LV2_COEFFICIENT*_TMP206).z && _interp_restriction_lv2_up.z && _edr.z, _TMP202.w >= (_XBR_LV2_COEFFICIENT*_TMP206).w && _interp_restriction_lv2_up.w && _edr.w);
    _fx45 = vec4(float(_edr.x), float(_edr.y), float(_edr.z), float(_edr.w))*_TMP144;
    _fx30 = vec4(float(_edr_left.x), float(_edr_left.y), float(_edr_left.z), float(_edr_left.w))*_TMP152;
    _fx60 = vec4(float(_edr_up.x), float(_edr_up.y), float(_edr_up.z), float(_edr_up.w))*_TMP160;
    _fx45i = vec4(float(_edri.x), float(_edri.y), float(_edri.z), float(_edri.w))*_TMP136;
    _a0213 = _r0089 - _r0069.wxyz;
    _TMP210 = abs(_a0213);
    _a0217 = _r0089 - _r0069.zwxy;
    _TMP214 = abs(_a0217);
    _px = bvec4(_TMP210.x <= _TMP214.x, _TMP210.y <= _TMP214.y, _TMP210.z <= _TMP214.z, _TMP210.w <= _TMP214.w);
    _TMP22 = max(_fx30, _fx60);
    _TMP23 = max(_fx45, _fx45i);
    _maximos = max(_TMP22, _TMP23);
    _t0225 = float(_px.x);
    _TMP24 = _TMP7.xyz + _t0225*(_TMP5.xyz - _TMP7.xyz);
    _res1 = _TMP4.xyz + _maximos.x*(_TMP24 - _TMP4.xyz);
    _t0229 = float(_px.z);
    _TMP25 = _TMP1.xyz + _t0229*(_TMP3.xyz - _TMP1.xyz);
    _res1 = _res1 + _maximos.z*(_TMP25 - _res1);
    _t0233 = float(_px.y);
    _TMP26 = _TMP5.xyz + _t0233*(_TMP1.xyz - _TMP5.xyz);
    _res2 = _TMP4.xyz + _maximos.y*(_TMP26 - _TMP4.xyz);
    _t0237 = float(_px.w);
    _TMP27 = _TMP3.xyz + _t0237*(_TMP7.xyz - _TMP3.xyz);
    _res2 = _res2 + _maximos.w*(_TMP27 - _res2);
    _a0243 = _TMP4.xyz - _res1;
    _df0241 = abs(_a0243);
    _TMP28 = _df0241.x + _df0241.y + _df0241.z;
    _a0247 = _TMP4.xyz - _res2;
    _df0245 = abs(_a0247);
    _TMP29 = _df0245.x + _df0245.y + _df0245.z;
    _TMP30 = float((_TMP29 >= _TMP28));
    _res = _res1 + _TMP30*(_res2 - _res1);
    _ret_0 = vec4(_res.x, _res.y, _res.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
