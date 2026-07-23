// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-lottes-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-lottes-multipass/crt-lottes-multipass.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic hardScan
//semantic warpX
//semantic warpY
//semantic maskDark
//semantic maskLight
//semantic shadowMask
//semantic brightboost
//semantic hardBloomScan
//semantic hardBloomPix
//semantic bloomAmount
//semantic shape
//semantic IN_global
//semantic s3minus1_global
//semantic s3plus1_global
//semantic s5minus2_global
//semantic s5_global
//semantic s5plus2_global
//semantic s7minus1_global
//semantic s7_global
//semantic s7plus1_global
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 2 : 1
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 oPosition : $vout.POSITION : HPOS : 1 : 1
//var float2 tex : $vin.TEXCOORD : ATTR8 : 3 : 1
//var float2 oTex : $vout.TEXCOORD : TEX0 : 4 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct prev {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    sampler2D _texture;
};

vec4 _oPosition1;
vec2 _oTex1;
uniform vec4 _modelViewProj1[4];
vec4 _r0022;

 // main procedure, the original name was main_vertex
void main()
{


    _r0022.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0022.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0022.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0022.w = dot(_modelViewProj1[3], gl_Vertex);
    _oPosition1 = _r0022;
    _oTex1 = gl_MultiTexCoord0.xy;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_Position = _r0022;
} // main end
