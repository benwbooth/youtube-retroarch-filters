// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/ds-hybrid-view.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic screen_toggle
//semantic aspect_correction
//var float2 IN.video_size :  : _IN1._video_size : 1 : 1
//var float2 IN.texture_size :  :  : 1 : 0
//var float2 IN.output_size :  : _IN1._output_size : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float4x4 modelViewProj :  : _modelViewProj[0], 4 : -1 : 1
//var float aspect_correction :  : _aspect_correction : -1 : 1
//var bool VIN.dummy : $vin. :  : 0 : 0
//var float4 color : $vin.COLOR : ATTR3 : 2 : 1
//var float4 position : $vin.POSITION : ATTR0 : 3 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 4 : 1
//var float2 t1 : $vin.TEXCOORD1 :  : 5 : 0
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEX0 : -1 : 1
//var float4 main_vertex.Color : $vout.COLOR : COL0 : -1 : 1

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
    vec4 _position2;
    vec2 _texCoord2;
    vec4 _Color;
};

uniform input _IN1;
vec4 _r0007;
float _x0017;
uniform vec4 _modelViewProj[4];
uniform float _aspect_correction;

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    float _video_scale;
    vec2 _integer_scale;

    _r0007.x = dot(_modelViewProj[0], gl_Vertex);
    _r0007.y = dot(_modelViewProj[1], gl_Vertex);
    _r0007.z = dot(_modelViewProj[2], gl_Vertex);
    _r0007.w = dot(_modelViewProj[3], gl_Vertex);
    _x0017 = _IN1._output_size.y/_IN1._video_size.y;
    _video_scale = floor(_x0017);
    _integer_scale = _IN1._video_size.xy*_video_scale;
    _OUT._texCoord2 = gl_MultiTexCoord0.xy*(_IN1._output_size.xy/_integer_scale)*vec2(_aspect_correction, 1.00000000E+00);
    gl_TexCoord[0].xy = _OUT._texCoord2;
    gl_Position = _r0007;
    gl_FrontColor = gl_Color;
    return;
} // main end
