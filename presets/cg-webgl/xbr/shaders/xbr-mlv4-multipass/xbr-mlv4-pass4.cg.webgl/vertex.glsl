// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/xbr-mlv4-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-mlv4-multipass/xbr-mlv4-pass4.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//semantic main_vertex.PASSPREV4
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float2 IN.video_size :  :  : 4 : 0
//var float2 IN.texture_size :  :  : 4 : 0
//var float2 IN.output_size :  : _IN1._output_size : 4 : 1
//var float IN.frame_count :  :  : 4 : 0
//var float IN.frame_direction :  :  : 4 : 0
//var float IN.frame_rotation :  :  : 4 : 0
//var float2 PASSPREV4.video_size :  : _PASSPREV41._video_size1 : 5 : 1
//var float2 PASSPREV4.texture_size :  : _PASSPREV41._texture_size1 : 5 : 1
//var sampler2D PASSPREV4.texture :  :  : 5 : 0
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 color : $vin.COLOR : ATTR3 : 1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float4 co.position : $vout.POSITION : POSITION : 6 : 1
//var float4 co.color : $vout.COLOR : COLOR : 6 : 1
//var float2 co.texCoord : $vout.TEXCOORD0 : TEXCOORD0 : 6 : 1
//var float4 co.t1 : $vout.TEXCOORD1 : TEXCOORD1 : 6 : 1
//var float co.scale_factor : $vout._co1._scale_factor : _co1._scale_factor : 6 : 1

#version 110

struct prev {
    vec2 _video_size1;
    vec2 _texture_size1;
    sampler2D _texture;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec4 _position1;
    vec4 _color1;
    vec2 _texCoord1;
    vec4 _t1;
    float _scale_factor;
};

out_vertex _co1;
uniform vec4 _modelViewProj1[4];
uniform input _IN1;
uniform prev _PASSPREV41;
vec4 _r0005;

 // main procedure, the original name was main_vertex
void main()
{

    vec2 _ps;

    _r0005.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0005.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0005.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0005.w = dot(_modelViewProj1[3], gl_Vertex);
    _co1._position1 = _r0005;
    _co1._color1 = gl_Color;
    _ps = vec2(1.00000000E+00/_PASSPREV41._texture_size1.x, 1.00000000E+00/_PASSPREV41._texture_size1.y);
    _co1._texCoord1 = gl_MultiTexCoord0.xy;
    _co1._t1 = vec4(_ps.x, 0.00000000E+00, 0.00000000E+00, _ps.y);
    _co1._scale_factor = _IN1._output_size.x/_PASSPREV41._video_size1.x;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[1] = _co1._t1;
    gl_Position = _r0005;
    gl_FrontColor = gl_Color;
} // main end
