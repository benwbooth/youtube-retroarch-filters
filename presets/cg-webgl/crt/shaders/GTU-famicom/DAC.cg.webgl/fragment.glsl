// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/GTU-famicom -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/GTU-famicom/DAC.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 0 : 1
//var float2 tex : $vin.TEXCOORD : TEX0 : 1 : 1
//var float colorPhase : $vin._colorPhase1 : _colorPhase1 : 2 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

#extension GL_EXT_gpu_shader4 : enable

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

bool _TMP6;
bool _TMP5;
bool _TMP4;
float _TMP3;
float _TMP2;
float _TMP1;
float _TMP0;
uniform sampler2D _s01;
varying float _colorPhase1;
float _x0013;
float _x0015;
float _x0017;
float _TMP90019[8];
int _level0019;
float _low0019;
float _high0019;
int _p0019;
float _signal0019;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _c;
    int _color2;
    int _level1;
    int _emphasis1;

    _c = texture2D(_s01, gl_TexCoord[0].xy);
    _x0013 = _c.x*1.50000000E+01 + 5.00000000E-01;
    _TMP0 = floor(_x0013);
    _color2 = int(_TMP0);
    _x0015 = _c.y*3.00000000E+00 + 5.00000000E-01;
    _TMP1 = floor(_x0015);
    _level1 = int(_TMP1);
    _x0017 = _c.z*7.00000000E+00 + 5.00000000E-01;
    _TMP2 = floor(_x0017);
    _emphasis1 = int(_TMP2);
    _level0019 = _level1;
    _p0019 = int(_colorPhase1);
    _TMP90019[0] = 3.49999994E-01;
    _TMP90019[1] = 5.18000007E-01;
    _TMP90019[2] = 9.62000012E-01;
    _TMP90019[3] = 1.54999995E+00;
    _TMP90019[4] = 1.09399998E+00;
    _TMP90019[5] = 1.50600004E+00;
    _TMP90019[6] = 1.96200001E+00;
    _TMP90019[7] = 1.96200001E+00;
    if (_color2 > 13) { // if begin
        _level0019 = 1;
    } // end if
    _low0019 = _TMP90019[_level0019];
    _high0019 = _TMP90019[(4 + _level0019)];
    if (_color2 == 0) { // if begin
        _low0019 = _high0019;
    } // end if
    if (_color2 > 12) { // if begin
        _high0019 = _low0019;
    } // end if
    if ((_color2 + _p0019)%12 < 6) { // if begin
        _TMP3 = _high0019;
    } else {
        _TMP3 = _low0019;
    } // end if
    _signal0019 = _TMP3;
    _TMP4 = _p0019%12 < 6;
    _TMP5 = (4 + _p0019)%12 < 6;
    _TMP6 = (8 + _p0019)%12 < 6;
    if (bool((_emphasis1 & 1)) && _TMP4 || bool((_emphasis1 & 2)) && _TMP5 || bool((_emphasis1 & 4)) && _TMP6) { // if begin
        _signal0019 = _TMP3*7.45999992E-01;
    } // end if
    _signal0019 = (_signal0019 - 5.18000007E-01)/1.44400001E+00;
    gl_FragColor = vec4(_signal0019, _signal0019, _signal0019, _signal0019);
    return;
} // main end
