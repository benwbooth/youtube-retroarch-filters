// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/hqx/shader-files -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: hqx/shader-files/pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic trY
//semantic trU
//semantic trV
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float trY :  : _trY : -1 : 1
//var float trU :  : _trU : -1 : 1
//var float trV :  : _trV : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 :  : 0 : 0
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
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
    vec2 _texCoord;
    vec4 _t11;
    vec4 _t21;
    vec4 _t31;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP23;
float _TMP22;
float _TMP21;
bool _TMP20;
bool _TMP19;
bool _TMP18;
bool _TMP17;
vec3 _TMP24;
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
bvec3 _TMP330045[3];
bvec4 _cross0045;
vec2 _index0045;
vec2 _TMP320045;
vec3 _r0049;
vec3 _r0059;
vec3 _r0069;
vec3 _r0079;
vec3 _r0089;
vec3 _r0099;
vec3 _r0109;
vec3 _r0119;
vec3 _r0129;
bvec3 _res0137;
vec3 _a0139;
bvec3 _res0141;
vec3 _a0143;
bvec3 _res0145;
vec3 _a0147;
bvec3 _res0149;
vec3 _a0151;
bvec3 _res0153;
vec3 _a0155;
bvec3 _res0157;
vec3 _a0159;
bvec3 _res0161;
vec3 _a0163;
bvec3 _res0165;
vec3 _a0167;
bvec3 _res0169;
vec3 _a0171;
bvec3 _res0173;
vec3 _a0175;
bvec3 _res0177;
vec3 _a0179;
bvec3 _res0181;
vec3 _a0183;
vec3 _a0185;
vec3 _a0187;
vec3 _a0189;
vec4 _a0191;
uniform float _trY;
uniform float _trU;
uniform float _trV;
uniform sampler2D _decal;
vec3 _yuv_threshold;

 // main procedure, the original name was main_fragment
void main()
{


    _yuv_threshold = vec3(_trY/2.55000000E+02, _trU/2.55000000E+02, _trV/2.55000000E+02);
    _TMP0 = texture2D(_decal, gl_TexCoord[1].xw);
    _r0049.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _TMP0.xyz);
    _r0049.y = dot(vec3( -1.69000000E-01, -3.31000000E-01, 5.00000000E-01), _TMP0.xyz);
    _r0049.z = dot(vec3( 5.00000000E-01, -4.19000000E-01, -8.10000002E-02), _TMP0.xyz);
    _TMP1 = texture2D(_decal, gl_TexCoord[1].yw);
    _r0059.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _TMP1.xyz);
    _r0059.y = dot(vec3( -1.69000000E-01, -3.31000000E-01, 5.00000000E-01), _TMP1.xyz);
    _r0059.z = dot(vec3( 5.00000000E-01, -4.19000000E-01, -8.10000002E-02), _TMP1.xyz);
    _TMP2 = texture2D(_decal, gl_TexCoord[1].zw);
    _r0069.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _TMP2.xyz);
    _r0069.y = dot(vec3( -1.69000000E-01, -3.31000000E-01, 5.00000000E-01), _TMP2.xyz);
    _r0069.z = dot(vec3( 5.00000000E-01, -4.19000000E-01, -8.10000002E-02), _TMP2.xyz);
    _TMP3 = texture2D(_decal, gl_TexCoord[2].xw);
    _r0079.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _TMP3.xyz);
    _r0079.y = dot(vec3( -1.69000000E-01, -3.31000000E-01, 5.00000000E-01), _TMP3.xyz);
    _r0079.z = dot(vec3( 5.00000000E-01, -4.19000000E-01, -8.10000002E-02), _TMP3.xyz);
    _TMP4 = texture2D(_decal, gl_TexCoord[2].yw);
    _r0089.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _TMP4.xyz);
    _r0089.y = dot(vec3( -1.69000000E-01, -3.31000000E-01, 5.00000000E-01), _TMP4.xyz);
    _r0089.z = dot(vec3( 5.00000000E-01, -4.19000000E-01, -8.10000002E-02), _TMP4.xyz);
    _TMP5 = texture2D(_decal, gl_TexCoord[2].zw);
    _r0099.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _TMP5.xyz);
    _r0099.y = dot(vec3( -1.69000000E-01, -3.31000000E-01, 5.00000000E-01), _TMP5.xyz);
    _r0099.z = dot(vec3( 5.00000000E-01, -4.19000000E-01, -8.10000002E-02), _TMP5.xyz);
    _TMP6 = texture2D(_decal, gl_TexCoord[3].xw);
    _r0109.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _TMP6.xyz);
    _r0109.y = dot(vec3( -1.69000000E-01, -3.31000000E-01, 5.00000000E-01), _TMP6.xyz);
    _r0109.z = dot(vec3( 5.00000000E-01, -4.19000000E-01, -8.10000002E-02), _TMP6.xyz);
    _TMP7 = texture2D(_decal, gl_TexCoord[3].yw);
    _r0119.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _TMP7.xyz);
    _r0119.y = dot(vec3( -1.69000000E-01, -3.31000000E-01, 5.00000000E-01), _TMP7.xyz);
    _r0119.z = dot(vec3( 5.00000000E-01, -4.19000000E-01, -8.10000002E-02), _TMP7.xyz);
    _TMP8 = texture2D(_decal, gl_TexCoord[3].zw);
    _r0129.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _TMP8.xyz);
    _r0129.y = dot(vec3( -1.69000000E-01, -3.31000000E-01, 5.00000000E-01), _TMP8.xyz);
    _r0129.z = dot(vec3( 5.00000000E-01, -4.19000000E-01, -8.10000002E-02), _TMP8.xyz);
    _a0139 = (_r0089 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_r0049 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP24 = abs(_a0139);
    _res0137 = bvec3(_TMP24.x > _yuv_threshold.x, _TMP24.y > _yuv_threshold.y, _TMP24.z > _yuv_threshold.z);
    _TMP9 = _res0137.x || _res0137.y || _res0137.z;
    _a0143 = (_r0089 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_r0059 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP24 = abs(_a0143);
    _res0141 = bvec3(_TMP24.x > _yuv_threshold.x, _TMP24.y > _yuv_threshold.y, _TMP24.z > _yuv_threshold.z);
    _TMP10 = _res0141.x || _res0141.y || _res0141.z;
    _a0147 = (_r0089 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_r0069 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP24 = abs(_a0147);
    _res0145 = bvec3(_TMP24.x > _yuv_threshold.x, _TMP24.y > _yuv_threshold.y, _TMP24.z > _yuv_threshold.z);
    _TMP11 = _res0145.x || _res0145.y || _res0145.z;
    _a0151 = (_r0089 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_r0079 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP24 = abs(_a0151);
    _res0149 = bvec3(_TMP24.x > _yuv_threshold.x, _TMP24.y > _yuv_threshold.y, _TMP24.z > _yuv_threshold.z);
    _TMP12 = _res0149.x || _res0149.y || _res0149.z;
    _a0155 = (_r0089 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_r0099 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP24 = abs(_a0155);
    _res0153 = bvec3(_TMP24.x > _yuv_threshold.x, _TMP24.y > _yuv_threshold.y, _TMP24.z > _yuv_threshold.z);
    _TMP13 = _res0153.x || _res0153.y || _res0153.z;
    _a0159 = (_r0089 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_r0109 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP24 = abs(_a0159);
    _res0157 = bvec3(_TMP24.x > _yuv_threshold.x, _TMP24.y > _yuv_threshold.y, _TMP24.z > _yuv_threshold.z);
    _TMP14 = _res0157.x || _res0157.y || _res0157.z;
    _a0163 = (_r0089 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_r0119 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP24 = abs(_a0163);
    _res0161 = bvec3(_TMP24.x > _yuv_threshold.x, _TMP24.y > _yuv_threshold.y, _TMP24.z > _yuv_threshold.z);
    _TMP15 = _res0161.x || _res0161.y || _res0161.z;
    _a0167 = (_r0089 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_r0129 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP24 = abs(_a0167);
    _res0165 = bvec3(_TMP24.x > _yuv_threshold.x, _TMP24.y > _yuv_threshold.y, _TMP24.z > _yuv_threshold.z);
    _TMP16 = _res0165.x || _res0165.y || _res0165.z;
    _TMP330045[0] = bvec3(_TMP9, _TMP10, _TMP11);
    _TMP330045[1] = bvec3(_TMP12, false, _TMP13);
    _TMP330045[2] = bvec3(_TMP14, _TMP15, _TMP16);
    _a0171 = (_r0079 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_r0059 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP24 = abs(_a0171);
    _res0169 = bvec3(_TMP24.x > _yuv_threshold.x, _TMP24.y > _yuv_threshold.y, _TMP24.z > _yuv_threshold.z);
    _TMP17 = _res0169.x || _res0169.y || _res0169.z;
    _a0175 = (_r0059 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_r0099 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP24 = abs(_a0175);
    _res0173 = bvec3(_TMP24.x > _yuv_threshold.x, _TMP24.y > _yuv_threshold.y, _TMP24.z > _yuv_threshold.z);
    _TMP18 = _res0173.x || _res0173.y || _res0173.z;
    _a0179 = (_r0119 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_r0079 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP24 = abs(_a0179);
    _res0177 = bvec3(_TMP24.x > _yuv_threshold.x, _TMP24.y > _yuv_threshold.y, _TMP24.z > _yuv_threshold.z);
    _TMP19 = _res0177.x || _res0177.y || _res0177.z;
    _a0183 = (_r0099 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_r0119 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP24 = abs(_a0183);
    _res0181 = bvec3(_TMP24.x > _yuv_threshold.x, _TMP24.y > _yuv_threshold.y, _TMP24.z > _yuv_threshold.z);
    _TMP20 = _res0181.x || _res0181.y || _res0181.z;
    _cross0045 = bvec4(_TMP17, _TMP18, _TMP19, _TMP20);
    _a0185 = vec3(float(_TMP330045[0].x), float(_TMP330045[0].y), float(_TMP330045[0].z));
    _TMP21 = dot(_a0185, vec3( 1.00000000E+00, 2.00000000E+00, 4.00000000E+00));
    _a0187 = vec3(float(_TMP330045[1].x), float(_TMP330045[1].y), float(_TMP330045[1].z));
    _TMP22 = dot(_a0187, vec3( 8.00000000E+00, 0.00000000E+00, 1.60000000E+01));
    _a0189 = vec3(float(_TMP330045[2].x), float(_TMP330045[2].y), float(_TMP330045[2].z));
    _TMP23 = dot(_a0189, vec3( 3.20000000E+01, 6.40000000E+01, 1.28000000E+02));
    _index0045.x = _TMP21 + _TMP22 + _TMP23;
    _a0191 = vec4(float(_cross0045.x), float(_cross0045.y), float(_cross0045.z), float(_cross0045.w));
    _index0045.y = dot(_a0191, vec4( 1.00000000E+00, 2.00000000E+00, 4.00000000E+00, 8.00000000E+00));
    _TMP320045 = _index0045/vec2( 2.55000000E+02, 1.50000000E+01);
    _ret_0 = vec4(_TMP320045.x, _TMP320045.y, 0.00000000E+00, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
