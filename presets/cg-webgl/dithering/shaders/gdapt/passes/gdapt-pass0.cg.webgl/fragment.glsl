// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/dithering/shaders/gdapt/passes -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: dithering/shaders/gdapt/passes/gdapt-pass0.cg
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
float _TMP13;
float _TMP12;
float _TMP14;
float _TMP15;
float _TMP7;
vec3 _TMP6;
vec3 _TMP5;
float _TMP11;
float _TMP10;
bool _TMP4;
bool _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
float _tag0024;
vec2 _c0028;
vec2 _c0030;
bvec3 _a0032;
bvec3 _a0034;
vec3 _v0036;
vec3 _v0042;
float _TMP51;
float _TMP57;
vec3 _diff0058;
float _ravg0058;
float _a0060;
float _x0066;
float _TMP67;
uniform float _MODE;
uniform float _PWR;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _c0028 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP1 = texture2D(_decal, _c0028);
    _c0030 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP2 = texture2D(_decal, _c0030);
    if (bool(_MODE)) { // if begin
        _a0032 = bvec3(_TMP1.x == _TMP2.x, _TMP1.y == _TMP2.y, _TMP1.z == _TMP2.z);
        _TMP3 = _a0032.x && _a0032.y && _a0032.z;
        _a0034 = bvec3(_TMP0.x != _TMP1.x, _TMP0.y != _TMP1.y, _TMP0.z != _TMP1.z);
        _TMP4 = _a0034.x || _a0034.y || _a0034.z;
        _tag0024 = float((_TMP3 && _TMP4));
    } else {
        _v0036 = _TMP0.xyz - _TMP1.xyz;
        _TMP10 = dot(_v0036, _v0036);
        _TMP11 = inversesqrt(_TMP10);
        _TMP5 = _TMP11*_v0036;
        _v0042 = _TMP0.xyz - _TMP2.xyz;
        _TMP10 = dot(_v0042, _v0042);
        _TMP11 = inversesqrt(_TMP10);
        _TMP6 = _TMP11*_v0042;
        _TMP7 = dot(_TMP5, _TMP6);
        _TMP14 = min(1.00000000E+00, _TMP7);
        _TMP51 = max(0.00000000E+00, _TMP14);
        _diff0058 = _TMP1.xyz - _TMP2.xyz;
        _ravg0058 = (_TMP1.x + _TMP2.x)*5.00000000E-01;
        _diff0058 = _diff0058*_diff0058*vec3(2.00000000E+00 + _ravg0058, 4.00000000E+00, 3.00000000E+00 - _ravg0058);
        _a0060 = _diff0058.x + _diff0058.y + _diff0058.z;
        _TMP15 = inversesqrt(_a0060);
        _TMP12 = 1.00000000E+00/_TMP15;
        _x0066 = (_TMP12 - 3.00000000E+00)/-3.00000000E+00;
        _TMP14 = min(1.00000000E+00, _x0066);
        _TMP67 = max(0.00000000E+00, _TMP14);
        _TMP13 = _TMP67*_TMP67*(3.00000000E+00 - 2.00000000E+00*_TMP67);
        _TMP57 = pow(_TMP13, _PWR);
        _tag0024 = _TMP51*_TMP57;
    } // end if
    _ret_0 = vec4(_TMP0.x, _TMP0.y, _TMP0.z, _tag0024);
    gl_FragColor = _ret_0;
    return;
} // main end
