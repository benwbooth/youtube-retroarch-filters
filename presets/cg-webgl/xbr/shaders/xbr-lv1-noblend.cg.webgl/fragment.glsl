// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-lv1-noblend.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//semantic XBR_Y_WEIGHT
//semantic XBR_EQ_THRESHOLD
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float XBR_Y_WEIGHT :  : _XBR_Y_WEIGHT : -1 : 1
//var float XBR_EQ_THRESHOLD :  : _XBR_EQ_THRESHOLD : -1 : 1
//var float2 VAR.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VAR.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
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
    vec2 _texCoord;
    vec4 _t1;
};

vec4 _ret_0;
vec3 _TMP29;
vec3 _TMP30;
float _TMP26;
float _TMP25;
bool _TMP24;
bool _TMP23;
bool _TMP22;
bool _TMP21;
bool _TMP20;
bool _TMP19;
bool _TMP18;
bool _TMP17;
bool _TMP16;
bool _TMP15;
bool _TMP14;
float _TMP13;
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
vec2 _TMP0;
uniform sampler2D _decal1;
uniform input _IN1;
vec2 _x0045;
vec2 _val0047;
vec2 _c0049;
vec2 _c0051;
vec2 _c0053;
vec2 _c0057;
vec2 _c0059;
vec2 _c0061;
vec2 _c0063;
vec2 _c0065;
vec2 _c0067;
vec2 _c0069;
vec2 _c0071;
float _TMP72;
vec3 _b0075;
float _TMP76;
vec3 _b0079;
float _TMP80;
vec3 _b0083;
float _TMP84;
vec3 _b0087;
float _TMP88;
vec3 _b0091;
float _TMP92;
vec3 _b0095;
float _TMP96;
vec3 _b0099;
float _TMP100;
vec3 _b0103;
float _TMP104;
vec3 _b0107;
float _TMP108;
vec3 _b0111;
float _TMP112;
vec3 _b0115;
float _TMP116;
vec3 _b0119;
float _TMP124;
float _a0127;
float _TMP130;
float _a0133;
float _TMP136;
float _a0139;
float _TMP142;
float _a0145;
float _TMP148;
float _a0151;
float _TMP154;
float _a0157;
float _TMP160;
float _a0163;
float _TMP166;
float _a0169;
float _TMP172;
float _a0175;
float _TMP178;
float _a0181;
float _TMP184;
float _a0187;
float _TMP190;
float _a0193;
float _TMP194;
float _a0197;
float _TMP198;
float _a0201;
float _TMP202;
float _a0205;
float _TMP206;
float _a0209;
float _TMP212;
float _a0215;
float _TMP216;
float _a0219;
float _TMP220;
float _a0223;
float _TMP224;
float _a0227;
float _TMP228;
float _a0231;
float _TMP232;
float _a0235;
float _TMP236;
float _a0239;
uniform float _XBR_Y_WEIGHT;
uniform float _XBR_EQ_THRESHOLD;

 // main procedure, the original name was main_fragment
void main()
{

    bool _edr;
    bool _px;
    bool _interp_restriction_lv1;
    bool _nc;
    bool _fx;
    vec2 _pos;
    vec2 _dir;
    vec2 _g1;
    vec2 _g2;

    _x0045 = gl_TexCoord[0].xy*_IN1._texture_size;
    _TMP0 = fract(_x0045);
    _pos = _TMP0 - vec2( 5.00000000E-01, 5.00000000E-01);
    _val0047 = vec2(float((_pos.x > 0.00000000E+00)), float((_pos.y > 0.00000000E+00)));
    _dir = _val0047 - vec2(float((_pos.x < 0.00000000E+00)), float((_pos.y < 0.00000000E+00)));
    _g1 = _dir*gl_TexCoord[1].xy;
    _g2 = _dir*gl_TexCoord[1].zw;
    _c0049 = gl_TexCoord[0].xy + _g1;
    _TMP1 = texture2D(_decal1, _c0049);
    _c0051 = (gl_TexCoord[0].xy + _g1) - _g2;
    _TMP2 = texture2D(_decal1, _c0051);
    _c0053 = gl_TexCoord[0].xy + _g2;
    _TMP3 = texture2D(_decal1, _c0053);
    _TMP4 = texture2D(_decal1, gl_TexCoord[0].xy);
    _c0057 = gl_TexCoord[0].xy - _g2;
    _TMP5 = texture2D(_decal1, _c0057);
    _c0059 = (gl_TexCoord[0].xy - _g1) + _g2;
    _TMP6 = texture2D(_decal1, _c0059);
    _c0061 = gl_TexCoord[0].xy - _g1;
    _TMP7 = texture2D(_decal1, _c0061);
    _c0063 = (gl_TexCoord[0].xy - _g1) - _g2;
    _TMP8 = texture2D(_decal1, _c0063);
    _c0065 = gl_TexCoord[0].xy - 2.00000000E+00*_g2;
    _TMP9 = texture2D(_decal1, _c0065);
    _c0067 = (gl_TexCoord[0].xy - _g1) - 2.00000000E+00*_g2;
    _TMP10 = texture2D(_decal1, _c0067);
    _c0069 = gl_TexCoord[0].xy - 2.00000000E+00*_g1;
    _TMP11 = texture2D(_decal1, _c0069);
    _c0071 = (gl_TexCoord[0].xy - 2.00000000E+00*_g1) - _g2;
    _TMP12 = texture2D(_decal1, _c0071);
    _b0075 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _TMP72 = dot(_TMP1.xyz, _b0075);
    _b0079 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _TMP76 = dot(_TMP2.xyz, _b0079);
    _b0083 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _TMP80 = dot(_TMP3.xyz, _b0083);
    _b0087 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _TMP84 = dot(_TMP4.xyz, _b0087);
    _b0091 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _TMP88 = dot(_TMP5.xyz, _b0091);
    _b0095 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _TMP92 = dot(_TMP6.xyz, _b0095);
    _b0099 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _TMP96 = dot(_TMP7.xyz, _b0099);
    _b0103 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _TMP100 = dot(_TMP8.xyz, _b0103);
    _b0107 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _TMP104 = dot(_TMP10.xyz, _b0107);
    _b0111 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _TMP108 = dot(_TMP12.xyz, _b0111);
    _b0115 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _TMP112 = dot(_TMP11.xyz, _b0115);
    _b0119 = _XBR_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _TMP116 = dot(_TMP9.xyz, _b0119);
    _TMP13 = dot(_dir, _pos);
    _fx = _TMP13 > 5.00000000E-01;
    _a0127 = _TMP88 - _TMP72;
    _TMP124 = abs(_a0127);
    _TMP14 = _TMP124 < _XBR_EQ_THRESHOLD;
    _a0133 = _TMP88 - _TMP76;
    _TMP130 = abs(_a0133);
    _TMP15 = _TMP130 < _XBR_EQ_THRESHOLD;
    _a0139 = _TMP96 - _TMP80;
    _TMP136 = abs(_a0139);
    _TMP16 = _TMP136 < _XBR_EQ_THRESHOLD;
    _a0145 = _TMP96 - _TMP92;
    _TMP142 = abs(_a0145);
    _TMP17 = _TMP142 < _XBR_EQ_THRESHOLD;
    _a0151 = _TMP84 - _TMP100;
    _TMP148 = abs(_a0151);
    _TMP18 = _TMP148 < _XBR_EQ_THRESHOLD;
    _a0157 = _TMP88 - _TMP116;
    _TMP154 = abs(_a0157);
    _TMP19 = _TMP154 < _XBR_EQ_THRESHOLD;
    _a0163 = _TMP88 - _TMP104;
    _TMP160 = abs(_a0163);
    _TMP20 = _TMP160 < _XBR_EQ_THRESHOLD;
    _a0169 = _TMP96 - _TMP112;
    _TMP166 = abs(_a0169);
    _TMP21 = _TMP166 < _XBR_EQ_THRESHOLD;
    _a0175 = _TMP96 - _TMP108;
    _TMP172 = abs(_a0175);
    _TMP22 = _TMP172 < _XBR_EQ_THRESHOLD;
    _a0181 = _TMP84 - _TMP92;
    _TMP178 = abs(_a0181);
    _TMP23 = _TMP178 < _XBR_EQ_THRESHOLD;
    _a0187 = _TMP84 - _TMP76;
    _TMP184 = abs(_a0187);
    _TMP24 = _TMP184 < _XBR_EQ_THRESHOLD;
    _interp_restriction_lv1 = _TMP84 != _TMP88 && _TMP84 != _TMP96 && (!_TMP14 && !_TMP15 || !_TMP16 && !_TMP17 || _TMP18 && (!_TMP19 && !_TMP20 || !_TMP21 && !_TMP22) || _TMP23 || _TMP24);
    _a0193 = _TMP84 - _TMP76;
    _TMP190 = abs(_a0193);
    _a0197 = _TMP84 - _TMP92;
    _TMP194 = abs(_a0197);
    _a0201 = _TMP100 - _TMP112;
    _TMP198 = abs(_a0201);
    _a0205 = _TMP100 - _TMP116;
    _TMP202 = abs(_a0205);
    _a0209 = _TMP96 - _TMP88;
    _TMP206 = abs(_a0209);
    _TMP25 = _TMP190 + _TMP194 + _TMP198 + _TMP202 + 4.00000000E+00*_TMP206;
    _a0215 = _TMP96 - _TMP80;
    _TMP212 = abs(_a0215);
    _a0219 = _TMP96 - _TMP108;
    _TMP216 = abs(_a0219);
    _a0223 = _TMP88 - _TMP104;
    _TMP220 = abs(_a0223);
    _a0227 = _TMP88 - _TMP72;
    _TMP224 = abs(_a0227);
    _a0231 = _TMP84 - _TMP100;
    _TMP228 = abs(_a0231);
    _TMP26 = _TMP212 + _TMP216 + _TMP220 + _TMP224 + 4.00000000E+00*_TMP228;
    _edr = _TMP25 < _TMP26 && _interp_restriction_lv1;
    _nc = _edr && _fx;
    _a0235 = _TMP84 - _TMP88;
    _TMP232 = abs(_a0235);
    _a0239 = _TMP84 - _TMP96;
    _TMP236 = abs(_a0239);
    _px = _TMP232 <= _TMP236;
    if (_nc) { // if begin
        if (_px) { // if begin
            _TMP30 = _TMP5.xyz;
        } else {
            _TMP30 = _TMP7.xyz;
        } // end if
        _TMP29 = _TMP30;
    } else {
        _TMP29 = _TMP4.xyz;
    } // end if
    _ret_0 = vec4(_TMP29.x, _TMP29.y, _TMP29.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
