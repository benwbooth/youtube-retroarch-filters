// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/windowed/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: windowed/shaders/lanczos12.cg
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
    vec2 _texCoord1;
    vec4 _Color;
};

vec4 _ret_0;
vec4 _TMP11;
vec4 _TMP10;
vec4 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
float _TMP13;
float _TMP12;
uniform input _IN1;
vec2 _ps0022;
vec2 _dx0022;
vec2 _dy0022;
vec2 _pixcoord0022;
vec2 _fract0022;
vec2 _coord00022;
vec2 _crd0022[16];
vec3 _pix0022[16];
vec3 _TMP200022;
float _TMP25;
float _x0026;
float _a0028;
float _a0030;
float _TMP31;
float _a0034;
float _a0036;
float _TMP37;
float _x0038;
float _a0040;
float _a0042;
float _TMP43;
float _x0044;
float _a0046;
float _a0048;
float _TMP49;
float _x0050;
float _a0052;
float _a0054;
float _TMP55;
float _a0058;
float _a0060;
float _TMP61;
float _x0062;
float _a0064;
float _a0066;
float _TMP67;
float _x0068;
float _a0070;
float _a0072;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _ps0022 = vec2(9.99000013E-01/_IN1._texture_size1.x, 9.99000013E-01/_IN1._texture_size1.y);
    _dx0022 = vec2(_ps0022.x, 0.00000000E+00);
    _dy0022 = vec2(0.00000000E+00, _ps0022.y);
    _pixcoord0022 = gl_TexCoord[0].xy/_ps0022;
    _fract0022 = fract(_pixcoord0022);
    _coord00022 = gl_TexCoord[0].xy - _fract0022*_ps0022;
    _crd0022[(4*0 + 0)] = _coord00022 - _ps0022;
    _crd0022[(4*1 + 0)] = _crd0022[(4*0 + 0)] + _dx0022;
    _crd0022[(4*2 + 0)] = _crd0022[(4*1 + 0)] + _dx0022;
    _crd0022[(4*0 + 1)] = _crd0022[(4*0 + 0)] + _dy0022;
    _crd0022[(4*1 + 1)] = _crd0022[(4*0 + 1)] + _dx0022;
    _crd0022[(4*2 + 1)] = _crd0022[(4*1 + 1)] + _dx0022;
    _crd0022[(4*3 + 1)] = _crd0022[(4*2 + 1)] + _dx0022;
    _crd0022[(4*0 + 2)] = _crd0022[(4*0 + 1)] + _dy0022;
    _crd0022[(4*1 + 2)] = _crd0022[(4*0 + 2)] + _dx0022;
    _crd0022[(4*2 + 2)] = _crd0022[(4*1 + 2)] + _dx0022;
    _crd0022[(4*3 + 2)] = _crd0022[(4*2 + 2)] + _dx0022;
    _crd0022[(4*0 + 3)] = _crd0022[(4*0 + 2)] + _dy0022;
    _crd0022[(4*1 + 3)] = _crd0022[(4*0 + 3)] + _dx0022;
    _crd0022[(4*2 + 3)] = _crd0022[(4*1 + 3)] + _dx0022;
    _x0026 = 1.00000000E+00 + _fract0022.x;
    if (_x0026 == 0.00000000E+00) { // if begin
        _TMP25 = 4.93480253E+00;
    } else {
        _a0028 = _x0026*1.57079637E+00;
        _TMP12 = sin(_a0028);
        _a0030 = _x0026*3.14159274E+00;
        _TMP13 = sin(_a0030);
        _TMP25 = (_TMP12*_TMP13)/(_x0026*_x0026);
    } // end if
    if (_fract0022.x == 0.00000000E+00) { // if begin
        _TMP31 = 4.93480253E+00;
    } else {
        _a0034 = _fract0022.x*1.57079637E+00;
        _TMP12 = sin(_a0034);
        _a0036 = _fract0022.x*3.14159274E+00;
        _TMP13 = sin(_a0036);
        _TMP31 = (_TMP12*_TMP13)/(_fract0022.x*_fract0022.x);
    } // end if
    _x0038 = 1.00000000E+00 - _fract0022.x;
    if (_x0038 == 0.00000000E+00) { // if begin
        _TMP37 = 4.93480253E+00;
    } else {
        _a0040 = _x0038*1.57079637E+00;
        _TMP12 = sin(_a0040);
        _a0042 = _x0038*3.14159274E+00;
        _TMP13 = sin(_a0042);
        _TMP37 = (_TMP12*_TMP13)/(_x0038*_x0038);
    } // end if
    _x0044 = 2.00000000E+00 - _fract0022.x;
    if (_x0044 == 0.00000000E+00) { // if begin
        _TMP43 = 4.93480253E+00;
    } else {
        _a0046 = _x0044*1.57079637E+00;
        _TMP12 = sin(_a0046);
        _a0048 = _x0044*3.14159274E+00;
        _TMP13 = sin(_a0048);
        _TMP43 = (_TMP12*_TMP13)/(_x0044*_x0044);
    } // end if
    _x0050 = 1.00000000E+00 + _fract0022.y;
    if (_x0050 == 0.00000000E+00) { // if begin
        _TMP49 = 4.93480253E+00;
    } else {
        _a0052 = _x0050*1.57079637E+00;
        _TMP12 = sin(_a0052);
        _a0054 = _x0050*3.14159274E+00;
        _TMP13 = sin(_a0054);
        _TMP49 = (_TMP12*_TMP13)/(_x0050*_x0050);
    } // end if
    if (_fract0022.y == 0.00000000E+00) { // if begin
        _TMP55 = 4.93480253E+00;
    } else {
        _a0058 = _fract0022.y*1.57079637E+00;
        _TMP12 = sin(_a0058);
        _a0060 = _fract0022.y*3.14159274E+00;
        _TMP13 = sin(_a0060);
        _TMP55 = (_TMP12*_TMP13)/(_fract0022.y*_fract0022.y);
    } // end if
    _x0062 = 1.00000000E+00 - _fract0022.y;
    if (_x0062 == 0.00000000E+00) { // if begin
        _TMP61 = 4.93480253E+00;
    } else {
        _a0064 = _x0062*1.57079637E+00;
        _TMP12 = sin(_a0064);
        _a0066 = _x0062*3.14159274E+00;
        _TMP13 = sin(_a0066);
        _TMP61 = (_TMP12*_TMP13)/(_x0062*_x0062);
    } // end if
    _x0068 = 2.00000000E+00 - _fract0022.y;
    if (_x0068 == 0.00000000E+00) { // if begin
        _TMP67 = 4.93480253E+00;
    } else {
        _a0070 = _x0068*1.57079637E+00;
        _TMP12 = sin(_a0070);
        _a0072 = _x0068*3.14159274E+00;
        _TMP13 = sin(_a0072);
        _TMP67 = (_TMP12*_TMP13)/(_x0068*_x0068);
    } // end if
    _TMP0 = texture2D(_decal, _crd0022[(4*1 + 0)]);
    _TMP1 = texture2D(_decal, _crd0022[(4*2 + 0)]);
    _TMP2 = texture2D(_decal, _crd0022[(4*0 + 1)]);
    _TMP3 = texture2D(_decal, _crd0022[(4*1 + 1)]);
    _TMP4 = texture2D(_decal, _crd0022[(4*2 + 1)]);
    _TMP5 = texture2D(_decal, _crd0022[(4*3 + 1)]);
    _TMP6 = texture2D(_decal, _crd0022[(4*0 + 2)]);
    _TMP7 = texture2D(_decal, _crd0022[(4*1 + 2)]);
    _TMP8 = texture2D(_decal, _crd0022[(4*2 + 2)]);
    _TMP9 = texture2D(_decal, _crd0022[(4*3 + 2)]);
    _TMP10 = texture2D(_decal, _crd0022[(4*1 + 3)]);
    _TMP11 = texture2D(_decal, _crd0022[(4*2 + 3)]);
    _pix0022[(4*1 + 0)] = (_TMP0.xyz*_TMP31 + _TMP1.xyz*_TMP37)*_TMP49;
    _pix0022[(4*0 + 1)] = (_TMP2.xyz*_TMP25 + _TMP3.xyz*_TMP31 + _TMP4.xyz*_TMP37 + _TMP5.xyz*_TMP43)*_TMP55;
    _pix0022[(4*0 + 2)] = (_TMP6.xyz*_TMP25 + _TMP7.xyz*_TMP31 + _TMP8.xyz*_TMP37 + _TMP9.xyz*_TMP43)*_TMP61;
    _pix0022[(4*1 + 3)] = (_TMP10.xyz*_TMP31 + _TMP11.xyz*_TMP37)*_TMP67;
    _TMP200022 = (_pix0022[(4*1 + 0)] + _pix0022[(4*0 + 1)] + _pix0022[(4*0 + 2)] + _pix0022[(4*1 + 3)])/((_TMP25 + _TMP31 + _TMP37 + _TMP43)*(_TMP49 + _TMP55 + _TMP61 + _TMP67) - (_TMP25 + _TMP43)*(_TMP49 + _TMP67));
    _ret_0 = vec4(_TMP200022.x, _TMP200022.y, _TMP200022.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
