// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/pal/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: pal/shaders/pal-singlepass.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.IN
//semantic FIR_GAIN
//semantic FIR_INVGAIN
//semantic PHASE_NOISE
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic FIR1
//semantic FIR2
//semantic FIR3
//semantic FIR4
//semantic FIR5
//semantic FIR6
//semantic FIR7
//semantic FIR8
//semantic FIR9
//semantic FIR10
//semantic FIR11
//semantic FIR12
//semantic FIR13
//semantic FIR14
//semantic FIR15
//semantic FIR16
//semantic FIR17
//semantic FIR18
//semantic FIR19
//semantic FIR20
//semantic counts_per_scanline_reciprocal
//semantic invx
//var float4x4 modelViewProj :  : _modelViewProj[0], 4 : -1 : 1
//var bool VIN.dummy : $vin. :  : 0 : 0
//var float4 color : $vin.COLOR : ATTR3 : 2 : 1
//var float4 position : $vin.POSITION : ATTR0 : 3 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 4 : 1
//var float2 t1 : $vin.TEXCOORD1 :  : 5 : 0
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEX0 : -1 : 1
//var float4 main_vertex.Color : $vout.COLOR : COL0 : -1 : 1
//default FIR1 = -0.008030271
//default FIR2 = 0.003107906
//default FIR3 = 0.01684135
//default FIR4 = 0.03254516
//default FIR5 = 0.04936014
//default FIR6 = 0.06625672
//default FIR7 = 0.08212015
//default FIR8 = 0.09584843
//default FIR9 = 0.106453
//default FIR10 = 0.1131514
//default FIR11 = 0.1154418
//default FIR12 = 0.1131514
//default FIR13 = 0.106453
//default FIR14 = 0.09584843
//default FIR15 = 0.08212015
//default FIR16 = 0.06625672
//default FIR17 = 0.04936014
//default FIR18 = 0.03254516
//default FIR19 = 0.01684135
//default FIR20 = 0.003107906
//default counts_per_scanline_reciprocal = 0.003524209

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

vec4 _r0030;
uniform vec4 _modelViewProj[4];

 // main procedure, the original name was main_vertex
void main()
{


    _r0030.x = dot(_modelViewProj[0], gl_Vertex);
    _r0030.y = dot(_modelViewProj[1], gl_Vertex);
    _r0030.z = dot(_modelViewProj[2], gl_Vertex);
    _r0030.w = dot(_modelViewProj[3], gl_Vertex);
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_Position = _r0030;
    gl_FrontColor = gl_Color;
    return;
} // main end
