// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/reshade/shaders/LUT -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: reshade/shaders/LUT/LUT.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic LUT_Size
//semantic decal : TEXUNIT0
//semantic SamplerLUT : TEXUNIT1
//semantic modelViewProj
//var float LUT_Size :  : _LUT_Size : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var sampler2D SamplerLUT : TEXUNIT1 : _SamplerLUT 1 : -1 : 1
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

vec4 _TMP5;
float _TMP2;
float _TMP4;
float _TMP1;
float _TMP3;
float _TMP0;
vec4 _imgColor0013;
float _red0013;
float _green0013;
float _blue10013;
float _blue20013;
vec4 _color10013;
vec4 _color20013;
float _x0017;
float _v0019;
float _x0021;
float _a0023;
float _TMP24;
vec2 _c0031;
vec2 _c0033;
vec4 _TMP36;
uniform float _LUT_Size;
uniform sampler2D _decal;
uniform sampler2D _SamplerLUT;

 // main procedure, the original name was main_fragment
void main()
{


    _imgColor0013 = texture2D(_decal, gl_TexCoord[0].xy);
    _red0013 = (_imgColor0013.x*(_LUT_Size - 1.00000000E+00) + 4.99900013E-01)/(_LUT_Size*_LUT_Size);
    _green0013 = (_imgColor0013.y*(_LUT_Size - 1.00000000E+00) + 4.99900013E-01)/_LUT_Size;
    _x0017 = _imgColor0013.z*(_LUT_Size - 1.00000000E+00);
    _TMP0 = floor(_x0017);
    _blue10013 = _TMP0/_LUT_Size + _red0013;
    _v0019 = _imgColor0013.z*(_LUT_Size - 1.00000000E+00);
    _x0021 = -_v0019;
    _TMP3 = floor(_x0021);
    _TMP1 = -_TMP3;
    _blue20013 = _TMP1/_LUT_Size + _red0013;
    _a0023 = (_imgColor0013.z - _blue10013)/(_blue20013 - _blue10013);
    _TMP2 = max(_a0023, 0.00000000E+00);
    _TMP4 = min(3.20000000E+01, _TMP2);
    _TMP24 = max(0.00000000E+00, _TMP4);
    _c0031 = vec2(_blue10013, _green0013);
    _color10013 = texture2D(_SamplerLUT, _c0031);
    _c0033 = vec2(_blue20013, _green0013);
    _color20013 = texture2D(_SamplerLUT, _c0033);
    if (_color10013.z < 1.00000000E+00) { // if begin
        _TMP36 = _color10013 + _TMP24*(_color20013 - _color10013);
        _TMP5 = _TMP36;
    } else {
        _TMP5 = _color10013;
    } // end if
    gl_FragColor = _TMP5;
    return;
} // main end
