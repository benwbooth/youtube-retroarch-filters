// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/motionblur/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: motionblur/shaders/feedback.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.IN
//semantic main_vertex.FEEDBACK
//semantic mixfactor
//var float2 IN.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 0 : 1
//var float4 IN.vertex_coord : $vin.gl_Vertex : gl_Vertex : 0 : 1
//var float4x4 IN.mvp_matrix :  : _IN1._mvp_matrix[0], 4 : 0 : 1
//var sampler2D IN.texture :  :  : 0 : 0
//var float2 FEEDBACK.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 1 : 1
//var float4 FEEDBACK.vertex_coord : $vin.gl_Vertex : gl_Vertex : 1 : 0
//var float4x4 FEEDBACK.mvp_matrix :  : _FEEDBACK1._mvp_matrix[0], 4 : 1 : 0
//var sampler2D FEEDBACK.texture :  :  : 1 : 0
//var float2 IN.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 0 : 1
//var float4 IN.vertex_coord : $vin.gl_Vertex : gl_Vertex : 0 : 1
//var float4x4 IN.mvp_matrix :  : _IN1._mvp_matrix[0], 4 : 0 : 1
//var sampler2D IN.texture :  :  : 0 : 0
//var float2 FEEDBACK.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 1 : 1
//var float4 FEEDBACK.vertex_coord : $vin.gl_Vertex : gl_Vertex : 1 : 0
//var float4x4 FEEDBACK.mvp_matrix :  : _FEEDBACK1._mvp_matrix[0], 4 : 1 : 0
//var sampler2D FEEDBACK.texture :  :  : 1 : 0
//var float4 oPosition : $vout.POSITION : HPOS : 2 : 1
//var float2 vert.tex : $vout.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 3 : 1
//var float2 vert.feedback_tex : $vout.gl_TexCoord[1].xy : gl_TexCoord[1].xy : 3 : 1

#version 110

struct input {
    vec2 _tex_coord;
    vec4 _vertex_coord;
    vec4 _mvp_matrix[4];
    sampler2D _texture;
};

struct vertex_data {
    vec2 _tex;
    vec2 _feedback_tex;
};

vec4 _oPosition1;
vertex_data _vert1;
uniform input _IN1;
uniform input _FEEDBACK1;
vec4 _r0005;

 // main procedure, the original name was main_vertex
void main()
{


    _r0005.x = dot(_IN1._mvp_matrix[0], gl_Vertex);
    _r0005.y = dot(_IN1._mvp_matrix[1], gl_Vertex);
    _r0005.z = dot(_IN1._mvp_matrix[2], gl_Vertex);
    _r0005.w = dot(_IN1._mvp_matrix[3], gl_Vertex);
    _oPosition1 = _r0005;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[1].xy = gl_MultiTexCoord0.xy;
    gl_Position = _r0005;
} // main end
