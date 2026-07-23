// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/gb-palette -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/gb-palette/gb-palette.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic COLOR_PALETTE : TEXUNIT1
//semantic modelViewProj
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var sampler2D COLOR_PALETTE : TEXUNIT1 : _COLOR_PALETTE 1 : -1 : 1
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

vec4 _ret_0;
float _TMP4;
vec4 _TMP2;
float _TMP3;
float _TMP6;
float _TMP7;
float _TMP5;
float _TMP1;
vec4 _TMP0;
vec4 _out_color0015;
vec2 _palette_coordinate0015;
float _a0019;
vec2 _c0021;
float _a0023;
float _x0027;
uniform sampler2D _decal;
uniform sampler2D _COLOR_PALETTE;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _out_color0015 = vec4(float(_TMP0.x), float(_TMP0.y), float(_TMP0.z), float(_TMP0.w));
    _a0019 = 1.00000000E+00 - _out_color0015.x;
    _TMP5 = abs(float(_a0019));
    _TMP1 = float(_TMP5);
    _palette_coordinate0015 = vec2(5.00000000E-01, _TMP1*7.50000000E-01 + 1.25000000E-01);
    _c0021 = vec2(float(_palette_coordinate0015.x), float(_palette_coordinate0015.y));
    _TMP2 = texture2D(_COLOR_PALETTE, _c0021);
    _a0023 = 1.00000000E+00 - _out_color0015.x;
    _TMP5 = abs(float(_a0023));
    _TMP3 = float(_TMP5);
    _x0027 = -_TMP3;
    _TMP7 = floor(float(_x0027));
    _TMP6 = float(_TMP7);
    _TMP4 = -_TMP6;
    _out_color0015 = vec4(float(_TMP2.x), float(_TMP2.y), float(_TMP2.z), _TMP4);
    _ret_0 = vec4(float(_out_color0015.x), float(_out_color0015.y), float(_out_color0015.z), float(_out_color0015.w));
    gl_FragColor = _ret_0;
    return;
} // main end
