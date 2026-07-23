// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/xbr-lv2-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-lv2-multipass/xbr-lv2-c-pass0.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float4 VAR.color : $vin.COLOR :  : 0 : 0
//var float2 VAR.texCoord : $vin.TEXCOORD0 :  : 0 : 0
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
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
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
vec3 _TMP45;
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
vec4 _r0101;
vec4 _r0111;
vec4 _r0121;
vec4 _r0131;
vec4 _r0141;
vec4 _r0151;
vec4 _TMP162;
vec4 _a0165;
vec4 _TMP168;
vec4 _a0171;
vec4 _TMP174;
vec4 _a0177;
vec4 _TMP180;
vec4 _a0183;
vec4 _TMP186;
vec4 _a0189;
vec4 _TMP192;
vec4 _a0195;
vec4 _TMP198;
vec4 _a0201;
vec4 _TMP204;
vec4 _a0207;
vec4 _TMP210;
vec4 _a0213;
vec4 _TMP216;
vec4 _a0219;
vec4 _TMP222;
vec4 _a0225;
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
vec4 _TMP262;
vec4 _a0265;
vec4 _TMP266;
vec4 _a0269;
vec4 _TMP270;
vec4 _a0273;
vec4 _TMP274;
vec4 _a0277;
vec4 _TMP278;
vec4 _a0281;
vec4 _TMP282;
vec4 _a0285;
vec4 _a0287;
vec4 _a0289;
vec4 _a0291;
vec3 _x0295;
vec3 _TMP296;

 // main procedure, the original name was main_fragment
void main()
{

    bvec4 _edr;
    bvec4 _edr_left;
    bvec4 _edr_up;
    bvec4 _interp_restriction_lv1;
    bvec4 _interp_restriction_lv2_left;
    bvec4 _interp_restriction_lv2_up;
    vec3 _info;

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
    _r0101.x = dot(_TMP4.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0101.y = dot(_TMP6.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0101.z = dot(_TMP10.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0101.w = dot(_TMP8.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0111.x = dot(_TMP5.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0111.y = dot(_TMP3.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0111.z = dot(_TMP9.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0111.w = dot(_TMP11.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0121.x = dot(_TMP7.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0121.y = dot(_TMP7.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0121.z = dot(_TMP7.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0121.w = dot(_TMP7.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0131.x = dot(_TMP20.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0131.y = dot(_TMP2.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0131.z = dot(_TMP15.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0131.w = dot(_TMP12.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0141.x = dot(_TMP14.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0141.y = dot(_TMP18.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0141.z = dot(_TMP0.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0141.w = dot(_TMP17.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0151.x = dot(_TMP13.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0151.y = dot(_TMP19.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0151.z = dot(_TMP1.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0151.w = dot(_TMP16.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _a0165 = _r0101.wxyz - _r0101;
    _TMP162 = abs(_a0165);
    _TMP21 = bvec4(_TMP162.x < 1.50000000E+01, _TMP162.y < 1.50000000E+01, _TMP162.z < 1.50000000E+01, _TMP162.w < 1.50000000E+01);
    _a0171 = _r0101.wxyz - _r0111;
    _TMP168 = abs(_a0171);
    _TMP22 = bvec4(_TMP168.x < 1.50000000E+01, _TMP168.y < 1.50000000E+01, _TMP168.z < 1.50000000E+01, _TMP168.w < 1.50000000E+01);
    _a0177 = _r0101.zwxy - _r0101.yzwx;
    _TMP174 = abs(_a0177);
    _TMP23 = bvec4(_TMP174.x < 1.50000000E+01, _TMP174.y < 1.50000000E+01, _TMP174.z < 1.50000000E+01, _TMP174.w < 1.50000000E+01);
    _a0183 = _r0101.zwxy - _r0111.zwxy;
    _TMP180 = abs(_a0183);
    _TMP24 = bvec4(_TMP180.x < 1.50000000E+01, _TMP180.y < 1.50000000E+01, _TMP180.z < 1.50000000E+01, _TMP180.w < 1.50000000E+01);
    _a0189 = _r0121 - _r0111.wxyz;
    _TMP186 = abs(_a0189);
    _TMP25 = bvec4(_TMP186.x < 1.50000000E+01, _TMP186.y < 1.50000000E+01, _TMP186.z < 1.50000000E+01, _TMP186.w < 1.50000000E+01);
    _a0195 = _r0101.wxyz - _r0151.yzwx;
    _TMP192 = abs(_a0195);
    _TMP26 = bvec4(_TMP192.x < 1.50000000E+01, _TMP192.y < 1.50000000E+01, _TMP192.z < 1.50000000E+01, _TMP192.w < 1.50000000E+01);
    _a0201 = _r0101.wxyz - _r0131;
    _TMP198 = abs(_a0201);
    _TMP27 = bvec4(_TMP198.x < 1.50000000E+01, _TMP198.y < 1.50000000E+01, _TMP198.z < 1.50000000E+01, _TMP198.w < 1.50000000E+01);
    _a0207 = _r0101.zwxy - _r0151;
    _TMP204 = abs(_a0207);
    _TMP28 = bvec4(_TMP204.x < 1.50000000E+01, _TMP204.y < 1.50000000E+01, _TMP204.z < 1.50000000E+01, _TMP204.w < 1.50000000E+01);
    _a0213 = _r0101.zwxy - _r0141;
    _TMP210 = abs(_a0213);
    _TMP29 = bvec4(_TMP210.x < 1.50000000E+01, _TMP210.y < 1.50000000E+01, _TMP210.z < 1.50000000E+01, _TMP210.w < 1.50000000E+01);
    _a0219 = _r0121 - _r0111.zwxy;
    _TMP216 = abs(_a0219);
    _TMP30 = bvec4(_TMP216.x < 1.50000000E+01, _TMP216.y < 1.50000000E+01, _TMP216.z < 1.50000000E+01, _TMP216.w < 1.50000000E+01);
    _a0225 = _r0121 - _r0111;
    _TMP222 = abs(_a0225);
    _TMP31 = bvec4(_TMP222.x < 1.50000000E+01, _TMP222.y < 1.50000000E+01, _TMP222.z < 1.50000000E+01, _TMP222.w < 1.50000000E+01);
    _interp_restriction_lv1 = bvec4(_r0121.x != _r0101.w && _r0121.x != _r0101.z && (!_TMP21.x && !_TMP22.x || !_TMP23.x && !_TMP24.x || _TMP25.x && (!_TMP26.x && !_TMP27.x || !_TMP28.x && !_TMP29.x) || _TMP30.x || _TMP31.x), _r0121.y != _r0101.x && _r0121.y != _r0101.w && (!_TMP21.y && !_TMP22.y || !_TMP23.y && !_TMP24.y || _TMP25.y && (!_TMP26.y && !_TMP27.y || !_TMP28.y && !_TMP29.y) || _TMP30.y || _TMP31.y), _r0121.z != _r0101.y && _r0121.z != _r0101.x && (!_TMP21.z && !_TMP22.z || !_TMP23.z && !_TMP24.z || _TMP25.z && (!_TMP26.z && !_TMP27.z || !_TMP28.z && !_TMP29.z) || _TMP30.z || _TMP31.z), _r0121.w != _r0101.z && _r0121.w != _r0101.y && (!_TMP21.w && !_TMP22.w || !_TMP23.w && !_TMP24.w || _TMP25.w && (!_TMP26.w && !_TMP27.w || !_TMP28.w && !_TMP29.w) || _TMP30.w || _TMP31.w));
    _interp_restriction_lv2_left = bvec4(_r0121.x != _r0111.z && _r0101.y != _r0111.z, _r0121.y != _r0111.w && _r0101.z != _r0111.w, _r0121.z != _r0111.x && _r0101.w != _r0111.x, _r0121.w != _r0111.y && _r0101.x != _r0111.y);
    _interp_restriction_lv2_up = bvec4(_r0121.x != _r0111.x && _r0101.x != _r0111.x, _r0121.y != _r0111.y && _r0101.y != _r0111.y, _r0121.z != _r0111.z && _r0101.z != _r0111.z, _r0121.w != _r0111.w && _r0101.w != _r0111.w);
    _a0231 = _r0121 - _r0111;
    _TMP228 = abs(_a0231);
    _a0235 = _r0121 - _r0111.zwxy;
    _TMP232 = abs(_a0235);
    _a0239 = _r0111.wxyz - _r0151;
    _TMP236 = abs(_a0239);
    _a0243 = _r0111.wxyz - _r0151.yzwx;
    _TMP240 = abs(_a0243);
    _a0247 = _r0101.zwxy - _r0101.wxyz;
    _TMP244 = abs(_a0247);
    _TMP32 = _TMP228 + _TMP232 + _TMP236 + _TMP240 + 4.00000000E+00*_TMP244;
    _a0253 = _r0101.zwxy - _r0101.yzwx;
    _TMP250 = abs(_a0253);
    _a0257 = _r0101.zwxy - _r0141;
    _TMP254 = abs(_a0257);
    _a0261 = _r0101.wxyz - _r0131;
    _TMP258 = abs(_a0261);
    _a0265 = _r0101.wxyz - _r0101;
    _TMP262 = abs(_a0265);
    _a0269 = _r0121 - _r0111.wxyz;
    _TMP266 = abs(_a0269);
    _TMP33 = _TMP250 + _TMP254 + _TMP258 + _TMP262 + 4.00000000E+00*_TMP266;
    _edr = bvec4(_TMP32.x < _TMP33.x && _interp_restriction_lv1.x, _TMP32.y < _TMP33.y && _interp_restriction_lv1.y, _TMP32.z < _TMP33.z && _interp_restriction_lv1.z, _TMP32.w < _TMP33.w && _interp_restriction_lv1.w);
    _a0273 = _r0101.wxyz - _r0111.zwxy;
    _TMP270 = abs(_a0273);
    _a0277 = _r0101.zwxy - _r0111;
    _TMP274 = abs(_a0277);
    _edr_left = bvec4((2.00000000E+00*_TMP270).x <= _TMP274.x && _interp_restriction_lv2_left.x && _edr.x, (2.00000000E+00*_TMP270).y <= _TMP274.y && _interp_restriction_lv2_left.y && _edr.y, (2.00000000E+00*_TMP270).z <= _TMP274.z && _interp_restriction_lv2_left.z && _edr.z, (2.00000000E+00*_TMP270).w <= _TMP274.w && _interp_restriction_lv2_left.w && _edr.w);
    _a0281 = _r0101.wxyz - _r0111.zwxy;
    _TMP278 = abs(_a0281);
    _a0285 = _r0101.zwxy - _r0111;
    _TMP282 = abs(_a0285);
    _edr_up = bvec4(_TMP278.x >= (2.00000000E+00*_TMP282).x && _interp_restriction_lv2_up.x && _edr.x, _TMP278.y >= (2.00000000E+00*_TMP282).y && _interp_restriction_lv2_up.y && _edr.y, _TMP278.z >= (2.00000000E+00*_TMP282).z && _interp_restriction_lv2_up.z && _edr.z, _TMP278.w >= (2.00000000E+00*_TMP282).w && _interp_restriction_lv2_up.w && _edr.w);
    _a0287 = vec4(float(_edr.x), float(_edr.y), float(_edr.z), float(_edr.w));
    _info.x = dot(_a0287, vec4( 8.00000000E+00, 4.00000000E+00, 2.00000000E+00, 1.00000000E+00));
    _a0289 = vec4(float(_edr_left.x), float(_edr_left.y), float(_edr_left.z), float(_edr_left.w));
    _info.y = dot(_a0289, vec4( 8.00000000E+00, 4.00000000E+00, 2.00000000E+00, 1.00000000E+00));
    _a0291 = vec4(float(_edr_up.x), float(_edr_up.y), float(_edr_up.z), float(_edr_up.w));
    _info.z = dot(_a0291, vec4( 8.00000000E+00, 4.00000000E+00, 2.00000000E+00, 1.00000000E+00));
    _x0295 = _info/vec3( 2.55000000E+02, 2.55000000E+02, 2.55000000E+02);
    _TMP45 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0295);
    _TMP296 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP45);
    _ret_0 = vec4(_TMP296.x, _TMP296.y, _TMP296.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
