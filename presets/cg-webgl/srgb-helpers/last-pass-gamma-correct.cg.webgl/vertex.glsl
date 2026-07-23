// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/srgb-helpers -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: srgb-helpers/last-pass-gamma-correct.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 color : $vin.COLOR :  : 1 : 0
//var float2 tex_uv : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float2 main_vertex.tex_uv : $vout.TEXCOORD0 : TEX0 : -1 : 1

#version 110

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
    vec2 _tex_uv2;
};

uniform vec4 _modelViewProj1[4];
vec4 _r0003;

 // main procedure, the original name was main_vertex
void main()
{


    _r0003.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0003.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0003.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0003.w = dot(_modelViewProj1[3], gl_Vertex);
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_Position = _r0003;
    return;
} // main end
