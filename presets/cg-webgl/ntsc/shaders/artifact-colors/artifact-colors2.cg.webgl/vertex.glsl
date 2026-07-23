// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/ntsc/shaders/artifact-colors -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: ntsc/shaders/artifact-colors/artifact-colors2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.IN
//semantic F_COL
//semantic SATURATION
//semantic BRIGHTNESS
//semantic F_LUMA_LP
//semantic HUE
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic pi
//semantic tau
//semantic yiq2rgb
//var float4x4 modelViewProj :  : _modelViewProj[0], 4 : -1 : 1
//var bool VIN.dummy : $vin. :  : 0 : 0
//var float4 color : $vin.COLOR : ATTR3 : 2 : 1
//var float4 position : $vin.POSITION : ATTR0 : 3 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 4 : 1
//var float2 t1 : $vin.TEXCOORD1 :  : 5 : 0
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEX0 : -1 : 1
//var float4 main_vertex.Color : $vout.COLOR : COL0 : -1 : 1
//default pi = 3.141593
//default tau = 6.283185
//default yiq2rgb[0] = 1 1 1
//default yiq2rgb[1] = 0.956 -0.272 -1.106
//default yiq2rgb[2] = 0.621 -0.647 1.703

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

vec4 _r0013;
uniform vec4 _modelViewProj[4];

 // main procedure, the original name was main_vertex
void main()
{


    _r0013.x = dot(_modelViewProj[0], gl_Vertex);
    _r0013.y = dot(_modelViewProj[1], gl_Vertex);
    _r0013.z = dot(_modelViewProj[2], gl_Vertex);
    _r0013.w = dot(_modelViewProj[3], gl_Vertex);
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_Position = _r0013;
    gl_FrontColor = gl_Color;
    return;
} // main end
