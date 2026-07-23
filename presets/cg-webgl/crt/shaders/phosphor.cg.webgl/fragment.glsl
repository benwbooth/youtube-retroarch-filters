// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/phosphor.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic INPUT_GAMMA
//semantic OUTPUT_GAMMA
//semantic COLOR_BOOST
//semantic decal
//semantic modelViewProj
//var float INPUT_GAMMA :  : _INPUT_GAMMA : -1 : 1
//var float OUTPUT_GAMMA :  : _OUTPUT_GAMMA : -1 : 1
//var float COLOR_BOOST :  : _COLOR_BOOST : -1 : 1
//var sampler2D decal :  : _decal : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 :  : 0 : 0
//var float2 VOUT.coord : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float2 VOUT.coord_prev : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float2 VOUT.coord_prev_prev : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float2 VOUT.tex_index : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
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
    vec2 _coord1;
    vec2 _coord_prev1;
    vec2 _coord_prev_prev1;
    vec2 _tex_index1;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP4;
vec3 _TMP13;
float _TMP12;
float _TMP11;
float _TMP10;
vec3 _TMP3;
float _TMP9;
float _TMP8;
float _TMP7;
float _TMP6;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
vec3 _color0023;
vec3 _color_prev0023;
vec3 _color_prev_prev0023;
float _pixel_x0023;
vec3 _result0023;
float _c0025;
float _TMP32;
float _x0033;
vec3 _b0039;
vec3 _b0049;
vec3 _b0059;
vec3 _TMP66;
float _a0069;
float _c0069;
float _a0071;
vec3 _TMP76;
float _pixel0077;
float _a0079;
float _c0079;
float _a0081;
vec3 _TMP86;
float _pixel0087;
float _a0089;
float _c0089;
float _a0091;
vec3 _a0105;
vec3 _b0105;
vec3 _TMP112;
uniform float _INPUT_GAMMA;
uniform float _OUTPUT_GAMMA;
uniform float _COLOR_BOOST;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP6 = abs(gl_TexCoord[5].y);
    _TMP7 = fract(_TMP6);
    _TMP8 = abs(1.00000000E+00);
    _c0025 = _TMP7*_TMP8;
    if (gl_TexCoord[5].y < 0.00000000E+00) { // if begin
        _TMP9 = -_c0025;
    } else {
        _TMP9 = _c0025;
    } // end if
    _x0033 = -2.00000003E-01*_TMP9;
    _TMP32 = pow(2.71828198E+00, _x0033);
    _TMP0 = texture2D(_decal, gl_TexCoord[2].xy);
    _b0039 = vec3(_INPUT_GAMMA, _INPUT_GAMMA, _INPUT_GAMMA);
    _TMP10 = pow(_TMP0.x, _b0039.x);
    _TMP11 = pow(_TMP0.y, _b0039.y);
    _TMP12 = pow(_TMP0.z, _b0039.z);
    _color0023 = vec3(_TMP10, _TMP11, _TMP12);
    _TMP1 = texture2D(_decal, gl_TexCoord[3].xy);
    _b0049 = vec3(_INPUT_GAMMA, _INPUT_GAMMA, _INPUT_GAMMA);
    _TMP10 = pow(_TMP1.x, _b0049.x);
    _TMP11 = pow(_TMP1.y, _b0049.y);
    _TMP12 = pow(_TMP1.z, _b0049.z);
    _color_prev0023 = vec3(_TMP10, _TMP11, _TMP12);
    _TMP2 = texture2D(_decal, gl_TexCoord[4].xy);
    _b0059 = vec3(_INPUT_GAMMA, _INPUT_GAMMA, _INPUT_GAMMA);
    _TMP10 = pow(_TMP2.x, _b0059.x);
    _TMP11 = pow(_TMP2.y, _b0059.y);
    _TMP12 = pow(_TMP2.z, _b0059.z);
    _color_prev_prev0023 = vec3(_TMP10, _TMP11, _TMP12);
    _pixel_x0023 = 3.00000000E+00*gl_TexCoord[5].x;
    _a0069 = _pixel_x0023 + 3.00000000E+00;
    _a0071 = _a0069/3.00000000E+00;
    _TMP6 = abs(_a0071);
    _TMP7 = fract(_TMP6);
    _TMP8 = abs(3.00000000E+00);
    _c0069 = _TMP7*_TMP8;
    if (_a0069 < 0.00000000E+00) { // if begin
        _TMP9 = -_c0069;
    } else {
        _TMP9 = _c0069;
    } // end if
    if (_TMP9 >= 2.00000000E+00) { // if begin
        _TMP66 = vec3(_TMP9 - 2.00000000E+00, 0.00000000E+00, 3.00000000E+00 - _TMP9);
    } else {
        if (_TMP9 >= 1.00000000E+00) { // if begin
            _TMP66 = vec3(0.00000000E+00, 2.00000000E+00 - _TMP9, _TMP9 - 1.00000000E+00);
        } else {
            _TMP66 = vec3(1.00000000E+00 - _TMP9, _TMP9, 0.00000000E+00);
        } // end if
    } // end if
    _pixel0077 = _pixel_x0023 - 1.00000000E+00;
    _a0079 = _pixel0077 + 3.00000000E+00;
    _a0081 = _a0079/3.00000000E+00;
    _TMP6 = abs(_a0081);
    _TMP7 = fract(_TMP6);
    _TMP8 = abs(3.00000000E+00);
    _c0079 = _TMP7*_TMP8;
    if (_a0079 < 0.00000000E+00) { // if begin
        _TMP9 = -_c0079;
    } else {
        _TMP9 = _c0079;
    } // end if
    if (_TMP9 >= 2.00000000E+00) { // if begin
        _TMP76 = vec3(_TMP9 - 2.00000000E+00, 0.00000000E+00, 3.00000000E+00 - _TMP9);
    } else {
        if (_TMP9 >= 1.00000000E+00) { // if begin
            _TMP76 = vec3(0.00000000E+00, 2.00000000E+00 - _TMP9, _TMP9 - 1.00000000E+00);
        } else {
            _TMP76 = vec3(1.00000000E+00 - _TMP9, _TMP9, 0.00000000E+00);
        } // end if
    } // end if
    _pixel0087 = _pixel_x0023 - 2.00000000E+00;
    _a0089 = _pixel0087 + 3.00000000E+00;
    _a0091 = _a0089/3.00000000E+00;
    _TMP6 = abs(_a0091);
    _TMP7 = fract(_TMP6);
    _TMP8 = abs(3.00000000E+00);
    _c0089 = _TMP7*_TMP8;
    if (_a0089 < 0.00000000E+00) { // if begin
        _TMP9 = -_c0089;
    } else {
        _TMP9 = _c0089;
    } // end if
    if (_TMP9 >= 2.00000000E+00) { // if begin
        _TMP86 = vec3(_TMP9 - 2.00000000E+00, 0.00000000E+00, 3.00000000E+00 - _TMP9);
    } else {
        if (_TMP9 >= 1.00000000E+00) { // if begin
            _TMP86 = vec3(0.00000000E+00, 2.00000000E+00 - _TMP9, _TMP9 - 1.00000000E+00);
        } else {
            _TMP86 = vec3(1.00000000E+00 - _TMP9, _TMP9, 0.00000000E+00);
        } // end if
    } // end if
    _result0023 = (8.00000012E-01*_color0023)*_TMP66 + (6.00000024E-01*_color_prev0023)*_TMP76 + (3.00000012E-01*_color_prev_prev0023)*_TMP86;
    _TMP10 = pow(_result0023.x, 1.39999998E+00);
    _TMP11 = pow(_result0023.y, 1.39999998E+00);
    _TMP12 = pow(_result0023.z, 1.39999998E+00);
    _TMP3 = vec3(_TMP10, _TMP11, _TMP12);
    _result0023 = 2.29999995E+00*_TMP3;
    _result0023 = _result0023*vec3(_COLOR_BOOST, _COLOR_BOOST, _COLOR_BOOST);
    _a0105 = _TMP32*_result0023;
    _b0105 = vec3(1.00000000E+00/_OUTPUT_GAMMA, 1.00000000E+00/_OUTPUT_GAMMA, 1.00000000E+00/_OUTPUT_GAMMA);
    _TMP10 = pow(_a0105.x, _b0105.x);
    _TMP11 = pow(_a0105.y, _b0105.y);
    _TMP12 = pow(_a0105.z, _b0105.z);
    _TMP4 = vec3(_TMP10, _TMP11, _TMP12);
    _TMP13 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _TMP4);
    _TMP112 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP13);
    _ret_0 = vec4(_TMP112.x, _TMP112.y, _TMP112.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
