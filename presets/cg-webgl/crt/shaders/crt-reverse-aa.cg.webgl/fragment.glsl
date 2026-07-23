// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-reverse-aa.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 :  : 0 : 0
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VOUT.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VOUT.t5 : $vin.TEXCOORD5 :  : 0 : 0
//var float4 VOUT.t6 : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
//var float4 VOUT.t7 : $vin.TEXCOORD7 : TEXCOORD7 : 0 : 1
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
    vec4 _t61;
    vec4 _t71;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP11;
vec3 _TMP17;
float _TMP16;
float _TMP15;
float _TMP14;
vec3 _TMP13;
vec3 _TMP10;
vec3 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
uniform input _IN1;
vec2 _fp0024;
vec3 _B0024;
vec3 _D0024;
vec3 _E0024;
vec3 _F0024;
vec3 _H0024;
vec3 _D00024;
vec3 _F40024;
vec3 _n10024;
vec3 _n20024;
vec3 _s0024;
vec3 _n30024;
vec3 _n40024;
vec3 _aa0024;
vec3 _bb0024;
vec3 _cc0024;
vec3 _dd0024;
vec3 _t0024;
vec3 _m0024;
vec3 _res0024;
vec3 _color0024;
float _ddy0024;
float _v_weight_000024;
vec3 _coords100024;
vec3 _colorNB0024;
float _v_weight_100024;
vec2 _x0026;
vec3 _b0048;
vec3 _b0052;
vec3 _TMP53;
vec3 _a0054;
vec3 _TMP83;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0026 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _fp0024 = fract(_x0026);
    _TMP1 = texture2D(_decal, gl_TexCoord[2].yw);
    _B0024 = vec3(float(_TMP1.x), float(_TMP1.y), float(_TMP1.z));
    _TMP2 = texture2D(_decal, gl_TexCoord[3].xw);
    _D0024 = vec3(float(_TMP2.x), float(_TMP2.y), float(_TMP2.z));
    _TMP3 = texture2D(_decal, gl_TexCoord[3].yw);
    _E0024 = vec3(float(_TMP3.x), float(_TMP3.y), float(_TMP3.z));
    _TMP4 = texture2D(_decal, gl_TexCoord[3].zw);
    _F0024 = vec3(float(_TMP4.x), float(_TMP4.y), float(_TMP4.z));
    _TMP5 = texture2D(_decal, gl_TexCoord[4].yw);
    _H0024 = vec3(float(_TMP5.x), float(_TMP5.y), float(_TMP5.z));
    _TMP7 = texture2D(_decal, gl_TexCoord[6].xz);
    _D00024 = vec3(float(_TMP7.x), float(_TMP7.y), float(_TMP7.z));
    _TMP8 = texture2D(_decal, gl_TexCoord[7].xz);
    _F40024 = vec3(float(_TMP8.x), float(_TMP8.y), float(_TMP8.z));
    _n10024 = vec3(float(_D00024.x), float(_D00024.y), float(_D00024.z));
    _n20024 = vec3(float(_D0024.x), float(_D0024.y), float(_D0024.z));
    _s0024 = vec3(float(_E0024.x), float(_E0024.y), float(_E0024.z));
    _n30024 = vec3(float(_F0024.x), float(_F0024.y), float(_F0024.z));
    _n40024 = vec3(float(_F40024.x), float(_F40024.y), float(_F40024.z));
    _aa0024 = _n20024 - _n10024;
    _bb0024 = _s0024 - _n20024;
    _cc0024 = _n30024 - _s0024;
    _dd0024 = _n40024 - _n30024;
    _t0024 = (7.00000000E+00*(_bb0024 + _cc0024) - 3.00000000E+00*(_aa0024 + _dd0024))/1.60000000E+01;
    _m0024 = vec3(_s0024.x < 5.00000000E-01 ? (2.00000000E+00*_s0024).x : (2.00000000E+00*(1.00000000E+00 - _s0024)).x, _s0024.y < 5.00000000E-01 ? (2.00000000E+00*_s0024).y : (2.00000000E+00*(1.00000000E+00 - _s0024)).y, _s0024.z < 5.00000000E-01 ? (2.00000000E+00*_s0024).z : (2.00000000E+00*(1.00000000E+00 - _s0024)).z);
    _TMP9 = abs(_bb0024);
    _b0048 = 2.00000000E+00*_TMP9 + 9.99999978E-03;
    _m0024 = min(_m0024, _b0048);
    _TMP10 = abs(_cc0024);
    _b0052 = 2.00000000E+00*_TMP10 + 9.99999978E-03;
    _m0024 = min(_m0024, _b0052);
    _a0054 = -_m0024;
    _TMP13 = min(_m0024, _t0024);
    _TMP53 = max(_a0054, _TMP13);
    _res0024 = (2.00000000E+00*_fp0024.x - 1.00000000E+00)*_TMP53 + _s0024;
    _TMP14 = pow(_res0024.x, 2.40000010E+00);
    _TMP15 = pow(_res0024.y, 2.40000010E+00);
    _TMP16 = pow(_res0024.z, 2.40000010E+00);
    _color0024 = vec3(_TMP14, _TMP15, _TMP16);
    _ddy0024 = _fp0024.y - 5.00000000E-01;
    _v_weight_000024 = _ddy0024/6.00000024E-01;
    if (_v_weight_000024 > 1.00000000E+00) { // if begin
        _v_weight_000024 = 1.00000000E+00;
    } // end if
    _v_weight_000024 = 1.00000000E+00 - _v_weight_000024*_v_weight_000024;
    _v_weight_000024 = _v_weight_000024*_v_weight_000024;
    _color0024 = _color0024*vec3(_v_weight_000024, _v_weight_000024, _v_weight_000024);
    if (_ddy0024 > 0.00000000E+00) { // if begin
        _coords100024 = vec3(float(_H0024.x), float(_H0024.y), float(_H0024.z));
        _ddy0024 = 1.00000000E+00 - _ddy0024;
    } else {
        _coords100024 = vec3(float(_B0024.x), float(_B0024.y), float(_B0024.z));
        _ddy0024 = 1.00000000E+00 + _ddy0024;
    } // end if
    _TMP14 = pow(_coords100024.x, 2.40000010E+00);
    _TMP15 = pow(_coords100024.y, 2.40000010E+00);
    _TMP16 = pow(_coords100024.z, 2.40000010E+00);
    _colorNB0024 = vec3(_TMP14, _TMP15, _TMP16);
    _v_weight_100024 = _ddy0024/6.00000024E-01;
    if (_v_weight_100024 > 1.00000000E+00) { // if begin
        _v_weight_100024 = 1.00000000E+00;
    } // end if
    _v_weight_100024 = 1.00000000E+00 - _v_weight_100024*_v_weight_100024;
    _v_weight_100024 = _v_weight_100024*_v_weight_100024;
    _color0024 = _color0024 + _colorNB0024*vec3(_v_weight_100024, _v_weight_100024, _v_weight_100024);
    _color0024 = _color0024*vec3( 1.39999998E+00, 1.39999998E+00, 1.39999998E+00);
    _TMP14 = pow(_color0024.x, 4.54545438E-01);
    _TMP15 = pow(_color0024.y, 4.54545438E-01);
    _TMP16 = pow(_color0024.z, 4.54545438E-01);
    _TMP11 = vec3(_TMP14, _TMP15, _TMP16);
    _TMP17 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _TMP11);
    _TMP83 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP17);
    _ret_0 = vec4(_TMP83.x, _TMP83.y, _TMP83.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
