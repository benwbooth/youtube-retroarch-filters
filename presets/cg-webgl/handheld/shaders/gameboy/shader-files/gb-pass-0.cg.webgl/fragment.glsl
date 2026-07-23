// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/gameboy/shader-files -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/gameboy/shader-files/gb-pass-0.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.PREV
//semantic main_fragment.PREV1
//semantic main_fragment.PREV2
//semantic main_fragment.PREV3
//semantic main_fragment.PREV4
//semantic main_fragment.PREV5
//semantic main_fragment.PREV6
//semantic main_fragment.COLOR_PALETTE : TEXUNIT8
//semantic baseline_alpha
//semantic response_time
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  :  : 2 : 0
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var sampler2D IN.texture : TEXUNIT0 : _IN1._texture 0 : 2 : 1
//var sampler2D PREV.texture : TEXUNIT1 : _PREV7._texture1 1 : 3 : 1
//var sampler2D PREV1.texture : TEXUNIT2 : _PREV11._texture2 2 : 4 : 1
//var sampler2D PREV2.texture : TEXUNIT3 : _PREV21._texture3 3 : 5 : 1
//var sampler2D PREV3.texture : TEXUNIT4 : _PREV31._texture4 4 : 6 : 1
//var sampler2D PREV4.texture : TEXUNIT5 : _PREV41._texture5 5 : 7 : 1
//var sampler2D PREV5.texture : TEXUNIT6 : _PREV51._texture6 6 : 8 : 1
//var sampler2D PREV6.texture : TEXUNIT7 : _PREV61._texture7 7 : 9 : 1
//var sampler2D COLOR_PALETTE : TEXUNIT8 : _COLOR_PALETTE1 8 : 10 : 1
//var float baseline_alpha :  : _baseline_alpha : -1 : 1
//var float response_time :  : _response_time : -1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float2 matrixData.dot_size : $vin.TEXCOORD1 : TEX1 : 1 : 1
//var float2 matrixData.one_texel : $vin.TEXCOORD2 : TEX2 : 1 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    sampler2D _texture;
};

struct prev_0 {
    sampler2D _texture1;
};

struct prev_1 {
    sampler2D _texture2;
};

struct prev_2 {
    sampler2D _texture3;
};

struct prev_3 {
    sampler2D _texture4;
};

struct prev_4 {
    sampler2D _texture5;
};

struct prev_5 {
    sampler2D _texture6;
};

struct prev_6 {
    sampler2D _texture7;
};

struct matrix_data {
    vec2 _dot_size;
    vec2 _one_texel;
};

vec4 _ret_0;
vec4 _TMP25;
float _TMP24;
vec3 _TMP23;
vec4 _TMP22;
float _TMP21;
vec3 _TMP20;
vec4 _TMP19;
float _TMP18;
vec3 _TMP17;
vec4 _TMP16;
float _TMP15;
vec3 _TMP14;
vec4 _TMP13;
float _TMP12;
vec3 _TMP11;
vec4 _TMP10;
float _TMP9;
vec3 _TMP8;
vec4 _TMP7;
vec3 _TMP6;
vec4 _TMP5;
vec3 _TMP4;
vec4 _TMP3;
bool _TMP2;
float _TMP0;
float _TMP29;
float _TMP28;
float _TMP27;
float _TMP26;
matrix_data _matrixData1;
uniform input _IN1;
uniform prev_0 _PREV7;
uniform prev_1 _PREV11;
uniform prev_2 _PREV21;
uniform prev_3 _PREV31;
uniform prev_4 _PREV41;
uniform prev_5 _PREV51;
uniform prev_6 _PREV61;
uniform sampler2D _COLOR_PALETTE1;
float _b0044;
float _c0044;
float _a0046;
float _b0052;
float _c0052;
float _a0054;
bvec2 _a0060;
vec3 _a0064;
vec3 _a0068;
vec3 _a0072;
vec3 _a0076;
vec3 _a0080;
vec3 _a0086;
vec3 _a0092;
vec3 _a0098;
uniform float _baseline_alpha;
uniform float _response_time;

 // main procedure, the original name was main_fragment
void main()
{

    int _is_on_dot;
    vec3 _input_rgb;
    vec4 _out_color;

    _matrixData1._one_texel = vec2(float(gl_TexCoord[2].x), float(gl_TexCoord[2].y));
    _matrixData1._dot_size = vec2(float(gl_TexCoord[1].x), float(gl_TexCoord[1].y));
    _b0044 = float(_matrixData1._dot_size.x);
    _a0046 = gl_TexCoord[0].x/_b0044;
    _TMP26 = abs(_a0046);
    _TMP27 = fract(_TMP26);
    _TMP28 = abs(_b0044);
    _c0044 = _TMP27*_TMP28;
    if (gl_TexCoord[0].x < 0.00000000E+00) { // if begin
        _TMP29 = -_c0044;
    } else {
        _TMP29 = _c0044;
    } // end if
    _TMP0 = _TMP29;
    _b0052 = float(_matrixData1._dot_size.y);
    _a0054 = gl_TexCoord[0].y/_b0052;
    _TMP26 = abs(_a0054);
    _TMP27 = fract(_TMP26);
    _TMP28 = abs(_b0052);
    _c0052 = _TMP27*_TMP28;
    if (gl_TexCoord[0].y < 0.00000000E+00) { // if begin
        _TMP29 = -_c0052;
    } else {
        _TMP29 = _c0052;
    } // end if
    _a0060 = bvec2(bool(int((_TMP0 > float(_matrixData1._one_texel.x)))), bool(int((_TMP29 > float(_matrixData1._one_texel.y)))));
    _TMP2 = _a0060.x && _a0060.y;
    _is_on_dot = int(_TMP2);
    _TMP3 = texture2D(_IN1._texture, gl_TexCoord[0].xy);
    _a0064 = 1.00000000E+00 - _TMP3.xyz;
    _TMP4 = abs(_a0064);
    _input_rgb = vec3(float(_TMP4.x), float(_TMP4.y), float(_TMP4.z));
    _TMP5 = texture2D(_PREV7._texture1, gl_TexCoord[0].xy);
    _a0068 = 1.00000000E+00 - _TMP5.xyz;
    _TMP6 = abs(_a0068);
    _input_rgb = vec3(float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP6 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_response_time).x), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP6 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_response_time).y), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP6 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_response_time).z));
    _TMP7 = texture2D(_PREV11._texture2, gl_TexCoord[0].xy);
    _a0072 = 1.00000000E+00 - _TMP7.xyz;
    _TMP8 = abs(_a0072);
    _TMP9 = _response_time*_response_time;
    _input_rgb = vec3(float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP8 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP9).x), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP8 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP9).y), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP8 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP9).z));
    _TMP10 = texture2D(_PREV21._texture3, gl_TexCoord[0].xy);
    _a0076 = 1.00000000E+00 - _TMP10.xyz;
    _TMP11 = abs(_a0076);
    _TMP12 = _response_time*_response_time*_response_time;
    _input_rgb = vec3(float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP11 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP12).x), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP11 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP12).y), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP11 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP12).z));
    _TMP13 = texture2D(_PREV31._texture4, gl_TexCoord[0].xy);
    _a0080 = 1.00000000E+00 - _TMP13.xyz;
    _TMP14 = abs(_a0080);
    _TMP15 = pow(_response_time, 4.00000000E+00);
    _input_rgb = vec3(float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP14 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP15).x), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP14 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP15).y), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP14 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP15).z));
    _TMP16 = texture2D(_PREV41._texture5, gl_TexCoord[0].xy);
    _a0086 = 1.00000000E+00 - _TMP16.xyz;
    _TMP17 = abs(_a0086);
    _TMP18 = pow(_response_time, 5.00000000E+00);
    _input_rgb = vec3(float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP17 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP18).x), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP17 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP18).y), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP17 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP18).z));
    _TMP19 = texture2D(_PREV51._texture6, gl_TexCoord[0].xy);
    _a0092 = 1.00000000E+00 - _TMP19.xyz;
    _TMP20 = abs(_a0092);
    _TMP21 = pow(_response_time, 6.00000000E+00);
    _input_rgb = vec3(float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP20 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP21).x), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP20 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP21).y), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP20 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP21).z));
    _TMP22 = texture2D(_PREV61._texture7, gl_TexCoord[0].xy);
    _a0098 = 1.00000000E+00 - _TMP22.xyz;
    _TMP23 = abs(_a0098);
    _TMP24 = pow(_response_time, 7.00000000E+00);
    _input_rgb = vec3(float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP23 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP24).x), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP23 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP24).y), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP23 - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP24).z));
    _TMP25 = texture2D(_COLOR_PALETTE1, vec2( 7.50000000E-01, 5.00000000E-01));
    _out_color = vec4(float(_TMP25.x), float(_TMP25.y), float(_TMP25.z), float((float((float((_input_rgb.x + _input_rgb.y + _input_rgb.z))/3.00000000E+00)) + float(_is_on_dot)*_baseline_alpha)));
    _out_color.w = _out_color.w*float(_is_on_dot);
    _ret_0 = vec4(float(_out_color.x), float(_out_color.y), float(_out_color.z), float(_out_color.w));
    gl_FragColor = _ret_0;
    return;
} // main end
