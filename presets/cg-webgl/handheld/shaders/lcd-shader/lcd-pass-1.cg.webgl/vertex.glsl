// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/lcd-shader -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/lcd-shader/lcd-pass-1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//semantic cell_scale
//semantic triad_color_0_r
//semantic triad_color_0_g
//semantic triad_color_0_b
//semantic triad_color_1_r
//semantic triad_color_1_g
//semantic triad_color_1_b
//semantic triad_color_2_r
//semantic triad_color_2_g
//semantic triad_color_2_b
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 5 : 1
//var float2 IN.video_size :  :  : 6 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 6 : 1
//var float2 IN.output_size :  :  : 6 : 0
//var float IN.frame_count :  :  : 6 : 0
//var sampler2D IN.texture : TEXUNIT0 :  0 : 6 : 0
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 oPosition : $vout.POSITION : HPOS : 1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float2 oTexCoord : $vout.TEXCOORD0 : TEX0 : 3 : 1
//var float oTexData.dX : $vout.TEXCOORD1 : TEX1 : 4 : 1
//var float oTexData.two_dX : $vout.TEXCOORD2 : TEX2 : 4 : 1
//var float oTexData.three_dX : $vout.TEXCOORD3 : TEX3 : 4 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    sampler2D _texture;
};

struct texture_data {
    float _dX;
    float _two_dX;
    float _three_dX;
};

vec4 _oPosition1;
texture_data _oTexData1;
vec2 _oTexCoord1;
uniform vec4 _modelViewProj1[4];
uniform input _IN1;
vec4 _r0014;

 // main procedure, the original name was main_vertex
void main()
{

    float _texel_width;
    texture_data _TMP12;

    _r0014.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0014.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0014.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0014.w = dot(_modelViewProj1[3], gl_Vertex);
    _oPosition1 = _r0014;
    _oTexCoord1 = gl_MultiTexCoord0.xy;
    _texel_width = 1.00000000E+00/_IN1._texture_size.x;
    _TMP12._two_dX = 2.00000000E+00*_texel_width;
    _TMP12._three_dX = 3.00000000E+00*_texel_width;
    _oTexData1._dX = _texel_width;
    _oTexData1._two_dX = _TMP12._two_dX;
    _oTexData1._three_dX = _TMP12._three_dX;
    gl_TexCoord[2].x = _TMP12._two_dX;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[3].x = _TMP12._three_dX;
    gl_TexCoord[1].x = _texel_width;
    gl_Position = _r0014;
} // main end
