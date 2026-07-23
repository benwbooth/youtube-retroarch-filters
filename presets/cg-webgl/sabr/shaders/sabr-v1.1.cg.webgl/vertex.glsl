// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/sabr/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: sabr/shaders/sabr-v1.1.cg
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
//var float4 main_vertex.xyp_1_2_3 : $vout.TEXCOORD1 : TEX1 : -1 : 1
//var float4 main_vertex.xyp_5_10_15 : $vout.TEXCOORD2 : TEX2 : -1 : 1
//var float4 main_vertex.xyp_6_7_8 : $vout.TEXCOORD3 : TEX3 : -1 : 1
//var float4 main_vertex.xyp_9_14_9 : $vout.TEXCOORD4 : TEX4 : -1 : 1
//var float4 main_vertex.xyp_11_12_13 : $vout.TEXCOORD5 : TEX5 : -1 : 1
//var float4 main_vertex.xyp_16_17_18 : $vout.TEXCOORD6 : TEX6 : -1 : 1
//var float4 main_vertex.xyp_21_22_23 : $vout.TEXCOORD7 : TEX7 : -1 : 1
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
    vec4 _xyp_1_2_3;
    vec4 _xyp_5_10_15;
    vec4 _xyp_6_7_8;
    vec4 _xyp_9_14_9;
    vec4 _xyp_11_12_13;
    vec4 _xyp_16_17_18;
    vec4 _xyp_21_22_23;
    vec4 _Color;
};

uniform input _IN1;
vec4 _r0005;
uniform vec4 _modelViewProj[4];

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    float _x;
    float _y;

    _r0005.x = dot(_modelViewProj[0], gl_Vertex);
    _r0005.y = dot(_modelViewProj[1], gl_Vertex);
    _r0005.z = dot(_modelViewProj[2], gl_Vertex);
    _r0005.w = dot(_modelViewProj[3], gl_Vertex);
    _x = 1.00000000E+00/_IN1._texture_size.x;
    _y = 1.00000000E+00/_IN1._texture_size.y;
    _OUT._texCoord2 = gl_MultiTexCoord0.xy*1.00000095E+00;
    _OUT._xyp_1_2_3 = gl_MultiTexCoord0.xxxy + vec4(-_x, 0.00000000E+00, _x, -2.00000000E+00*_y);
    _OUT._xyp_6_7_8 = gl_MultiTexCoord0.xxxy + vec4(-_x, 0.00000000E+00, _x, -_y);
    _OUT._xyp_11_12_13 = gl_MultiTexCoord0.xxxy + vec4(-_x, 0.00000000E+00, _x, 0.00000000E+00);
    _OUT._xyp_16_17_18 = gl_MultiTexCoord0.xxxy + vec4(-_x, 0.00000000E+00, _x, _y);
    _OUT._xyp_21_22_23 = gl_MultiTexCoord0.xxxy + vec4(-_x, 0.00000000E+00, _x, 2.00000000E+00*_y);
    _OUT._xyp_5_10_15 = gl_MultiTexCoord0.xyyy + vec4(-2.00000000E+00*_x, -_y, 0.00000000E+00, _y);
    _OUT._xyp_9_14_9 = gl_MultiTexCoord0.xyyy + vec4(2.00000000E+00*_x, -_y, 0.00000000E+00, _y);
    gl_TexCoord[2] = _OUT._xyp_5_10_15;
    gl_TexCoord[5] = _OUT._xyp_11_12_13;
    gl_TexCoord[0].xy = _OUT._texCoord2;
    gl_TexCoord[3] = _OUT._xyp_6_7_8;
    gl_TexCoord[6] = _OUT._xyp_16_17_18;
    gl_TexCoord[1] = _OUT._xyp_1_2_3;
    gl_TexCoord[4] = _OUT._xyp_9_14_9;
    gl_Position = _r0005;
    gl_TexCoord[7] = _OUT._xyp_21_22_23;
    gl_FrontColor = gl_Color;
    return;
} // main end
