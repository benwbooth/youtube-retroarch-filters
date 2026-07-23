// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalenx/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalenx/shaders/scale2xSFX.cg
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
vec3 _TMP35;
vec3 _TMP37;
vec3 _TMP36;
vec3 _TMP31;
vec3 _TMP39;
vec3 _TMP27;
vec3 _TMP23;
vec3 _TMP19;
vec3 _TMP38;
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
vec2 _fp0057;
bool _par00057;
bool _par10057;
bool _art00057;
bool _art10057;
vec2 _x0059;
vec2 _x0061;
vec3 _C0073[4];
vec3 _r0075;
vec3 _C0085[4];
vec3 _C0095[4];
bool _TMP96;
vec3 _a0099;
bvec3 _a0101;
bool _TMP102;
vec3 _a0105;
bvec3 _a0107;
bool _TMP108;
vec3 _a0111;
bvec3 _a0113;
bool _TMP114;
vec3 _a0117;
bvec3 _a0119;
bool _TMP120;
vec3 _a0123;
bvec3 _a0125;
bool _TMP126;
vec3 _a0129;
bvec3 _a0131;
bool _TMP132;
vec3 _a0135;
bvec3 _a0137;
bool _TMP138;
vec3 _a0141;
bvec3 _a0143;
bool _TMP144;
vec3 _a0147;
bvec3 _a0149;
bool _TMP150;
vec3 _a0153;
bvec3 _a0155;
bool _TMP156;
vec3 _a0159;
bvec3 _a0161;
bool _TMP162;
vec3 _a0165;
bvec3 _a0167;
bool _TMP168;
vec3 _a0171;
bvec3 _a0173;
bool _TMP174;
vec3 _a0177;
bvec3 _a0179;
bool _TMP180;
vec3 _a0183;
bvec3 _a0185;
bool _TMP186;
vec3 _a0189;
bvec3 _a0191;
bool _TMP192;
vec3 _a0195;
bvec3 _a0197;
bool _TMP198;
vec3 _a0201;
bvec3 _a0203;
bool _TMP204;
vec3 _a0207;
bvec3 _a0209;
bool _TMP210;
vec3 _a0213;
bvec3 _a0215;
uniform float _YTR;
uniform float _UTR;
uniform float _VTR;
uniform sampler2D _decal;
vec3 _thresh;

 // main procedure, the original name was main_fragment
void main()
{


    _thresh = vec3(_YTR, _UTR, _VTR)/2.55000000E+02;
    _x0059 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _TMP1 = fract(_x0059);
    _x0061 = 2.00000000E+00*_TMP1;
    _fp0057 = floor(_x0061);
    _TMP2 = texture2D(_decal, gl_TexCoord[1].yw);
    _TMP3 = texture2D(_decal, gl_TexCoord[2].xw);
    _TMP4 = texture2D(_decal, gl_TexCoord[2].yw);
    _TMP5 = texture2D(_decal, gl_TexCoord[2].zw);
    _TMP6 = texture2D(_decal, gl_TexCoord[3].yw);
    _C0073[0] = _TMP2.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP2.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP2.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0073[1] = _TMP3.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP3.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP3.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0073[2] = _TMP4.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP4.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP4.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0073[3] = _TMP5.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP5.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP5.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _r0075 = _TMP6.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01);
    _r0075 = _r0075 + _TMP6.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01);
    _r0075 = _r0075 + _TMP6.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _TMP7 = texture2D(_decal, gl_TexCoord[1].xw);
    _TMP8 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP9 = texture2D(_decal, gl_TexCoord[3].xw);
    _TMP10 = texture2D(_decal, gl_TexCoord[3].zw);
    _C0085[0] = _TMP7.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP7.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP7.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0085[1] = _TMP8.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP8.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP8.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0085[2] = _TMP9.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP9.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP9.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0085[3] = _TMP10.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP10.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP10.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _TMP11 = texture2D(_decal, gl_TexCoord[4].xy);
    _TMP12 = texture2D(_decal, gl_TexCoord[4].zw);
    _TMP13 = texture2D(_decal, gl_TexCoord[5].xy);
    _TMP14 = texture2D(_decal, gl_TexCoord[5].zw);
    _C0095[0] = _TMP11.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP11.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP11.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0095[1] = _TMP12.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP12.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP12.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0095[2] = _TMP13.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP13.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP13.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _C0095[3] = _TMP14.x*vec3( 2.98999995E-01, -1.68735996E-01, 5.00000000E-01) + _TMP14.y*vec3( 5.87000012E-01, -3.31263989E-01, -4.18687999E-01) + _TMP14.z*vec3( 1.14000000E-01, 5.00000000E-01, -8.13120008E-02);
    _a0099 = _C0073[0] - _C0073[3];
    _TMP38 = abs(_a0099);
    _a0101 = bvec3(_TMP38.x > _thresh.x, _TMP38.y > _thresh.y, _TMP38.z > _thresh.z);
    _TMP96 = _a0101.x || _a0101.y || _a0101.z;
    _a0105 = _C0073[1] - _r0075;
    _TMP38 = abs(_a0105);
    _a0107 = bvec3(_TMP38.x > _thresh.x, _TMP38.y > _thresh.y, _TMP38.z > _thresh.z);
    _TMP102 = _a0107.x || _a0107.y || _a0107.z;
    _par00057 = _TMP96 && _TMP102;
    _a0111 = _C0073[0] - _C0073[1];
    _TMP38 = abs(_a0111);
    _a0113 = bvec3(_TMP38.x > _thresh.x, _TMP38.y > _thresh.y, _TMP38.z > _thresh.z);
    _TMP108 = _a0113.x || _a0113.y || _a0113.z;
    _a0117 = _C0073[3] - _r0075;
    _TMP38 = abs(_a0117);
    _a0119 = bvec3(_TMP38.x > _thresh.x, _TMP38.y > _thresh.y, _TMP38.z > _thresh.z);
    _TMP114 = _a0119.x || _a0119.y || _a0119.z;
    _par10057 = _TMP108 && _TMP114;
    _a0123 = _C0085[0] - _C0073[2];
    _TMP39 = abs(_a0123);
    _a0125 = bvec3(_TMP39.x <= _thresh.x, _TMP39.y <= _thresh.y, _TMP39.z <= _thresh.z);
    _TMP120 = _a0125.x && _a0125.y && _a0125.z;
    _a0129 = _C0085[1] - _C0073[2];
    _TMP39 = abs(_a0129);
    _a0131 = bvec3(_TMP39.x <= _thresh.x, _TMP39.y <= _thresh.y, _TMP39.z <= _thresh.z);
    _TMP126 = _a0131.x && _a0131.y && _a0131.z;
    _a0135 = _C0073[2] - _C0085[2];
    _TMP39 = abs(_a0135);
    _a0137 = bvec3(_TMP39.x <= _thresh.x, _TMP39.y <= _thresh.y, _TMP39.z <= _thresh.z);
    _TMP132 = _a0137.x && _a0137.y && _a0137.z;
    _a0141 = _C0073[2] - _C0085[3];
    _TMP39 = abs(_a0141);
    _a0143 = bvec3(_TMP39.x <= _thresh.x, _TMP39.y <= _thresh.y, _TMP39.z <= _thresh.z);
    _TMP138 = _a0143.x && _a0143.y && _a0143.z;
    _art00057 = _TMP126 || _TMP132;
    _art10057 = _TMP120 || _TMP138;
    _a0147 = _C0073[0] - _C0073[1];
    _TMP39 = abs(_a0147);
    _a0149 = bvec3(_TMP39.x <= _thresh.x, _TMP39.y <= _thresh.y, _TMP39.z <= _thresh.z);
    _TMP144 = _a0149.x && _a0149.y && _a0149.z;
    _a0153 = _C0085[0] - _C0095[0];
    _TMP39 = abs(_a0153);
    _a0155 = bvec3(_TMP39.x <= _thresh.x, _TMP39.y <= _thresh.y, _TMP39.z <= _thresh.z);
    _TMP150 = _a0155.x && _a0155.y && _a0155.z;
    _a0159 = _C0085[0] - _C0095[1];
    _TMP39 = abs(_a0159);
    _a0161 = bvec3(_TMP39.x <= _thresh.x, _TMP39.y <= _thresh.y, _TMP39.z <= _thresh.z);
    _TMP156 = _a0161.x && _a0161.y && _a0161.z;
    if (_TMP144 && _par00057 && (!_TMP120 || _art00057 || _TMP150 || _TMP156)) { // if begin
        _TMP19 = 5.00000000E-01*(_TMP2.xyz + _TMP3.xyz);
    } else {
        _TMP19 = _TMP4.xyz;
    } // end if
    _a0165 = _C0073[0] - _C0073[3];
    _TMP39 = abs(_a0165);
    _a0167 = bvec3(_TMP39.x <= _thresh.x, _TMP39.y <= _thresh.y, _TMP39.z <= _thresh.z);
    _TMP162 = _a0167.x && _a0167.y && _a0167.z;
    _a0171 = _C0085[1] - _C0095[0];
    _TMP39 = abs(_a0171);
    _a0173 = bvec3(_TMP39.x <= _thresh.x, _TMP39.y <= _thresh.y, _TMP39.z <= _thresh.z);
    _TMP168 = _a0173.x && _a0173.y && _a0173.z;
    _a0177 = _C0085[1] - _C0095[2];
    _TMP39 = abs(_a0177);
    _a0179 = bvec3(_TMP39.x <= _thresh.x, _TMP39.y <= _thresh.y, _TMP39.z <= _thresh.z);
    _TMP174 = _a0179.x && _a0179.y && _a0179.z;
    if (_TMP162 && _par10057 && (!_TMP126 || _art10057 || _TMP168 || _TMP174)) { // if begin
        _TMP23 = 5.00000000E-01*(_TMP2.xyz + _TMP5.xyz);
    } else {
        _TMP23 = _TMP4.xyz;
    } // end if
    _a0183 = _C0073[1] - _r0075;
    _TMP39 = abs(_a0183);
    _a0185 = bvec3(_TMP39.x <= _thresh.x, _TMP39.y <= _thresh.y, _TMP39.z <= _thresh.z);
    _TMP180 = _a0185.x && _a0185.y && _a0185.z;
    _a0189 = _C0085[2] - _C0095[1];
    _TMP39 = abs(_a0189);
    _a0191 = bvec3(_TMP39.x <= _thresh.x, _TMP39.y <= _thresh.y, _TMP39.z <= _thresh.z);
    _TMP186 = _a0191.x && _a0191.y && _a0191.z;
    _a0195 = _C0085[2] - _C0095[3];
    _TMP39 = abs(_a0195);
    _a0197 = bvec3(_TMP39.x <= _thresh.x, _TMP39.y <= _thresh.y, _TMP39.z <= _thresh.z);
    _TMP192 = _a0197.x && _a0197.y && _a0197.z;
    if (_TMP180 && _par10057 && (!_TMP132 || _art10057 || _TMP186 || _TMP192)) { // if begin
        _TMP27 = 5.00000000E-01*(_TMP6.xyz + _TMP3.xyz);
    } else {
        _TMP27 = _TMP4.xyz;
    } // end if
    _a0201 = _C0073[3] - _r0075;
    _TMP39 = abs(_a0201);
    _a0203 = bvec3(_TMP39.x <= _thresh.x, _TMP39.y <= _thresh.y, _TMP39.z <= _thresh.z);
    _TMP198 = _a0203.x && _a0203.y && _a0203.z;
    _a0207 = _C0085[3] - _C0095[2];
    _TMP39 = abs(_a0207);
    _a0209 = bvec3(_TMP39.x <= _thresh.x, _TMP39.y <= _thresh.y, _TMP39.z <= _thresh.z);
    _TMP204 = _a0209.x && _a0209.y && _a0209.z;
    _a0213 = _C0085[3] - _C0095[3];
    _TMP39 = abs(_a0213);
    _a0215 = bvec3(_TMP39.x <= _thresh.x, _TMP39.y <= _thresh.y, _TMP39.z <= _thresh.z);
    _TMP210 = _a0215.x && _a0215.y && _a0215.z;
    if (_TMP198 && _par00057 && (!_TMP138 || _art00057 || _TMP204 || _TMP210)) { // if begin
        _TMP31 = 5.00000000E-01*(_TMP6.xyz + _TMP5.xyz);
    } else {
        _TMP31 = _TMP4.xyz;
    } // end if
    if (_fp0057.y == 0.00000000E+00) { // if begin
        if (_fp0057.x == 0.00000000E+00) { // if begin
            _TMP36 = _TMP19;
        } else {
            _TMP36 = _TMP23;
        } // end if
        _TMP35 = _TMP36;
    } else {
        if (_fp0057.x == 0.00000000E+00) { // if begin
            _TMP37 = _TMP27;
        } else {
            _TMP37 = _TMP31;
        } // end if
        _TMP35 = _TMP37;
    } // end if
    _ret_0 = vec4(_TMP35.x, _TMP35.y, _TMP35.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
