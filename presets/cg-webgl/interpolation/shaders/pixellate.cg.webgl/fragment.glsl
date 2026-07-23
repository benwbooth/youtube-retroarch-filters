// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/interpolation/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: interpolation/shaders/pixellate.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size1 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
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
vec2 _TMP11;
vec4 _TMP9;
vec2 _TMP8;
vec4 _TMP7;
vec2 _TMP6;
vec4 _TMP5;
vec2 _TMP4;
vec4 _TMP3;
vec2 _TMP2;
float _TMP1;
float _TMP0;
uniform input _IN1;
vec2 _texelSize0018;
vec2 _range0018;
float _left0018;
float _top0018;
float _right0018;
float _bottom0018;
float _totalArea0018;
vec3 _averageColor0018;
float _a0020;
float _a0022;
vec2 _x0024;
vec2 _c0026;
vec2 _x0028;
vec2 _c0030;
vec2 _x0032;
vec2 _c0034;
vec2 _x0036;
vec2 _c0038;
vec2 _TMP39;
vec2 _a0040;
vec2 _x0042;
vec2 _TMP43;
vec2 _b0044;
vec2 _x0044;
vec2 _a0044;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _texelSize0018 = 1.00000000E+00/_IN1._texture_size1;
    _a0020 = _IN1._video_size1.x/(_IN1._output_size1.x*_IN1._texture_size1.x);
    _TMP0 = abs(_a0020);
    _a0022 = _IN1._video_size1.y/(_IN1._output_size1.y*_IN1._texture_size1.y);
    _TMP1 = abs(_a0022);
    _range0018 = vec2(_TMP0, _TMP1);
    _range0018 = (_range0018/2.00000000E+00)*9.99000013E-01;
    _left0018 = gl_TexCoord[0].x - _range0018.x;
    _top0018 = gl_TexCoord[0].y + _range0018.y;
    _right0018 = gl_TexCoord[0].x + _range0018.x;
    _bottom0018 = gl_TexCoord[0].y - _range0018.y;
    _x0024 = vec2(_left0018, _top0018)/_texelSize0018;
    _TMP2 = floor(_x0024);
    _c0026 = (_TMP2 + 5.00000000E-01)*_texelSize0018;
    _TMP3 = texture2D(_decal, _c0026);
    _x0028 = vec2(_right0018, _bottom0018)/_texelSize0018;
    _TMP4 = floor(_x0028);
    _c0030 = (_TMP4 + 5.00000000E-01)*_texelSize0018;
    _TMP5 = texture2D(_decal, _c0030);
    _x0032 = vec2(_left0018, _bottom0018)/_texelSize0018;
    _TMP6 = floor(_x0032);
    _c0034 = (_TMP6 + 5.00000000E-01)*_texelSize0018;
    _TMP7 = texture2D(_decal, _c0034);
    _x0036 = vec2(_right0018, _top0018)/_texelSize0018;
    _TMP8 = floor(_x0036);
    _c0038 = (_TMP8 + 5.00000000E-01)*_texelSize0018;
    _TMP9 = texture2D(_decal, _c0038);
    _a0040 = gl_TexCoord[0].xy/_texelSize0018;
    _x0042 = _a0040 + 5.00000000E-01;
    _TMP39 = floor(_x0042);
    _x0044 = _TMP39*_texelSize0018;
    _a0044 = vec2(_left0018, _bottom0018);
    _b0044 = vec2(_right0018, _top0018);
    _TMP11 = min(_b0044, _x0044);
    _TMP43 = max(_a0044, _TMP11);
    _totalArea0018 = 4.00000000E+00*_range0018.x*_range0018.y;
    _averageColor0018 = (((_TMP43.x - _left0018)*(_top0018 - _TMP43.y))/_totalArea0018)*_TMP3.xyz;
    _averageColor0018 = _averageColor0018 + (((_right0018 - _TMP43.x)*(_TMP43.y - _bottom0018))/_totalArea0018)*_TMP5.xyz;
    _averageColor0018 = _averageColor0018 + (((_TMP43.x - _left0018)*(_TMP43.y - _bottom0018))/_totalArea0018)*_TMP7.xyz;
    _averageColor0018 = _averageColor0018 + (((_right0018 - _TMP43.x)*(_top0018 - _TMP43.y))/_totalArea0018)*_TMP9.xyz;
    _ret_0 = vec4(_averageColor0018.x, _averageColor0018.y, _averageColor0018.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
