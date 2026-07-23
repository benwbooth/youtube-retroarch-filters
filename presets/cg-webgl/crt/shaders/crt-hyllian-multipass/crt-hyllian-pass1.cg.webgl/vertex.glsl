// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-hyllian-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-hyllian-multipass/crt-hyllian-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//semantic OutputGamma
//semantic PHOSPHOR
//semantic COLOR_BOOST
//semantic RED_BOOST
//semantic GREEN_BOOST
//semantic BLUE_BOOST
//semantic SCANLINES_STRENGTH
//semantic BEAM_MIN_WIDTH
//semantic BEAM_MAX_WIDTH
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 oPosition : $vout.POSITION : HPOS : 1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEX0 : -1 : 1

#version 110

struct prev {
    vec2 _video_size1;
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
    vec2 _texCoord2;
};

vec4 _oPosition1;
uniform vec4 _modelViewProj1[4];
vec4 _r0013;

 // main procedure, the original name was main_vertex
void main()
{


    _r0013.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0013.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0013.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0013.w = dot(_modelViewProj1[3], gl_Vertex);
    _oPosition1 = _r0013;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_Position = _r0013;
    return;
} // main end
