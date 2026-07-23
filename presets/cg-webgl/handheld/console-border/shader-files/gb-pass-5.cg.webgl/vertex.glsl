// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/console-border/shader-files -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/console-border/shader-files/gb-pass-5.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//semantic SCALE
//semantic OUT_X
//semantic OUT_Y
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 2 : 1
//var float2 IN.video_size :  : _IN1._video_size : 7 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 7 : 1
//var float2 IN.output_size :  : _IN1._output_size : 7 : 1
//var float IN.frame_count :  :  : 7 : 0
//var float SCALE :  : _SCALE : -1 : 1
//var float OUT_X :  : _OUT_X : -1 : 1
//var float OUT_Y :  : _OUT_Y : -1 : 1
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 oPosition : $vout.POSITION : HPOS : 1 : 1
//var float2 tex : $vin.TEXCOORD : ATTR8 : 3 : 1
//var float2 oTex : $vout.TEXCOORD : TEX0 : 4 : 1
//var float2 tex_border : $vin.TEXCOORD1 : ATTR9 : 5 : 1
//var float2 otex_border : $vout.TEXCOORD1 : TEX1 : 6 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
};

vec4 _oPosition1;
vec2 _otex_border1;
vec2 _oTex1;
uniform vec4 _modelViewProj1[4];
uniform input _IN1;
vec4 _r0006;
uniform float _SCALE;
uniform float _OUT_X;
uniform float _OUT_Y;

 // main procedure, the original name was main_vertex
void main()
{

    vec2 _scale;
    vec2 _middle;
    vec2 _diff;
    vec2 _dist;

    _r0006.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0006.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0006.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0006.w = dot(_modelViewProj1[3], gl_Vertex);
    _oPosition1 = _r0006;
    _scale = (_IN1._output_size/_IN1._video_size)/_SCALE;
    _middle = (5.00000000E-01*_IN1._video_size)/_IN1._texture_size;
    _diff = gl_MultiTexCoord0.xy - _middle;
    _oTex1 = _middle + _diff*_scale;
    _dist = gl_MultiTexCoord1.xy - vec2( 5.00000000E-01, 5.00000000E-01);
    _otex_border1 = vec2( 5.00000000E-01, 5.00000000E-01) + (_dist*_IN1._output_size)/vec2(_OUT_X, _OUT_Y);
    gl_TexCoord[0].xy = _oTex1;
    gl_TexCoord[1].xy = _otex_border1;
    gl_Position = _r0006;
} // main end
