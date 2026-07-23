// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-lv2-noblend.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//semantic XBR_EQ_THRESHOLD
//semantic XBR_LV2_COEFFICIENT
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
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
float _TMP42;
vec3 _TMP35;
vec3 _TMP37;
vec3 _TMP39;
vec3 _TMP40;
vec3 _TMP38;
vec3 _TMP36;
vec3 _TMP29;
vec3 _TMP31;
vec3 _TMP33;
vec3 _TMP34;
vec3 _TMP32;
vec3 _TMP30;
bvec4 _TMP26;
bvec4 _TMP23;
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
vec4 _TMP172;
vec4 _a0175;
vec4 _TMP176;
vec4 _a0179;
vec4 _TMP180;
vec4 _a0183;
vec4 _TMP184;
vec4 _a0187;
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
vec4 _TMP220;
vec4 _a0223;
vec4 _TMP224;
vec4 _a0227;
vec4 _TMP228;
vec4 _a0231;
vec4 _TMP234;
vec4 _a0237;
vec4 _TMP238;
vec4 _a0241;
vec4 _TMP242;
vec4 _a0245;
vec2 _r0247;
vec2 _a0253;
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
    bvec4 _interp_restriction_lv1;
    bvec4 _interp_restriction_lv2_left;
    bvec4 _interp_restriction_lv2_up;
    bvec4 _nc;
    bvec4 _fx;
    bvec4 _fx_left;
    bvec4 _fx_up;
    vec2 _fp;
    vec4 _wd1;
    vec4 _wd2;
    vec2 _df12;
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
    _r0107.x = dot(_TMP4.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0107.y = dot(_TMP6.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0107.z = dot(_TMP10.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0107.w = dot(_TMP8.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0117.x = dot(_TMP5.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0117.y = dot(_TMP3.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0117.z = dot(_TMP9.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0117.w = dot(_TMP11.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0127.x = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0127.y = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0127.z = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0127.w = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0137.x = dot(_TMP20.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0137.y = dot(_TMP2.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0137.z = dot(_TMP15.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0137.w = dot(_TMP12.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0147.x = dot(_TMP14.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0147.y = dot(_TMP18.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0147.z = dot(_TMP0.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0147.w = dot(_TMP17.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0157.x = dot(_TMP13.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0157.y = dot(_TMP19.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0157.z = dot(_TMP1.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0157.w = dot(_TMP16.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _fx = bvec4((vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp.x).x > 1.50000000E+00, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp.x).y > 5.00000000E-01, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp.x).z > -5.00000000E-01, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp.x).w > 5.00000000E-01);
    _fx_left = bvec4((vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp.x).x > 1.00000000E+00, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp.x).y > 1.00000000E+00, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp.x).z > -5.00000000E-01, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp.x).w > 0.00000000E+00);
    _fx_up = bvec4((vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp.x).x > 2.00000000E+00, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp.x).y > 0.00000000E+00, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp.x).z > -1.00000000E+00, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp.x).w > 5.00000000E-01);
    _interp_restriction_lv1 = bvec4(_r0127.x != _r0107.w && _r0127.x != _r0107.z, _r0127.y != _r0107.x && _r0127.y != _r0107.w, _r0127.z != _r0107.y && _r0127.z != _r0107.x, _r0127.w != _r0107.z && _r0127.w != _r0107.y);
    _interp_restriction_lv2_left = bvec4(_r0127.x != _r0117.z && _r0107.y != _r0117.z, _r0127.y != _r0117.w && _r0107.z != _r0117.w, _r0127.z != _r0117.x && _r0107.w != _r0117.x, _r0127.w != _r0117.y && _r0107.x != _r0117.y);
    _interp_restriction_lv2_up = bvec4(_r0127.x != _r0117.x && _r0107.x != _r0117.x, _r0127.y != _r0117.y && _r0107.y != _r0117.y, _r0127.z != _r0117.z && _r0107.z != _r0117.z, _r0127.w != _r0117.w && _r0107.w != _r0117.w);
    _a0171 = _r0127 - _r0117;
    _TMP168 = abs(_a0171);
    _a0175 = _r0127 - _r0117.zwxy;
    _TMP172 = abs(_a0175);
    _a0179 = _r0117.wxyz - _r0157;
    _TMP176 = abs(_a0179);
    _a0183 = _r0117.wxyz - _r0157.yzwx;
    _TMP180 = abs(_a0183);
    _a0187 = _r0107.zwxy - _r0107.wxyz;
    _TMP184 = abs(_a0187);
    _wd1 = _TMP168 + _TMP172 + _TMP176 + _TMP180 + 4.00000000E+00*_TMP184;
    _a0193 = _r0107.zwxy - _r0107.yzwx;
    _TMP190 = abs(_a0193);
    _a0197 = _r0107.zwxy - _r0147;
    _TMP194 = abs(_a0197);
    _a0201 = _r0107.wxyz - _r0137;
    _TMP198 = abs(_a0201);
    _a0205 = _r0107.wxyz - _r0107;
    _TMP202 = abs(_a0205);
    _a0209 = _r0127 - _r0117.wxyz;
    _TMP206 = abs(_a0209);
    _wd2 = _TMP190 + _TMP194 + _TMP198 + _TMP202 + 4.00000000E+00*_TMP206;
    _edri = bvec4(_wd1.x <= _wd2.x && _interp_restriction_lv1.x, _wd1.y <= _wd2.y && _interp_restriction_lv1.y, _wd1.z <= _wd2.z && _interp_restriction_lv1.z, _wd1.w <= _wd2.w && _interp_restriction_lv1.w);
    _edr = bvec4(_wd1.x < _wd2.x && _interp_restriction_lv1.x, _wd1.y < _wd2.y && _interp_restriction_lv1.y, _wd1.z < _wd2.z && _interp_restriction_lv1.z, _wd1.w < _wd2.w && _interp_restriction_lv1.w);
    _edr = bvec4(_edr.x && (!_edri.y || !_edri.w), _edr.y && (!_edri.z || !_edri.x), _edr.z && (!_edri.w || !_edri.y), _edr.w && (!_edri.x || !_edri.z));
    _a0213 = _r0107.wxyz - _r0117.zwxy;
    _TMP210 = abs(_a0213);
    _a0217 = _r0107.zwxy - _r0117;
    _TMP214 = abs(_a0217);
    _a0223 = _r0127 - _r0117;
    _TMP220 = abs(_a0223);
    _TMP23 = bvec4(_TMP220.x < _XBR_EQ_THRESHOLD, _TMP220.y < _XBR_EQ_THRESHOLD, _TMP220.z < _XBR_EQ_THRESHOLD, _TMP220.w < _XBR_EQ_THRESHOLD);
    _edr_left = bvec4((_XBR_LV2_COEFFICIENT*_TMP210).x <= _TMP214.x && _interp_restriction_lv2_left.x && _edr.x && !_edri.y && _TMP23.x, (_XBR_LV2_COEFFICIENT*_TMP210).y <= _TMP214.y && _interp_restriction_lv2_left.y && _edr.y && !_edri.z && _TMP23.y, (_XBR_LV2_COEFFICIENT*_TMP210).z <= _TMP214.z && _interp_restriction_lv2_left.z && _edr.z && !_edri.w && _TMP23.z, (_XBR_LV2_COEFFICIENT*_TMP210).w <= _TMP214.w && _interp_restriction_lv2_left.w && _edr.w && !_edri.x && _TMP23.w);
    _a0227 = _r0107.wxyz - _r0117.zwxy;
    _TMP224 = abs(_a0227);
    _a0231 = _r0107.zwxy - _r0117;
    _TMP228 = abs(_a0231);
    _a0237 = _r0127 - _r0117.zwxy;
    _TMP234 = abs(_a0237);
    _TMP26 = bvec4(_TMP234.x < _XBR_EQ_THRESHOLD, _TMP234.y < _XBR_EQ_THRESHOLD, _TMP234.z < _XBR_EQ_THRESHOLD, _TMP234.w < _XBR_EQ_THRESHOLD);
    _edr_up = bvec4(_TMP224.x >= (_XBR_LV2_COEFFICIENT*_TMP228).x && _interp_restriction_lv2_up.x && _edr.x && !_edri.w && _TMP26.x, _TMP224.y >= (_XBR_LV2_COEFFICIENT*_TMP228).y && _interp_restriction_lv2_up.y && _edr.y && !_edri.x && _TMP26.y, _TMP224.z >= (_XBR_LV2_COEFFICIENT*_TMP228).z && _interp_restriction_lv2_up.z && _edr.z && !_edri.y && _TMP26.z, _TMP224.w >= (_XBR_LV2_COEFFICIENT*_TMP228).w && _interp_restriction_lv2_up.w && _edr.w && !_edri.z && _TMP26.w);
    _nc = bvec4(_edr.x && (_fx.x || _edr_left.x && _fx_left.x || _edr_up.x && _fx_up.x), _edr.y && (_fx.y || _edr_left.y && _fx_left.y || _edr_up.y && _fx_up.y), _edr.z && (_fx.z || _edr_left.z && _fx_left.z || _edr_up.z && _fx_up.z), _edr.w && (_fx.w || _edr_left.w && _fx_left.w || _edr_up.w && _fx_up.w));
    _a0241 = _r0127 - _r0107.wxyz;
    _TMP238 = abs(_a0241);
    _a0245 = _r0127 - _r0107.zwxy;
    _TMP242 = abs(_a0245);
    _px = bvec4(_TMP238.x <= _TMP242.x, _TMP238.y <= _TMP242.y, _TMP238.z <= _TMP242.z, _TMP238.w <= _TMP242.w);
    if (_nc.x) { // if begin
        if (_px.x) { // if begin
            _TMP30 = _TMP8.xyz;
        } else {
            _TMP30 = _TMP10.xyz;
        } // end if
        _TMP29 = _TMP30;
    } else {
        if (_nc.y) { // if begin
            if (_px.y) { // if begin
                _TMP32 = _TMP4.xyz;
            } else {
                _TMP32 = _TMP8.xyz;
            } // end if
            _TMP31 = _TMP32;
        } else {
            if (_nc.z) { // if begin
                if (_px.z) { // if begin
                    _TMP34 = _TMP6.xyz;
                } else {
                    _TMP34 = _TMP4.xyz;
                } // end if
                _TMP33 = _TMP34;
            } else {
                _TMP33 = _TMP7.xyz;
            } // end if
            _TMP31 = _TMP33;
        } // end if
        _TMP29 = _TMP31;
    } // end if
    if (_nc.w) { // if begin
        if (_px.w) { // if begin
            _TMP36 = _TMP10.xyz;
        } else {
            _TMP36 = _TMP6.xyz;
        } // end if
        _TMP35 = _TMP36;
    } else {
        if (_nc.z) { // if begin
            if (_px.z) { // if begin
                _TMP38 = _TMP6.xyz;
            } else {
                _TMP38 = _TMP4.xyz;
            } // end if
            _TMP37 = _TMP38;
        } else {
            if (_nc.y) { // if begin
                if (_px.y) { // if begin
                    _TMP40 = _TMP4.xyz;
                } else {
                    _TMP40 = _TMP8.xyz;
                } // end if
                _TMP39 = _TMP40;
            } else {
                _TMP39 = _TMP7.xyz;
            } // end if
            _TMP37 = _TMP39;
        } // end if
        _TMP35 = _TMP37;
    } // end if
    _r0247.x = dot(_TMP29, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0247.y = dot(_TMP35, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _a0253 = _r0247 - _r0127.xy;
    _df12 = abs(_a0253);
    _TMP42 = float((_df12.y >= _df12.x));
    _res = _TMP29 + _TMP42*(_TMP35 - _TMP29);
    _ret_0 = vec4(_res.x, _res.y, _res.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
