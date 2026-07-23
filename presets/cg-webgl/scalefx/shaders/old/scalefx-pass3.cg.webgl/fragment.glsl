// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalefx/shaders/old -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalefx/shaders/old/scalefx-pass3.cg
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
//var float4 VAR.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VAR.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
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
    vec4 _t3;
    vec4 _t4;
    vec4 _Color;
};

vec4 _TMP17;
vec2 _TMP9;
vec2 _TMP10;
vec2 _TMP11;
vec2 _TMP12;
vec2 _TMP13;
vec2 _TMP14;
vec2 _TMP15;
vec2 _TMP16;
float _TMP1;
float _TMP4;
float _TMP7;
float _TMP8;
float _TMP5;
float _TMP6;
float _TMP2;
float _TMP3;
vec2 _TMP0;
vec4 _TMP19;
vec4 _TMP22;
vec4 _TMP21;
vec4 _TMP20;
vec4 _TMP18;
uniform sampler2D _decal1;
uniform input _IN1;
uniform prev _PASSPREV41;
vec4 _TMP29;
vec4 _a0032;
vec4 _c0032;
vec4 _a0034;
vec4 _TMP41;
vec4 _a0044;
vec4 _c0044;
vec4 _a0046;
vec2 _x0054;
vec2 _x0056;
uniform sampler2D _PASSPREV4;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _E;
    vec2 _fp;

    _E = texture2D(_decal1, gl_TexCoord[0].xy);
    _a0032 = _E*8.00000000E+01 + 5.00000000E-01;
    _a0034 = _a0032/vec4( 9.00000000E+00, 9.00000000E+00, 9.00000000E+00, 9.00000000E+00);
    _TMP20 = abs(_a0034);
    _TMP21 = fract(_TMP20);
    _TMP22 = abs(vec4( 9.00000000E+00, 9.00000000E+00, 9.00000000E+00, 9.00000000E+00));
    _c0032 = _TMP21*_TMP22;
    _TMP18 = vec4(_a0032.x < 0.00000000E+00 ? (-_c0032).x : _c0032.x, _a0032.y < 0.00000000E+00 ? (-_c0032).y : _c0032.y, _a0032.z < 0.00000000E+00 ? (-_c0032).z : _c0032.z, _a0032.w < 0.00000000E+00 ? (-_c0032).w : _c0032.w);
    _TMP29 = floor(_TMP18);
    _a0044 = _E*8.88888836E+00 + 5.55550009E-02;
    _a0046 = _a0044/vec4( 9.00000000E+00, 9.00000000E+00, 9.00000000E+00, 9.00000000E+00);
    _TMP20 = abs(_a0046);
    _TMP21 = fract(_TMP20);
    _TMP22 = abs(vec4( 9.00000000E+00, 9.00000000E+00, 9.00000000E+00, 9.00000000E+00));
    _c0044 = _TMP21*_TMP22;
    _TMP19 = vec4(_a0044.x < 0.00000000E+00 ? (-_c0044).x : _c0044.x, _a0044.y < 0.00000000E+00 ? (-_c0044).y : _c0044.y, _a0044.z < 0.00000000E+00 ? (-_c0044).z : _c0044.z, _a0044.w < 0.00000000E+00 ? (-_c0044).w : _c0044.w);
    _TMP41 = floor(_TMP19);
    _x0054 = gl_TexCoord[0].xy*_IN1._texture_size;
    _TMP0 = fract(_x0054);
    _x0056 = 3.00000000E+00*_TMP0;
    _fp = floor(_x0056);
    if (_fp.y == 0.00000000E+00) { // if begin
        if (_fp.x == 0.00000000E+00) { // if begin
            _TMP2 = _TMP29.x;
        } else {
            if (_fp.x == 1.00000000E+00) { // if begin
                _TMP3 = _TMP41.x;
            } else {
                _TMP3 = _TMP29.y;
            } // end if
            _TMP2 = _TMP3;
        } // end if
        _TMP1 = _TMP2;
    } else {
        if (_fp.y == 1.00000000E+00) { // if begin
            if (_fp.x == 0.00000000E+00) { // if begin
                _TMP5 = _TMP41.w;
            } else {
                if (_fp.x == 1.00000000E+00) { // if begin
                    _TMP6 = 0.00000000E+00;
                } else {
                    _TMP6 = _TMP41.y;
                } // end if
                _TMP5 = _TMP6;
            } // end if
            _TMP4 = _TMP5;
        } else {
            if (_fp.x == 0.00000000E+00) { // if begin
                _TMP7 = _TMP29.w;
            } else {
                if (_fp.x == 1.00000000E+00) { // if begin
                    _TMP8 = _TMP41.z;
                } else {
                    _TMP8 = _TMP29.z;
                } // end if
                _TMP7 = _TMP8;
            } // end if
            _TMP4 = _TMP7;
        } // end if
        _TMP1 = _TMP4;
    } // end if
    if (_TMP1 == 0.00000000E+00) { // if begin
        _TMP9 = gl_TexCoord[1].xw;
    } else {
        if (_TMP1 == 1.00000000E+00) { // if begin
            _TMP10 = gl_TexCoord[1].yw;
        } else {
            if (_TMP1 == 2.00000000E+00) { // if begin
                _TMP11 = gl_TexCoord[1].zw;
            } else {
                if (_TMP1 == 3.00000000E+00) { // if begin
                    _TMP12 = gl_TexCoord[2].xy;
                } else {
                    if (_TMP1 == 4.00000000E+00) { // if begin
                        _TMP13 = gl_TexCoord[2].zw;
                    } else {
                        if (_TMP1 == 5.00000000E+00) { // if begin
                            _TMP14 = gl_TexCoord[3].xy;
                        } else {
                            if (_TMP1 == 6.00000000E+00) { // if begin
                                _TMP15 = gl_TexCoord[3].zw;
                            } else {
                                if (_TMP1 == 7.00000000E+00) { // if begin
                                    _TMP16 = gl_TexCoord[4].xy;
                                } else {
                                    _TMP16 = gl_TexCoord[4].zw;
                                } // end if
                                _TMP15 = _TMP16;
                            } // end if
                            _TMP14 = _TMP15;
                        } // end if
                        _TMP13 = _TMP14;
                    } // end if
                    _TMP12 = _TMP13;
                } // end if
                _TMP11 = _TMP12;
            } // end if
            _TMP10 = _TMP11;
        } // end if
        _TMP9 = _TMP10;
    } // end if
    _TMP17 = texture2D(_PASSPREV4, _TMP9);
    gl_FragColor.xyz = _TMP17.xyz;
    return;
} // main end
