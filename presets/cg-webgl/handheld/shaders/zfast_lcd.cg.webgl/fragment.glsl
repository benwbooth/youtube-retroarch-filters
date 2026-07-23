// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/zfast_lcd.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic BORDERMULT
//semantic GBAGAMMA
//semantic modelViewProj
//semantic decal
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float BORDERMULT :  : _BORDERMULT : -1 : 1
//var float GBAGAMMA :  : _GBAGAMMA : -1 : 1
//var sampler2D decal :  : _decal : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float2 VOUT.invSize : $vin.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size2;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size3;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord;
    vec4 _Color;
    vec2 _invSize1;
};

vec4 _ret_0;
vec4 _TMP1;
vec2 _TMP0;
out_vertex _VOUT1;
uniform input _IN1;
vec2 _texcoordInPixels0010;
vec2 _centerCoord0010;
vec2 _distFromCenter0010;
float _Y0010;
float _YY0010;
float _YYY0010;
float _LineWeight0010;
vec3 _colour0010;
vec2 _a0014;
vec2 _c0018;
uniform float _BORDERMULT;
uniform float _GBAGAMMA;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _texcoordInPixels0010 = gl_TexCoord[0].xy*_IN1._texture_size1.xy;
    _TMP0 = floor(_texcoordInPixels0010.xy);
    _centerCoord0010 = _TMP0 + vec2( 5.00000000E-01, 5.00000000E-01);
    _a0014 = _centerCoord0010 - _texcoordInPixels0010;
    _distFromCenter0010 = abs(_a0014);
    _Y0010 = max(_distFromCenter0010.x, _distFromCenter0010.y);
    _Y0010 = _Y0010*_Y0010;
    _YY0010 = _Y0010*_Y0010;
    _YYY0010 = _YY0010*_Y0010;
    _LineWeight0010 = _YY0010 - 2.70000005E+00*_YYY0010;
    _LineWeight0010 = 1.00000000E+00 - _BORDERMULT*_LineWeight0010;
    _c0018 = gl_TexCoord[0].xy*_centerCoord0010;
    _TMP1 = texture2D(_decal, _c0018);
    _colour0010 = _TMP1.xyz*_LineWeight0010;
    if (_GBAGAMMA > 5.00000000E-01) { // if begin
        _colour0010.xyz = _colour0010.xyz*(6.00000024E-01 + 4.00000006E-01*_colour0010.xyz);
    } // end if
    _ret_0 = vec4(_colour0010.x, _colour0010.y, _colour0010.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
