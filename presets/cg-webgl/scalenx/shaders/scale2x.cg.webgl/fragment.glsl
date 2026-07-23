// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalenx/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalenx/shaders/scale2x.cg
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
vec3 _TMP11;
vec3 _TMP14;
vec3 _TMP16;
vec3 _TMP15;
vec3 _TMP10;
vec3 _TMP9;
vec3 _TMP8;
vec3 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec2 _TMP1;
uniform input _IN1;
vec2 _fp0023;
vec2 _x0025;
vec2 _x0027;
bool _TMP38;
bvec3 _a0041;
bool _TMP42;
bvec3 _a0045;
bool _TMP46;
bvec3 _a0049;
bool _TMP50;
bvec3 _a0053;
bool _TMP54;
bvec3 _a0057;
bool _TMP58;
bvec3 _a0061;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0025 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _TMP1 = fract(_x0025);
    _x0027 = 2.00000000E+00*_TMP1;
    _fp0023 = floor(_x0027);
    _TMP2 = texture2D(_decal, gl_TexCoord[1].xy);
    _TMP3 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP4 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP5 = texture2D(_decal, gl_TexCoord[2].xy);
    _TMP6 = texture2D(_decal, gl_TexCoord[2].zw);
    _a0041 = bvec3(_TMP2.x == _TMP3.x, _TMP2.y == _TMP3.y, _TMP2.z == _TMP3.z);
    _TMP38 = _a0041.x && _a0041.y && _a0041.z;
    if (_TMP38) { // if begin
        _TMP7 = _TMP2.xyz;
    } else {
        _TMP7 = _TMP4.xyz;
    } // end if
    _a0045 = bvec3(_TMP2.x == _TMP5.x, _TMP2.y == _TMP5.y, _TMP2.z == _TMP5.z);
    _TMP42 = _a0045.x && _a0045.y && _a0045.z;
    if (_TMP42) { // if begin
        _TMP8 = _TMP2.xyz;
    } else {
        _TMP8 = _TMP4.xyz;
    } // end if
    _a0049 = bvec3(_TMP6.x == _TMP3.x, _TMP6.y == _TMP3.y, _TMP6.z == _TMP3.z);
    _TMP46 = _a0049.x && _a0049.y && _a0049.z;
    if (_TMP46) { // if begin
        _TMP9 = _TMP6.xyz;
    } else {
        _TMP9 = _TMP4.xyz;
    } // end if
    _a0053 = bvec3(_TMP6.x == _TMP5.x, _TMP6.y == _TMP5.y, _TMP6.z == _TMP5.z);
    _TMP50 = _a0053.x && _a0053.y && _a0053.z;
    if (_TMP50) { // if begin
        _TMP10 = _TMP6.xyz;
    } else {
        _TMP10 = _TMP4.xyz;
    } // end if
    _a0057 = bvec3(_TMP2.x != _TMP6.x, _TMP2.y != _TMP6.y, _TMP2.z != _TMP6.z);
    _TMP54 = _a0057.x || _a0057.y || _a0057.z;
    _a0061 = bvec3(_TMP3.x != _TMP5.x, _TMP3.y != _TMP5.y, _TMP3.z != _TMP5.z);
    _TMP58 = _a0061.x || _a0061.y || _a0061.z;
    if (_TMP54 && _TMP58) { // if begin
        if (_fp0023.y == 0.00000000E+00) { // if begin
            if (_fp0023.x == 0.00000000E+00) { // if begin
                _TMP15 = _TMP7;
            } else {
                _TMP15 = _TMP8;
            } // end if
            _TMP14 = _TMP15;
        } else {
            if (_fp0023.x == 0.00000000E+00) { // if begin
                _TMP16 = _TMP9;
            } else {
                _TMP16 = _TMP10;
            } // end if
            _TMP14 = _TMP16;
        } // end if
        _TMP11 = _TMP14;
    } else {
        _TMP11 = _TMP4.xyz;
    } // end if
    _ret_0 = vec4(_TMP11.x, _TMP11.y, _TMP11.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
