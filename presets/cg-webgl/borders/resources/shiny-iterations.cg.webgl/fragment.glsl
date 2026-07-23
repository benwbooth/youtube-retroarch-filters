// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/borders/resources -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: borders/resources/shiny-iterations.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic aspect_x
//semantic aspect_y
//semantic SPEED
//semantic integer_scale
//semantic overscale
//semantic scanline_toggle
//semantic THICKNESS
//semantic DARKNESS
//semantic interp_toggle
//semantic COL_SHFT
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
//var float SPEED :  : _SPEED : -1 : 1
//var float scanline_toggle :  : _scanline_toggle : -1 : 1
//var float THICKNESS :  : _THICKNESS : -1 : 1
//var float DARKNESS :  : _DARKNESS : -1 : 1
//var float interp_toggle :  : _interp_toggle : -1 : 1
//var float COL_SHFT :  : _COL_SHFT : -1 : 1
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

vec4 _TMP25;
vec2 _TMP3;
float _TMP24;
float _TMP23;
float _TMP22;
float _TMP35;
float _TMP34;
float _TMP33;
float _TMP21;
float _TMP20;
float _TMP19;
float _TMP18;
float _TMP32;
float _TMP31;
float _TMP28;
float _TMP30;
float _TMP29;
vec2 _TMP16;
vec2 _TMP15;
float _TMP27;
float _TMP26;
vec2 _TMP14;
float _TMP13;
vec2 _TMP11;
vec2 _TMP10;
vec2 _TMP9;
float _TMP8;
vec2 _TMP6;
vec2 _TMP5;
vec2 _TMP4;
uniform input _IN1;
vec4 _TMP55;
vec4 _effect0056;
vec4 _frame0056;
vec2 _pc0058;
vec2 _uv0058;
vec2 _pa0058;
vec2 _pb0058;
vec2 _zc0058;
vec3 _fc0058;
int _i10058;
float _d10058;
vec2 _za0058;
vec3 _fa0058;
int _j10058;
float _d20058;
vec2 _zb0058;
vec3 _fb0058;
int _k10058;
float _d30058;
vec3 _col0058;
vec3 _nor0058;
vec2 _x0060;
vec2 _x0066;
vec2 _x0072;
vec2 _a0078;
vec2 _b0078;
float _t30080;
float _x0080;
float _t10080;
float _y0080;
float _t00080;
float _t40080;
vec2 _x0096;
vec2 _x0102;
vec2 _x0108;
vec2 _a0114;
vec2 _b0114;
float _t30116;
float _x0116;
float _t10116;
float _y0116;
float _t00116;
float _t40116;
vec2 _x0132;
vec2 _x0138;
vec2 _x0144;
vec2 _a0150;
vec2 _b0150;
float _t30152;
float _x0152;
float _t10152;
float _y0152;
float _t00152;
float _t40152;
float _a0170;
float _x0174;
float _TMP175;
vec3 _v0186;
float _TMP193;
float _x0194;
vec2 _p0204;
vec2 _i0204;
vec2 _f0204;
float _scale_factor0210;
float _TMP211;
float _x0212;
float _x0216;
uniform float _SPEED;
uniform float _scanline_toggle;
uniform float _THICKNESS;
uniform float _DARKNESS;
uniform float _interp_toggle;
uniform float _COL_SHFT;
uniform float _OS_MASK_TOP;
uniform float _OS_MASK_BOTTOM;
uniform float _OS_MASK_LEFT;
uniform float _OS_MASK_RIGHT;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _uv0058 = gl_TexCoord[1].xy*(_IN1._texture_size4/_IN1._video_size2)*vec2(_IN1._output_size2.x/_IN1._output_size2.y, 1.00000000E+00);
    _pc0058 = _uv0058*5.00000000E+00;
    _pa0058 = _pc0058 + vec2( 3.99999991E-02, 0.00000000E+00);
    _pb0058 = _pc0058 + vec2( 0.00000000E+00, 3.99999991E-02);
    _zc0058 = _pc0058;
    _fc0058 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _i10058 = 0;
    for (; _i10058 < 8; _i10058 = _i10058 + 1) { // for begin
        _x0060 = _zc0058.yx + _IN1._frame_count2*9.99999978E-03*_SPEED;
        _TMP26 = cos(_x0060.x);
        _TMP27 = cos(_x0060.y);
        _TMP4 = vec2(_TMP26, _TMP27);
        _x0066 = _zc0058.yx + _TMP4;
        _TMP26 = cos(_x0066.x);
        _TMP27 = cos(_x0066.y);
        _TMP5 = vec2(_TMP26, _TMP27);
        _x0072 = _zc0058.yx + _TMP5;
        _TMP26 = cos(_x0072.x);
        _TMP27 = cos(_x0072.y);
        _TMP6 = vec2(_TMP26, _TMP27);
        _zc0058 = _zc0058 + _TMP6;
        _a0078 = _zc0058 - _pc0058;
        _b0078 = _zc0058 - _pc0058;
        _d10058 = dot(_a0078, _b0078);
        _fc0058.x = _fc0058.x + 1.00000000E+00/(1.00000000E+00 + _d10058);
        _fc0058.y = _fc0058.y + _d10058;
        _y0080 = _zc0058.x - _pc0058.x;
        _x0080 = _zc0058.y - _pc0058.y;
        _t30080 = abs(_x0080);
        _t10080 = abs(_y0080);
        _t00080 = max(_t30080, _t10080);
        _t10080 = min(_t30080, _t10080);
        _t30080 = 1.00000000E+00/_t00080;
        _t30080 = _t10080*_t30080;
        _t40080 = _t30080*_t30080;
        _t00080 = -1.34804696E-02*_t40080 + 5.74773103E-02;
        _t00080 = _t00080*_t40080 - 1.21239103E-01;
        _t00080 = _t00080*_t40080 + 1.95635900E-01;
        _t00080 = _t00080*_t40080 - 3.32994610E-01;
        _t00080 = _t00080*_t40080 + 9.99995589E-01;
        _t30080 = _t00080*_t30080;
        _TMP29 = abs(_y0080);
        _TMP30 = abs(_x0080);
        if (_TMP29 > _TMP30) { // if begin
            _TMP28 = 1.57079601E+00 - _t30080;
        } else {
            _TMP28 = _t30080;
        } // end if
        if (_x0080 < 0.00000000E+00) { // if begin
            _TMP31 = 3.14159298E+00 - _TMP28;
        } else {
            _TMP31 = _TMP28;
        } // end if
        if (_y0080 < 0.00000000E+00) { // if begin
            _TMP32 = -_TMP31;
        } else {
            _TMP32 = _TMP31;
        } // end if
        _TMP8 = sin(_TMP32);
        _fc0058.z = _fc0058.z + _TMP8;
    } // end for
    _fc0058 = _fc0058/8.00000000E+00;
    _za0058 = _pa0058;
    _fa0058 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _j10058 = 0;
    for (; _j10058 < 8; _j10058 = _j10058 + 1) { // for begin
        _x0096 = _za0058.yx + _IN1._frame_count2*9.99999978E-03*_SPEED;
        _TMP26 = cos(_x0096.x);
        _TMP27 = cos(_x0096.y);
        _TMP9 = vec2(_TMP26, _TMP27);
        _x0102 = _za0058.yx + _TMP9;
        _TMP26 = cos(_x0102.x);
        _TMP27 = cos(_x0102.y);
        _TMP10 = vec2(_TMP26, _TMP27);
        _x0108 = _za0058.yx + _TMP10;
        _TMP26 = cos(_x0108.x);
        _TMP27 = cos(_x0108.y);
        _TMP11 = vec2(_TMP26, _TMP27);
        _za0058 = _za0058 + _TMP11;
        _a0114 = _za0058 - _pa0058;
        _b0114 = _za0058 - _pa0058;
        _d20058 = dot(_a0114, _b0114);
        _fa0058.x = _fa0058.x + 1.00000000E+00/(1.00000000E+00 + _d20058);
        _fa0058.y = _fa0058.y + _d20058;
        _y0116 = _zc0058.x - _pc0058.x;
        _x0116 = _zc0058.y - _pc0058.y;
        _t30116 = abs(_x0116);
        _t10116 = abs(_y0116);
        _t00116 = max(_t30116, _t10116);
        _t10116 = min(_t30116, _t10116);
        _t30116 = 1.00000000E+00/_t00116;
        _t30116 = _t10116*_t30116;
        _t40116 = _t30116*_t30116;
        _t00116 = -1.34804696E-02*_t40116 + 5.74773103E-02;
        _t00116 = _t00116*_t40116 - 1.21239103E-01;
        _t00116 = _t00116*_t40116 + 1.95635900E-01;
        _t00116 = _t00116*_t40116 - 3.32994610E-01;
        _t00116 = _t00116*_t40116 + 9.99995589E-01;
        _t30116 = _t00116*_t30116;
        _TMP29 = abs(_y0116);
        _TMP30 = abs(_x0116);
        if (_TMP29 > _TMP30) { // if begin
            _TMP28 = 1.57079601E+00 - _t30116;
        } else {
            _TMP28 = _t30116;
        } // end if
        if (_x0116 < 0.00000000E+00) { // if begin
            _TMP31 = 3.14159298E+00 - _TMP28;
        } else {
            _TMP31 = _TMP28;
        } // end if
        if (_y0116 < 0.00000000E+00) { // if begin
            _TMP32 = -_TMP31;
        } else {
            _TMP32 = _TMP31;
        } // end if
        _TMP13 = sin(_TMP32);
        _fa0058.z = _fa0058.z + _TMP13;
    } // end for
    _fa0058 = _fa0058/8.00000000E+00;
    _zb0058 = _pb0058;
    _fb0058 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _k10058 = 0;
    for (; _k10058 < 8; _k10058 = _k10058 + 1) { // for begin
        _x0132 = _zb0058.yx + _IN1._frame_count2*9.99999978E-03*_SPEED;
        _TMP26 = cos(_x0132.x);
        _TMP27 = cos(_x0132.y);
        _TMP14 = vec2(_TMP26, _TMP27);
        _x0138 = _zb0058.yx + _TMP14;
        _TMP26 = cos(_x0138.x);
        _TMP27 = cos(_x0138.y);
        _TMP15 = vec2(_TMP26, _TMP27);
        _x0144 = _zb0058.yx + _TMP15;
        _TMP26 = cos(_x0144.x);
        _TMP27 = cos(_x0144.y);
        _TMP16 = vec2(_TMP26, _TMP27);
        _zb0058 = _zb0058 + _TMP16;
        _a0150 = _zb0058 - _pb0058;
        _b0150 = _zb0058 - _pb0058;
        _d30058 = dot(_a0150, _b0150);
        _fb0058.x = _fb0058.x + 1.00000000E+00/(1.00000000E+00 + _d30058);
        _fb0058.y = _fb0058.y + _d30058;
        _y0152 = _zc0058.x - _pc0058.x;
        _x0152 = _zc0058.y - _pc0058.y;
        _t30152 = abs(_x0152);
        _t10152 = abs(_y0152);
        _t00152 = max(_t30152, _t10152);
        _t10152 = min(_t30152, _t10152);
        _t30152 = 1.00000000E+00/_t00152;
        _t30152 = _t10152*_t30152;
        _t40152 = _t30152*_t30152;
        _t00152 = -1.34804696E-02*_t40152 + 5.74773103E-02;
        _t00152 = _t00152*_t40152 - 1.21239103E-01;
        _t00152 = _t00152*_t40152 + 1.95635900E-01;
        _t00152 = _t00152*_t40152 - 3.32994610E-01;
        _t00152 = _t00152*_t40152 + 9.99995589E-01;
        _t30152 = _t00152*_t30152;
        _TMP29 = abs(_y0152);
        _TMP30 = abs(_x0152);
        if (_TMP29 > _TMP30) { // if begin
            _TMP28 = 1.57079601E+00 - _t30152;
        } else {
            _TMP28 = _t30152;
        } // end if
        if (_x0152 < 0.00000000E+00) { // if begin
            _TMP31 = 3.14159298E+00 - _TMP28;
        } else {
            _TMP31 = _TMP28;
        } // end if
        if (_y0152 < 0.00000000E+00) { // if begin
            _TMP32 = -_TMP31;
        } else {
            _TMP32 = _TMP31;
        } // end if
        _TMP18 = sin(_TMP32);
        _fb0058.z = _fb0058.z + _TMP18;
    } // end for
    _fb0058 = _fb0058/8.00000000E+00;
    _col0058 = vec3( 7.99999982E-02, 1.99999996E-02, 1.50000006E-01) + _fc0058.x*vec3( 5.20000041E-01, 1.08000004E+00, 1.45000005E+00);
    _a0170 = 9.99999978E-03*_IN1._frame_count2*_COL_SHFT;
    _TMP19 = cos(_a0170);
    _x0174 = _TMP19 - -5.00000000E-01;
    _TMP35 = min(1.00000000E+00, _x0174);
    _TMP175 = max(0.00000000E+00, _TMP35);
    _TMP20 = _TMP175*_TMP175*(3.00000000E+00 - 2.00000000E+00*_TMP175);
    _col0058 = _col0058 + _TMP20*(_col0058.zxy - _col0058);
    _col0058 = _col0058*(1.50000006E-01*_fc0058.y);
    _TMP21 = abs(_fc0058.z);
    _col0058 = _col0058 + (4.00000006E-01*_TMP21 - 1.00000001E-01);
    _v0186 = vec3(_fa0058.x - _fc0058.x, 9.99999978E-03, _fb0058.x - _fc0058.x);
    _TMP33 = dot(_v0186, _v0186);
    _TMP34 = inversesqrt(_TMP33);
    _nor0058 = _TMP34*_v0186;
    _TMP22 = dot(_nor0058, vec3( 5.77300012E-01, 5.77300012E-01, 5.77300012E-01));
    _x0194 = 5.00000000E-01 + 5.00000000E-01*_TMP22;
    _TMP35 = min(1.00000000E+00, _x0194);
    _TMP193 = max(0.00000000E+00, _TMP35);
    _col0058 = _col0058*(1.00000000E+00 + (6.99999988E-01*_TMP193)*_col0058);
    _TMP23 = pow(_nor0058.y, 1.28000000E+02);
    _col0058 = _col0058 + 3.00000012E-01*_TMP23;
    _TMP24 = length(_pc0058);
    _col0058 = _col0058*(1.00000000E+00 - 1.00000001E-01*_TMP24);
    _effect0056 = vec4(_col0058.x, _col0058.y, _col0058.z, 1.00000000E+00);
    if (_interp_toggle < 5.00000000E-01) { // if begin
        _TMP3 = gl_TexCoord[0].xy;
    } else {
        _p0204 = gl_TexCoord[0].xy*_IN1._texture_size4.xy + vec2( 5.00000000E-01, 5.00000000E-01);
        _i0204 = floor(_p0204);
        _f0204 = _p0204 - _i0204;
        _f0204 = _f0204*_f0204*_f0204*_f0204*(_f0204*(_f0204*(-2.00000000E+01*_f0204 + vec2( 7.00000000E+01, 7.00000000E+01)) - vec2( 8.40000000E+01, 8.40000000E+01)) + vec2( 3.50000000E+01, 3.50000000E+01));
        _p0204 = _i0204 + _f0204;
        _p0204 = (_p0204 - vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size4;
        _TMP3 = _p0204;
    } // end if
    _frame0056 = texture2D(_decal, _TMP3);
    _x0212 = gl_TexCoord[0].y*_IN1._texture_size4.y;
    _TMP211 = fract(_x0212);
    _x0216 = _IN1._output_size2.y/_IN1._video_size2.y + 4.99900013E-01;
    _scale_factor0210 = floor(_x0216);
    if (_scanline_toggle > 5.00000000E-01 && _TMP211 < (1.00000000E+00/_scale_factor0210)*_THICKNESS) { // if begin
        _TMP25 = _frame0056*vec4(1.00000000E+00 - _DARKNESS, 1.00000000E+00 - _DARKNESS, 1.00000000E+00 - _DARKNESS, 1.00000000E+00 - _DARKNESS);
    } else {
        _TMP25 = _frame0056;
    } // end if
    if ((gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).x < 1.00000000E+00 - _OS_MASK_RIGHT && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).x > _OS_MASK_LEFT && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).y < 1.00000000E+00 - _OS_MASK_BOTTOM && (gl_TexCoord[0].xy*(_IN1._texture_size4.xy/_IN1._video_size2.xy)).y > _OS_MASK_TOP) { // if begin
        _TMP55 = _TMP25;
    } else {
        _TMP55 = _effect0056;
    } // end if
    gl_FragColor = _TMP55;
    return;
} // main end
