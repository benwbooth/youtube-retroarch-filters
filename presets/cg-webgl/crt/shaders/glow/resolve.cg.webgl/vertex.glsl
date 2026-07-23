// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/glow -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/glow/resolve.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.PASSPREV4
//semantic main_vertex.modelViewProj
//semantic BLOOM_STRENGTH
//semantic OUTPUT_GAMMA
//var float2 PASSPREV4.video_size :  :  : 2 : 0
//var float2 PASSPREV4.texture_size :  :  : 2 : 0
//var sampler2D PASSPREV4.texture :  :  : 2 : 0
//var float2 PASSPREV4.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 2 : 1
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 1 : 1
//var float2 PASSPREV4.video_size :  :  : 2 : 0
//var float2 PASSPREV4.texture_size :  :  : 2 : 0
//var sampler2D PASSPREV4.texture :  :  : 2 : 0
//var float2 PASSPREV4.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 2 : 1
//var float4 oPosition : $vout.POSITION : HPOS : 4 : 1
//var float2 vert.tex : $vout.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 5 : 1
//var float2 vert.prev : $vout.gl_TexCoord[1].xy : gl_TexCoord[1].xy : 5 : 1

#version 110

struct prev {
    vec2 _video_size;
    vec2 _texture_size;
    sampler2D _texture;
    vec2 _tex_coord;
};

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
};

struct VertexData {
    vec2 _tex;
    vec2 _prev;
};

vec4 _oPosition1;
VertexData _vert1;
uniform prev _PASSPREV41;
uniform vec4 _modelViewProj1[4];
vec4 _r0005;

 // main procedure, the original name was main_vertex
void main()
{


    _r0005.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0005.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0005.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0005.w = dot(_modelViewProj1[3], gl_Vertex);
    _oPosition1 = _r0005;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[1].xy = gl_MultiTexCoord0.xy;
    gl_Position = _r0005;
} // main end
