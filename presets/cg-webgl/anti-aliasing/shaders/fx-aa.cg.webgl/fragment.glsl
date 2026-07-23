// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/anti-aliasing/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: anti-aliasing/shaders/fx-aa.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  :  : 1 : 0
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 VOUT.vpos : $vin.TEXCOORD1 :  : 0 : 0
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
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
    vec4 _Color;
    vec4 _vpos1;
    vec2 _texCoord1;
};

vec4 _TMP19;
vec4 _TMP18;
vec4 _TMP17;
vec4 _TMP16;
vec2 _TMP15;
vec2 _TMP14;
float _TMP13;
float _TMP12;
float _TMP11;
float _TMP10;
float _TMP9;
float _TMP8;
float _TMP7;
float _TMP6;
float _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform input _IN1;
vec2 _inverse_resolution0027;
float _lumaNW0027;
float _lumaNE0027;
float _lumaSW0027;
float _lumaSE0027;
float _lumaM0027;
float _lumaMin0027;
float _lumaMax0027;
vec2 _dir0027;
float _dirReduce0027;
float _rcpDirMin0027;
vec3 _rgbA0027;
vec3 _rgbB0027;
float _lumaB0027;
vec4 _final0027;
vec2 _c0029;
vec2 _c0031;
vec2 _c0033;
vec2 _c0035;
float _a0065;
vec2 _b0073;
vec2 _c0077;
vec2 _c0079;
vec2 _c0081;
vec2 _c0083;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _inverse_resolution0027 = 1.00000000E+00/_IN1._video_size1.xy;
    _c0029 = (gl_TexCoord[0].xy + vec2( -1.00000000E+00, -1.00000000E+00))*_inverse_resolution0027;
    _TMP0 = texture2D(_decal, _c0029);
    _c0031 = (gl_TexCoord[0].xy + vec2( 1.00000000E+00, -1.00000000E+00))*_inverse_resolution0027;
    _TMP1 = texture2D(_decal, _c0031);
    _c0033 = (gl_TexCoord[0].xy + vec2( -1.00000000E+00, 1.00000000E+00))*_inverse_resolution0027;
    _TMP2 = texture2D(_decal, _c0033);
    _c0035 = (gl_TexCoord[0].xy + vec2( 1.00000000E+00, 1.00000000E+00))*_inverse_resolution0027;
    _TMP3 = texture2D(_decal, _c0035);
    _TMP4 = texture2D(_decal, gl_TexCoord[0].xy);
    _lumaNW0027 = dot(_TMP0.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _lumaNE0027 = dot(_TMP1.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _lumaSW0027 = dot(_TMP2.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _lumaSE0027 = dot(_TMP3.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _lumaM0027 = dot(_TMP4.xyz, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    _TMP5 = min(_lumaNW0027, _lumaNE0027);
    _TMP6 = min(_lumaSW0027, _lumaSE0027);
    _TMP7 = min(_TMP5, _TMP6);
    _lumaMin0027 = min(_lumaM0027, _TMP7);
    _TMP8 = max(_lumaNW0027, _lumaNE0027);
    _TMP9 = max(_lumaSW0027, _lumaSE0027);
    _TMP10 = max(_TMP8, _TMP9);
    _lumaMax0027 = max(_lumaM0027, _TMP10);
    _dir0027.x = -((_lumaNW0027 + _lumaNE0027) - (_lumaSW0027 + _lumaSE0027));
    _dir0027.y = (_lumaNW0027 + _lumaSW0027) - (_lumaNE0027 + _lumaSE0027);
    _a0065 = (_lumaNW0027 + _lumaNE0027 + _lumaSW0027 + _lumaSE0027)*3.12500000E-02;
    _dirReduce0027 = max(_a0065, 3.90625000E-03);
    _TMP11 = abs(_dir0027.x);
    _TMP12 = abs(_dir0027.y);
    _TMP13 = min(_TMP11, _TMP12);
    _rcpDirMin0027 = 1.00000000E+00/(_TMP13 + _dirReduce0027);
    _b0073 = _dir0027*_rcpDirMin0027;
    _TMP14 = max(vec2( -8.00000000E+00, -8.00000000E+00), _b0073);
    _TMP15 = min(vec2( 8.00000000E+00, 8.00000000E+00), _TMP14);
    _dir0027 = _TMP15*_inverse_resolution0027;
    _c0077 = gl_TexCoord[0].xy + _dir0027*-1.66666657E-01;
    _TMP16 = texture2D(_decal, _c0077);
    _c0079 = gl_TexCoord[0].xy + _dir0027*1.66666687E-01;
    _TMP17 = texture2D(_decal, _c0079);
    _rgbA0027 = 5.00000000E-01*(_TMP16.xyz + _TMP17.xyz);
    _c0081 = gl_TexCoord[0].xy*_inverse_resolution0027 + _dir0027*-5.00000000E-01;
    _TMP18 = texture2D(_decal, _c0081);
    _c0083 = gl_TexCoord[0].xy + _dir0027*5.00000000E-01;
    _TMP19 = texture2D(_decal, _c0083);
    _rgbB0027 = _rgbA0027*5.00000000E-01 + 2.50000000E-01*(_TMP18.xyz + _TMP19.xyz);
    _lumaB0027 = dot(_rgbB0027, vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01));
    if (_lumaB0027 < _lumaMin0027 || _lumaB0027 > _lumaMax0027) { // if begin
        _final0027 = vec4(_rgbA0027.x, _rgbA0027.y, _rgbA0027.z, 1.00000000E+00);
    } else {
        _final0027 = vec4(_rgbB0027.x, _rgbB0027.y, _rgbB0027.z, 1.00000000E+00);
    } // end if
    gl_FragColor = _final0027;
    return;
} // main end
