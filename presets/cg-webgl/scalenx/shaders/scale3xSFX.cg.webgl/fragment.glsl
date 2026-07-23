// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalenx/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalenx/shaders/scale3xSFX.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic YTR
//semantic UTR
//semantic VTR
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float YTR :  : _YTR : -1 : 1
//var float UTR :  : _UTR : -1 : 1
//var float VTR :  : _VTR : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VOUT.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VOUT.t5 : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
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
    vec4 _t21;
    vec4 _t31;
    vec4 _t41;
    vec4 _t51;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP23;
vec3 _TMP26;
vec3 _TMP29;
vec3 _TMP30;
vec3 _TMP27;
vec3 _TMP28;
vec3 _TMP24;
vec3 _TMP25;
vec3 _TMP22;
vec3 _TMP21;
vec3 _TMP20;
vec3 _TMP19;
vec3 _TMP18;
vec3 _TMP17;
vec3 _TMP16;
vec3 _TMP15;
vec3 _TMP31;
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
vec2 _TMP1;
uniform input _IN1;
vec2 _fp0049;
bool _par00049;
bool _par10049;
bool _dia00049;
bool _dia10049;
bool _art00049;
bool _art20049;
bool _art60049;
bool _art80049;
vec2 _x0051;
vec2 _x0053;
vec3 _C0065[4];
vec3 _r0067;
vec3 _C0077[4];
vec3 _C0087[4];
bool _TMP88;
vec3 _a0091;
bvec3 _a0093;
bool _TMP94;
vec3 _a0097;
bvec3 _a0099;
bool _TMP100;
vec3 _a0103;
bvec3 _a0105;
bool _TMP106;
vec3 _a0109;
bvec3 _a0111;
bool _TMP112;
vec3 _a0115;
bvec3 _a0117;
bool _TMP118;
vec3 _a0121;
bvec3 _a0123;
bool _TMP124;
vec3 _a0127;
bvec3 _a0129;
bool _TMP130;
vec3 _a0133;
bvec3 _a0135;
bool _TMP136;
vec3 _a0139;
bvec3 _a0141;
bool _TMP142;
vec3 _a0145;
bvec3 _a0147;
bool _TMP148;
vec3 _a0151;
bvec3 _a0153;
bool _TMP154;
vec3 _a0157;
bvec3 _a0159;
bool _TMP160;
vec3 _a0163;
bvec3 _a0165;
bool _TMP166;
vec3 _a0169;
bvec3 _a0171;
bool _TMP172;
vec3 _a0175;
bvec3 _a0177;
bool _TMP178;
vec3 _a0181;
bvec3 _a0183;
uniform float _YTR;
uniform float _UTR;
uniform float _VTR;
uniform sampler2D _decal;
vec3 _thresh;

 // main procedure, the original name was main_fragment
void main()
{


    _thresh = vec3(_YTR, _UTR, _VTR)/2.55000000E+02;
    _x0051 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _TMP1 = fract(_x0051);
    _x0053 = 3.00000000E+00*_TMP1;
    _fp0049 = floor(_x0053);
    _TMP2 = texture2D(_decal, gl_TexCoord[1].yw);
    _TMP3 = texture2D(_decal, gl_TexCoord[2].xw);
    _TMP4 = texture2D(_decal, gl_TexCoord[2].yw);
    _TMP5 = texture2D(_decal, gl_TexCoord[2].zw);
    _TMP6 = texture2D(_decal, gl_TexCoord[3].yw);
    _C0065[0] = _TMP2.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP2.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP2.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0065[1] = _TMP3.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP3.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP3.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0065[2] = _TMP4.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP4.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP4.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0065[3] = _TMP5.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP5.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP5.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _r0067 = _TMP6.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01);
    _r0067 = _r0067 + _TMP6.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01);
    _r0067 = _r0067 + _TMP6.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _TMP7 = texture2D(_decal, gl_TexCoord[1].xw);
    _TMP8 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP9 = texture2D(_decal, gl_TexCoord[3].xw);
    _TMP10 = texture2D(_decal, gl_TexCoord[3].zw);
    _C0077[0] = _TMP7.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP7.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP7.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0077[1] = _TMP8.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP8.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP8.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0077[2] = _TMP9.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP9.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP9.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0077[3] = _TMP10.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP10.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP10.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _TMP11 = texture2D(_decal, gl_TexCoord[4].xy);
    _TMP12 = texture2D(_decal, gl_TexCoord[4].zw);
    _TMP13 = texture2D(_decal, gl_TexCoord[5].xy);
    _TMP14 = texture2D(_decal, gl_TexCoord[5].zw);
    _C0087[0] = _TMP11.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP11.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP11.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0087[1] = _TMP12.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP12.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP12.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0087[2] = _TMP13.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP13.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP13.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0087[3] = _TMP14.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP14.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP14.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _a0091 = _C0077[0] - _C0065[2];
    _TMP31 = abs(_a0091);
    _a0093 = bvec3(_TMP31.x <= _thresh.x, _TMP31.y <= _thresh.y, _TMP31.z <= _thresh.z);
    _TMP88 = _a0093.x && _a0093.y && _a0093.z;
    _a0097 = _C0077[0] - _C0087[0];
    _TMP31 = abs(_a0097);
    _a0099 = bvec3(_TMP31.x <= _thresh.x, _TMP31.y <= _thresh.y, _TMP31.z <= _thresh.z);
    _TMP94 = _a0099.x && _a0099.y && _a0099.z;
    _a0103 = _C0077[0] - _C0087[1];
    _TMP31 = abs(_a0103);
    _a0105 = bvec3(_TMP31.x <= _thresh.x, _TMP31.y <= _thresh.y, _TMP31.z <= _thresh.z);
    _TMP100 = _a0105.x && _a0105.y && _a0105.z;
    _a0109 = _C0065[0] - _C0065[1];
    _TMP31 = abs(_a0109);
    _a0111 = bvec3(_TMP31.x <= _thresh.x, _TMP31.y <= _thresh.y, _TMP31.z <= _thresh.z);
    _TMP106 = _a0111.x && _a0111.y && _a0111.z;
    _a0115 = _C0065[0] - _C0065[3];
    _TMP31 = abs(_a0115);
    _a0117 = bvec3(_TMP31.x <= _thresh.x, _TMP31.y <= _thresh.y, _TMP31.z <= _thresh.z);
    _TMP112 = _a0117.x && _a0117.y && _a0117.z;
    _a0121 = _C0077[1] - _C0065[2];
    _TMP31 = abs(_a0121);
    _a0123 = bvec3(_TMP31.x <= _thresh.x, _TMP31.y <= _thresh.y, _TMP31.z <= _thresh.z);
    _TMP118 = _a0123.x && _a0123.y && _a0123.z;
    _a0127 = _C0077[1] - _C0087[0];
    _TMP31 = abs(_a0127);
    _a0129 = bvec3(_TMP31.x <= _thresh.x, _TMP31.y <= _thresh.y, _TMP31.z <= _thresh.z);
    _TMP124 = _a0129.x && _a0129.y && _a0129.z;
    _a0133 = _C0077[1] - _C0087[2];
    _TMP31 = abs(_a0133);
    _a0135 = bvec3(_TMP31.x <= _thresh.x, _TMP31.y <= _thresh.y, _TMP31.z <= _thresh.z);
    _TMP130 = _a0135.x && _a0135.y && _a0135.z;
    _a0139 = _C0065[1] - _r0067;
    _TMP31 = abs(_a0139);
    _a0141 = bvec3(_TMP31.x <= _thresh.x, _TMP31.y <= _thresh.y, _TMP31.z <= _thresh.z);
    _TMP136 = _a0141.x && _a0141.y && _a0141.z;
    _a0145 = _C0065[2] - _C0077[2];
    _TMP31 = abs(_a0145);
    _a0147 = bvec3(_TMP31.x <= _thresh.x, _TMP31.y <= _thresh.y, _TMP31.z <= _thresh.z);
    _TMP142 = _a0147.x && _a0147.y && _a0147.z;
    _a0151 = _C0065[2] - _C0077[3];
    _TMP31 = abs(_a0151);
    _a0153 = bvec3(_TMP31.x <= _thresh.x, _TMP31.y <= _thresh.y, _TMP31.z <= _thresh.z);
    _TMP148 = _a0153.x && _a0153.y && _a0153.z;
    _a0157 = _C0065[3] - _r0067;
    _TMP31 = abs(_a0157);
    _a0159 = bvec3(_TMP31.x <= _thresh.x, _TMP31.y <= _thresh.y, _TMP31.z <= _thresh.z);
    _TMP154 = _a0159.x && _a0159.y && _a0159.z;
    _a0163 = _C0077[2] - _C0087[1];
    _TMP31 = abs(_a0163);
    _a0165 = bvec3(_TMP31.x <= _thresh.x, _TMP31.y <= _thresh.y, _TMP31.z <= _thresh.z);
    _TMP160 = _a0165.x && _a0165.y && _a0165.z;
    _a0169 = _C0077[2] - _C0087[3];
    _TMP31 = abs(_a0169);
    _a0171 = bvec3(_TMP31.x <= _thresh.x, _TMP31.y <= _thresh.y, _TMP31.z <= _thresh.z);
    _TMP166 = _a0171.x && _a0171.y && _a0171.z;
    _a0175 = _C0077[3] - _C0087[2];
    _TMP31 = abs(_a0175);
    _a0177 = bvec3(_TMP31.x <= _thresh.x, _TMP31.y <= _thresh.y, _TMP31.z <= _thresh.z);
    _TMP172 = _a0177.x && _a0177.y && _a0177.z;
    _a0181 = _C0077[3] - _C0087[3];
    _TMP31 = abs(_a0181);
    _a0183 = bvec3(_TMP31.x <= _thresh.x, _TMP31.y <= _thresh.y, _TMP31.z <= _thresh.z);
    _TMP178 = _a0183.x && _a0183.y && _a0183.z;
    _par00049 = !(_TMP112 || _TMP136);
    _par10049 = !(_TMP106 || _TMP154);
    _dia00049 = _TMP88 || _TMP148;
    _dia10049 = _TMP118 || _TMP142;
    _art00049 = _TMP106 && _par00049 && (!_TMP88 || _dia10049 || _TMP94 || _TMP100);
    _art20049 = _TMP112 && _par10049 && (!_TMP118 || _dia00049 || _TMP124 || _TMP130);
    _art60049 = _TMP136 && _par10049 && (!_TMP142 || _dia00049 || _TMP160 || _TMP166);
    _art80049 = _TMP154 && _par00049 && (!_TMP148 || _dia10049 || _TMP172 || _TMP178);
    if (_art00049 || _TMP106 && (_TMP118 && !_TMP124 && !_TMP88 || _TMP142 && !_TMP88 && !_TMP160)) { // if begin
        _TMP15 = 5.00000000E-01*(_TMP2.xyz + _TMP3.xyz);
    } else {
        _TMP15 = _TMP4.xyz;
    } // end if
    if (_art20049 || _TMP112 && (_TMP88 && !_TMP94 && !_TMP118 || _TMP148 && !_TMP118 && !_TMP172)) { // if begin
        _TMP16 = 5.00000000E-01*(_TMP2.xyz + _TMP5.xyz);
    } else {
        _TMP16 = _TMP4.xyz;
    } // end if
    if (_art60049 || _TMP136 && (_TMP88 && !_TMP100 && !_TMP142 || _TMP148 && !_TMP142 && !_TMP178)) { // if begin
        _TMP17 = 5.00000000E-01*(_TMP6.xyz + _TMP3.xyz);
    } else {
        _TMP17 = _TMP4.xyz;
    } // end if
    if (_art80049 || _TMP154 && (_TMP118 && !_TMP130 && !_TMP148 || _TMP142 && !_TMP148 && !_TMP166)) { // if begin
        _TMP18 = 5.00000000E-01*(_TMP6.xyz + _TMP5.xyz);
    } else {
        _TMP18 = _TMP4.xyz;
    } // end if
    if (_art00049 && !_TMP118 || _art20049 && !_TMP88) { // if begin
        _TMP19 = _TMP2.xyz;
    } else {
        _TMP19 = _TMP4.xyz;
    } // end if
    if (_art00049 && !_TMP142 || _art60049 && !_TMP88) { // if begin
        _TMP20 = _TMP3.xyz;
    } else {
        _TMP20 = _TMP4.xyz;
    } // end if
    if (_art80049 && !_TMP118 || _art20049 && !_TMP148) { // if begin
        _TMP21 = _TMP5.xyz;
    } else {
        _TMP21 = _TMP4.xyz;
    } // end if
    if (_art80049 && !_TMP142 || _art60049 && !_TMP148) { // if begin
        _TMP22 = _TMP6.xyz;
    } else {
        _TMP22 = _TMP4.xyz;
    } // end if
    if (_fp0049.y == 0.00000000E+00) { // if begin
        if (_fp0049.x == 0.00000000E+00) { // if begin
            _TMP24 = _TMP15;
        } else {
            if (_fp0049.x == 1.00000000E+00) { // if begin
                _TMP25 = _TMP19;
            } else {
                _TMP25 = _TMP16;
            } // end if
            _TMP24 = _TMP25;
        } // end if
        _TMP23 = _TMP24;
    } else {
        if (_fp0049.y == 1.00000000E+00) { // if begin
            if (_fp0049.x == 0.00000000E+00) { // if begin
                _TMP27 = _TMP20;
            } else {
                if (_fp0049.x == 1.00000000E+00) { // if begin
                    _TMP28 = _TMP4.xyz;
                } else {
                    _TMP28 = _TMP21;
                } // end if
                _TMP27 = _TMP28;
            } // end if
            _TMP26 = _TMP27;
        } else {
            if (_fp0049.x == 0.00000000E+00) { // if begin
                _TMP29 = _TMP17;
            } else {
                if (_fp0049.x == 1.00000000E+00) { // if begin
                    _TMP30 = _TMP22;
                } else {
                    _TMP30 = _TMP18;
                } // end if
                _TMP29 = _TMP30;
            } // end if
            _TMP26 = _TMP29;
        } // end if
        _TMP23 = _TMP26;
    } // end if
    _ret_0 = vec4(_TMP23.x, _TMP23.y, _TMP23.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
