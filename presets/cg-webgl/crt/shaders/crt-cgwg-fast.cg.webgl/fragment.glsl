// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-cgwg-fast.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic CRTCGWG_GAMMA
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size1 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float CRTCGWG_GAMMA :  : _CRTCGWG_GAMMA : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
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
    vec2 _texCoord1;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP21;
float _TMP28;
float _TMP27;
float _TMP26;
float _TMP20;
float _TMP35;
float _TMP34;
float _TMP33;
float _TMP32;
vec3 _TMP16;
vec3 _TMP15;
float _TMP31;
float _TMP30;
float _TMP29;
vec3 _TMP14;
vec3 _TMP13;
vec3 _TMP36;
float _TMP10;
vec4 _TMP9;
vec4 _TMP8;
float _TMP25;
float _TMP24;
float _TMP23;
float _TMP22;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform input _IN1;
vec2 _delta0046;
vec2 _c010046;
vec2 _c210046;
vec2 _c310046;
vec2 _c020046;
vec2 _c120046;
vec2 _c220046;
vec2 _c320046;
float _mod_factor0046;
vec2 _ratio_scale0046;
vec2 _uv_ratio0046;
vec4 _coeffs0046;
vec3 _weights0046;
vec3 _weights20046;
vec3 _col0046;
vec3 _col20046;
vec3 _wid0046;
vec3 _wid20046;
vec3 _sqrt10046;
vec3 _sqrt20046;
vec3 _pow_mul10046;
vec3 _pow_mul20046;
vec3 _div10046;
vec3 _div20046;
vec3 _pow10046;
vec3 _pow20046;
vec3 _multi0046;
vec3 _mcol0046;
vec4 _x0066;
vec4 _x0076;
vec3 _r0088;
vec3 _TMP91;
vec3 _r0098;
vec3 _TMP101;
vec3 _b0124;
vec3 _b0132;
vec3 _x0140;
vec3 _x0148;
vec3 _TMP171;
vec3 _TMP181;
float _c0192;
float _a0194;
vec3 _a0204;
uniform sampler2D _decal;
uniform float _CRTCGWG_GAMMA;

 // main procedure, the original name was main_fragment
void main()
{


    _delta0046 = 1.00000000E+00/_IN1._texture_size1;
    _c010046 = gl_TexCoord[0].xy + vec2(-_delta0046.x, 0.00000000E+00);
    _c210046 = gl_TexCoord[0].xy + vec2(_delta0046.x, 0.00000000E+00);
    _c310046 = gl_TexCoord[0].xy + vec2(2.00000000E+00*_delta0046.x, 0.00000000E+00);
    _c020046 = gl_TexCoord[0].xy + vec2(-_delta0046.x, _delta0046.y);
    _c120046 = gl_TexCoord[0].xy + vec2(0.00000000E+00, _delta0046.y);
    _c220046 = gl_TexCoord[0].xy + vec2(_delta0046.x, _delta0046.y);
    _c320046 = gl_TexCoord[0].xy + vec2(2.00000000E+00*_delta0046.x, _delta0046.y);
    _mod_factor0046 = (gl_TexCoord[0].x*_IN1._output_size1.x*_IN1._texture_size1.x)/_IN1._video_size1.x;
    _ratio_scale0046 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _uv_ratio0046 = fract(_ratio_scale0046);
    _TMP0 = texture2D(_decal, _c010046);
    _TMP1 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP2 = texture2D(_decal, _c210046);
    _TMP3 = texture2D(_decal, _c310046);
    _TMP4 = texture2D(_decal, _c020046);
    _TMP5 = texture2D(_decal, _c120046);
    _TMP6 = texture2D(_decal, _c220046);
    _TMP7 = texture2D(_decal, _c320046);
    _coeffs0046 = vec4(1.00000000E+00 + _uv_ratio0046.x, _uv_ratio0046.x, 1.00000000E+00 - _uv_ratio0046.x, 2.00000000E+00 - _uv_ratio0046.x) + 4.99999989E-03;
    _x0066 = 3.14159274E+00*_coeffs0046;
    _TMP22 = sin(_x0066.x);
    _TMP23 = sin(_x0066.y);
    _TMP24 = sin(_x0066.z);
    _TMP25 = sin(_x0066.w);
    _TMP8 = vec4(_TMP22, _TMP23, _TMP24, _TMP25);
    _x0076 = 1.57079637E+00*_coeffs0046;
    _TMP22 = sin(_x0076.x);
    _TMP23 = sin(_x0076.y);
    _TMP24 = sin(_x0076.z);
    _TMP25 = sin(_x0076.w);
    _TMP9 = vec4(_TMP22, _TMP23, _TMP24, _TMP25);
    _coeffs0046 = (_TMP8*_TMP9)/(_coeffs0046*_coeffs0046);
    _TMP10 = dot(_coeffs0046, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _coeffs0046 = _coeffs0046/_TMP10;
    _weights0046 = vec3(3.32999992E+00*_uv_ratio0046.y, 3.32999992E+00*_uv_ratio0046.y, 3.32999992E+00*_uv_ratio0046.y);
    _weights20046 = vec3(_uv_ratio0046.y*-3.32999992E+00 + 3.32999992E+00, _uv_ratio0046.y*-3.32999992E+00 + 3.32999992E+00, _uv_ratio0046.y*-3.32999992E+00 + 3.32999992E+00);
    _r0088 = _coeffs0046.x*_TMP0.xyz;
    _r0088 = _r0088 + _coeffs0046.y*_TMP1.xyz;
    _r0088 = _r0088 + _coeffs0046.z*_TMP2.xyz;
    _r0088 = _r0088 + _coeffs0046.w*_TMP3.xyz;
    _TMP36 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _r0088);
    _TMP91 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP36);
    _r0098 = _coeffs0046.x*_TMP4.xyz;
    _r0098 = _r0098 + _coeffs0046.y*_TMP5.xyz;
    _r0098 = _r0098 + _coeffs0046.z*_TMP6.xyz;
    _r0098 = _r0098 + _coeffs0046.w*_TMP7.xyz;
    _TMP36 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _r0098);
    _TMP101 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP36);
    _TMP26 = pow(_TMP91.x, 4.00000000E+00);
    _TMP27 = pow(_TMP91.y, 4.00000000E+00);
    _TMP28 = pow(_TMP91.z, 4.00000000E+00);
    _TMP13 = vec3(_TMP26, _TMP27, _TMP28);
    _wid0046 = 2.00000000E+00*_TMP13 + 2.00000000E+00;
    _TMP26 = pow(_TMP101.x, 4.00000000E+00);
    _TMP27 = pow(_TMP101.y, 4.00000000E+00);
    _TMP28 = pow(_TMP101.z, 4.00000000E+00);
    _TMP14 = vec3(_TMP26, _TMP27, _TMP28);
    _wid20046 = 2.00000000E+00*_TMP14 + 2.00000000E+00;
    _b0124 = vec3(_CRTCGWG_GAMMA, _CRTCGWG_GAMMA, _CRTCGWG_GAMMA);
    _TMP26 = pow(_TMP91.x, _b0124.x);
    _TMP27 = pow(_TMP91.y, _b0124.y);
    _TMP28 = pow(_TMP91.z, _b0124.z);
    _col0046 = vec3(_TMP26, _TMP27, _TMP28);
    _b0132 = vec3(_CRTCGWG_GAMMA, _CRTCGWG_GAMMA, _CRTCGWG_GAMMA);
    _TMP26 = pow(_TMP101.x, _b0132.x);
    _TMP27 = pow(_TMP101.y, _b0132.y);
    _TMP28 = pow(_TMP101.z, _b0132.z);
    _col20046 = vec3(_TMP26, _TMP27, _TMP28);
    _x0140 = 5.00000000E-01*_wid0046;
    _TMP29 = inversesqrt(_x0140.x);
    _TMP30 = inversesqrt(_x0140.y);
    _TMP31 = inversesqrt(_x0140.z);
    _sqrt10046 = vec3(_TMP29, _TMP30, _TMP31);
    _x0148 = 5.00000000E-01*_wid20046;
    _TMP29 = inversesqrt(_x0148.x);
    _TMP30 = inversesqrt(_x0148.y);
    _TMP31 = inversesqrt(_x0148.z);
    _sqrt20046 = vec3(_TMP29, _TMP30, _TMP31);
    _pow_mul10046 = _weights0046*_sqrt10046;
    _pow_mul20046 = _weights20046*_sqrt20046;
    _div10046 = 1.31999999E-01*_wid0046 + 3.91999990E-01;
    _div20046 = 1.31999999E-01*_wid20046 + 3.91999990E-01;
    _TMP26 = pow(_pow_mul10046.x, _wid0046.x);
    _TMP27 = pow(_pow_mul10046.y, _wid0046.y);
    _TMP28 = pow(_pow_mul10046.z, _wid0046.z);
    _TMP15 = vec3(_TMP26, _TMP27, _TMP28);
    _pow10046 = -_TMP15;
    _TMP26 = pow(_pow_mul20046.x, _wid20046.x);
    _TMP27 = pow(_pow_mul20046.y, _wid20046.y);
    _TMP28 = pow(_pow_mul20046.z, _wid20046.z);
    _TMP16 = vec3(_TMP26, _TMP27, _TMP28);
    _pow20046 = -_TMP16;
    _TMP26 = pow(2.71828198E+00, _pow10046.x);
    _TMP27 = pow(2.71828198E+00, _pow10046.y);
    _TMP28 = pow(2.71828198E+00, _pow10046.z);
    _TMP171 = vec3(_TMP26, _TMP27, _TMP28);
    _weights0046 = _TMP171/_div10046;
    _TMP26 = pow(2.71828198E+00, _pow20046.x);
    _TMP27 = pow(2.71828198E+00, _pow20046.y);
    _TMP28 = pow(2.71828198E+00, _pow20046.z);
    _TMP181 = vec3(_TMP26, _TMP27, _TMP28);
    _weights20046 = _TMP181/_div20046;
    _multi0046 = _col0046*_weights0046 + _col20046*_weights20046;
    _a0194 = _mod_factor0046/2.00000000E+00;
    _TMP32 = abs(_a0194);
    _TMP33 = fract(_TMP32);
    _TMP34 = abs(2.00000000E+00);
    _c0192 = _TMP33*_TMP34;
    if (_mod_factor0046 < 0.00000000E+00) { // if begin
        _TMP35 = -_c0192;
    } else {
        _TMP35 = _c0192;
    } // end if
    _TMP20 = floor(_TMP35);
    _mcol0046 = vec3( 1.00000000E+00, 6.99999988E-01, 1.00000000E+00) + _TMP20*vec3( -3.00000012E-01, 3.00000012E-01, -3.00000012E-01);
    _a0204 = _mcol0046*_multi0046;
    _TMP26 = pow(_a0204.x, 4.54544991E-01);
    _TMP27 = pow(_a0204.y, 4.54544991E-01);
    _TMP28 = pow(_a0204.z, 4.54544991E-01);
    _TMP21 = vec3(_TMP26, _TMP27, _TMP28);
    _ret_0 = vec4(_TMP21.x, _TMP21.y, _TMP21.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
