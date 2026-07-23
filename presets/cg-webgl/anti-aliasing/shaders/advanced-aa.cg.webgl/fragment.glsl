// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/anti-aliasing/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: anti-aliasing/shaders/advanced-aa.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic dt
//semantic AA_RESOLUTION_X
//semantic AA_RESOLUTION_Y
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float3 dt :  : _dt : -1 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VOUT.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float2 VOUT.CT : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1
//default dt = 1 1 1

#version 110

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size3;
    vec2 _texture_size3;
    vec2 _output_size3;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec4 _Color;
    vec4 _t12;
    vec4 _t22;
    vec4 _t31;
    vec4 _t41;
    vec2 _CT1;
};

float _TMP20;
vec3 _TMP19;
float _TMP18;
vec3 _TMP17;
float _TMP16;
vec3 _TMP15;
float _TMP14;
vec3 _TMP13;
float _TMP12;
vec3 _TMP11;
float _TMP10;
vec3 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
float _d10030;
float _d20030;
float _hl0030;
float _vl0030;
float _k10030;
float _k20030;
vec3 _t100301;
vec3 _t200301;
vec4 _final0030;
vec3 _TMP280030;
vec3 _a0050;
vec3 _a0054;
vec3 _a0058;
vec3 _a0062;
vec3 _a0066;
vec3 _a0070;
uniform sampler2D _decal;
uniform vec3 _dt;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP1 = texture2D(_decal, gl_TexCoord[3].xy);
    _TMP2 = texture2D(_decal, gl_TexCoord[3].zw);
    _TMP3 = texture2D(_decal, gl_TexCoord[1].xy);
    _TMP4 = texture2D(_decal, gl_TexCoord[5].xy);
    _TMP5 = texture2D(_decal, gl_TexCoord[2].xy);
    _TMP6 = texture2D(_decal, gl_TexCoord[2].zw);
    _TMP7 = texture2D(_decal, gl_TexCoord[4].xy);
    _TMP8 = texture2D(_decal, gl_TexCoord[4].zw);
    _a0050 = _TMP0.xyz - _TMP8.xyz;
    _TMP9 = abs(_a0050);
    _TMP10 = dot(_TMP9, _dt);
    _d10030 = _TMP10 + 9.99999975E-05;
    _a0054 = _TMP2.xyz - _TMP6.xyz;
    _TMP11 = abs(_a0054);
    _TMP12 = dot(_TMP11, _dt);
    _d20030 = _TMP12 + 9.99999975E-05;
    _a0058 = _TMP3.xyz - _TMP5.xyz;
    _TMP13 = abs(_a0058);
    _TMP14 = dot(_TMP13, _dt);
    _hl0030 = _TMP14 + 9.99999975E-05;
    _a0062 = _TMP1.xyz - _TMP7.xyz;
    _TMP15 = abs(_a0062);
    _TMP16 = dot(_TMP15, _dt);
    _vl0030 = _TMP16 + 9.99999975E-05;
    _k10030 = 5.00000000E-01*(_hl0030 + _vl0030);
    _k20030 = 5.00000000E-01*(_d10030 + _d20030);
    _t100301 = (_hl0030*(_TMP1.xyz + _TMP7.xyz) + _vl0030*(_TMP3.xyz + _TMP5.xyz) + _k10030*_TMP4.xyz)/(2.50000000E+00*(_hl0030 + _vl0030));
    _t200301 = (_d10030*(_TMP2.xyz + _TMP6.xyz) + _d20030*(_TMP0.xyz + _TMP8.xyz) + _k20030*_TMP4.xyz)/(2.50000000E+00*(_d10030 + _d20030));
    _a0066 = _t100301 - _TMP4.xyz;
    _TMP17 = abs(_a0066);
    _TMP18 = dot(_TMP17, _dt);
    _k10030 = _TMP18 + 9.99999975E-05;
    _a0070 = _t200301 - _TMP4.xyz;
    _TMP19 = abs(_a0070);
    _TMP20 = dot(_TMP19, _dt);
    _k20030 = _TMP20 + 9.99999975E-05;
    _TMP280030 = (_k10030*_t200301 + _k20030*_t100301)/(_k10030 + _k20030);
    _final0030 = vec4(_TMP280030.x, _TMP280030.y, _TMP280030.z, 1.00000000E+00);
    gl_FragColor = _final0030;
    return;
} // main end
