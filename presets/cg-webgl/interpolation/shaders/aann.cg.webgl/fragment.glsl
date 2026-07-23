// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/interpolation/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: interpolation/shaders/aann.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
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
    vec2 _video_size;
    vec2 _texture_size1;
    vec2 _output_size1;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size2;
    vec2 _output_size2;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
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

vec3 _TMP8;
float _TMP12;
float _TMP11;
float _TMP10;
float _TMP9;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform input _IN1;
vec4 _a0019;
vec4 _b0019;
vec4 _c0019;
vec4 _d0019;
vec4 _gammaLQVresult0019;
vec4 _LQVresult0019;
vec4 _c10019;
vec3 _TMP20;
float _minfull0021;
float _maxfull0021;
float _realfull0021;
bool _TMP22;
vec3 _TMP25;
float _minfull0026;
float _maxfull0026;
float _realfull0026;
bool _TMP27;
vec2 _c0031;
vec2 _c0045;
vec2 _c0059;
vec2 _c0073;
float _f0097;
vec4 _n0099;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP22 = true;
    _minfull0021 = ((gl_TexCoord[0].x*_IN1._output_size1.x - 5.00000000E-01)/_IN1._output_size1.x)*_IN1._texture_size1.x;
    _maxfull0021 = ((gl_TexCoord[0].x*_IN1._output_size1.x + 5.00000000E-01)/_IN1._output_size1.x)*_IN1._texture_size1.x;
    _realfull0021 = floor(_maxfull0021);
    if (_minfull0021 > _realfull0021) { // if begin
        _TMP20 = vec3(1.00000000E+00, (_realfull0021 + 5.00000000E-01)/_IN1._texture_size1.x, (_realfull0021 + 5.00000000E-01)/_IN1._texture_size1.x);
        _TMP22 = false;
    } // end if
    if (_TMP22) { // if begin
        _TMP20 = vec3((_maxfull0021 - _realfull0021)/(_maxfull0021 - _minfull0021), (_realfull0021 - 5.00000000E-01)/_IN1._texture_size1.x, (_realfull0021 + 5.00000000E-01)/_IN1._texture_size1.x);
    } // end if
    _TMP27 = true;
    _minfull0026 = ((gl_TexCoord[0].y*_IN1._output_size1.y - 5.00000000E-01)/_IN1._output_size1.y)*_IN1._texture_size1.y;
    _maxfull0026 = ((gl_TexCoord[0].y*_IN1._output_size1.y + 5.00000000E-01)/_IN1._output_size1.y)*_IN1._texture_size1.y;
    _realfull0026 = floor(_maxfull0026);
    if (_minfull0026 > _realfull0026) { // if begin
        _TMP25 = vec3(1.00000000E+00, (_realfull0026 + 5.00000000E-01)/_IN1._texture_size1.y, (_realfull0026 + 5.00000000E-01)/_IN1._texture_size1.y);
        _TMP27 = false;
    } // end if
    if (_TMP27) { // if begin
        _TMP25 = vec3((_maxfull0026 - _realfull0026)/(_maxfull0026 - _minfull0026), (_realfull0026 - 5.00000000E-01)/_IN1._texture_size1.y, (_realfull0026 + 5.00000000E-01)/_IN1._texture_size1.y);
    } // end if
    _c0031 = vec2(_TMP20.y, _TMP25.y);
    _TMP0 = texture2D(_decal, _c0031);
    _TMP9 = pow(_TMP0.x, 2.09999990E+00);
    _TMP10 = pow(_TMP0.y, 2.09999990E+00);
    _TMP11 = pow(_TMP0.z, 2.09999990E+00);
    _TMP12 = pow(_TMP0.w, 2.09999990E+00);
    _TMP1 = vec4(_TMP9, _TMP10, _TMP11, _TMP12);
    _a0019 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, (_TMP1.x + _TMP1.y + _TMP1.z)/3.00000000E+00);
    _c0045 = vec2(_TMP20.z, _TMP25.y);
    _TMP2 = texture2D(_decal, _c0045);
    _TMP9 = pow(_TMP2.x, 2.09999990E+00);
    _TMP10 = pow(_TMP2.y, 2.09999990E+00);
    _TMP11 = pow(_TMP2.z, 2.09999990E+00);
    _TMP12 = pow(_TMP2.w, 2.09999990E+00);
    _TMP3 = vec4(_TMP9, _TMP10, _TMP11, _TMP12);
    _b0019 = vec4(_TMP3.x, _TMP3.y, _TMP3.z, (_TMP3.x + _TMP3.y + _TMP3.z)/3.00000000E+00);
    _c0059 = vec2(_TMP20.y, _TMP25.z);
    _TMP4 = texture2D(_decal, _c0059);
    _TMP9 = pow(_TMP4.x, 2.09999990E+00);
    _TMP10 = pow(_TMP4.y, 2.09999990E+00);
    _TMP11 = pow(_TMP4.z, 2.09999990E+00);
    _TMP12 = pow(_TMP4.w, 2.09999990E+00);
    _TMP5 = vec4(_TMP9, _TMP10, _TMP11, _TMP12);
    _c0019 = vec4(_TMP5.x, _TMP5.y, _TMP5.z, (_TMP5.x + _TMP5.y + _TMP5.z)/3.00000000E+00);
    _c0073 = vec2(_TMP20.z, _TMP25.z);
    _TMP6 = texture2D(_decal, _c0073);
    _TMP9 = pow(_TMP6.x, 2.09999990E+00);
    _TMP10 = pow(_TMP6.y, 2.09999990E+00);
    _TMP11 = pow(_TMP6.z, 2.09999990E+00);
    _TMP12 = pow(_TMP6.w, 2.09999990E+00);
    _TMP7 = vec4(_TMP9, _TMP10, _TMP11, _TMP12);
    _d0019 = vec4(_TMP7.x, _TMP7.y, _TMP7.z, (_TMP7.x + _TMP7.y + _TMP7.z)/3.00000000E+00);
    _a0019.w = pow(_a0019.w, 3.33333343E-01);
    _b0019.w = pow(_b0019.w, 3.33333343E-01);
    _c0019.w = pow(_c0019.w, 3.33333343E-01);
    _d0019.w = pow(_d0019.w, 3.33333343E-01);
    _gammaLQVresult0019 = ((1.00000000E+00 - _TMP20.x)*(1.00000000E+00 - _TMP25.x))*_a0019 + (_TMP20.x*(1.00000000E+00 - _TMP25.x))*_b0019 + ((1.00000000E+00 - _TMP20.x)*_TMP25.x)*_c0019 + (_TMP20.x*_TMP25.x)*_d0019;
    _LQVresult0019.w = pow(_gammaLQVresult0019.w, 3.00000000E+00);
    _f0097 = (_LQVresult0019.w/(_gammaLQVresult0019.x + _gammaLQVresult0019.y + _gammaLQVresult0019.z))*3.00000000E+00;
    _TMP8 = _gammaLQVresult0019.xyz*_f0097;
    _n0099 = vec4(_TMP8.x, _TMP8.y, _TMP8.z, 1.00000000E+00);
    _TMP9 = pow(_n0099.x, 4.76190507E-01);
    _TMP10 = pow(_n0099.y, 4.76190507E-01);
    _TMP11 = pow(_n0099.z, 4.76190507E-01);
    _TMP12 = pow(_n0099.w, 4.76190507E-01);
    _c10019 = vec4(_TMP9, _TMP10, _TMP11, _TMP12);
    gl_FragColor = _c10019;
    return;
} // main end
