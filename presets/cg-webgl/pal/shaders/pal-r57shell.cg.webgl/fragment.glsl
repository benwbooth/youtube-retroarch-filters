// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/pal/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: pal/shaders/pal-r57shell.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.tex : TEXUNIT0
//semantic main_fragment.IN
//semantic Gamma
//semantic Brightness
//semantic Contrast
//semantic Saturation
//semantic HueShift
//semantic HueRotation
//semantic Ywidth
//semantic Uwidth
//semantic Vwidth
//semantic TV_Pixels
//semantic SizeX
//semantic SizeY
//semantic dark_scanline
//semantic Phase_Y
//semantic Phase_One
//semantic Phase_Two
//var sampler2D tex : TEXUNIT0 : _tex2 0 : 0 : 1
//var float2 IN.video_size :  : _IN2._video_size : 2 : 1
//var float2 IN.texture_size :  : _IN2._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float Gamma :  : _Gamma : -1 : 1
//var float Brightness :  : _Brightness : -1 : 1
//var float Contrast :  : _Contrast : -1 : 1
//var float Saturation :  : _Saturation : -1 : 1
//var float HueShift :  : _HueShift : -1 : 1
//var float HueRotation :  : _HueRotation : -1 : 1
//var int Ywidth :  : _Ywidth : -1 : 1
//var int Uwidth :  : _Uwidth : -1 : 1
//var int Vwidth :  : _Vwidth : -1 : 1
//var int SizeX :  : _SizeX : -1 : 1
//var int SizeY :  : _SizeY : -1 : 1
//var float Phase_Y :  : _Phase_Y : -1 : 1
//var float Phase_One :  : _Phase_One : -1 : 1
//var float2 coords : $vin.TEXCOORD0 : TEX0 : 1 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

vec4 _ret_0;
vec3 _TMP15;
float _TMP22;
float _TMP21;
float _TMP20;
vec3 _TMP23;
float _TMP11;
vec2 _TMP10;
float _TMP7;
vec2 _TMP6;
float _TMP19;
float _TMP18;
float _TMP17;
float _TMP16;
vec2 _TMP2;
float _TMP1;
uniform sampler2D _tex2;
uniform input _IN2;
vec2 _size0048;
vec2 _uv0048;
vec2 _sh0048;
vec2 _pc0048;
float _alpha0048;
float _ustep0048;
float _ss0048;
float _ysum0048;
float _usum0048;
float _vsum0048;
int _i10048;
vec4 _res10048;
float _a110048;
float _sig10048;
vec4 _res110048;
float _a210048;
float _sig110048;
vec3 _rgb0048;
vec3 _a10048;
vec3 _a20048;
vec3 _ssrgb0048;
float _x0050;
vec2 _x0052;
vec2 _b0054;
float _a0056;
float _c0056;
float _a0058;
vec3 _r0066;
float _TMP73;
float _a0076;
float _TMP77;
float _a0080;
vec2 _val0082;
vec2 _a0082;
vec2 _c0086;
vec3 _r0088;
float _TMP95;
float _a0098;
float _TMP99;
float _a0102;
vec2 _val0104;
vec2 _a0104;
float _TMP107;
float _a0110;
float _TMP111;
float _a0114;
vec3 _r0116;
vec3 _v0116;
vec3 _TMP119;
vec3 _r0134;
vec3 _r0142;
vec3 _TMP151;
uniform float _Gamma;
uniform float _Brightness;
uniform float _Contrast;
uniform float _Saturation;
uniform float _HueShift;
uniform float _HueRotation;
uniform int _Ywidth;
uniform int _Uwidth;
uniform int _Vwidth;
uniform int _SizeX;
uniform int _SizeY;
uniform float _Phase_Y;
uniform float _Phase_One;

 // main procedure, the original name was main_fragment
void main()
{


    _size0048 = vec2(float(_SizeX), float(_SizeY));
    _x0050 = gl_TexCoord[0].y*_IN2._texture_size.y;
    _TMP1 = floor(_x0050);
    _uv0048 = vec2(gl_TexCoord[0].x + (gl_TexCoord[0].x*float((float(_Ywidth)/8.00000000E+00)))/_size0048.x, (_TMP1 + 5.00000000E-01)/_IN2._texture_size.y);
    _sh0048 = ((_IN2._video_size/_IN2._texture_size)/_size0048)*vec2( 1.39999998E+00, -1.00000000E+00);
    _pc0048 = ((_uv0048*_IN2._texture_size)/_IN2._video_size)*_size0048*vec2( 1.00000000E+01, 1.00000000E+00);
    _x0052 = vec2(_pc0048.x, _pc0048.y);
    _TMP2 = floor(_x0052);
    _b0054 = vec2(2.00000000E+00, _Phase_Y*2.00000000E+00);
    _alpha0048 = dot(_TMP2, _b0054);
    _alpha0048 = _alpha0048 + _Phase_One*2.00000000E+00;
    _ustep0048 = ((_IN2._video_size.x/_IN2._texture_size.x)/_size0048.x)/1.00000000E+01;
    _ss0048 = 2.00000000E+00;
    _a0056 = ((_uv0048.y*_IN2._texture_size.y)/_IN2._video_size.y)*_size0048.y;
    _a0058 = _a0056/2.00000000E+00;
    _TMP16 = abs(_a0058);
    _TMP17 = fract(_TMP16);
    _TMP18 = abs(2.00000000E+00);
    _c0056 = _TMP17*_TMP18;
    if (_a0056 < 0.00000000E+00) { // if begin
        _TMP19 = -_c0056;
    } else {
        _TMP19 = _c0056;
    } // end if
    if (_TMP19 > 1.00000000E+00) { // if begin
        _alpha0048 = -_alpha0048 + 1.20120000E+04;
        _ss0048 = -2.00000000E+00;
    } // end if
    _ysum0048 = 0.00000000E+00;
    _usum0048 = 0.00000000E+00;
    _vsum0048 = 0.00000000E+00;
    _i10048 = 0;
    for (; float(_i10048) < 2.40000000E+01; _i10048 = _i10048 + 1) { // for begin
        _res10048 = texture2D(_tex2, _uv0048);
        _r0066.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _res10048.xyz);
        _r0066.y = dot(vec3( -1.47108003E-01, -2.88804024E-01, 4.35912013E-01), _res10048.xyz);
        _r0066.z = dot(vec3( 6.14776969E-01, -5.14798999E-01, -9.99779999E-02), _res10048.xyz);
        _a110048 = (_alpha0048 + (_HueShift + 2.50000000E+00)*2.00000000E+00) - _r0066.x*_ss0048*_HueRotation;
        _a0076 = _a110048*2.61799395E-01;
        _TMP73 = sin(_a0076);
        _a0080 = _a110048*2.61799395E-01;
        _TMP77 = cos(_a0080);
        _a0082 = vec2(_TMP73, _TMP77);
        _val0082 = vec2(float((_a0082.x > 0.00000000E+00)), float((_a0082.y > 0.00000000E+00)));
        _TMP6 = _val0082 - vec2(float((_a0082.x < 0.00000000E+00)), float((_a0082.y < 0.00000000E+00)));
        _TMP7 = dot(_r0066.yz, _TMP6);
        _sig10048 = _r0066.x + _TMP7;
        _c0086 = _uv0048 + _sh0048;
        _res110048 = texture2D(_tex2, _c0086);
        _r0088.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _res110048.xyz);
        _r0088.y = dot(vec3( -1.47108003E-01, -2.88804024E-01, 4.35912013E-01), _res110048.xyz);
        _r0088.z = dot(vec3( 6.14776969E-01, -5.14798999E-01, -9.99779999E-02), _res110048.xyz);
        _a210048 = (((_HueShift + 2.50000000E+00)*2.00000000E+00 + 1.20120000E+04) - _alpha0048) + _r0066.x*_ss0048*_HueRotation;
        _a0098 = _a210048*2.61799395E-01;
        _TMP95 = sin(_a0098);
        _a0102 = _a210048*2.61799395E-01;
        _TMP99 = cos(_a0102);
        _a0104 = vec2(_TMP95, _TMP99);
        _val0104 = vec2(float((_a0104.x > 0.00000000E+00)), float((_a0104.y > 0.00000000E+00)));
        _TMP10 = _val0104 - vec2(float((_a0104.x < 0.00000000E+00)), float((_a0104.y < 0.00000000E+00)));
        _TMP11 = dot(_r0088.yz, _TMP10);
        _sig110048 = _r0088.x + _TMP11;
        if (_i10048 < _Ywidth) { // if begin
            _ysum0048 = _ysum0048 + _sig10048;
        } // end if
        if (_i10048 < _Uwidth) { // if begin
            _a0110 = _alpha0048*2.61799395E-01;
            _TMP107 = sin(_a0110);
            _usum0048 = _usum0048 + (_sig10048 + _sig110048)*_TMP107;
        } // end if
        if (_i10048 < _Vwidth) { // if begin
            _a0114 = _alpha0048*2.61799395E-01;
            _TMP111 = cos(_a0114);
            _vsum0048 = _vsum0048 + (_sig10048 - _sig110048)*_TMP111;
        } // end if
        _alpha0048 = _alpha0048 - _ss0048;
        _uv0048.x = _uv0048.x - _ustep0048;
    } // end for
    _ysum0048 = _ysum0048*(_Contrast/float(_Ywidth));
    _usum0048 = _usum0048*((_Contrast*_Saturation)/float(_Uwidth));
    _vsum0048 = _vsum0048*((_Contrast*_Saturation)/float(_Vwidth));
    _v0116 = vec3(_ysum0048 + _Brightness, _usum0048, _vsum0048);
    _r0116 = _v0116.xxx + _v0116.y*vec3( 0.00000000E+00, -3.94731373E-01, 2.03252029E+00);
    _r0116 = _r0116 + _v0116.z*vec3( 1.14025092E+00, -5.80809236E-01, 0.00000000E+00);
    _TMP23 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _r0116);
    _TMP119 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP23);
    _TMP20 = pow(_TMP119.x, _Gamma);
    _TMP21 = pow(_TMP119.y, _Gamma);
    _TMP22 = pow(_TMP119.z, _Gamma);
    _rgb0048 = vec3(_TMP20, _TMP21, _TMP22);
    _r0134.x = dot(vec3( 4.30619001E-01, 3.41541886E-01, 1.78309098E-01), _rgb0048);
    _r0134.y = dot(vec3( 2.22037897E-01, 7.06638396E-01, 7.13236034E-02), _rgb0048);
    _r0134.z = dot(vec3( 2.01852992E-02, 1.29550397E-01, 9.39094424E-01), _rgb0048);
    _r0142.x = dot(vec3( 3.24060011E+00, -1.53719997E+00, -4.98600006E-01), _r0134);
    _r0142.y = dot(vec3( -9.68900025E-01, 1.87580001E+00, 4.14999984E-02), _r0134);
    _r0142.z = dot(vec3( 5.57000004E-02, -2.03999996E-01, 1.05700004E+00), _r0134);
    _TMP23 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _r0142);
    _TMP151 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP23);
    _a10048 = 1.29200001E+01*_TMP151;
    _TMP20 = pow(_TMP151.x, 4.16666657E-01);
    _TMP21 = pow(_TMP151.y, 4.16666657E-01);
    _TMP22 = pow(_TMP151.z, 4.16666657E-01);
    _TMP15 = vec3(_TMP20, _TMP21, _TMP22);
    _a20048 = 1.05499995E+00*_TMP15 - 5.49999997E-02;
    _ssrgb0048 = vec3(_TMP151.x < 3.13080009E-03 ? _a10048.x : _a20048.x, _TMP151.y < 3.13080009E-03 ? _a10048.y : _a20048.y, _TMP151.z < 3.13080009E-03 ? _a10048.z : _a20048.z);
    _ret_0 = vec4(_ssrgb0048.x, _ssrgb0048.y, _ssrgb0048.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
