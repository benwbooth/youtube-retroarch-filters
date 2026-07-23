// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/mudlord/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: mudlord/shaders/oldtv.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//semantic OLDTV_CHROMA
//semantic OLDTV_CHROMA_SHIFT
//semantic OLDTV_USE_BARREL
//semantic OLDTV_BARREL_VALUE
//semantic OLDTV_BARREL_VALUE2
//semantic OLDTV_USE_RAND
//semantic OLDTV_USE_LUMA
//semantic OLDTV_FRAME_LIMIT
//semantic OLDTV_FRAME_SHAPE
//semantic OLDTV_FRAME_SHARPNESS
//semantic OLDTV_INTERFERENCE
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  :  : 2 : 0
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  : _IN1._frame_count : 2 : 1
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float OLDTV_CHROMA :  : _OLDTV_CHROMA : -1 : 1
//var float OLDTV_CHROMA_SHIFT :  : _OLDTV_CHROMA_SHIFT : -1 : 1
//var float OLDTV_USE_BARREL :  : _OLDTV_USE_BARREL : -1 : 1
//var float OLDTV_BARREL_VALUE :  : _OLDTV_BARREL_VALUE : -1 : 1
//var float OLDTV_BARREL_VALUE2 :  : _OLDTV_BARREL_VALUE2 : -1 : 1
//var float OLDTV_USE_RAND :  : _OLDTV_USE_RAND : -1 : 1
//var float OLDTV_USE_LUMA :  : _OLDTV_USE_LUMA : -1 : 1
//var float OLDTV_FRAME_LIMIT :  : _OLDTV_FRAME_LIMIT : -1 : 1
//var float OLDTV_FRAME_SHAPE :  : _OLDTV_FRAME_SHAPE : -1 : 1
//var float OLDTV_FRAME_SHARPNESS :  : _OLDTV_FRAME_SHARPNESS : -1 : 1
//var float OLDTV_INTERFERENCE :  : _OLDTV_INTERFERENCE : -1 : 1
//var float4 VAR.vpos : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float2 VAR.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 main_fragment.color : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct VERTEX_OUTPUT {
    vec4 _vpos;
    vec2 _texCoord;
};

struct output {
    vec4 _color;
};

vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
float _TMP4;
float _TMP1;
float _TMP3;
float _TMP2;
float _TMP0;
VERTEX_OUTPUT _TMP8;
uniform sampler2D _decal1;
uniform input _IN1;
vec2 _cc0023;
float _TMP26;
float _x0027;
float _frame_cnt0033;
vec2 _constant10033;
float _constant20033;
float _x0041;
float _TMP42;
float _x0043;
float _shift0053;
vec2 _c0055;
vec2 _c0059;
float _shift0061;
vec2 _c0063;
vec2 _c0067;
uniform float _OLDTV_CHROMA;
uniform float _OLDTV_CHROMA_SHIFT;
uniform float _OLDTV_USE_BARREL;
uniform float _OLDTV_BARREL_VALUE;
uniform float _OLDTV_BARREL_VALUE2;
uniform float _OLDTV_USE_RAND;
uniform float _OLDTV_USE_LUMA;
uniform float _OLDTV_FRAME_LIMIT;
uniform float _OLDTV_FRAME_SHAPE;
uniform float _OLDTV_FRAME_SHARPNESS;
uniform float _OLDTV_INTERFERENCE;

 // main procedure, the original name was main_fragment
void main()
{

    output _OUT;
    vec2 _p;
    float _rand;
    float _f;
    vec4 _image1;
    float _luminance1;
    vec4 _distortion1;
    vec4 _distortion2;

    _TMP8._vpos = gl_TexCoord[1]/gl_TexCoord[1].w;
    _p = gl_TexCoord[0].xy;
    if (_OLDTV_USE_BARREL == 1.00000000E+00) { // if begin
        _cc0023 = gl_TexCoord[0].xy - _OLDTV_BARREL_VALUE2;
        _p = gl_TexCoord[0].xy + _cc0023*(_cc0023.x + _OLDTV_BARREL_VALUE*_cc0023.x*_cc0023.x)*_OLDTV_BARREL_VALUE;
    } // end if
    _rand = 1.00000000E+00;
    _f = (1.00000000E+00 - _TMP8._vpos.x*_TMP8._vpos.x)*(1.00000000E+00 - _TMP8._vpos.y*_TMP8._vpos.y);
    _TMP0 = pow(_f, _OLDTV_FRAME_SHAPE);
    _x0027 = _OLDTV_FRAME_SHARPNESS*(_TMP0 - _OLDTV_FRAME_LIMIT);
    _TMP1 = min(1.00000000E+00, _x0027);
    _TMP26 = max(0.00000000E+00, _TMP1);
    if (_OLDTV_USE_RAND == 1.00000000E+00) { // if begin
        _frame_cnt0033 = cos(_IN1._frame_count);
        _constant10033 = _frame_cnt0033*vec2( 1.29090910E+01, 7.82307663E+01);
        _constant20033 = (_frame_cnt0033*4.81344000E+05)/1.10000000E+01;
        _TMP2 = dot(_p, _constant10033);
        _TMP3 = sin(_TMP2);
        _x0041 = _TMP3*_constant20033;
        _TMP4 = fract(_x0041);
        _x0043 = _TMP4 + 2.00000003E-01;
        _TMP1 = min(1.00000000E+00, _x0043);
        _TMP42 = max(0.00000000E+00, _TMP1);
        _rand = _TMP42;
    } // end if
    if (_OLDTV_USE_LUMA == 1.00000000E+00) { // if begin
        _image1 = texture2D(_decal1, _p);
        _luminance1 = dot(_image1.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
        _image1.xyz = vec3(_luminance1, _luminance1, _luminance1);
        _shift0053 = _OLDTV_CHROMA/_OLDTV_CHROMA_SHIFT;
        _c0055 = _p + _shift0053;
        _TMP5 = texture2D(_decal1, _c0055);
        _TMP6 = texture2D(_decal1, _p);
        _c0059 = _p - _shift0053;
        _TMP7 = texture2D(_decal1, _c0059);
        _distortion1 = vec4(_TMP5.x, _TMP6.y, _TMP7.z, 1.00000000E+00);
        _OUT._color = _TMP26*((_OLDTV_INTERFERENCE*_distortion1)*_rand + _image1);
    } else {
        _shift0061 = _OLDTV_CHROMA/_OLDTV_CHROMA_SHIFT;
        _c0063 = _p + _shift0061;
        _TMP5 = texture2D(_decal1, _c0063);
        _TMP6 = texture2D(_decal1, _p);
        _c0067 = _p - _shift0061;
        _TMP7 = texture2D(_decal1, _c0067);
        _distortion2 = vec4(_TMP5.x, _TMP6.y, _TMP7.z, 1.00000000E+00);
        _OUT._color = _TMP26*((_OLDTV_INTERFERENCE*_distortion2)*_rand);
    } // end if
    gl_FragColor = _OUT._color;
    return;
} // main end
