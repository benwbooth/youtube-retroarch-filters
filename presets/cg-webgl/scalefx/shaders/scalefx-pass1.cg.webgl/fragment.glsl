// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalefx/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalefx/shaders/scalefx-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//semantic SFX_CLR
//semantic SFX_SAA
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float SFX_CLR :  : _SFX_CLR : -1 : 1
//var float SFX_SAA :  : _SFX_SAA : -1 : 1
//var float2 VAR.texCoord : $vin.TEXCOORD0 :  : 0 : 0
//var float4 VAR.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VAR.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VAR.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VAR.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
};

struct out_vertex {
    vec2 _texCoord;
    vec4 _t1;
    vec4 _t2;
    vec4 _t3;
    vec4 _Color;
};

float _TMP4;
float _TMP1;
float _TMP5;
float _TMP3;
float _TMP2;
float _TMP0;
uniform sampler2D _decal1;
float _diff0028;
vec2 _a0028;
float _wght10028;
vec2 _b0028;
float _a0030;
float _TMP35;
float _x0036;
float _diff0042;
vec2 _a0042;
float _wght10042;
vec2 _b0042;
float _a0044;
float _TMP49;
float _x0050;
float _diff0056;
vec2 _a0056;
float _wght10056;
vec2 _b0056;
float _a0058;
float _TMP63;
float _x0064;
float _diff0070;
vec2 _a0070;
float _wght10070;
vec2 _b0070;
float _a0072;
float _TMP77;
float _x0078;
uniform float _SFX_CLR;
uniform float _SFX_SAA;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _A;
    vec4 _B;
    vec4 _D;
    vec4 _E;
    vec4 _F;
    vec4 _G;
    vec4 _H;
    vec4 _I;
    vec4 _res;

    _A = texture2D(_decal1, gl_TexCoord[1].xw);
    _B = texture2D(_decal1, gl_TexCoord[1].yw);
    _D = texture2D(_decal1, gl_TexCoord[2].xw);
    _E = texture2D(_decal1, gl_TexCoord[2].yw);
    _F = texture2D(_decal1, gl_TexCoord[2].zw);
    _G = texture2D(_decal1, gl_TexCoord[3].xw);
    _H = texture2D(_decal1, gl_TexCoord[3].yw);
    _I = texture2D(_decal1, gl_TexCoord[3].zw);
    _a0028 = vec2(_D.w, _E.y);
    _b0028 = vec2(_A.w, _D.y);
    _diff0028 = _a0028.x - _a0028.y;
    _a0030 = _SFX_CLR - _D.z;
    _TMP0 = max(_a0030, 0.00000000E+00);
    _wght10028 = _TMP0/_SFX_CLR;
    _TMP2 = min(_a0028.x, _b0028.x);
    _TMP3 = min(_a0028.y, _b0028.y);
    if (_TMP2 + _a0028.x > _TMP3 + _a0028.y) { // if begin
        _TMP1 = _diff0028;
    } else {
        _TMP1 = -_diff0028;
    } // end if
    _x0036 = (1.00000000E+00 - _D.z) + _TMP1;
    _TMP5 = min(1.00000000E+00, _x0036);
    _TMP35 = max(0.00000000E+00, _TMP5);
    if (bool(_SFX_SAA) || 2.00000000E+00*_D.z < _a0028.x + _a0028.y) { // if begin
        _TMP4 = _wght10028*_TMP35*_a0028.x*_a0028.y;
    } else {
        _TMP4 = 0.00000000E+00;
    } // end if
    _res.x = _TMP4;
    _a0042 = vec2(_E.w, _E.y);
    _b0042 = vec2(_B.w, _F.y);
    _diff0042 = _a0042.x - _a0042.y;
    _a0044 = _SFX_CLR - _F.x;
    _TMP0 = max(_a0044, 0.00000000E+00);
    _wght10042 = _TMP0/_SFX_CLR;
    _TMP2 = min(_a0042.x, _b0042.x);
    _TMP3 = min(_a0042.y, _b0042.y);
    if (_TMP2 + _a0042.x > _TMP3 + _a0042.y) { // if begin
        _TMP1 = _diff0042;
    } else {
        _TMP1 = -_diff0042;
    } // end if
    _x0050 = (1.00000000E+00 - _F.x) + _TMP1;
    _TMP5 = min(1.00000000E+00, _x0050);
    _TMP49 = max(0.00000000E+00, _TMP5);
    if (bool(_SFX_SAA) || 2.00000000E+00*_F.x < _a0042.x + _a0042.y) { // if begin
        _TMP4 = _wght10042*_TMP49*_a0042.x*_a0042.y;
    } else {
        _TMP4 = 0.00000000E+00;
    } // end if
    _res.y = _TMP4;
    _a0056 = vec2(_E.w, _H.y);
    _b0056 = vec2(_H.w, _I.y);
    _diff0056 = _a0056.x - _a0056.y;
    _a0058 = _SFX_CLR - _H.z;
    _TMP0 = max(_a0058, 0.00000000E+00);
    _wght10056 = _TMP0/_SFX_CLR;
    _TMP2 = min(_a0056.x, _b0056.x);
    _TMP3 = min(_a0056.y, _b0056.y);
    if (_TMP2 + _a0056.x > _TMP3 + _a0056.y) { // if begin
        _TMP1 = _diff0056;
    } else {
        _TMP1 = -_diff0056;
    } // end if
    _x0064 = (1.00000000E+00 - _H.z) + _TMP1;
    _TMP5 = min(1.00000000E+00, _x0064);
    _TMP63 = max(0.00000000E+00, _TMP5);
    if (bool(_SFX_SAA) || 2.00000000E+00*_H.z < _a0056.x + _a0056.y) { // if begin
        _TMP4 = _wght10056*_TMP63*_a0056.x*_a0056.y;
    } else {
        _TMP4 = 0.00000000E+00;
    } // end if
    _res.z = _TMP4;
    _a0070 = vec2(_D.w, _H.y);
    _b0070 = vec2(_G.w, _G.y);
    _diff0070 = _a0070.x - _a0070.y;
    _a0072 = _SFX_CLR - _H.x;
    _TMP0 = max(_a0072, 0.00000000E+00);
    _wght10070 = _TMP0/_SFX_CLR;
    _TMP2 = min(_a0070.x, _b0070.x);
    _TMP3 = min(_a0070.y, _b0070.y);
    if (_TMP2 + _a0070.x > _TMP3 + _a0070.y) { // if begin
        _TMP1 = _diff0070;
    } else {
        _TMP1 = -_diff0070;
    } // end if
    _x0078 = (1.00000000E+00 - _H.x) + _TMP1;
    _TMP5 = min(1.00000000E+00, _x0078);
    _TMP77 = max(0.00000000E+00, _TMP5);
    if (bool(_SFX_SAA) || 2.00000000E+00*_H.x < _a0070.x + _a0070.y) { // if begin
        _TMP4 = _wght10070*_TMP77*_a0070.x*_a0070.y;
    } else {
        _TMP4 = 0.00000000E+00;
    } // end if
    _res.w = _TMP4;
    gl_FragColor = _res;
    return;
} // main end
