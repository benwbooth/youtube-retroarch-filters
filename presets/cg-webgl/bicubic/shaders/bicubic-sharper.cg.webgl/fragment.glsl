// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/bicubic/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: bicubic/shaders/bicubic-sharper.cg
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

vec3 _TMP3;
vec3 _TMP2;
vec3 _TMP1;
vec3 _TMP0;
vec3 _TMP10;
vec3 _TMP9;
vec3 _TMP8;
vec4 _TMP14;
float _TMP13;
float _TMP12;
uniform input _IN1;
vec2 _stepxy0021;
vec2 _pos0021;
vec2 _f0021;
vec4 _linetaps0021;
vec4 _columntaps0021;
vec2 _xystart0021;
vec4 _xpos0021;
vec4 _final0021;
vec3 _TMP190021;
vec2 _x0023;
float _x0025;
float _TMP26;
float _ax0027;
float _x0027;
float _TMP30;
float _ax0031;
float _x0031;
float _TMP34;
float _ax0035;
float _TMP38;
float _ax0039;
float _x0039;
float _x0043;
float _TMP44;
float _ax0045;
float _x0045;
float _TMP48;
float _ax0049;
float _x0049;
float _TMP52;
float _ax0053;
float _TMP56;
float _ax0057;
float _x0057;
vec2 _c0065;
vec2 _c0069;
vec2 _c0073;
vec2 _c0077;
float _ypos0079;
vec2 _c0083;
vec2 _c0087;
vec2 _c0091;
vec2 _c0095;
float _ypos0097;
vec2 _c0101;
vec2 _c0105;
vec2 _c0109;
vec2 _c0113;
float _ypos0115;
vec2 _c0119;
vec2 _c0123;
vec2 _c0127;
vec2 _c0131;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _stepxy0021 = vec2(1.00000000E+00/_IN1._texture_size1.x, 1.00000000E+00/_IN1._texture_size1.y);
    _pos0021 = gl_TexCoord[0].xy + _stepxy0021*5.00000000E-01;
    _x0023 = _pos0021/_stepxy0021;
    _f0021 = fract(_x0023);
    _x0025 = 1.00000000E+00 - _f0021.x;
    _x0027 = _x0025 - 2.00000000E+00;
    _ax0027 = abs(_x0027);
    if (_ax0027 < 1.00000000E+00) { // if begin
        _TMP12 = _x0027*_x0027;
        _TMP26 = (_TMP12*(7.50000000E+00*_ax0027 + -1.35000000E+01) + 6.00000000E+00)/6.00000000E+00;
    } else {
        if (_ax0027 >= 1.00000000E+00 && _ax0027 < 2.00000000E+00) { // if begin
            _TMP13 = _x0027*_x0027;
            _TMP26 = (_TMP13*(-4.50000000E+00*_ax0027 + 2.25000000E+01) + -3.60000000E+01*_ax0027 + 1.80000000E+01)/6.00000000E+00;
        } else {
            _TMP26 = 0.00000000E+00;
        } // end if
    } // end if
    _x0031 = _x0025 - 1.00000000E+00;
    _ax0031 = abs(_x0031);
    if (_ax0031 < 1.00000000E+00) { // if begin
        _TMP12 = _x0031*_x0031;
        _TMP30 = (_TMP12*(7.50000000E+00*_ax0031 + -1.35000000E+01) + 6.00000000E+00)/6.00000000E+00;
    } else {
        if (_ax0031 >= 1.00000000E+00 && _ax0031 < 2.00000000E+00) { // if begin
            _TMP13 = _x0031*_x0031;
            _TMP30 = (_TMP13*(-4.50000000E+00*_ax0031 + 2.25000000E+01) + -3.60000000E+01*_ax0031 + 1.80000000E+01)/6.00000000E+00;
        } else {
            _TMP30 = 0.00000000E+00;
        } // end if
    } // end if
    _ax0035 = abs(_x0025);
    if (_ax0035 < 1.00000000E+00) { // if begin
        _TMP12 = _x0025*_x0025;
        _TMP34 = (_TMP12*(7.50000000E+00*_ax0035 + -1.35000000E+01) + 6.00000000E+00)/6.00000000E+00;
    } else {
        if (_ax0035 >= 1.00000000E+00 && _ax0035 < 2.00000000E+00) { // if begin
            _TMP13 = _x0025*_x0025;
            _TMP34 = (_TMP13*(-4.50000000E+00*_ax0035 + 2.25000000E+01) + -3.60000000E+01*_ax0035 + 1.80000000E+01)/6.00000000E+00;
        } else {
            _TMP34 = 0.00000000E+00;
        } // end if
    } // end if
    _x0039 = _x0025 + 1.00000000E+00;
    _ax0039 = abs(_x0039);
    if (_ax0039 < 1.00000000E+00) { // if begin
        _TMP12 = _x0039*_x0039;
        _TMP38 = (_TMP12*(7.50000000E+00*_ax0039 + -1.35000000E+01) + 6.00000000E+00)/6.00000000E+00;
    } else {
        if (_ax0039 >= 1.00000000E+00 && _ax0039 < 2.00000000E+00) { // if begin
            _TMP13 = _x0039*_x0039;
            _TMP38 = (_TMP13*(-4.50000000E+00*_ax0039 + 2.25000000E+01) + -3.60000000E+01*_ax0039 + 1.80000000E+01)/6.00000000E+00;
        } else {
            _TMP38 = 0.00000000E+00;
        } // end if
    } // end if
    _linetaps0021 = vec4(_TMP26, _TMP30, _TMP34, _TMP38);
    _x0043 = 1.00000000E+00 - _f0021.y;
    _x0045 = _x0043 - 2.00000000E+00;
    _ax0045 = abs(_x0045);
    if (_ax0045 < 1.00000000E+00) { // if begin
        _TMP12 = _x0045*_x0045;
        _TMP44 = (_TMP12*(7.50000000E+00*_ax0045 + -1.35000000E+01) + 6.00000000E+00)/6.00000000E+00;
    } else {
        if (_ax0045 >= 1.00000000E+00 && _ax0045 < 2.00000000E+00) { // if begin
            _TMP13 = _x0045*_x0045;
            _TMP44 = (_TMP13*(-4.50000000E+00*_ax0045 + 2.25000000E+01) + -3.60000000E+01*_ax0045 + 1.80000000E+01)/6.00000000E+00;
        } else {
            _TMP44 = 0.00000000E+00;
        } // end if
    } // end if
    _x0049 = _x0043 - 1.00000000E+00;
    _ax0049 = abs(_x0049);
    if (_ax0049 < 1.00000000E+00) { // if begin
        _TMP12 = _x0049*_x0049;
        _TMP48 = (_TMP12*(7.50000000E+00*_ax0049 + -1.35000000E+01) + 6.00000000E+00)/6.00000000E+00;
    } else {
        if (_ax0049 >= 1.00000000E+00 && _ax0049 < 2.00000000E+00) { // if begin
            _TMP13 = _x0049*_x0049;
            _TMP48 = (_TMP13*(-4.50000000E+00*_ax0049 + 2.25000000E+01) + -3.60000000E+01*_ax0049 + 1.80000000E+01)/6.00000000E+00;
        } else {
            _TMP48 = 0.00000000E+00;
        } // end if
    } // end if
    _ax0053 = abs(_x0043);
    if (_ax0053 < 1.00000000E+00) { // if begin
        _TMP12 = _x0043*_x0043;
        _TMP52 = (_TMP12*(7.50000000E+00*_ax0053 + -1.35000000E+01) + 6.00000000E+00)/6.00000000E+00;
    } else {
        if (_ax0053 >= 1.00000000E+00 && _ax0053 < 2.00000000E+00) { // if begin
            _TMP13 = _x0043*_x0043;
            _TMP52 = (_TMP13*(-4.50000000E+00*_ax0053 + 2.25000000E+01) + -3.60000000E+01*_ax0053 + 1.80000000E+01)/6.00000000E+00;
        } else {
            _TMP52 = 0.00000000E+00;
        } // end if
    } // end if
    _x0057 = _x0043 + 1.00000000E+00;
    _ax0057 = abs(_x0057);
    if (_ax0057 < 1.00000000E+00) { // if begin
        _TMP12 = _x0057*_x0057;
        _TMP56 = (_TMP12*(7.50000000E+00*_ax0057 + -1.35000000E+01) + 6.00000000E+00)/6.00000000E+00;
    } else {
        if (_ax0057 >= 1.00000000E+00 && _ax0057 < 2.00000000E+00) { // if begin
            _TMP13 = _x0057*_x0057;
            _TMP56 = (_TMP13*(-4.50000000E+00*_ax0057 + 2.25000000E+01) + -3.60000000E+01*_ax0057 + 1.80000000E+01)/6.00000000E+00;
        } else {
            _TMP56 = 0.00000000E+00;
        } // end if
    } // end if
    _columntaps0021 = vec4(_TMP44, _TMP48, _TMP52, _TMP56);
    _linetaps0021 = _linetaps0021/(_linetaps0021.x + _linetaps0021.y + _linetaps0021.z + _linetaps0021.w);
    _columntaps0021 = _columntaps0021/(_columntaps0021.x + _columntaps0021.y + _columntaps0021.z + _columntaps0021.w);
    _xystart0021 = (-1.50000000E+00 - _f0021)*_stepxy0021 + _pos0021;
    _xpos0021 = vec4(_xystart0021.x, _xystart0021.x + _stepxy0021.x, _xystart0021.x + _stepxy0021.x*2.00000000E+00, _xystart0021.x + _stepxy0021.x*3.00000000E+00);
    _c0065 = vec2(_xpos0021.x, _xystart0021.y);
    _TMP14 = texture2D(_decal, _c0065);
    _TMP8 = _TMP14.xyz;
    _c0069 = vec2(_xpos0021.y, _xystart0021.y);
    _TMP14 = texture2D(_decal, _c0069);
    _TMP9 = _TMP14.xyz;
    _c0073 = vec2(_xpos0021.z, _xystart0021.y);
    _TMP14 = texture2D(_decal, _c0073);
    _TMP10 = _TMP14.xyz;
    _c0077 = vec2(_xpos0021.w, _xystart0021.y);
    _TMP14 = texture2D(_decal, _c0077);
    _TMP0 = _TMP8*_linetaps0021.x + _TMP9*_linetaps0021.y + _TMP10*_linetaps0021.z + _TMP14.xyz*_linetaps0021.w;
    _ypos0079 = _xystart0021.y + _stepxy0021.y;
    _c0083 = vec2(_xpos0021.x, _ypos0079);
    _TMP14 = texture2D(_decal, _c0083);
    _TMP8 = _TMP14.xyz;
    _c0087 = vec2(_xpos0021.y, _ypos0079);
    _TMP14 = texture2D(_decal, _c0087);
    _TMP9 = _TMP14.xyz;
    _c0091 = vec2(_xpos0021.z, _ypos0079);
    _TMP14 = texture2D(_decal, _c0091);
    _TMP10 = _TMP14.xyz;
    _c0095 = vec2(_xpos0021.w, _ypos0079);
    _TMP14 = texture2D(_decal, _c0095);
    _TMP1 = _TMP8*_linetaps0021.x + _TMP9*_linetaps0021.y + _TMP10*_linetaps0021.z + _TMP14.xyz*_linetaps0021.w;
    _ypos0097 = _xystart0021.y + _stepxy0021.y*2.00000000E+00;
    _c0101 = vec2(_xpos0021.x, _ypos0097);
    _TMP14 = texture2D(_decal, _c0101);
    _TMP8 = _TMP14.xyz;
    _c0105 = vec2(_xpos0021.y, _ypos0097);
    _TMP14 = texture2D(_decal, _c0105);
    _TMP9 = _TMP14.xyz;
    _c0109 = vec2(_xpos0021.z, _ypos0097);
    _TMP14 = texture2D(_decal, _c0109);
    _TMP10 = _TMP14.xyz;
    _c0113 = vec2(_xpos0021.w, _ypos0097);
    _TMP14 = texture2D(_decal, _c0113);
    _TMP2 = _TMP8*_linetaps0021.x + _TMP9*_linetaps0021.y + _TMP10*_linetaps0021.z + _TMP14.xyz*_linetaps0021.w;
    _ypos0115 = _xystart0021.y + _stepxy0021.y*3.00000000E+00;
    _c0119 = vec2(_xpos0021.x, _ypos0115);
    _TMP14 = texture2D(_decal, _c0119);
    _TMP8 = _TMP14.xyz;
    _c0123 = vec2(_xpos0021.y, _ypos0115);
    _TMP14 = texture2D(_decal, _c0123);
    _TMP9 = _TMP14.xyz;
    _c0127 = vec2(_xpos0021.z, _ypos0115);
    _TMP14 = texture2D(_decal, _c0127);
    _TMP10 = _TMP14.xyz;
    _c0131 = vec2(_xpos0021.w, _ypos0115);
    _TMP14 = texture2D(_decal, _c0131);
    _TMP3 = _TMP8*_linetaps0021.x + _TMP9*_linetaps0021.y + _TMP10*_linetaps0021.z + _TMP14.xyz*_linetaps0021.w;
    _TMP190021 = _TMP0*_columntaps0021.x + _TMP1*_columntaps0021.y + _TMP2*_columntaps0021.z + _TMP3*_columntaps0021.w;
    _final0021 = vec4(_TMP190021.x, _TMP190021.y, _TMP190021.z, 1.00000000E+00);
    gl_FragColor = _final0021;
    return;
} // main end
