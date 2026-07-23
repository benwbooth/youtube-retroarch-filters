// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/GTU-famicom -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/GTU-famicom/combFilter_lite.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.IN
//semantic main_vertex.modelViewProj
//semantic combFilter
//semantic phaseOffset
//var float2 IN.video_size :  : _IN1._video_size : 0 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 0 : 1
//var float2 IN.output_size :  : _IN1._output_size : 0 : 1
//var float IN.frame_count :  : _IN1._frame_count : 0 : 1
//var float IN.frame_direction :  :  : 0 : 0
//var float IN.frame_rotation :  :  : 0 : 0
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float phaseOffset :  : _phaseOffset : -1 : 1
//var float4 position : $vin.POSITION : ATTR0 : 1 : 1
//var float4 oPosition : $vout.POSITION : HPOS : 2 : 1
//var float2 tex : $vin.TEXCOORD : ATTR8 : 4 : 1
//var float2 oTex : $vout.TEXCOORD : TEX0 : 5 : 1
//var float colorPhase : $vout._colorPhase1 : _colorPhase1 : 6 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

vec4 _oPosition1;
vec2 _oTex1;
varying float _colorPhase1;
uniform input _IN1;
uniform vec4 _modelViewProj1[4];
vec4 _r0005;
uniform float _phaseOffset;

 // main procedure, the original name was main_vertex
void main()
{

    vec2 _pos;

    _r0005.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0005.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0005.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0005.w = dot(_modelViewProj1[3], gl_Vertex);
    _oPosition1 = _r0005;
    _oTex1 = gl_MultiTexCoord0.xy;
    _pos = (gl_MultiTexCoord0.xy*_IN1._output_size.xy*_IN1._texture_size.xy)/_IN1._video_size.xy - 5.00000000E-01;
    _colorPhase1 = 8.00000000E+00 + _pos.x + _pos.y*4.00000000E+00 + _IN1._frame_count*4.00000000E+00 + 4.00000000E+00 + _phaseOffset*1.20000000E+01;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_Position = _r0005;
} // main end
