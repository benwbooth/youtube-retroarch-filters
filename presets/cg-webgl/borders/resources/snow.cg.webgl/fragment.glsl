// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/borders/resources -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: borders/resources/snow.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic aspect_x
//semantic aspect_y
//semantic integer_scale
//semantic overscale
//semantic scanline_toggle
//semantic THICKNESS
//semantic DARKNESS
//semantic interp_toggle
//semantic R
//semantic G
//semantic B
//semantic OS_MASK_TOP
//semantic OS_MASK_BOTTOM
//semantic OS_MASK_LEFT
//semantic OS_MASK_RIGHT
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size2 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size4 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size2 : 1 : 1
//var float IN.frame_count :  : _IN1._frame_count2 : 1 : 1
//var float IN.frame_direction :  :  : 1 : 0
//var float scanline_toggle :  : _scanline_toggle : -1 : 1
//var float THICKNESS :  : _THICKNESS : -1 : 1
//var float DARKNESS :  : _DARKNESS : -1 : 1
//var float interp_toggle :  : _interp_toggle : -1 : 1
//var float R :  : _R : -1 : 1
//var float G :  : _G : -1 : 1
//var float B :  : _B : -1 : 1
//var float OS_MASK_TOP :  : _OS_MASK_TOP : -1 : 1
//var float OS_MASK_BOTTOM :  : _OS_MASK_BOTTOM : -1 : 1
//var float OS_MASK_LEFT :  : _OS_MASK_LEFT : -1 : 1
//var float OS_MASK_RIGHT :  : _OS_MASK_RIGHT : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD : TEXCOORD : 0 : 1
//var float2 VOUT.tex_border : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size2;
    vec2 _texture_size4;
    vec2 _output_size2;
    float _frame_count2;
    float _frame_direction;
};

struct orig {
    vec2 _video_size3;
    vec2 _texture_size5;
    vec2 _output_size3;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size4;
    vec2 _texture_size6;
    vec2 _output_size4;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord;
    vec2 _tex_border1;
};

vec4 _TMP19;
vec2 _TMP1;
float _TMP18;
float _TMP27;
float _TMP17;
float _TMP16;
float _TMP15;
float _TMP14;
vec2 _TMP13;
vec2 _TMP12;
vec2 _TMP11;
vec2 _TMP10;
vec2 _TMP26;
vec2 _TMP25;
vec2 _TMP24;
vec3 _TMP9;
vec3 _TMP7;
vec3 _TMP6;
vec2 _TMP5;
float _TMP3;
float _TMP23;
float _TMP22;
float _TMP21;
float _TMP20;
float _TMP2;
uniform input _IN1;
vec4 _TMP50;
vec4 _effect0051;
vec4 _frame0051;
vec3 _acc0053;
float _dof0053;
int _i10053;
float _fi10053;
vec2 _q10053;
vec2 _uv0053;
vec3 _n10053;
vec3 _m10053;
vec3 _mp10053;
vec3 _r10053;
vec2 _s10053;
float _d10053;
float _edge10053;
float _acc_mod10053;
float _a0055;
float _a0057;
float _c0059;
vec3 _r0073;
vec2 _c0087;
vec2 _a0095;
vec2 _x0097;
vec2 _a0099;
float _a0101;
float _b0101;
float _a0105;
float _a0107;
float _b0109;
float _x0111;
float _TMP112;
vec2 _p0119;
vec2 _i0119;
vec2 _f0119;
float _scale_factor0125;
float _TMP126;
float _x0127;
float _x0131;
uniform float _scanline_toggle;
uniform float _THICKNESS;
uniform float _DARKNESS;
uniform float _interp_toggle;
uniform float _R;
uniform float _G;
uniform float _B;
uniform float _OS_MASK_TOP;
uniform float _OS_MASK_BOTTOM;
uniform float _OS_MASK_LEFT;
uniform float _OS_MASK_RIGHT;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _uv0053 = gl_TexCoord[1].xy*(_IN1._texture_size4/_IN1._video_size2)*vec2(_IN1._output_size2.x/_IN1._output_size2.y, 1.00000000E+00);
    _acc0053 = vec3(_R, _G, _B);
    _a0055 = _IN1._frame_count2*1.00000001E-01;
    _TMP2 = sin(_a0055);
    _dof0053 = 5.00000000E+00*_TMP2;
    _i10053 = 0;
    for (; float(_i10053) < 1.50000000E+01; _i10053 = _i10053 + 1) { // for begin
        _fi10053 = float(_i10053);
        _q10053 = _uv0053*(1.00000000E+00 + _fi10053);
        _a0057 = _fi10053*7.23891687E+00;
        _TMP3 = abs(_a0057);
        _TMP20 = abs(_TMP3);
        _TMP21 = fract(_TMP20);
        _TMP22 = abs(1.00000000E+00);
        _c0059 = _TMP21*_TMP22;
        if (_TMP3 < 0.00000000E+00) { // if begin
            _TMP23 = -_c0059;
        } else {
            _TMP23 = _c0059;
        } // end if
        _q10053 = _q10053 + vec2(_q10053.y*(_TMP23 - 5.00000000E-01), (-2.99999993E-02*_IN1._frame_count2)/(1.00000000E+00 + _fi10053*2.99999993E-02));
        _TMP5 = floor(_q10053);
        _n10053 = vec3(_TMP5.x, _TMP5.y, 3.11889992E+01 + _fi10053);
        _TMP6 = floor(_n10053);
        _TMP7 = fract(_n10053);
        _m10053 = _TMP6*9.99999975E-06 + _TMP7;
        _r0073.x = dot(vec3( 1.33231220E+01, 2.11212006E+01, 2.18111992E+01), _m10053);
        _r0073.y = dot(vec3( 2.35112000E+01, 2.87311993E+01, 1.47212000E+01), _m10053);
        _r0073.z = dot(vec3( 2.17112293E+01, 1.19312000E+01, 6.13933983E+01), _m10053);
        _TMP9 = fract(_r0073);
        _mp10053 = (3.14159004E+04 + _m10053)/_TMP9;
        _r10053 = fract(_mp10053);
        _TMP10 = abs(_q10053);
        _TMP24 = abs(_TMP10);
        _TMP25 = fract(_TMP24);
        _TMP26 = abs(vec2( 1.00000000E+00, 1.00000000E+00));
        _c0087 = _TMP25*_TMP26;
        _TMP11 = vec2(_TMP10.x < 0.00000000E+00 ? (-_c0087).x : _c0087.x, _TMP10.y < 0.00000000E+00 ? (-_c0087).y : _c0087.y);
        _a0095 = ((_TMP11 - 5.00000000E-01) + 8.99999976E-01*_r10053.xy) - 4.49999988E-01;
        _s10053 = abs(_a0095);
        _x0097 = 1.00000000E+01*_q10053.yx;
        _TMP12 = fract(_x0097);
        _a0099 = 2.00000000E+00*_TMP12 - 1.00000000E+00;
        _TMP13 = abs(_a0099);
        _s10053 = _s10053 + 9.99999978E-03*_TMP13;
        _a0101 = _s10053.x - _s10053.y;
        _b0101 = _s10053.x + _s10053.y;
        _TMP14 = max(_a0101, _b0101);
        _TMP15 = max(_s10053.x, _s10053.y);
        _d10053 = (6.00000024E-01*_TMP14 + _TMP15) - 9.99999978E-03;
        _a0105 = (_fi10053 - 5.00000000E+00) - _dof0053;
        _TMP16 = abs(_a0105);
        _a0107 = 5.00000000E-01*_TMP16;
        _TMP17 = min(_a0107, 1.00000000E+00);
        _edge10053 = 5.00000007E-02 + 5.00000007E-02*_TMP17;
        _b0109 = -_edge10053;
        _x0111 = (_d10053 - _edge10053)/(_b0109 - _edge10053);
        _TMP27 = min(1.00000000E+00, _x0111);
        _TMP112 = max(0.00000000E+00, _TMP27);
        _TMP18 = _TMP112*_TMP112*(3.00000000E+00 - 2.00000000E+00*_TMP112);
        _acc_mod10053 = _TMP18*(_r10053.x/(1.00000000E+00 + 1.99999996E-02*_fi10053));
        _acc0053 = _acc0053 + vec3(_acc_mod10053, _acc_mod10053, _acc_mod10053);
    } // end for
    _effect0051 = vec4(_acc0053.x, _acc0053.y, _acc0053.z, 1.00000000E+00);
    if (_interp_toggle < 5.00000000E-01) { // if begin
        _TMP1 = gl_TexCoord[0].xy;
    } else {
        _p0119 = gl_TexCoord[0].xy*_IN1._texture_size4.xy + vec2( 5.00000000E-01, 5.00000000E-01);
        _i0119 = floor(_p0119);
        _f0119 = _p0119 - _i0119;
        _f0119 = _f0119*_f0119*_f0119*_f0119*(_f0119*(_f0119*(-2.00000000E+01*_f0119 + vec2( 7.00000000E+01, 7.00000000E+01)) - vec2( 8.40000000E+01, 8.40000000E+01)) + vec2( 3.50000000E+01, 3.50000000E+01));
        _p0119 = _i0119 + _f0119;
        _p0119 = (_p0119 - vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size4;
        _TMP1 = _p0119;
    } // end if
    _frame0051 = texture2D(_decal, _TMP1);
    _x0127 = gl_TexCoord[0].y*_IN1._texture_size4.y;
    _TMP126 = fract(_x0127);
    _x0131 = _IN1._output_size2.y/_IN1._video_size2.y + 4.99900013E-01;
    _scale_factor0125 = floor(_x0131);
    if (_scanline_toggle > 5.00000000E-01 && _TMP126 < (1.00000000E+00/_scale_factor0125)*_THICKNESS) { // if begin
        _TMP19 = _frame0051*vec4(1.00000000E+00 - _DARKNESS, 1.00000000E+00 - _DARKNESS, 1.00000000E+00 - _DARKNESS, 1.00000000E+00 - _DARKNESS);
    } else {
        _TMP19 = _frame0051;
    } // end if
    if ((gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).x < 1.00000000E+00 - _OS_MASK_RIGHT && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).x > _OS_MASK_LEFT && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).y < 1.00000000E+00 - _OS_MASK_BOTTOM && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).y > _OS_MASK_TOP) { // if begin
        _TMP50 = _TMP19;
    } else {
        _TMP50 = _effect0051;
    } // end if
    gl_FragColor = _TMP50;
    return;
} // main end
