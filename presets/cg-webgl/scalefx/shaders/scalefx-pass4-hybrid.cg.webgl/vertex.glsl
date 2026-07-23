// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalefx/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalefx/shaders/scalefx-pass4-hybrid.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//semantic main_vertex.PASSPREV5
//semantic SFX_RAA
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float2 PASSPREV5.texture_size : $vin._PASSPREV51._texture_size1 : _PASSPREV51._texture_size1 : 5 : 1
//var float2 PASSPREV5.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 5 : 1
//var sampler2D PASSPREV5.texture :  :  : 5 : 0
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 1 : 1
//var float4 color : $vin.COLOR : ATTR3 : 2 : 1
//var float2 PASSPREV5.texture_size : $vin._PASSPREV51._texture_size1 : _PASSPREV51._texture_size1 : 5 : 1
//var float2 PASSPREV5.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 5 : 1
//var sampler2D PASSPREV5.texture :  :  : 5 : 0
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEX0 : -1 : 1
//var float4 main_vertex.t1 : $vout.TEXCOORD1 : TEX1 : -1 : 1
//var float4 main_vertex.t2 : $vout.TEXCOORD2 : TEX2 : -1 : 1
//var float4 main_vertex.t3 : $vout.TEXCOORD3 : TEX3 : -1 : 1
//var float4 main_vertex.t4 : $vout.TEXCOORD4 : TEX4 : -1 : 1
//var float4 main_vertex.Color : $vout.COLOR : COL0 : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
};

struct prev {
    vec2 _texture_size1;
    vec2 _tex_coord;
    sampler2D _texture;
};

struct out_vertex {
    vec4 _position2;
    vec2 _texCoord2;
    vec4 _t1;
    vec4 _t2;
    vec4 _t3;
    vec4 _t4;
    vec4 _Color;
};

uniform vec4 _modelViewProj1[4];
uniform prev _PASSPREV51;
vec4 _r0005;

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    vec2 _ps;

    _r0005.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0005.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0005.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0005.w = dot(_modelViewProj1[3], gl_Vertex);
    _ps = 1.00000000E+00/_PASSPREV51._texture_size1;
    _OUT._t1 = gl_MultiTexCoord0.xxxy + vec4(0.00000000E+00, -_ps.x, -2.00000000E+00*_ps.x, 0.00000000E+00);
    _OUT._t2 = gl_MultiTexCoord0.xyxy + vec4(_ps.x, 0.00000000E+00, 2.00000000E+00*_ps.x, 0.00000000E+00);
    _OUT._t3 = gl_MultiTexCoord0.xyxy + vec4(0.00000000E+00, -_ps.y, 0.00000000E+00, -2.00000000E+00*_ps.y);
    _OUT._t4 = gl_MultiTexCoord0.xyxy + vec4(0.00000000E+00, _ps.y, 0.00000000E+00, 2.00000000E+00*_ps.y);
    gl_TexCoord[2] = _OUT._t2;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[3] = _OUT._t3;
    gl_TexCoord[1] = _OUT._t1;
    gl_TexCoord[4] = _OUT._t4;
    gl_Position = _r0005;
    gl_FrontColor = gl_Color;
    return;
} // main end
