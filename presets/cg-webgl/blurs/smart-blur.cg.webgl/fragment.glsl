// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/smart-blur.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic SB_RED_THRESHOLD
//semantic SB_GREEN_THRESHOLD
//semantic SB_BLUE_THRESHOLD
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float SB_RED_THRESHOLD :  : _SB_RED_THRESHOLD : -1 : 1
//var float SB_GREEN_THRESHOLD :  : _SB_GREEN_THRESHOLD : -1 : 1
//var float SB_BLUE_THRESHOLD :  : _SB_BLUE_THRESHOLD : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 :  : 0 : 0
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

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
    vec2 _texCoord;
    vec4 _t11;
    vec4 _t21;
    vec4 _t31;
    vec4 _Color;
};

vec4 _ret_0;
bool _TMP16;
bool _TMP15;
bool _TMP14;
bool _TMP13;
bool _TMP12;
bool _TMP11;
bool _TMP10;
bool _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
vec3 _E0026;
vec3 _sum0026;
vec3 _df0046;
vec3 _a0048;
vec3 _df0050;
vec3 _a0052;
vec3 _df0054;
vec3 _a0056;
vec3 _df0058;
vec3 _a0060;
vec3 _df0062;
vec3 _a0064;
vec3 _df0066;
vec3 _a0068;
vec3 _df0070;
vec3 _a0072;
vec3 _df0074;
vec3 _a0076;
uniform float _SB_RED_THRESHOLD;
uniform float _SB_GREEN_THRESHOLD;
uniform float _SB_BLUE_THRESHOLD;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[1].xw);
    _TMP1 = texture2D(_decal, gl_TexCoord[1].yw);
    _TMP2 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP3 = texture2D(_decal, gl_TexCoord[2].xw);
    _TMP4 = texture2D(_decal, gl_TexCoord[2].yw);
    _E0026 = _TMP4.xyz;
    _TMP5 = texture2D(_decal, gl_TexCoord[2].zw);
    _TMP6 = texture2D(_decal, gl_TexCoord[3].xw);
    _TMP7 = texture2D(_decal, gl_TexCoord[3].yw);
    _TMP8 = texture2D(_decal, gl_TexCoord[3].zw);
    _a0048 = _TMP4.xyz - _TMP5.xyz;
    _df0046 = abs(_a0048);
    _TMP9 = _df0046.x < _SB_RED_THRESHOLD && _df0046.y < _SB_GREEN_THRESHOLD && _df0046.z < _SB_BLUE_THRESHOLD;
    _a0052 = _TMP4.xyz - _TMP7.xyz;
    _df0050 = abs(_a0052);
    _TMP10 = _df0050.x < _SB_RED_THRESHOLD && _df0050.y < _SB_GREEN_THRESHOLD && _df0050.z < _SB_BLUE_THRESHOLD;
    _a0056 = _TMP4.xyz - _TMP8.xyz;
    _df0054 = abs(_a0056);
    _TMP11 = _df0054.x < _SB_RED_THRESHOLD && _df0054.y < _SB_GREEN_THRESHOLD && _df0054.z < _SB_BLUE_THRESHOLD;
    _a0060 = _TMP4.xyz - _TMP1.xyz;
    _df0058 = abs(_a0060);
    _TMP12 = _df0058.x < _SB_RED_THRESHOLD && _df0058.y < _SB_GREEN_THRESHOLD && _df0058.z < _SB_BLUE_THRESHOLD;
    _a0064 = _TMP4.xyz - _TMP2.xyz;
    _df0062 = abs(_a0064);
    _TMP13 = _df0062.x < _SB_RED_THRESHOLD && _df0062.y < _SB_GREEN_THRESHOLD && _df0062.z < _SB_BLUE_THRESHOLD;
    _a0068 = _TMP4.xyz - _TMP0.xyz;
    _df0066 = abs(_a0068);
    _TMP14 = _df0066.x < _SB_RED_THRESHOLD && _df0066.y < _SB_GREEN_THRESHOLD && _df0066.z < _SB_BLUE_THRESHOLD;
    _a0072 = _TMP4.xyz - _TMP3.xyz;
    _df0070 = abs(_a0072);
    _TMP15 = _df0070.x < _SB_RED_THRESHOLD && _df0070.y < _SB_GREEN_THRESHOLD && _df0070.z < _SB_BLUE_THRESHOLD;
    _a0076 = _TMP4.xyz - _TMP6.xyz;
    _df0074 = abs(_a0076);
    _TMP16 = _df0074.x < _SB_RED_THRESHOLD && _df0074.y < _SB_GREEN_THRESHOLD && _df0074.z < _SB_BLUE_THRESHOLD;
    if (_TMP9 && _TMP10 && _TMP11 && _TMP12 && _TMP13 && _TMP14 && _TMP15 && _TMP16) { // if begin
        _sum0026 = (_TMP4.xyz + _TMP0.xyz + _TMP2.xyz + _TMP3.xyz + _TMP5.xyz + _TMP6.xyz + _TMP8.xyz + _TMP1.xyz + _TMP7.xyz)/9.00000000E+00;
        _E0026 = _sum0026;
    } // end if
    _ret_0 = vec4(_E0026.x, _E0026.y, _E0026.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
