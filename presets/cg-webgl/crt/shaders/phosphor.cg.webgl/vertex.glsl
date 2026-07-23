// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/phosphor.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.IN
//semantic INPUT_GAMMA
//semantic OUTPUT_GAMMA
//semantic COLOR_BOOST
//semantic decal
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float4x4 modelViewProj :  : _modelViewProj[0], 4 : -1 : 1
//var bool VIN.dummy : $vin. :  : 0 : 0
//var float4 color : $vin.COLOR : ATTR3 : 2 : 1
//var float4 position : $vin.POSITION : ATTR0 : 3 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 4 : 1
//var float2 t1 : $vin.TEXCOORD1 :  : 5 : 0
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEX0 : -1 : 1
//var float2 main_vertex.coord : $vout.TEXCOORD2 : TEX2 : -1 : 1
//var float2 main_vertex.coord_prev : $vout.TEXCOORD3 : TEX3 : -1 : 1
//var float2 main_vertex.coord_prev_prev : $vout.TEXCOORD4 : TEX4 : -1 : 1
//var float2 main_vertex.tex_index : $vout.TEXCOORD5 : TEX5 : -1 : 1
//var float4 main_vertex.Color : $vout.COLOR : COL0 : -1 : 1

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
    vec2 _coord;
    vec2 _coord_prev;
    vec2 _coord_prev_prev;
    vec2 _tex_index;
    vec4 _Color;
};

uniform input _IN1;
vec4 _r0008;
uniform vec4 _modelViewProj[4];

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    vec2 _one_x;

    _r0008.x = dot(_modelViewProj[0], gl_Vertex);
    _r0008.y = dot(_modelViewProj[1], gl_Vertex);
    _r0008.z = dot(_modelViewProj[2], gl_Vertex);
    _r0008.w = dot(_modelViewProj[3], gl_Vertex);
    _one_x = vec2(1.00000000E+00/(3.00000000E+00*_IN1._texture_size.x), 0.00000000E+00);
    _OUT._coord_prev = gl_MultiTexCoord0.xy - _one_x;
    _OUT._coord_prev_prev = gl_MultiTexCoord0.xy - 2.00000000E+00*_one_x;
    _OUT._tex_index = gl_MultiTexCoord0.xy*_IN1._texture_size;
    gl_TexCoord[2].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[5].xy = _OUT._tex_index;
    gl_TexCoord[0].xy = _OUT._texCoord2;
    gl_TexCoord[3].xy = _OUT._coord_prev;
    gl_TexCoord[4].xy = _OUT._coord_prev_prev;
    gl_Position = _r0008;
    gl_FrontColor = gl_Color;
    return;
} // main end
