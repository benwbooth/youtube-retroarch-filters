// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/glow -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/glow/gauss_vert.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.s0 : TEXUNIT0
//semantic BOOST
//var float2 IN.video_size :  :  : 0 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 0 : 1
//var float2 IN.output_size :  :  : 0 : 0
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 2 : 1
//var float BOOST :  : _BOOST : -1 : 1
//var float2 vertex.pix_no : $vin.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 1 : 1
//var float vertex.one : $vin._vertex1._one : _vertex1._one : 1 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct data {
    vec2 _pix_no;
    float _one;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
};

vec4 _ret_0;
vec3 _TMP3;
vec3 _TMP7;
float _TMP11;
float _TMP10;
float _TMP9;
vec3 _TMP6;
float _TMP14;
float _TMP13;
float _TMP12;
float _TMP5;
vec3 _TMP4;
vec3 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform input _IN1;
data _vertex1;
uniform sampler2D _s01;
vec2 _c0025;
vec3 _wid0027;
vec3 _weights0027;
vec3 _x0039;
vec3 _a0047;
vec3 _TMP54;
vec3 _x0055;
vec3 _wid0065;
vec3 _weights0065;
vec3 _x0077;
vec3 _a0085;
vec3 _TMP92;
vec3 _x0093;
uniform float _BOOST;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _texel;
    float _phase;
    vec2 _tex;
    float _dist1;
    vec3 _scanline;
    vec3 _TMP19;

    _texel = floor(gl_TexCoord[0].xy);
    _phase = gl_TexCoord[0].xy.y - _texel.y;
    _tex = (_texel + 5.00000000E-01)/_IN1._texture_size;
    _TMP0 = texture2D(_s01, _tex);
    _c0025 = _tex + vec2(0.00000000E+00, _vertex1._one);
    _TMP1 = texture2D(_s01, _c0025);
    _dist1 = 1.00000000E+00 - _phase;
    _TMP9 = pow(_TMP0.x, 4.00000000E+00);
    _TMP10 = pow(_TMP0.y, 4.00000000E+00);
    _TMP11 = pow(_TMP0.z, 4.00000000E+00);
    _TMP4 = vec3(_TMP9, _TMP10, _TMP11);
    _wid0027 = 2.00000000E+00 + 2.00000000E+00*_TMP4;
    _TMP5 = abs(_phase);
    _weights0027 = vec3(_TMP5/3.00000012E-01, _TMP5/3.00000012E-01, _TMP5/3.00000012E-01);
    _x0039 = 5.00000000E-01*_wid0027;
    _TMP12 = inversesqrt(_x0039.x);
    _TMP13 = inversesqrt(_x0039.y);
    _TMP14 = inversesqrt(_x0039.z);
    _TMP6 = vec3(_TMP12, _TMP13, _TMP14);
    _a0047 = _weights0027*_TMP6;
    _TMP9 = pow(_a0047.x, _wid0027.x);
    _TMP10 = pow(_a0047.y, _wid0027.y);
    _TMP11 = pow(_a0047.z, _wid0027.z);
    _TMP7 = vec3(_TMP9, _TMP10, _TMP11);
    _x0055 = -_TMP7;
    _TMP9 = pow(2.71828198E+00, _x0055.x);
    _TMP10 = pow(2.71828198E+00, _x0055.y);
    _TMP11 = pow(2.71828198E+00, _x0055.z);
    _TMP54 = vec3(_TMP9, _TMP10, _TMP11);
    _TMP2 = ((2.00000000E+00*_TMP0.xyz)*_TMP54)/(6.00000024E-01 + 2.00000003E-01*_wid0027);
    _TMP9 = pow(_TMP1.x, 4.00000000E+00);
    _TMP10 = pow(_TMP1.y, 4.00000000E+00);
    _TMP11 = pow(_TMP1.z, 4.00000000E+00);
    _TMP4 = vec3(_TMP9, _TMP10, _TMP11);
    _wid0065 = 2.00000000E+00 + 2.00000000E+00*_TMP4;
    _TMP5 = abs(_dist1);
    _weights0065 = vec3(_TMP5/3.00000012E-01, _TMP5/3.00000012E-01, _TMP5/3.00000012E-01);
    _x0077 = 5.00000000E-01*_wid0065;
    _TMP12 = inversesqrt(_x0077.x);
    _TMP13 = inversesqrt(_x0077.y);
    _TMP14 = inversesqrt(_x0077.z);
    _TMP6 = vec3(_TMP12, _TMP13, _TMP14);
    _a0085 = _weights0065*_TMP6;
    _TMP9 = pow(_a0085.x, _wid0065.x);
    _TMP10 = pow(_a0085.y, _wid0065.y);
    _TMP11 = pow(_a0085.z, _wid0065.z);
    _TMP7 = vec3(_TMP9, _TMP10, _TMP11);
    _x0093 = -_TMP7;
    _TMP9 = pow(2.71828198E+00, _x0093.x);
    _TMP10 = pow(2.71828198E+00, _x0093.y);
    _TMP11 = pow(2.71828198E+00, _x0093.z);
    _TMP92 = vec3(_TMP9, _TMP10, _TMP11);
    _TMP3 = ((2.00000000E+00*_TMP1.xyz)*_TMP92)/(6.00000024E-01 + 2.00000003E-01*_wid0065);
    _scanline = _TMP2 + _TMP3;
    _TMP19 = (_BOOST*_scanline)/1.14999998E+00;
    _ret_0 = vec4(_TMP19.x, _TMP19.y, _TMP19.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
