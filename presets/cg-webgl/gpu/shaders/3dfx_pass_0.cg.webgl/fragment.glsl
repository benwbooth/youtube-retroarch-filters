// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/gpu/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: gpu/shaders/3dfx_pass_0.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic erroredtable
//semantic LEIFX_LINES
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
//var float LEIFX_LINES :  : _LEIFX_LINES : -1 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1
//default erroredtable[0] = 16
//default erroredtable[1] = 4
//default erroredtable[2] = 13
//default erroredtable[3] = 1
//default erroredtable[4] = 8
//default erroredtable[5] = 12
//default erroredtable[6] = 5
//default erroredtable[7] = 9
//default erroredtable[8] = 14
//default erroredtable[9] = 2
//default erroredtable[10] = 15
//default erroredtable[11] = 3
//default erroredtable[12] = 6
//default erroredtable[13] = 10
//default erroredtable[14] = 7
//default erroredtable[15] = 11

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
    vec4 _Color;
    vec2 _texCoord;
};

float _TMP40;
float _TMP39;
float _TMP38;
float _TMP37;
float _TMP36;
float _TMP35;
float _TMP34;
float _TMP16;
uniform input _IN1;
vec4 _final0048;
vec2 _ditheu0048;
int _ditdex0048;
ivec3 _color0048;
int _ohyes0048;
ivec3 _colord0048;
vec3 _reduceme0048;
float _leifx_linegamma10048;
float _c0052;
float _a0054;
float _c0060;
float _a0062;
float _c0086;
float _a0088;
uniform sampler2D _decal;
uniform float _erroredtable[16];
uniform float _LEIFX_LINES;

 // main procedure, the original name was main_fragment
void main()
{


    _final0048 = texture2D(_decal, gl_TexCoord[0].xy);
    _ditheu0048.x = gl_TexCoord[0].x*_IN1._texture_size1.x;
    _ditheu0048.y = gl_TexCoord[0].y*_IN1._texture_size1.y;
    _a0054 = _ditheu0048.x/4.00000000E+00;
    _TMP37 = abs(_a0054);
    _TMP38 = fract(_TMP37);
    _TMP39 = abs(4.00000000E+00);
    _c0052 = _TMP38*_TMP39;
    if (_ditheu0048.x < 0.00000000E+00) { // if begin
        _TMP40 = -_c0052;
    } else {
        _TMP40 = _c0052;
    } // end if
    _TMP16 = _TMP40;
    _a0062 = _ditheu0048.y/4.00000000E+00;
    _TMP37 = abs(_a0062);
    _TMP38 = fract(_TMP37);
    _TMP39 = abs(4.00000000E+00);
    _c0060 = _TMP38*_TMP39;
    if (_ditheu0048.y < 0.00000000E+00) { // if begin
        _TMP40 = -_c0060;
    } else {
        _TMP40 = _c0060;
    } // end if
    _ditdex0048 = int(_TMP16)*4 + int(_TMP40);
    _color0048.x = int((_final0048.x*2.55000000E+02));
    _color0048.y = int((_final0048.y*2.55000000E+02));
    _color0048.z = int((_final0048.z*2.55000000E+02));
    _ohyes0048 = 0;
    if (0 == _ditdex0048) { // if begin
        _ohyes0048 = int(_erroredtable[0]);
    } else {
        if (1 == _ditdex0048) { // if begin
            _ohyes0048 = int(_erroredtable[1]);
        } else {
            if (2 == _ditdex0048) { // if begin
                _ohyes0048 = int(_erroredtable[2]);
            } else {
                if (3 == _ditdex0048) { // if begin
                    _ohyes0048 = int(_erroredtable[3]);
                } else {
                    if (4 == _ditdex0048) { // if begin
                        _ohyes0048 = int(_erroredtable[4]);
                    } else {
                        if (5 == _ditdex0048) { // if begin
                            _ohyes0048 = int(_erroredtable[5]);
                        } else {
                            if (6 == _ditdex0048) { // if begin
                                _ohyes0048 = int(_erroredtable[6]);
                            } else {
                                if (7 == _ditdex0048) { // if begin
                                    _ohyes0048 = int(_erroredtable[7]);
                                } else {
                                    if (8 == _ditdex0048) { // if begin
                                        _ohyes0048 = int(_erroredtable[8]);
                                    } else {
                                        if (9 == _ditdex0048) { // if begin
                                            _ohyes0048 = int(_erroredtable[9]);
                                        } else {
                                            if (10 == _ditdex0048) { // if begin
                                                _ohyes0048 = int(_erroredtable[10]);
                                            } else {
                                                if (11 == _ditdex0048) { // if begin
                                                    _ohyes0048 = int(_erroredtable[11]);
                                                } else {
                                                    if (12 == _ditdex0048) { // if begin
                                                        _ohyes0048 = int(_erroredtable[12]);
                                                    } else {
                                                        if (13 == _ditdex0048) { // if begin
                                                            _ohyes0048 = int(_erroredtable[13]);
                                                        } else {
                                                            if (14 == _ditdex0048) { // if begin
                                                                _ohyes0048 = int(_erroredtable[14]);
                                                            } else {
                                                                if (15 == _ditdex0048) { // if begin
                                                                    _ohyes0048 = int(_erroredtable[15]);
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
    _ohyes0048 = 17 - (_ohyes0048 - 1);
    _ohyes0048 = int((float(_ohyes0048)*5.00000000E-01));
    _ohyes0048 = _ohyes0048 + -1;
    _colord0048.x = _color0048.x + _ohyes0048;
    _colord0048.y = _color0048.y + _ohyes0048/2;
    _colord0048.z = _color0048.z + _ohyes0048;
    _final0048.xyz = vec3(float((vec3(float(_colord0048.x), float(_colord0048.y), float(_colord0048.z))*3.92156886E-03).x), float((vec3(float(_colord0048.x), float(_colord0048.y), float(_colord0048.z))*3.92156886E-03).y), float((vec3(float(_colord0048.x), float(_colord0048.y), float(_colord0048.z))*3.92156886E-03).z));
    _reduceme0048.x = pow(_final0048.x, 1.00000000E+00);
    _reduceme0048.x = _reduceme0048.x*3.20000000E+01;
    _TMP34 = floor(_reduceme0048.x);
    _reduceme0048.x = float(int(_TMP34));
    _reduceme0048.x = _reduceme0048.x/3.20000000E+01;
    _reduceme0048.x = pow(_reduceme0048.x, 1.00000000E+00);
    _reduceme0048.y = pow(_final0048.y, 1.00000000E+00);
    _reduceme0048.y = _reduceme0048.y*6.40000000E+01;
    _TMP35 = floor(_reduceme0048.y);
    _reduceme0048.y = float(int(_TMP35));
    _reduceme0048.y = _reduceme0048.y/6.40000000E+01;
    _reduceme0048.y = pow(_reduceme0048.y, 1.00000000E+00);
    _reduceme0048.z = pow(_final0048.z, 1.00000000E+00);
    _reduceme0048.z = _reduceme0048.z*3.20000000E+01;
    _TMP36 = floor(_reduceme0048.z);
    _reduceme0048.z = float(int(_TMP36));
    _reduceme0048.z = _reduceme0048.z/3.20000000E+01;
    _reduceme0048.z = pow(_reduceme0048.z, 1.00000000E+00);
    _final0048.xyz = _reduceme0048.xyz;
    _leifx_linegamma10048 = _LEIFX_LINES/1.00000000E+01;
    _a0088 = _ditheu0048.y/2.00000000E+00;
    _TMP37 = abs(_a0088);
    _TMP38 = fract(_TMP37);
    _TMP39 = abs(2.00000000E+00);
    _c0086 = _TMP38*_TMP39;
    if (_ditheu0048.y < 0.00000000E+00) { // if begin
        _TMP40 = -_c0086;
    } else {
        _TMP40 = _c0086;
    } // end if
    if (_TMP40 < 1.00000000E+00) { // if begin
        _leifx_linegamma10048 = 0.00000000E+00;
    } // end if
    _final0048.x = _reduceme0048.x + _leifx_linegamma10048;
    _final0048.z = _reduceme0048.z + _leifx_linegamma10048;
    gl_FragColor = _final0048;
    return;
} // main end
