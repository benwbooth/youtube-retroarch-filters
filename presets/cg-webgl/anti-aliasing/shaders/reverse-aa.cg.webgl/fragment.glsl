// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/anti-aliasing/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: anti-aliasing/shaders/reverse-aa.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic REVERSEAA_SHARPNESS
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float REVERSEAA_SHARPNESS :  : _REVERSEAA_SHARPNESS : -1 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VOUT.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VOUT.t5 : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float4 VOUT.t6 : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
//var float4 VOUT.t7 : $vin.TEXCOORD7 : TEXCOORD7 : 0 : 1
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
    vec4 _Color;
    vec2 _texCoord;
    vec4 _t12;
    vec4 _t22;
    vec4 _t31;
    vec4 _t41;
    vec4 _t51;
    vec4 _t61;
    vec4 _t71;
};

vec4 _ret_0;
vec3 _TMP14;
vec3 _TMP13;
vec3 _TMP12;
vec3 _TMP11;
vec3 _TMP10;
vec4 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec2 _TMP0;
uniform input _IN1;
vec2 _fp0025;
vec2 _x0027;
vec3 _TMP210047[4];
vec3 _m0047;
vec3 _t0047;
vec3 _TMP56;
vec3 _a0057;
vec3 _TMP210063[4];
vec3 _m0063;
vec3 _t0063;
vec3 _TMP72;
vec3 _a0073;
vec3 _x0079;
vec3 _TMP80;
uniform sampler2D _decal;
uniform float _REVERSEAA_SHARPNESS;

 // main procedure, the original name was main_fragment
void main()
{


    _x0027 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _TMP0 = fract(_x0027);
    _fp0025 = 2.00000000E+00*_TMP0 - 1.00000000E+00;
    _TMP1 = texture2D(_decal, gl_TexCoord[1].yw);
    _TMP2 = texture2D(_decal, gl_TexCoord[2].yw);
    _TMP3 = texture2D(_decal, gl_TexCoord[3].xw);
    _TMP4 = texture2D(_decal, gl_TexCoord[3].yw);
    _TMP5 = texture2D(_decal, gl_TexCoord[3].zw);
    _TMP6 = texture2D(_decal, gl_TexCoord[4].yw);
    _TMP7 = texture2D(_decal, gl_TexCoord[5].yw);
    _TMP8 = texture2D(_decal, gl_TexCoord[6].xz);
    _TMP9 = texture2D(_decal, gl_TexCoord[7].xz);
    _TMP210047[0] = _TMP2.xyz - _TMP1.xyz;
    _TMP210047[1] = _TMP4.xyz - _TMP2.xyz;
    _TMP210047[2] = _TMP6.xyz - _TMP4.xyz;
    _TMP210047[3] = _TMP7.xyz - _TMP6.xyz;
    _m0047 = vec3(_TMP4.x < 5.00000000E-01 ? _TMP4.x : (1.00000000E+00 - _TMP4.xyz).x, _TMP4.y < 5.00000000E-01 ? _TMP4.y : (1.00000000E+00 - _TMP4.xyz).y, _TMP4.z < 5.00000000E-01 ? _TMP4.z : (1.00000000E+00 - _TMP4.xyz).z);
    _TMP10 = abs(_TMP210047[1]);
    _TMP11 = abs(_TMP210047[2]);
    _TMP12 = min(_TMP10, _TMP11);
    _TMP13 = min(_m0047, _TMP12);
    _m0047 = _REVERSEAA_SHARPNESS*_TMP13;
    _t0047 = (7.00000000E+00*(_TMP210047[1] + _TMP210047[2]) - 3.00000000E+00*(_TMP210047[0] + _TMP210047[3]))/1.60000000E+01;
    _a0057 = -_m0047;
    _TMP14 = min(_m0047, _t0047);
    _TMP56 = max(_a0057, _TMP14);
    _TMP210063[0] = _TMP3.xyz - _TMP8.xyz;
    _TMP210063[1] = _TMP4.xyz - _TMP3.xyz;
    _TMP210063[2] = _TMP5.xyz - _TMP4.xyz;
    _TMP210063[3] = _TMP9.xyz - _TMP5.xyz;
    _m0063 = vec3(_TMP4.x < 5.00000000E-01 ? _TMP4.x : (1.00000000E+00 - _TMP4.xyz).x, _TMP4.y < 5.00000000E-01 ? _TMP4.y : (1.00000000E+00 - _TMP4.xyz).y, _TMP4.z < 5.00000000E-01 ? _TMP4.z : (1.00000000E+00 - _TMP4.xyz).z);
    _TMP10 = abs(_TMP210063[1]);
    _TMP11 = abs(_TMP210063[2]);
    _TMP12 = min(_TMP10, _TMP11);
    _TMP13 = min(_m0063, _TMP12);
    _m0063 = _REVERSEAA_SHARPNESS*_TMP13;
    _t0063 = (7.00000000E+00*(_TMP210063[1] + _TMP210063[2]) - 3.00000000E+00*(_TMP210063[0] + _TMP210063[3]))/1.60000000E+01;
    _a0073 = -_m0063;
    _TMP14 = min(_m0063, _t0063);
    _TMP72 = max(_a0073, _TMP14);
    _x0079 = _TMP4.xyz + _fp0025.y*_TMP56 + _fp0025.x*_TMP72;
    _TMP14 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0079);
    _TMP80 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP14);
    _ret_0 = vec4(_TMP80.x, _TMP80.y, _TMP80.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
