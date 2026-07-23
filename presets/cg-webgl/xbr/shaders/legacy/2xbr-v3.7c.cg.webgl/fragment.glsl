// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/legacy -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/legacy/2xbr-v3.7c.cg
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
vec2 _x0063;
vec4 _r0107;
vec4 _r0117;
vec4 _r0127;
vec4 _r0137;
vec4 _r0147;
vec4 _r0157;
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
vec4 _TMP234;
vec4 _a0237;
vec4 _TMP238;
vec4 _a0241;
vec4 _TMP242;
vec4 _a0245;
vec4 _TMP246;
vec4 _a0249;
vec4 _TMP250;
vec4 _a0253;
vec4 _TMP256;
vec4 _a0259;
vec4 _TMP260;
vec4 _a0263;
vec4 _TMP264;
vec4 _a0267;
vec4 _TMP268;
vec4 _a0271;
vec4 _TMP272;
vec4 _a0275;
vec4 _TMP276;
vec4 _a0279;
vec4 _TMP280;
vec4 _a0283;
vec4 _TMP284;
vec4 _a0287;
vec4 _TMP288;
vec4 _a0291;
vec4 _TMP292;
vec4 _a0295;
vec4 _TMP296;
vec4 _a0299;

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

    _x0063 = gl_TexCoord[0].xy*_IN1._texture_size;
    _fp = fract(_x0063);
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
    _r0107.x = dot(_TMP4.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0107.y = dot(_TMP6.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0107.z = dot(_TMP10.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0107.w = dot(_TMP8.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0117.x = dot(_TMP5.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0117.y = dot(_TMP3.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0117.z = dot(_TMP9.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0117.w = dot(_TMP11.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0127.x = dot(_TMP7.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0127.y = dot(_TMP7.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0127.z = dot(_TMP7.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0127.w = dot(_TMP7.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0137.x = dot(_TMP20.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0137.y = dot(_TMP2.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0137.z = dot(_TMP15.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0137.w = dot(_TMP12.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0147.x = dot(_TMP14.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0147.y = dot(_TMP18.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0147.z = dot(_TMP0.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0147.w = dot(_TMP17.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0157.x = dot(_TMP13.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0157.y = dot(_TMP19.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0157.z = dot(_TMP1.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0157.w = dot(_TMP16.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _a0171 = _r0107.wxyz - _r0107;
    _TMP168 = abs(_a0171);
    _TMP21 = bvec4(_TMP168.x < 1.50000000E+01, _TMP168.y < 1.50000000E+01, _TMP168.z < 1.50000000E+01, _TMP168.w < 1.50000000E+01);
    _a0177 = _r0107.wxyz - _r0117;
    _TMP174 = abs(_a0177);
    _TMP22 = bvec4(_TMP174.x < 1.50000000E+01, _TMP174.y < 1.50000000E+01, _TMP174.z < 1.50000000E+01, _TMP174.w < 1.50000000E+01);
    _a0183 = _r0107.zwxy - _r0107.yzwx;
    _TMP180 = abs(_a0183);
    _TMP23 = bvec4(_TMP180.x < 1.50000000E+01, _TMP180.y < 1.50000000E+01, _TMP180.z < 1.50000000E+01, _TMP180.w < 1.50000000E+01);
    _a0189 = _r0107.zwxy - _r0117.zwxy;
    _TMP186 = abs(_a0189);
    _TMP24 = bvec4(_TMP186.x < 1.50000000E+01, _TMP186.y < 1.50000000E+01, _TMP186.z < 1.50000000E+01, _TMP186.w < 1.50000000E+01);
    _a0195 = _r0127 - _r0117.wxyz;
    _TMP192 = abs(_a0195);
    _TMP25 = bvec4(_TMP192.x < 1.50000000E+01, _TMP192.y < 1.50000000E+01, _TMP192.z < 1.50000000E+01, _TMP192.w < 1.50000000E+01);
    _a0201 = _r0107.wxyz - _r0157.yzwx;
    _TMP198 = abs(_a0201);
    _TMP26 = bvec4(_TMP198.x < 1.50000000E+01, _TMP198.y < 1.50000000E+01, _TMP198.z < 1.50000000E+01, _TMP198.w < 1.50000000E+01);
    _a0207 = _r0107.wxyz - _r0137;
    _TMP204 = abs(_a0207);
    _TMP27 = bvec4(_TMP204.x < 1.50000000E+01, _TMP204.y < 1.50000000E+01, _TMP204.z < 1.50000000E+01, _TMP204.w < 1.50000000E+01);
    _a0213 = _r0107.zwxy - _r0157;
    _TMP210 = abs(_a0213);
    _TMP28 = bvec4(_TMP210.x < 1.50000000E+01, _TMP210.y < 1.50000000E+01, _TMP210.z < 1.50000000E+01, _TMP210.w < 1.50000000E+01);
    _a0219 = _r0107.zwxy - _r0147;
    _TMP216 = abs(_a0219);
    _TMP29 = bvec4(_TMP216.x < 1.50000000E+01, _TMP216.y < 1.50000000E+01, _TMP216.z < 1.50000000E+01, _TMP216.w < 1.50000000E+01);
    _a0225 = _r0127 - _r0117.zwxy;
    _TMP222 = abs(_a0225);
    _TMP30 = bvec4(_TMP222.x < 1.50000000E+01, _TMP222.y < 1.50000000E+01, _TMP222.z < 1.50000000E+01, _TMP222.w < 1.50000000E+01);
    _a0231 = _r0127 - _r0117;
    _TMP228 = abs(_a0231);
    _TMP31 = bvec4(_TMP228.x < 1.50000000E+01, _TMP228.y < 1.50000000E+01, _TMP228.z < 1.50000000E+01, _TMP228.w < 1.50000000E+01);
    _interp_restriction_lv1 = bvec4(_r0127.x != _r0107.w && _r0127.x != _r0107.z && (!_TMP21.x && !_TMP22.x || !_TMP23.x && !_TMP24.x || _TMP25.x && (!_TMP26.x && !_TMP27.x || !_TMP28.x && !_TMP29.x) || _TMP30.x || _TMP31.x), _r0127.y != _r0107.x && _r0127.y != _r0107.w && (!_TMP21.y && !_TMP22.y || !_TMP23.y && !_TMP24.y || _TMP25.y && (!_TMP26.y && !_TMP27.y || !_TMP28.y && !_TMP29.y) || _TMP30.y || _TMP31.y), _r0127.z != _r0107.y && _r0127.z != _r0107.x && (!_TMP21.z && !_TMP22.z || !_TMP23.z && !_TMP24.z || _TMP25.z && (!_TMP26.z && !_TMP27.z || !_TMP28.z && !_TMP29.z) || _TMP30.z || _TMP31.z), _r0127.w != _r0107.z && _r0127.w != _r0107.y && (!_TMP21.w && !_TMP22.w || !_TMP23.w && !_TMP24.w || _TMP25.w && (!_TMP26.w && !_TMP27.w || !_TMP28.w && !_TMP29.w) || _TMP30.w || _TMP31.w));
    _interp_restriction_lv2_left = bvec4(_r0127.x != _r0117.z && _r0107.y != _r0117.z, _r0127.y != _r0117.w && _r0107.z != _r0117.w, _r0127.z != _r0117.x && _r0107.w != _r0117.x, _r0127.w != _r0117.y && _r0107.x != _r0117.y);
    _interp_restriction_lv2_up = bvec4(_r0127.x != _r0117.x && _r0107.x != _r0117.x, _r0127.y != _r0117.y && _r0107.y != _r0117.y, _r0127.z != _r0117.z && _r0107.z != _r0117.z, _r0127.w != _r0117.w && _r0107.w != _r0117.w);
    _a0237 = _r0127 - _r0117;
    _TMP234 = abs(_a0237);
    _a0241 = _r0127 - _r0117.zwxy;
    _TMP238 = abs(_a0241);
    _a0245 = _r0117.wxyz - _r0157;
    _TMP242 = abs(_a0245);
    _a0249 = _r0117.wxyz - _r0157.yzwx;
    _TMP246 = abs(_a0249);
    _a0253 = _r0107.zwxy - _r0107.wxyz;
    _TMP250 = abs(_a0253);
    _TMP32 = _TMP234 + _TMP238 + _TMP242 + _TMP246 + 4.00000000E+00*_TMP250;
    _a0259 = _r0107.zwxy - _r0107.yzwx;
    _TMP256 = abs(_a0259);
    _a0263 = _r0107.zwxy - _r0147;
    _TMP260 = abs(_a0263);
    _a0267 = _r0107.wxyz - _r0137;
    _TMP264 = abs(_a0267);
    _a0271 = _r0107.wxyz - _r0107;
    _TMP268 = abs(_a0271);
    _a0275 = _r0127 - _r0117.wxyz;
    _TMP272 = abs(_a0275);
    _TMP33 = _TMP256 + _TMP260 + _TMP264 + _TMP268 + 4.00000000E+00*_TMP272;
    _edr = bvec4(_TMP32.x < _TMP33.x && _interp_restriction_lv1.x, _TMP32.y < _TMP33.y && _interp_restriction_lv1.y, _TMP32.z < _TMP33.z && _interp_restriction_lv1.z, _TMP32.w < _TMP33.w && _interp_restriction_lv1.w);
    _a0279 = _r0107.wxyz - _r0117.zwxy;
    _TMP276 = abs(_a0279);
    _a0283 = _r0107.zwxy - _r0117;
    _TMP280 = abs(_a0283);
    _edr_left = bvec4((2.00000000E+00*_TMP276).x <= _TMP280.x && _interp_restriction_lv2_left.x, (2.00000000E+00*_TMP276).y <= _TMP280.y && _interp_restriction_lv2_left.y, (2.00000000E+00*_TMP276).z <= _TMP280.z && _interp_restriction_lv2_left.z, (2.00000000E+00*_TMP276).w <= _TMP280.w && _interp_restriction_lv2_left.w);
    _a0287 = _r0107.wxyz - _r0117.zwxy;
    _TMP284 = abs(_a0287);
    _a0291 = _r0107.zwxy - _r0117;
    _TMP288 = abs(_a0291);
    _edr_up = bvec4(_TMP284.x >= (2.00000000E+00*_TMP288).x && _interp_restriction_lv2_up.x, _TMP284.y >= (2.00000000E+00*_TMP288).y && _interp_restriction_lv2_up.y, _TMP284.z >= (2.00000000E+00*_TMP288).z && _interp_restriction_lv2_up.z, _TMP284.w >= (2.00000000E+00*_TMP288).w && _interp_restriction_lv2_up.w);
    _a0295 = _r0127 - _r0107.wxyz;
    _TMP292 = abs(_a0295);
    _a0299 = _r0127 - _r0107.zwxy;
    _TMP296 = abs(_a0299);
    _px = bvec4(_TMP292.x <= _TMP296.x, _TMP292.y <= _TMP296.y, _TMP292.z <= _TMP296.z, _TMP292.w <= _TMP296.w);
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
    _res = _TMP7.xyz;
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
    _ret_0 = vec4(_res.x, _res.y, _res.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
