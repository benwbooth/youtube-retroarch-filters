// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/ddt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: ddt/shaders/ddt-sharp.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float2 VOUT.loc : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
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
    vec2 _texCoord1;
    vec4 _t11;
    vec2 _loc1;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP26;
float _TMP25;
float _TMP24;
float _TMP23;
float _TMP22;
float _TMP21;
float _TMP20;
float _TMP19;
float _TMP18;
float _TMP17;
float _TMP16;
float _TMP15;
float _TMP14;
float _TMP13;
float _TMP27;
float _TMP28;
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
vec2 _pos0035;
vec2 _dir0035;
vec2 _g10035;
vec2 _g20035;
vec3 _B0035;
vec3 _C0035;
vec3 _D0035;
float _p0035;
float _q0035;
float _wd10035;
float _wd20035;
vec3 _color0035;
vec2 _val0039;
vec2 _c0043;
vec2 _c0045;
vec2 _c0047;
vec2 _c0049;
vec2 _c0051;
vec2 _c0053;
vec2 _c0055;
vec2 _c0057;
vec2 _c0059;
vec2 _c0061;
vec2 _c0063;
float _TMP64;
float _TMP68;
float _TMP72;
float _TMP76;
float _TMP80;
float _TMP84;
float _TMP88;
float _TMP92;
float _TMP96;
float _TMP100;
float _TMP104;
float _TMP108;
float _TMP116;
vec2 _v0117;
float _TMP124;
vec2 _v0125;
float _a0133;
float _a0135;
float _a0137;
float _a0139;
float _a0141;
float _a0143;
float _a0145;
float _a0147;
float _a0149;
float _a0151;
float _a0153;
float _a0155;
float _a0157;
float _a0159;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = fract(gl_TexCoord[2].xy);
    _pos0035 = _TMP0 - vec2( 5.00000000E-01, 5.00000000E-01);
    _val0039 = vec2(float((_pos0035.x > 0.00000000E+00)), float((_pos0035.y > 0.00000000E+00)));
    _dir0035 = _val0039 - vec2(float((_pos0035.x < 0.00000000E+00)), float((_pos0035.y < 0.00000000E+00)));
    _g10035 = _dir0035*gl_TexCoord[1].xy;
    _g20035 = _dir0035*gl_TexCoord[1].zw;
    _TMP1 = texture2D(_decal, gl_TexCoord[0].xy);
    _c0043 = gl_TexCoord[0].xy + _g10035;
    _TMP2 = texture2D(_decal, _c0043);
    _B0035 = _TMP2.xyz;
    _c0045 = gl_TexCoord[0].xy + _g20035;
    _TMP3 = texture2D(_decal, _c0045);
    _C0035 = _TMP3.xyz;
    _c0047 = gl_TexCoord[0].xy + _g10035 + _g20035;
    _TMP4 = texture2D(_decal, _c0047);
    _D0035 = _TMP4.xyz;
    _c0049 = gl_TexCoord[0].xy - _g20035;
    _TMP5 = texture2D(_decal, _c0049);
    _c0051 = (gl_TexCoord[0].xy + _g10035) - _g20035;
    _TMP6 = texture2D(_decal, _c0051);
    _c0053 = gl_TexCoord[0].xy - _g10035;
    _TMP7 = texture2D(_decal, _c0053);
    _c0055 = (gl_TexCoord[0].xy - _g10035) + _g20035;
    _TMP8 = texture2D(_decal, _c0055);
    _c0057 = gl_TexCoord[0].xy + 2.00000000E+00*_g10035;
    _TMP9 = texture2D(_decal, _c0057);
    _c0059 = gl_TexCoord[0].xy + 2.00000000E+00*_g10035 + _g20035;
    _TMP10 = texture2D(_decal, _c0059);
    _c0061 = gl_TexCoord[0].xy + 2.00000000E+00*_g20035;
    _TMP11 = texture2D(_decal, _c0061);
    _c0063 = gl_TexCoord[0].xy + _g10035 + 2.00000000E+00*_g20035;
    _TMP12 = texture2D(_decal, _c0063);
    _TMP64 = dot(_TMP1.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP68 = dot(_TMP2.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP72 = dot(_TMP3.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP76 = dot(_TMP4.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP80 = dot(_TMP5.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP84 = dot(_TMP6.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP88 = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP92 = dot(_TMP8.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP96 = dot(_TMP9.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP100 = dot(_TMP10.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP104 = dot(_TMP11.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP108 = dot(_TMP12.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _p0035 = abs(_pos0035.x);
    _q0035 = abs(_pos0035.y);
    _v0117 = _g10035 - _pos0035;
    _TMP27 = dot(_v0117, _v0117);
    _TMP28 = inversesqrt(_TMP27);
    _TMP116 = 1.00000000E+00/_TMP28;
    _v0125 = _g20035 - _pos0035;
    _TMP27 = dot(_v0125, _v0125);
    _TMP28 = inversesqrt(_TMP27);
    _TMP124 = 1.00000000E+00/_TMP28;
    _a0133 = _TMP64 - _TMP76;
    _TMP13 = abs(_a0133);
    _a0135 = _TMP68 - _TMP80;
    _TMP14 = abs(_a0135);
    _a0137 = _TMP68 - _TMP100;
    _TMP15 = abs(_a0137);
    _a0139 = _TMP72 - _TMP88;
    _TMP16 = abs(_a0139);
    _a0141 = _TMP72 - _TMP108;
    _TMP17 = abs(_a0141);
    _a0143 = _TMP80 - _TMP100;
    _TMP18 = abs(_a0143);
    _a0145 = _TMP88 - _TMP108;
    _TMP19 = abs(_a0145);
    _wd10035 = _TMP13 + _TMP14 + _TMP15 + _TMP16 + _TMP17 + -(_TMP18 + _TMP19);
    _a0147 = _TMP68 - _TMP72;
    _TMP20 = abs(_a0147);
    _a0149 = _TMP64 - _TMP84;
    _TMP21 = abs(_a0149);
    _a0151 = _TMP64 - _TMP92;
    _TMP22 = abs(_a0151);
    _a0153 = _TMP76 - _TMP96;
    _TMP23 = abs(_a0153);
    _a0155 = _TMP76 - _TMP104;
    _TMP24 = abs(_a0155);
    _a0157 = _TMP84 - _TMP92;
    _TMP25 = abs(_a0157);
    _a0159 = _TMP96 - _TMP104;
    _TMP26 = abs(_a0159);
    _wd20035 = _TMP20 + _TMP21 + _TMP22 + _TMP23 + _TMP24 + -(_TMP25 + _TMP26);
    if (_wd10035 < _wd20035) { // if begin
        if (_TMP116 < _TMP124) { // if begin
            _C0035 = (_TMP1.xyz + _TMP4.xyz) - _TMP2.xyz;
        } else {
            _B0035 = (_TMP1.xyz + _TMP4.xyz) - _TMP3.xyz;
        } // end if
    } else {
        if (_wd10035 > _wd20035) { // if begin
            _D0035 = (_TMP2.xyz + _TMP3.xyz) - _TMP1.xyz;
        } // end if
    } // end if
    _color0035 = ((1.00000000E+00 - _p0035)*(1.00000000E+00 - _q0035))*_TMP1.xyz + (_p0035*(1.00000000E+00 - _q0035))*_B0035 + ((1.00000000E+00 - _p0035)*_q0035)*_C0035 + (_p0035*_q0035)*_D0035;
    _ret_0 = vec4(_color0035.x, _color0035.y, _color0035.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
