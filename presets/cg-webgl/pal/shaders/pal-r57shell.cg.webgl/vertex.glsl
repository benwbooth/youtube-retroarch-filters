// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/pal/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: pal/shaders/pal-r57shell.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic Gamma
//semantic Brightness
//semantic Contrast
//semantic Saturation
//semantic HueShift
//semantic HueRotation
//semantic Ywidth
//semantic Uwidth
//semantic Vwidth
//semantic TV_Pixels
//semantic SizeX
//semantic SizeY
//semantic dark_scanline
//semantic Phase_Y
//semantic Phase_One
//semantic Phase_Two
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
