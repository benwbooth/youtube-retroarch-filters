// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/ntsc/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: ntsc/shaders/ntsc-gauss-pass.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic NTSC_CRT_GAMMA
//semantic NTSC_DISPLAY_GAMMA
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float NTSC_CRT_GAMMA :  : _NTSC_CRT_GAMMA : -1 : 1
//var float NTSC_DISPLAY_GAMMA :  : _NTSC_DISPLAY_GAMMA : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VOUT.pix_no : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float2 VOUT.one : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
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
    vec2 _pix_no1;
    vec2 _one1;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP11;
float _TMP14;
float _TMP13;
float _TMP12;
float _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
vec3 _frame00023;
vec3 _frame10023;
vec3 _frame20023;
vec3 _frame30023;
vec3 _frame40023;
float _offset_dist0023;
float _dist00023;
float _dist10023;
float _dist30023;
float _dist40023;
vec3 _scanline0023;
vec3 _gamma_mod0023;
vec2 _c0025;
vec3 _b0027;
vec2 _c0035;
vec3 _b0037;
vec3 _b0047;
vec2 _c0055;
vec3 _b0057;
vec2 _c0065;
vec3 _b0067;
float _TMP76;
float _x0077;
float _TMP80;
float _x0081;
float _TMP84;
float _x0085;
float _TMP88;
float _x0089;
float _TMP92;
float _x0093;
vec3 _a0097;
uniform sampler2D _decal;
uniform float _NTSC_CRT_GAMMA;
uniform float _NTSC_DISPLAY_GAMMA;

 // main procedure, the original name was main_fragment
void main()
{


    _c0025 = gl_TexCoord[0].xy + vec2(0.00000000E+00, -2.00000000E+00*gl_TexCoord[2].y);
    _TMP0 = texture2D(_decal, _c0025);
    _b0027 = vec3(_NTSC_CRT_GAMMA, _NTSC_CRT_GAMMA, _NTSC_CRT_GAMMA);
    _TMP12 = pow(_TMP0.x, _b0027.x);
    _TMP13 = pow(_TMP0.y, _b0027.y);
    _TMP14 = pow(_TMP0.z, _b0027.z);
    _frame00023 = vec3(_TMP12, _TMP13, _TMP14);
    _c0035 = gl_TexCoord[0].xy + vec2(0.00000000E+00, -gl_TexCoord[2].y);
    _TMP1 = texture2D(_decal, _c0035);
    _b0037 = vec3(_NTSC_CRT_GAMMA, _NTSC_CRT_GAMMA, _NTSC_CRT_GAMMA);
    _TMP12 = pow(_TMP1.x, _b0037.x);
    _TMP13 = pow(_TMP1.y, _b0037.y);
    _TMP14 = pow(_TMP1.z, _b0037.z);
    _frame10023 = vec3(_TMP12, _TMP13, _TMP14);
    _TMP2 = texture2D(_decal, gl_TexCoord[0].xy);
    _b0047 = vec3(_NTSC_CRT_GAMMA, _NTSC_CRT_GAMMA, _NTSC_CRT_GAMMA);
    _TMP12 = pow(_TMP2.x, _b0047.x);
    _TMP13 = pow(_TMP2.y, _b0047.y);
    _TMP14 = pow(_TMP2.z, _b0047.z);
    _frame20023 = vec3(_TMP12, _TMP13, _TMP14);
    _c0055 = gl_TexCoord[0].xy + vec2(0.00000000E+00, gl_TexCoord[2].y);
    _TMP3 = texture2D(_decal, _c0055);
    _b0057 = vec3(_NTSC_CRT_GAMMA, _NTSC_CRT_GAMMA, _NTSC_CRT_GAMMA);
    _TMP12 = pow(_TMP3.x, _b0057.x);
    _TMP13 = pow(_TMP3.y, _b0057.y);
    _TMP14 = pow(_TMP3.z, _b0057.z);
    _frame30023 = vec3(_TMP12, _TMP13, _TMP14);
    _c0065 = gl_TexCoord[0].xy + vec2(0.00000000E+00, 2.00000000E+00*gl_TexCoord[2].y);
    _TMP4 = texture2D(_decal, _c0065);
    _b0067 = vec3(_NTSC_CRT_GAMMA, _NTSC_CRT_GAMMA, _NTSC_CRT_GAMMA);
    _TMP12 = pow(_TMP4.x, _b0067.x);
    _TMP13 = pow(_TMP4.y, _b0067.y);
    _TMP14 = pow(_TMP4.z, _b0067.z);
    _frame40023 = vec3(_TMP12, _TMP13, _TMP14);
    _TMP5 = fract(gl_TexCoord[1].y);
    _offset_dist0023 = _TMP5 - 5.00000000E-01;
    _dist00023 = 2.00000000E+00 + _offset_dist0023;
    _dist10023 = 1.00000000E+00 + _offset_dist0023;
    _dist30023 = -1.00000000E+00 + _offset_dist0023;
    _dist40023 = -2.00000000E+00 + _offset_dist0023;
    _x0077 = -5.00000000E+00*_dist00023*_dist00023;
    _TMP76 = pow(2.71828198E+00, _x0077);
    _scanline0023 = _frame00023*_TMP76;
    _x0081 = -5.00000000E+00*_dist10023*_dist10023;
    _TMP80 = pow(2.71828198E+00, _x0081);
    _scanline0023 = _scanline0023 + _frame10023*_TMP80;
    _x0085 = -5.00000000E+00*_offset_dist0023*_offset_dist0023;
    _TMP84 = pow(2.71828198E+00, _x0085);
    _scanline0023 = _scanline0023 + _frame20023*_TMP84;
    _x0089 = -5.00000000E+00*_dist30023*_dist30023;
    _TMP88 = pow(2.71828198E+00, _x0089);
    _scanline0023 = _scanline0023 + _frame30023*_TMP88;
    _x0093 = -5.00000000E+00*_dist40023*_dist40023;
    _TMP92 = pow(2.71828198E+00, _x0093);
    _scanline0023 = _scanline0023 + _frame40023*_TMP92;
    _gamma_mod0023 = vec3(1.00000000E+00/_NTSC_DISPLAY_GAMMA, 1.00000000E+00/_NTSC_DISPLAY_GAMMA, 1.00000000E+00/_NTSC_DISPLAY_GAMMA);
    _a0097 = vec3( 1.14999998E+00, 1.14999998E+00, 1.14999998E+00)*_scanline0023;
    _TMP12 = pow(_a0097.x, _gamma_mod0023.x);
    _TMP13 = pow(_a0097.y, _gamma_mod0023.y);
    _TMP14 = pow(_a0097.z, _gamma_mod0023.z);
    _TMP11 = vec3(_TMP12, _TMP13, _TMP14);
    _ret_0 = vec4(_TMP11.x, _TMP11.y, _TMP11.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
