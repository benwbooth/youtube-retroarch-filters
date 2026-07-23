// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/reshade/shaders/LUT -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: reshade/shaders/LUT/multiLUT.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic LUT_selector_param
//semantic decal : TEXUNIT0
//semantic SamplerLUT1 : TEXUNIT1
//semantic SamplerLUT2 : TEXUNIT2
//semantic modelViewProj
//var float LUT_selector_param :  : _LUT_selector_param : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var sampler2D SamplerLUT1 : TEXUNIT1 : _SamplerLUT1 1 : -1 : 1
//var sampler2D SamplerLUT2 : TEXUNIT2 : _SamplerLUT2 2 : -1 : 1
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

vec4 _TMP8;
float _TMP5;
float _TMP7;
float _TMP4;
float _TMP6;
float _TMP3;
float _TMP2;
float _TMP1;
float _TMP0;
int _LUT_selector0019;
vec4 _imgColor0019;
vec4 _color20019;
float _mixer0019;
float _red0019;
float _green0019;
float _blue10019;
float _blue20019;
vec4 _color10019;
float _x0023;
float _v0025;
float _x0027;
float _a0029;
float _TMP30;
vec2 _c0037;
vec2 _c0039;
float _x0041;
float _v0043;
float _x0045;
float _a0047;
float _TMP48;
vec2 _c0055;
vec2 _c0057;
vec4 _TMP60;
uniform float _LUT_selector_param;
uniform sampler2D _decal;
uniform sampler2D _SamplerLUT1;
uniform sampler2D _SamplerLUT2;

 // main procedure, the original name was main_fragment
void main()
{


    _LUT_selector0019 = int(_LUT_selector_param);
    _imgColor0019 = texture2D(_decal, gl_TexCoord[0].xy);
    _color20019 = vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _mixer0019 = 0.00000000E+00;
    if (_LUT_selector0019 == 1) { // if begin
        _red0019 = (_imgColor0019.x*6.30000000E+01 + 4.99900013E-01)/4.09600000E+03;
        _green0019 = (_imgColor0019.y*6.30000000E+01 + 4.99900013E-01)/6.40000000E+01;
        _x0023 = _imgColor0019.z*6.30000000E+01;
        _TMP0 = floor(_x0023);
        _blue10019 = _TMP0/6.40000000E+01 + _red0019;
        _v0025 = _imgColor0019.z*6.30000000E+01;
        _x0027 = -_v0025;
        _TMP6 = floor(_x0027);
        _TMP1 = -_TMP6;
        _blue20019 = _TMP1/6.40000000E+01 + _red0019;
        _a0029 = (_imgColor0019.z - _blue10019)/(_blue20019 - _blue10019);
        _TMP2 = max(_a0029, 0.00000000E+00);
        _TMP7 = min(3.20000000E+01, _TMP2);
        _TMP30 = max(0.00000000E+00, _TMP7);
        _mixer0019 = _TMP30;
        _c0037 = vec2(_blue10019, _green0019);
        _color10019 = texture2D(_SamplerLUT1, _c0037);
        _c0039 = vec2(_blue20019, _green0019);
        _color20019 = texture2D(_SamplerLUT1, _c0039);
    } // end if
    if (_LUT_selector0019 == 2) { // if begin
        _red0019 = (_imgColor0019.x*6.30000000E+01 + 4.99900013E-01)/4.09600000E+03;
        _green0019 = (_imgColor0019.y*6.30000000E+01 + 4.99900013E-01)/6.40000000E+01;
        _x0041 = _imgColor0019.z*6.30000000E+01;
        _TMP3 = floor(_x0041);
        _blue10019 = _TMP3/6.40000000E+01 + _red0019;
        _v0043 = _imgColor0019.z*6.30000000E+01;
        _x0045 = -_v0043;
        _TMP6 = floor(_x0045);
        _TMP4 = -_TMP6;
        _blue20019 = _TMP4/6.40000000E+01 + _red0019;
        _a0047 = (_imgColor0019.z - _blue10019)/(_blue20019 - _blue10019);
        _TMP5 = max(_a0047, 0.00000000E+00);
        _TMP7 = min(3.20000000E+01, _TMP5);
        _TMP48 = max(0.00000000E+00, _TMP7);
        _mixer0019 = _TMP48;
        _c0055 = vec2(_blue10019, _green0019);
        _color10019 = texture2D(_SamplerLUT2, _c0055);
        _c0057 = vec2(_blue20019, _green0019);
        _color20019 = texture2D(_SamplerLUT2, _c0057);
    } // end if
    if (_color10019.z < 1.00000000E+00) { // if begin
        _TMP60 = _color10019 + _mixer0019*(_color20019 - _color10019);
        _TMP8 = _TMP60;
    } else {
        _TMP8 = _color10019;
    } // end if
    gl_FragColor = _TMP8;
    return;
} // main end
