// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/misc -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: misc/nes-color-decoder.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic nes_saturation
//semantic nes_hue
//semantic nes_contrast
//semantic nes_brightness
//semantic nes_gamma
//semantic nes_sony_matrix
//semantic nes_clip_method
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float nes_saturation :  : _nes_saturation : -1 : 1
//var float nes_hue :  : _nes_hue : -1 : 1
//var float nes_contrast :  : _nes_contrast : -1 : 1
//var float nes_brightness :  : _nes_brightness : -1 : 1
//var float nes_gamma :  : _nes_gamma : -1 : 1
//var float nes_sony_matrix :  : _nes_sony_matrix : -1 : 1
//var float nes_clip_method :  : _nes_clip_method : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

#extension GL_EXT_gpu_shader4 : enable

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size2;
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
float _TMP12;
float _TMP11;
float _TMP10;
float _TMP9;
bool _TMP8;
bool _TMP7;
bool _TMP6;
float _TMP5;
int _TMP4;
float _TMP3;
float _TMP2;
float _TMP1;
vec4 _c0027;
int _color0027;
int _level0027;
int _emphasis0027;
float _x0031;
float _x0033;
float _x0035;
float _y0037;
float _i0037;
float _q0037;
float _r0037;
float _g0037;
float _TMP250037[8];
float _low0037;
float _high0037;
int _p10037;
float _spot10037;
float _v10037;
float _hue_tweak10037;
float _yiq2rgb0037[6];
vec3 _corrected_rgb0037;
float _a0047;
float _a0049;
float _f0051;
float _y0053;
float _f0055;
float _y0057;
float _f0059;
float _y0061;
float _TMP62;
float _TMP68;
float _TMP74;
float _ratio0081;
float _r0081;
float _g0081;
float _b0081;
float _max10081;
float _TMP82;
float _TMP88;
float _TMP94;
float _r0101;
float _g0101;
float _b0101;
bool _ovr0101;
float _ratio0101;
float _max10101;
float _TMP102;
float _TMP108;
float _TMP114;
uniform sampler2D _decal;
uniform float _nes_saturation;
uniform float _nes_hue;
uniform float _nes_contrast;
uniform float _nes_brightness;
uniform float _nes_gamma;
uniform float _nes_sony_matrix;
uniform float _nes_clip_method;

 // main procedure, the original name was main_fragment
void main()
{


    _c0027 = texture2D(_decal, gl_TexCoord[0].xy);
    _x0031 = _c0027.x*1.50000000E+01 + 5.00000000E-01;
    _TMP1 = floor(_x0031);
    _color0027 = int(_TMP1);
    _x0033 = _c0027.y*3.00000000E+00 + 5.00000000E-01;
    _TMP2 = floor(_x0033);
    _level0027 = int(_TMP2);
    _x0035 = _c0027.z*7.00000000E+00 + 5.00000000E-01;
    _TMP3 = floor(_x0035);
    _emphasis0027 = int(_TMP3);
    _y0037 = 0.00000000E+00;
    _i0037 = 0.00000000E+00;
    _q0037 = 0.00000000E+00;
    if (_color0027 < 14) { // if begin
        _TMP4 = _level0027;
    } else {
        _TMP4 = 1;
    } // end if
    _TMP250037[0] = 3.49999994E-01;
    _TMP250037[1] = 5.18000007E-01;
    _TMP250037[2] = 9.62000012E-01;
    _TMP250037[3] = 1.54999995E+00;
    _TMP250037[4] = 1.09399998E+00;
    _TMP250037[5] = 1.50600004E+00;
    _TMP250037[6] = 1.96200001E+00;
    _TMP250037[7] = 1.96200001E+00;
    _low0037 = _TMP250037[(_TMP4 + 4*int((_color0027 == 0)))];
    _high0037 = _TMP250037[(_TMP4 + 4*int((_color0027 < 13)))];
    _p10037 = 0;
    for (; _p10037 < 12; _p10037 = _p10037 + 1) { // for begin
        if ((_color0027 + _p10037 + 8)%12 < 6) { // if begin
            _TMP5 = _high0037;
        } else {
            _TMP5 = _low0037;
        } // end if
        _spot10037 = _TMP5;
        _TMP6 = (12 + _p10037 + 8)%12 < 6;
        _TMP7 = (4 + _p10037 + 8)%12 < 6;
        _TMP8 = (8 + _p10037 + 8)%12 < 6;
        if (bool(_emphasis0027) && _TMP6 || bool((_emphasis0027*2)) && _TMP7 || bool((_emphasis0027*4)) && _TMP8) { // if begin
            _spot10037 = _TMP5*7.45999992E-01;
        } // end if
        _v10037 = (_spot10037 - 5.18000007E-01)/1.44400001E+00;
        _v10037 = (_v10037 - 5.00000000E-01)*_nes_contrast + 5.00000000E-01;
        _v10037 = _v10037*(_nes_brightness/1.20000000E+01);
        _hue_tweak10037 = (_nes_hue*1.20000000E+01)/3.60000000E+02;
        _y0037 = _y0037 + _v10037;
        _a0047 = 5.23598790E-01*(float(_p10037) + _hue_tweak10037);
        _TMP9 = cos(_a0047);
        _i0037 = _i0037 + _v10037*_TMP9;
        _a0049 = 5.23598790E-01*(float(_p10037) + _hue_tweak10037);
        _TMP10 = sin(_a0049);
        _q0037 = _q0037 + _v10037*_TMP10;
    } // end for
    _i0037 = _i0037*_nes_saturation;
    _q0037 = _q0037*_nes_saturation;
    if (_nes_sony_matrix > 5.00000000E-01) { // if begin
        _yiq2rgb0037[0] = 1.63000000E+00;
        _yiq2rgb0037[1] = 3.17000002E-01;
        _yiq2rgb0037[2] = -3.77999991E-01;
        _yiq2rgb0037[3] = -4.65999991E-01;
        _yiq2rgb0037[4] = -1.08899999E+00;
        _yiq2rgb0037[5] = 1.67700005E+00;
    } else {
        _yiq2rgb0037[0] = 9.46882010E-01;
        _yiq2rgb0037[1] = 6.23556972E-01;
        _yiq2rgb0037[2] = -2.74787992E-01;
        _yiq2rgb0037[3] = -6.35690987E-01;
        _yiq2rgb0037[4] = -1.10854495E+00;
        _yiq2rgb0037[5] = 1.70900702E+00;
    } // end if
    _f0051 = _y0037 + _yiq2rgb0037[0]*_i0037 + _yiq2rgb0037[1]*_q0037;
    if (_f0051 < 0.00000000E+00) { // if begin
        _TMP11 = 0.00000000E+00;
    } else {
        _y0053 = 2.20000005E+00/_nes_gamma;
        _TMP11 = pow(_f0051, _y0053);
    } // end if
    _r0037 = _TMP11;
    _f0055 = _y0037 + _yiq2rgb0037[2]*_i0037 + _yiq2rgb0037[3]*_q0037;
    if (_f0055 < 0.00000000E+00) { // if begin
        _TMP11 = 0.00000000E+00;
    } else {
        _y0057 = 2.20000005E+00/_nes_gamma;
        _TMP11 = pow(_f0055, _y0057);
    } // end if
    _g0037 = _TMP11;
    _f0059 = _y0037 + _yiq2rgb0037[4]*_i0037 + _yiq2rgb0037[5]*_q0037;
    if (_f0059 < 0.00000000E+00) { // if begin
        _TMP11 = 0.00000000E+00;
    } else {
        _y0061 = 2.20000005E+00/_nes_gamma;
        _TMP11 = pow(_f0059, _y0061);
    } // end if
    if (_nes_clip_method < 5.00000000E-01) { // if begin
        _TMP12 = min(1.00000000E+00, _r0037);
        _TMP62 = max(0.00000000E+00, _TMP12);
        _TMP12 = min(1.00000000E+00, _g0037);
        _TMP68 = max(0.00000000E+00, _TMP12);
        _TMP12 = min(1.00000000E+00, _TMP11);
        _TMP74 = max(0.00000000E+00, _TMP12);
        _corrected_rgb0037 = vec3(_TMP62, _TMP68, _TMP74);
    } else {
        if (_nes_clip_method == 1.00000000E+00) { // if begin
            _ratio0081 = 1.00000000E+00;
            if (_r0037 > 1.00000000E+00 || _g0037 > 1.00000000E+00 || _TMP11 > 1.00000000E+00) { // if begin
                _max10081 = _r0037;
                if (_g0037 > _r0037) { // if begin
                    _max10081 = _g0037;
                } // end if
                if (_TMP11 > _max10081) { // if begin
                    _max10081 = _TMP11;
                } // end if
                _ratio0081 = 1.00000000E+00/_max10081;
            } // end if
            _r0081 = _r0037*_ratio0081;
            _g0081 = _g0037*_ratio0081;
            _b0081 = _TMP11*_ratio0081;
            _TMP12 = min(1.00000000E+00, _r0081);
            _TMP82 = max(0.00000000E+00, _TMP12);
            _TMP12 = min(1.00000000E+00, _g0081);
            _TMP88 = max(0.00000000E+00, _TMP12);
            _TMP12 = min(1.00000000E+00, _b0081);
            _TMP94 = max(0.00000000E+00, _TMP12);
            _corrected_rgb0037 = vec3(_TMP82, _TMP88, _TMP94);
        } else {
            if (_nes_clip_method == 2.00000000E+00) { // if begin
                _r0101 = _r0037;
                _g0101 = _g0037;
                _b0101 = _TMP11;
                _ovr0101 = false;
                _ratio0101 = 1.00000000E+00;
                if (_r0037 > 1.00000000E+00 || _g0037 > 1.00000000E+00 || _TMP11 > 1.00000000E+00) { // if begin
                    _ovr0101 = true;
                    _max10101 = _r0037;
                    if (_g0037 > _r0037) { // if begin
                        _max10101 = _g0037;
                    } // end if
                    if (_TMP11 > _max10101) { // if begin
                        _max10101 = _TMP11;
                    } // end if
                    _ratio0101 = 1.00000000E+00/_max10101;
                } // end if
                if (_ovr0101) { // if begin
                    _r0101 = _r0037 - 1.00000000E+00;
                    _g0101 = _g0037 - 1.00000000E+00;
                    _b0101 = _TMP11 - 1.00000000E+00;
                    _r0101 = _r0101*_ratio0101;
                    _g0101 = _g0101*_ratio0101;
                    _b0101 = _b0101*_ratio0101;
                    _r0101 = _r0101 + 1.00000000E+00;
                    _g0101 = _g0101 + 1.00000000E+00;
                    _b0101 = _b0101 + 1.00000000E+00;
                } // end if
                _TMP12 = min(1.00000000E+00, _r0101);
                _TMP102 = max(0.00000000E+00, _TMP12);
                _TMP12 = min(1.00000000E+00, _g0101);
                _TMP108 = max(0.00000000E+00, _TMP12);
                _TMP12 = min(1.00000000E+00, _b0101);
                _TMP114 = max(0.00000000E+00, _TMP12);
                _corrected_rgb0037 = vec3(_TMP102, _TMP108, _TMP114);
            } // end if
        } // end if
    } // end if
    _ret_0 = vec4(_corrected_rgb0037.x, _corrected_rgb0037.y, _corrected_rgb0037.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
