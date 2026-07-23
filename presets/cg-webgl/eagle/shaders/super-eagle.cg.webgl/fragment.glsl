// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/eagle/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: eagle/shaders/super-eagle.cg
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
//var float4 VOUT.t1 : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t4 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VOUT.t5 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VOUT.t6 : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float4 VOUT.t7 : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
//var float4 VOUT.t8 : $vin.TEXCOORD7 : TEXCOORD7 : 0 : 1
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
    vec4 _t11;
    vec4 _t21;
    vec4 _t31;
    vec4 _t41;
    vec4 _t51;
    vec4 _t61;
    vec4 _t71;
    vec4 _t81;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP28;
vec3 _TMP30;
vec3 _TMP29;
vec4 _TMP14;
vec4 _TMP13;
vec4 _TMP11;
vec4 _TMP10;
vec4 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP2;
vec4 _TMP1;
uniform input _IN1;
vec2 _fp0037;
vec3 _p100037;
vec3 _p010037;
vec3 _p000037;
vec3 _p110037;
int _r10037;
vec2 _x0039;
float _TMP76;
float _TMP80;
float _TMP84;
float _TMP88;
float _TMP92;
float _TMP96;
float _TMP100;
float _TMP104;
float _TMP112;
float _TMP116;
float _TMP124;
float _TMP128;
int _x0137;
int _y0137;
int _r0137;
int _x0139;
int _y0139;
int _r0139;
int _x0141;
int _y0141;
int _r0141;
int _x0143;
int _y0143;
int _r0143;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0039 = gl_TexCoord[7].zw*_IN1._texture_size1;
    _fp0037 = fract(_x0039);
    _TMP1 = texture2D(_decal, gl_TexCoord[0].zw);
    _TMP2 = texture2D(_decal, gl_TexCoord[1].xy);
    _TMP4 = texture2D(_decal, gl_TexCoord[2].xy);
    _TMP5 = texture2D(_decal, gl_TexCoord[7].zw);
    _TMP6 = texture2D(_decal, gl_TexCoord[2].zw);
    _TMP7 = texture2D(_decal, gl_TexCoord[3].xy);
    _TMP8 = texture2D(_decal, gl_TexCoord[3].zw);
    _TMP9 = texture2D(_decal, gl_TexCoord[4].xy);
    _TMP10 = texture2D(_decal, gl_TexCoord[4].zw);
    _TMP11 = texture2D(_decal, gl_TexCoord[5].xy);
    _TMP13 = texture2D(_decal, gl_TexCoord[6].xy);
    _TMP14 = texture2D(_decal, gl_TexCoord[6].zw);
    _TMP76 = dot(_TMP1.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP80 = dot(_TMP2.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP84 = dot(_TMP4.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP88 = dot(_TMP5.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP92 = dot(_TMP6.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP96 = dot(_TMP8.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP100 = dot(_TMP9.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP104 = dot(_TMP10.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP112 = dot(_TMP13.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP116 = dot(_TMP14.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP124 = dot(_TMP7.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP128 = dot(_TMP11.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    if (_TMP88 != _TMP104) { // if begin
        if (_TMP100 == _TMP92) { // if begin
            _p100037 = _TMP9.xyz;
            _p010037 = _TMP9.xyz;
            if (_TMP96 == _TMP100 || _TMP92 == _TMP80) { // if begin
                _p000037 = 2.50000000E-01*(3.00000000E+00*_TMP9.xyz + _TMP5.xyz);
            } else {
                _p000037 = 5.00000000E-01*(_TMP5.xyz + _TMP6.xyz);
            } // end if
            if (_TMP92 == _TMP124 || _TMP100 == _TMP112) { // if begin
                _p110037 = 2.50000000E-01*(3.00000000E+00*_TMP9.xyz + _TMP10.xyz);
            } else {
                _p110037 = 5.00000000E-01*(_TMP9.xyz + _TMP10.xyz);
            } // end if
        } else {
            _p110037 = 1.25000000E-01*(6.00000000E+00*_TMP10.xyz + _TMP9.xyz + _TMP6.xyz);
            _p000037 = 1.25000000E-01*(6.00000000E+00*_TMP5.xyz + _TMP9.xyz + _TMP6.xyz);
            _p100037 = 1.25000000E-01*(6.00000000E+00*_TMP9.xyz + _TMP5.xyz + _TMP10.xyz);
            _p010037 = 1.25000000E-01*(6.00000000E+00*_TMP6.xyz + _TMP5.xyz + _TMP10.xyz);
        } // end if
    } else {
        if (_TMP100 != _TMP92) { // if begin
            _p000037 = _TMP5.xyz;
            _p110037 = _TMP5.xyz;
            if (_TMP76 == _TMP88 || _TMP104 == _TMP128) { // if begin
                _p010037 = 2.50000000E-01*(3.00000000E+00*_TMP5.xyz + _TMP6.xyz);
            } else {
                _p010037 = 5.00000000E-01*(_TMP5.xyz + _TMP6.xyz);
            } // end if
            if (_TMP104 == _TMP116 || _TMP84 == _TMP88) { // if begin
                _p100037 = 2.50000000E-01*(3.00000000E+00*_TMP5.xyz + _TMP9.xyz);
            } else {
                _p100037 = 5.00000000E-01*(_TMP9.xyz + _TMP10.xyz);
            } // end if
        } else {
            _x0137 = 0;
            _y0137 = 0;
            _r0137 = 0;
            if (_TMP92 == _TMP96) { // if begin
                _x0137 = 1;
            } else {
                if (_TMP88 == _TMP96) { // if begin
                    _y0137 = 1;
                } // end if
            } // end if
            if (_TMP92 == _TMP112) { // if begin
                _x0137 = _x0137 + 1;
            } else {
                if (_TMP88 == _TMP112) { // if begin
                    _y0137 = _y0137 + 1;
                } // end if
            } // end if
            if (_x0137 <= 1) { // if begin
                _r0137 = 1;
            } // end if
            if (_y0137 <= 1) { // if begin
                _r0137 = _r0137 - 1;
            } // end if
            _x0139 = 0;
            _y0139 = 0;
            _r0139 = 0;
            if (_TMP92 == _TMP84) { // if begin
                _x0139 = 1;
            } else {
                if (_TMP88 == _TMP84) { // if begin
                    _y0139 = 1;
                } // end if
            } // end if
            if (_TMP92 == _TMP76) { // if begin
                _x0139 = _x0139 + 1;
            } else {
                if (_TMP88 == _TMP76) { // if begin
                    _y0139 = _y0139 + 1;
                } // end if
            } // end if
            if (_x0139 <= 1) { // if begin
                _r0139 = 1;
            } // end if
            if (_y0139 <= 1) { // if begin
                _r0139 = _r0139 - 1;
            } // end if
            _r10037 = _r0137 + _r0139;
            _x0141 = 0;
            _y0141 = 0;
            _r0141 = 0;
            if (_TMP92 == _TMP116) { // if begin
                _x0141 = 1;
            } else {
                if (_TMP88 == _TMP116) { // if begin
                    _y0141 = 1;
                } // end if
            } // end if
            if (_TMP92 == _TMP128) { // if begin
                _x0141 = _x0141 + 1;
            } else {
                if (_TMP88 == _TMP128) { // if begin
                    _y0141 = _y0141 + 1;
                } // end if
            } // end if
            if (_x0141 <= 1) { // if begin
                _r0141 = 1;
            } // end if
            if (_y0141 <= 1) { // if begin
                _r0141 = _r0141 - 1;
            } // end if
            _r10037 = _r10037 + _r0141;
            _x0143 = 0;
            _y0143 = 0;
            _r0143 = 0;
            if (_TMP92 == _TMP80) { // if begin
                _x0143 = 1;
            } else {
                if (_TMP88 == _TMP80) { // if begin
                    _y0143 = 1;
                } // end if
            } // end if
            if (_TMP92 == _TMP124) { // if begin
                _x0143 = _x0143 + 1;
            } else {
                if (_TMP88 == _TMP124) { // if begin
                    _y0143 = _y0143 + 1;
                } // end if
            } // end if
            if (_x0143 <= 1) { // if begin
                _r0143 = 1;
            } // end if
            if (_y0143 <= 1) { // if begin
                _r0143 = _r0143 - 1;
            } // end if
            _r10037 = _r10037 + _r0143;
            if (_r10037 > 0) { // if begin
                _p100037 = _TMP9.xyz;
                _p010037 = _TMP9.xyz;
                _p110037 = 5.00000000E-01*(_TMP5.xyz + _TMP6.xyz);
                _p000037 = _p110037;
            } else {
                if (_r10037 < 0) { // if begin
                    _p000037 = _TMP5.xyz;
                    _p110037 = _TMP5.xyz;
                    _p100037 = 5.00000000E-01*(_TMP5.xyz + _TMP6.xyz);
                    _p010037 = _p100037;
                } else {
                    _p000037 = _TMP5.xyz;
                    _p110037 = _TMP5.xyz;
                    _p100037 = _TMP9.xyz;
                    _p010037 = _TMP9.xyz;
                } // end if
            } // end if
        } // end if
    } // end if
    if (_fp0037.x < 5.00000000E-01) { // if begin
        if (_fp0037.y < 5.00000000E-01) { // if begin
            _TMP29 = _p000037;
        } else {
            _TMP29 = _p100037;
        } // end if
        _TMP28 = _TMP29;
    } else {
        if (_fp0037.y < 5.00000000E-01) { // if begin
            _TMP30 = _p010037;
        } else {
            _TMP30 = _p110037;
        } // end if
        _TMP28 = _TMP30;
    } // end if
    _ret_0 = vec4(_TMP28.x, _TMP28.y, _TMP28.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
