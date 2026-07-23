// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-lv3-noblend.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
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
float _TMP50;
vec3 _TMP41;
vec3 _TMP43;
vec3 _TMP45;
vec3 _TMP47;
vec3 _TMP48;
vec3 _TMP46;
vec3 _TMP44;
vec3 _TMP42;
vec3 _TMP33;
vec3 _TMP35;
vec3 _TMP37;
vec3 _TMP39;
vec3 _TMP40;
vec3 _TMP38;
vec3 _TMP36;
vec3 _TMP34;
bvec4 _TMP30;
bvec4 _TMP29;
bvec4 _TMP28;
bvec4 _TMP25;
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
vec4 _TMP195;
vec4 _a0198;
vec4 _TMP199;
vec4 _a0202;
vec4 _TMP203;
vec4 _a0206;
vec4 _TMP207;
vec4 _a0210;
vec4 _TMP213;
vec4 _a0216;
vec4 _TMP217;
vec4 _a0220;
vec4 _TMP221;
vec4 _a0224;
vec4 _TMP225;
vec4 _a0228;
vec4 _TMP229;
vec4 _a0232;
vec4 _TMP233;
vec4 _a0236;
vec4 _TMP237;
vec4 _a0240;
vec4 _TMP243;
vec4 _a0246;
vec4 _TMP247;
vec4 _a0250;
vec4 _TMP251;
vec4 _a0254;
vec4 _TMP257;
vec4 _a0260;
vec4 _TMP263;
vec4 _a0266;
vec4 _TMP269;
vec4 _a0272;
vec4 _TMP273;
vec4 _a0276;
vec4 _TMP277;
vec4 _a0280;
vec2 _r0282;
vec2 _a0288;
uniform float _XBR_EQ_THRESHOLD;
uniform float _XBR_EQ_THRESHOLD2;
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
    bvec4 _interp_restriction_lv1;
    bvec4 _interp_restriction_lv2_left;
    bvec4 _interp_restriction_lv2_up;
    bvec4 _interp_restriction_lv3_left;
    bvec4 _interp_restriction_lv3_up;
    bvec4 _nc;
    bvec4 _fx;
    bvec4 _fx_left;
    bvec4 _fx_up;
    bvec4 _fx3_left;
    bvec4 _fx3_up;
    vec2 _fp;
    vec4 _wd1;
    vec4 _wd2;
    vec2 _df12;
    vec3 _res;

    _x0074 = gl_TexCoord[0].xy*_IN1._texture_size;
    _fp = fract(_x0074);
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
    _r0118.x = dot(_TMP4.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0118.y = dot(_TMP6.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0118.z = dot(_TMP10.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0118.w = dot(_TMP8.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0128.x = dot(_TMP5.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0128.y = dot(_TMP3.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0128.z = dot(_TMP9.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0128.w = dot(_TMP11.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0138.x = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0138.y = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0138.z = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0138.w = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0148.x = dot(_TMP20.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0148.y = dot(_TMP2.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0148.z = dot(_TMP15.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0148.w = dot(_TMP12.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0158.x = dot(_TMP14.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0158.y = dot(_TMP18.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0158.z = dot(_TMP0.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0158.w = dot(_TMP17.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0168.x = dot(_TMP13.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0168.y = dot(_TMP19.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0168.z = dot(_TMP1.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0168.w = dot(_TMP16.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _fx = bvec4((vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp.x).x > 1.50000000E+00, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp.x).y > 5.00000000E-01, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp.x).z > -5.00000000E-01, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp.x).w > 5.00000000E-01);
    _fx_left = bvec4((vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp.x).x > 1.00000000E+00, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp.x).y > 1.00000000E+00, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp.x).z > -5.00000000E-01, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp.x).w > 0.00000000E+00);
    _fx_up = bvec4((vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp.x).x > 2.00000000E+00, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp.x).y > 0.00000000E+00, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp.x).z > -1.00000000E+00, (vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp.x).w > 5.00000000E-01);
    _fx3_left = bvec4((vec4( 6.00000000E+00, -2.00000000E+00, -6.00000000E+00, 2.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 6.00000000E+00, -2.00000000E+00, -6.00000000E+00)*_fp.x).x > 5.00000000E+00, (vec4( 6.00000000E+00, -2.00000000E+00, -6.00000000E+00, 2.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 6.00000000E+00, -2.00000000E+00, -6.00000000E+00)*_fp.x).y > 3.00000000E+00, (vec4( 6.00000000E+00, -2.00000000E+00, -6.00000000E+00, 2.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 6.00000000E+00, -2.00000000E+00, -6.00000000E+00)*_fp.x).z > -3.00000000E+00, (vec4( 6.00000000E+00, -2.00000000E+00, -6.00000000E+00, 2.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 6.00000000E+00, -2.00000000E+00, -6.00000000E+00)*_fp.x).w > -1.00000000E+00);
    _fx3_up = bvec4((vec4( 2.00000000E+00, -6.00000000E+00, -2.00000000E+00, 6.00000000E+00)*_fp.y + vec4( 6.00000000E+00, 2.00000000E+00, -6.00000000E+00, -2.00000000E+00)*_fp.x).x > 5.00000000E+00, (vec4( 2.00000000E+00, -6.00000000E+00, -2.00000000E+00, 6.00000000E+00)*_fp.y + vec4( 6.00000000E+00, 2.00000000E+00, -6.00000000E+00, -2.00000000E+00)*_fp.x).y > -1.00000000E+00, (vec4( 2.00000000E+00, -6.00000000E+00, -2.00000000E+00, 6.00000000E+00)*_fp.y + vec4( 6.00000000E+00, 2.00000000E+00, -6.00000000E+00, -2.00000000E+00)*_fp.x).z > -3.00000000E+00, (vec4( 2.00000000E+00, -6.00000000E+00, -2.00000000E+00, 6.00000000E+00)*_fp.y + vec4( 6.00000000E+00, 2.00000000E+00, -6.00000000E+00, -2.00000000E+00)*_fp.x).w > 3.00000000E+00);
    _interp_restriction_lv1 = bvec4(_r0138.x != _r0118.w && _r0138.x != _r0118.z, _r0138.y != _r0118.x && _r0138.y != _r0118.w, _r0138.z != _r0118.y && _r0138.z != _r0118.x, _r0138.w != _r0118.z && _r0138.w != _r0118.y);
    _interp_restriction_lv2_left = bvec4(_r0138.x != _r0128.z && _r0118.y != _r0128.z, _r0138.y != _r0128.w && _r0118.z != _r0128.w, _r0138.z != _r0128.x && _r0118.w != _r0128.x, _r0138.w != _r0128.y && _r0118.x != _r0128.y);
    _interp_restriction_lv2_up = bvec4(_r0138.x != _r0128.x && _r0118.x != _r0128.x, _r0138.y != _r0128.y && _r0118.y != _r0128.y, _r0138.z != _r0128.z && _r0118.z != _r0128.z, _r0138.w != _r0128.w && _r0118.w != _r0128.w);
    _a0182 = _r0128.zwxy - _r0158.wxyz;
    _TMP179 = abs(_a0182);
    _TMP21 = bvec4(_TMP179.x < _XBR_EQ_THRESHOLD2, _TMP179.y < _XBR_EQ_THRESHOLD2, _TMP179.z < _XBR_EQ_THRESHOLD2, _TMP179.w < _XBR_EQ_THRESHOLD2);
    _interp_restriction_lv3_left = bvec4(_TMP21.x && _r0168.w != _r0158.w, _TMP21.y && _r0168.x != _r0158.x, _TMP21.z && _r0168.y != _r0158.y, _TMP21.w && _r0168.z != _r0158.z);
    _a0188 = _r0128 - _r0148.yzwx;
    _TMP185 = abs(_a0188);
    _TMP22 = bvec4(_TMP185.x < _XBR_EQ_THRESHOLD2, _TMP185.y < _XBR_EQ_THRESHOLD2, _TMP185.z < _XBR_EQ_THRESHOLD2, _TMP185.w < _XBR_EQ_THRESHOLD2);
    _interp_restriction_lv3_up = bvec4(_TMP22.x && _r0168.z != _r0148.y, _TMP22.y && _r0168.w != _r0148.z, _TMP22.z && _r0168.x != _r0148.w, _TMP22.w && _r0168.y != _r0148.x);
    _a0194 = _r0138 - _r0128;
    _TMP191 = abs(_a0194);
    _a0198 = _r0138 - _r0128.zwxy;
    _TMP195 = abs(_a0198);
    _a0202 = _r0128.wxyz - _r0168;
    _TMP199 = abs(_a0202);
    _a0206 = _r0128.wxyz - _r0168.yzwx;
    _TMP203 = abs(_a0206);
    _a0210 = _r0118.zwxy - _r0118.wxyz;
    _TMP207 = abs(_a0210);
    _wd1 = _TMP191 + _TMP195 + _TMP199 + _TMP203 + 4.00000000E+00*_TMP207;
    _a0216 = _r0118.zwxy - _r0118.yzwx;
    _TMP213 = abs(_a0216);
    _a0220 = _r0118.zwxy - _r0158;
    _TMP217 = abs(_a0220);
    _a0224 = _r0118.wxyz - _r0148;
    _TMP221 = abs(_a0224);
    _a0228 = _r0118.wxyz - _r0118;
    _TMP225 = abs(_a0228);
    _a0232 = _r0138 - _r0128.wxyz;
    _TMP229 = abs(_a0232);
    _wd2 = _TMP213 + _TMP217 + _TMP221 + _TMP225 + 4.00000000E+00*_TMP229;
    _edri = bvec4(_wd1.x <= _wd2.x && _interp_restriction_lv1.x, _wd1.y <= _wd2.y && _interp_restriction_lv1.y, _wd1.z <= _wd2.z && _interp_restriction_lv1.z, _wd1.w <= _wd2.w && _interp_restriction_lv1.w);
    _edr = bvec4(_wd1.x < _wd2.x && _interp_restriction_lv1.x, _wd1.y < _wd2.y && _interp_restriction_lv1.y, _wd1.z < _wd2.z && _interp_restriction_lv1.z, _wd1.w < _wd2.w && _interp_restriction_lv1.w);
    _edr = bvec4(_edr.x && (!_edri.y || !_edri.w), _edr.y && (!_edri.z || !_edri.x), _edr.z && (!_edri.w || !_edri.y), _edr.w && (!_edri.x || !_edri.z));
    _a0236 = _r0118.wxyz - _r0128.zwxy;
    _TMP233 = abs(_a0236);
    _a0240 = _r0118.zwxy - _r0128;
    _TMP237 = abs(_a0240);
    _a0246 = _r0138 - _r0128;
    _TMP243 = abs(_a0246);
    _TMP25 = bvec4(_TMP243.x < _XBR_EQ_THRESHOLD, _TMP243.y < _XBR_EQ_THRESHOLD, _TMP243.z < _XBR_EQ_THRESHOLD, _TMP243.w < _XBR_EQ_THRESHOLD);
    _edr_left = bvec4((_XBR_LV2_COEFFICIENT*_TMP233).x <= _TMP237.x && _interp_restriction_lv2_left.x && _edr.x && !_edri.y && _TMP25.x, (_XBR_LV2_COEFFICIENT*_TMP233).y <= _TMP237.y && _interp_restriction_lv2_left.y && _edr.y && !_edri.z && _TMP25.y, (_XBR_LV2_COEFFICIENT*_TMP233).z <= _TMP237.z && _interp_restriction_lv2_left.z && _edr.z && !_edri.w && _TMP25.z, (_XBR_LV2_COEFFICIENT*_TMP233).w <= _TMP237.w && _interp_restriction_lv2_left.w && _edr.w && !_edri.x && _TMP25.w);
    _a0250 = _r0118.wxyz - _r0128.zwxy;
    _TMP247 = abs(_a0250);
    _a0254 = _r0118.zwxy - _r0128;
    _TMP251 = abs(_a0254);
    _a0260 = _r0138 - _r0128.zwxy;
    _TMP257 = abs(_a0260);
    _TMP28 = bvec4(_TMP257.x < _XBR_EQ_THRESHOLD, _TMP257.y < _XBR_EQ_THRESHOLD, _TMP257.z < _XBR_EQ_THRESHOLD, _TMP257.w < _XBR_EQ_THRESHOLD);
    _edr_up = bvec4(_TMP247.x >= (_XBR_LV2_COEFFICIENT*_TMP251).x && _interp_restriction_lv2_up.x && _edr.x && !_edri.w && _TMP28.x, _TMP247.y >= (_XBR_LV2_COEFFICIENT*_TMP251).y && _interp_restriction_lv2_up.y && _edr.y && !_edri.x && _TMP28.y, _TMP247.z >= (_XBR_LV2_COEFFICIENT*_TMP251).z && _interp_restriction_lv2_up.z && _edr.z && !_edri.y && _TMP28.z, _TMP247.w >= (_XBR_LV2_COEFFICIENT*_TMP251).w && _interp_restriction_lv2_up.w && _edr.w && !_edri.z && _TMP28.w);
    _a0266 = _r0138 - _r0158.yzwx;
    _TMP263 = abs(_a0266);
    _TMP29 = bvec4(_TMP263.x < _XBR_EQ_THRESHOLD, _TMP263.y < _XBR_EQ_THRESHOLD, _TMP263.z < _XBR_EQ_THRESHOLD, _TMP263.w < _XBR_EQ_THRESHOLD);
    _a0272 = _r0138 - _r0148.wxyz;
    _TMP269 = abs(_a0272);
    _TMP30 = bvec4(_TMP269.x < _XBR_EQ_THRESHOLD, _TMP269.y < _XBR_EQ_THRESHOLD, _TMP269.z < _XBR_EQ_THRESHOLD, _TMP269.w < _XBR_EQ_THRESHOLD);
    _nc = bvec4(_edr.x && (_fx.x || _edr_left.x && (_fx_left.x || _interp_restriction_lv3_left.x && _fx3_left.x && _TMP29.x) || _edr_up.x && (_fx_up.x || _interp_restriction_lv3_up.x && _fx3_up.x && _TMP30.x)), _edr.y && (_fx.y || _edr_left.y && (_fx_left.y || _interp_restriction_lv3_left.y && _fx3_left.y && _TMP29.y) || _edr_up.y && (_fx_up.y || _interp_restriction_lv3_up.y && _fx3_up.y && _TMP30.y)), _edr.z && (_fx.z || _edr_left.z && (_fx_left.z || _interp_restriction_lv3_left.z && _fx3_left.z && _TMP29.z) || _edr_up.z && (_fx_up.z || _interp_restriction_lv3_up.z && _fx3_up.z && _TMP30.z)), _edr.w && (_fx.w || _edr_left.w && (_fx_left.w || _interp_restriction_lv3_left.w && _fx3_left.w && _TMP29.w) || _edr_up.w && (_fx_up.w || _interp_restriction_lv3_up.w && _fx3_up.w && _TMP30.w)));
    _a0276 = _r0138 - _r0118.wxyz;
    _TMP273 = abs(_a0276);
    _a0280 = _r0138 - _r0118.zwxy;
    _TMP277 = abs(_a0280);
    _px = bvec4(_TMP273.x <= _TMP277.x, _TMP273.y <= _TMP277.y, _TMP273.z <= _TMP277.z, _TMP273.w <= _TMP277.w);
    if (_nc.x) { // if begin
        if (_px.x) { // if begin
            _TMP34 = _TMP8.xyz;
        } else {
            _TMP34 = _TMP10.xyz;
        } // end if
        _TMP33 = _TMP34;
    } else {
        if (_nc.y) { // if begin
            if (_px.y) { // if begin
                _TMP36 = _TMP4.xyz;
            } else {
                _TMP36 = _TMP8.xyz;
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
                if (_nc.w) { // if begin
                    if (_px.w) { // if begin
                        _TMP40 = _TMP10.xyz;
                    } else {
                        _TMP40 = _TMP6.xyz;
                    } // end if
                    _TMP39 = _TMP40;
                } else {
                    _TMP39 = _TMP7.xyz;
                } // end if
                _TMP37 = _TMP39;
            } // end if
            _TMP35 = _TMP37;
        } // end if
        _TMP33 = _TMP35;
    } // end if
    if (_nc.w) { // if begin
        if (_px.w) { // if begin
            _TMP42 = _TMP10.xyz;
        } else {
            _TMP42 = _TMP6.xyz;
        } // end if
        _TMP41 = _TMP42;
    } else {
        if (_nc.z) { // if begin
            if (_px.z) { // if begin
                _TMP44 = _TMP6.xyz;
            } else {
                _TMP44 = _TMP4.xyz;
            } // end if
            _TMP43 = _TMP44;
        } else {
            if (_nc.y) { // if begin
                if (_px.y) { // if begin
                    _TMP46 = _TMP4.xyz;
                } else {
                    _TMP46 = _TMP8.xyz;
                } // end if
                _TMP45 = _TMP46;
            } else {
                if (_nc.x) { // if begin
                    if (_px.x) { // if begin
                        _TMP48 = _TMP8.xyz;
                    } else {
                        _TMP48 = _TMP10.xyz;
                    } // end if
                    _TMP47 = _TMP48;
                } else {
                    _TMP47 = _TMP7.xyz;
                } // end if
                _TMP45 = _TMP47;
            } // end if
            _TMP43 = _TMP45;
        } // end if
        _TMP41 = _TMP43;
    } // end if
    _r0282.x = dot(_TMP33, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _r0282.y = dot(_TMP41, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _a0288 = _r0282 - _r0138.xy;
    _df12 = abs(_a0288);
    _TMP50 = float((_df12.y >= _df12.x));
    _res = _TMP33 + _TMP50*(_TMP41 - _TMP33);
    _ret_0 = vec4(_res.x, _res.y, _res.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
