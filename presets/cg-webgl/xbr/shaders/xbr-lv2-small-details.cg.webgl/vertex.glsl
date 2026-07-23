// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-lv2-small-details.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float2 IN.video_size :  : _IN1._video_size : 4 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 4 : 1
//var float2 IN.output_size :  :  : 4 : 0
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 color : $vin.COLOR : ATTR3 : 1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float4 main_vertex.position : $vout.POSITION : POSITION : -1 : 1
//var float4 main_vertex.color : $vout.COLOR : COLOR : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEXCOORD0 : -1 : 1
//var float4 main_vertex.t1 : $vout.TEXCOORD1 : TEXCOORD1 : -1 : 1
//var float4 main_vertex.t2 : $vout.TEXCOORD2 : TEXCOORD2 : -1 : 1
//var float4 main_vertex.t3 : $vout.TEXCOORD3 : TEXCOORD3 : -1 : 1
//var float4 main_vertex.t4 : $vout.TEXCOORD4 : TEXCOORD4 : -1 : 1
//var float4 main_vertex.t5 : $vout.TEXCOORD5 : TEXCOORD5 : -1 : 1
//var float4 main_vertex.t6 : $vout.TEXCOORD6 : TEXCOORD6 : -1 : 1
//var float4 main_vertex.t7 : $vout.TEXCOORD7 : TEXCOORD7 : -1 : 1
//var float main_vertex.scale : $vout._ret_0._scale : _ret_0._scale : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
};

struct out_vertex {
    vec4 _position1;
    vec4 _color1;
    vec2 _texCoord1;
    vec4 _t1;
    vec4 _t2;
    vec4 _t3;
    vec4 _t4;
    vec4 _t5;
    vec4 _t6;
    vec4 _t7;
    float _scale;
};

out_vertex _ret_0;
uniform vec4 _modelViewProj1[4];
uniform input _IN1;
vec4 _r0003;

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    vec2 _ps;

    _r0003.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0003.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0003.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0003.w = dot(_modelViewProj1[3], gl_Vertex);
    _ps = vec2(1.00000000E+00/_IN1._texture_size.x, 1.00000000E+00/_IN1._texture_size.y);
    _OUT._t1 = gl_MultiTexCoord0.xxxy + vec4(-_ps.x, 0.00000000E+00, _ps.x, -2.00000000E+00*_ps.y);
    _OUT._t2 = gl_MultiTexCoord0.xxxy + vec4(-_ps.x, 0.00000000E+00, _ps.x, -_ps.y);
    _OUT._t3 = gl_MultiTexCoord0.xxxy + vec4(-_ps.x, 0.00000000E+00, _ps.x, 0.00000000E+00);
    _OUT._t4 = gl_MultiTexCoord0.xxxy + vec4(-_ps.x, 0.00000000E+00, _ps.x, _ps.y);
    _OUT._t5 = gl_MultiTexCoord0.xxxy + vec4(-_ps.x, 0.00000000E+00, _ps.x, 2.00000000E+00*_ps.y);
    _OUT._t6 = gl_MultiTexCoord0.xyyy + vec4(-2.00000000E+00*_ps.x, -_ps.y, 0.00000000E+00, _ps.y);
    _OUT._t7 = gl_MultiTexCoord0.xyyy + vec4(2.00000000E+00*_ps.x, -_ps.y, 0.00000000E+00, _ps.y);
    _OUT._scale = _IN1._texture_size.x/_IN1._video_size.x + 1.00000000E+00;
    _ret_0._position1 = _r0003;
    _ret_0._color1 = gl_Color;
    _ret_0._texCoord1 = gl_MultiTexCoord0.xy;
    _ret_0._t1 = _OUT._t1;
    _ret_0._t2 = _OUT._t2;
    _ret_0._t3 = _OUT._t3;
    _ret_0._t4 = _OUT._t4;
    _ret_0._t5 = _OUT._t5;
    _ret_0._t6 = _OUT._t6;
    _ret_0._t7 = _OUT._t7;
    _ret_0._scale = _OUT._scale;
    gl_TexCoord[2] = _OUT._t2;
    gl_TexCoord[5] = _OUT._t5;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[3] = _OUT._t3;
    gl_TexCoord[6] = _OUT._t6;
    gl_TexCoord[1] = _OUT._t1;
    gl_TexCoord[4] = _OUT._t4;
    gl_Position = _r0003;
    gl_TexCoord[7] = _OUT._t7;
    gl_FrontColor = gl_Color;
    return;
} // main end
