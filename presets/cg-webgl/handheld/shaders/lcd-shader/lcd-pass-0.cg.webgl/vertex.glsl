// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/lcd-shader -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/lcd-shader/lcd-pass-0.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//semantic response_time
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 5 : 1
//var float2 IN.video_size :  : _IN1._video_size : 6 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 6 : 1
//var float2 IN.output_size :  : _IN1._output_size : 6 : 1
//var float IN.frame_count :  :  : 6 : 0
//var sampler2D IN.texture : TEXUNIT0 :  0 : 6 : 0
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 oPosition : $vout.POSITION : HPOS : 1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float2 oTexCoord : $vout.TEXCOORD0 : TEX0 : 3 : 1
//var float oLineData.cell_height : $vout.TEXCOORD1 : TEX1 : 4 : 1
//var float oLineData.texel_height : $vout.TEXCOORD2 : TEX2 : 4 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    sampler2D _texture;
};

struct prev_0 {
    sampler2D _texture1;
};

struct prev_1 {
    sampler2D _texture2;
};

struct prev_2 {
    sampler2D _texture3;
};

struct prev_3 {
    sampler2D _texture4;
};

struct prev_4 {
    sampler2D _texture5;
};

struct prev_5 {
    sampler2D _texture6;
};

struct prev_6 {
    sampler2D _texture7;
};

struct line_data {
    float _cell_height;
    float _texel_height;
};

vec4 _oPosition1;
line_data _oLineData1;
vec2 _oTexCoord1;
float _TMP2;
float _TMP1;
uniform vec4 _modelViewProj1[4];
uniform input _IN1;
vec4 _r0009;
float _x0019;
float _x0021;

 // main procedure, the original name was main_vertex
void main()
{

    line_data _TMP6;
    vec2 _TMP7;

    _r0009.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0009.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0009.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0009.w = dot(_modelViewProj1[3], gl_Vertex);
    _x0019 = _IN1._output_size.y/_IN1._video_size.y;
    _TMP1 = floor(_x0019);
    _TMP7 = _IN1._output_size/(_IN1._video_size*_TMP1);
    _oPosition1 = _r0009/vec4(_TMP7.x, _TMP7.y, 1.00000000E+00, 1.00000000E+00);
    _oTexCoord1 = gl_MultiTexCoord0.xy + 5.00000000E-01/_IN1._output_size;
    _x0021 = _IN1._output_size.y/_IN1._video_size.y;
    _TMP2 = floor(_x0021);
    _TMP6._cell_height = float((1.00000000E+00/_IN1._texture_size.y));
    _TMP6._texel_height = float((1.00000000E+00/(_IN1._texture_size.y*_TMP2)));
    _oLineData1._cell_height = _TMP6._cell_height;
    _oLineData1._texel_height = _TMP6._texel_height;
    gl_TexCoord[2].x = float(_TMP6._texel_height);
    gl_TexCoord[0].xy = _oTexCoord1;
    gl_TexCoord[1].x = float(_TMP6._cell_height);
    gl_Position = _oPosition1;
} // main end
