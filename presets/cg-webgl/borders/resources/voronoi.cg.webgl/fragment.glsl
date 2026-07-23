// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/borders/resources -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: borders/resources/voronoi.cg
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
//semantic OS_MASK_TOP
//semantic OS_MASK_BOTTOM
//semantic OS_MASK_LEFT
//semantic OS_MASK_RIGHT
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size2 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size4 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size2 : 1 : 1
//var float IN.frame_count :  : _IN1._frame_count3 : 1 : 1
//var float IN.frame_direction :  :  : 1 : 0
//var float scanline_toggle :  : _scanline_toggle : -1 : 1
//var float THICKNESS :  : _THICKNESS : -1 : 1
//var float DARKNESS :  : _DARKNESS : -1 : 1
//var float interp_toggle :  : _interp_toggle : -1 : 1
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
    float _frame_count3;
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

vec4 _TMP13;
vec2 _TMP2;
float _TMP12;
float _TMP11;
float _TMP29;
float _TMP10;
float _TMP9;
float _TMP8;
float _TMP7;
float _TMP6;
vec3 _TMP19;
float _TMP18;
vec3 _TMP17;
float _TMP28;
float _TMP27;
float _TMP26;
float _TMP15;
float _TMP25;
vec2 _TMP14;
float _TMP24;
float _TMP23;
vec2 _TMP22;
float _TMP21;
float _TMP20;
float _TMP5;
uniform input _IN1;
vec4 _TMP47;
vec4 _effect0048;
vec4 _frame0048;
vec2 _p0050;
vec2 _uv0050;
float _k0050;
vec3 _col0050;
float _a0056;
vec2 _n0058;
vec2 _x0058;
vec2 _f0058;
vec4 _m0058;
int _j10058;
int _i10058;
vec2 _g10058;
vec2 _o10058;
float _d10058;
vec3 _col10058;
float _h10058;
vec2 _TMP63;
vec2 _p0064;
vec2 _x0076;
vec2 _x0078;
vec2 _a0084;
vec2 _a0086;
float _TMP87;
float _x0092;
vec3 _x0094;
float _x0102;
float _TMP105;
float _a0122;
float _x0126;
float _TMP127;
float _a0134;
float _x0138;
float _TMP139;
vec2 _p0146;
vec2 _i0146;
vec2 _f0146;
float _scale_factor0152;
float _TMP153;
float _x0154;
float _x0158;
uniform float _scanline_toggle;
uniform float _THICKNESS;
uniform float _DARKNESS;
uniform float _interp_toggle;
uniform float _OS_MASK_TOP;
uniform float _OS_MASK_BOTTOM;
uniform float _OS_MASK_LEFT;
uniform float _OS_MASK_RIGHT;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _uv0050 = gl_TexCoord[1].xy*(_IN1._texture_size4/_IN1._video_size2)*vec2((_IN1._output_size2.x/_IN1._output_size2.y)*5.00000000E-01, 1.00000000E+00);
    _p0050 = _uv0050*vec2( 2.00000000E+00, 1.00000000E+00);
    _a0056 = 1.57077499E-02*_IN1._frame_count3;
    _TMP5 = cos(_a0056);
    _k0050 = 5.00000000E-01 - 5.00000000E-01*_TMP5;
    _x0058 = 6.00000000E+00*_p0050;
    _n0058 = floor(_x0058);
    _f0058 = fract(_x0058);
    _m0058 = vec4( 8.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _j10058 = -1;
    for (; _j10058 <= 2; _j10058 = _j10058 + 1) { // for begin
        _i10058 = -1;
        for (; _i10058 <= 2; _i10058 = _i10058 + 1) { // for begin
            _g10058 = vec2(float(_i10058), float(_j10058));
            _p0064 = _n0058 + _g10058;
            _TMP20 = dot(_p0064, vec2( 1.27099998E+02, 3.11700012E+02));
            _TMP21 = dot(_p0064, vec2( 2.69500000E+02, 1.83300003E+02));
            _p0064 = vec2(_TMP20, _TMP21);
            _TMP23 = sin(_p0064.x);
            _TMP24 = sin(_p0064.y);
            _TMP22 = vec2(_TMP23, _TMP24);
            _x0076 = _TMP22*4.37585469E+04;
            _TMP63 = fract(_x0076);
            _x0078 = 9.99999978E-03*_IN1._frame_count3 + 6.28310013E+00*_TMP63;
            _TMP23 = sin(_x0078.x);
            _TMP24 = sin(_x0078.y);
            _TMP14 = vec2(_TMP23, _TMP24);
            _o10058 = 5.00000000E-01 + 5.00000000E-01*_TMP14;
            _a0084 = (_g10058 - _f0058) + _o10058;
            _d10058 = length(_a0084);
            _a0086 = _n0058 + _g10058;
            _TMP15 = dot(_a0086, vec2( 7.00000000E+00, 1.13000000E+02));
            _TMP25 = sin(_TMP15);
            _x0092 = _TMP25*4.37585469E+04;
            _TMP87 = fract(_x0092);
            _x0094 = (_TMP87*2.50000000E+00 + 3.50000000E+00) + vec3( 2.00000000E+00, 3.00000000E+00, 0.00000000E+00);
            _TMP26 = sin(_x0094.x);
            _TMP27 = sin(_x0094.y);
            _TMP28 = sin(_x0094.z);
            _TMP17 = vec3(_TMP26, _TMP27, _TMP28);
            _col10058 = 5.00000000E-01 + 5.00000000E-01*_TMP17;
            _x0102 = 5.00000000E-01 + (5.00000000E-01*(_m0058.x - _d10058))/_k0050;
            _TMP29 = min(1.00000000E+00, _x0102);
            _TMP105 = max(0.00000000E+00, _TMP29);
            _h10058 = _TMP105*_TMP105*(3.00000000E+00 - 2.00000000E+00*_TMP105);
            _TMP18 = _m0058.x + _h10058*(_d10058 - _m0058.x);
            _m0058.x = _TMP18 - (_h10058*(1.00000000E+00 - _h10058)*_k0050)/(1.00000000E+00 + 3.00000000E+00*_k0050);
            _TMP19 = _m0058.yzw + _h10058*(_col10058 - _m0058.yzw);
            _m0058.yzw = _TMP19 - (_h10058*(1.00000000E+00 - _h10058)*_k0050)/(1.00000000E+00 + 3.00000000E+00*_k0050);
        } // end for
    } // end for
    _TMP6 = float((3.30000013E-01 >= _p0050.y));
    _col0050 = _m0058.yzw*(1.00000000E+00 - 8.00000012E-01*_m0058.x*_TMP6);
    _TMP7 = float((6.60000026E-01 >= _p0050.y));
    _TMP8 = _m0058.x + _TMP7*(1.00000000E+00 - _m0058.x);
    _col0050 = _col0050*_TMP8;
    _a0122 = _p0050.y - 3.30000013E-01;
    _TMP9 = abs(_a0122);
    _x0126 = (_TMP9 - 4.99999989E-03)/2.00000033E-03;
    _TMP29 = min(1.00000000E+00, _x0126);
    _TMP127 = max(0.00000000E+00, _TMP29);
    _TMP10 = _TMP127*_TMP127*(3.00000000E+00 - 2.00000000E+00*_TMP127);
    _col0050 = _col0050*_TMP10;
    _a0134 = _p0050.y - 6.60000026E-01;
    _TMP11 = abs(_a0134);
    _x0138 = (_TMP11 - 4.99999989E-03)/2.00000033E-03;
    _TMP29 = min(1.00000000E+00, _x0138);
    _TMP139 = max(0.00000000E+00, _TMP29);
    _TMP12 = _TMP139*_TMP139*(3.00000000E+00 - 2.00000000E+00*_TMP139);
    _col0050 = _col0050*_TMP12;
    _effect0048 = vec4(_col0050.x, _col0050.y, _col0050.z, 1.00000000E+00);
    if (_interp_toggle < 5.00000000E-01) { // if begin
        _TMP2 = gl_TexCoord[0].xy;
    } else {
        _p0146 = gl_TexCoord[0].xy*_IN1._texture_size4.xy + vec2( 5.00000000E-01, 5.00000000E-01);
        _i0146 = floor(_p0146);
        _f0146 = _p0146 - _i0146;
        _f0146 = _f0146*_f0146*_f0146*_f0146*(_f0146*(_f0146*(-2.00000000E+01*_f0146 + vec2( 7.00000000E+01, 7.00000000E+01)) - vec2( 8.40000000E+01, 8.40000000E+01)) + vec2( 3.50000000E+01, 3.50000000E+01));
        _p0146 = _i0146 + _f0146;
        _p0146 = (_p0146 - vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size4;
        _TMP2 = _p0146;
    } // end if
    _frame0048 = texture2D(_decal, _TMP2);
    _x0154 = gl_TexCoord[0].y*_IN1._texture_size4.y;
    _TMP153 = fract(_x0154);
    _x0158 = _IN1._output_size2.y/_IN1._video_size2.y + 4.99900013E-01;
    _scale_factor0152 = floor(_x0158);
    if (_scanline_toggle > 5.00000000E-01 && _TMP153 < (1.00000000E+00/_scale_factor0152)*_THICKNESS) { // if begin
        _TMP13 = _frame0048*vec4(1.00000000E+00 - _DARKNESS, 1.00000000E+00 - _DARKNESS, 1.00000000E+00 - _DARKNESS, 1.00000000E+00 - _DARKNESS);
    } else {
        _TMP13 = _frame0048;
    } // end if
    if ((gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).x < 1.00000000E+00 - _OS_MASK_RIGHT && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).x > _OS_MASK_LEFT && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).y < 1.00000000E+00 - _OS_MASK_BOTTOM && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).y > _OS_MASK_TOP) { // if begin
        _TMP47 = _TMP13;
    } else {
        _TMP47 = _effect0048;
    } // end if
    gl_FragColor = _TMP47;
    return;
} // main end
