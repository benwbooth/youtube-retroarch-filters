// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/xbr-lv2-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-lv2-multipass/xbr-lv2-noblend-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.ORIG
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float2 ORIG.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 4 : 1
//var float2 ORIG.texture_size :  : _ORIG1._texture_size : 4 : 1
//var sampler2D ORIG.texture :  :  : 4 : 0
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 color : $vin.COLOR : ATTR3 : 1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float2 ORIG.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 4 : 1
//var float2 ORIG.texture_size :  : _ORIG1._texture_size : 4 : 1
//var sampler2D ORIG.texture :  :  : 4 : 0
//var float4 co.position : $vout.POSITION : POSITION : 5 : 1
//var float4 co.color : $vout.COLOR : COLOR : 5 : 1
//var float2 co.texCoord : $vout.TEXCOORD0 : TEXCOORD0 : 5 : 1
//var float4 co.t1 : $vout.TEXCOORD1 : TEXCOORD1 : 5 : 1
//var float4 co.t2 : $vout.TEXCOORD2 : TEXCOORD2 : 5 : 1
//var float4 co.t3 : $vout.TEXCOORD3 : TEXCOORD3 : 5 : 1
//var float2 co.orig_tex : $vout.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 5 : 1

#version 110

struct orig {
    vec2 _tex_coord;
    vec2 _texture_size;
    sampler2D _texture;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size1;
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
    vec4 _t2;
    vec4 _t3;
    vec2 _orig_tex;
};

out_vertex _co1;
uniform vec4 _modelViewProj1[4];
uniform orig _ORIG1;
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
    _ps = vec2(1.00000000E+00/_ORIG1._texture_size.x, 1.00000000E+00/_ORIG1._texture_size.y);
    _co1._texCoord1 = gl_MultiTexCoord0.xy;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    _co1._t1 = gl_MultiTexCoord0.xyyy + vec4(0.00000000E+00, -_ps.y, 0.00000000E+00, _ps.y);
    _co1._t2 = gl_MultiTexCoord0.xxxy + vec4(-_ps.x, 0.00000000E+00, _ps.x, 0.00000000E+00);
    gl_TexCoord[2] = _co1._t2;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[3] = _co1._t3;
    gl_TexCoord[1] = _co1._t1;
    gl_Position = _r0005;
    gl_FrontColor = gl_Color;
} // main end
