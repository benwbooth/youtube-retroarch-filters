// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/dithering/shaders/mdapt/passes -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: dithering/shaders/mdapt/passes/mdapt-pass0.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic MODE
//semantic PWR
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float MODE :  : _MODE : -1 : 1
//var float PWR :  : _PWR : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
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
    vec2 _t11;
};

vec4 _ret_0;
float _TMP35;
float _TMP34;
float _TMP33;
float _TMP32;
float _TMP31;
float _TMP30;
float _TMP36;
float _TMP37;
float _TMP25;
float _TMP22;
float _TMP19;
float _TMP16;
float _TMP13;
float _TMP10;
float _TMP29;
float _TMP28;
bool _TMP9;
bool _TMP8;
bool _TMP7;
bool _TMP6;
bool _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
vec3 _res0046;
vec3 _dCL10046;
vec3 _dCR10046;
vec3 _dCD10046;
vec3 _dCU10046;
vec2 _c0050;
vec2 _c0052;
vec2 _c0054;
vec2 _c0056;
bvec3 _a0058;
bvec3 _a0060;
bvec3 _a0062;
bvec3 _a0064;
bvec3 _a0066;
vec3 _v0068;
vec3 _v0074;
vec3 _v0080;
vec3 _v0086;
float _TMP95;
float _TMP101;
vec3 _diff0102;
float _ravg0102;
float _a0104;
float _x0110;
float _TMP111;
float _TMP123;
float _TMP129;
vec3 _diff0130;
float _ravg0130;
float _a0132;
float _x0138;
float _TMP139;
float _TMP151;
float _TMP157;
vec3 _diff0158;
float _ravg0158;
float _a0160;
float _x0166;
float _TMP167;
float _TMP179;
float _TMP185;
vec3 _diff0186;
float _ravg0186;
float _a0188;
float _x0194;
float _TMP195;
float _TMP207;
float _TMP213;
vec3 _diff0214;
float _ravg0214;
float _a0216;
float _x0222;
float _TMP223;
float _TMP235;
float _TMP241;
vec3 _diff0242;
float _ravg0242;
float _a0244;
float _x0250;
float _TMP251;
float _TMP259;
float _e0260;
float _f0260;
float _d0260;
float _c0260;
uniform float _MODE;
uniform float _PWR;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _c0050 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP1 = texture2D(_decal, _c0050);
    _c0052 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP2 = texture2D(_decal, _c0052);
    _c0054 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, -1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP3 = texture2D(_decal, _c0054);
    _c0056 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, 1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP4 = texture2D(_decal, _c0056);
    if (bool(_MODE)) { // if begin
        _a0058 = bvec3(_TMP1.x == _TMP2.x, _TMP1.y == _TMP2.y, _TMP1.z == _TMP2.z);
        _TMP5 = _a0058.x && _a0058.y && _a0058.z;
        _a0060 = bvec3(_TMP0.x != _TMP1.x, _TMP0.y != _TMP1.y, _TMP0.z != _TMP1.z);
        _TMP6 = _a0060.x || _a0060.y || _a0060.z;
        _res0046.x = float((_TMP5 && _TMP6));
        _a0062 = bvec3(_TMP3.x == _TMP4.x, _TMP3.y == _TMP4.y, _TMP3.z == _TMP4.z);
        _TMP7 = _a0062.x && _a0062.y && _a0062.z;
        _a0064 = bvec3(_TMP0.x != _TMP3.x, _TMP0.y != _TMP3.y, _TMP0.z != _TMP3.z);
        _TMP8 = _a0064.x || _a0064.y || _a0064.z;
        _res0046.y = float((_TMP7 && _TMP8));
        _a0066 = bvec3(_TMP1.x == _TMP3.x, _TMP1.y == _TMP3.y, _TMP1.z == _TMP3.z);
        _TMP9 = _a0066.x && _a0066.y && _a0066.z;
        _res0046.z = float((bool(_res0046.x) && bool(_res0046.y) && _TMP9));
    } else {
        _v0068 = _TMP0.xyz - _TMP1.xyz;
        _TMP28 = dot(_v0068, _v0068);
        _TMP29 = inversesqrt(_TMP28);
        _dCL10046 = _TMP29*_v0068;
        _v0074 = _TMP0.xyz - _TMP2.xyz;
        _TMP28 = dot(_v0074, _v0074);
        _TMP29 = inversesqrt(_TMP28);
        _dCR10046 = _TMP29*_v0074;
        _v0080 = _TMP0.xyz - _TMP4.xyz;
        _TMP28 = dot(_v0080, _v0080);
        _TMP29 = inversesqrt(_TMP28);
        _dCD10046 = _TMP29*_v0080;
        _v0086 = _TMP0.xyz - _TMP3.xyz;
        _TMP28 = dot(_v0086, _v0086);
        _TMP29 = inversesqrt(_TMP28);
        _dCU10046 = _TMP29*_v0086;
        _TMP10 = dot(_dCL10046, _dCR10046);
        _TMP36 = min(1.00000000E+00, _TMP10);
        _TMP95 = max(0.00000000E+00, _TMP36);
        _diff0102 = _TMP1.xyz - _TMP2.xyz;
        _ravg0102 = (_TMP1.x + _TMP2.x)*5.00000000E-01;
        _diff0102 = _diff0102*_diff0102*vec3(2.00000000E+00 + _ravg0102, 4.00000000E+00, 3.00000000E+00 - _ravg0102);
        _a0104 = _diff0102.x + _diff0102.y + _diff0102.z;
        _TMP37 = inversesqrt(_a0104);
        _TMP30 = 1.00000000E+00/_TMP37;
        _x0110 = (_TMP30 - 3.00000000E+00)/-3.00000000E+00;
        _TMP36 = min(1.00000000E+00, _x0110);
        _TMP111 = max(0.00000000E+00, _TMP36);
        _TMP31 = _TMP111*_TMP111*(3.00000000E+00 - 2.00000000E+00*_TMP111);
        _TMP101 = pow(_TMP31, _PWR);
        _res0046.x = _TMP95*_TMP101;
        _TMP13 = dot(_dCU10046, _dCD10046);
        _TMP36 = min(1.00000000E+00, _TMP13);
        _TMP123 = max(0.00000000E+00, _TMP36);
        _diff0130 = _TMP3.xyz - _TMP4.xyz;
        _ravg0130 = (_TMP3.x + _TMP4.x)*5.00000000E-01;
        _diff0130 = _diff0130*_diff0130*vec3(2.00000000E+00 + _ravg0130, 4.00000000E+00, 3.00000000E+00 - _ravg0130);
        _a0132 = _diff0130.x + _diff0130.y + _diff0130.z;
        _TMP37 = inversesqrt(_a0132);
        _TMP30 = 1.00000000E+00/_TMP37;
        _x0138 = (_TMP30 - 3.00000000E+00)/-3.00000000E+00;
        _TMP36 = min(1.00000000E+00, _x0138);
        _TMP139 = max(0.00000000E+00, _TMP36);
        _TMP31 = _TMP139*_TMP139*(3.00000000E+00 - 2.00000000E+00*_TMP139);
        _TMP129 = pow(_TMP31, _PWR);
        _res0046.y = _TMP123*_TMP129;
        _TMP16 = dot(_dCL10046, _dCU10046);
        _TMP36 = min(1.00000000E+00, _TMP16);
        _TMP151 = max(0.00000000E+00, _TMP36);
        _diff0158 = _TMP1.xyz - _TMP3.xyz;
        _ravg0158 = (_TMP1.x + _TMP3.x)*5.00000000E-01;
        _diff0158 = _diff0158*_diff0158*vec3(2.00000000E+00 + _ravg0158, 4.00000000E+00, 3.00000000E+00 - _ravg0158);
        _a0160 = _diff0158.x + _diff0158.y + _diff0158.z;
        _TMP37 = inversesqrt(_a0160);
        _TMP30 = 1.00000000E+00/_TMP37;
        _x0166 = (_TMP30 - 3.00000000E+00)/-3.00000000E+00;
        _TMP36 = min(1.00000000E+00, _x0166);
        _TMP167 = max(0.00000000E+00, _TMP36);
        _TMP31 = _TMP167*_TMP167*(3.00000000E+00 - 2.00000000E+00*_TMP167);
        _TMP157 = pow(_TMP31, _PWR);
        _TMP19 = dot(_dCL10046, _dCD10046);
        _TMP36 = min(1.00000000E+00, _TMP19);
        _TMP179 = max(0.00000000E+00, _TMP36);
        _diff0186 = _TMP1.xyz - _TMP4.xyz;
        _ravg0186 = (_TMP1.x + _TMP4.x)*5.00000000E-01;
        _diff0186 = _diff0186*_diff0186*vec3(2.00000000E+00 + _ravg0186, 4.00000000E+00, 3.00000000E+00 - _ravg0186);
        _a0188 = _diff0186.x + _diff0186.y + _diff0186.z;
        _TMP37 = inversesqrt(_a0188);
        _TMP30 = 1.00000000E+00/_TMP37;
        _x0194 = (_TMP30 - 3.00000000E+00)/-3.00000000E+00;
        _TMP36 = min(1.00000000E+00, _x0194);
        _TMP195 = max(0.00000000E+00, _TMP36);
        _TMP31 = _TMP195*_TMP195*(3.00000000E+00 - 2.00000000E+00*_TMP195);
        _TMP185 = pow(_TMP31, _PWR);
        _TMP22 = dot(_dCR10046, _dCU10046);
        _TMP36 = min(1.00000000E+00, _TMP22);
        _TMP207 = max(0.00000000E+00, _TMP36);
        _diff0214 = _TMP2.xyz - _TMP3.xyz;
        _ravg0214 = (_TMP2.x + _TMP3.x)*5.00000000E-01;
        _diff0214 = _diff0214*_diff0214*vec3(2.00000000E+00 + _ravg0214, 4.00000000E+00, 3.00000000E+00 - _ravg0214);
        _a0216 = _diff0214.x + _diff0214.y + _diff0214.z;
        _TMP37 = inversesqrt(_a0216);
        _TMP30 = 1.00000000E+00/_TMP37;
        _x0222 = (_TMP30 - 3.00000000E+00)/-3.00000000E+00;
        _TMP36 = min(1.00000000E+00, _x0222);
        _TMP223 = max(0.00000000E+00, _TMP36);
        _TMP31 = _TMP223*_TMP223*(3.00000000E+00 - 2.00000000E+00*_TMP223);
        _TMP213 = pow(_TMP31, _PWR);
        _TMP25 = dot(_dCR10046, _dCD10046);
        _TMP36 = min(1.00000000E+00, _TMP25);
        _TMP235 = max(0.00000000E+00, _TMP36);
        _diff0242 = _TMP2.xyz - _TMP4.xyz;
        _ravg0242 = (_TMP2.x + _TMP4.x)*5.00000000E-01;
        _diff0242 = _diff0242*_diff0242*vec3(2.00000000E+00 + _ravg0242, 4.00000000E+00, 3.00000000E+00 - _ravg0242);
        _a0244 = _diff0242.x + _diff0242.y + _diff0242.z;
        _TMP37 = inversesqrt(_a0244);
        _TMP30 = 1.00000000E+00/_TMP37;
        _x0250 = (_TMP30 - 3.00000000E+00)/-3.00000000E+00;
        _TMP36 = min(1.00000000E+00, _x0250);
        _TMP251 = max(0.00000000E+00, _TMP36);
        _TMP31 = _TMP251*_TMP251*(3.00000000E+00 - 2.00000000E+00*_TMP251);
        _TMP241 = pow(_TMP31, _PWR);
        _c0260 = _TMP151*_TMP157;
        _d0260 = _TMP179*_TMP185;
        _e0260 = _TMP207*_TMP213;
        _f0260 = _TMP235*_TMP241;
        _TMP32 = min(_e0260, _f0260);
        _TMP33 = min(_d0260, _TMP32);
        _TMP34 = min(_c0260, _TMP33);
        _TMP35 = min(_res0046.y, _TMP34);
        _TMP259 = min(_res0046.x, _TMP35);
        _res0046.z = _TMP259;
    } // end if
    _ret_0 = vec4(_res0046.x, _res0046.y, _res0046.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
