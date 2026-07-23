// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/color -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/color/vba-color.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic darken_screen
//var float2 IN.video_size :  : _IN1._video_size : 1 : 1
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
//var float2 main_vertex.texCoord : $vout.TEXCOORD : TEX0 : -1 : 1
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
    vec4 _Color;
};

uniform input _IN1;
vec4 _r0006;
uniform vec4 _modelViewProj[4];

 // main procedure, the original name was main_vertex
void main()
{

    vec2 _shift;
    vec2 _overscan_coord;

    _r0006.x = dot(_modelViewProj[0], gl_Vertex);
    _r0006.y = dot(_modelViewProj[1], gl_Vertex);
    _r0006.z = dot(_modelViewProj[2], gl_Vertex);
    _r0006.w = dot(_modelViewProj[3], gl_Vertex);
    _shift = (5.00000000E-01*_IN1._video_size)/_IN1._texture_size;
    _overscan_coord = (gl_MultiTexCoord0.xy - _shift) + _shift;
    gl_TexCoord[0].xy = _overscan_coord;
    gl_Position = _r0006;
    gl_FrontColor = gl_Color;
    return;
} // main end
