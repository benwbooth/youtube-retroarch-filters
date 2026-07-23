// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/dot.cg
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
//var float4 main_vertex.c00_10 : $vout.TEXCOORD1 : TEX1 : -1 : 1
//var float4 main_vertex.c20_01 : $vout.TEXCOORD2 : TEX2 : -1 : 1
//var float4 main_vertex.c21_02 : $vout.TEXCOORD3 : TEX3 : -1 : 1
//var float4 main_vertex.c12_22 : $vout.TEXCOORD4 : TEX4 : -1 : 1
//var float2 main_vertex.c11 : $vout.TEXCOORD5 : TEX5 : -1 : 1
//var float2 main_vertex.pixel_no : $vout.TEXCOORD6 : TEX6 : -1 : 1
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
    vec4 _c00_10;
    vec4 _c20_01;
    vec4 _c21_02;
    vec4 _c12_22;
    vec2 _c11;
    vec2 _pixel_no;
    vec4 _Color;
};

uniform input _IN1;
vec4 _r0016;
uniform vec4 _modelViewProj[4];

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    float _dx;
    float _dy;
    vec2 _TMP7;
    vec2 _TMP8;
    vec2 _TMP9;
    vec2 _TMP10;
    vec2 _TMP11;
    vec2 _TMP12;
    vec2 _TMP13;
    vec2 _TMP14;

    _r0016.x = dot(_modelViewProj[0], gl_Vertex);
    _r0016.y = dot(_modelViewProj[1], gl_Vertex);
    _r0016.z = dot(_modelViewProj[2], gl_Vertex);
    _r0016.w = dot(_modelViewProj[3], gl_Vertex);
    _dx = 1.00000000E+00/_IN1._texture_size.x;
    _dy = 1.00000000E+00/_IN1._texture_size.y;
    _TMP13 = gl_MultiTexCoord0.xy + vec2(-_dx, -_dy);
    _TMP14 = gl_MultiTexCoord0.xy + vec2(0.00000000E+00, -_dy);
    _OUT._c00_10 = vec4(_TMP13.x, _TMP13.y, _TMP14.x, _TMP14.y);
    _TMP11 = gl_MultiTexCoord0.xy + vec2(_dx, -_dy);
    _TMP12 = gl_MultiTexCoord0.xy + vec2(-_dx, 0.00000000E+00);
    _OUT._c20_01 = vec4(_TMP11.x, _TMP11.y, _TMP12.x, _TMP12.y);
    _TMP9 = gl_MultiTexCoord0.xy + vec2(_dx, 0.00000000E+00);
    _TMP10 = gl_MultiTexCoord0.xy + vec2(-_dx, _dy);
    _OUT._c21_02 = vec4(_TMP9.x, _TMP9.y, _TMP10.x, _TMP10.y);
    _TMP7 = gl_MultiTexCoord0.xy + vec2(0.00000000E+00, _dy);
    _TMP8 = gl_MultiTexCoord0.xy + vec2(_dx, _dy);
    _OUT._c12_22 = vec4(_TMP7.x, _TMP7.y, _TMP8.x, _TMP8.y);
    _OUT._pixel_no = gl_MultiTexCoord0.xy*_IN1._texture_size;
    gl_TexCoord[2] = _OUT._c20_01;
    gl_TexCoord[5].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[0].xy = _OUT._texCoord2;
    gl_TexCoord[3] = _OUT._c21_02;
    gl_TexCoord[6].xy = _OUT._pixel_no;
    gl_TexCoord[1] = _OUT._c00_10;
    gl_TexCoord[4] = _OUT._c12_22;
    gl_Position = _r0016;
    gl_FrontColor = gl_Color;
    return;
} // main end
