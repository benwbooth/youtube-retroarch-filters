// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/anti-aliasing/shaders/reverse-aa-post3x -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: anti-aliasing/shaders/reverse-aa-post3x/reverse-aa-post3x-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//semantic RAA_SHR1
//semantic RAA_SMT1
//semantic RAA_DVT1
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float2 IN.video_size :  :  : 4 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 4 : 1
//var float2 IN.output_size :  :  : 4 : 0
//var float IN.frame_count :  :  : 4 : 0
//var float IN.frame_direction :  :  : 4 : 0
//var float IN.frame_rotation :  :  : 4 : 0
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 color : $vin.COLOR : ATTR3 : 1 : 1
//var float2 texCoord1 : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float4 main_vertex.color : $vout.COLOR : COL0 : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEX0 : -1 : 1
//var float2 main_vertex.t1 : $vout.TEXCOORD1 : TEX1 : -1 : 1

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
    vec4 _color2;
    vec2 _texCoord2;
    vec2 _t1;
};

uniform vec4 _modelViewProj1[4];
uniform input _IN1;
vec4 _r0006;

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    vec2 _texCoord;

    _r0006.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0006.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0006.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0006.w = dot(_modelViewProj1[3], gl_Vertex);
    _texCoord = gl_MultiTexCoord0.xy + vec2( 1.00000001E-07, 1.00000001E-07);
    _OUT._t1 = 1.00000000E+00/_IN1._texture_size;
    gl_TexCoord[0].xy = _texCoord;
    gl_TexCoord[1].xy = _OUT._t1;
    gl_Position = _r0006;
    gl_FrontColor = gl_Color;
    return;
} // main end
