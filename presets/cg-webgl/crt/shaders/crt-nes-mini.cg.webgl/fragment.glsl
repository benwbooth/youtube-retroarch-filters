// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-nes-mini.cg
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
    vec2 _texCoord;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP4;
float _TMP3;
float _TMP2;
float _TMP1;
vec4 _TMP0;
uniform input _IN1;
vec3 _pixelHigh0011;
vec3 _pixelLow0011;
float _selectHigh0011;
float _selectLow0011;
vec3 _pixelColor0011;
float _a0015;
float _c0015;
float _a0017;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _pixelHigh0011 = (1.20000005E+00 - 2.00000003E-01*_TMP0.xyz)*_TMP0.xyz;
    _pixelLow0011 = (8.50000024E-01 + 1.00000001E-01*_TMP0.xyz)*_TMP0.xyz;
    _a0015 = gl_TexCoord[0].y*2.00000000E+00*_IN1._texture_size1.y;
    _a0017 = _a0015/2.00000000E+00;
    _TMP1 = abs(_a0017);
    _TMP2 = fract(_TMP1);
    _TMP3 = abs(2.00000000E+00);
    _c0015 = _TMP2*_TMP3;
    if (_a0015 < 0.00000000E+00) { // if begin
        _TMP4 = -_c0015;
    } else {
        _TMP4 = _c0015;
    } // end if
    _selectHigh0011 = float((_TMP4 >= 1.00000000E+00));
    _selectLow0011 = 1.00000000E+00 - _selectHigh0011;
    _pixelColor0011 = _selectLow0011*_pixelLow0011 + _selectHigh0011*_pixelHigh0011;
    _ret_0 = vec4(_pixelColor0011.x, _pixelColor0011.y, _pixelColor0011.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
