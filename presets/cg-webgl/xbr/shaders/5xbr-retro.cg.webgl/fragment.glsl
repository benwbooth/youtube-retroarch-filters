// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/5xbr-retro.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size2;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size3;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord1;
    vec4 _t11;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP18;
vec3 _TMP19;
float _TMP15;
float _TMP14;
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
uniform input _IN1;
vec2 _pos0033;
vec2 _dir0033;
vec2 _g10033;
vec2 _g20033;
bool _fx0033;
bool _interp_restriction_lv10033;
bool _edr0033;
bool _nc0033;
bool _px0033;
vec2 _x0035;
vec2 _val0037;
vec2 _c0039;
vec2 _c0041;
vec2 _c0043;
vec2 _c0047;
vec2 _c0049;
vec2 _c0051;
vec2 _c0053;
vec2 _c0055;
vec2 _c0057;
vec2 _c0059;
vec2 _c0061;
float _TMP62;
float _TMP66;
float _TMP70;
float _TMP74;
float _TMP78;
float _TMP82;
float _TMP86;
float _TMP90;
float _TMP94;
float _TMP98;
float _TMP102;
float _TMP106;
float _TMP114;
float _a0117;
float _TMP118;
float _a0121;
float _TMP122;
float _a0125;
float _TMP126;
float _a0129;
float _TMP130;
float _a0133;
float _TMP136;
float _a0139;
float _TMP140;
float _a0143;
float _TMP144;
float _a0147;
float _TMP148;
float _a0151;
float _TMP152;
float _a0155;
float _TMP156;
float _a0159;
float _TMP160;
float _a0163;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0035 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _TMP0 = fract(_x0035);
    _pos0033 = _TMP0 - vec2( 5.00000000E-01, 5.00000000E-01);
    _val0037 = vec2(float((_pos0033.x > 0.00000000E+00)), float((_pos0033.y > 0.00000000E+00)));
    _dir0033 = _val0037 - vec2(float((_pos0033.x < 0.00000000E+00)), float((_pos0033.y < 0.00000000E+00)));
    _g10033 = _dir0033*gl_TexCoord[1].xy;
    _g20033 = _dir0033*gl_TexCoord[1].zw;
    _c0039 = gl_TexCoord[0].xy + _g10033;
    _TMP1 = texture2D(_decal, _c0039);
    _c0041 = (gl_TexCoord[0].xy + _g10033) - _g20033;
    _TMP2 = texture2D(_decal, _c0041);
    _c0043 = gl_TexCoord[0].xy + _g20033;
    _TMP3 = texture2D(_decal, _c0043);
    _TMP4 = texture2D(_decal, gl_TexCoord[0].xy);
    _c0047 = gl_TexCoord[0].xy - _g20033;
    _TMP5 = texture2D(_decal, _c0047);
    _c0049 = (gl_TexCoord[0].xy - _g10033) + _g20033;
    _TMP6 = texture2D(_decal, _c0049);
    _c0051 = gl_TexCoord[0].xy - _g10033;
    _TMP7 = texture2D(_decal, _c0051);
    _c0053 = (gl_TexCoord[0].xy - _g10033) - _g20033;
    _TMP8 = texture2D(_decal, _c0053);
    _c0055 = gl_TexCoord[0].xy - 2.00000000E+00*_g20033;
    _TMP9 = texture2D(_decal, _c0055);
    _c0057 = (gl_TexCoord[0].xy - _g10033) - 2.00000000E+00*_g20033;
    _TMP10 = texture2D(_decal, _c0057);
    _c0059 = gl_TexCoord[0].xy - 2.00000000E+00*_g10033;
    _TMP11 = texture2D(_decal, _c0059);
    _c0061 = (gl_TexCoord[0].xy - 2.00000000E+00*_g10033) - _g20033;
    _TMP12 = texture2D(_decal, _c0061);
    _TMP62 = dot(_TMP1.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _TMP66 = dot(_TMP2.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _TMP70 = dot(_TMP3.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _TMP74 = dot(_TMP4.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _TMP78 = dot(_TMP5.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _TMP82 = dot(_TMP6.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _TMP86 = dot(_TMP7.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _TMP90 = dot(_TMP8.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _TMP94 = dot(_TMP10.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _TMP98 = dot(_TMP12.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _TMP102 = dot(_TMP11.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _TMP106 = dot(_TMP9.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _TMP13 = dot(_dir0033, _pos0033);
    _fx0033 = _TMP13 > 7.50000000E-01;
    _interp_restriction_lv10033 = _TMP74 != _TMP78 && _TMP74 != _TMP86;
    _a0117 = _TMP74 - _TMP66;
    _TMP114 = abs(_a0117);
    _a0121 = _TMP74 - _TMP82;
    _TMP118 = abs(_a0121);
    _a0125 = _TMP90 - _TMP102;
    _TMP122 = abs(_a0125);
    _a0129 = _TMP90 - _TMP106;
    _TMP126 = abs(_a0129);
    _a0133 = _TMP86 - _TMP78;
    _TMP130 = abs(_a0133);
    _TMP14 = _TMP114 + _TMP118 + _TMP122 + _TMP126 + 4.00000000E+00*_TMP130;
    _a0139 = _TMP86 - _TMP70;
    _TMP136 = abs(_a0139);
    _a0143 = _TMP86 - _TMP98;
    _TMP140 = abs(_a0143);
    _a0147 = _TMP78 - _TMP94;
    _TMP144 = abs(_a0147);
    _a0151 = _TMP78 - _TMP62;
    _TMP148 = abs(_a0151);
    _a0155 = _TMP74 - _TMP90;
    _TMP152 = abs(_a0155);
    _TMP15 = _TMP136 + _TMP140 + _TMP144 + _TMP148 + 4.00000000E+00*_TMP152;
    _edr0033 = _TMP14 < _TMP15 && _interp_restriction_lv10033;
    _nc0033 = _edr0033 && _fx0033;
    _a0159 = _TMP74 - _TMP78;
    _TMP156 = abs(_a0159);
    _a0163 = _TMP74 - _TMP86;
    _TMP160 = abs(_a0163);
    _px0033 = _TMP156 <= _TMP160;
    if (_nc0033) { // if begin
        if (_px0033) { // if begin
            _TMP19 = _TMP5.xyz;
        } else {
            _TMP19 = _TMP7.xyz;
        } // end if
        _TMP18 = _TMP19;
    } else {
        _TMP18 = _TMP4.xyz;
    } // end if
    _ret_0 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
