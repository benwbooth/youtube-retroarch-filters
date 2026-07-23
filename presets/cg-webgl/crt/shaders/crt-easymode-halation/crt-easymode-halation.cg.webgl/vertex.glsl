// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-easymode-halation -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-easymode-halation/crt-easymode-halation.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.IN
//semantic BRIGHTNESS
//semantic DIFFUSION
//semantic GAMMA_OUTPUT
//semantic GEOM_CORNER_SIZE
//semantic GEOM_CORNER_SMOOTH
//semantic GEOM_CURVATURE
//semantic GEOM_WARP
//semantic HALATION
//semantic INTERLACING_TOGGLE
//semantic MASK_SIZE
//semantic MASK_STRENGTH_MAX
//semantic MASK_STRENGTH_MIN
//semantic MASK_TYPE
//semantic SCANLINE_BEAM_MAX
//semantic SCANLINE_BEAM_MIN
//semantic SCANLINE_STRENGTH_MAX
//semantic SCANLINE_STRENGTH_MIN
//semantic SHARPNESS_H
//semantic SHARPNESS_V
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float4x4 modelViewProj :  : _modelViewProj[0], 4 : -1 : 1
//var bool VIN.dummy : $vin. :  : 0 : 0
//var float4 color : $vin.COLOR : ATTR3 : 2 : 1
//var float4 position : $vin.POSITION : ATTR0 : 3 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 4 : 1
//var float2 t1 : $vin.TEXCOORD1 :  : 5 : 0
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEX0 : -1 : 1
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

vec4 _r0024;
uniform vec4 _modelViewProj[4];

 // main procedure, the original name was main_vertex
void main()
{


    _r0024.x = dot(_modelViewProj[0], gl_Vertex);
    _r0024.y = dot(_modelViewProj[1], gl_Vertex);
    _r0024.z = dot(_modelViewProj[2], gl_Vertex);
    _r0024.w = dot(_modelViewProj[3], gl_Vertex);
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_Position = _r0024;
    gl_FrontColor = gl_Color;
    return;
} // main end
