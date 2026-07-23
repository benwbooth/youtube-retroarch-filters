// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/ddt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: ddt/shaders/ddt-waterpaint.cg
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
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float2 VOUT.loc : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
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
    vec2 _texCoord1;
    vec4 _t11;
    vec2 _loc1;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP24;
vec3 _TMP23;
float _TMP22;
float _TMP21;
float _TMP20;
float _TMP19;
float _TMP18;
vec4 _TMP17;
vec4 _TMP16;
vec4 _TMP15;
vec4 _TMP14;
vec4 _TMP12;
vec4 _TMP11;
vec4 _TMP10;
vec4 _TMP9;
float _TMP8;
float _TMP7;
float _TMP6;
float _TMP5;
float _TMP25;
float _TMP26;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec2 _TMP0;
uniform input _IN1;
vec2 _pos0033;
vec2 _dir0033;
vec2 _g10033;
vec2 _g20033;
vec3 _B0033;
vec3 _C0033;
vec3 _D0033;
float _p0033;
float _q0033;
vec3 _color_old0033;
vec2 _delta0033;
vec3 _first0033;
vec3 _second0033;
vec3 _mid_horiz0033;
vec3 _mid_vert0033;
vec3 _res0033;
float _color0033;
vec3 _TMP310033;
vec2 _val0037;
vec2 _c0041;
vec2 _c0043;
vec2 _c0045;
float _TMP46;
float _TMP50;
float _TMP54;
float _TMP58;
float _TMP66;
vec2 _v0067;
float _TMP74;
vec2 _v0075;
float _a0083;
float _a0085;
float _a0087;
float _a0089;
vec2 _c0093;
vec2 _c0095;
vec2 _c0097;
vec2 _c0099;
vec2 _c0103;
vec2 _c0105;
vec2 _c0107;
vec2 _c0109;
float _x0111;
float _x0115;
float _x0119;
float _x0123;
float _x0127;
vec3 _a0133;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = fract(gl_TexCoord[2].xy);
    _pos0033 = _TMP0 - vec2( 5.00000000E-01, 5.00000000E-01);
    _val0037 = vec2(float((_pos0033.x > 0.00000000E+00)), float((_pos0033.y > 0.00000000E+00)));
    _dir0033 = _val0037 - vec2(float((_pos0033.x < 0.00000000E+00)), float((_pos0033.y < 0.00000000E+00)));
    _g10033 = _dir0033*gl_TexCoord[1].xy;
    _g20033 = _dir0033*gl_TexCoord[1].zw;
    _TMP1 = texture2D(_decal, gl_TexCoord[0].xy);
    _c0041 = gl_TexCoord[0].xy + _g10033;
    _TMP2 = texture2D(_decal, _c0041);
    _B0033 = _TMP2.xyz;
    _c0043 = gl_TexCoord[0].xy + _g20033;
    _TMP3 = texture2D(_decal, _c0043);
    _C0033 = _TMP3.xyz;
    _c0045 = gl_TexCoord[0].xy + _g10033 + _g20033;
    _TMP4 = texture2D(_decal, _c0045);
    _D0033 = _TMP4.xyz;
    _TMP46 = dot(_TMP1.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP50 = dot(_TMP2.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP54 = dot(_TMP3.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP58 = dot(_TMP4.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _p0033 = abs(_pos0033.x);
    _q0033 = abs(_pos0033.y);
    _v0067 = _g10033 - _pos0033;
    _TMP25 = dot(_v0067, _v0067);
    _TMP26 = inversesqrt(_TMP25);
    _TMP66 = 1.00000000E+00/_TMP26;
    _v0075 = _g20033 - _pos0033;
    _TMP25 = dot(_v0075, _v0075);
    _TMP26 = inversesqrt(_TMP25);
    _TMP74 = 1.00000000E+00/_TMP26;
    _a0083 = _TMP46 - _TMP58;
    _TMP5 = abs(_a0083);
    _a0085 = _TMP50 - _TMP54;
    _TMP6 = abs(_a0085);
    if (_TMP5 < _TMP6) { // if begin
        if (_TMP66 < _TMP74) { // if begin
            _C0033 = (_TMP1.xyz + _TMP4.xyz) - _TMP2.xyz;
        } else {
            if (_TMP66 > _TMP74) { // if begin
                _B0033 = (_TMP1.xyz + _TMP4.xyz) - _TMP3.xyz;
            } // end if
        } // end if
    } else {
        _a0087 = _TMP46 - _TMP58;
        _TMP7 = abs(_a0087);
        _a0089 = _TMP50 - _TMP54;
        _TMP8 = abs(_a0089);
        if (_TMP7 > _TMP8) { // if begin
            _D0033 = (_TMP2.xyz + _TMP3.xyz) - _TMP1.xyz;
        } // end if
    } // end if
    _color_old0033 = ((1.00000000E+00 - _p0033)*(1.00000000E+00 - _q0033))*_TMP1.xyz + (_p0033*(1.00000000E+00 - _q0033))*_B0033 + ((1.00000000E+00 - _p0033)*_q0033)*_C0033 + (_p0033*_q0033)*_D0033;
    _delta0033 = 5.00000000E-01/_IN1._texture_size1;
    _c0093 = gl_TexCoord[0].xy + vec2(-_delta0033.x, -_delta0033.y);
    _TMP9 = texture2D(_decal, _c0093);
    _c0095 = gl_TexCoord[0].xy + vec2(-_delta0033.x, 0.00000000E+00);
    _TMP10 = texture2D(_decal, _c0095);
    _c0097 = gl_TexCoord[0].xy + vec2(-_delta0033.x, _delta0033.y);
    _TMP11 = texture2D(_decal, _c0097);
    _c0099 = gl_TexCoord[0].xy + vec2(0.00000000E+00, -_delta0033.y);
    _TMP12 = texture2D(_decal, _c0099);
    _c0103 = gl_TexCoord[0].xy + vec2(0.00000000E+00, _delta0033.y);
    _TMP14 = texture2D(_decal, _c0103);
    _c0105 = gl_TexCoord[0].xy + vec2(_delta0033.x, -_delta0033.y);
    _TMP15 = texture2D(_decal, _c0105);
    _c0107 = gl_TexCoord[0].xy + vec2(_delta0033.x, 0.00000000E+00);
    _TMP16 = texture2D(_decal, _c0107);
    _c0109 = gl_TexCoord[0].xy + vec2(_delta0033.x, _delta0033.y);
    _TMP17 = texture2D(_decal, _c0109);
    _x0111 = gl_TexCoord[0].x*_IN1._texture_size1.x + 5.00000000E-01;
    _TMP18 = fract(_x0111);
    _first0033 = _TMP9.xyz + _TMP18*(_TMP15.xyz - _TMP9.xyz);
    _x0115 = gl_TexCoord[0].x*_IN1._texture_size1.x + 5.00000000E-01;
    _TMP19 = fract(_x0115);
    _second0033 = _TMP11.xyz + _TMP19*(_TMP17.xyz - _TMP11.xyz);
    _x0119 = gl_TexCoord[0].x*_IN1._texture_size1.x + 5.00000000E-01;
    _TMP20 = fract(_x0119);
    _mid_horiz0033 = _TMP10.xyz + _TMP20*(_TMP16.xyz - _TMP10.xyz);
    _x0123 = gl_TexCoord[0].y*_IN1._texture_size1.y + 5.00000000E-01;
    _TMP21 = fract(_x0123);
    _mid_vert0033 = _TMP12.xyz + _TMP21*(_TMP14.xyz - _TMP12.xyz);
    _x0127 = gl_TexCoord[0].y*_IN1._texture_size1.y + 5.00000000E-01;
    _TMP22 = fract(_x0127);
    _res0033 = _first0033 + _TMP22*(_second0033 - _first0033);
    _TMP23 = _mid_horiz0033 + 5.00000000E-01*(_mid_vert0033 - _mid_horiz0033);
    _a0133 = _res0033 - _TMP23;
    _TMP24 = abs(_a0133);
    _color0033 = (2.80000001E-01*(_res0033 + _mid_horiz0033 + _mid_vert0033) + 4.69999981E+00*_TMP24).x;
    _TMP310033 = (_color0033 + _color_old0033)/2.00000000E+00;
    _ret_0 = vec4(_TMP310033.x, _TMP310033.y, _TMP310033.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
