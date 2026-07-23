// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/super-xbr -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/super-xbr/super-8xbr-3d-pass3.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//semantic XBR_EDGE_STR
//semantic XBR_WEIGHT
//semantic XBR_EDGE_SHP
//semantic XBR_TEXTURE_SHP
//semantic XBR_ANTI_RINGING
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 color : $vin.COLOR : ATTR3 : 1 : 1
//var float2 texCoord1 : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float4 main_vertex.color : $vout.COLOR : COL0 : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEX0 : -1 : 1

#version 110

struct orig {
    vec2 _tex_coord;
    vec2 _texture_size1;
    sampler2D _texture;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec4 _position2;
    vec4 _color2;
    vec2 _texCoord;
};

uniform vec4 _modelViewProj1[4];
vec4 _r0010;

 // main procedure, the original name was main_vertex
void main()
{


    _r0010.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0010.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0010.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0010.w = dot(_modelViewProj1[3], gl_Vertex);
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_Position = _r0010;
    gl_FrontColor = gl_Color;
    return;
} // main end
