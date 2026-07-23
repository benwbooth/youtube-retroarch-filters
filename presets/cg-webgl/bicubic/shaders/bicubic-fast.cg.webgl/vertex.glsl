// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/bicubic/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: bicubic/shaders/bicubic-fast.cg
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
//var float4 main_vertex.position : $vout.POSITION : POSITION : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEXCOORD0 : -1 : 1
//var float4 main_vertex.t1 : $vout.TEXCOORD1 : TEXCOORD1 : -1 : 1
//var float4 main_vertex.t2 : $vout.TEXCOORD2 : TEXCOORD2 : -1 : 1
//var float4 main_vertex.t3 : $vout.TEXCOORD3 : TEXCOORD3 : -1 : 1
//var float4 main_vertex.t4 : $vout.TEXCOORD4 : TEXCOORD4 : -1 : 1
//var float4 main_vertex.t5 : $vout.TEXCOORD5 : TEXCOORD5 : -1 : 1
//var float4 main_vertex.t6 : $vout.TEXCOORD6 : TEXCOORD6 : -1 : 1
//var float4 main_vertex.t7 : $vout.TEXCOORD7 : TEXCOORD7 : -1 : 1
//var float2 main_vertex.t8 : $vout.gl_TexCoord[0].xy : gl_TexCoord[0].xy : -1 : 1
//var float4 main_vertex.Color : $vout.COLOR : COLOR : -1 : 1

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
    vec4 _position1;
    vec2 _texCoord1;
    vec4 _t11;
    vec4 _t2;
    vec4 _t3;
    vec4 _t4;
    vec4 _t5;
    vec4 _t6;
    vec4 _t7;
    vec2 _t8;
    vec4 _Color;
};

out_vertex _ret_0;
uniform input _IN1;
vec4 _r0021;
uniform vec4 _modelViewProj[4];

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    vec2 _ps;
    vec2 _tex;

    _ps = vec2(1.00000000E+00/_IN1._texture_size.x, 1.00000000E+00/_IN1._texture_size.y);
    _tex = gl_MultiTexCoord0.xy + vec2( 1.00000001E-07, 1.00000001E-07);
    _r0021.x = dot(_modelViewProj[0], gl_Vertex);
    _r0021.y = dot(_modelViewProj[1], gl_Vertex);
    _r0021.z = dot(_modelViewProj[2], gl_Vertex);
    _r0021.w = dot(_modelViewProj[3], gl_Vertex);
    _OUT._t11 = vec4(_tex.x, _tex.y, _tex.x, _tex.y) + vec4(-_ps.x, -_ps.y, 0.00000000E+00, -_ps.y);
    _OUT._t2 = vec4(_tex.x, _tex.y, _tex.x, _tex.y) + vec4(_ps.x, -_ps.y, 2.00000000E+00*_ps.x, -_ps.y);
    _OUT._t3 = vec4(_tex.x, _tex.y, _tex.x, _tex.y) + vec4(-_ps.x, 0.00000000E+00, _ps.x, 0.00000000E+00);
    _OUT._t4 = vec4(_tex.x, _tex.y, _tex.x, _tex.y) + vec4(2.00000000E+00*_ps.x, 0.00000000E+00, -_ps.x, _ps.y);
    _OUT._t5 = vec4(_tex.x, _tex.y, _tex.x, _tex.y) + vec4(0.00000000E+00, _ps.y, _ps.x, _ps.y);
    _OUT._t6 = vec4(_tex.x, _tex.y, _tex.x, _tex.y) + vec4(2.00000000E+00*_ps.x, _ps.y, -_ps.x, 2.00000000E+00*_ps.y);
    _OUT._t7 = vec4(_tex.x, _tex.y, _tex.x, _tex.y) + vec4(0.00000000E+00, 2.00000000E+00*_ps.y, _ps.x, 2.00000000E+00*_ps.y);
    _OUT._t8 = _tex + vec2(2.00000000E+00*_ps.x, 2.00000000E+00*_ps.y);
    _ret_0._position1 = _r0021;
    _ret_0._texCoord1 = _tex;
    _ret_0._t11 = _OUT._t11;
    _ret_0._t2 = _OUT._t2;
    _ret_0._t3 = _OUT._t3;
    _ret_0._t4 = _OUT._t4;
    _ret_0._t5 = _OUT._t5;
    _ret_0._t6 = _OUT._t6;
    _ret_0._t7 = _OUT._t7;
    gl_TexCoord[0].xy = _OUT._t8;
    _ret_0._Color = gl_Color;
    gl_TexCoord[2] = _OUT._t2;
    gl_TexCoord[5] = _OUT._t5;
    gl_TexCoord[0].xy = _tex;
    gl_TexCoord[3] = _OUT._t3;
    gl_TexCoord[6] = _OUT._t6;
    gl_TexCoord[1] = _OUT._t11;
    gl_TexCoord[4] = _OUT._t4;
    gl_Position = _r0021;
    gl_TexCoord[7] = _OUT._t7;
    gl_FrontColor = gl_Color;
    return;
} // main end
