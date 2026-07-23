// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-easymode.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic BRIGHT_BOOST
//semantic DILATION
//semantic GAMMA_INPUT
//semantic GAMMA_OUTPUT
//semantic MASK_SIZE
//semantic MASK_STAGGER
//semantic MASK_STRENGTH
//semantic MASK_DOT_HEIGHT
//semantic MASK_DOT_WIDTH
//semantic SCANLINE_CUTOFF
//semantic SCANLINE_BEAM_WIDTH_MAX
//semantic SCANLINE_BEAM_WIDTH_MIN
//semantic SCANLINE_BRIGHT_MAX
//semantic SCANLINE_BRIGHT_MIN
//semantic SCANLINE_STRENGTH
//semantic SHARPNESS_H
//semantic SHARPNESS_V
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size1 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float BRIGHT_BOOST :  : _BRIGHT_BOOST : -1 : 1
//var float DILATION :  : _DILATION : -1 : 1
//var float GAMMA_INPUT :  : _GAMMA_INPUT : -1 : 1
//var float GAMMA_OUTPUT :  : _GAMMA_OUTPUT : -1 : 1
//var float MASK_SIZE :  : _MASK_SIZE : -1 : 1
//var float MASK_STAGGER :  : _MASK_STAGGER : -1 : 1
//var float MASK_STRENGTH :  : _MASK_STRENGTH : -1 : 1
//var float MASK_DOT_HEIGHT :  : _MASK_DOT_HEIGHT : -1 : 1
//var float MASK_DOT_WIDTH :  : _MASK_DOT_WIDTH : -1 : 1
//var float SCANLINE_CUTOFF :  : _SCANLINE_CUTOFF : -1 : 1
//var float SCANLINE_BEAM_WIDTH_MAX :  : _SCANLINE_BEAM_WIDTH_MAX : -1 : 1
//var float SCANLINE_BEAM_WIDTH_MIN :  : _SCANLINE_BEAM_WIDTH_MIN : -1 : 1
//var float SCANLINE_BRIGHT_MAX :  : _SCANLINE_BRIGHT_MAX : -1 : 1
//var float SCANLINE_BRIGHT_MIN :  : _SCANLINE_BRIGHT_MIN : -1 : 1
//var float SCANLINE_STRENGTH :  : _SCANLINE_STRENGTH : -1 : 1
//var float SHARPNESS_H :  : _SHARPNESS_H : -1 : 1
//var float SHARPNESS_V :  : _SHARPNESS_V : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size3;
    vec2 _texture_size3;
    vec2 _output_size3;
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
float _TMP31;
float _TMP30;
float _TMP29;
float _TMP12;
float _TMP33;
float _TMP34;
float _TMP11;
float _TMP10;
float _TMP32;
float _TMP9;
float _TMP8;
float _TMP16;
float _TMP15;
float _TMP35;
vec4 _TMP36;
vec4 _TMP28;
vec4 _TMP26;
vec4 _TMP24;
vec4 _TMP22;
vec4 _TMP27;
vec4 _TMP25;
vec4 _TMP23;
vec4 _TMP21;
float _TMP4;
vec4 _TMP3;
vec4 _TMP2;
float _TMP20;
float _TMP19;
float _TMP18;
float _TMP17;
vec4 _TMP1;
vec2 _TMP0;
uniform input _IN1;
vec2 _dx0061;
vec2 _dy0061;
vec2 _pix_co0061;
vec2 _tex_co0061;
vec2 _dist0061;
vec4 _coeffs0061;
vec3 _col0061;
vec3 _col20061;
float _luma0061;
float _bright0061;
float _scan_weight0061;
float _mask0061;
vec2 _mod_fac0061;
int _dot_no0061;
vec3 _mask_weight0061;
vec3 _TMP580061;
float _TMP66;
float _x_step0067;
float _curve0067;
float _sharp0067;
float _a0071;
float _val0075;
float _a0075;
vec4 _TMP80;
vec4 _x0095;
vec2 _c0109;
vec4 _x0111;
vec4 _x0117;
vec2 _c0121;
vec4 _x0123;
vec2 _c0127;
vec4 _x0129;
vec4 _sample_min0133;
vec4 _sample_max0133;
vec4 _r0135;
vec4 _TMP140;
vec2 _co0147;
vec2 _c0149;
vec4 _x0151;
vec4 _x0157;
vec2 _c0161;
vec4 _x0163;
vec2 _c0167;
vec4 _x0169;
vec4 _sample_min0173;
vec4 _sample_max0173;
vec4 _r0175;
vec4 _TMP180;
float _TMP186;
float _x_step0187;
float _curve0187;
float _a0191;
float _val0195;
float _a0195;
vec3 _b0201;
float _TMP214;
float _TMP220;
float _x0221;
float _a0227;
float _x0229;
vec2 _x0231;
float _a0233;
float _x0235;
float _a0239;
float _x0241;
float _a0245;
float _x0247;
vec3 _b0253;
uniform float _BRIGHT_BOOST;
uniform float _DILATION;
uniform float _GAMMA_INPUT;
uniform float _GAMMA_OUTPUT;
uniform float _MASK_SIZE;
uniform float _MASK_STAGGER;
uniform float _MASK_STRENGTH;
uniform float _MASK_DOT_HEIGHT;
uniform float _MASK_DOT_WIDTH;
uniform float _SCANLINE_CUTOFF;
uniform float _SCANLINE_BEAM_WIDTH_MAX;
uniform float _SCANLINE_BEAM_WIDTH_MIN;
uniform float _SCANLINE_BRIGHT_MAX;
uniform float _SCANLINE_BRIGHT_MIN;
uniform float _SCANLINE_STRENGTH;
uniform float _SHARPNESS_H;
uniform float _SHARPNESS_V;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _dx0061 = vec2(1.00000000E+00/_IN1._texture_size1.x, 0.00000000E+00);
    _dy0061 = vec2(0.00000000E+00, 1.00000000E+00/_IN1._texture_size1.y);
    _pix_co0061 = gl_TexCoord[0].xy*_IN1._texture_size1 - vec2( 5.00000000E-01, 5.00000000E-01);
    _TMP0 = floor(_pix_co0061);
    _tex_co0061 = (_TMP0 + vec2( 5.00000000E-01, 5.00000000E-01))/_IN1._texture_size1;
    _dist0061 = fract(_pix_co0061);
    _sharp0067 = _SHARPNESS_H*_SHARPNESS_H;
    _x_step0067 = float((_dist0061.x >= 5.00000000E-01));
    _a0071 = 2.50000000E-01 - (_dist0061.x - _x_step0067)*(_dist0061.x - _x_step0067);
    _TMP35 = inversesqrt(_a0071);
    _TMP15 = 1.00000000E+00/_TMP35;
    _a0075 = 5.00000000E-01 - _dist0061.x;
    _val0075 = float((_a0075 > 0.00000000E+00));
    _TMP16 = _val0075 - float((_a0075 < 0.00000000E+00));
    _curve0067 = 5.00000000E-01 - _TMP15*_TMP16;
    _TMP66 = _dist0061.x + _sharp0067*(_curve0067 - _dist0061.x);
    _coeffs0061 = 3.14159274E+00*vec4(1.00000000E+00 + _TMP66, _TMP66, 1.00000000E+00 - _TMP66, 2.00000000E+00 - _TMP66);
    _TMP1 = abs(_coeffs0061);
    _TMP80 = max(_TMP1, vec4( 9.99999975E-06, 9.99999975E-06, 9.99999975E-06, 9.99999975E-06));
    _TMP17 = sin(_TMP80.x);
    _TMP18 = sin(_TMP80.y);
    _TMP19 = sin(_TMP80.z);
    _TMP20 = sin(_TMP80.w);
    _TMP2 = vec4(_TMP17, _TMP18, _TMP19, _TMP20);
    _x0095 = _TMP80/2.00000000E+00;
    _TMP17 = sin(_x0095.x);
    _TMP18 = sin(_x0095.y);
    _TMP19 = sin(_x0095.z);
    _TMP20 = sin(_x0095.w);
    _TMP3 = vec4(_TMP17, _TMP18, _TMP19, _TMP20);
    _coeffs0061 = ((2.00000000E+00*_TMP2)*_TMP3)/(_TMP80*_TMP80);
    _TMP4 = dot(_coeffs0061, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _coeffs0061 = _coeffs0061/_TMP4;
    _c0109 = _tex_co0061 - _dx0061;
    _TMP21 = texture2D(_decal, _c0109);
    _x0111 = vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) + _DILATION*(_TMP21 - vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP22 = _TMP21*_x0111;
    _TMP23 = texture2D(_decal, _tex_co0061);
    _x0117 = vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) + _DILATION*(_TMP23 - vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP24 = _TMP23*_x0117;
    _c0121 = _tex_co0061 + _dx0061;
    _TMP25 = texture2D(_decal, _c0121);
    _x0123 = vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) + _DILATION*(_TMP25 - vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP26 = _TMP25*_x0123;
    _c0127 = _tex_co0061 + 2.00000000E+00*_dx0061;
    _TMP27 = texture2D(_decal, _c0127);
    _x0129 = vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) + _DILATION*(_TMP27 - vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP28 = _TMP27*_x0129;
    _r0135 = _coeffs0061.x*_TMP22;
    _r0135 = _r0135 + _coeffs0061.y*_TMP24;
    _r0135 = _r0135 + _coeffs0061.z*_TMP26;
    _r0135 = _r0135 + _coeffs0061.w*_TMP28;
    _sample_min0133 = min(_TMP24, _TMP26);
    _sample_max0133 = max(_TMP24, _TMP26);
    _TMP36 = min(_sample_max0133, _r0135);
    _TMP140 = max(_sample_min0133, _TMP36);
    _co0147 = _tex_co0061 + _dy0061;
    _c0149 = _co0147 - _dx0061;
    _TMP21 = texture2D(_decal, _c0149);
    _x0151 = vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) + _DILATION*(_TMP21 - vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP22 = _TMP21*_x0151;
    _TMP23 = texture2D(_decal, _co0147);
    _x0157 = vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) + _DILATION*(_TMP23 - vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP24 = _TMP23*_x0157;
    _c0161 = _co0147 + _dx0061;
    _TMP25 = texture2D(_decal, _c0161);
    _x0163 = vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) + _DILATION*(_TMP25 - vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP26 = _TMP25*_x0163;
    _c0167 = _co0147 + 2.00000000E+00*_dx0061;
    _TMP27 = texture2D(_decal, _c0167);
    _x0169 = vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) + _DILATION*(_TMP27 - vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP28 = _TMP27*_x0169;
    _r0175 = _coeffs0061.x*_TMP22;
    _r0175 = _r0175 + _coeffs0061.y*_TMP24;
    _r0175 = _r0175 + _coeffs0061.z*_TMP26;
    _r0175 = _r0175 + _coeffs0061.w*_TMP28;
    _sample_min0173 = min(_TMP24, _TMP26);
    _sample_max0173 = max(_TMP24, _TMP26);
    _TMP36 = min(_sample_max0173, _r0175);
    _TMP180 = max(_sample_min0173, _TMP36);
    _x_step0187 = float((_dist0061.y >= 5.00000000E-01));
    _a0191 = 2.50000000E-01 - (_dist0061.y - _x_step0187)*(_dist0061.y - _x_step0187);
    _TMP35 = inversesqrt(_a0191);
    _TMP15 = 1.00000000E+00/_TMP35;
    _a0195 = 5.00000000E-01 - _dist0061.y;
    _val0195 = float((_a0195 > 0.00000000E+00));
    _TMP16 = _val0195 - float((_a0195 < 0.00000000E+00));
    _curve0187 = 5.00000000E-01 - _TMP15*_TMP16;
    _TMP186 = _dist0061.y + _SHARPNESS_V*(_curve0187 - _dist0061.y);
    _col0061 = _TMP140.xyz + _TMP186*(_TMP180.xyz - _TMP140.xyz);
    _b0201 = vec3(_GAMMA_INPUT/(_DILATION + 1.00000000E+00), _GAMMA_INPUT/(_DILATION + 1.00000000E+00), _GAMMA_INPUT/(_DILATION + 1.00000000E+00));
    _TMP29 = pow(_col0061.x, _b0201.x);
    _TMP30 = pow(_col0061.y, _b0201.y);
    _TMP31 = pow(_col0061.z, _b0201.z);
    _col0061 = vec3(_TMP29, _TMP30, _TMP31);
    _luma0061 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _col0061);
    _TMP8 = max(_col0061.y, _col0061.z);
    _TMP9 = max(_col0061.x, _TMP8);
    _bright0061 = (_TMP9 + _luma0061)/2.00000000E+00;
    _TMP32 = min(_SCANLINE_BRIGHT_MAX, _bright0061);
    _TMP214 = max(_SCANLINE_BRIGHT_MIN, _TMP32);
    _x0221 = _bright0061*_SCANLINE_BEAM_WIDTH_MAX;
    _TMP32 = min(_SCANLINE_BEAM_WIDTH_MAX, _x0221);
    _TMP220 = max(_SCANLINE_BEAM_WIDTH_MIN, _TMP32);
    _a0227 = gl_TexCoord[0].y*2.00000000E+00*3.14159274E+00*_IN1._texture_size1.y;
    _TMP10 = cos(_a0227);
    _x0229 = _TMP10*5.00000000E-01 + 5.00000000E-01;
    _TMP11 = pow(_x0229, _TMP220);
    _scan_weight0061 = 1.00000000E+00 - _TMP11*_SCANLINE_STRENGTH;
    _mask0061 = 1.00000000E+00 - _MASK_STRENGTH;
    _x0231 = (gl_TexCoord[0].xy*_IN1._output_size1*_IN1._texture_size1)/(_IN1._video_size1*vec2(_MASK_SIZE, _MASK_DOT_HEIGHT*_MASK_SIZE));
    _mod_fac0061 = floor(_x0231);
    _a0233 = _mod_fac0061.y/2.00000000E+00;
    if (_a0233 < 0.00000000E+00) { // if begin
        _x0235 = -_a0233;
        _TMP34 = floor(_x0235);
        _TMP33 = -_TMP34;
    } else {
        _TMP33 = floor(_a0233);
    } // end if
    _TMP12 = _TMP33;
    _a0239 = _mod_fac0061.y/2.00000000E+00;
    if (_a0239 < 0.00000000E+00) { // if begin
        _x0241 = -_a0239;
        _TMP34 = floor(_x0241);
        _TMP33 = -_TMP34;
    } else {
        _TMP33 = floor(_a0239);
    } // end if
    _a0245 = ((_mod_fac0061.x + (_mod_fac0061.y - 2.00000000E+00*_TMP33)*_MASK_STAGGER)/_MASK_DOT_WIDTH)/3.00000000E+00;
    if (_a0245 < 0.00000000E+00) { // if begin
        _x0247 = -_a0245;
        _TMP34 = floor(_x0247);
        _TMP33 = -_TMP34;
    } else {
        _TMP33 = floor(_a0245);
    } // end if
    _dot_no0061 = int(((_mod_fac0061.x + (_mod_fac0061.y - 2.00000000E+00*_TMP12)*_MASK_STAGGER)/_MASK_DOT_WIDTH - 3.00000000E+00*_TMP33));
    if (_dot_no0061 == 0) { // if begin
        _mask_weight0061 = vec3(1.00000000E+00, _mask0061, _mask0061);
    } else {
        if (_dot_no0061 == 1) { // if begin
            _mask_weight0061 = vec3(_mask0061, 1.00000000E+00, _mask0061);
        } else {
            _mask_weight0061 = vec3(_mask0061, _mask0061, 1.00000000E+00);
        } // end if
    } // end if
    if (_IN1._video_size1.y >= _SCANLINE_CUTOFF) { // if begin
        _scan_weight0061 = 1.00000000E+00;
    } // end if
    _col20061 = _col0061.xyz;
    _col0061 = _col0061*vec3(_scan_weight0061, _scan_weight0061, _scan_weight0061);
    _col0061 = _col0061 + _TMP214*(_col20061 - _col0061);
    _col0061 = _col0061*_mask_weight0061;
    _b0253 = vec3(1.00000000E+00/_GAMMA_OUTPUT, 1.00000000E+00/_GAMMA_OUTPUT, 1.00000000E+00/_GAMMA_OUTPUT);
    _TMP29 = pow(_col0061.x, _b0253.x);
    _TMP30 = pow(_col0061.y, _b0253.y);
    _TMP31 = pow(_col0061.z, _b0253.z);
    _col0061 = vec3(_TMP29, _TMP30, _TMP31);
    _TMP580061 = _col0061*_BRIGHT_BOOST;
    _ret_0 = vec4(_TMP580061.x, _TMP580061.y, _TMP580061.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
