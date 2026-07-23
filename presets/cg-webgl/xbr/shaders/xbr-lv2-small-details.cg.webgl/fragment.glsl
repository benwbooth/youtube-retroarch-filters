// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-lv2-small-details.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float4 VAR.color : $vin.COLOR :  : 0 : 0
//var float2 VAR.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VAR.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VAR.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VAR.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VAR.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VAR.t5 : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float4 VAR.t6 : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
//var float4 VAR.t7 : $vin.TEXCOORD7 : TEXCOORD7 : 0 : 1
//var float VAR.scale : $vin._VAR1._scale : _VAR1._scale : 0 : 1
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
    float _scale;
};

vec4 _ret_0;
float _TMP37;
float _TMP36;
float _TMP35;
vec3 _TMP34;
vec3 _TMP33;
vec3 _TMP32;
vec3 _TMP31;
vec4 _TMP30;
vec4 _TMP29;
vec4 _TMP46;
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
out_vertex _VAR1;
uniform sampler2D _decal1;
uniform input _IN1;
vec2 _x0058;
vec4 _r0102;
vec4 _r0112;
vec4 _r0122;
vec4 _r0132;
vec4 _r0142;
vec4 _r0152;
vec4 _TMP163;
vec4 _a0166;
vec4 _TMP169;
vec4 _a0172;
vec4 _x0174;
vec4 _TMP175;
vec4 _x0182;
vec4 _TMP183;
vec4 _x0190;
vec4 _TMP191;
vec4 _x0198;
vec4 _TMP199;
vec4 _TMP207;
vec4 _a0210;
vec4 _TMP211;
vec4 _a0214;
vec4 _TMP215;
vec4 _a0218;
vec4 _TMP219;
vec4 _a0222;
vec4 _TMP223;
vec4 _a0226;
vec4 _TMP227;
vec4 _a0230;
vec4 _TMP231;
vec4 _a0234;
vec4 _TMP237;
vec4 _a0240;
vec4 _TMP241;
vec4 _a0244;
vec4 _TMP245;
vec4 _a0248;
vec4 _TMP249;
vec4 _a0252;
vec4 _TMP253;
vec4 _a0256;
vec4 _TMP257;
vec4 _a0260;
vec4 _TMP261;
vec4 _a0264;
vec4 _TMP265;
vec4 _a0268;
vec4 _TMP269;
vec4 _a0272;
vec4 _TMP273;
vec4 _a0276;
vec4 _TMP277;
vec4 _a0280;
vec4 _TMP281;
vec4 _a0284;
vec4 _TMP285;
vec4 _a0288;
float _t0296;
float _t0300;
float _t0304;
float _t0308;
vec3 _df0312;
vec3 _a0314;
vec3 _df0316;
vec3 _a0318;

 // main procedure, the original name was main_fragment
void main()
{

    bvec4 _edri;
    bvec4 _edr;
    bvec4 _edr_left;
    bvec4 _edr_up;
    bvec4 _px;
    bvec4 _interp_restriction_lv1;
    bvec4 _interp_restriction_lv2_left;
    bvec4 _interp_restriction_lv2_up;
    vec4 _fx;
    vec4 _fx_left;
    vec4 _fx_up;
    vec4 _delta;
    vec4 _deltaL;
    vec4 _Ci1;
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

    _delta = vec4(1.00000000E+00/_VAR1._scale, 1.00000000E+00/_VAR1._scale, 1.00000000E+00/_VAR1._scale, 1.00000000E+00/_VAR1._scale);
    _deltaL = vec4(5.00000000E-01/_VAR1._scale, 1.00000000E+00/_VAR1._scale, 5.00000000E-01/_VAR1._scale, 1.00000000E+00/_VAR1._scale);
    _Ci1 = 1.00000001E-01/_delta;
    _x0058 = gl_TexCoord[0].xy*_IN1._texture_size;
    _fp = fract(_x0058);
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
    _r0102.x = dot(_TMP4.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0102.y = dot(_TMP6.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0102.z = dot(_TMP10.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0102.w = dot(_TMP8.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0112.x = dot(_TMP5.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0112.y = dot(_TMP3.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0112.z = dot(_TMP9.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0112.w = dot(_TMP11.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0122.x = dot(_TMP7.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0122.y = dot(_TMP7.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0122.z = dot(_TMP7.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0122.w = dot(_TMP7.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0132.x = dot(_TMP20.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0132.y = dot(_TMP2.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0132.z = dot(_TMP15.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0132.w = dot(_TMP12.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0142.x = dot(_TMP14.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0142.y = dot(_TMP18.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0142.z = dot(_TMP0.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0142.w = dot(_TMP17.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0152.x = dot(_TMP13.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0152.y = dot(_TMP19.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0152.z = dot(_TMP1.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _r0152.w = dot(_TMP16.xyz, vec3( 1.02047997E+01, 3.43296013E+01, 3.46560001E+00));
    _fx = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp.x;
    _fx_left = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp.x;
    _fx_up = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp.x;
    _a0166 = _r0122 - _r0112.zwxy;
    _TMP163 = abs(_a0166);
    _TMP21 = bvec4(_TMP163.x < 3.00000000E+01, _TMP163.y < 3.00000000E+01, _TMP163.z < 3.00000000E+01, _TMP163.w < 3.00000000E+01);
    _a0172 = _r0122 - _r0112;
    _TMP169 = abs(_a0172);
    _TMP22 = bvec4(_TMP169.x < 3.00000000E+01, _TMP169.y < 3.00000000E+01, _TMP169.z < 3.00000000E+01, _TMP169.w < 3.00000000E+01);
    _interp_restriction_lv1 = bvec4(_r0122.x != _r0102.w && _r0122.x != _r0102.z && (_r0102.z != _r0112.z && _TMP21.x || _r0102.w != _r0112.x && _TMP22.x), _r0122.y != _r0102.x && _r0122.y != _r0102.w && (_r0102.w != _r0112.w && _TMP21.y || _r0102.x != _r0112.y && _TMP22.y), _r0122.z != _r0102.y && _r0122.z != _r0102.x && (_r0102.x != _r0112.x && _TMP21.z || _r0102.y != _r0112.z && _TMP22.z), _r0122.w != _r0102.z && _r0122.w != _r0102.y && (_r0102.y != _r0112.y && _TMP21.w || _r0102.z != _r0112.w && _TMP22.w));
    _interp_restriction_lv2_left = bvec4(_r0122.x != _r0112.z && _r0102.y != _r0112.z, _r0122.y != _r0112.w && _r0102.z != _r0112.w, _r0122.z != _r0112.x && _r0102.w != _r0112.x, _r0122.w != _r0112.y && _r0102.x != _r0112.y);
    _interp_restriction_lv2_up = bvec4(_r0122.x != _r0112.x && _r0102.x != _r0112.x, _r0122.y != _r0112.y && _r0102.y != _r0112.y, _r0122.z != _r0112.z && _r0102.z != _r0112.z, _r0122.w != _r0112.w && _r0102.w != _r0112.w);
    _x0174 = (((_fx + _delta) - vec4( 1.50000000E+00, 5.00000000E-01, -5.00000000E-01, 5.00000000E-01)) - _Ci1)/(2.00000000E+00*_delta);
    _TMP46 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0174);
    _TMP175 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP46);
    _x0182 = ((_fx + _delta) - vec4( 1.50000000E+00, 5.00000000E-01, -5.00000000E-01, 5.00000000E-01))/(2.00000000E+00*_delta);
    _TMP46 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0182);
    _TMP183 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP46);
    _x0190 = ((_fx_left + _deltaL) - vec4( 1.00000000E+00, 1.00000000E+00, -5.00000000E-01, 0.00000000E+00))/(2.00000000E+00*_deltaL);
    _TMP46 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0190);
    _TMP191 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP46);
    _x0198 = ((_fx_up + _deltaL.yxwz) - vec4( 2.00000000E+00, 0.00000000E+00, -1.00000000E+00, 5.00000000E-01))/(2.00000000E+00*_deltaL.yxwz);
    _TMP46 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0198);
    _TMP199 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP46);
    _a0210 = _r0122 - _r0112;
    _TMP207 = abs(_a0210);
    _a0214 = _r0122 - _r0112.zwxy;
    _TMP211 = abs(_a0214);
    _a0218 = _r0112.wxyz - _r0152.yzwx;
    _TMP215 = abs(_a0218);
    _a0222 = _r0112.wxyz - _r0152;
    _TMP219 = abs(_a0222);
    _a0226 = _r0102 - _r0102.yzwx;
    _TMP223 = abs(_a0226);
    _a0230 = _r0132 - _r0142;
    _TMP227 = abs(_a0230);
    _a0234 = _r0102.zwxy - _r0102.wxyz;
    _TMP231 = abs(_a0234);
    _wd1 = _TMP207 + _TMP211 + _TMP215 + _TMP219 + _TMP223 + _TMP227 + 2.00000000E+00*_TMP231;
    _a0240 = _r0102.zwxy - _r0102.yzwx;
    _TMP237 = abs(_a0240);
    _a0244 = _r0102.zwxy - _r0142;
    _TMP241 = abs(_a0244);
    _a0248 = _r0102.wxyz - _r0102;
    _TMP245 = abs(_a0248);
    _a0252 = _r0102.wxyz - _r0132;
    _TMP249 = abs(_a0252);
    _a0256 = _r0112.zwxy - _r0152;
    _TMP253 = abs(_a0256);
    _a0260 = _r0112 - _r0152.yzwx;
    _TMP257 = abs(_a0260);
    _a0264 = _r0122 - _r0112.wxyz;
    _TMP261 = abs(_a0264);
    _wd2 = _TMP237 + _TMP241 + _TMP245 + _TMP249 + _TMP253 + _TMP257 + 2.00000000E+00*_TMP261;
    _edr = bvec4(_interp_restriction_lv1.x && _wd1.x < (_wd2 - vec4( 1.00000000E+01, 1.00000000E+01, 1.00000000E+01, 1.00000000E+01)).x, _interp_restriction_lv1.y && _wd1.y < (_wd2 - vec4( 1.00000000E+01, 1.00000000E+01, 1.00000000E+01, 1.00000000E+01)).y, _interp_restriction_lv1.z && _wd1.z < (_wd2 - vec4( 1.00000000E+01, 1.00000000E+01, 1.00000000E+01, 1.00000000E+01)).z, _interp_restriction_lv1.w && _wd1.w < (_wd2 - vec4( 1.00000000E+01, 1.00000000E+01, 1.00000000E+01, 1.00000000E+01)).w);
    _edri = bvec4(!_edr.x && _wd1.x <= _wd2.x, !_edr.y && _wd1.y <= _wd2.y, !_edr.z && _wd1.z <= _wd2.z, !_edr.w && _wd1.w <= _wd2.w);
    _a0268 = _r0102.wxyz - _r0112.zwxy;
    _TMP265 = abs(_a0268);
    _a0272 = _r0102.zwxy - _r0112;
    _TMP269 = abs(_a0272);
    _edr_left = bvec4((2.79999995E+00*_TMP265).x <= _TMP269.x && _interp_restriction_lv2_left.x && _edr.x && !_edri.y, (2.79999995E+00*_TMP265).y <= _TMP269.y && _interp_restriction_lv2_left.y && _edr.y && !_edri.z, (2.79999995E+00*_TMP265).z <= _TMP269.z && _interp_restriction_lv2_left.z && _edr.z && !_edri.w, (2.79999995E+00*_TMP265).w <= _TMP269.w && _interp_restriction_lv2_left.w && _edr.w && !_edri.x);
    _a0276 = _r0102.wxyz - _r0112.zwxy;
    _TMP273 = abs(_a0276);
    _a0280 = _r0102.zwxy - _r0112;
    _TMP277 = abs(_a0280);
    _edr_up = bvec4(_TMP273.x >= (2.79999995E+00*_TMP277).x && _interp_restriction_lv2_up.x && _edr.x && !_edri.w, _TMP273.y >= (2.79999995E+00*_TMP277).y && _interp_restriction_lv2_up.y && _edr.y && !_edri.x, _TMP273.z >= (2.79999995E+00*_TMP277).z && _interp_restriction_lv2_up.z && _edr.z && !_edri.y, _TMP273.w >= (2.79999995E+00*_TMP277).w && _interp_restriction_lv2_up.w && _edr.w && !_edri.z);
    _fx45 = vec4(float(_edr.x), float(_edr.y), float(_edr.z), float(_edr.w))*_TMP183;
    _fx30 = vec4(float(_edr_left.x), float(_edr_left.y), float(_edr_left.z), float(_edr_left.w))*_TMP191;
    _fx60 = vec4(float(_edr_up.x), float(_edr_up.y), float(_edr_up.z), float(_edr_up.w))*_TMP199;
    _fx45i = vec4(float(_edri.x), float(_edri.y), float(_edri.z), float(_edri.w))*_TMP175;
    _a0284 = _r0122 - _r0102.wxyz;
    _TMP281 = abs(_a0284);
    _a0288 = _r0122 - _r0102.zwxy;
    _TMP285 = abs(_a0288);
    _px = bvec4(_TMP281.x <= _TMP285.x, _TMP281.y <= _TMP285.y, _TMP281.z <= _TMP285.z, _TMP281.w <= _TMP285.w);
    _TMP29 = max(_fx30, _fx60);
    _TMP30 = max(_fx45, _fx45i);
    _maximos = max(_TMP29, _TMP30);
    _t0296 = float(_px.x);
    _TMP31 = _TMP10.xyz + _t0296*(_TMP8.xyz - _TMP10.xyz);
    _res1 = _TMP7.xyz + _maximos.x*(_TMP31 - _TMP7.xyz);
    _t0300 = float(_px.z);
    _TMP32 = _TMP4.xyz + _t0300*(_TMP6.xyz - _TMP4.xyz);
    _res1 = _res1 + _maximos.z*(_TMP32 - _res1);
    _t0304 = float(_px.y);
    _TMP33 = _TMP8.xyz + _t0304*(_TMP4.xyz - _TMP8.xyz);
    _res2 = _TMP7.xyz + _maximos.y*(_TMP33 - _TMP7.xyz);
    _t0308 = float(_px.w);
    _TMP34 = _TMP6.xyz + _t0308*(_TMP10.xyz - _TMP6.xyz);
    _res2 = _res2 + _maximos.w*(_TMP34 - _res2);
    _a0314 = _TMP7.xyz - _res1;
    _df0312 = abs(_a0314);
    _TMP35 = _df0312.x + _df0312.y + _df0312.z;
    _a0318 = _TMP7.xyz - _res2;
    _df0316 = abs(_a0318);
    _TMP36 = _df0316.x + _df0316.y + _df0316.z;
    _TMP37 = float((_TMP36 >= _TMP35));
    _res = _res1 + _TMP37*(_res2 - _res1);
    _ret_0 = vec4(_res.x, _res.y, _res.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
