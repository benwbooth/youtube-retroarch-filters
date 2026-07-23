// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalehq/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalehq/shaders/2xScaleHQ.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float4x4 modelViewProj :  : _modelViewProj[0], 4 : -1 : 1
//var bool VIN.dummy : $vin. :  : 0 : 0
//var float4 color : $vin.COLOR : ATTR3 : 2 : 1
//var float4 position : $vin.POSITION : ATTR0 : 3 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 4 : 1
//var float2 t1 : $vin.TEXCOORD1 :  : 5 : 0
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEX0 : -1 : 1
//var float4 main_vertex.t1 : $vout.TEXCOORD1 : TEX1 : -1 : 1
//var float4 main_vertex.t2 : $vout.TEXCOORD2 : TEX2 : -1 : 1
//var float4 main_vertex.t3 : $vout.TEXCOORD3 : TEX3 : -1 : 1
//var float4 main_vertex.t4 : $vout.TEXCOORD4 : TEX4 : -1 : 1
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
    vec4 _t12;
    vec4 _t2;
    vec4 _t3;
    vec4 _t4;
    vec4 _Color;
};

uniform input _IN1;
vec4 _r0018;
uniform vec4 _modelViewProj[4];

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    float _x;
    float _y;
    vec2 _dg1;
    vec2 _dg2;
    vec2 _dx;
    vec2 _dy;
    vec2 _TMP9;
    vec2 _TMP10;
    vec2 _TMP11;
    vec2 _TMP12;
    vec2 _TMP13;
    vec2 _TMP14;
    vec2 _TMP15;
    vec2 _TMP16;

    _r0018.x = dot(_modelViewProj[0], gl_Vertex);
    _r0018.y = dot(_modelViewProj[1], gl_Vertex);
    _r0018.z = dot(_modelViewProj[2], gl_Vertex);
    _r0018.w = dot(_modelViewProj[3], gl_Vertex);
    _x = 5.00000000E-01*(1.00000000E+00/_IN1._texture_size.x);
    _y = 5.00000000E-01*(1.00000000E+00/_IN1._texture_size.y);
    _dg1 = vec2(_x, _y);
    _dg2 = vec2(-_x, _y);
    _dx = vec2(_x, 0.00000000E+00);
    _dy = vec2(0.00000000E+00, _y);
    _TMP15 = gl_MultiTexCoord0.xy - _dg1;
    _TMP16 = gl_MultiTexCoord0.xy - _dy;
    _OUT._t12 = vec4(_TMP15.x, _TMP15.y, _TMP16.x, _TMP16.y);
    _TMP13 = gl_MultiTexCoord0.xy - _dg2;
    _TMP14 = gl_MultiTexCoord0.xy + _dx;
    _OUT._t2 = vec4(_TMP13.x, _TMP13.y, _TMP14.x, _TMP14.y);
    _TMP11 = gl_MultiTexCoord0.xy + _dg1;
    _TMP12 = gl_MultiTexCoord0.xy + _dy;
    _OUT._t3 = vec4(_TMP11.x, _TMP11.y, _TMP12.x, _TMP12.y);
    _TMP9 = gl_MultiTexCoord0.xy + _dg2;
    _TMP10 = gl_MultiTexCoord0.xy - _dx;
    _OUT._t4 = vec4(_TMP9.x, _TMP9.y, _TMP10.x, _TMP10.y);
    gl_TexCoord[2] = _OUT._t2;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[3] = _OUT._t3;
    gl_TexCoord[1] = _OUT._t12;
    gl_TexCoord[4] = _OUT._t4;
    gl_Position = _r0018;
    gl_FrontColor = gl_Color;
    return;
} // main end
