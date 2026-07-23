// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/borders/resources -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: borders/resources/imgborder-gameboy-player.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.IN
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
//var float2 IN.video_size :  : _IN1._video_size : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float box_scale :  : _box_scale : -1 : 1
//var float location :  : _location : -1 : 1
//var float out_res_x :  : _out_res_x : -1 : 1
//var float out_res_y :  : _out_res_y : -1 : 1
//var float in_res_x :  : _in_res_x : -1 : 1
//var float in_res_y :  : _in_res_y : -1 : 1
//var float4x4 modelViewProj :  : _modelViewProj[0], 4 : -1 : 1
//var bool VIN.dummy : $vin. :  : 0 : 0
//var float4 color : $vin.COLOR :  : 2 : 0
//var float4 position : $vin.POSITION : ATTR0 : 3 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 4 : 1
//var float2 t1 : $vin.TEXCOORD1 : ATTR9 : 5 : 1
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD : TEX0 : -1 : 1
//var float2 main_vertex.tex_border : $vout.TEXCOORD1 : TEX1 : -1 : 1

#version 110

#extension GL_EXT_gpu_shader4 : enable

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec4 _position2;
    vec2 _texCoord2;
    vec2 _tex_border;
};

uniform input _IN1;
vec4 _r0014;
uniform float _box_scale;
uniform float _location;
uniform float _out_res_x;
uniform float _out_res_y;
uniform float _in_res_x;
uniform float _in_res_y;
uniform vec4 _modelViewProj[4];

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    vec2 _out_res;
    vec2 _corrected_size;
    vec2 _scale;
    vec2 _middle;
    vec2 _diff;
    vec2 _dist;

    _r0014.x = dot(_modelViewProj[0], gl_Vertex);
    _r0014.y = dot(_modelViewProj[1], gl_Vertex);
    _r0014.z = dot(_modelViewProj[2], gl_Vertex);
    _r0014.w = dot(_modelViewProj[3], gl_Vertex);
    _out_res = vec2(_out_res_x, _out_res_y);
    _corrected_size = vec2(_in_res_x, _in_res_y)*(_box_scale/_box_scale);
    _scale = (_IN1._output_size/_corrected_size)/_box_scale;
    _middle = (_location*_IN1._video_size)/_IN1._texture_size;
    _diff = gl_MultiTexCoord0.xy - _middle;
    _OUT._texCoord2 = _middle + _diff*_scale;
    _dist = gl_MultiTexCoord1.xy - vec2( 4.99989986E-01, 4.99989986E-01);
    _OUT._tex_border = vec2( 4.99989986E-01, 4.99989986E-01) + (_dist*_IN1._output_size)/_out_res;
    gl_TexCoord[0].xy = _OUT._texCoord2;
    gl_TexCoord[1].xy = _OUT._tex_border;
    gl_Position = _r0014;
    return;
} // main end
