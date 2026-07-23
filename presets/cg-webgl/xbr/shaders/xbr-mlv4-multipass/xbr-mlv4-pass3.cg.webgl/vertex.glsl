// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/xbr-mlv4-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-mlv4-multipass/xbr-mlv4-pass3.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//semantic main_vertex.PASSPREV3
//semantic lines
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float2 PASSPREV3.tex_coord : $vin. :  : 5 : 0
//var float2 PASSPREV3.texture_size :  : _PASSPREV31._texture_size1 : 5 : 1
//var sampler2D PASSPREV3.texture :  :  : 5 : 0
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 color : $vin.COLOR : ATTR3 : 1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float2 PASSPREV3.tex_coord : $vin. :  : 5 : 0
//var float2 PASSPREV3.texture_size :  : _PASSPREV31._texture_size1 : 5 : 1
//var sampler2D PASSPREV3.texture :  :  : 5 : 0
//var float4 co.position : $vout.POSITION : HPOS : 6 : 1
//var float4 co.color : $vout.COLOR : COL0 : 6 : 1
//var float2 co.texCoord : $vout.TEXCOORD0 : TEX0 : 6 : 1
//var float4 co.t1 : $vout.TEXCOORD1 : TEX1 : 6 : 1

#version 110

struct prev {
    vec2 _tex_coord;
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
    vec4 _position2;
    vec4 _color2;
    vec2 _texCoord2;
    vec4 _t1;
};

out_vertex _co1;
uniform vec4 _modelViewProj1[4];
uniform prev _PASSPREV31;
vec4 _r0008;

 // main procedure, the original name was main_vertex
void main()
{

    vec2 _ps;

    _r0008.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0008.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0008.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0008.w = dot(_modelViewProj1[3], gl_Vertex);
    _co1._position2 = _r0008;
    _co1._color2 = gl_Color;
    _ps = vec2(1.00000000E+00/_PASSPREV31._texture_size1.x, 1.00000000E+00/_PASSPREV31._texture_size1.y);
    _co1._texCoord2 = gl_MultiTexCoord0.xy;
    _co1._t1 = vec4(_ps.x, 0.00000000E+00, 0.00000000E+00, _ps.y);
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[1] = _co1._t1;
    gl_Position = _r0008;
    gl_FrontColor = gl_Color;
} // main end
