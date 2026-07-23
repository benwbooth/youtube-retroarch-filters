// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/lcd-shader -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/lcd-shader/lcd-pass-2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.PASS1
//semantic main_fragment.IN
//semantic main_fragment.BACKGROUND : TEXUNIT2
//semantic LCD_to_input_ratio
//semantic bg_tint_r
//semantic bg_tint_g
//semantic bg_tint_b
//var sampler2D PASS1.texture : TEXUNIT1 : _PASS11._texture 1 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  :  : 2 : 0
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var sampler2D IN.texture : TEXUNIT0 : _IN1._texture1 0 : 2 : 1
//var sampler2D BACKGROUND : TEXUNIT2 : _BACKGROUND1 2 : 3 : 1
//var float LCD_to_input_ratio :  : _LCD_to_input_ratio : -1 : 1
//var float bg_tint_r :  : _bg_tint_r : -1 : 1
//var float bg_tint_g :  : _bg_tint_g : -1 : 1
//var float bg_tint_b :  : _bg_tint_b : -1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    sampler2D _texture1;
};

struct pass_1 {
    sampler2D _texture;
};

vec4 _ret_0;
float _TMP5;
float _TMP4;
float _TMP3;
vec3 _TMP6;
vec3 _TMP8;
vec3 _TMP7;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform pass_1 _PASS11;
uniform input _IN1;
uniform sampler2D _BACKGROUND1;
vec3 _x0030;
vec3 _TMP31;
uniform float _LCD_to_input_ratio;
uniform float _bg_tint_r;
uniform float _bg_tint_g;
uniform float _bg_tint_b;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _lcd_color;
    vec4 _input_color;
    vec4 _bg_color;
    vec4 _out_color;
    vec3 _TMP16;

    _TMP0 = texture2D(_IN1._texture1, gl_TexCoord[0].xy);
    _lcd_color = vec4(float(_TMP0.x), float(_TMP0.y), float(_TMP0.z), float(_TMP0.w));
    _TMP1 = texture2D(_PASS11._texture, gl_TexCoord[0].xy);
    _input_color = vec4(float(_TMP1.x), float(_TMP1.y), float(_TMP1.z), float(_TMP1.w));
    _TMP2 = texture2D(_BACKGROUND1, gl_TexCoord[0].xy);
    _bg_color = vec4(float(_TMP2.x), float(_TMP2.y), float(_TMP2.z), float(_TMP2.w));
    _TMP16 = vec3(float(_lcd_color.x), float(_lcd_color.y), float(_lcd_color.z))*_LCD_to_input_ratio + vec3(float(_input_color.x), float(_input_color.y), float(_input_color.z))*(1.00000000E+00 - _LCD_to_input_ratio);
    _out_color = vec4(float(_TMP16.x), float(_TMP16.y), float(_TMP16.z), _input_color.w);
    _TMP3 = -1.00000000E+00 + _bg_color.x*1.99902344E+00;
    _TMP4 = -1.00000000E+00 + _bg_color.y*1.99902344E+00;
    _TMP5 = -1.00000000E+00 + _bg_color.z*1.99902344E+00;
    _x0030 = vec3(float(_bg_tint_r) + _TMP3, float(_bg_tint_g) + _TMP4, float(_bg_tint_b) + _TMP5);
    _TMP7 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), vec3(float(_x0030.x), float(_x0030.y), float(_x0030.z)));
    _TMP6 = vec3(float(_TMP7.x), float(_TMP7.y), float(_TMP7.z));
    _TMP8 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), vec3(float(_TMP6.x), float(_TMP6.y), float(_TMP6.z)));
    _TMP31 = vec3(float(_TMP8.x), float(_TMP8.y), float(_TMP8.z));
    _out_color.xyz = _TMP31*float((_out_color.w == 0.00000000E+00)) + _out_color.xyz*float(!bool(float((_out_color.w == 0.00000000E+00))));
    _ret_0 = vec4(float(_out_color.x), float(_out_color.y), float(_out_color.z), float(_out_color.w));
    gl_FragColor = _ret_0;
    return;
} // main end
