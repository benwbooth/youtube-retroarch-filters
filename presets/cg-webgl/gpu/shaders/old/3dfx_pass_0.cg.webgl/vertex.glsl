// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/gpu/shaders/old -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: gpu/shaders/old/3dfx_pass_0.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic erroredtable
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 color : $vin.COLOR : ATTR3 : 1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float4 oPosition : $vout.POSITION : HPOS : 4 : 1
//var float4 oColor : $vout.COLOR : COL0 : 5 : 1
//var float2 otexCoord : $vout.TEXCOORD : TEX0 : 6 : 1
//default erroredtable[0] = 16
//default erroredtable[1] = 4
//default erroredtable[2] = 13
//default erroredtable[3] = 1
//default erroredtable[4] = 8
//default erroredtable[5] = 12
//default erroredtable[6] = 5
//default erroredtable[7] = 9
//default erroredtable[8] = 14
//default erroredtable[9] = 2
//default erroredtable[10] = 15
//default erroredtable[11] = 3
//default erroredtable[12] = 6
//default erroredtable[13] = 10
//default erroredtable[14] = 7
//default erroredtable[15] = 11

#version 110

struct output {
    vec4 _color2;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

vec4 _oColor1;
vec4 _oPosition1;
vec2 _otexCoord1;
uniform vec4 _modelViewProj1[4];
vec4 _r0003;

 // main procedure, the original name was main_vertex
void main()
{


    _r0003.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0003.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0003.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0003.w = dot(_modelViewProj1[3], gl_Vertex);
    _oPosition1 = _r0003;
    _oColor1 = gl_Color;
    _otexCoord1 = gl_MultiTexCoord0.xy;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_Position = _r0003;
    gl_FrontColor = gl_Color;
} // main end
