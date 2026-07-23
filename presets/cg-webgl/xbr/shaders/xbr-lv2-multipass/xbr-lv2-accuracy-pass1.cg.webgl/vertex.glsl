// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/xbr-lv2-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-lv2-multipass/xbr-lv2-accuracy-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//semantic XBR_SCALE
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
//var float4 co.position : $vout.POSITION : HPOS : 5 : 1
//var float4 co.color : $vout.COLOR : COL0 : 5 : 1
//var float2 co.texCoord : $vout.TEXCOORD0 : TEX0 : 5 : 1
//var float4 co.t1 : $vout.TEXCOORD1 : TEX1 : 5 : 1
//var float4 co.t2 : $vout.TEXCOORD2 : TEX2 : 5 : 1
//var float4 co.t3 : $vout.TEXCOORD3 : TEX3 : 5 : 1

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
    vec4 _position2;
    vec4 _color2;
    vec2 _texCoord2;
    vec4 _t1;
    vec4 _t2;
    vec4 _t3;
};

out_vertex _co1;
uniform vec4 _modelViewProj1[4];
uniform input _IN1;
vec4 _r0004;

 // main procedure, the original name was main_vertex
void main()
{

    vec2 _ps;

    _r0004.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0004.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0004.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0004.w = dot(_modelViewProj1[3], gl_Vertex);
    _co1._position2 = _r0004;
    _co1._color2 = gl_Color;
    _ps = vec2(1.00000000E+00/_IN1._texture_size.x, 1.00000000E+00/_IN1._texture_size.y);
    _co1._texCoord2 = gl_MultiTexCoord0.xy;
    _co1._t1 = gl_MultiTexCoord0.xyyy + vec4(0.00000000E+00, -_ps.y, 0.00000000E+00, _ps.y);
    _co1._t2 = gl_MultiTexCoord0.xxxy + vec4(-_ps.x, 0.00000000E+00, _ps.x, 0.00000000E+00);
    gl_TexCoord[2] = _co1._t2;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[3] = _co1._t3;
    gl_TexCoord[1] = _co1._t1;
    gl_Position = _r0004;
    gl_FrontColor = gl_Color;
} // main end
