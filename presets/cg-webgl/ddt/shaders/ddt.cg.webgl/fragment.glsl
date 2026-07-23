// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/ddt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: ddt/shaders/ddt.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float2 VOUT.loc : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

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
    vec4 _t11;
    vec2 _loc1;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP5;
float _TMP6;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec2 _TMP0;
vec2 _pos0013;
vec2 _dir0013;
vec2 _g10013;
vec2 _g20013;
vec3 _B0013;
vec3 _C0013;
vec3 _D0013;
float _p0013;
float _q0013;
float _wd10013;
float _wd20013;
vec3 _color0013;
vec2 _val0017;
vec2 _c0021;
vec2 _c0023;
vec2 _c0025;
float _TMP26;
float _TMP30;
float _TMP34;
float _TMP38;
float _TMP46;
vec2 _v0047;
float _TMP54;
vec2 _v0055;
float _a0063;
float _a0065;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = fract(gl_TexCoord[2].xy);
    _pos0013 = _TMP0 - vec2( 5.00000000E-01, 5.00000000E-01);
    _val0017 = vec2(float((_pos0013.x > 0.00000000E+00)), float((_pos0013.y > 0.00000000E+00)));
    _dir0013 = _val0017 - vec2(float((_pos0013.x < 0.00000000E+00)), float((_pos0013.y < 0.00000000E+00)));
    _g10013 = _dir0013*gl_TexCoord[1].xy;
    _g20013 = _dir0013*gl_TexCoord[1].zw;
    _TMP1 = texture2D(_decal, gl_TexCoord[0].xy);
    _c0021 = gl_TexCoord[0].xy + _g10013;
    _TMP2 = texture2D(_decal, _c0021);
    _B0013 = _TMP2.xyz;
    _c0023 = gl_TexCoord[0].xy + _g20013;
    _TMP3 = texture2D(_decal, _c0023);
    _C0013 = _TMP3.xyz;
    _c0025 = gl_TexCoord[0].xy + _g10013 + _g20013;
    _TMP4 = texture2D(_decal, _c0025);
    _D0013 = _TMP4.xyz;
    _TMP26 = dot(_TMP1.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP30 = dot(_TMP2.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP34 = dot(_TMP3.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP38 = dot(_TMP4.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _p0013 = abs(_pos0013.x);
    _q0013 = abs(_pos0013.y);
    _v0047 = _g10013 - _pos0013;
    _TMP5 = dot(_v0047, _v0047);
    _TMP6 = inversesqrt(_TMP5);
    _TMP46 = 1.00000000E+00/_TMP6;
    _v0055 = _g20013 - _pos0013;
    _TMP5 = dot(_v0055, _v0055);
    _TMP6 = inversesqrt(_TMP5);
    _TMP54 = 1.00000000E+00/_TMP6;
    _a0063 = _TMP26 - _TMP38;
    _wd10013 = abs(_a0063);
    _a0065 = _TMP30 - _TMP34;
    _wd20013 = abs(_a0065);
    if (_wd10013 < _wd20013) { // if begin
        if (_TMP46 < _TMP54) { // if begin
            _C0013 = (_TMP1.xyz + _TMP4.xyz) - _TMP2.xyz;
        } else {
            _B0013 = (_TMP1.xyz + _TMP4.xyz) - _TMP3.xyz;
        } // end if
    } else {
        if (_wd10013 > _wd20013) { // if begin
            _D0013 = (_TMP2.xyz + _TMP3.xyz) - _TMP1.xyz;
        } // end if
    } // end if
    _color0013 = ((1.00000000E+00 - _p0013)*(1.00000000E+00 - _q0013))*_TMP1.xyz + (_p0013*(1.00000000E+00 - _q0013))*_B0013 + ((1.00000000E+00 - _p0013)*_q0013)*_C0013 + (_p0013*_q0013)*_D0013;
    _ret_0 = vec4(_color0013.x, _color0013.y, _color0013.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
