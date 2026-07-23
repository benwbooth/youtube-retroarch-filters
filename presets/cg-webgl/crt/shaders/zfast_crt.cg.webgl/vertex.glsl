// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/zfast_crt.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.IN
//semantic BLURSCALEX
//semantic LOWLUMSCAN
//semantic HILUMSCAN
//semantic BRIGHTBOOST
//semantic MASK_DARK
//semantic MASK_FADE
//semantic modelViewProj
//semantic decal
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float MASK_FADE :  : _MASK_FADE : -1 : 1
//var float4x4 modelViewProj :  : _modelViewProj[0], 4 : -1 : 1
//var bool VIN.dummy : $vin. :  : 0 : 0
//var float4 color : $vin.COLOR : ATTR3 : 2 : 1
//var float4 position : $vin.POSITION : ATTR0 : 3 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 4 : 1
//var float2 t1 : $vin.TEXCOORD1 :  : 5 : 0
//var float4 main_vertex.position : $vout.POSITION : POSITION : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEXCOORD0 : -1 : 1
//var float4 main_vertex.Color : $vout.COLOR : COLOR : -1 : 1
//var float main_vertex.maskFade : $vout._ret_0._maskFade : _ret_0._maskFade : -1 : 1
//var float2 main_vertex.invDims : $vout.gl_TexCoord[0].xy : gl_TexCoord[0].xy : -1 : 1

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
    vec4 _position1;
    vec2 _texCoord1;
    vec4 _Color;
    float _maskFade;
    vec2 _invDims;
};

out_vertex _ret_0;
uniform input _IN1;
vec4 _r0011;
uniform float _MASK_FADE;
uniform vec4 _modelViewProj[4];

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;

    _r0011.x = dot(_modelViewProj[0], gl_Vertex);
    _r0011.y = dot(_modelViewProj[1], gl_Vertex);
    _r0011.z = dot(_modelViewProj[2], gl_Vertex);
    _r0011.w = dot(_modelViewProj[3], gl_Vertex);
    _OUT._maskFade = 3.33000004E-01*_MASK_FADE;
    _OUT._invDims = 1.00000000E+00/_IN1._texture_size.xy;
    _ret_0._position1 = _r0011;
    _ret_0._texCoord1 = gl_MultiTexCoord0.xy;
    _ret_0._Color = gl_Color;
    _ret_0._maskFade = _OUT._maskFade;
    gl_TexCoord[0].xy = _OUT._invDims;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_Position = _r0011;
    gl_FrontColor = gl_Color;
    return;
} // main end
