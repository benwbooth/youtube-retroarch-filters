// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalefx/shaders/old -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalefx/shaders/old/scalefx-hybrid-pass3.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//semantic main_fragment.PASSPREV4
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float2 PASSPREV4.texture_size : $vin. :  : 3 : 0
//var float2 PASSPREV4.tex_coord : $vin. :  : 3 : 0
//var sampler2D PASSPREV4.texture :  : _PASSPREV4 : 3 : 1
//var float2 VAR.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VAR.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VAR.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VAR.Color : $vin.COLOR :  : 0 : 0
//var float2 PASSPREV4.texture_size : $vin. :  : 3 : 0
//var float2 PASSPREV4.tex_coord : $vin. :  : 3 : 0
//var sampler2D PASSPREV4.texture :  : _PASSPREV4 : 3 : 1
//var float3 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
};

struct prev {
    vec2 _texture_size1;
    vec2 _tex_coord;
    sampler2D _texture;
};

struct out_vertex {
    vec2 _texCoord;
    vec4 _t1;
    vec4 _t2;
    vec4 _Color;
};

vec4 _TMP13;
vec2 _TMP9;
vec2 _TMP10;
vec2 _TMP11;
vec2 _TMP12;
float _TMP1;
float _TMP4;
float _TMP7;
float _TMP8;
float _TMP5;
float _TMP6;
float _TMP2;
float _TMP3;
vec2 _TMP0;
vec4 _TMP15;
vec4 _TMP18;
vec4 _TMP17;
vec4 _TMP16;
vec4 _TMP14;
uniform sampler2D _decal1;
uniform input _IN1;
uniform prev _PASSPREV41;
vec4 _TMP25;
vec4 _a0028;
vec4 _c0028;
vec4 _a0030;
vec4 _TMP37;
vec4 _a0040;
vec4 _c0040;
vec4 _a0042;
vec2 _x0050;
vec2 _x0052;
uniform sampler2D _PASSPREV4;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _E;
    vec2 _fp;

    _E = texture2D(_decal1, gl_TexCoord[0].xy);
    _a0028 = _E*2.40000000E+01 + 5.00000000E-01;
    _a0030 = _a0028/vec4( 5.00000000E+00, 5.00000000E+00, 5.00000000E+00, 5.00000000E+00);
    _TMP16 = abs(_a0030);
    _TMP17 = fract(_TMP16);
    _TMP18 = abs(vec4( 5.00000000E+00, 5.00000000E+00, 5.00000000E+00, 5.00000000E+00));
    _c0028 = _TMP17*_TMP18;
    _TMP14 = vec4(_a0028.x < 0.00000000E+00 ? (-_c0028).x : _c0028.x, _a0028.y < 0.00000000E+00 ? (-_c0028).y : _c0028.y, _a0028.z < 0.00000000E+00 ? (-_c0028).z : _c0028.z, _a0028.w < 0.00000000E+00 ? (-_c0028).w : _c0028.w);
    _TMP25 = floor(_TMP14);
    _a0040 = _E*4.80000019E+00 + 1.00000001E-01;
    _a0042 = _a0040/vec4( 5.00000000E+00, 5.00000000E+00, 5.00000000E+00, 5.00000000E+00);
    _TMP16 = abs(_a0042);
    _TMP17 = fract(_TMP16);
    _TMP18 = abs(vec4( 5.00000000E+00, 5.00000000E+00, 5.00000000E+00, 5.00000000E+00));
    _c0040 = _TMP17*_TMP18;
    _TMP15 = vec4(_a0040.x < 0.00000000E+00 ? (-_c0040).x : _c0040.x, _a0040.y < 0.00000000E+00 ? (-_c0040).y : _c0040.y, _a0040.z < 0.00000000E+00 ? (-_c0040).z : _c0040.z, _a0040.w < 0.00000000E+00 ? (-_c0040).w : _c0040.w);
    _TMP37 = floor(_TMP15);
    _x0050 = gl_TexCoord[0].xy*_IN1._texture_size;
    _TMP0 = fract(_x0050);
    _x0052 = 3.00000000E+00*_TMP0;
    _fp = floor(_x0052);
    if (_fp.y == 0.00000000E+00) { // if begin
        if (_fp.x == 0.00000000E+00) { // if begin
            _TMP2 = _TMP25.x;
        } else {
            if (_fp.x == 1.00000000E+00) { // if begin
                _TMP3 = _TMP37.x;
            } else {
                _TMP3 = _TMP25.y;
            } // end if
            _TMP2 = _TMP3;
        } // end if
        _TMP1 = _TMP2;
    } else {
        if (_fp.y == 1.00000000E+00) { // if begin
            if (_fp.x == 0.00000000E+00) { // if begin
                _TMP5 = _TMP37.w;
            } else {
                if (_fp.x == 1.00000000E+00) { // if begin
                    _TMP6 = 0.00000000E+00;
                } else {
                    _TMP6 = _TMP37.y;
                } // end if
                _TMP5 = _TMP6;
            } // end if
            _TMP4 = _TMP5;
        } else {
            if (_fp.x == 0.00000000E+00) { // if begin
                _TMP7 = _TMP25.w;
            } else {
                if (_fp.x == 1.00000000E+00) { // if begin
                    _TMP8 = _TMP37.z;
                } else {
                    _TMP8 = _TMP25.z;
                } // end if
                _TMP7 = _TMP8;
            } // end if
            _TMP4 = _TMP7;
        } // end if
        _TMP1 = _TMP4;
    } // end if
    if (_TMP1 == 0.00000000E+00) { // if begin
        _TMP9 = gl_TexCoord[1].yw;
    } else {
        if (_TMP1 == 1.00000000E+00) { // if begin
            _TMP10 = gl_TexCoord[1].xw;
        } else {
            if (_TMP1 == 2.00000000E+00) { // if begin
                _TMP11 = gl_TexCoord[1].zw;
            } else {
                if (_TMP1 == 3.00000000E+00) { // if begin
                    _TMP12 = gl_TexCoord[2].xy;
                } else {
                    _TMP12 = gl_TexCoord[2].zw;
                } // end if
                _TMP11 = _TMP12;
            } // end if
            _TMP10 = _TMP11;
        } // end if
        _TMP9 = _TMP10;
    } // end if
    _TMP13 = texture2D(_PASSPREV4, _TMP9);
    gl_FragColor.xyz = _TMP13.xyz;
    return;
} // main end
