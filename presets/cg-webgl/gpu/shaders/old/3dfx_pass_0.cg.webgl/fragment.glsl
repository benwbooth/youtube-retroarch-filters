// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/gpu/shaders/old -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: gpu/shaders/old/3dfx_pass_0.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//semantic erroredtable
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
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
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float4 main_fragment.color : $vout.COLOR : COL : -1 : 1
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

struct output {
    vec4 _color1;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

float _TMP36;
float _TMP35;
float _TMP34;
float _TMP17;
float _TMP16;
float _TMP37;
uniform sampler2D _decal1;
uniform input _IN1;
float _x0046;
float _x0050;
uniform float _erroredtable[16];

 // main procedure, the original name was main_fragment
void main()
{

    output _OUT;
    vec2 _ditheu;
    int _ditdex;
    ivec3 _color;
    ivec3 _colord;
    int _ohyes;
    vec3 _reduceme;

    _OUT._color1 = texture2D(_decal1, gl_TexCoord[0].xy);
    _ditheu.x = gl_TexCoord[0].x*_IN1._texture_size.x;
    _ditheu.y = gl_TexCoord[0].y*_IN1._texture_size.y;
    _x0046 = _ditheu.x/4.00000000E+00;
    _TMP37 = floor(_x0046);
    _TMP16 = _ditheu.x - 4.00000000E+00*_TMP37;
    _x0050 = _ditheu.y/4.00000000E+00;
    _TMP37 = floor(_x0050);
    _TMP17 = _ditheu.y - 4.00000000E+00*_TMP37;
    _ditdex = int(_TMP16)*4 + int(_TMP17);
    _color.x = int((_OUT._color1.x*2.55000000E+02));
    _color.y = int((_OUT._color1.y*2.55000000E+02));
    _color.z = int((_OUT._color1.z*2.55000000E+02));
    _ohyes = 0;
    if (0 == _ditdex) { // if begin
        _ohyes = int(_erroredtable[0]);
    } else {
        if (1 == _ditdex) { // if begin
            _ohyes = int(_erroredtable[1]);
        } else {
            if (2 == _ditdex) { // if begin
                _ohyes = int(_erroredtable[2]);
            } else {
                if (3 == _ditdex) { // if begin
                    _ohyes = int(_erroredtable[3]);
                } else {
                    if (4 == _ditdex) { // if begin
                        _ohyes = int(_erroredtable[4]);
                    } else {
                        if (5 == _ditdex) { // if begin
                            _ohyes = int(_erroredtable[5]);
                        } else {
                            if (6 == _ditdex) { // if begin
                                _ohyes = int(_erroredtable[6]);
                            } else {
                                if (7 == _ditdex) { // if begin
                                    _ohyes = int(_erroredtable[7]);
                                } else {
                                    if (8 == _ditdex) { // if begin
                                        _ohyes = int(_erroredtable[8]);
                                    } else {
                                        if (9 == _ditdex) { // if begin
                                            _ohyes = int(_erroredtable[9]);
                                        } else {
                                            if (10 == _ditdex) { // if begin
                                                _ohyes = int(_erroredtable[10]);
                                            } else {
                                                if (11 == _ditdex) { // if begin
                                                    _ohyes = int(_erroredtable[11]);
                                                } else {
                                                    if (12 == _ditdex) { // if begin
                                                        _ohyes = int(_erroredtable[12]);
                                                    } else {
                                                        if (13 == _ditdex) { // if begin
                                                            _ohyes = int(_erroredtable[13]);
                                                        } else {
                                                            if (14 == _ditdex) { // if begin
                                                                _ohyes = int(_erroredtable[14]);
                                                            } else {
                                                                if (15 == _ditdex) { // if begin
                                                                    _ohyes = int(_erroredtable[15]);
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
    _colord.x = _color.x + _ohyes;
    _colord.y = _color.y + _ohyes/2;
    _colord.z = _color.z + _ohyes;
    _OUT._color1.xyz = vec3(float((vec3(float(_colord.x), float(_colord.y), float(_colord.z))*3.92156886E-03).x), float((vec3(float(_colord.x), float(_colord.y), float(_colord.z))*3.92156886E-03).y), float((vec3(float(_colord.x), float(_colord.y), float(_colord.z))*3.92156886E-03).z));
    _reduceme.x = _OUT._color1.x*3.20000000E+01;
    _TMP34 = floor(_reduceme.x);
    _reduceme.x = float(int(_TMP34));
    _reduceme.x = _reduceme.x/3.20000000E+01;
    _reduceme.y = _OUT._color1.y*6.40000000E+01;
    _TMP35 = floor(_reduceme.y);
    _reduceme.y = float(int(_TMP35));
    _reduceme.y = _reduceme.y/6.40000000E+01;
    _reduceme.z = _OUT._color1.z*3.20000000E+01;
    _TMP36 = floor(_reduceme.z);
    _reduceme.z = float(int(_TMP36));
    _reduceme.z = _reduceme.z/3.20000000E+01;
    _OUT._color1.xyz = _reduceme.xyz;
    gl_FragColor = _OUT._color1;
    return;
} // main end
