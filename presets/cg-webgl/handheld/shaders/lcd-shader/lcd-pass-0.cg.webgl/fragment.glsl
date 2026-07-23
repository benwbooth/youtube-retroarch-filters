// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/lcd-shader -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/lcd-shader/lcd-pass-0.cg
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
//var float response_time :  : _response_time : -1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float lineData.cell_height : $vin.TEXCOORD1 : TEX1 : 1 : 1
//var float lineData.texel_height : $vin.TEXCOORD2 : TEX2 : 1 : 1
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

struct line_data {
    float _cell_height;
    float _texel_height;
};

vec4 _ret_0;
float _TMP18;
float _TMP17;
float _TMP16;
float _TMP15;
float _TMP13;
vec4 _TMP12;
float _TMP11;
vec4 _TMP10;
float _TMP9;
vec4 _TMP8;
float _TMP7;
vec4 _TMP6;
float _TMP5;
vec4 _TMP4;
float _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
line_data _lineData1;
uniform input _IN1;
uniform prev_0 _PREV7;
uniform prev_1 _PREV11;
uniform prev_2 _PREV21;
uniform prev_3 _PREV31;
uniform prev_4 _PREV41;
uniform prev_5 _PREV51;
uniform prev_6 _PREV61;
float _b0056;
float _c0056;
float _a0058;
uniform float _response_time;

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _input_rgb;
    vec4 _out_color;
    float _is_on_line;
    vec3 _TMP29;

    _lineData1._texel_height = float(gl_TexCoord[2].x);
    _lineData1._cell_height = float(gl_TexCoord[1].x);
    _TMP0 = texture2D(_IN1._texture, gl_TexCoord[0].xy);
    _input_rgb = vec3(float(_TMP0.x), float(_TMP0.y), float(_TMP0.z));
    _TMP1 = texture2D(_PREV7._texture1, gl_TexCoord[0].xy);
    _input_rgb = vec3(float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP1.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_response_time).x), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP1.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_response_time).y), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP1.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_response_time).z));
    _TMP2 = texture2D(_PREV11._texture2, gl_TexCoord[0].xy);
    _TMP3 = _response_time*_response_time;
    _input_rgb = vec3(float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP2.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP3).x), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP2.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP3).y), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP2.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP3).z));
    _TMP4 = texture2D(_PREV21._texture3, gl_TexCoord[0].xy);
    _TMP5 = _response_time*_response_time*_response_time;
    _input_rgb = vec3(float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP4.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP5).x), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP4.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP5).y), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP4.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP5).z));
    _TMP6 = texture2D(_PREV31._texture4, gl_TexCoord[0].xy);
    _TMP7 = pow(_response_time, 4.00000000E+00);
    _input_rgb = vec3(float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP6.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP7).x), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP6.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP7).y), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP6.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP7).z));
    _TMP8 = texture2D(_PREV41._texture5, gl_TexCoord[0].xy);
    _TMP9 = pow(_response_time, 5.00000000E+00);
    _input_rgb = vec3(float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP8.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP9).x), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP8.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP9).y), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP8.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP9).z));
    _TMP10 = texture2D(_PREV51._texture6, gl_TexCoord[0].xy);
    _TMP11 = pow(_response_time, 6.00000000E+00);
    _input_rgb = vec3(float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP10.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP11).x), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP10.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP11).y), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP10.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP11).z));
    _TMP12 = texture2D(_PREV61._texture7, gl_TexCoord[0].xy);
    _TMP13 = pow(_response_time, 7.00000000E+00);
    _input_rgb = vec3(float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP12.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP13).x), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP12.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP13).y), float((vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)) + (_TMP12.xyz - vec3(float(_input_rgb.x), float(_input_rgb.y), float(_input_rgb.z)))*_TMP13).z));
    _out_color = vec4(_input_rgb.x, _input_rgb.y, _input_rgb.z, 1.00000000E+00);
    _b0056 = float(_lineData1._cell_height);
    _a0058 = gl_TexCoord[0].y/_b0056;
    _TMP15 = abs(_a0058);
    _TMP16 = fract(_TMP15);
    _TMP17 = abs(_b0056);
    _c0056 = _TMP16*_TMP17;
    if (gl_TexCoord[0].y < 0.00000000E+00) { // if begin
        _TMP18 = -_c0056;
    } else {
        _TMP18 = _c0056;
    } // end if
    _is_on_line = float(int((_TMP18 > float(_lineData1._texel_height))));
    _TMP29 = _out_color.xyz*_is_on_line;
    _out_color = vec4(_TMP29.x, _TMP29.y, _TMP29.z, _out_color.w - 5.00000000E-01*float(!bool(_is_on_line)));
    _ret_0 = vec4(float(_out_color.x), float(_out_color.y), float(_out_color.z), float(_out_color.w));
    gl_FragColor = _ret_0;
    return;
} // main end
