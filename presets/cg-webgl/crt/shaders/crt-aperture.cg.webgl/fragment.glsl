// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-aperture.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic SHARPNESS_IMAGE
//semantic SHARPNESS_EDGES
//semantic GLOW_WIDTH
//semantic GLOW_HEIGHT
//semantic GLOW_HALATION
//semantic GLOW_DIFFUSION
//semantic MASK_COLORS
//semantic MASK_STRENGTH
//semantic MASK_SIZE
//semantic SCANLINE_SIZE_MIN
//semantic SCANLINE_SIZE_MAX
//semantic GAMMA_INPUT
//semantic GAMMA_OUTPUT
//semantic BRIGHTNESS
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size2 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size2 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size2 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float SHARPNESS_IMAGE :  : _SHARPNESS_IMAGE : -1 : 1
//var float SHARPNESS_EDGES :  : _SHARPNESS_EDGES : -1 : 1
//var float GLOW_WIDTH :  : _GLOW_WIDTH : -1 : 1
//var float GLOW_HEIGHT :  : _GLOW_HEIGHT : -1 : 1
//var float GLOW_HALATION :  : _GLOW_HALATION : -1 : 1
//var float GLOW_DIFFUSION :  : _GLOW_DIFFUSION : -1 : 1
//var float MASK_COLORS :  : _MASK_COLORS : -1 : 1
//var float MASK_STRENGTH :  : _MASK_STRENGTH : -1 : 1
//var float MASK_SIZE :  : _MASK_SIZE : -1 : 1
//var float SCANLINE_SIZE_MIN :  : _SCANLINE_SIZE_MIN : -1 : 1
//var float SCANLINE_SIZE_MAX :  : _SCANLINE_SIZE_MAX : -1 : 1
//var float GAMMA_INPUT :  : _GAMMA_INPUT : -1 : 1
//var float GAMMA_OUTPUT :  : _GAMMA_OUTPUT : -1 : 1
//var float BRIGHTNESS :  : _BRIGHTNESS : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size3;
    vec2 _texture_size3;
    vec2 _output_size3;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size4;
    vec2 _texture_size4;
    vec2 _output_size4;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP26;
float _TMP25;
float _TMP24;
float _TMP21;
float _TMP22;
float _TMP41;
float _TMP42;
vec3 _TMP40;
vec3 _TMP1;
float _TMP0;
vec3 _TMP20;
vec3 _TMP19;
vec3 _TMP18;
float _TMP39;
float _TMP38;
float _TMP37;
vec3 _TMP16;
vec4 _TMP15;
vec3 _TMP14;
vec4 _TMP13;
float _TMP12;
vec4 _TMP11;
vec4 _TMP10;
float _TMP36;
float _TMP35;
float _TMP34;
float _TMP33;
vec4 _TMP9;
vec2 _TMP8;
float _TMP45;
float _TMP44;
float _TMP43;
vec3 _TMP7;
vec3 _TMP6;
vec3 _TMP5;
vec3 _TMP32;
vec3 _TMP30;
vec3 _TMP28;
vec4 _TMP31;
vec4 _TMP29;
vec4 _TMP27;
vec2 _TMP4;
vec2 _TMP3;
uniform input _IN1;
vec3 _col0071;
vec3 _TMP72;
vec2 _dx0073;
vec2 _dy0073;
vec2 _pix_co0073;
vec2 _tex_co0073;
vec2 _dist0073;
vec2 _co0079;
vec3 _TMP690079[3];
vec2 _c0081;
vec2 _c0101;
vec3 _TMP690111[3];
vec2 _c0113;
vec2 _c0133;
vec2 _co0143;
vec2 _c0145;
vec2 _c0165;
vec3 _x0175;
vec3 _w0175;
vec3 _x0177;
vec3 _x0185;
vec3 _w0185;
vec3 _x0187;
vec3 _x0195;
vec3 _w0195;
vec3 _x0197;
vec3 _x0205;
vec3 _w0205;
vec3 _x0207;
vec2 _tex_size0215;
vec2 _dx0215;
vec2 _pix_co0215;
vec2 _tex_co0215;
vec2 _dist0215;
vec4 _coef0215;
vec4 _col10215;
vec4 _col20215;
vec4 _TMP222;
vec4 _x0237;
vec2 _c0259;
vec4 _r0269;
vec2 _tex_size0271;
vec2 _dx0271;
vec2 _pix_co0271;
vec2 _tex_co0271;
vec2 _dist0271;
vec4 _coef0271;
vec4 _col10271;
vec4 _col20271;
vec4 _TMP278;
vec4 _x0293;
vec2 _c0315;
vec4 _r0325;
vec3 _a0327;
float _x0337;
vec3 _beam0339;
vec3 _x_mul0339;
vec3 _x_offset0339;
vec3 _a0341;
vec3 _b0341;
vec3 _a0343;
vec3 _x0345;
vec3 _TMP348;
vec3 _x0355;
vec3 _TMP356;
vec3 _TMP362;
float _i0363;
float _x0365;
float _x0367;
float _a0369;
float _x0371;
float _t0375;
vec3 _b0377;
vec3 _a0379;
vec3 _b0379;
uniform float _SHARPNESS_IMAGE;
uniform float _SHARPNESS_EDGES;
uniform float _GLOW_WIDTH;
uniform float _GLOW_HEIGHT;
uniform float _GLOW_HALATION;
uniform float _GLOW_DIFFUSION;
uniform float _MASK_COLORS;
uniform float _MASK_STRENGTH;
uniform float _MASK_SIZE;
uniform float _SCANLINE_SIZE_MIN;
uniform float _SCANLINE_SIZE_MAX;
uniform float _GAMMA_INPUT;
uniform float _GAMMA_OUTPUT;
uniform float _BRIGHTNESS;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _dx0073 = vec2(1.00000000E+00/_IN1._texture_size2.x, 0.00000000E+00);
    _dy0073 = vec2(0.00000000E+00, 1.00000000E+00/_IN1._texture_size2.y);
    _pix_co0073 = gl_TexCoord[0].xy*_IN1._texture_size2;
    _TMP3 = floor(_pix_co0073);
    _tex_co0073 = (_TMP3 + 5.00000000E-01)/_IN1._texture_size2;
    _TMP4 = fract(_pix_co0073);
    _dist0073 = -(_TMP4 - 5.00000000E-01);
    _co0079 = _tex_co0073 - _dy0073;
    _c0081 = _co0079 - _dx0073;
    _TMP27 = texture2D(_decal, _c0081);
    _TMP24 = pow(_TMP27.x, _GAMMA_INPUT);
    _TMP25 = pow(_TMP27.y, _GAMMA_INPUT);
    _TMP26 = pow(_TMP27.z, _GAMMA_INPUT);
    _TMP28 = vec3(_TMP24, _TMP25, _TMP26);
    _TMP29 = texture2D(_decal, _co0079);
    _TMP24 = pow(_TMP29.x, _GAMMA_INPUT);
    _TMP25 = pow(_TMP29.y, _GAMMA_INPUT);
    _TMP26 = pow(_TMP29.z, _GAMMA_INPUT);
    _TMP30 = vec3(_TMP24, _TMP25, _TMP26);
    _c0101 = _co0079 + _dx0073;
    _TMP31 = texture2D(_decal, _c0101);
    _TMP24 = pow(_TMP31.x, _GAMMA_INPUT);
    _TMP25 = pow(_TMP31.y, _GAMMA_INPUT);
    _TMP26 = pow(_TMP31.z, _GAMMA_INPUT);
    _TMP32 = vec3(_TMP24, _TMP25, _TMP26);
    _TMP690079[0] = _TMP28;
    _TMP690079[1] = _TMP30;
    _TMP690079[2] = _TMP32;
    _c0113 = _tex_co0073 - _dx0073;
    _TMP27 = texture2D(_decal, _c0113);
    _TMP24 = pow(_TMP27.x, _GAMMA_INPUT);
    _TMP25 = pow(_TMP27.y, _GAMMA_INPUT);
    _TMP26 = pow(_TMP27.z, _GAMMA_INPUT);
    _TMP28 = vec3(_TMP24, _TMP25, _TMP26);
    _TMP29 = texture2D(_decal, _tex_co0073);
    _TMP24 = pow(_TMP29.x, _GAMMA_INPUT);
    _TMP25 = pow(_TMP29.y, _GAMMA_INPUT);
    _TMP26 = pow(_TMP29.z, _GAMMA_INPUT);
    _TMP30 = vec3(_TMP24, _TMP25, _TMP26);
    _c0133 = _tex_co0073 + _dx0073;
    _TMP31 = texture2D(_decal, _c0133);
    _TMP24 = pow(_TMP31.x, _GAMMA_INPUT);
    _TMP25 = pow(_TMP31.y, _GAMMA_INPUT);
    _TMP26 = pow(_TMP31.z, _GAMMA_INPUT);
    _TMP32 = vec3(_TMP24, _TMP25, _TMP26);
    _TMP690111[0] = _TMP28;
    _TMP690111[1] = _TMP30;
    _TMP690111[2] = _TMP32;
    _co0143 = _tex_co0073 + _dy0073;
    _c0145 = _co0143 - _dx0073;
    _TMP27 = texture2D(_decal, _c0145);
    _TMP24 = pow(_TMP27.x, _GAMMA_INPUT);
    _TMP25 = pow(_TMP27.y, _GAMMA_INPUT);
    _TMP26 = pow(_TMP27.z, _GAMMA_INPUT);
    _TMP28 = vec3(_TMP24, _TMP25, _TMP26);
    _TMP29 = texture2D(_decal, _co0143);
    _TMP24 = pow(_TMP29.x, _GAMMA_INPUT);
    _TMP25 = pow(_TMP29.y, _GAMMA_INPUT);
    _TMP26 = pow(_TMP29.z, _GAMMA_INPUT);
    _TMP30 = vec3(_TMP24, _TMP25, _TMP26);
    _c0165 = _co0143 + _dx0073;
    _TMP31 = texture2D(_decal, _c0165);
    _TMP24 = pow(_TMP31.x, _GAMMA_INPUT);
    _TMP25 = pow(_TMP31.y, _GAMMA_INPUT);
    _TMP26 = pow(_TMP31.z, _GAMMA_INPUT);
    _TMP32 = vec3(_TMP24, _TMP25, _TMP26);
    _x0175 = vec3(_dist0073.x - 1.00000000E+00, _dist0073.x, _dist0073.x + 1.00000000E+00)/_GLOW_WIDTH;
    _x0177 = -(_x0175*_x0175);
    _TMP43 = exp2(_x0177.x);
    _TMP44 = exp2(_x0177.y);
    _TMP45 = exp2(_x0177.z);
    _w0175 = vec3(_TMP43, _TMP44, _TMP45);
    _TMP5 = (_TMP690079[0]*_w0175.x + _TMP690079[1]*_w0175.y + _TMP690079[2]*_w0175.z)/(_w0175.x + _w0175.y + _w0175.z);
    _x0185 = vec3(_dist0073.x - 1.00000000E+00, _dist0073.x, _dist0073.x + 1.00000000E+00)/_GLOW_WIDTH;
    _x0187 = -(_x0185*_x0185);
    _TMP43 = exp2(_x0187.x);
    _TMP44 = exp2(_x0187.y);
    _TMP45 = exp2(_x0187.z);
    _w0185 = vec3(_TMP43, _TMP44, _TMP45);
    _TMP6 = (_TMP690111[0]*_w0185.x + _TMP690111[1]*_w0185.y + _TMP690111[2]*_w0185.z)/(_w0185.x + _w0185.y + _w0185.z);
    _x0195 = vec3(_dist0073.x - 1.00000000E+00, _dist0073.x, _dist0073.x + 1.00000000E+00)/_GLOW_WIDTH;
    _x0197 = -(_x0195*_x0195);
    _TMP43 = exp2(_x0197.x);
    _TMP44 = exp2(_x0197.y);
    _TMP45 = exp2(_x0197.z);
    _w0195 = vec3(_TMP43, _TMP44, _TMP45);
    _TMP7 = (_TMP28*_w0195.x + _TMP30*_w0195.y + _TMP32*_w0195.z)/(_w0195.x + _w0195.y + _w0195.z);
    _x0205 = vec3(_dist0073.y - 1.00000000E+00, _dist0073.y, _dist0073.y + 1.00000000E+00)/_GLOW_HEIGHT;
    _x0207 = -(_x0205*_x0205);
    _TMP43 = exp2(_x0207.x);
    _TMP44 = exp2(_x0207.y);
    _TMP45 = exp2(_x0207.z);
    _w0205 = vec3(_TMP43, _TMP44, _TMP45);
    _TMP72 = (_TMP5*_w0205.x + _TMP6*_w0205.y + _TMP7*_w0205.z)/(_w0205.x + _w0205.y + _w0205.z);
    _tex_size0215 = _IN1._texture_size2;
    _tex_size0215.x = _IN1._texture_size2.x*_SHARPNESS_IMAGE;
    _dx0215 = vec2(1.00000000E+00/_tex_size0215.x, 0.00000000E+00);
    _pix_co0215 = gl_TexCoord[0].xy*_tex_size0215 - vec2( 5.00000000E-01, 0.00000000E+00);
    _TMP8 = floor(_pix_co0215);
    _tex_co0215 = (_TMP8 + vec2( 5.00000000E-01, 0.00000000E+00))/_tex_size0215;
    _dist0215 = fract(_pix_co0215);
    _coef0215 = 3.14159274E+00*vec4(_dist0215.x + 1.00000000E+00, _dist0215.x, _dist0215.x - 1.00000000E+00, _dist0215.x - 2.00000000E+00);
    _TMP9 = abs(_coef0215);
    _TMP222 = max(_TMP9, vec4( 9.99999975E-06, 9.99999975E-06, 9.99999975E-06, 9.99999975E-06));
    _TMP33 = sin(_TMP222.x);
    _TMP34 = sin(_TMP222.y);
    _TMP35 = sin(_TMP222.z);
    _TMP36 = sin(_TMP222.w);
    _TMP10 = vec4(_TMP33, _TMP34, _TMP35, _TMP36);
    _x0237 = _TMP222/2.00000000E+00;
    _TMP33 = sin(_x0237.x);
    _TMP34 = sin(_x0237.y);
    _TMP35 = sin(_x0237.z);
    _TMP36 = sin(_x0237.w);
    _TMP11 = vec4(_TMP33, _TMP34, _TMP35, _TMP36);
    _coef0215 = ((2.00000000E+00*_TMP10)*_TMP11)/(_TMP222*_TMP222);
    _TMP12 = dot(_coef0215, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _coef0215 = _coef0215/_TMP12;
    _TMP13 = texture2D(_decal, _tex_co0215);
    _TMP24 = pow(_TMP13.x, _GAMMA_INPUT);
    _TMP25 = pow(_TMP13.y, _GAMMA_INPUT);
    _TMP26 = pow(_TMP13.z, _GAMMA_INPUT);
    _TMP14 = vec3(_TMP24, _TMP25, _TMP26);
    _col10215 = vec4(_TMP14.x, _TMP14.y, _TMP14.z, 1.00000000E+00);
    _c0259 = _tex_co0215 + _dx0215;
    _TMP15 = texture2D(_decal, _c0259);
    _TMP24 = pow(_TMP15.x, _GAMMA_INPUT);
    _TMP25 = pow(_TMP15.y, _GAMMA_INPUT);
    _TMP26 = pow(_TMP15.z, _GAMMA_INPUT);
    _TMP16 = vec3(_TMP24, _TMP25, _TMP26);
    _col20215 = vec4(_TMP16.x, _TMP16.y, _TMP16.z, 1.00000000E+00);
    _r0269 = _coef0215.x*_col10215;
    _r0269 = _r0269 + _coef0215.y*_col10215;
    _r0269 = _r0269 + _coef0215.z*_col20215;
    _r0269 = _r0269 + _coef0215.w*_col20215;
    _tex_size0271 = _IN1._texture_size2;
    _tex_size0271.x = _IN1._texture_size2.x*_SHARPNESS_EDGES;
    _dx0271 = vec2(1.00000000E+00/_tex_size0271.x, 0.00000000E+00);
    _pix_co0271 = gl_TexCoord[0].xy*_tex_size0271 - vec2( 5.00000000E-01, 0.00000000E+00);
    _TMP8 = floor(_pix_co0271);
    _tex_co0271 = (_TMP8 + vec2( 5.00000000E-01, 0.00000000E+00))/_tex_size0271;
    _dist0271 = fract(_pix_co0271);
    _coef0271 = 3.14159274E+00*vec4(_dist0271.x + 1.00000000E+00, _dist0271.x, _dist0271.x - 1.00000000E+00, _dist0271.x - 2.00000000E+00);
    _TMP9 = abs(_coef0271);
    _TMP278 = max(_TMP9, vec4( 9.99999975E-06, 9.99999975E-06, 9.99999975E-06, 9.99999975E-06));
    _TMP33 = sin(_TMP278.x);
    _TMP34 = sin(_TMP278.y);
    _TMP35 = sin(_TMP278.z);
    _TMP36 = sin(_TMP278.w);
    _TMP10 = vec4(_TMP33, _TMP34, _TMP35, _TMP36);
    _x0293 = _TMP278/2.00000000E+00;
    _TMP33 = sin(_x0293.x);
    _TMP34 = sin(_x0293.y);
    _TMP35 = sin(_x0293.z);
    _TMP36 = sin(_x0293.w);
    _TMP11 = vec4(_TMP33, _TMP34, _TMP35, _TMP36);
    _coef0271 = ((2.00000000E+00*_TMP10)*_TMP11)/(_TMP278*_TMP278);
    _TMP12 = dot(_coef0271, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _coef0271 = _coef0271/_TMP12;
    _TMP13 = texture2D(_decal, _tex_co0271);
    _TMP24 = pow(_TMP13.x, _GAMMA_INPUT);
    _TMP25 = pow(_TMP13.y, _GAMMA_INPUT);
    _TMP26 = pow(_TMP13.z, _GAMMA_INPUT);
    _TMP14 = vec3(_TMP24, _TMP25, _TMP26);
    _col10271 = vec4(_TMP14.x, _TMP14.y, _TMP14.z, 1.00000000E+00);
    _c0315 = _tex_co0271 + _dx0271;
    _TMP15 = texture2D(_decal, _c0315);
    _TMP24 = pow(_TMP15.x, _GAMMA_INPUT);
    _TMP25 = pow(_TMP15.y, _GAMMA_INPUT);
    _TMP26 = pow(_TMP15.z, _GAMMA_INPUT);
    _TMP16 = vec3(_TMP24, _TMP25, _TMP26);
    _col20271 = vec4(_TMP16.x, _TMP16.y, _TMP16.z, 1.00000000E+00);
    _r0325 = _coef0271.x*_col10271;
    _r0325 = _r0325 + _coef0271.y*_col10271;
    _r0325 = _r0325 + _coef0271.z*_col20271;
    _r0325 = _r0325 + _coef0271.w*_col20271;
    _a0327 = _r0325.xyz*_r0269.xyz;
    _TMP37 = inversesqrt(_a0327.x);
    _TMP38 = inversesqrt(_a0327.y);
    _TMP39 = inversesqrt(_a0327.z);
    _TMP18 = vec3(_TMP37, _TMP38, _TMP39);
    _col0071 = 1.00000000E+00/_TMP18;
    _x0337 = gl_TexCoord[0].y*_IN1._texture_size2.y;
    _TMP0 = fract(_x0337);
    _a0341 = vec3(_SCANLINE_SIZE_MIN, _SCANLINE_SIZE_MIN, _SCANLINE_SIZE_MIN);
    _b0341 = vec3(_SCANLINE_SIZE_MAX, _SCANLINE_SIZE_MAX, _SCANLINE_SIZE_MAX);
    _beam0339 = _a0341 + _r0269.xyz*(_b0341 - _a0341);
    _x_mul0339 = 2.00000000E+00/_beam0339;
    _x_offset0339 = _x_mul0339*5.00000000E-01;
    _a0343 = _TMP0*_x_mul0339 - _x_offset0339;
    _TMP19 = abs(_a0343);
    _x0345 = 1.00000000E+00 - _TMP19;
    _TMP40 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0345);
    _TMP348 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP40);
    _TMP20 = _TMP348*_TMP348*(vec3( 3.00000000E+00, 3.00000000E+00, 3.00000000E+00) - 2.00000000E+00*_TMP348);
    _TMP1 = _TMP20*_x_offset0339;
    _col0071 = _col0071*_TMP1;
    _x0355 = _TMP72 - _col0071;
    _TMP40 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0355);
    _TMP356 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP40);
    _col0071 = _col0071 + (_TMP356*_TMP356)*_GLOW_HALATION;
    _x0365 = (gl_TexCoord[0].x*_IN1._output_size2.x*_IN1._texture_size2.x)/(_IN1._video_size2.x*_MASK_SIZE);
    _TMP21 = floor(_x0365);
    _x0367 = (gl_TexCoord[0].x*_IN1._output_size2.x*_IN1._texture_size2.x)/(_IN1._video_size2.x*_MASK_SIZE);
    _TMP22 = floor(_x0367);
    _a0369 = _TMP22/_MASK_COLORS;
    if (_a0369 < 0.00000000E+00) { // if begin
        _x0371 = -_a0369;
        _TMP42 = floor(_x0371);
        _TMP41 = -_TMP42;
    } else {
        _TMP41 = floor(_a0369);
    } // end if
    _i0363 = _TMP21 - _MASK_COLORS*_TMP41;
    if (_i0363 == 0.00000000E+00) { // if begin
        _t0375 = _MASK_COLORS - 2.00000000E+00;
        _TMP362 = vec3( 1.00000000E+00, 0.00000000E+00, 1.00000000E+00) + _t0375*vec3( 0.00000000E+00, 0.00000000E+00, -1.00000000E+00);
    } else {
        if (_i0363 == 1.00000000E+00) { // if begin
            _TMP362 = vec3( 0.00000000E+00, 1.00000000E+00, 0.00000000E+00);
        } else {
            _TMP362 = vec3( 0.00000000E+00, 0.00000000E+00, 1.00000000E+00);
        } // end if
    } // end if
    _b0377 = (_col0071*_TMP362)*_MASK_COLORS;
    _col0071 = _col0071 + _MASK_STRENGTH*(_b0377 - _col0071);
    _col0071 = _col0071 + _TMP356*_GLOW_DIFFUSION;
    _a0379 = _col0071*_BRIGHTNESS;
    _b0379 = vec3(1.00000000E+00/_GAMMA_OUTPUT, 1.00000000E+00/_GAMMA_OUTPUT, 1.00000000E+00/_GAMMA_OUTPUT);
    _TMP24 = pow(_a0379.x, _b0379.x);
    _TMP25 = pow(_a0379.y, _b0379.y);
    _TMP26 = pow(_a0379.z, _b0379.z);
    _col0071 = vec3(_TMP24, _TMP25, _TMP26);
    _ret_0 = vec4(_col0071.x, _col0071.y, _col0071.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
