// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/GTU-famicom -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/GTU-famicom/DAC_LUT.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.nestable
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 0 : 1
//var sampler2D nestable :  : _nestable1 : 1 : 1
//var float2 tex : $vin.TEXCOORD : TEX0 : 2 : 1
//var float colorPhase : $vin._colorPhase1 : _colorPhase1 : 3 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

vec4 _ret_0;
vec4 _TMP2;
float _TMP1;
float _TMP6;
float _TMP5;
float _TMP4;
float _TMP3;
uniform sampler2D _s01;
uniform sampler2D _nestable1;
varying float _colorPhase1;
float _a0013;
float _c0013;
float _a0015;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _c;
    vec2 _pixmapCoord;

    _c = texture2D(_s01, gl_TexCoord[0].xy);
    _pixmapCoord.x = _c.x*2.34375000E-01 + _c.y*7.50000000E-01 + 7.81250000E-03;
    _a0013 = _colorPhase1 + 5.00000000E-01;
    _a0015 = _a0013/1.20000000E+01;
    _TMP3 = abs(_a0015);
    _TMP4 = fract(_TMP3);
    _TMP5 = abs(1.20000000E+01);
    _c0013 = _TMP4*_TMP5;
    if (_a0013 < 0.00000000E+00) { // if begin
        _TMP6 = -_c0013;
    } else {
        _TMP6 = _c0013;
    } // end if
    _TMP1 = floor(_TMP6);
    _pixmapCoord.y = 1.00000000E+00 - (_TMP1/9.60000000E+01 + _c.z*8.75000000E-01 + 5.20833349E-03);
    _TMP2 = texture2D(_nestable1, _pixmapCoord.xy);
    _ret_0 = vec4(_TMP2.x*1.37963128E+00 - 3.58725756E-01, _TMP2.x*1.37963128E+00 - 3.58725756E-01, _TMP2.x*1.37963128E+00 - 3.58725756E-01, _TMP2.x*1.37963128E+00 - 3.58725756E-01);
    gl_FragColor = _ret_0;
    return;
} // main end
