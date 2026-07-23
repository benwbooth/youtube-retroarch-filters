// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/dithering/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: dithering/shaders/gendither.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic erroredtable
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float erroredtable[0] :  : _erroredtable[0] : -1 : 1
//var float erroredtable[1] :  : _erroredtable[1] : -1 : 1
//var float erroredtable[2] :  : _erroredtable[2] : -1 : 1
//var float erroredtable[3] :  : _erroredtable[3] : -1 : 1
//var float erroredtable[4] :  : _erroredtable[4] : -1 : 1
//var float erroredtable[5] :  : _erroredtable[5] : -1 : 1
//var float erroredtable[6] :  : _erroredtable[6] : -1 : 1
//var float erroredtable[7] :  : _erroredtable[7] : -1 : 1
//var float erroredtable[8] :  : _erroredtable[8] : -1 : 1
//var float erroredtable[9] :  : _erroredtable[9] : -1 : 1
//var float erroredtable[10] :  : _erroredtable[10] : -1 : 1
//var float erroredtable[11] :  : _erroredtable[11] : -1 : 1
//var float erroredtable[12] :  : _erroredtable[12] : -1 : 1
//var float erroredtable[13] :  : _erroredtable[13] : -1 : 1
//var float erroredtable[14] :  : _erroredtable[14] : -1 : 1
//var float erroredtable[15] :  : _erroredtable[15] : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1
//default erroredtable[0] = 0
//default erroredtable[1] = 1
//default erroredtable[2] = 0
//default erroredtable[3] = 1
//default erroredtable[4] = 16
//default erroredtable[5] = 15
//default erroredtable[6] = 16
//default erroredtable[7] = 15
//default erroredtable[8] = 0
//default erroredtable[9] = 1
//default erroredtable[10] = 0
//default erroredtable[11] = 1
//default erroredtable[12] = 16
//default erroredtable[13] = 15
//default erroredtable[14] = 16
//default erroredtable[15] = 15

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
};

float _TMP36;
float _TMP35;
float _TMP34;
float _TMP16;
float _TMP40;
float _TMP39;
float _TMP38;
float _TMP37;
uniform input _IN1;
vec4 _final0047;
vec2 _ditheu0047;
int _ditdex0047;
ivec3 _color0047;
int _ohyes0047;
ivec3 _colord0047;
vec3 _reduceme0047;
float _c0051;
float _a0053;
float _c0059;
float _a0061;
uniform sampler2D _decal;
uniform float _erroredtable[16];

 // main procedure, the original name was main_fragment
void main()
{


    _final0047 = texture2D(_decal, gl_TexCoord[0].xy);
    _ditheu0047.x = gl_TexCoord[0].x*_IN1._texture_size1.x;
    _ditheu0047.y = gl_TexCoord[0].y*_IN1._texture_size1.y;
    _a0053 = _ditheu0047.x/4.00000000E+00;
    _TMP37 = abs(_a0053);
    _TMP38 = fract(_TMP37);
    _TMP39 = abs(4.00000000E+00);
    _c0051 = _TMP38*_TMP39;
    if (_ditheu0047.x < 0.00000000E+00) { // if begin
        _TMP40 = -_c0051;
    } else {
        _TMP40 = _c0051;
    } // end if
    _TMP16 = _TMP40;
    _a0061 = _ditheu0047.y/4.00000000E+00;
    _TMP37 = abs(_a0061);
    _TMP38 = fract(_TMP37);
    _TMP39 = abs(4.00000000E+00);
    _c0059 = _TMP38*_TMP39;
    if (_ditheu0047.y < 0.00000000E+00) { // if begin
        _TMP40 = -_c0059;
    } else {
        _TMP40 = _c0059;
    } // end if
    _ditdex0047 = int(_TMP16)*4 + int(_TMP40);
    _color0047.x = int((_final0047.x*2.24000000E+02));
    _color0047.y = int((_final0047.y*2.24000000E+02));
    _color0047.z = int((_final0047.z*2.24000000E+02));
    _ohyes0047 = 0;
    if (0 == _ditdex0047) { // if begin
        _ohyes0047 = int(_erroredtable[0]);
    } else {
        if (1 == _ditdex0047) { // if begin
            _ohyes0047 = int(_erroredtable[1]);
        } else {
            if (2 == _ditdex0047) { // if begin
                _ohyes0047 = int(_erroredtable[2]);
            } else {
                if (3 == _ditdex0047) { // if begin
                    _ohyes0047 = int(_erroredtable[3]);
                } else {
                    if (4 == _ditdex0047) { // if begin
                        _ohyes0047 = int(_erroredtable[4]);
                    } else {
                        if (5 == _ditdex0047) { // if begin
                            _ohyes0047 = int(_erroredtable[5]);
                        } else {
                            if (6 == _ditdex0047) { // if begin
                                _ohyes0047 = int(_erroredtable[6]);
                            } else {
                                if (7 == _ditdex0047) { // if begin
                                    _ohyes0047 = int(_erroredtable[7]);
                                } else {
                                    if (8 == _ditdex0047) { // if begin
                                        _ohyes0047 = int(_erroredtable[8]);
                                    } else {
                                        if (9 == _ditdex0047) { // if begin
                                            _ohyes0047 = int(_erroredtable[9]);
                                        } else {
                                            if (10 == _ditdex0047) { // if begin
                                                _ohyes0047 = int(_erroredtable[10]);
                                            } else {
                                                if (11 == _ditdex0047) { // if begin
                                                    _ohyes0047 = int(_erroredtable[11]);
                                                } else {
                                                    if (12 == _ditdex0047) { // if begin
                                                        _ohyes0047 = int(_erroredtable[12]);
                                                    } else {
                                                        if (13 == _ditdex0047) { // if begin
                                                            _ohyes0047 = int(_erroredtable[13]);
                                                        } else {
                                                            if (14 == _ditdex0047) { // if begin
                                                                _ohyes0047 = int(_erroredtable[14]);
                                                            } else {
                                                                if (15 == _ditdex0047) { // if begin
                                                                    _ohyes0047 = int(_erroredtable[15]);
                                                                } // end if
                                                            } // end if
                                                        } // end if
                                                    } // end if
                                                } // end if
                                            } // end if
                                        } // end if
                                    } // end if
                                } // end if
                            } // end if
                        } // end if
                    } // end if
                } // end if
            } // end if
        } // end if
    } // end if
    _colord0047.x = _color0047.x + _ohyes0047;
    _colord0047.y = _color0047.y + _ohyes0047;
    _colord0047.z = _color0047.z + _ohyes0047;
    _final0047.xyz = vec3(float((vec3(float(_colord0047.x), float(_colord0047.y), float(_colord0047.z))*3.92156886E-03).x), float((vec3(float(_colord0047.x), float(_colord0047.y), float(_colord0047.z))*3.92156886E-03).y), float((vec3(float(_colord0047.x), float(_colord0047.y), float(_colord0047.z))*3.92156886E-03).z));
    _reduceme0047.x = pow(_final0047.x, 1.00000000E+00);
    _reduceme0047.x = _reduceme0047.x*5.00000000E+00;
    _TMP34 = floor(_reduceme0047.x);
    _reduceme0047.x = float(int(_TMP34));
    _reduceme0047.x = _reduceme0047.x/5.00000000E+00;
    _reduceme0047.x = pow(_reduceme0047.x, 1.00000000E+00);
    _reduceme0047.y = pow(_final0047.y, 1.00000000E+00);
    _reduceme0047.y = _reduceme0047.y*5.00000000E+00;
    _TMP35 = floor(_reduceme0047.y);
    _reduceme0047.y = float(int(_TMP35));
    _reduceme0047.y = _reduceme0047.y/5.00000000E+00;
    _reduceme0047.y = pow(_reduceme0047.y, 1.00000000E+00);
    _reduceme0047.z = pow(_final0047.z, 1.00000000E+00);
    _reduceme0047.z = _reduceme0047.z*5.00000000E+00;
    _TMP36 = floor(_reduceme0047.z);
    _reduceme0047.z = float(int(_TMP36));
    _reduceme0047.z = _reduceme0047.z/5.00000000E+00;
    _reduceme0047.z = pow(_reduceme0047.z, 1.00000000E+00);
    if (_reduceme0047.x > 2.24000000E+02) { // if begin
        _reduceme0047.x = 2.24000000E+02;
    } // end if
    if (_reduceme0047.y > 2.24000000E+02) { // if begin
        _reduceme0047.y = 2.24000000E+02;
    } // end if
    if (_reduceme0047.z > 2.24000000E+02) { // if begin
        _reduceme0047.z = 2.24000000E+02;
    } // end if
    _final0047.xyz = _reduceme0047.xyz;
    gl_FragColor = _final0047;
    return;
} // main end
