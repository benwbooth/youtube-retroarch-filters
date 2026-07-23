// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/misc -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: misc/deposterize-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic EQ_THRESH2
//semantic DIFF_THRESH2
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float EQ_THRESH2 :  : _EQ_THRESH2 : -1 : 1
//var float DIFF_THRESH2 :  : _DIFF_THRESH2 : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 :  : 0 : 0
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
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
    vec4 _Color;
};

vec4 _ret_0;
bvec3 _TMP7;
bvec3 _TMP5;
bvec3 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
vec3 _res0017;
vec3 _TMP26;
vec3 _a0029;
vec3 _TMP30;
vec3 _a0033;
vec3 _TMP36;
vec3 _a0039;
vec3 _TMP40;
vec3 _a0043;
vec3 _TMP46;
vec3 _a0049;
uniform float _EQ_THRESH2;
uniform float _DIFF_THRESH2;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[1].xy);
    _TMP1 = texture2D(_decal, gl_TexCoord[1].xz);
    _TMP2 = texture2D(_decal, gl_TexCoord[1].xw);
    _a0029 = _TMP0.xyz - _TMP2.xyz;
    _TMP26 = abs(_a0029);
    _TMP3 = bvec3(_TMP26.x <= _EQ_THRESH2, _TMP26.y <= _EQ_THRESH2, _TMP26.z <= _EQ_THRESH2);
    _a0033 = _TMP1.xyz - _TMP2.xyz;
    _TMP30 = abs(_a0033);
    _a0039 = _TMP0.xyz - _TMP1.xyz;
    _TMP36 = abs(_a0039);
    _TMP5 = bvec3(_TMP36.x <= _EQ_THRESH2, _TMP36.y <= _EQ_THRESH2, _TMP36.z <= _EQ_THRESH2);
    _a0043 = _TMP0.xyz - _TMP1.xyz;
    _TMP40 = abs(_a0043);
    _a0049 = _TMP1.xyz - _TMP2.xyz;
    _TMP46 = abs(_a0049);
    _TMP7 = bvec3(_TMP46.x <= _EQ_THRESH2, _TMP46.y <= _EQ_THRESH2, _TMP46.z <= _EQ_THRESH2);
    _res0017 = vec3(!_TMP3.x && (_TMP30.x <= _DIFF_THRESH2 && _TMP5.x || _TMP40.x <= _DIFF_THRESH2 && _TMP7.x) ? (5.00000000E-01*(_TMP0.xyz + _TMP2.xyz)).x : _TMP1.x, !_TMP3.y && (_TMP30.y <= _DIFF_THRESH2 && _TMP5.y || _TMP40.y <= _DIFF_THRESH2 && _TMP7.y) ? (5.00000000E-01*(_TMP0.xyz + _TMP2.xyz)).y : _TMP1.y, !_TMP3.z && (_TMP30.z <= _DIFF_THRESH2 && _TMP5.z || _TMP40.z <= _DIFF_THRESH2 && _TMP7.z) ? (5.00000000E-01*(_TMP0.xyz + _TMP2.xyz)).z : _TMP1.z);
    _ret_0 = vec4(_res0017.x, _res0017.y, _res0017.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
