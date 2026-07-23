// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/xbr-mlv4-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-mlv4-multipass/xbr-mlv4-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float2 IN.video_size :  :  : 4 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 4 : 1
//var float2 IN.output_size :  :  : 4 : 0
//var float IN.frame_count :  :  : 4 : 0
//var float IN.frame_direction :  :  : 4 : 0
//var float IN.frame_rotation :  :  : 4 : 0
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 color : $vin.COLOR : ATTR3 : 1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float4 main_vertex.position : $vout.POSITION : POSITION : -1 : 1
//var float4 main_vertex.color : $vout.COLOR : COLOR : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEXCOORD0 : -1 : 1
//var float2 main_vertex.t1 : $vout.gl_TexCoord[0].xy : gl_TexCoord[0].xy : -1 : 1

#version 110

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
    vec2 _t1;
};

out_vertex _ret_0;
uniform vec4 _modelViewProj1[4];
uniform input _IN1;
vec4 _r0006;

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    vec2 _ps;

    _r0006.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0006.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0006.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0006.w = dot(_modelViewProj1[3], gl_Vertex);
    _ps = vec2(1.00000000E+00/_IN1._texture_size.x, 1.00000000E+00/_IN1._texture_size.y);
    _OUT._t1 = vec2(_ps.x, _ps.y);
    _ret_0._position1 = _r0006;
    _ret_0._color1 = gl_Color;
    _ret_0._texCoord1 = gl_MultiTexCoord0.xy;
    gl_TexCoord[0].xy = _OUT._t1;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_Position = _r0006;
    gl_FrontColor = gl_Color;
    return;
} // main end
