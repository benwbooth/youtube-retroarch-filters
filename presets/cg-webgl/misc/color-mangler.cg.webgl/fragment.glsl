// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/misc -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: misc/color-mangler.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic display_gamma
//semantic target_gamma
//semantic sat
//semantic lum
//semantic cntrst
//semantic blr
//semantic blg
//semantic blb
//semantic r
//semantic g
//semantic b
//semantic rg
//semantic rb
//semantic gr
//semantic gb
//semantic br
//semantic bg
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float display_gamma :  : _display_gamma : -1 : 1
//var float target_gamma :  : _target_gamma : -1 : 1
//var float sat :  : _sat : -1 : 1
//var float lum :  : _lum : -1 : 1
//var float cntrst :  : _cntrst : -1 : 1
//var float blr :  : _blr : -1 : 1
//var float blg :  : _blg : -1 : 1
//var float blb :  : _blb : -1 : 1
//var float r :  : _r : -1 : 1
//var float g :  : _g : -1 : 1
//var float b :  : _b : -1 : 1
//var float rg :  : _rg : -1 : 1
//var float rb :  : _rb : -1 : 1
//var float gr :  : _gr : -1 : 1
//var float gb :  : _gb : -1 : 1
//var float br :  : _br : -1 : 1
//var float bg :  : _bg : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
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
    vec4 _Color;
};

float _TMP5;
float _TMP4;
float _TMP3;
float _TMP2;
vec4 _TMP6;
vec4 _TMP1;
vec4 _TMP0;
vec4 _TMP30;
vec4 _screen0031;
vec4 _TMP290031[4];
vec4 _TMP280031[4];
vec4 _b0035;
float _t0045;
vec4 _C0047[4];
vec4 _x0049;
vec4 _TMP50;
vec4 _r0057;
vec4 _b0067;
vec4 _TMP76;
vec4 _TMP77;
vec4 _TMP78;
uniform float _display_gamma;
uniform float _target_gamma;
uniform float _sat;
uniform float _lum;
uniform float _cntrst;
uniform float _blr;
uniform float _blg;
uniform float _blb;
uniform float _r;
uniform float _g;
uniform float _b;
uniform float _rg;
uniform float _rb;
uniform float _gr;
uniform float _gb;
uniform float _br;
uniform float _bg;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _b0035 = vec4(_target_gamma, _target_gamma, _target_gamma, _target_gamma);
    _TMP2 = pow(_TMP0.x, _b0035.x);
    _TMP3 = pow(_TMP0.y, _b0035.y);
    _TMP4 = pow(_TMP0.z, _b0035.z);
    _TMP5 = pow(_TMP0.w, _b0035.w);
    _TMP1 = vec4(_TMP2, _TMP3, _TMP4, _TMP5);
    _t0045 = 1.00000000E+00 - _cntrst;
    _screen0031 = _TMP1.xyzw + _t0045*(vec4( 5.00000000E-01, 5.00000000E-01, 5.00000000E-01, 5.00000000E-01) - _TMP1.xyzw);
    _TMP290031[0] = vec4(_r, _gr, _br, _blr);
    _TMP290031[1] = vec4(_rg, _g, _bg, _blg);
    _TMP290031[2] = vec4(_rb, _gb, _b, _blb);
    _TMP280031[0] = vec4((1.00000000E+00 - _sat)*3.08600008E-01 + _sat, (1.00000000E+00 - _sat)*6.09399974E-01, (1.00000000E+00 - _sat)*8.20000023E-02, 0.00000000E+00);
    _TMP280031[1] = vec4((1.00000000E+00 - _sat)*3.08600008E-01, (1.00000000E+00 - _sat)*6.09399974E-01 + _sat, (1.00000000E+00 - _sat)*8.20000023E-02, 0.00000000E+00);
    _TMP280031[2] = vec4((1.00000000E+00 - _sat)*3.08600008E-01, (1.00000000E+00 - _sat)*6.09399974E-01, (1.00000000E+00 - _sat)*8.20000023E-02 + _sat, 0.00000000E+00);
    _TMP76.x = _TMP290031[0].w;
    _TMP76.y = _TMP290031[0].w;
    _TMP76.z = _TMP290031[0].w;
    _TMP76.w = _TMP290031[0].w;
    _C0047[0] = _TMP290031[0].x*_TMP280031[0] + _TMP290031[0].y*_TMP280031[1] + _TMP290031[0].z*_TMP280031[2] + _TMP76;
    _TMP77.x = _TMP290031[1].w;
    _TMP77.y = _TMP290031[1].w;
    _TMP77.z = _TMP290031[1].w;
    _TMP77.w = _TMP290031[1].w;
    _C0047[1] = _TMP290031[1].x*_TMP280031[0] + _TMP290031[1].y*_TMP280031[1] + _TMP290031[1].z*_TMP280031[2] + _TMP77;
    _TMP78.x = _TMP290031[2].w;
    _TMP78.y = _TMP290031[2].w;
    _TMP78.z = _TMP290031[2].w;
    _TMP78.w = _TMP290031[2].w;
    _C0047[2] = _TMP290031[2].x*_TMP280031[0] + _TMP290031[2].y*_TMP280031[1] + _TMP290031[2].z*_TMP280031[2] + _TMP78;
    _x0049 = _screen0031*_lum;
    _TMP6 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0049);
    _TMP50 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP6);
    _r0057.x = dot(_C0047[0], _TMP50);
    _r0057.y = dot(_C0047[1], _TMP50);
    _r0057.z = dot(_C0047[2], _TMP50);
    _r0057.w = dot(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _TMP50);
    _b0067 = vec4(1.00000000E+00/_display_gamma, 1.00000000E+00/_display_gamma, 1.00000000E+00/_display_gamma, 1.00000000E+00/_display_gamma);
    _TMP2 = pow(_r0057.x, _b0067.x);
    _TMP3 = pow(_r0057.y, _b0067.y);
    _TMP4 = pow(_r0057.z, _b0067.z);
    _TMP5 = pow(_r0057.w, _b0067.w);
    _TMP30 = vec4(_TMP2, _TMP3, _TMP4, _TMP5);
    gl_FragColor = _TMP30;
    return;
} // main end
