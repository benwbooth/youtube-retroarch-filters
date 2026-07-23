// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/tv-highcontrast-hd-1152x672.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  :  : 1 : 0
//var float2 IN.output_size :  : _IN1._output_size1 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size1;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size2;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size3;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord1;
    vec4 _Color;
};

float _TMP19;
float _TMP18;
float _TMP17;
float _TMP16;
float _TMP24;
float _TMP23;
float _TMP22;
float _TMP21;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP20;
float _TMP28;
float _TMP27;
float _TMP26;
float _TMP25;
vec4 _TMP6;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP15;
vec4 _TMP1;
vec4 _TMP0;
float _TMP14;
float _TMP13;
float _TMP12;
float _TMP11;
uniform input _IN1;
vec2 _xy0034;
vec4 _texels0034[8];
vec2 _uv_ratio0034;
vec4 _coeffs0034;
vec4 _col0034;
vec4 _col20034;
vec4 _wid0034;
vec4 _weights0034;
vec4 _weights20034;
vec4 _mcol0034;
vec4 _final0034;
vec2 _c0040;
vec2 _c0044;
vec2 _c0046;
vec2 _c0048;
vec2 _c0050;
vec2 _c0052;
vec2 _c0054;
vec2 _x0056;
vec4 _x0058;
vec4 _x0068;
vec4 _TMP77;
vec4 _x0078;
vec4 _TMP83;
vec4 _x0084;
vec4 _a0120;
vec4 _a0132;
vec4 _TMP141;
vec4 _x0142;
vec4 _a0164;
vec4 _a0176;
vec4 _TMP185;
vec4 _x0186;
float _a0198;
float _c0198;
float _a0200;
vec4 _a0206;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _xy0034 = gl_TexCoord[0].xy + vec2(0.00000000E+00, -5.00000000E-01*(2.22991081E-03/_IN1._output_size1.y)*6.72672668E+02);
    _c0040 = _xy0034 + vec2( -1.15315320E+03, 0.00000000E+00);
    _texels0034[0] = texture2D(_decal, _c0040);
    _texels0034[1] = texture2D(_decal, _xy0034);
    _c0044 = _xy0034 + vec2( 1.15315320E+03, 0.00000000E+00);
    _texels0034[2] = texture2D(_decal, _c0044);
    _c0046 = _xy0034 + vec2( 2.30630640E+03, 0.00000000E+00);
    _texels0034[3] = texture2D(_decal, _c0046);
    _c0048 = _xy0034 + vec2( -1.15315320E+03, 6.72672668E+02);
    _texels0034[4] = texture2D(_decal, _c0048);
    _c0050 = _xy0034 + vec2( 0.00000000E+00, 6.72672668E+02);
    _texels0034[5] = texture2D(_decal, _c0050);
    _c0052 = _xy0034 + vec2( 1.15315320E+03, 6.72672668E+02);
    _texels0034[6] = texture2D(_decal, _c0052);
    _c0054 = _xy0034 + vec2( 2.30630640E+03, 6.72672668E+02);
    _texels0034[7] = texture2D(_decal, _c0054);
    _x0056 = _xy0034*vec2( 8.67187511E-04, 1.48660713E-03);
    _uv_ratio0034 = fract(_x0056);
    _coeffs0034 = vec4(1.00000000E+00 + _uv_ratio0034.x, _uv_ratio0034.x, 1.00000000E+00 - _uv_ratio0034.x, 2.00000000E+00 - _uv_ratio0034.x);
    _x0058 = 3.14159274E+00*_coeffs0034;
    _TMP11 = sin(_x0058.x);
    _TMP12 = sin(_x0058.y);
    _TMP13 = sin(_x0058.z);
    _TMP14 = sin(_x0058.w);
    _TMP0 = vec4(_TMP11, _TMP12, _TMP13, _TMP14);
    _x0068 = (3.14159274E+00*_coeffs0034)/2.00000000E+00;
    _TMP11 = sin(_x0068.x);
    _TMP12 = sin(_x0068.y);
    _TMP13 = sin(_x0068.z);
    _TMP14 = sin(_x0068.w);
    _TMP1 = vec4(_TMP11, _TMP12, _TMP13, _TMP14);
    _coeffs0034 = (_TMP0*_TMP1)/(_coeffs0034*_coeffs0034);
    _coeffs0034 = _coeffs0034/(_coeffs0034.x + _coeffs0034.y + _coeffs0034.z + _coeffs0034.w);
    _x0078 = _coeffs0034.x*_texels0034[0] + _coeffs0034.y*_texels0034[1] + _coeffs0034.z*_texels0034[2] + _coeffs0034.w*_texels0034[3];
    _TMP15 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0078);
    _TMP77 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP15);
    _x0084 = _coeffs0034.x*_texels0034[4] + _coeffs0034.y*_texels0034[5] + _coeffs0034.z*_texels0034[6] + _coeffs0034.w*_texels0034[7];
    _TMP15 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0084);
    _TMP83 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP15);
    _TMP16 = pow(_TMP77.x, 2.50000000E+00);
    _TMP17 = pow(_TMP77.y, 2.50000000E+00);
    _TMP18 = pow(_TMP77.z, 2.50000000E+00);
    _TMP19 = pow(_TMP77.w, 2.50000000E+00);
    _col0034 = vec4(_TMP16, _TMP17, _TMP18, _TMP19);
    _TMP16 = pow(_TMP83.x, 2.50000000E+00);
    _TMP17 = pow(_TMP83.y, 2.50000000E+00);
    _TMP18 = pow(_TMP83.z, 2.50000000E+00);
    _TMP19 = pow(_TMP83.w, 2.50000000E+00);
    _col20034 = vec4(_TMP16, _TMP17, _TMP18, _TMP19);
    _TMP16 = pow(_col0034.x, 4.00000000E+00);
    _TMP17 = pow(_col0034.y, 4.00000000E+00);
    _TMP18 = pow(_col0034.z, 4.00000000E+00);
    _TMP19 = pow(_col0034.w, 4.00000000E+00);
    _TMP2 = vec4(_TMP16, _TMP17, _TMP18, _TMP19);
    _wid0034 = 2.00000000E+00 + 2.00000000E+00*_TMP2;
    _weights0034 = vec4(_uv_ratio0034.y/3.00000012E-01, _uv_ratio0034.y/3.00000012E-01, _uv_ratio0034.y/3.00000012E-01, _uv_ratio0034.y/3.00000012E-01);
    _a0120 = 2.00000000E+00/_wid0034;
    _TMP25 = inversesqrt(_a0120.x);
    _TMP26 = inversesqrt(_a0120.y);
    _TMP27 = inversesqrt(_a0120.z);
    _TMP28 = inversesqrt(_a0120.w);
    _TMP20 = vec4(_TMP25, _TMP26, _TMP27, _TMP28);
    _TMP3 = 1.00000000E+00/_TMP20;
    _a0132 = _weights0034*_TMP3;
    _TMP16 = pow(_a0132.x, _wid0034.x);
    _TMP17 = pow(_a0132.y, _wid0034.y);
    _TMP18 = pow(_a0132.z, _wid0034.z);
    _TMP19 = pow(_a0132.w, _wid0034.w);
    _TMP4 = vec4(_TMP16, _TMP17, _TMP18, _TMP19);
    _x0142 = -_TMP4;
    _TMP16 = pow(2.71828198E+00, _x0142.x);
    _TMP17 = pow(2.71828198E+00, _x0142.y);
    _TMP18 = pow(2.71828198E+00, _x0142.z);
    _TMP19 = pow(2.71828198E+00, _x0142.w);
    _TMP141 = vec4(_TMP16, _TMP17, _TMP18, _TMP19);
    _weights0034 = ((5.09999990E-01*_TMP141)/3.00000012E-01)/(6.00000024E-01 + 2.00000003E-01*_wid0034);
    _TMP16 = pow(_col20034.x, 4.00000000E+00);
    _TMP17 = pow(_col20034.y, 4.00000000E+00);
    _TMP18 = pow(_col20034.z, 4.00000000E+00);
    _TMP19 = pow(_col20034.w, 4.00000000E+00);
    _TMP6 = vec4(_TMP16, _TMP17, _TMP18, _TMP19);
    _wid0034 = 2.00000000E+00 + 4.00000000E+00*_TMP6;
    _weights20034 = vec4((1.00000000E+00 - _uv_ratio0034.y)/3.00000012E-01, (1.00000000E+00 - _uv_ratio0034.y)/3.00000012E-01, (1.00000000E+00 - _uv_ratio0034.y)/3.00000012E-01, (1.00000000E+00 - _uv_ratio0034.y)/3.00000012E-01);
    _a0164 = 2.00000000E+00/_wid0034;
    _TMP25 = inversesqrt(_a0164.x);
    _TMP26 = inversesqrt(_a0164.y);
    _TMP27 = inversesqrt(_a0164.z);
    _TMP28 = inversesqrt(_a0164.w);
    _TMP20 = vec4(_TMP25, _TMP26, _TMP27, _TMP28);
    _TMP7 = 1.00000000E+00/_TMP20;
    _a0176 = _weights20034*_TMP7;
    _TMP16 = pow(_a0176.x, _wid0034.x);
    _TMP17 = pow(_a0176.y, _wid0034.y);
    _TMP18 = pow(_a0176.z, _wid0034.z);
    _TMP19 = pow(_a0176.w, _wid0034.w);
    _TMP8 = vec4(_TMP16, _TMP17, _TMP18, _TMP19);
    _x0186 = -_TMP8;
    _TMP16 = pow(2.71828198E+00, _x0186.x);
    _TMP17 = pow(2.71828198E+00, _x0186.y);
    _TMP18 = pow(2.71828198E+00, _x0186.z);
    _TMP19 = pow(2.71828198E+00, _x0186.w);
    _TMP185 = vec4(_TMP16, _TMP17, _TMP18, _TMP19);
    _weights20034 = ((5.09999990E-01*_TMP185)/3.00000012E-01)/(6.00000024E-01 + 2.00000003E-01*_wid0034);
    _mcol0034 = vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00);
    _a0198 = _xy0034.x*_IN1._output_size1.x;
    _a0200 = _a0198/2.00000000E+00;
    _TMP21 = abs(_a0200);
    _TMP22 = fract(_TMP21);
    _TMP23 = abs(2.00000000E+00);
    _c0198 = _TMP22*_TMP23;
    if (_a0198 < 0.00000000E+00) { // if begin
        _TMP24 = -_c0198;
    } else {
        _TMP24 = _c0198;
    } // end if
    if (_TMP24 < 1.00000000E+00) { // if begin
        _mcol0034.y = 6.99999988E-01;
    } else {
        _mcol0034.xz = vec2( 6.99999988E-01, 6.99999988E-01);
    } // end if
    _a0206 = _mcol0034*(_col0034*_weights0034 + _col20034*_weights20034);
    _TMP16 = pow(_a0206.x, 4.54545438E-01);
    _TMP17 = pow(_a0206.y, 4.54545438E-01);
    _TMP18 = pow(_a0206.z, 4.54545438E-01);
    _TMP19 = pow(_a0206.w, 4.54545438E-01);
    _final0034 = vec4(_TMP16, _TMP17, _TMP18, _TMP19);
    gl_FragColor = _final0034;
    return;
} // main end
