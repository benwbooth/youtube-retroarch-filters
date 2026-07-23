// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/borders/resources -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: borders/resources/imgborder-gameboy-player.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic box_scale
//semantic location
//semantic out_res_x
//semantic out_res_y
//semantic in_res_x
//semantic in_res_y
//semantic border_on_top
//semantic opacity
//semantic decal : TEXUNIT0
//semantic bg : TEXUNIT1
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float border_on_top :  : _border_on_top : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var sampler2D bg : TEXUNIT1 : _bg 1 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD : TEXCOORD : 0 : 1
//var float2 VOUT.tex_border : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count2;
    float _frame_direction;
};

struct orig {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size3;
    vec2 _texture_size3;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord;
    vec2 _tex_border1;
};

vec4 _TMP0;
uniform input _IN1;
vec4 _TMP15;
vec4 _frame0016;
vec4 _background0016;
uniform float _border_on_top;
uniform sampler2D _decal;
uniform sampler2D _bg;

 // main procedure, the original name was main_fragment
void main()
{


    _frame0016 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP0 = texture2D(_bg, gl_TexCoord[1].xy);
    _background0016 = vec4(_TMP0.x, _TMP0.y, _TMP0.z, _TMP0.w);
    if ((gl_TexCoord[0].xy*(_IN1._texture_size1.xy/_IN1._video_size1.xy)).x < 1.00000000E+00 && (gl_TexCoord[0].xy*(_IN1._texture_size1.xy/_IN1._video_size1.xy)).x > 0.00000000E+00 && (gl_TexCoord[0].xy*(_IN1._texture_size1.xy/_IN1._video_size1.xy)).y < 1.00000000E+00 && (gl_TexCoord[0].xy*(_IN1._texture_size1.xy/_IN1._video_size1.xy)).y > 0.00000000E+00 && _border_on_top > 5.00000000E-01) { // if begin
        _background0016.w = 0.00000000E+00;
    } // end if
    _TMP15 = _frame0016 + _background0016.w*(_background0016 - _frame0016);
    gl_FragColor = _TMP15;
    return;
} // main end
