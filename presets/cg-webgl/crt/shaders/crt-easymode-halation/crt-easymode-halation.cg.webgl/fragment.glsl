// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-easymode-halation -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-easymode-halation/crt-easymode-halation.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.PASSPREV4
//semantic main_fragment.IN
//semantic BRIGHTNESS
//semantic DIFFUSION
//semantic GAMMA_OUTPUT
//semantic GEOM_CORNER_SIZE
//semantic GEOM_CORNER_SMOOTH
//semantic GEOM_CURVATURE
//semantic GEOM_WARP
//semantic HALATION
//semantic INTERLACING_TOGGLE
//semantic MASK_SIZE
//semantic MASK_STRENGTH_MAX
//semantic MASK_STRENGTH_MIN
//semantic MASK_TYPE
//semantic SCANLINE_BEAM_MAX
//semantic SCANLINE_BEAM_MIN
//semantic SCANLINE_STRENGTH_MAX
//semantic SCANLINE_STRENGTH_MIN
//semantic SHARPNESS_H
//semantic SHARPNESS_V
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 PASSPREV4.video_size :  :  : 0 : 0
//var float2 PASSPREV4.texture_size :  :  : 0 : 0
//var float2 PASSPREV4.output_size :  :  : 0 : 0
//var sampler2D PASSPREV4.texture :  : _PASSPREV4 : 0 : 1
//var float2 IN.video_size :  : _IN1._video_size2 : 2 : 1
//var float2 IN.texture_size :  : _IN1._texture_size2 : 2 : 1
//var float2 IN.output_size :  : _IN1._output_size2 : 2 : 1
//var float IN.frame_count :  : _IN1._frame_count1 : 2 : 1
//var float IN.frame_direction :  :  : 2 : 0
//var float BRIGHTNESS :  : _BRIGHTNESS : -1 : 1
//var float DIFFUSION :  : _DIFFUSION : -1 : 1
//var float GAMMA_OUTPUT :  : _GAMMA_OUTPUT : -1 : 1
//var float GEOM_CORNER_SIZE :  : _GEOM_CORNER_SIZE : -1 : 1
//var float GEOM_CORNER_SMOOTH :  : _GEOM_CORNER_SMOOTH : -1 : 1
//var float GEOM_CURVATURE :  : _GEOM_CURVATURE : -1 : 1
//var float GEOM_WARP :  : _GEOM_WARP : -1 : 1
//var float HALATION :  : _HALATION : -1 : 1
//var float INTERLACING_TOGGLE :  : _INTERLACING_TOGGLE : -1 : 1
//var float MASK_SIZE :  : _MASK_SIZE : -1 : 1
//var float MASK_STRENGTH_MAX :  : _MASK_STRENGTH_MAX : -1 : 1
//var float MASK_STRENGTH_MIN :  : _MASK_STRENGTH_MIN : -1 : 1
//var float MASK_TYPE :  : _MASK_TYPE : -1 : 1
//var float SCANLINE_BEAM_MAX :  : _SCANLINE_BEAM_MAX : -1 : 1
//var float SCANLINE_BEAM_MIN :  : _SCANLINE_BEAM_MIN : -1 : 1
//var float SCANLINE_STRENGTH_MAX :  : _SCANLINE_STRENGTH_MAX : -1 : 1
//var float SCANLINE_STRENGTH_MIN :  : _SCANLINE_STRENGTH_MIN : -1 : 1
//var float SHARPNESS_H :  : _SHARPNESS_H : -1 : 1
//var float SHARPNESS_V :  : _SHARPNESS_V : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 1 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 1 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    float _frame_count1;
    float _frame_direction;
};

struct orig {
    vec2 _video_size3;
    vec2 _texture_size3;
    vec2 _output_size3;
    sampler2D _texture1;
};

struct prev {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    sampler2D _texture;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP52;
float _TMP51;
float _TMP50;
vec3 _TMP56;
float _TMP49;
float _TMP48;
float _TMP47;
float _TMP24;
float _TMP23;
float _TMP22;
float _TMP31;
float _TMP21;
float _TMP20;
float _TMP19;
float _TMP18;
float _TMP17;
vec4 _TMP16;
vec4 _TMP55;
vec4 _TMP46;
vec4 _TMP45;
vec4 _TMP44;
vec4 _TMP43;
float _TMP10;
vec4 _TMP9;
vec4 _TMP8;
float _TMP42;
float _TMP41;
float _TMP40;
float _TMP39;
vec4 _TMP7;
float _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
float _TMP38;
float _TMP37;
float _TMP53;
vec2 _TMP2;
float _TMP36;
float _TMP54;
float _TMP35;
float _TMP34;
vec2 _TMP33;
vec2 _TMP32;
float _TMP0;
uniform prev _PASSPREV43;
uniform input _IN1;
vec2 _tex_size0084;
vec2 _midpoint0084;
float _scan_offset0084;
vec2 _co0084;
vec2 _xy0084;
vec2 _dx0084;
vec2 _dy0084;
vec2 _pix_co0084;
vec2 _tex_co0084;
vec2 _dist0084;
vec4 _coeffs_x0084;
vec4 _coeffs_y0084;
vec3 _col0084;
float _rgb_max0084;
float _sample_offset0084;
float _scan_pos0084;
float _scan_strength0084;
vec4 _mask_config0084;
float _mask_colors0084;
float _mask_dither0084;
vec2 _mod_fac0084;
int _dot_no0084;
int _dither0084;
float _mask_strength0084;
float _mask_dark0084;
float _mask_bright0084;
vec3 _mask_weight0084;
float _mask_mul0084;
vec3 _col20084;
float _x0088;
vec2 _curve0090;
vec2 _co20090;
vec2 _co0090;
vec2 _co_weight0090;
vec2 _t0092;
vec2 _curve0094;
vec2 _co20094;
vec2 _co0094;
vec2 _co_weight0094;
vec2 _t0096;
vec2 _co0098;
float _corner_weight0098;
vec2 _b0100;
float _x0110;
float _TMP111;
float _x0120;
float _TMP127;
float _x_step0128;
float _curve0128;
float _sharp0128;
float _a0132;
float _val0136;
float _a0136;
float _TMP139;
float _x_step0140;
float _curve0140;
float _sharp0140;
float _a0144;
float _val0148;
float _a0148;
vec4 _TMP153;
vec4 _x0168;
vec4 _TMP181;
vec4 _x0196;
vec2 _co0208;
vec2 _c0210;
vec2 _c0214;
vec2 _c0216;
vec4 _sample_min0218;
vec4 _sample_max0218;
vec4 _r0220;
vec4 _TMP225;
vec2 _c0234;
vec2 _c0238;
vec2 _c0240;
vec4 _sample_min0242;
vec4 _sample_max0242;
vec4 _r0244;
vec4 _TMP249;
vec2 _co0256;
vec2 _c0258;
vec2 _c0262;
vec2 _c0264;
vec4 _sample_min0266;
vec4 _sample_max0266;
vec4 _r0268;
vec4 _TMP273;
vec2 _co0280;
vec2 _c0282;
vec2 _c0286;
vec2 _c0288;
vec4 _sample_min0290;
vec4 _sample_max0290;
vec4 _r0292;
vec4 _TMP297;
vec4 _sample_min0304;
vec4 _sample_max0304;
vec4 _r0306;
vec4 _TMP311;
float _TMP325;
float _x0326;
vec2 _x0336;
float _x0340;
float _x0342;
float _x0344;
float _x0346;
float _x0350;
float _x0352;
float _x0354;
vec3 _a0358;
float _t0358;
vec3 _b0358;
vec3 _a0360;
float _t0360;
vec3 _b0360;
float _TMP365;
float _pos0374;
float _weight0374;
float _a0376;
float _x0378;
vec3 _x0380;
vec3 _TMP381;
float _weight0388;
float _a0390;
float _x0392;
vec3 _x0394;
vec3 _TMP395;
float _pos0402;
float _weight0402;
float _a0404;
float _x0406;
vec3 _x0408;
vec3 _TMP409;
vec3 _b0416;
uniform float _BRIGHTNESS;
uniform float _DIFFUSION;
uniform float _GAMMA_OUTPUT;
uniform float _GEOM_CORNER_SIZE;
uniform float _GEOM_CORNER_SMOOTH;
uniform float _GEOM_CURVATURE;
uniform float _GEOM_WARP;
uniform float _HALATION;
uniform float _INTERLACING_TOGGLE;
uniform float _MASK_SIZE;
uniform float _MASK_STRENGTH_MAX;
uniform float _MASK_STRENGTH_MIN;
uniform float _MASK_TYPE;
uniform float _SCANLINE_BEAM_MAX;
uniform float _SCANLINE_BEAM_MIN;
uniform float _SCANLINE_STRENGTH_MAX;
uniform float _SCANLINE_STRENGTH_MIN;
uniform float _SHARPNESS_H;
uniform float _SHARPNESS_V;
uniform sampler2D _decal;
uniform sampler2D _PASSPREV4;

 // main procedure, the original name was main_fragment
void main()
{


    _tex_size0084 = _IN1._texture_size2;
    _midpoint0084 = vec2( 5.00000000E-01, 5.00000000E-01);
    _scan_offset0084 = 0.00000000E+00;
    if (bool(_INTERLACING_TOGGLE) && _IN1._video_size2.y >= 4.00000000E+02) { // if begin
        _tex_size0084.y = _IN1._texture_size2.y*5.00000000E-01;
        _x0088 = _IN1._frame_count1/2.00000000E+00;
        _TMP31 = floor(_x0088);
        _TMP0 = _IN1._frame_count1 - 2.00000000E+00*_TMP31;
        if (bool(_TMP0)) { // if begin
            _midpoint0084.y = 7.50000000E-01;
            _scan_offset0084 = 5.00000000E-01;
        } else {
            _midpoint0084.y = 2.50000000E-01;
        } // end if
    } // end if
    _co0084 = (gl_TexCoord[0].xy*_tex_size0084)/_IN1._video_size2;
    _curve0090 = vec2(_GEOM_WARP, _GEOM_WARP*7.50000000E-01);
    _co20090 = (_co0084 + _co0084*_curve0090) - _curve0090/2.00000000E+00;
    _co_weight0090 = vec2(_co0084.y, _co0084.x)*2.00000000E+00 - 1.00000000E+00;
    _t0092 = _co_weight0090*_co_weight0090;
    _co0090 = _co0084 + _t0092*(_co20090 - _co0084);
    _curve0094 = vec2(_GEOM_CURVATURE, _GEOM_CURVATURE*7.50000000E-01);
    _co20094 = (_co0084 + _co0084*_curve0094) - _curve0094/2.00000000E+00;
    _co_weight0094 = vec2(_co0084.y, _co0084.x)*2.00000000E+00 - 1.00000000E+00;
    _t0096 = _co_weight0094*_co_weight0094;
    _co0094 = _co0084 + _t0096*(_co20094 - _co0084);
    _b0100 = vec2( 1.00000000E+00, 1.00000000E+00) - _co0094;
    _TMP32 = min(_co0094, _b0100);
    _co0098 = _TMP32*vec2( 1.00000000E+00, 7.50000000E-01);
    _TMP33 = min(_co0098, vec2(_GEOM_CORNER_SIZE, _GEOM_CORNER_SIZE));
    _co0098 = vec2(_GEOM_CORNER_SIZE, _GEOM_CORNER_SIZE) - _TMP33;
    _TMP34 = dot(_co0098, _co0098);
    _TMP53 = inversesqrt(_TMP34);
    _TMP35 = 1.00000000E+00/_TMP53;
    _x0110 = (_GEOM_CORNER_SIZE - _TMP35)*_GEOM_CORNER_SMOOTH;
    _TMP47 = min(1.00000000E+00, _x0110);
    _TMP111 = max(0.00000000E+00, _TMP47);
    _x0120 = -_GEOM_CORNER_SIZE;
    _TMP54 = floor(_x0120);
    _TMP36 = -_TMP54;
    _corner_weight0098 = 1.00000000E+00 + _TMP36*(_TMP111 - 1.00000000E+00);
    _xy0084 = _co0090*(_IN1._video_size2/_tex_size0084);
    _dx0084 = vec2(1.00000000E+00/_IN1._texture_size2.x, 0.00000000E+00);
    _dy0084 = vec2(0.00000000E+00, 1.00000000E+00/_tex_size0084.y);
    _pix_co0084 = _xy0084*_tex_size0084 - _midpoint0084;
    _TMP2 = floor(_pix_co0084);
    _tex_co0084 = (_TMP2 + _midpoint0084)/_tex_size0084;
    _dist0084 = fract(_pix_co0084);
    _sharp0128 = _SHARPNESS_H*_SHARPNESS_H;
    _x_step0128 = float((_dist0084.x >= 5.00000000E-01));
    _a0132 = 2.50000000E-01 - (_dist0084.x - _x_step0128)*(_dist0084.x - _x_step0128);
    _TMP53 = inversesqrt(_a0132);
    _TMP37 = 1.00000000E+00/_TMP53;
    _a0136 = 5.00000000E-01 - _dist0084.x;
    _val0136 = float((_a0136 > 0.00000000E+00));
    _TMP38 = _val0136 - float((_a0136 < 0.00000000E+00));
    _curve0128 = 5.00000000E-01 - _TMP37*_TMP38;
    _TMP127 = _dist0084.x + _sharp0128*(_curve0128 - _dist0084.x);
    _sharp0140 = _SHARPNESS_V*_SHARPNESS_V;
    _x_step0140 = float((_dist0084.y >= 5.00000000E-01));
    _a0144 = 2.50000000E-01 - (_dist0084.y - _x_step0140)*(_dist0084.y - _x_step0140);
    _TMP53 = inversesqrt(_a0144);
    _TMP37 = 1.00000000E+00/_TMP53;
    _a0148 = 5.00000000E-01 - _dist0084.y;
    _val0148 = float((_a0148 > 0.00000000E+00));
    _TMP38 = _val0148 - float((_a0148 < 0.00000000E+00));
    _curve0140 = 5.00000000E-01 - _TMP37*_TMP38;
    _TMP139 = _dist0084.y + _sharp0140*(_curve0140 - _dist0084.y);
    _coeffs_x0084 = 3.14159274E+00*vec4(1.00000000E+00 + _TMP127, _TMP127, 1.00000000E+00 - _TMP127, 2.00000000E+00 - _TMP127);
    _coeffs_y0084 = 3.14159274E+00*vec4(1.00000000E+00 + _TMP139, _TMP139, 1.00000000E+00 - _TMP139, 2.00000000E+00 - _TMP139);
    _TMP3 = abs(_coeffs_x0084);
    _TMP153 = max(_TMP3, vec4( 9.99999975E-06, 9.99999975E-06, 9.99999975E-06, 9.99999975E-06));
    _TMP39 = sin(_TMP153.x);
    _TMP40 = sin(_TMP153.y);
    _TMP41 = sin(_TMP153.z);
    _TMP42 = sin(_TMP153.w);
    _TMP4 = vec4(_TMP39, _TMP40, _TMP41, _TMP42);
    _x0168 = _TMP153/2.00000000E+00;
    _TMP39 = sin(_x0168.x);
    _TMP40 = sin(_x0168.y);
    _TMP41 = sin(_x0168.z);
    _TMP42 = sin(_x0168.w);
    _TMP5 = vec4(_TMP39, _TMP40, _TMP41, _TMP42);
    _coeffs_x0084 = ((2.00000000E+00*_TMP4)*_TMP5)/(_TMP153*_TMP153);
    _TMP6 = dot(_coeffs_x0084, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _coeffs_x0084 = _coeffs_x0084/_TMP6;
    _TMP7 = abs(_coeffs_y0084);
    _TMP181 = max(_TMP7, vec4( 9.99999975E-06, 9.99999975E-06, 9.99999975E-06, 9.99999975E-06));
    _TMP39 = sin(_TMP181.x);
    _TMP40 = sin(_TMP181.y);
    _TMP41 = sin(_TMP181.z);
    _TMP42 = sin(_TMP181.w);
    _TMP8 = vec4(_TMP39, _TMP40, _TMP41, _TMP42);
    _x0196 = _TMP181/2.00000000E+00;
    _TMP39 = sin(_x0196.x);
    _TMP40 = sin(_x0196.y);
    _TMP41 = sin(_x0196.z);
    _TMP42 = sin(_x0196.w);
    _TMP9 = vec4(_TMP39, _TMP40, _TMP41, _TMP42);
    _coeffs_y0084 = ((2.00000000E+00*_TMP8)*_TMP9)/(_TMP181*_TMP181);
    _TMP10 = dot(_coeffs_y0084, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _coeffs_y0084 = _coeffs_y0084/_TMP10;
    _co0208 = _tex_co0084 - _dy0084;
    _c0210 = _co0208 - _dx0084;
    _TMP43 = texture2D(_PASSPREV4, _c0210);
    _TMP44 = texture2D(_PASSPREV4, _co0208);
    _c0214 = _co0208 + _dx0084;
    _TMP45 = texture2D(_PASSPREV4, _c0214);
    _c0216 = _co0208 + 2.00000000E+00*_dx0084;
    _TMP46 = texture2D(_PASSPREV4, _c0216);
    _r0220 = _coeffs_x0084.x*_TMP43;
    _r0220 = _r0220 + _coeffs_x0084.y*_TMP44;
    _r0220 = _r0220 + _coeffs_x0084.z*_TMP45;
    _r0220 = _r0220 + _coeffs_x0084.w*_TMP46;
    _sample_min0218 = min(_TMP44, _TMP45);
    _sample_max0218 = max(_TMP44, _TMP45);
    _TMP55 = min(_sample_max0218, _r0220);
    _TMP225 = max(_sample_min0218, _TMP55);
    _c0234 = _tex_co0084 - _dx0084;
    _TMP43 = texture2D(_PASSPREV4, _c0234);
    _TMP44 = texture2D(_PASSPREV4, _tex_co0084);
    _c0238 = _tex_co0084 + _dx0084;
    _TMP45 = texture2D(_PASSPREV4, _c0238);
    _c0240 = _tex_co0084 + 2.00000000E+00*_dx0084;
    _TMP46 = texture2D(_PASSPREV4, _c0240);
    _r0244 = _coeffs_x0084.x*_TMP43;
    _r0244 = _r0244 + _coeffs_x0084.y*_TMP44;
    _r0244 = _r0244 + _coeffs_x0084.z*_TMP45;
    _r0244 = _r0244 + _coeffs_x0084.w*_TMP46;
    _sample_min0242 = min(_TMP44, _TMP45);
    _sample_max0242 = max(_TMP44, _TMP45);
    _TMP55 = min(_sample_max0242, _r0244);
    _TMP249 = max(_sample_min0242, _TMP55);
    _co0256 = _tex_co0084 + _dy0084;
    _c0258 = _co0256 - _dx0084;
    _TMP43 = texture2D(_PASSPREV4, _c0258);
    _TMP44 = texture2D(_PASSPREV4, _co0256);
    _c0262 = _co0256 + _dx0084;
    _TMP45 = texture2D(_PASSPREV4, _c0262);
    _c0264 = _co0256 + 2.00000000E+00*_dx0084;
    _TMP46 = texture2D(_PASSPREV4, _c0264);
    _r0268 = _coeffs_x0084.x*_TMP43;
    _r0268 = _r0268 + _coeffs_x0084.y*_TMP44;
    _r0268 = _r0268 + _coeffs_x0084.z*_TMP45;
    _r0268 = _r0268 + _coeffs_x0084.w*_TMP46;
    _sample_min0266 = min(_TMP44, _TMP45);
    _sample_max0266 = max(_TMP44, _TMP45);
    _TMP55 = min(_sample_max0266, _r0268);
    _TMP273 = max(_sample_min0266, _TMP55);
    _co0280 = _tex_co0084 + 2.00000000E+00*_dy0084;
    _c0282 = _co0280 - _dx0084;
    _TMP43 = texture2D(_PASSPREV4, _c0282);
    _TMP44 = texture2D(_PASSPREV4, _co0280);
    _c0286 = _co0280 + _dx0084;
    _TMP45 = texture2D(_PASSPREV4, _c0286);
    _c0288 = _co0280 + 2.00000000E+00*_dx0084;
    _TMP46 = texture2D(_PASSPREV4, _c0288);
    _r0292 = _coeffs_x0084.x*_TMP43;
    _r0292 = _r0292 + _coeffs_x0084.y*_TMP44;
    _r0292 = _r0292 + _coeffs_x0084.z*_TMP45;
    _r0292 = _r0292 + _coeffs_x0084.w*_TMP46;
    _sample_min0290 = min(_TMP44, _TMP45);
    _sample_max0290 = max(_TMP44, _TMP45);
    _TMP55 = min(_sample_max0290, _r0292);
    _TMP297 = max(_sample_min0290, _TMP55);
    _r0306 = _coeffs_y0084.x*_TMP225;
    _r0306 = _r0306 + _coeffs_y0084.y*_TMP249;
    _r0306 = _r0306 + _coeffs_y0084.z*_TMP273;
    _r0306 = _r0306 + _coeffs_y0084.w*_TMP297;
    _sample_min0304 = min(_TMP249, _TMP273);
    _sample_max0304 = max(_TMP249, _TMP273);
    _TMP55 = min(_sample_max0304, _r0306);
    _TMP311 = max(_sample_min0304, _TMP55);
    _TMP16 = texture2D(_decal, _xy0084);
    _TMP17 = max(_TMP311.y, _TMP311.z);
    _rgb_max0084 = max(_TMP311.x, _TMP17);
    _sample_offset0084 = (_IN1._video_size2.y/_IN1._output_size2.y)*5.00000000E-01;
    _scan_pos0084 = _xy0084.y*_tex_size0084.y + _scan_offset0084;
    _scan_strength0084 = _SCANLINE_STRENGTH_MAX + _rgb_max0084*(_SCANLINE_STRENGTH_MIN - _SCANLINE_STRENGTH_MAX);
    _x0326 = _rgb_max0084*_SCANLINE_BEAM_MAX;
    _TMP47 = min(_SCANLINE_BEAM_MAX, _x0326);
    _TMP325 = max(_SCANLINE_BEAM_MIN, _TMP47);
    _mask_config0084 = vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    if (_MASK_TYPE == 1.00000000E+00) { // if begin
        _mask_config0084 = vec4( 2.00000000E+00, 1.00000000E+00, 1.00000000E+00, 0.00000000E+00);
    } else {
        if (_MASK_TYPE == 2.00000000E+00) { // if begin
            _mask_config0084 = vec4( 3.00000000E+00, 1.00000000E+00, 1.00000000E+00, 0.00000000E+00);
        } else {
            if (_MASK_TYPE == 3.00000000E+00) { // if begin
                _mask_config0084 = vec4( 2.09999990E+00, 1.00000000E+00, 1.00000000E+00, 0.00000000E+00);
            } else {
                if (_MASK_TYPE == 4.00000000E+00) { // if begin
                    _mask_config0084 = vec4( 3.09999990E+00, 1.00000000E+00, 1.00000000E+00, 0.00000000E+00);
                } else {
                    if (_MASK_TYPE == 5.00000000E+00) { // if begin
                        _mask_config0084 = vec4( 2.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00);
                    } else {
                        if (_MASK_TYPE == 6.00000000E+00) { // if begin
                            _mask_config0084 = vec4( 3.00000000E+00, 2.00000000E+00, 1.00000000E+00, 3.00000000E+00);
                        } else {
                            if (_MASK_TYPE == 7.00000000E+00) { // if begin
                                _mask_config0084 = vec4( 3.00000000E+00, 2.00000000E+00, 2.00000000E+00, 3.00000000E+00);
                            } // end if
                        } // end if
                    } // end if
                } // end if
            } // end if
        } // end if
    } // end if
    _mask_colors0084 = floor(_mask_config0084.x);
    _TMP18 = fract(_mask_config0084.x);
    _mask_dither0084 = _TMP18*1.00000000E+01;
    _x0336 = (gl_TexCoord[0].xy*_IN1._output_size2*_IN1._texture_size2)/(_IN1._video_size2*vec2(_MASK_SIZE, _mask_config0084.z*_MASK_SIZE));
    _mod_fac0084 = floor(_x0336);
    _x0340 = _mod_fac0084.y/2.00000000E+00;
    _TMP31 = floor(_x0340);
    _TMP19 = _mod_fac0084.y - 2.00000000E+00*_TMP31;
    _x0342 = (_mod_fac0084.x + _TMP19*_mask_config0084.w)/_mask_config0084.y;
    _x0344 = _x0342/_mask_colors0084;
    _TMP31 = floor(_x0344);
    _TMP20 = _x0342 - _mask_colors0084*_TMP31;
    _dot_no0084 = int(_TMP20);
    _x0346 = _mod_fac0084.x/_mask_colors0084;
    _TMP21 = floor(_x0346);
    _x0350 = _TMP21/2.00000000E+00;
    _TMP31 = floor(_x0350);
    _TMP22 = _TMP21 - 2.00000000E+00*_TMP31;
    _x0352 = _mod_fac0084.y + _TMP22;
    _x0354 = _x0352/2.00000000E+00;
    _TMP31 = floor(_x0354);
    _TMP23 = _x0352 - 2.00000000E+00*_TMP31;
    _dither0084 = int(_TMP23);
    _mask_strength0084 = _MASK_STRENGTH_MAX + _rgb_max0084*(_MASK_STRENGTH_MIN - _MASK_STRENGTH_MAX);
    _mask_dark0084 = 1.00000000E+00 - _mask_strength0084;
    _mask_bright0084 = 1.00000000E+00 + _mask_strength0084*2.00000000E+00;
    if (_dot_no0084 == 0) { // if begin
        _a0358 = vec3(_mask_bright0084, _mask_bright0084, _mask_bright0084);
        _b0358 = vec3(_mask_bright0084, _mask_dark0084, _mask_dark0084);
        _t0358 = _mask_colors0084 - 2.00000000E+00;
        _mask_weight0084 = _a0358 + _t0358*(_b0358 - _a0358);
    } else {
        if (_dot_no0084 == 1) { // if begin
            _a0360 = vec3(_mask_dark0084, _mask_dark0084, _mask_dark0084);
            _b0360 = vec3(_mask_dark0084, _mask_bright0084, _mask_dark0084);
            _t0360 = _mask_colors0084 - 2.00000000E+00;
            _mask_weight0084 = _a0360 + _t0360*(_b0360 - _a0360);
        } else {
            _mask_weight0084 = vec3(_mask_dark0084, _mask_dark0084, _mask_bright0084);
        } // end if
    } // end if
    if (bool(_dither0084)) { // if begin
        _mask_mul0084 = _mask_dark0084;
    } else {
        _mask_mul0084 = _mask_bright0084;
    } // end if
    _TMP24 = 1.00000000E+00 + _mask_dither0084*(_mask_mul0084 - 1.00000000E+00);
    _mask_weight0084 = _mask_weight0084*_TMP24;
    _TMP47 = min(1.00000000E+00, _MASK_TYPE);
    _TMP365 = max(0.00000000E+00, _TMP47);
    _mask_weight0084 = vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) + _TMP365*(_mask_weight0084 - vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _col20084 = _TMP311.xyz*_mask_weight0084;
    _col20084 = _col20084*_BRIGHTNESS;
    _pos0374 = _scan_pos0084 - _sample_offset0084;
    _a0376 = _pos0374*2.00000000E+00*3.14159274E+00;
    _TMP48 = cos(_a0376);
    _x0378 = _TMP48*5.00000000E-01 + 5.00000000E-01;
    _TMP49 = pow(_x0378, _TMP325);
    _weight0374 = 1.00000000E+00 - _TMP49;
    _weight0374 = _weight0374*_scan_strength0084*2.00000000E+00 + (1.00000000E+00 - _scan_strength0084);
    _x0380 = _col20084*_weight0374;
    _TMP56 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0380);
    _TMP381 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP56);
    _a0390 = _scan_pos0084*2.00000000E+00*3.14159274E+00;
    _TMP48 = cos(_a0390);
    _x0392 = _TMP48*5.00000000E-01 + 5.00000000E-01;
    _TMP49 = pow(_x0392, _TMP325);
    _weight0388 = 1.00000000E+00 - _TMP49;
    _weight0388 = _weight0388*_scan_strength0084*2.00000000E+00 + (1.00000000E+00 - _scan_strength0084);
    _x0394 = _col20084*_weight0388;
    _TMP56 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0394);
    _TMP395 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP56);
    _col0084 = _TMP381 + _TMP395;
    _pos0402 = _scan_pos0084 + _sample_offset0084;
    _a0404 = _pos0402*2.00000000E+00*3.14159274E+00;
    _TMP48 = cos(_a0404);
    _x0406 = _TMP48*5.00000000E-01 + 5.00000000E-01;
    _TMP49 = pow(_x0406, _TMP325);
    _weight0402 = 1.00000000E+00 - _TMP49;
    _weight0402 = _weight0402*_scan_strength0084*2.00000000E+00 + (1.00000000E+00 - _scan_strength0084);
    _x0408 = _col20084*_weight0402;
    _TMP56 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0408);
    _TMP409 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP56);
    _col0084 = _col0084 + _TMP409;
    _col0084 = _col0084/3.00000000E+00;
    _col0084 = _col0084*vec3(_corner_weight0098, _corner_weight0098, _corner_weight0098);
    _col0084 = _col0084 + ((_TMP16.xyz*_mask_weight0084)*_HALATION)*vec3(_corner_weight0098, _corner_weight0098, _corner_weight0098);
    _col0084 = _col0084 + (_TMP16.xyz*_DIFFUSION)*vec3(_corner_weight0098, _corner_weight0098, _corner_weight0098);
    _b0416 = vec3(1.00000000E+00/_GAMMA_OUTPUT, 1.00000000E+00/_GAMMA_OUTPUT, 1.00000000E+00/_GAMMA_OUTPUT);
    _TMP50 = pow(_col0084.x, _b0416.x);
    _TMP51 = pow(_col0084.y, _b0416.y);
    _TMP52 = pow(_col0084.z, _b0416.z);
    _col0084 = vec3(_TMP50, _TMP51, _TMP52);
    _ret_0 = vec4(_col0084.x, _col0084.y, _col0084.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
