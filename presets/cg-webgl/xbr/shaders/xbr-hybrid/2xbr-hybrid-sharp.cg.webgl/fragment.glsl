// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/xbr-hybrid -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-hybrid/2xbr-hybrid-sharp.cg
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
bool _TMP53;
bool _TMP52;
vec3 _TMP60;
vec3 _TMP51;
vec3 _TMP50;
vec3 _TMP49;
vec3 _TMP48;
vec3 _TMP47;
vec3 _TMP46;
vec3 _TMP45;
vec3 _TMP44;
vec3 _TMP43;
vec3 _TMP42;
vec3 _TMP41;
vec3 _TMP40;
vec4 _TMP33;
vec4 _TMP32;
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
uniform sampler2D _decal1;
uniform input _IN1;
vec2 _x0074;
vec4 _r0118;
vec4 _r0128;
vec4 _r0138;
vec4 _r0148;
vec4 _r0158;
vec4 _r0168;
vec4 _TMP179;
vec4 _a0182;
vec4 _TMP185;
vec4 _a0188;
vec4 _TMP191;
vec4 _a0194;
vec4 _TMP197;
vec4 _a0200;
vec4 _TMP203;
vec4 _a0206;
vec4 _TMP209;
vec4 _a0212;
vec4 _TMP215;
vec4 _a0218;
vec4 _TMP221;
vec4 _a0224;
vec4 _TMP227;
vec4 _a0230;
vec4 _TMP233;
vec4 _a0236;
vec4 _TMP239;
vec4 _a0242;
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
vec4 _TMP267;
vec4 _a0270;
vec4 _TMP271;
vec4 _a0274;
vec4 _TMP275;
vec4 _a0278;
vec4 _TMP279;
vec4 _a0282;
vec4 _TMP283;
vec4 _a0286;
vec4 _TMP287;
vec4 _a0290;
vec4 _TMP291;
vec4 _a0294;
vec4 _TMP295;
vec4 _a0298;
vec4 _TMP299;
vec4 _a0302;
vec4 _TMP303;
vec4 _a0306;
vec4 _TMP307;
vec4 _a0310;
vec3 _b0314;
vec3 _b0318;
vec3 _TMP323;
vec3 _a0324;
vec3 _b0332;
vec3 _b0336;
vec3 _TMP341;
vec3 _a0342;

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
    vec2 _fp;
    vec3 _res;
    vec3 _aa;
    vec3 _bb;
    vec3 _cc;
    vec3 _dd;
    bvec3 _sim1;
    bvec3 _sim2;
    vec3 _t;
    vec3 _m;
    vec3 _s1;
    vec3 _s0;

    _x0074 = gl_TexCoord[0].xy*_IN1._texture_size;
    _fp = fract(_x0074);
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
    _r0118.x = dot(_TMP4.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0118.y = dot(_TMP6.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0118.z = dot(_TMP10.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0118.w = dot(_TMP8.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0128.x = dot(_TMP5.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0128.y = dot(_TMP3.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0128.z = dot(_TMP9.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0128.w = dot(_TMP11.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0138.x = dot(_TMP7.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0138.y = dot(_TMP7.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0138.z = dot(_TMP7.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0138.w = dot(_TMP7.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0148.x = dot(_TMP20.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0148.y = dot(_TMP2.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0148.z = dot(_TMP15.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0148.w = dot(_TMP12.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0158.x = dot(_TMP14.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0158.y = dot(_TMP18.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0158.z = dot(_TMP0.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0158.w = dot(_TMP17.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0168.x = dot(_TMP13.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0168.y = dot(_TMP19.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0168.z = dot(_TMP1.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0168.w = dot(_TMP16.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _a0182 = _r0118.wxyz - _r0118;
    _TMP179 = abs(_a0182);
    _TMP21 = bvec4(_TMP179.x < 1.50000000E+01, _TMP179.y < 1.50000000E+01, _TMP179.z < 1.50000000E+01, _TMP179.w < 1.50000000E+01);
    _a0188 = _r0118.wxyz - _r0128;
    _TMP185 = abs(_a0188);
    _TMP22 = bvec4(_TMP185.x < 1.50000000E+01, _TMP185.y < 1.50000000E+01, _TMP185.z < 1.50000000E+01, _TMP185.w < 1.50000000E+01);
    _a0194 = _r0118.zwxy - _r0118.yzwx;
    _TMP191 = abs(_a0194);
    _TMP23 = bvec4(_TMP191.x < 1.50000000E+01, _TMP191.y < 1.50000000E+01, _TMP191.z < 1.50000000E+01, _TMP191.w < 1.50000000E+01);
    _a0200 = _r0118.zwxy - _r0128.zwxy;
    _TMP197 = abs(_a0200);
    _TMP24 = bvec4(_TMP197.x < 1.50000000E+01, _TMP197.y < 1.50000000E+01, _TMP197.z < 1.50000000E+01, _TMP197.w < 1.50000000E+01);
    _a0206 = _r0138 - _r0128.wxyz;
    _TMP203 = abs(_a0206);
    _TMP25 = bvec4(_TMP203.x < 1.50000000E+01, _TMP203.y < 1.50000000E+01, _TMP203.z < 1.50000000E+01, _TMP203.w < 1.50000000E+01);
    _a0212 = _r0118.wxyz - _r0168.yzwx;
    _TMP209 = abs(_a0212);
    _TMP26 = bvec4(_TMP209.x < 1.50000000E+01, _TMP209.y < 1.50000000E+01, _TMP209.z < 1.50000000E+01, _TMP209.w < 1.50000000E+01);
    _a0218 = _r0118.wxyz - _r0148;
    _TMP215 = abs(_a0218);
    _TMP27 = bvec4(_TMP215.x < 1.50000000E+01, _TMP215.y < 1.50000000E+01, _TMP215.z < 1.50000000E+01, _TMP215.w < 1.50000000E+01);
    _a0224 = _r0118.zwxy - _r0168;
    _TMP221 = abs(_a0224);
    _TMP28 = bvec4(_TMP221.x < 1.50000000E+01, _TMP221.y < 1.50000000E+01, _TMP221.z < 1.50000000E+01, _TMP221.w < 1.50000000E+01);
    _a0230 = _r0118.zwxy - _r0158;
    _TMP227 = abs(_a0230);
    _TMP29 = bvec4(_TMP227.x < 1.50000000E+01, _TMP227.y < 1.50000000E+01, _TMP227.z < 1.50000000E+01, _TMP227.w < 1.50000000E+01);
    _a0236 = _r0138 - _r0128.zwxy;
    _TMP233 = abs(_a0236);
    _TMP30 = bvec4(_TMP233.x < 1.50000000E+01, _TMP233.y < 1.50000000E+01, _TMP233.z < 1.50000000E+01, _TMP233.w < 1.50000000E+01);
    _a0242 = _r0138 - _r0128;
    _TMP239 = abs(_a0242);
    _TMP31 = bvec4(_TMP239.x < 1.50000000E+01, _TMP239.y < 1.50000000E+01, _TMP239.z < 1.50000000E+01, _TMP239.w < 1.50000000E+01);
    _interp_restriction_lv1 = bvec4(_r0138.x != _r0118.w && _r0138.x != _r0118.z && (!_TMP21.x && !_TMP22.x || !_TMP23.x && !_TMP24.x || _TMP25.x && (!_TMP26.x && !_TMP27.x || !_TMP28.x && !_TMP29.x) || _TMP30.x || _TMP31.x), _r0138.y != _r0118.x && _r0138.y != _r0118.w && (!_TMP21.y && !_TMP22.y || !_TMP23.y && !_TMP24.y || _TMP25.y && (!_TMP26.y && !_TMP27.y || !_TMP28.y && !_TMP29.y) || _TMP30.y || _TMP31.y), _r0138.z != _r0118.y && _r0138.z != _r0118.x && (!_TMP21.z && !_TMP22.z || !_TMP23.z && !_TMP24.z || _TMP25.z && (!_TMP26.z && !_TMP27.z || !_TMP28.z && !_TMP29.z) || _TMP30.z || _TMP31.z), _r0138.w != _r0118.z && _r0138.w != _r0118.y && (!_TMP21.w && !_TMP22.w || !_TMP23.w && !_TMP24.w || _TMP25.w && (!_TMP26.w && !_TMP27.w || !_TMP28.w && !_TMP29.w) || _TMP30.w || _TMP31.w));
    _interp_restriction_lv2_left = bvec4(_r0138.x != _r0128.z && _r0118.y != _r0128.z, _r0138.y != _r0128.w && _r0118.z != _r0128.w, _r0138.z != _r0128.x && _r0118.w != _r0128.x, _r0138.w != _r0128.y && _r0118.x != _r0128.y);
    _interp_restriction_lv2_up = bvec4(_r0138.x != _r0128.x && _r0118.x != _r0128.x, _r0138.y != _r0128.y && _r0118.y != _r0128.y, _r0138.z != _r0128.z && _r0118.z != _r0128.z, _r0138.w != _r0128.w && _r0118.w != _r0128.w);
    _a0248 = _r0138 - _r0128;
    _TMP245 = abs(_a0248);
    _a0252 = _r0138 - _r0128.zwxy;
    _TMP249 = abs(_a0252);
    _a0256 = _r0128.wxyz - _r0168;
    _TMP253 = abs(_a0256);
    _a0260 = _r0128.wxyz - _r0168.yzwx;
    _TMP257 = abs(_a0260);
    _a0264 = _r0118.zwxy - _r0118.wxyz;
    _TMP261 = abs(_a0264);
    _TMP32 = _TMP245 + _TMP249 + _TMP253 + _TMP257 + 4.00000000E+00*_TMP261;
    _a0270 = _r0118.zwxy - _r0118.yzwx;
    _TMP267 = abs(_a0270);
    _a0274 = _r0118.zwxy - _r0158;
    _TMP271 = abs(_a0274);
    _a0278 = _r0118.wxyz - _r0148;
    _TMP275 = abs(_a0278);
    _a0282 = _r0118.wxyz - _r0118;
    _TMP279 = abs(_a0282);
    _a0286 = _r0138 - _r0128.wxyz;
    _TMP283 = abs(_a0286);
    _TMP33 = _TMP267 + _TMP271 + _TMP275 + _TMP279 + 4.00000000E+00*_TMP283;
    _edr = bvec4(_TMP32.x < _TMP33.x && _interp_restriction_lv1.x, _TMP32.y < _TMP33.y && _interp_restriction_lv1.y, _TMP32.z < _TMP33.z && _interp_restriction_lv1.z, _TMP32.w < _TMP33.w && _interp_restriction_lv1.w);
    _a0290 = _r0118.wxyz - _r0128.zwxy;
    _TMP287 = abs(_a0290);
    _a0294 = _r0118.zwxy - _r0128;
    _TMP291 = abs(_a0294);
    _edr_left = bvec4((2.00000000E+00*_TMP287).x <= _TMP291.x && _interp_restriction_lv2_left.x, (2.00000000E+00*_TMP287).y <= _TMP291.y && _interp_restriction_lv2_left.y, (2.00000000E+00*_TMP287).z <= _TMP291.z && _interp_restriction_lv2_left.z, (2.00000000E+00*_TMP287).w <= _TMP291.w && _interp_restriction_lv2_left.w);
    _a0298 = _r0118.wxyz - _r0128.zwxy;
    _TMP295 = abs(_a0298);
    _a0302 = _r0118.zwxy - _r0128;
    _TMP299 = abs(_a0302);
    _edr_up = bvec4(_TMP295.x >= (2.00000000E+00*_TMP299).x && _interp_restriction_lv2_up.x, _TMP295.y >= (2.00000000E+00*_TMP299).y && _interp_restriction_lv2_up.y, _TMP295.z >= (2.00000000E+00*_TMP299).z && _interp_restriction_lv2_up.z, _TMP295.w >= (2.00000000E+00*_TMP299).w && _interp_restriction_lv2_up.w);
    _a0306 = _r0138 - _r0118.wxyz;
    _TMP303 = abs(_a0306);
    _a0310 = _r0138 - _r0118.zwxy;
    _TMP307 = abs(_a0310);
    _px = bvec4(_TMP303.x <= _TMP307.x, _TMP303.y <= _TMP307.y, _TMP303.z <= _TMP307.z, _TMP303.w <= _TMP307.w);
    if (_px.x) { // if begin
        _TMP40 = _TMP8.xyz;
    } else {
        _TMP40 = _TMP10.xyz;
    } // end if
    if (_px.y) { // if begin
        _TMP41 = _TMP4.xyz;
    } else {
        _TMP41 = _TMP8.xyz;
    } // end if
    if (_px.z) { // if begin
        _TMP42 = _TMP6.xyz;
    } else {
        _TMP42 = _TMP4.xyz;
    } // end if
    if (_px.w) { // if begin
        _TMP43 = _TMP10.xyz;
    } else {
        _TMP43 = _TMP6.xyz;
    } // end if
    _aa = _TMP4.xyz - _TMP1.xyz;
    _bb = _TMP7.xyz - _TMP4.xyz;
    _cc = _TMP10.xyz - _TMP7.xyz;
    _dd = _TMP13.xyz - _TMP10.xyz;
    _t = (7.00000000E+00*(_bb + _cc) - 3.00000000E+00*(_aa + _dd))/1.60000000E+01;
    _m = vec3(_TMP7.x < 5.00000000E-01 ? (2.00000000E+00*_TMP7.xyz).x : (2.00000000E+00*(1.00000000E+00 - _TMP7.xyz)).x, _TMP7.y < 5.00000000E-01 ? (2.00000000E+00*_TMP7.xyz).y : (2.00000000E+00*(1.00000000E+00 - _TMP7.xyz)).y, _TMP7.z < 5.00000000E-01 ? (2.00000000E+00*_TMP7.xyz).z : (2.00000000E+00*(1.00000000E+00 - _TMP7.xyz)).z);
    _TMP44 = abs(_bb);
    _b0314 = 2.00000000E+00*_TMP44;
    _m = min(_m, _b0314);
    _TMP45 = abs(_cc);
    _b0318 = 2.00000000E+00*_TMP45;
    _m = min(_m, _b0318);
    _TMP46 = abs(_bb);
    _TMP47 = abs(_cc);
    _sim1 = bvec3((_TMP46*2.00000000E+00).x > 8.00000012E-01 || (_TMP47*2.00000000E+00).x > 8.00000012E-01, (_TMP46*2.00000000E+00).y > 4.19999987E-01 || (_TMP47*2.00000000E+00).y > 4.19999987E-01, (_TMP46*2.00000000E+00).z > 2.89999992E-01 || (_TMP47*2.00000000E+00).z > 2.89999992E-01);
    _a0324 = -_m;
    _TMP60 = min(_m, _t);
    _TMP323 = max(_a0324, _TMP60);
    _s1 = (2.00000000E+00*_fp.y - 1.00000000E+00)*_TMP323 + _TMP7.xyz;
    _aa = _TMP6.xyz - _TMP16.xyz;
    _bb = _s1 - _TMP6.xyz;
    _cc = _TMP8.xyz - _s1;
    _dd = _TMP19.xyz - _TMP8.xyz;
    _t = (7.00000000E+00*(_bb + _cc) - 3.00000000E+00*(_aa + _dd))/1.60000000E+01;
    _m = vec3(_s1.x < 5.00000000E-01 ? (2.00000000E+00*_s1).x : (2.00000000E+00*(1.00000000E+00 - _s1)).x, _s1.y < 5.00000000E-01 ? (2.00000000E+00*_s1).y : (2.00000000E+00*(1.00000000E+00 - _s1)).y, _s1.z < 5.00000000E-01 ? (2.00000000E+00*_s1).z : (2.00000000E+00*(1.00000000E+00 - _s1)).z);
    _TMP48 = abs(_bb);
    _b0332 = 2.00000000E+00*_TMP48;
    _m = min(_m, _b0332);
    _TMP49 = abs(_cc);
    _b0336 = 2.00000000E+00*_TMP49;
    _m = min(_m, _b0336);
    _TMP50 = abs(_bb);
    _TMP51 = abs(_cc);
    _sim2 = bvec3((_TMP50*2.00000000E+00).x > 8.00000012E-01 || (_TMP51*2.00000000E+00).x > 8.00000012E-01, (_TMP50*2.00000000E+00).y > 4.19999987E-01 || (_TMP51*2.00000000E+00).y > 4.19999987E-01, (_TMP50*2.00000000E+00).z > 2.89999992E-01 || (_TMP51*2.00000000E+00).z > 2.89999992E-01);
    _a0342 = -_m;
    _TMP60 = min(_m, _t);
    _TMP341 = max(_a0342, _TMP60);
    _s0 = (2.00000000E+00*_fp.x - 1.00000000E+00)*_TMP341 + _s1;
    _res = _s0;
    _TMP52 = _sim1.x || _sim1.y || _sim1.z;
    _TMP53 = _sim2.x || _sim2.y || _sim2.z;
    if (_TMP52 && _TMP53) { // if begin
        if (_fp.x >= 5.00000000E-01) { // if begin
            if (_fp.y >= 5.00000000E-01) { // if begin
                if (_edr.x && _edr_left.x && _edr_up.x) { // if begin
                    _res = _TMP7.xyz + 8.33333015E-01*(_TMP40 - _TMP7.xyz);
                } else {
                    if (_edr.x && (_edr_left.x || _edr_up.x)) { // if begin
                        _res = _TMP7.xyz + 7.50000000E-01*(_TMP40 - _TMP7.xyz);
                    } else {
                        if (_edr.y && _edr_left.y && _edr.w && _edr_up.w) { // if begin
                            _res = _TMP7.xyz + 2.50000000E-01*(_TMP43 - _TMP7.xyz);
                        } else {
                            if (_edr.y && _edr_left.y) { // if begin
                                _res = _TMP7.xyz + 2.50000000E-01*(_TMP41 - _TMP7.xyz);
                            } else {
                                if (_edr.w && _edr_up.w) { // if begin
                                    _res = _TMP7.xyz + 2.50000000E-01*(_TMP43 - _TMP7.xyz);
                                } else {
                                    if (_edr.x) { // if begin
                                        _res = _TMP7.xyz + 5.00000000E-01*(_TMP40 - _TMP7.xyz);
                                    } // end if
                                } // end if
                            } // end if
                        } // end if
                    } // end if
                } // end if
            } else {
                if (_edr.y && _edr_left.y && _edr_up.y) { // if begin
                    _res = _TMP7.xyz + 8.33333015E-01*(_TMP41 - _TMP7.xyz);
                } else {
                    if (_edr.y && (_edr_left.y || _edr_up.y)) { // if begin
                        _res = _TMP7.xyz + 7.50000000E-01*(_TMP41 - _TMP7.xyz);
                    } else {
                        if (_edr.z && _edr_left.z && _edr.x && _edr_up.x) { // if begin
                            _res = _TMP7.xyz + 2.50000000E-01*(_TMP40 - _TMP7.xyz);
                        } else {
                            if (_edr.z && _edr_left.z) { // if begin
                                _res = _TMP7.xyz + 2.50000000E-01*(_TMP42 - _TMP7.xyz);
                            } else {
                                if (_edr.x && _edr_up.x) { // if begin
                                    _res = _TMP7.xyz + 2.50000000E-01*(_TMP40 - _TMP7.xyz);
                                } else {
                                    if (_edr.y) { // if begin
                                        _res = _TMP7.xyz + 5.00000000E-01*(_TMP41 - _TMP7.xyz);
                                    } // end if
                                } // end if
                            } // end if
                        } // end if
                    } // end if
                } // end if
            } // end if
        } else {
            if (_fp.y >= 5.00000000E-01) { // if begin
                if (_edr.w && _edr_left.w && _edr_up.w) { // if begin
                    _res = _TMP7.xyz + 8.33333015E-01*(_TMP43 - _TMP7.xyz);
                } else {
                    if (_edr.w && (_edr_left.w || _edr_up.w)) { // if begin
                        _res = _TMP7.xyz + 7.50000000E-01*(_TMP43 - _TMP7.xyz);
                    } else {
                        if (_edr.x && _edr_left.x && _edr.z && _edr_up.z) { // if begin
                            _res = _TMP7.xyz + 2.50000000E-01*(_TMP42 - _TMP7.xyz);
                        } else {
                            if (_edr.x && _edr_left.x) { // if begin
                                _res = _TMP7.xyz + 2.50000000E-01*(_TMP40 - _TMP7.xyz);
                            } else {
                                if (_edr.z && _edr_up.z) { // if begin
                                    _res = _TMP7.xyz + 2.50000000E-01*(_TMP42 - _TMP7.xyz);
                                } else {
                                    if (_edr.w) { // if begin
                                        _res = _TMP7.xyz + 5.00000000E-01*(_TMP43 - _TMP7.xyz);
                                    } // end if
                                } // end if
                            } // end if
                        } // end if
                    } // end if
                } // end if
            } else {
                if (_edr.z && _edr_left.z && _edr_up.z) { // if begin
                    _res = _TMP7.xyz + 8.33333015E-01*(_TMP42 - _TMP7.xyz);
                } else {
                    if (_edr.z && (_edr_left.z || _edr_up.z)) { // if begin
                        _res = _TMP7.xyz + 7.50000000E-01*(_TMP42 - _TMP7.xyz);
                    } else {
                        if (_edr.w && _edr_left.w && _edr.y && _edr_up.y) { // if begin
                            _res = _TMP7.xyz + 2.50000000E-01*(_TMP41 - _TMP7.xyz);
                        } else {
                            if (_edr.w && _edr_left.w) { // if begin
                                _res = _TMP7.xyz + 2.50000000E-01*(_TMP43 - _TMP7.xyz);
                            } else {
                                if (_edr.y && _edr_up.y) { // if begin
                                    _res = _TMP7.xyz + 2.50000000E-01*(_TMP41 - _TMP7.xyz);
                                } else {
                                    if (_edr.z) { // if begin
                                        _res = _TMP7.xyz + 5.00000000E-01*(_TMP42 - _TMP7.xyz);
                                    } // end if
                                } // end if
                            } // end if
                        } // end if
                    } // end if
                } // end if
            } // end if
        } // end if
    } // end if
    _ret_0 = vec4(_res.x, _res.y, _res.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
