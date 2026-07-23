// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/anti-aliasing/shaders/reverse-aa-post3x -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: anti-aliasing/shaders/reverse-aa-post3x/reverse-aa-post3x-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//semantic RAA_SHR1
//semantic RAA_SMT1
//semantic RAA_DVT1
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float RAA_SHR1 :  : _RAA_SHR1 : -1 : 1
//var float RAA_SMT1 :  : _RAA_SMT1 : -1 : 1
//var float RAA_DVT1 :  : _RAA_DVT1 : -1 : 1
//var float4 VAR.color : $vin.COLOR :  : 0 : 0
//var float2 VAR.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VAR.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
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
    vec2 _t11;
};

vec4 _ret_0;
vec3 _TMP39;
vec3 _TMP20;
vec3 _TMP19;
float _TMP18;
float _TMP38;
float _TMP37;
float _TMP34;
float _TMP36;
vec3 _TMP35;
float _TMP31;
float _TMP33;
vec3 _TMP32;
float _TMP30;
float _TMP29;
float _TMP28;
vec3 _TMP27;
vec3 _TMP26;
vec3 _TMP25;
vec3 _TMP24;
vec3 _TMP23;
vec3 _TMP16;
vec3 _TMP17;
vec3 _TMP14;
vec3 _TMP15;
vec3 _TMP13;
vec3 _TMP12;
vec2 _TMP11;
float _TMP22;
float _TMP40;
float _TMP7;
float _TMP8;
float _TMP6;
float _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
uniform sampler2D _decal1;
vec2 _c0054;
vec2 _c0056;
vec3 _a0062;
float _x0064;
float _TMP65;
vec3 _v0066;
float _TMP73;
vec3 _v0074;
vec3 _TMP83;
vec3 _TMP480084[4];
vec3 _m0084;
vec3 _t0084;
vec3 _a0084;
vec3 _t20084;
float _d10084;
float _d20084;
float _w0084;
vec3 _TMP95;
vec3 _a0096;
float _b0122;
bvec2 _a0128;
vec3 _TMP137;
vec3 _TMP143;
vec3 _TMP144;
vec3 _TMP145;
vec3 _TMP146;
uniform float _RAA_SHR1;
uniform float _RAA_SMT1;
uniform float _RAA_DVT1;

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _tx[15];
    ivec2 _i11;
    ivec2 _i2;
    vec3 _df1;
    vec3 _df2;
    vec3 _A;
    vec3 _B;
    vec3 _D;
    vec3 _E;
    vec2 _d11;
    vec2 _d21;
    vec2 _d3;
    bvec2 _cn;
    float _sw;
    float _dw;
    vec3 _res;
    vec3 _lo;
    vec3 _hi;

    _TMP2 = texture2D(_decal1, gl_TexCoord[0].xy);
    _c0054 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, -1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP3 = texture2D(_decal1, _c0054);
    _tx[6] = _TMP3.xyz;
    _c0056 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, 1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP4 = texture2D(_decal1, _c0056);
    _tx[8] = _TMP4.xyz;
    _c0054 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, -2.00000000E+00)*gl_TexCoord[1].xy;
    _TMP3 = texture2D(_decal1, _c0054);
    _tx[5] = _TMP3.xyz;
    _c0056 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, 2.00000000E+00)*gl_TexCoord[1].xy;
    _TMP4 = texture2D(_decal1, _c0056);
    _tx[9] = _TMP4.xyz;
    _c0054 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, -3.00000000E+00)*gl_TexCoord[1].xy;
    _TMP3 = texture2D(_decal1, _c0054);
    _tx[4] = _TMP3.xyz;
    _c0056 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, 3.00000000E+00)*gl_TexCoord[1].xy;
    _TMP4 = texture2D(_decal1, _c0056);
    _tx[10] = _TMP4.xyz;
    _c0054 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, -4.00000000E+00)*gl_TexCoord[1].xy;
    _TMP3 = texture2D(_decal1, _c0054);
    _tx[3] = _TMP3.xyz;
    _c0056 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, 4.00000000E+00)*gl_TexCoord[1].xy;
    _TMP4 = texture2D(_decal1, _c0056);
    _tx[11] = _TMP4.xyz;
    _c0054 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, -5.00000000E+00)*gl_TexCoord[1].xy;
    _TMP3 = texture2D(_decal1, _c0054);
    _tx[2] = _TMP3.xyz;
    _c0056 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, 5.00000000E+00)*gl_TexCoord[1].xy;
    _TMP4 = texture2D(_decal1, _c0056);
    _tx[12] = _TMP4.xyz;
    _c0054 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, -6.00000000E+00)*gl_TexCoord[1].xy;
    _TMP3 = texture2D(_decal1, _c0054);
    _tx[1] = _TMP3.xyz;
    _c0056 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, 6.00000000E+00)*gl_TexCoord[1].xy;
    _TMP4 = texture2D(_decal1, _c0056);
    _tx[13] = _TMP4.xyz;
    _c0054 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, -7.00000000E+00)*gl_TexCoord[1].xy;
    _TMP3 = texture2D(_decal1, _c0054);
    _c0056 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, 7.00000000E+00)*gl_TexCoord[1].xy;
    _TMP4 = texture2D(_decal1, _c0056);
    _df1 = _tx[8] - _TMP2.xyz;
    _df2 = _TMP2.xyz - _tx[6];
    _TMP5 = length(_df1);
    _TMP6 = length(_df2);
    _d21 = vec2(_TMP5, _TMP6);
    _sw = _d21.x + _d21.y;
    if (_sw == 0.00000000E+00) { // if begin
        _TMP7 = 1.00000000E+00;
    } else {
        _a0062 = _df1 - _df2;
        _TMP8 = length(_a0062);
        _x0064 = _TMP8/_sw;
        _TMP7 = pow(_x0064, _RAA_SMT1);
    } // end if
    _d11 = _d21;
    _d21 = _d21.yx;
    _v0066 = _tx[6] - _tx[5];
    _TMP22 = dot(_v0066, _v0066);
    _TMP40 = inversesqrt(_TMP22);
    _TMP65 = 1.00000000E+00/_TMP40;
    _v0074 = _tx[9] - _tx[8];
    _TMP22 = dot(_v0074, _v0074);
    _TMP40 = inversesqrt(_TMP22);
    _TMP73 = 1.00000000E+00/_TMP40;
    _d3 = vec2(_TMP65, _TMP73);
    _TMP11 = max(_d11, _d3);
    _cn = bvec2(_TMP11.x < _d21.x, _TMP11.y < _d21.y);
    _i11 = ivec2(_cn.x ? 1 : 0, _cn.y ? 1 : 0);
    if (_i11.x == 1) { // if begin
        _TMP12 = _tx[6];
    } else {
        _TMP12 = _B;
    } // end if
    if (_i11.y == 1) { // if begin
        _TMP13 = _tx[8];
    } else {
        _TMP13 = _D;
    } // end if
    if (_i11.x == 1) { // if begin
        _TMP14 = _tx[5];
    } else {
        _TMP14 = _A;
    } // end if
    if (_i11.y == 1) { // if begin
        _TMP16 = _tx[9];
    } else {
        _TMP16 = _E;
    } // end if
    _d11 = _d21;
    _d21 = _d3;
    _v0066 = _tx[5] - _tx[4];
    _TMP22 = dot(_v0066, _v0066);
    _TMP40 = inversesqrt(_TMP22);
    _TMP65 = 1.00000000E+00/_TMP40;
    _v0074 = _tx[10] - _tx[9];
    _TMP22 = dot(_v0074, _v0074);
    _TMP40 = inversesqrt(_TMP22);
    _TMP73 = 1.00000000E+00/_TMP40;
    _d3 = vec2(_TMP65, _TMP73);
    _TMP11 = max(_d11, _d3);
    _cn = bvec2(_TMP11.x < _d21.x, _TMP11.y < _d21.y);
    _i2 = ivec2(_cn.x && _i11.x != 0 ? 2 : 0, _cn.y && _i11.y != 0 ? 2 : 0);
    _i11 = ivec2(_cn.x && _i11.x == 0 ? 2 : _i11.x, _cn.y && _i11.y == 0 ? 2 : _i11.y);
    if (_i11.x == 2) { // if begin
        _TMP12 = _tx[5];
    } // end if
    if (_i11.y == 2) { // if begin
        _TMP13 = _tx[9];
    } // end if
    if (_i2.x == 0 && _i11.x == 2) { // if begin
        _TMP14 = _tx[4];
    } else {
        if (_i2.x == 2) { // if begin
            _TMP15 = _tx[5];
        } else {
            _TMP15 = _TMP14;
        } // end if
        _TMP14 = _TMP15;
    } // end if
    if (_i2.y == 0 && _i11.y == 2) { // if begin
        _TMP16 = _tx[10];
    } else {
        if (_i2.y == 2) { // if begin
            _TMP17 = _tx[9];
        } else {
            _TMP17 = _TMP16;
        } // end if
        _TMP16 = _TMP17;
    } // end if
    _d11 = _d21;
    _d21 = _d3;
    _v0066 = _tx[4] - _tx[3];
    _TMP22 = dot(_v0066, _v0066);
    _TMP40 = inversesqrt(_TMP22);
    _TMP65 = 1.00000000E+00/_TMP40;
    _v0074 = _tx[11] - _tx[10];
    _TMP22 = dot(_v0074, _v0074);
    _TMP40 = inversesqrt(_TMP22);
    _TMP73 = 1.00000000E+00/_TMP40;
    _d3 = vec2(_TMP65, _TMP73);
    _TMP11 = max(_d11, _d3);
    _cn = bvec2(_TMP11.x < _d21.x, _TMP11.y < _d21.y);
    _i2 = ivec2(_cn.x && _i2.x == 0 && _i11.x != 0 ? 3 : _i2.x, _cn.y && _i2.y == 0 && _i11.y != 0 ? 3 : _i2.y);
    _i11 = ivec2(_cn.x && _i11.x == 0 ? 3 : _i11.x, _cn.y && _i11.y == 0 ? 3 : _i11.y);
    if (_i11.x == 3) { // if begin
        _TMP12 = _tx[4];
    } // end if
    if (_i11.y == 3) { // if begin
        _TMP13 = _tx[10];
    } // end if
    if (_i2.x == 0 && _i11.x == 3) { // if begin
        _TMP14 = _tx[3];
    } else {
        if (_i2.x == 3) { // if begin
            _TMP15 = _tx[4];
        } else {
            _TMP15 = _TMP14;
        } // end if
        _TMP14 = _TMP15;
    } // end if
    if (_i2.y == 0 && _i11.y == 3) { // if begin
        _TMP16 = _tx[11];
    } else {
        if (_i2.y == 3) { // if begin
            _TMP17 = _tx[10];
        } else {
            _TMP17 = _TMP16;
        } // end if
        _TMP16 = _TMP17;
    } // end if
    _d11 = _d21;
    _d21 = _d3;
    _v0066 = _tx[3] - _tx[2];
    _TMP22 = dot(_v0066, _v0066);
    _TMP40 = inversesqrt(_TMP22);
    _TMP65 = 1.00000000E+00/_TMP40;
    _v0074 = _tx[12] - _tx[11];
    _TMP22 = dot(_v0074, _v0074);
    _TMP40 = inversesqrt(_TMP22);
    _TMP73 = 1.00000000E+00/_TMP40;
    _d3 = vec2(_TMP65, _TMP73);
    _TMP11 = max(_d11, _d3);
    _cn = bvec2(_TMP11.x < _d21.x, _TMP11.y < _d21.y);
    _i2 = ivec2(_cn.x && _i2.x == 0 && _i11.x != 0 ? 4 : _i2.x, _cn.y && _i2.y == 0 && _i11.y != 0 ? 4 : _i2.y);
    _i11 = ivec2(_cn.x && _i11.x == 0 ? 4 : _i11.x, _cn.y && _i11.y == 0 ? 4 : _i11.y);
    if (_i11.x == 4) { // if begin
        _TMP12 = _tx[3];
    } // end if
    if (_i11.y == 4) { // if begin
        _TMP13 = _tx[11];
    } // end if
    if (_i2.x == 0 && _i11.x == 4) { // if begin
        _TMP14 = _tx[2];
    } else {
        if (_i2.x == 4) { // if begin
            _TMP15 = _tx[3];
        } else {
            _TMP15 = _TMP14;
        } // end if
        _TMP14 = _TMP15;
    } // end if
    if (_i2.y == 0 && _i11.y == 4) { // if begin
        _TMP16 = _tx[12];
    } else {
        if (_i2.y == 4) { // if begin
            _TMP17 = _tx[11];
        } else {
            _TMP17 = _TMP16;
        } // end if
        _TMP16 = _TMP17;
    } // end if
    _d11 = _d21;
    _d21 = _d3;
    _v0066 = _tx[2] - _tx[1];
    _TMP22 = dot(_v0066, _v0066);
    _TMP40 = inversesqrt(_TMP22);
    _TMP65 = 1.00000000E+00/_TMP40;
    _v0074 = _tx[13] - _tx[12];
    _TMP22 = dot(_v0074, _v0074);
    _TMP40 = inversesqrt(_TMP22);
    _TMP73 = 1.00000000E+00/_TMP40;
    _d3 = vec2(_TMP65, _TMP73);
    _TMP11 = max(_d11, _d3);
    _cn = bvec2(_TMP11.x < _d21.x, _TMP11.y < _d21.y);
    _i2 = ivec2(_cn.x && _i2.x == 0 && _i11.x != 0 ? 5 : _i2.x, _cn.y && _i2.y == 0 && _i11.y != 0 ? 5 : _i2.y);
    _i11 = ivec2(_cn.x && _i11.x == 0 ? 5 : _i11.x, _cn.y && _i11.y == 0 ? 5 : _i11.y);
    if (_i11.x == 5) { // if begin
        _TMP12 = _tx[2];
    } // end if
    if (_i11.y == 5) { // if begin
        _TMP13 = _tx[12];
    } // end if
    if (_i2.x == 0 && _i11.x == 5) { // if begin
        _TMP14 = _tx[1];
    } else {
        if (_i2.x == 5) { // if begin
            _TMP15 = _tx[2];
        } else {
            _TMP15 = _TMP14;
        } // end if
        _TMP14 = _TMP15;
    } // end if
    if (_i2.y == 0 && _i11.y == 5) { // if begin
        _TMP16 = _tx[13];
    } else {
        if (_i2.y == 5) { // if begin
            _TMP17 = _tx[12];
        } else {
            _TMP17 = _TMP16;
        } // end if
        _TMP16 = _TMP17;
    } // end if
    _d11 = _d21;
    _d21 = _d3;
    _v0066 = _tx[1] - _TMP3.xyz;
    _TMP22 = dot(_v0066, _v0066);
    _TMP40 = inversesqrt(_TMP22);
    _TMP65 = 1.00000000E+00/_TMP40;
    _v0074 = _TMP4.xyz - _tx[13];
    _TMP22 = dot(_v0074, _v0074);
    _TMP40 = inversesqrt(_TMP22);
    _TMP73 = 1.00000000E+00/_TMP40;
    _d3 = vec2(_TMP65, _TMP73);
    _TMP11 = max(_d11, _d3);
    _cn = bvec2(_TMP11.x < _d21.x, _TMP11.y < _d21.y);
    _i2 = ivec2(_cn.x && _i2.x == 0 && _i11.x != 0 ? 6 : _i2.x, _cn.y && _i2.y == 0 && _i11.y != 0 ? 6 : _i2.y);
    _i11 = ivec2(_cn.x && _i11.x == 0 ? 6 : _i11.x, _cn.y && _i11.y == 0 ? 6 : _i11.y);
    if (_i11.x == 6) { // if begin
        _TMP12 = _tx[1];
    } // end if
    if (_i11.y == 6) { // if begin
        _TMP13 = _tx[13];
    } // end if
    if (_i2.x == 0 && _i11.x == 6) { // if begin
        _TMP14 = _TMP3.xyz;
    } else {
        if (_i2.x == 6) { // if begin
            _TMP15 = _tx[1];
        } else {
            _TMP15 = _TMP14;
        } // end if
        _TMP14 = _TMP15;
    } // end if
    if (_i2.y == 0 && _i11.y == 6) { // if begin
        _TMP16 = _TMP4.xyz;
    } else {
        if (_i2.y == 6) { // if begin
            _TMP17 = _tx[13];
        } else {
            _TMP17 = _TMP16;
        } // end if
        _TMP16 = _TMP17;
    } // end if
    _TMP480084[0] = _TMP12 - _TMP14;
    _TMP480084[1] = _TMP2.xyz - _TMP12;
    _TMP480084[2] = _TMP13 - _TMP2.xyz;
    _TMP480084[3] = _TMP16 - _TMP13;
    _m0084 = vec3(_TMP2.x < 5.00000000E-01 ? _TMP2.x : (1.00000000E+00 - _TMP2.xyz).x, _TMP2.y < 5.00000000E-01 ? _TMP2.y : (1.00000000E+00 - _TMP2.xyz).y, _TMP2.z < 5.00000000E-01 ? _TMP2.z : (1.00000000E+00 - _TMP2.xyz).z);
    _TMP23 = abs(_TMP480084[1]);
    _TMP24 = abs(_TMP480084[2]);
    _TMP25 = min(_TMP23, _TMP24);
    _TMP26 = min(_m0084, _TMP25);
    _m0084 = _RAA_SHR1*_TMP26;
    _t0084 = (7.00000000E+00*(_TMP480084[1] + _TMP480084[2]) - 3.00000000E+00*(_TMP480084[0] + _TMP480084[3]))/1.60000000E+01;
    _TMP27 = abs(_t0084);
    _a0084 = vec3(_t0084.x == 0.00000000E+00 ? 1.00000000E+00 : (_m0084/_TMP27).x, _t0084.y == 0.00000000E+00 ? 1.00000000E+00 : (_m0084/_TMP27).y, _t0084.z == 0.00000000E+00 ? 1.00000000E+00 : (_m0084/_TMP27).z);
    _a0096 = -_m0084;
    _TMP39 = min(_m0084, _t0084);
    _TMP95 = max(_a0096, _TMP39);
    _TMP28 = min(_a0084.x, _a0084.y);
    _TMP29 = min(_TMP28, _a0084.z);
    _TMP30 = min(1.00000000E+00, _TMP29);
    _t20084 = _TMP30*_t0084;
    _d10084 = length(_TMP480084[1]);
    _d20084 = length(_TMP480084[2]);
    if (_d10084 == 0.00000000E+00) { // if begin
        _TMP31 = 0.00000000E+00;
    } else {
        _TMP143.x = _TMP480084[1].y;
        _TMP143.y = _TMP480084[1].z;
        _TMP143.z = _TMP480084[1].x;
        _TMP144.x = _TMP480084[1].z;
        _TMP144.y = _TMP480084[1].x;
        _TMP144.z = _TMP480084[1].y;
        _TMP32 = _TMP143*_TMP95.zxy - _TMP144*_TMP95.yzx;
        _TMP33 = length(_TMP32);
        _TMP31 = _TMP33/_d10084;
    } // end if
    if (_d20084 == 0.00000000E+00) { // if begin
        _TMP34 = 0.00000000E+00;
    } else {
        _TMP145.x = _TMP480084[2].y;
        _TMP145.y = _TMP480084[2].z;
        _TMP145.z = _TMP480084[2].x;
        _TMP146.x = _TMP480084[2].z;
        _TMP146.y = _TMP480084[2].x;
        _TMP146.z = _TMP480084[2].y;
        _TMP35 = _TMP145*_TMP95.zxy - _TMP146*_TMP95.yzx;
        _TMP36 = length(_TMP35);
        _TMP34 = _TMP36/_d20084;
    } // end if
    _TMP37 = max(_TMP31, _TMP34);
    _b0122 = _TMP37/8.12500000E-01;
    _w0084 = min(1.00000000E+00, _b0122);
    _TMP38 = pow(_w0084, _RAA_DVT1);
    _TMP83 = _TMP95 + _TMP38*(_t20084 - _TMP95);
    _a0128 = bvec2(_i11.x == 0, _i11.y == 0);
    if (_a0128.x || _a0128.y) { // if begin
        _TMP18 = 0.00000000E+00;
    } else {
        _TMP18 = 2.00000000E+00*((float(_i11.x) - 1.00000000E+00)/(float((_i11.x + _i11.y)) - 2.00000000E+00)) - 1.00000000E+00;
    } // end if
    _dw = float(_TMP18);
    _res = _TMP2.xyz + (6.66666687E-01*_TMP7*_dw)*_TMP83;
    _TMP19 = min(_tx[6], _TMP2.xyz);
    _lo = min(_TMP19, _tx[8]);
    _TMP20 = max(_tx[6], _TMP2.xyz);
    _hi = max(_TMP20, _tx[8]);
    _TMP39 = min(_hi, _res);
    _TMP137 = max(_lo, _TMP39);
    _ret_0 = vec4(_TMP137.x, _TMP137.y, _TMP137.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
