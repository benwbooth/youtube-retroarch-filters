// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xsoft/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xsoft/shaders/4xsoftSdB.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic RESOLUTION_X
//semantic RESOLUTION_Y
//semantic CONTRAST
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VOUT.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VOUT.t5 : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float4 VOUT.t6 : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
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
    vec4 _t21;
    vec4 _t31;
    vec4 _t41;
    vec4 _t51;
    vec4 _t61;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP42;
float _TMP41;
float _TMP40;
float _TMP39;
float _TMP38;
float _TMP37;
float _TMP43;
float _TMP36;
float _TMP35;
vec3 _TMP34;
vec3 _TMP33;
vec3 _TMP32;
vec3 _TMP31;
vec3 _TMP30;
vec3 _TMP29;
vec3 _TMP28;
vec3 _TMP27;
vec3 _TMP26;
vec3 _TMP25;
float _TMP24;
vec3 _TMP23;
float _TMP22;
vec3 _TMP21;
float _TMP20;
vec3 _TMP19;
float _TMP18;
vec3 _TMP17;
float _TMP16;
vec3 _TMP15;
float _TMP14;
vec3 _TMP13;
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
vec4 _TMP0;
vec3 _c110053;
float _d10053;
float _d20053;
float _hl0053;
float _vl0053;
float _m10053;
float _m20053;
vec3 _mn10053;
vec3 _mn20053;
vec3 _mn30053;
vec3 _mx10053;
vec3 _mx20053;
vec3 _mx30053;
vec3 _t1_0053;
vec3 _t2_0053;
vec3 _dif10053;
vec3 _dif20053;
float _dif0053;
vec3 _a0081;
vec3 _a0085;
vec3 _a0089;
vec3 _a0093;
vec3 _a0097;
vec3 _a0101;
vec3 _a0137;
vec3 _a0139;
float _TMP146;
float _x0147;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP1 = texture2D(_decal, gl_TexCoord[1].xy);
    _TMP2 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP3 = texture2D(_decal, gl_TexCoord[2].xy);
    _TMP4 = texture2D(_decal, gl_TexCoord[2].zw);
    _TMP5 = texture2D(_decal, gl_TexCoord[3].xy);
    _TMP6 = texture2D(_decal, gl_TexCoord[3].zw);
    _TMP7 = texture2D(_decal, gl_TexCoord[4].xy);
    _TMP8 = texture2D(_decal, gl_TexCoord[4].zw);
    _TMP9 = texture2D(_decal, gl_TexCoord[5].xy);
    _TMP10 = texture2D(_decal, gl_TexCoord[5].zw);
    _TMP11 = texture2D(_decal, gl_TexCoord[6].xy);
    _TMP12 = texture2D(_decal, gl_TexCoord[6].zw);
    _a0081 = _TMP1.xyz - _TMP3.xyz;
    _TMP13 = abs(_a0081);
    _TMP14 = dot(_TMP13, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _d10053 = _TMP14 + 9.99999975E-05;
    _a0085 = _TMP2.xyz - _TMP4.xyz;
    _TMP15 = abs(_a0085);
    _TMP16 = dot(_TMP15, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _d20053 = _TMP16 + 9.99999975E-05;
    _a0089 = _TMP9.xyz - _TMP10.xyz;
    _TMP17 = abs(_a0089);
    _TMP18 = dot(_TMP17, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _hl0053 = _TMP18 + 9.99999975E-05;
    _a0093 = _TMP11.xyz - _TMP12.xyz;
    _TMP19 = abs(_a0093);
    _TMP20 = dot(_TMP19, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _vl0053 = _TMP20 + 9.99999975E-05;
    _a0097 = _TMP5.xyz - _TMP7.xyz;
    _TMP21 = abs(_a0097);
    _TMP22 = dot(_TMP21, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m10053 = _TMP22 + 9.99999975E-05;
    _a0101 = _TMP8.xyz - _TMP6.xyz;
    _TMP23 = abs(_a0101);
    _TMP24 = dot(_TMP23, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _m20053 = _TMP24 + 9.99999975E-05;
    _TMP25 = min(_TMP1.xyz, _TMP9.xyz);
    _mn10053 = min(_TMP25, _TMP4.xyz);
    _TMP26 = min(_TMP11.xyz, _TMP0.xyz);
    _mn20053 = min(_TMP26, _TMP12.xyz);
    _TMP27 = min(_TMP2.xyz, _TMP10.xyz);
    _mn30053 = min(_TMP27, _TMP3.xyz);
    _TMP28 = max(_TMP1.xyz, _TMP9.xyz);
    _mx10053 = max(_TMP28, _TMP4.xyz);
    _TMP29 = max(_TMP11.xyz, _TMP0.xyz);
    _mx20053 = max(_TMP29, _TMP12.xyz);
    _TMP30 = max(_TMP2.xyz, _TMP10.xyz);
    _mx30053 = max(_TMP30, _TMP3.xyz);
    _TMP31 = min(_mn10053, _mn20053);
    _mn10053 = min(_TMP31, _mn30053);
    _TMP32 = max(_mx10053, _mx20053);
    _mx10053 = max(_TMP32, _mx30053);
    _t1_0053 = (_hl0053*(_TMP11.xyz + _TMP12.xyz) + _vl0053*(_TMP9.xyz + _TMP10.xyz) + (_hl0053 + _vl0053)*_TMP0.xyz)/(3.00000000E+00*(_hl0053 + _vl0053));
    _t2_0053 = (_d10053*(_TMP2.xyz + _TMP4.xyz) + _d20053*(_TMP1.xyz + _TMP3.xyz) + (_d10053 + _d20053)*_TMP0.xyz)/(3.00000000E+00*(_d10053 + _d20053));
    _c110053 = 2.50000000E-01*(_t1_0053 + _t2_0053 + (_m20053*(_TMP5.xyz + _TMP7.xyz) + _m10053*(_TMP8.xyz + _TMP6.xyz))/(_m10053 + _m20053));
    _a0137 = _c110053 - _mn10053;
    _TMP33 = abs(_a0137);
    _dif10053 = _TMP33 + vec3( 1.00000005E-03, 1.00000005E-03, 1.00000005E-03);
    _a0139 = _c110053 - _mx10053;
    _TMP34 = abs(_a0139);
    _dif20053 = _TMP34 + vec3( 1.00000005E-03, 1.00000005E-03, 1.00000005E-03);
    _TMP35 = length(_dif10053);
    _TMP36 = length(_dif20053);
    _dif0053 = max(_TMP35, _TMP36);
    _x0147 = 2.25000000E+00*_dif0053;
    _TMP43 = min(2.00000000E+00, _x0147);
    _TMP146 = max(1.00000000E+00, _TMP43);
    _TMP37 = pow(_dif10053.x, _TMP146);
    _TMP38 = pow(_dif10053.y, _TMP146);
    _TMP39 = pow(_dif10053.z, _TMP146);
    _dif10053 = vec3(_TMP37, _TMP38, _TMP39);
    _TMP40 = pow(_dif20053.x, _TMP146);
    _TMP41 = pow(_dif20053.y, _TMP146);
    _TMP42 = pow(_dif20053.z, _TMP146);
    _dif20053 = vec3(_TMP40, _TMP41, _TMP42);
    _c110053 = vec3((_dif10053.x*_mx10053.x + _dif20053.x*_mn10053.x)/(_dif10053.x + _dif20053.x), (_dif10053.y*_mx10053.y + _dif20053.y*_mn10053.y)/(_dif10053.y + _dif20053.y), (_dif10053.z*_mx10053.z + _dif20053.z*_mn10053.z)/(_dif10053.z + _dif20053.z));
    _ret_0 = vec4(_c110053.x, _c110053.y, _c110053.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
