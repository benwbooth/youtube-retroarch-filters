// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-lv2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//semantic XBR_SCALE
//semantic XBR_Y_WEIGHT
//semantic XBR_EQ_THRESHOLD
//semantic XBR_LV2_COEFFICIENT
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float XBR_SCALE :  : _XBR_SCALE : -1 : 1
//var float XBR_Y_WEIGHT :  : _XBR_Y_WEIGHT : -1 : 1
//var float XBR_EQ_THRESHOLD :  : _XBR_EQ_THRESHOLD : -1 : 1
//var float XBR_LV2_COEFFICIENT :  : _XBR_LV2_COEFFICIENT : -1 : 1
//var float4 VAR.color : $vin.COLOR :  : 0 : 0
//var float2 VAR.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VAR.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VAR.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VAR.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VAR.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VAR.t5 : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float4 VAR.t6 : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
//var float4 VAR.t7 : $vin.TEXCOORD7 : TEXCOORD7 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
};

struct out_vertex {
    vec4 _color;
    vec2 _texCoord;
    vec4 _t1;
    vec4 _t2;
    vec4 _t3;
    vec4 _t4;
    vec4 _t5;
    vec4 _t6;
    vec4 _t7;
};

vec4 _ret_0;
float _TMP38;
float _TMP37;
float _TMP36;
vec3 _TMP35;
vec3 _TMP34;
vec3 _TMP33;
vec3 _TMP32;
vec4 _TMP31;
vec4 _TMP30;
bvec4 _TMP27;
bvec4 _TMP24;
vec4 _TMP45;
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
uniform sampler2D _decal1;
uniform input _IN1;
vec2 _x0061;
vec4 _r0105;
vec3 _v0105;
vec4 _r0115;
vec3 _v0115;
vec4 _r0125;
vec3 _v0125;
vec4 _r0135;
vec3 _v0135;
vec4 _r0145;
vec3 _v0145;
vec4 _r0155;
vec3 _v0155;
vec4 _x0165;
vec4 _TMP166;
vec4 _x0173;
vec4 _TMP174;
vec4 _x0181;
vec4 _TMP182;
vec4 _x0189;
vec4 _TMP190;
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
vec4 _TMP220;
vec4 _a0223;
vec4 _TMP224;
vec4 _a0227;
vec4 _TMP228;
vec4 _a0231;
vec4 _TMP232;
vec4 _a0235;
vec4 _TMP236;
vec4 _a0239;
vec4 _TMP240;
vec4 _a0243;
vec4 _TMP244;
vec4 _a0247;
vec4 _TMP250;
vec4 _a0253;
vec4 _TMP254;
vec4 _a0257;
vec4 _TMP258;
vec4 _a0261;
vec4 _TMP264;
vec4 _a0267;
vec4 _TMP268;
vec4 _a0271;
vec4 _TMP272;
vec4 _a0275;
float _t0283;
float _t0287;
float _t0291;
float _t0295;
vec3 _df0299;
vec3 _a0301;
vec3 _df0303;
vec3 _a0305;
uniform float _XBR_SCALE;
uniform float _XBR_Y_WEIGHT;
uniform float _XBR_EQ_THRESHOLD;
uniform float _XBR_LV2_COEFFICIENT;

 // main procedure, the original name was main_fragment
void main()
{

    bvec4 _edri;
    bvec4 _edr;
    bvec4 _edr_left;
    bvec4 _edr_up;
    bvec4 _px;
    bvec4 _interp_restriction_lv0;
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
    _x0061 = gl_TexCoord[0].xy*_IN1._texture_size;
    _fp = fract(_x0061);
    _TMP0 = texture2D(_decal1, gl_TexCoord[1].xw);
    _TMP1 = texture2D(_decal1, gl_TexCoord[1].yw);
    _TMP2 = texture2D(_decal1, gl_TexCoord[1].zw);
    _TMP3 = texture2D(_decal1, gl_TexCoord[2].xw);
    _TMP4 = texture2D(_decal1, gl_TexCoord[2].yw);
    _TMP5 = texture2D(_decal1, gl_TexCoord[2].zw);
    _TMP6 = texture2D(_decal1, gl_TexCoord[3].xw);
    _TMP7 = texture2D(_decal1, gl_TexCoord[3].yw);
    _TMP8 = texture2D(_decal1, gl_TexCoord[3].zw);
    _TMP9 = texture2D(_decal1, gl_TexCoord[4].xw);
    _TMP10 = texture2D(_decal1, gl_TexCoord[4].yw);
    _TMP11 = texture2D(_decal1, gl_TexCoord[4].zw);
    _TMP12 = texture2D(_decal1, gl_TexCoord[5].xw);
    _TMP13 = texture2D(_decal1, gl_TexCoord[5].yw);
    _TMP14 = texture2D(_decal1, gl_TexCoord[5].zw);
    _TMP15 = texture2D(_decal1, gl_TexCoord[6].xy);
    _TMP16 = texture2D(_decal1, gl_TexCoord[6].xz);
    _TMP17 = texture2D(_decal1, gl_TexCoord[6].xw);
    _TMP18 = texture2D(_decal1, gl_TexCoord[7].xy);
    _TMP19 = texture2D(_decal1, gl_TexCoord[7].xz);
    _TMP20 = texture2D(_decal1, gl_TexCoord[7].xw);
    _v0105 = _XBR_Y_WEIGHT*vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02);
    _r0105.x = dot(_TMP4.xyz, _v0105);
    _r0105.y = dot(_TMP6.xyz, _v0105);
    _r0105.z = dot(_TMP10.xyz, _v0105);
    _r0105.w = dot(_TMP8.xyz, _v0105);
    _v0115 = _XBR_Y_WEIGHT*vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02);
    _r0115.x = dot(_TMP5.xyz, _v0115);
    _r0115.y = dot(_TMP3.xyz, _v0115);
    _r0115.z = dot(_TMP9.xyz, _v0115);
    _r0115.w = dot(_TMP11.xyz, _v0115);
    _v0125 = _XBR_Y_WEIGHT*vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02);
    _r0125.x = dot(_TMP7.xyz, _v0125);
    _r0125.y = dot(_TMP7.xyz, _v0125);
    _r0125.z = dot(_TMP7.xyz, _v0125);
    _r0125.w = dot(_TMP7.xyz, _v0125);
    _v0135 = _XBR_Y_WEIGHT*vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02);
    _r0135.x = dot(_TMP20.xyz, _v0135);
    _r0135.y = dot(_TMP2.xyz, _v0135);
    _r0135.z = dot(_TMP15.xyz, _v0135);
    _r0135.w = dot(_TMP12.xyz, _v0135);
    _v0145 = _XBR_Y_WEIGHT*vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02);
    _r0145.x = dot(_TMP14.xyz, _v0145);
    _r0145.y = dot(_TMP18.xyz, _v0145);
    _r0145.z = dot(_TMP0.xyz, _v0145);
    _r0145.w = dot(_TMP17.xyz, _v0145);
    _v0155 = _XBR_Y_WEIGHT*vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02);
    _r0155.x = dot(_TMP13.xyz, _v0155);
    _r0155.y = dot(_TMP19.xyz, _v0155);
    _r0155.z = dot(_TMP1.xyz, _v0155);
    _r0155.w = dot(_TMP16.xyz, _v0155);
    _fx = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp.x;
    _fx_left = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp.x;
    _fx_up = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp.x;
    _interp_restriction_lv0 = bvec4(_r0125.x != _r0105.w && _r0125.x != _r0105.z, _r0125.y != _r0105.x && _r0125.y != _r0105.w, _r0125.z != _r0105.y && _r0125.z != _r0105.x, _r0125.w != _r0105.z && _r0125.w != _r0105.y);
    _interp_restriction_lv2_left = bvec4(_r0125.x != _r0115.z && _r0105.y != _r0115.z, _r0125.y != _r0115.w && _r0105.z != _r0115.w, _r0125.z != _r0115.x && _r0105.w != _r0115.x, _r0125.w != _r0115.y && _r0105.x != _r0115.y);
    _interp_restriction_lv2_up = bvec4(_r0125.x != _r0115.x && _r0105.x != _r0115.x, _r0125.y != _r0115.y && _r0105.y != _r0115.y, _r0125.z != _r0115.z && _r0105.z != _r0115.z, _r0125.w != _r0115.w && _r0105.w != _r0115.w);
    _x0165 = (((_fx + _delta) - vec4( 1.50000000E+00, 5.00000000E-01, -5.00000000E-01, 5.00000000E-01)) - vec4( 2.50000000E-01, 2.50000000E-01, 2.50000000E-01, 2.50000000E-01))/(2.00000000E+00*_delta);
    _TMP45 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0165);
    _TMP166 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP45);
    _x0173 = ((_fx + _delta) - vec4( 1.50000000E+00, 5.00000000E-01, -5.00000000E-01, 5.00000000E-01))/(2.00000000E+00*_delta);
    _TMP45 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0173);
    _TMP174 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP45);
    _x0181 = ((_fx_left + _deltaL) - vec4( 1.00000000E+00, 1.00000000E+00, -5.00000000E-01, 0.00000000E+00))/(2.00000000E+00*_deltaL);
    _TMP45 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0181);
    _TMP182 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP45);
    _x0189 = ((_fx_up + _deltaL.yxwz) - vec4( 2.00000000E+00, 0.00000000E+00, -1.00000000E+00, 5.00000000E-01))/(2.00000000E+00*_deltaL.yxwz);
    _TMP45 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0189);
    _TMP190 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP45);
    _a0201 = _r0125 - _r0115;
    _TMP198 = abs(_a0201);
    _a0205 = _r0125 - _r0115.zwxy;
    _TMP202 = abs(_a0205);
    _a0209 = _r0115.wxyz - _r0155;
    _TMP206 = abs(_a0209);
    _a0213 = _r0115.wxyz - _r0155.yzwx;
    _TMP210 = abs(_a0213);
    _a0217 = _r0105.zwxy - _r0105.wxyz;
    _TMP214 = abs(_a0217);
    _wd1 = _TMP198 + _TMP202 + _TMP206 + _TMP210 + 4.00000000E+00*_TMP214;
    _a0223 = _r0105.zwxy - _r0105.yzwx;
    _TMP220 = abs(_a0223);
    _a0227 = _r0105.zwxy - _r0145;
    _TMP224 = abs(_a0227);
    _a0231 = _r0105.wxyz - _r0135;
    _TMP228 = abs(_a0231);
    _a0235 = _r0105.wxyz - _r0105;
    _TMP232 = abs(_a0235);
    _a0239 = _r0125 - _r0115.wxyz;
    _TMP236 = abs(_a0239);
    _wd2 = _TMP220 + _TMP224 + _TMP228 + _TMP232 + 4.00000000E+00*_TMP236;
    _edri = bvec4(_wd1.x <= _wd2.x && _interp_restriction_lv0.x, _wd1.y <= _wd2.y && _interp_restriction_lv0.y, _wd1.z <= _wd2.z && _interp_restriction_lv0.z, _wd1.w <= _wd2.w && _interp_restriction_lv0.w);
    _edr = bvec4(_wd1.x < _wd2.x && _interp_restriction_lv0.x, _wd1.y < _wd2.y && _interp_restriction_lv0.y, _wd1.z < _wd2.z && _interp_restriction_lv0.z, _wd1.w < _wd2.w && _interp_restriction_lv0.w);
    _edr = bvec4(_edr.x && (!_edri.y || !_edri.w), _edr.y && (!_edri.z || !_edri.x), _edr.z && (!_edri.w || !_edri.y), _edr.w && (!_edri.x || !_edri.z));
    _a0243 = _r0105.wxyz - _r0115.zwxy;
    _TMP240 = abs(_a0243);
    _a0247 = _r0105.zwxy - _r0115;
    _TMP244 = abs(_a0247);
    _a0253 = _r0125 - _r0115;
    _TMP250 = abs(_a0253);
    _TMP24 = bvec4(_TMP250.x < _XBR_EQ_THRESHOLD, _TMP250.y < _XBR_EQ_THRESHOLD, _TMP250.z < _XBR_EQ_THRESHOLD, _TMP250.w < _XBR_EQ_THRESHOLD);
    _edr_left = bvec4((_XBR_LV2_COEFFICIENT*_TMP240).x <= _TMP244.x && _interp_restriction_lv2_left.x && _edr.x && !_edri.y && _TMP24.x, (_XBR_LV2_COEFFICIENT*_TMP240).y <= _TMP244.y && _interp_restriction_lv2_left.y && _edr.y && !_edri.z && _TMP24.y, (_XBR_LV2_COEFFICIENT*_TMP240).z <= _TMP244.z && _interp_restriction_lv2_left.z && _edr.z && !_edri.w && _TMP24.z, (_XBR_LV2_COEFFICIENT*_TMP240).w <= _TMP244.w && _interp_restriction_lv2_left.w && _edr.w && !_edri.x && _TMP24.w);
    _a0257 = _r0105.wxyz - _r0115.zwxy;
    _TMP254 = abs(_a0257);
    _a0261 = _r0105.zwxy - _r0115;
    _TMP258 = abs(_a0261);
    _a0267 = _r0125 - _r0115.zwxy;
    _TMP264 = abs(_a0267);
    _TMP27 = bvec4(_TMP264.x < _XBR_EQ_THRESHOLD, _TMP264.y < _XBR_EQ_THRESHOLD, _TMP264.z < _XBR_EQ_THRESHOLD, _TMP264.w < _XBR_EQ_THRESHOLD);
    _edr_up = bvec4(_TMP254.x >= (_XBR_LV2_COEFFICIENT*_TMP258).x && _interp_restriction_lv2_up.x && _edr.x && !_edri.w && _TMP27.x, _TMP254.y >= (_XBR_LV2_COEFFICIENT*_TMP258).y && _interp_restriction_lv2_up.y && _edr.y && !_edri.x && _TMP27.y, _TMP254.z >= (_XBR_LV2_COEFFICIENT*_TMP258).z && _interp_restriction_lv2_up.z && _edr.z && !_edri.y && _TMP27.z, _TMP254.w >= (_XBR_LV2_COEFFICIENT*_TMP258).w && _interp_restriction_lv2_up.w && _edr.w && !_edri.z && _TMP27.w);
    _fx45 = vec4(float(_edr.x), float(_edr.y), float(_edr.z), float(_edr.w))*_TMP174;
    _fx30 = vec4(float(_edr_left.x), float(_edr_left.y), float(_edr_left.z), float(_edr_left.w))*_TMP182;
    _fx60 = vec4(float(_edr_up.x), float(_edr_up.y), float(_edr_up.z), float(_edr_up.w))*_TMP190;
    _fx45i = vec4(float(_edri.x), float(_edri.y), float(_edri.z), float(_edri.w))*_TMP166;
    _a0271 = _r0125 - _r0105.wxyz;
    _TMP268 = abs(_a0271);
    _a0275 = _r0125 - _r0105.zwxy;
    _TMP272 = abs(_a0275);
    _px = bvec4(_TMP268.x <= _TMP272.x, _TMP268.y <= _TMP272.y, _TMP268.z <= _TMP272.z, _TMP268.w <= _TMP272.w);
    _TMP30 = max(_fx30, _fx60);
    _TMP31 = max(_fx45, _fx45i);
    _maximos = max(_TMP30, _TMP31);
    _t0283 = float(_px.x);
    _TMP32 = _TMP10.xyz + _t0283*(_TMP8.xyz - _TMP10.xyz);
    _res1 = _TMP7.xyz + _maximos.x*(_TMP32 - _TMP7.xyz);
    _t0287 = float(_px.z);
    _TMP33 = _TMP4.xyz + _t0287*(_TMP6.xyz - _TMP4.xyz);
    _res1 = _res1 + _maximos.z*(_TMP33 - _res1);
    _t0291 = float(_px.y);
    _TMP34 = _TMP8.xyz + _t0291*(_TMP4.xyz - _TMP8.xyz);
    _res2 = _TMP7.xyz + _maximos.y*(_TMP34 - _TMP7.xyz);
    _t0295 = float(_px.w);
    _TMP35 = _TMP6.xyz + _t0295*(_TMP10.xyz - _TMP6.xyz);
    _res2 = _res2 + _maximos.w*(_TMP35 - _res2);
    _a0301 = _TMP7.xyz - _res1;
    _df0299 = abs(_a0301);
    _TMP36 = _df0299.x + _df0299.y + _df0299.z;
    _a0305 = _TMP7.xyz - _res2;
    _df0303 = abs(_a0305);
    _TMP37 = _df0303.x + _df0303.y + _df0303.z;
    _TMP38 = float((_TMP37 >= _TMP36));
    _res = _res1 + _TMP38*(_res2 - _res1);
    _ret_0 = vec4(_res.x, _res.y, _res.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
