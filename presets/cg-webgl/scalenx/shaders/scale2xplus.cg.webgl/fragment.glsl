// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalenx/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalenx/shaders/scale2xplus.cg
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
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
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
    vec4 _Color;
};

vec4 _ret_0;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform input _IN1;
vec2 _fp0011;
vec3 _E00011;
vec3 _E10011;
vec3 _E20011;
vec3 _E30011;
vec3 _TMP90011;
vec2 _x0013;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0013 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _fp0011 = fract(_x0013);
    _TMP0 = texture2D(_decal, gl_TexCoord[1].xy);
    _TMP1 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP2 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP3 = texture2D(_decal, gl_TexCoord[2].xy);
    _TMP4 = texture2D(_decal, gl_TexCoord[2].zw);
    _E00011 = vec3(_TMP1.x == _TMP0.x && _TMP0.x != _TMP4.x && _TMP1.x != _TMP3.x ? _TMP1.x : _TMP2.x, _TMP1.y == _TMP0.y && _TMP0.y != _TMP4.y && _TMP1.y != _TMP3.y ? _TMP1.y : _TMP2.y, _TMP1.z == _TMP0.z && _TMP0.z != _TMP4.z && _TMP1.z != _TMP3.z ? _TMP1.z : _TMP2.z);
    _E10011 = vec3(_TMP0.x == _TMP3.x && _TMP0.x != _TMP4.x && _TMP1.x != _TMP3.x ? _TMP3.x : _TMP2.x, _TMP0.y == _TMP3.y && _TMP0.y != _TMP4.y && _TMP1.y != _TMP3.y ? _TMP3.y : _TMP2.y, _TMP0.z == _TMP3.z && _TMP0.z != _TMP4.z && _TMP1.z != _TMP3.z ? _TMP3.z : _TMP2.z);
    _E20011 = vec3(_TMP1.x == _TMP4.x && _TMP0.x != _TMP4.x && _TMP1.x != _TMP3.x ? _TMP1.x : _TMP2.x, _TMP1.y == _TMP4.y && _TMP0.y != _TMP4.y && _TMP1.y != _TMP3.y ? _TMP1.y : _TMP2.y, _TMP1.z == _TMP4.z && _TMP0.z != _TMP4.z && _TMP1.z != _TMP3.z ? _TMP1.z : _TMP2.z);
    _E30011 = vec3(_TMP4.x == _TMP3.x && _TMP0.x != _TMP4.x && _TMP1.x != _TMP3.x ? _TMP3.x : _TMP2.x, _TMP4.y == _TMP3.y && _TMP0.y != _TMP4.y && _TMP1.y != _TMP3.y ? _TMP3.y : _TMP2.y, _TMP4.z == _TMP3.z && _TMP0.z != _TMP4.z && _TMP1.z != _TMP3.z ? _TMP3.z : _TMP2.z);
    _TMP90011 = (_E30011*_fp0011.x + _E20011*(1.00000000E+00 - _fp0011.x))*_fp0011.y + (_E10011*_fp0011.x + _E00011*(1.00000000E+00 - _fp0011.x))*(1.00000000E+00 - _fp0011.y);
    _ret_0 = vec4(_TMP90011.x, _TMP90011.y, _TMP90011.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
