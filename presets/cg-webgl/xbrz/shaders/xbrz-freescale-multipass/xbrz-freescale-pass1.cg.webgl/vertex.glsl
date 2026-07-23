// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbrz/shaders/xbrz-freescale-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbrz/shaders/xbrz-freescale-multipass/xbrz-freescale-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 color : $vin.COLOR : ATTR3 : 1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float4 oPosition : $vout.POSITION : HPOS : 4 : 1
//var float4 oColor : $vout.COLOR : COL0 : 5 : 1
//var float2 otexCoord : $vout.TEXCOORD : TEX0 : 6 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct passprev {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    float _frame_count1;
    float _frame_direction1;
    sampler2D _texture;
};

struct output {
    vec4 _color2;
};

vec4 _oColor1;
vec4 _oPosition1;
vec2 _otexCoord1;
uniform vec4 _modelViewProj1[4];
vec4 _r0002;

 // main procedure, the original name was main_vertex
void main()
{


    _r0002.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0002.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0002.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0002.w = dot(_modelViewProj1[3], gl_Vertex);
    _oPosition1 = _r0002;
    _oColor1 = gl_Color;
    _otexCoord1 = gl_MultiTexCoord0.xy*1.00010002E+00;
    gl_TexCoord[0].xy = _otexCoord1;
    gl_Position = _r0002;
    gl_FrontColor = gl_Color;
} // main end
