// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/waterpaint/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: waterpaint/shaders/waterpaint-hc.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 2 : 1
//var float2 IN.video_size :  :  : 6 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 6 : 1
//var float2 IN.output_size :  :  : 6 : 0
//var float IN.frame_count :  :  : 6 : 0
//var float IN.frame_direction :  :  : 6 : 0
//var float IN.frame_rotation :  :  : 6 : 0
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 oPosition : $vout.POSITION : HPOS : 1 : 1
//var float4 color : $vin.COLOR : ATTR3 : 3 : 1
//var float4 oColor : $vout.COLOR : COL0 : 4 : 1
//var float2 tex : $vin.TEXCOORD : ATTR8 : 5 : 1
//var float4 coords.c00_01 : $vout.gl_TexCoord[0] : gl_TexCoord[0] : 7 : 1
//var float4 coords.c02_10 : $vout.gl_TexCoord[1] : gl_TexCoord[1] : 7 : 1
//var float2 coords.c11 : $vout.gl_TexCoord[2].xy : gl_TexCoord[2].xy : 7 : 1
//var float4 coords.c12_20 : $vout.gl_TexCoord[3] : gl_TexCoord[3] : 7 : 1
//var float4 coords.c21_22 : $vout.gl_TexCoord[4] : gl_TexCoord[4] : 7 : 1

#version 110

struct tex_coords {
    vec4 _c00_01;
    vec4 _c02_10;
    vec2 _c11;
    vec4 _c12_20;
    vec4 _c21_22;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

vec4 _oColor1;
vec4 _oPosition1;
tex_coords _coords1;
uniform vec4 _modelViewProj1[4];
uniform input _IN1;
vec4 _r0012;

 // main procedure, the original name was main_vertex
void main()
{

    vec2 _delta;
    vec2 _TMP2;
    vec2 _TMP3;
    vec2 _TMP4;
    vec2 _TMP5;
    vec2 _TMP6;
    vec2 _TMP7;
    vec2 _TMP8;
    vec2 _TMP9;
    tex_coords _TMP10;

    _r0012.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0012.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0012.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0012.w = dot(_modelViewProj1[3], gl_Vertex);
    _oPosition1 = _r0012;
    _oColor1 = gl_Color;
    _delta = 5.00000000E-01/_IN1._texture_size;
    _TMP8 = gl_MultiTexCoord0.xy + vec2(-_delta.x, -_delta.y);
    _TMP9 = gl_MultiTexCoord0.xy + vec2(-_delta.x, 0.00000000E+00);
    _TMP10._c00_01 = vec4(_TMP8.x, _TMP8.y, _TMP9.x, _TMP9.y);
    _TMP6 = gl_MultiTexCoord0.xy + vec2(-_delta.x, _delta.y);
    _TMP7 = gl_MultiTexCoord0.xy + vec2(0.00000000E+00, -_delta.y);
    _TMP10._c02_10 = vec4(_TMP6.x, _TMP6.y, _TMP7.x, _TMP7.y);
    _TMP4 = gl_MultiTexCoord0.xy + vec2(0.00000000E+00, _delta.y);
    _TMP5 = gl_MultiTexCoord0.xy + vec2(_delta.x, -_delta.y);
    _TMP10._c12_20 = vec4(_TMP4.x, _TMP4.y, _TMP5.x, _TMP5.y);
    _TMP2 = gl_MultiTexCoord0.xy + vec2(_delta.x, 0.00000000E+00);
    _TMP3 = gl_MultiTexCoord0.xy + vec2(_delta.x, _delta.y);
    _TMP10._c21_22 = vec4(_TMP2.x, _TMP2.y, _TMP3.x, _TMP3.y);
    gl_TexCoord[0] = _TMP10._c00_01;
    gl_TexCoord[1] = _TMP10._c02_10;
    gl_TexCoord[2].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[3] = _TMP10._c12_20;
    gl_TexCoord[4] = _TMP10._c21_22;
    gl_Position = _r0012;
    gl_FrontColor = gl_Color;
} // main end
