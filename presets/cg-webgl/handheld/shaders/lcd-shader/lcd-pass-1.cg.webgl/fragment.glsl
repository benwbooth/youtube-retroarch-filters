// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/lcd-shader -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/lcd-shader/lcd-pass-1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic cell_scale
//semantic triad_color_0_r
//semantic triad_color_0_g
//semantic triad_color_0_b
//semantic triad_color_1_r
//semantic triad_color_1_g
//semantic triad_color_1_b
//semantic triad_color_2_r
//semantic triad_color_2_g
//semantic triad_color_2_b
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  :  : 2 : 0
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var sampler2D IN.texture : TEXUNIT0 : _IN1._texture 0 : 2 : 1
//var float cell_scale :  : _cell_scale : -1 : 1
//var float triad_color_0_r :  : _triad_color_0_r : -1 : 1
//var float triad_color_0_g :  : _triad_color_0_g : -1 : 1
//var float triad_color_0_b :  : _triad_color_0_b : -1 : 1
//var float triad_color_1_r :  : _triad_color_1_r : -1 : 1
//var float triad_color_1_g :  : _triad_color_1_g : -1 : 1
//var float triad_color_1_b :  : _triad_color_1_b : -1 : 1
//var float triad_color_2_r :  : _triad_color_2_r : -1 : 1
//var float triad_color_2_g :  : _triad_color_2_g : -1 : 1
//var float triad_color_2_b :  : _triad_color_2_b : -1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float texData.dX : $vin.TEXCOORD1 : TEX1 : 1 : 1
//var float texData.two_dX : $vin.TEXCOORD2 : TEX2 : 1 : 1
//var float texData.three_dX : $vin.TEXCOORD3 : TEX3 : 1 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    sampler2D _texture;
};

struct texture_data {
    float _dX;
    float _two_dX;
    float _three_dX;
};

vec4 _ret_0;
float _TMP5;
float _TMP4;
float _TMP3;
float _TMP10;
vec4 _TMP2;
vec3 _TMP0;
vec3 _TMP1;
float _TMP9;
float _TMP8;
float _TMP7;
float _TMP6;
uniform input _IN1;
float _b0024;
float _c0024;
float _a0026;
uniform float _cell_scale;
uniform float _triad_color_0_r;
uniform float _triad_color_0_g;
uniform float _triad_color_0_b;
uniform float _triad_color_1_r;
uniform float _triad_color_1_g;
uniform float _triad_color_1_b;
uniform float _triad_color_2_r;
uniform float _triad_color_2_g;
uniform float _triad_color_2_b;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _out_color;

    _b0024 = _cell_scale*gl_TexCoord[3].x;
    _a0026 = gl_TexCoord[0].x/_b0024;
    _TMP6 = abs(_a0026);
    _TMP7 = fract(_TMP6);
    _TMP8 = abs(_b0024);
    _c0024 = _TMP7*_TMP8;
    if (gl_TexCoord[0].x < 0.00000000E+00) { // if begin
        _TMP9 = -_c0024;
    } else {
        _TMP9 = _c0024;
    } // end if
    if (_TMP9 < _cell_scale*gl_TexCoord[1].x) { // if begin
        _TMP0 = vec3(float(_triad_color_0_r), float(_triad_color_0_g), float(_triad_color_0_b));
    } else {
        if (_TMP9 < _cell_scale*gl_TexCoord[2].x) { // if begin
            _TMP1 = vec3(float(_triad_color_1_r), float(_triad_color_1_g), float(_triad_color_1_b));
        } else {
            _TMP1 = vec3(float(_triad_color_2_r), float(_triad_color_2_g), float(_triad_color_2_b));
        } // end if
        _TMP0 = _TMP1;
    } // end if
    _TMP2 = texture2D(_IN1._texture, gl_TexCoord[0].xy);
    _out_color = vec4(float(_TMP2.x), float(_TMP2.y), float(_TMP2.z), float(_TMP2.w));
    _TMP10 = min(float(_out_color.x), float(_TMP0.x));
    _TMP3 = float(_TMP10);
    _TMP10 = min(float(_out_color.y), float(_TMP0.y));
    _TMP4 = float(_TMP10);
    _TMP10 = min(float(_out_color.z), float(_TMP0.z));
    _TMP5 = float(_TMP10);
    _out_color.xyz = vec3(_TMP3, _TMP4, _TMP5);
    _ret_0 = vec4(float(_out_color.x), float(_out_color.y), float(_out_color.z), float(_out_color.w));
    gl_FragColor = _ret_0;
    return;
} // main end
