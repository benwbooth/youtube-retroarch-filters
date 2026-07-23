// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xsai/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xsai/shaders/super-2xsai.cg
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
vec4 _TMP15;
vec4 _TMP14;
vec4 _TMP13;
vec4 _TMP12;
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
uniform input _IN1;
vec2 _ps0032;
vec2 _dx0032;
vec2 _dy0032;
vec2 _g10032;
vec2 _g20032;
vec2 _pixcoord0032;
vec2 _fp0032;
vec2 _pC40032;
vec2 _pC80032;
vec3 _p010032;
vec3 _p110032;
int _r10032;
vec3 _p100032;
vec3 _p000032;
vec2 _c0036;
vec2 _c0038;
vec2 _c0040;
vec2 _c0042;
vec2 _c0044;
vec2 _c0048;
vec2 _c0050;
vec2 _c0052;
vec2 _c0054;
vec2 _c0056;
vec2 _c0058;
vec2 _c0060;
vec2 _c0062;
vec2 _c0064;
vec2 _c0066;
float _TMP67;
float _TMP71;
float _TMP75;
float _TMP79;
float _TMP83;
float _TMP87;
float _TMP91;
float _TMP95;
float _TMP99;
float _TMP103;
float _TMP107;
float _TMP111;
float _TMP115;
float _TMP119;
float _TMP123;
float _TMP127;
int _x0132;
int _y0132;
int _r0132;
int _x0134;
int _y0134;
int _r0134;
int _x0136;
int _y0136;
int _r0136;
int _x0138;
int _y0138;
int _r0138;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _ps0032 = vec2(9.99000013E-01/_IN1._texture_size1.x, 9.99000013E-01/_IN1._texture_size1.y);
    _dx0032 = vec2(_ps0032.x, 0.00000000E+00);
    _dy0032 = vec2(0.00000000E+00, _ps0032.y);
    _g10032 = vec2(_ps0032.x, _ps0032.y);
    _g20032 = vec2(-_ps0032.x, _ps0032.y);
    _pixcoord0032 = gl_TexCoord[0].xy/_ps0032;
    _fp0032 = fract(_pixcoord0032);
    _pC40032 = gl_TexCoord[0].xy - _fp0032*_ps0032;
    _pC80032 = _pC40032 + _g10032;
    _c0036 = _pC40032 - _g10032;
    _TMP0 = texture2D(_decal, _c0036);
    _c0038 = _pC40032 - _dy0032;
    _TMP1 = texture2D(_decal, _c0038);
    _c0040 = _pC40032 - _g20032;
    _TMP2 = texture2D(_decal, _c0040);
    _c0042 = (_pC40032 - _g20032) + _dx0032;
    _TMP3 = texture2D(_decal, _c0042);
    _c0044 = _pC40032 - _dx0032;
    _TMP4 = texture2D(_decal, _c0044);
    _TMP5 = texture2D(_decal, _pC40032);
    _c0048 = _pC40032 + _dx0032;
    _TMP6 = texture2D(_decal, _c0048);
    _c0050 = _pC80032 - _g20032;
    _TMP7 = texture2D(_decal, _c0050);
    _c0052 = _pC40032 + _g20032;
    _TMP8 = texture2D(_decal, _c0052);
    _c0054 = _pC40032 + _dy0032;
    _TMP9 = texture2D(_decal, _c0054);
    _c0056 = _pC40032 + _g10032;
    _TMP10 = texture2D(_decal, _c0056);
    _c0058 = _pC80032 + _dx0032;
    _TMP11 = texture2D(_decal, _c0058);
    _c0060 = _pC40032 + _g20032 + _dy0032;
    _TMP12 = texture2D(_decal, _c0060);
    _c0062 = _pC80032 + _g20032;
    _TMP13 = texture2D(_decal, _c0062);
    _c0064 = _pC80032 + _dy0032;
    _TMP14 = texture2D(_decal, _c0064);
    _c0066 = _pC80032 + _g10032;
    _TMP15 = texture2D(_decal, _c0066);
    _TMP67 = dot(_TMP0.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP71 = dot(_TMP1.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP75 = dot(_TMP2.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP79 = dot(_TMP4.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP83 = dot(_TMP5.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP87 = dot(_TMP6.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP91 = dot(_TMP8.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP95 = dot(_TMP9.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP99 = dot(_TMP10.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP103 = dot(_TMP12.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP107 = dot(_TMP13.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP111 = dot(_TMP14.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP115 = dot(_TMP3.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP119 = dot(_TMP7.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP123 = dot(_TMP11.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP127 = dot(_TMP15.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    if (_TMP95 == _TMP87 && _TMP83 != _TMP99) { // if begin
        _p010032 = _TMP9.xyz;
        _p110032 = _TMP9.xyz;
    } else {
        if (_TMP83 == _TMP99 && _TMP95 != _TMP87) { // if begin
            _p010032 = _TMP5.xyz;
            _p110032 = _TMP5.xyz;
        } else {
            if (_TMP83 == _TMP99 && _TMP95 == _TMP87) { // if begin
                _x0132 = 0;
                _y0132 = 0;
                _r0132 = 0;
                if (_TMP87 == _TMP91) { // if begin
                    _x0132 = 1;
                } else {
                    if (_TMP83 == _TMP91) { // if begin
                        _y0132 = 1;
                    } // end if
                } // end if
                if (_TMP87 == _TMP107) { // if begin
                    _x0132 = _x0132 + 1;
                } else {
                    if (_TMP83 == _TMP107) { // if begin
                        _y0132 = _y0132 + 1;
                    } // end if
                } // end if
                if (_x0132 <= 1) { // if begin
                    _r0132 = 1;
                } // end if
                if (_y0132 <= 1) { // if begin
                    _r0132 = _r0132 - 1;
                } // end if
                _x0134 = 0;
                _y0134 = 0;
                _r0134 = 0;
                if (_TMP87 == _TMP79) { // if begin
                    _x0134 = 1;
                } else {
                    if (_TMP83 == _TMP79) { // if begin
                        _y0134 = 1;
                    } // end if
                } // end if
                if (_TMP87 == _TMP71) { // if begin
                    _x0134 = _x0134 + 1;
                } else {
                    if (_TMP83 == _TMP71) { // if begin
                        _y0134 = _y0134 + 1;
                    } // end if
                } // end if
                if (_x0134 <= 1) { // if begin
                    _r0134 = 1;
                } // end if
                if (_y0134 <= 1) { // if begin
                    _r0134 = _r0134 - 1;
                } // end if
                _r10032 = _r0132 + _r0134;
                _x0136 = 0;
                _y0136 = 0;
                _r0136 = 0;
                if (_TMP87 == _TMP111) { // if begin
                    _x0136 = 1;
                } else {
                    if (_TMP83 == _TMP111) { // if begin
                        _y0136 = 1;
                    } // end if
                } // end if
                if (_TMP87 == _TMP123) { // if begin
                    _x0136 = _x0136 + 1;
                } else {
                    if (_TMP83 == _TMP123) { // if begin
                        _y0136 = _y0136 + 1;
                    } // end if
                } // end if
                if (_x0136 <= 1) { // if begin
                    _r0136 = 1;
                } // end if
                if (_y0136 <= 1) { // if begin
                    _r0136 = _r0136 - 1;
                } // end if
                _r10032 = _r10032 + _r0136;
                _x0138 = 0;
                _y0138 = 0;
                _r0138 = 0;
                if (_TMP87 == _TMP75) { // if begin
                    _x0138 = 1;
                } else {
                    if (_TMP83 == _TMP75) { // if begin
                        _y0138 = 1;
                    } // end if
                } // end if
                if (_TMP87 == _TMP119) { // if begin
                    _x0138 = _x0138 + 1;
                } else {
                    if (_TMP83 == _TMP119) { // if begin
                        _y0138 = _y0138 + 1;
                    } // end if
                } // end if
                if (_x0138 <= 1) { // if begin
                    _r0138 = 1;
                } // end if
                if (_y0138 <= 1) { // if begin
                    _r0138 = _r0138 - 1;
                } // end if
                _r10032 = _r10032 + _r0138;
                if (_r10032 > 0) { // if begin
                    _p010032 = _TMP6.xyz;
                    _p110032 = _TMP6.xyz;
                } else {
                    if (_r10032 < 0) { // if begin
                        _p010032 = _TMP5.xyz;
                        _p110032 = _TMP5.xyz;
                    } else {
                        _p010032 = 5.00000000E-01*(_TMP5.xyz + _TMP6.xyz);
                        _p110032 = _p010032;
                    } // end if
                } // end if
            } else {
                if (_TMP87 == _TMP99 && _TMP99 == _TMP107 && _TMP95 != _TMP111 && _TMP99 != _TMP103) { // if begin
                    _p110032 = 2.50000000E-01*(3.00000000E+00*_TMP10.xyz + _TMP9.xyz);
                } else {
                    if (_TMP83 == _TMP95 && _TMP95 == _TMP111 && _TMP107 != _TMP99 && _TMP95 != _TMP127) { // if begin
                        _p110032 = 2.50000000E-01*(3.00000000E+00*_TMP9.xyz + _TMP10.xyz);
                    } else {
                        _p110032 = 5.00000000E-01*(_TMP9.xyz + _TMP10.xyz);
                    } // end if
                } // end if
                if (_TMP87 == _TMP99 && _TMP87 == _TMP71 && _TMP83 != _TMP75 && _TMP87 != _TMP67) { // if begin
                    _p010032 = 2.50000000E-01*(3.00000000E+00*_TMP6.xyz + _TMP5.xyz);
                } else {
                    if (_TMP83 == _TMP95 && _TMP83 == _TMP75 && _TMP71 != _TMP87 && _TMP83 != _TMP115) { // if begin
                        _p010032 = 2.50000000E-01*(3.00000000E+00*_TMP5.xyz + _TMP6.xyz);
                    } else {
                        _p010032 = 5.00000000E-01*(_TMP5.xyz + _TMP6.xyz);
                    } // end if
                } // end if
            } // end if
        } // end if
    } // end if
    if (_TMP83 == _TMP99 && _TMP95 != _TMP87 && _TMP79 == _TMP83 && _TMP83 != _TMP111) { // if begin
        _p100032 = 5.00000000E-01*(_TMP9.xyz + _TMP5.xyz);
    } else {
        if (_TMP83 == _TMP91 && _TMP87 == _TMP83 && _TMP79 != _TMP95 && _TMP83 != _TMP103) { // if begin
            _p100032 = 5.00000000E-01*(_TMP9.xyz + _TMP5.xyz);
        } else {
            _p100032 = _TMP9.xyz;
        } // end if
    } // end if
    if (_TMP95 == _TMP87 && _TMP83 != _TMP99 && _TMP91 == _TMP95 && _TMP95 != _TMP75) { // if begin
        _p000032 = 5.00000000E-01*(_TMP9.xyz + _TMP5.xyz);
    } else {
        if (_TMP79 == _TMP95 && _TMP99 == _TMP95 && _TMP91 != _TMP83 && _TMP95 != _TMP67) { // if begin
            _p000032 = 5.00000000E-01*(_TMP9.xyz + _TMP5.xyz);
        } else {
            _p000032 = _TMP5.xyz;
        } // end if
    } // end if
    if (_fp0032.x < 5.00000000E-01) { // if begin
        if (_fp0032.y < 5.00000000E-01) { // if begin
            _p100032 = _p000032;
        } // end if
    } else {
        if (_fp0032.y < 5.00000000E-01) { // if begin
            _p100032 = _p010032;
        } else {
            _p100032 = _p110032;
        } // end if
    } // end if
    _ret_0 = vec4(_p100032.x, _p100032.y, _p100032.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
