// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/mudlord/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: mudlord/shaders/waterpaint-mudlord.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.IN
//semantic WATERPAINT_EDGE_COLOR_AMOUNT
//semantic WATERPAINT_DETAIL
//var sampler2D s0 : TEXUNIT0 : _TMP69 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float WATERPAINT_EDGE_COLOR_AMOUNT :  : _WATERPAINT_EDGE_COLOR_AMOUNT : -1 : 1
//var float WATERPAINT_DETAIL :  : _WATERPAINT_DETAIL : -1 : 1
//var float2 Tex : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float4 main_fragment.color : $vout.COLOR : COL : -1 : 1

#version 110

struct output {
    vec4 _color1;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

vec4 _TMP1;
float _TMP12;
vec4 _TMP11;
vec4 _TMP10;
float _TMP9;
float _TMP8;
float _TMP7;
float _TMP6;
float _TMP5;
float _TMP4;
float _TMP3;
float _TMP2;
uniform input _IN1;
vec4 _g000019;
vec4 _g010019;
vec4 _g020019;
vec4 _g100019;
vec4 _g120019;
vec4 _g200019;
vec4 _g210019;
vec4 _g220019;
vec4 _Gx0019;
vec4 _Gy0019;
vec4 _color0019;
vec2 _c0021;
vec2 _c0023;
vec2 _c0025;
vec2 _c0027;
vec2 _c0029;
vec2 _c0031;
vec2 _c0033;
vec2 _c0035;
float _x0057;
float _TMP58;
vec2 _c0065;

uniform sampler2D _TMP69;

uniform float _WATERPAINT_EDGE_COLOR_AMOUNT;
uniform float _WATERPAINT_DETAIL;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _outcolor;
    vec2 _texelSize;
    vec2 _offset;
    vec4 _sum;
    vec4 _pixelColor;
    output _OUT;

    _texelSize = 1.00000000E+00/_IN1._texture_size;
    _offset = vec2(_texelSize.x, _texelSize.y);

    _c0021 = gl_TexCoord[0].xy + vec2(-_offset.x, -_offset.y);
    _g000019 = texture2D(_TMP69, _c0021);

    _c0023 = gl_TexCoord[0].xy + vec2(0.00000000E+00, -_offset.y);
    _g010019 = texture2D(_TMP69, _c0023);

    _c0025 = gl_TexCoord[0].xy + vec2(_offset.x, -_offset.y);
    _g020019 = texture2D(_TMP69, _c0025);

    _c0027 = gl_TexCoord[0].xy + vec2(-_offset.x, 0.00000000E+00);
    _g100019 = texture2D(_TMP69, _c0027);

    _c0029 = gl_TexCoord[0].xy + vec2(_offset.x, 0.00000000E+00);
    _g120019 = texture2D(_TMP69, _c0029);

    _c0031 = gl_TexCoord[0].xy + vec2(-_offset.x, _offset.y);
    _g200019 = texture2D(_TMP69, _c0031);

    _c0033 = gl_TexCoord[0].xy + vec2(0.00000000E+00, _offset.y);
    _g210019 = texture2D(_TMP69, _c0033);

    _c0035 = gl_TexCoord[0].xy + vec2(_offset.x, _offset.y);
    _g220019 = texture2D(_TMP69, _c0035);
    _TMP2 = dot(_g000019.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _TMP3 = dot(_g010019.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _TMP4 = dot(_g020019.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _TMP5 = dot(_g100019.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _TMP6 = dot(_g120019.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _TMP7 = dot(_g200019.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _TMP8 = dot(_g210019.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _TMP9 = dot(_g220019.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _Gx0019 = -(vec4(_TMP2, _TMP2, _TMP2, _TMP2) + 2.00000000E+00*vec4(_TMP5, _TMP5, _TMP5, _TMP5) + vec4(_TMP7, _TMP7, _TMP7, _TMP7)) + vec4(_TMP4, _TMP4, _TMP4, _TMP4) + 2.00000000E+00*vec4(_TMP6, _TMP6, _TMP6, _TMP6) + vec4(_TMP9, _TMP9, _TMP9, _TMP9);
    _Gy0019 = -(vec4(_TMP2, _TMP2, _TMP2, _TMP2) + 2.00000000E+00*vec4(_TMP3, _TMP3, _TMP3, _TMP3) + vec4(_TMP4, _TMP4, _TMP4, _TMP4)) + vec4(_TMP7, _TMP7, _TMP7, _TMP7) + 2.00000000E+00*vec4(_TMP8, _TMP8, _TMP8, _TMP8) + vec4(_TMP9, _TMP9, _TMP9, _TMP9);
    _TMP10 = abs(_Gx0019);
    _TMP11 = abs(_Gy0019);
    _color0019 = _TMP10 + _TMP11;
    _x0057 = _color0019.x*2.00000003E-01;
    _TMP12 = min(1.00000000E+00, _x0057);
    _TMP58 = max(0.00000000E+00, _TMP12);
    _c0065 = gl_TexCoord[0].xy + -6.00000000E+00*_offset.xy;
    _TMP1 = texture2D(_TMP69, _c0065);
    _sum = _TMP1*2.21600011E-03;
    _c0065 = gl_TexCoord[0].xy + -5.00000000E+00*_offset.xy;
    _TMP1 = texture2D(_TMP69, _c0065);
    _sum = _sum + _TMP1*8.76399968E-03;
    _c0065 = gl_TexCoord[0].xy + -4.00000000E+00*_offset.xy;
    _TMP1 = texture2D(_TMP69, _c0065);
    _sum = _sum + _TMP1*2.69949995E-02;
    _c0065 = gl_TexCoord[0].xy + -3.00000000E+00*_offset.xy;
    _TMP1 = texture2D(_TMP69, _c0065);
    _sum = _sum + _TMP1*6.47590011E-02;
    _c0065 = gl_TexCoord[0].xy + -2.00000000E+00*_offset.xy;
    _TMP1 = texture2D(_TMP69, _c0065);
    _sum = _sum + _TMP1*1.20985001E-01;
    _c0065 = gl_TexCoord[0].xy + -_offset.xy;
    _TMP1 = texture2D(_TMP69, _c0065);
    _sum = _sum + _TMP1*1.76033005E-01;
    _TMP1 = texture2D(_TMP69, gl_TexCoord[0].xy);
    _sum = _sum + _TMP1*1.99470997E-01;
    _c0065 = gl_TexCoord[0].xy + _offset.xy;
    _TMP1 = texture2D(_TMP69, _c0065);
    _sum = _sum + _TMP1*1.76033005E-01;
    _c0065 = gl_TexCoord[0].xy + 2.00000000E+00*_offset.xy;
    _TMP1 = texture2D(_TMP69, _c0065);
    _sum = _sum + _TMP1*1.20985001E-01;
    _c0065 = gl_TexCoord[0].xy + 3.00000000E+00*_offset.xy;
    _TMP1 = texture2D(_TMP69, _c0065);
    _sum = _sum + _TMP1*6.47590011E-02;
    _c0065 = gl_TexCoord[0].xy + 4.00000000E+00*_offset.xy;
    _TMP1 = texture2D(_TMP69, _c0065);
    _sum = _sum + _TMP1*2.69949995E-02;
    _c0065 = gl_TexCoord[0].xy + 5.00000000E+00*_offset.xy;
    _TMP1 = texture2D(_TMP69, _c0065);
    _sum = _sum + _TMP1*8.76399968E-03;
    _c0065 = gl_TexCoord[0].xy + 6.00000000E+00*_offset.xy;
    _TMP1 = texture2D(_TMP69, _c0065);
    _sum = _sum + _TMP1*2.21600011E-03;
    _pixelColor = texture2D(_TMP69, gl_TexCoord[0].xy);
    _outcolor = (_TMP58*_WATERPAINT_DETAIL*(1.00000000E+00 - _WATERPAINT_EDGE_COLOR_AMOUNT) + ((_TMP58*_WATERPAINT_DETAIL)*_pixelColor)*_WATERPAINT_EDGE_COLOR_AMOUNT) + _sum;
    _OUT._color1.xyz = _outcolor.xyz;
    gl_FragColor = _OUT._color1;
    return;
} // main end
