// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/glow -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/glow/gauss_horiz.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//semantic HORIZ_GAUSS_WIDTH
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 2 : 1
//var float2 IN.video_size :  :  : 4 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 4 : 1
//var float2 IN.output_size :  :  : 4 : 0
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 oPosition : $vout.POSITION : HPOS : 1 : 1
//var float2 tex : $vin.TEXCOORD : ATTR8 : 3 : 1
//var float2 oData.tex : $vout.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 5 : 1
//var float oData.pix_no : $vout._oData1._pix_no : _oData1._pix_no : 5 : 1
//var float oData.one : $vout._oData1._one : _oData1._one : 5 : 1

#version 110

struct data {
    vec2 _tex1;
    float _pix_no;
    float _one;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
};

vec4 _oPosition1;
data _oData1;
uniform vec4 _modelViewProj1[4];
uniform input _IN1;
vec4 _r0004;

 // main procedure, the original name was main_vertex
void main()
{


    _r0004.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0004.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0004.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0004.w = dot(_modelViewProj1[3], gl_Vertex);
    _oPosition1 = _r0004;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    _oData1._pix_no = gl_MultiTexCoord0.x*_IN1._texture_size.x;
    _oData1._one = 1.00000000E+00/_IN1._texture_size.x;
    gl_Position = _r0004;
} // main end
