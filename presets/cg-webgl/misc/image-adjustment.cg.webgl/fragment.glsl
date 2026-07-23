// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/misc -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: misc/image-adjustment.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic ia_target_gamma
//semantic ia_monitor_gamma
//semantic ia_overscan_percent_x
//semantic ia_overscan_percent_y
//semantic ia_saturation
//semantic ia_contrast
//semantic ia_luminance
//semantic ia_black_level
//semantic ia_bright_boost
//semantic ia_R
//semantic ia_G
//semantic ia_B
//semantic ia_ZOOM
//semantic ia_XPOS
//semantic ia_YPOS
//semantic ia_TOPMASK
//semantic ia_BOTMASK
//semantic ia_LMASK
//semantic ia_RMASK
//semantic ia_GRAIN_STR
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  : _IN1._frame_count : 1 : 1
//var float IN.frame_direction :  :  : 1 : 0
//var float ia_target_gamma :  : _ia_target_gamma : -1 : 1
//var float ia_monitor_gamma :  : _ia_monitor_gamma : -1 : 1
//var float ia_saturation :  : _ia_saturation : -1 : 1
//var float ia_contrast :  : _ia_contrast : -1 : 1
//var float ia_luminance :  : _ia_luminance : -1 : 1
//var float ia_black_level :  : _ia_black_level : -1 : 1
//var float ia_bright_boost :  : _ia_bright_boost : -1 : 1
//var float ia_R :  : _ia_R : -1 : 1
//var float ia_G :  : _ia_G : -1 : 1
//var float ia_B :  : _ia_B : -1 : 1
//var float ia_TOPMASK :  : _ia_TOPMASK : -1 : 1
//var float ia_BOTMASK :  : _ia_BOTMASK : -1 : 1
//var float ia_LMASK :  : _ia_LMASK : -1 : 1
//var float ia_RMASK :  : _ia_RMASK : -1 : 1
//var float ia_GRAIN_STR :  : _ia_GRAIN_STR : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD : TEXCOORD : 0 : 1
//var float2 VOUT.tex_border : $vin.TEXCOORD1 :  : 0 : 0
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
    vec2 _tex_border;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP17;
float _TMP16;
float _TMP15;
vec3 _TMP14;
vec3 _TMP2;
vec3 _TMP1;
vec3 _TMP13;
vec3 _TMP11;
float _TMP10;
float _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP0;
float _TMP4;
float _TMP21;
float _TMP20;
float _TMP19;
float _TMP18;
float _TMP22;
uniform input _IN1;
float _x0055;
float _v0055;
float _c0057;
float _a0059;
float _x0067;
float _c0069;
float _a0071;
float _a0077;
float _c0077;
float _a0079;
float _d0087;
float _a0091;
vec3 _c0093;
vec3 _p0093;
vec3 _x0095;
vec3 _a0097;
vec3 _TMP98;
vec3 _x0099;
vec3 _TMP106;
vec3 _TMP112;
vec3 _x0113;
vec3 _b0119;
uniform float _ia_target_gamma;
uniform float _ia_monitor_gamma;
uniform float _ia_saturation;
uniform float _ia_contrast;
uniform float _ia_luminance;
uniform float _ia_black_level;
uniform float _ia_bright_boost;
uniform float _ia_R;
uniform float _ia_G;
uniform float _ia_B;
uniform float _ia_TOPMASK;
uniform float _ia_BOTMASK;
uniform float _ia_LMASK;
uniform float _ia_RMASK;
uniform float _ia_GRAIN_STR;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _film_grain;
    vec2 _fragcoord;
    vec3 _res;
    float _gamma_ratio;
    vec3 _gamma;
    vec3 _conColor;
    float _min_black;

    _a0059 = _IN1._frame_count/8.00000000E+02;
    _TMP18 = abs(_a0059);
    _TMP19 = fract(_TMP18);
    _TMP20 = abs(8.00000000E+02);
    _c0057 = _TMP19*_TMP20;
    if (_IN1._frame_count < 0.00000000E+00) { // if begin
        _TMP21 = -_c0057;
    } else {
        _TMP21 = _c0057;
    } // end if
    _x0055 = (gl_TexCoord[0].x + 4.00000000E+00)*(gl_TexCoord[0].y + 4.00000000E+00)*(_TMP21 + 1.00000000E+01)*1.00000000E+01;
    _x0067 = _x0055/1.30000000E+01;
    _TMP22 = floor(_x0067);
    _TMP4 = _x0055 - 1.30000000E+01*_TMP22;
    _a0071 = _x0055/1.23000000E+02;
    _TMP18 = abs(_a0071);
    _TMP19 = fract(_TMP18);
    _TMP20 = abs(1.23000000E+02);
    _c0069 = _TMP19*_TMP20;
    if (_x0055 < 0.00000000E+00) { // if begin
        _TMP21 = -_c0069;
    } else {
        _TMP21 = _c0069;
    } // end if
    _a0077 = (_TMP4 + 1.00000000E+00)*(_TMP21 + 1.00000000E+00);
    _a0079 = _a0077/9.99999978E-03;
    _TMP18 = abs(_a0079);
    _TMP19 = fract(_TMP18);
    _TMP20 = abs(9.99999978E-03);
    _c0077 = _TMP19*_TMP20;
    if (_a0077 < 0.00000000E+00) { // if begin
        _TMP21 = -_c0077;
    } else {
        _TMP21 = _c0077;
    } // end if
    _v0055 = _TMP21 - 4.99999989E-03;
    _film_grain = vec3(_v0055, _v0055, _v0055)*_ia_GRAIN_STR;
    _fragcoord = gl_TexCoord[0].xy*(_IN1._texture_size.xy/_IN1._video_size.xy);
    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _res = _TMP0.xyz + _film_grain;
    _gamma_ratio = _ia_monitor_gamma/_ia_target_gamma;
    _gamma = vec3(_gamma_ratio, _gamma_ratio, _gamma_ratio);
    if (_res.y < _res.z) { // if begin
        _TMP7 = vec4(_res.z, _res.y, -1.00000000E+00, 6.66666687E-01);
    } else {
        _TMP7 = vec4(_res.y, _res.z, 0.00000000E+00, -3.33333343E-01);
    } // end if
    if (_res.x < _TMP7.x) { // if begin
        _TMP8 = vec4(_TMP7.x, _TMP7.y, _TMP7.w, _res.x);
    } else {
        _TMP8 = vec4(_res.x, _TMP7.y, _TMP7.z, _TMP7.x);
    } // end if
    _TMP9 = min(_TMP8.w, _TMP8.y);
    _d0087 = _TMP8.x - _TMP9;
    _a0091 = _TMP8.z + (_TMP8.w - _TMP8.y)/(6.00000000E+00*_d0087 + 1.00000001E-10);
    _TMP10 = abs(_a0091);
    _TMP1 = vec3(_TMP10, _d0087/(_TMP8.x + 1.00000001E-10), _TMP8.x);
    _c0093 = _TMP1*vec3(1.00000000E+00, _ia_saturation, _ia_luminance);
    _x0095 = _c0093.xxx + vec3( 1.00000000E+00, 6.66666687E-01, 3.33333343E-01);
    _TMP11 = fract(_x0095);
    _a0097 = _TMP11*6.00000000E+00 - vec3( 3.00000000E+00, 3.00000000E+00, 3.00000000E+00);
    _p0093 = abs(_a0097);
    _x0099 = _p0093 - vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00);
    _TMP14 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0099);
    _TMP98 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP14);
    _TMP13 = vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) + _c0093.y*(_TMP98 - vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP2 = _c0093.z*_TMP13;
    _TMP14 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _TMP2);
    _TMP106 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP14);
    _x0113 = (_TMP106 - 5.00000000E-01)*_ia_contrast + 5.00000000E-01 + _ia_bright_boost;
    _TMP14 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0113);
    _TMP112 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP14);
    _conColor = _TMP112 - vec3(_ia_black_level, _ia_black_level, _ia_black_level);
    _min_black = 1.00000000E+00 - _ia_black_level;
    _conColor = _conColor*(1.00000000E+00/vec3(_min_black, _min_black, _min_black));
    _b0119 = 1.00000000E+00/_gamma;
    _TMP15 = pow(_conColor.x, _b0119.x);
    _TMP16 = pow(_conColor.y, _b0119.y);
    _TMP17 = pow(_conColor.z, _b0119.z);
    _conColor = vec3(_TMP15, _TMP16, _TMP17);
    _conColor = _conColor*vec3(_ia_R, _ia_G, _ia_B);
    if (_fragcoord.y > _ia_TOPMASK && _fragcoord.y < 1.00000000E+00 - _ia_BOTMASK) { // if begin
    } else {
        _conColor = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    } // end if
    if (_fragcoord.x > _ia_LMASK && _fragcoord.x < 1.00000000E+00 - _ia_RMASK) { // if begin
    } else {
        _conColor = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    } // end if
    _ret_0 = vec4(_conColor.x, _conColor.y, _conColor.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
