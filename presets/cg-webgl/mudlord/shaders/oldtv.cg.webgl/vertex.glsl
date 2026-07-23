// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/mudlord/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: mudlord/shaders/oldtv.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.IN
//semantic main_vertex.modelViewProj
//semantic OLDTV_CHROMA
//semantic OLDTV_CHROMA_SHIFT
//semantic OLDTV_USE_BARREL
//semantic OLDTV_BARREL_VALUE
//semantic OLDTV_BARREL_VALUE2
//semantic OLDTV_USE_RAND
//semantic OLDTV_USE_LUMA
//semantic OLDTV_FRAME_LIMIT
//semantic OLDTV_FRAME_SHAPE
//semantic OLDTV_FRAME_SHARPNESS
//semantic OLDTV_INTERFERENCE
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 4 : 1
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 1 : 1
//var float4 vpos : $vin.TEXCOORD1 :  : 2 : 0
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float4 main_vertex.vpos : $vout.TEXCOORD1 : TEX1 : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEX0 : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct VERTEX_OUTPUT {
    vec4 _position2;
    vec4 _vpos2;
    vec2 _texCoord2;
};

struct output {
    vec4 _color;
};

uniform vec4 _modelViewProj1[4];
vec4 _r0014;

 // main procedure, the original name was main_vertex
void main()
{


    _r0014.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0014.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0014.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0014.w = dot(_modelViewProj1[3], gl_Vertex);
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[1] = _r0014;
    gl_Position = _r0014;
    return;
} // main end
