// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/lcd-shader -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/lcd-shader/lcd-pass-2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//semantic LCD_to_input_ratio
//semantic bg_tint_r
//semantic bg_tint_g
//semantic bg_tint_b
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 4 : 1
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 oPosition : $vout.POSITION : HPOS : 1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float2 oTexCoord : $vout.TEXCOORD0 : TEX0 : 3 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    sampler2D _texture;
};

struct pass_1 {
    sampler2D _texture1;
};

vec4 _oPosition1;
vec2 _oTexCoord1;
uniform vec4 _modelViewProj1[4];
vec4 _r0007;

 // main procedure, the original name was main_vertex
void main()
{


    _r0007.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0007.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0007.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0007.w = dot(_modelViewProj1[3], gl_Vertex);
    _oPosition1 = _r0007;
    _oTexCoord1 = gl_MultiTexCoord0.xy;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_Position = _r0007;
} // main end
