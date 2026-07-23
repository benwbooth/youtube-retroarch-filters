// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xsoft/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xsoft/shaders/4xsoftSdB.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.IN
//semantic RESOLUTION_X
//semantic RESOLUTION_Y
//semantic CONTRAST
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float RESOLUTION_X :  : _RESOLUTION_X : -1 : 1
//var float RESOLUTION_Y :  : _RESOLUTION_Y : -1 : 1
//var float4x4 modelViewProj :  : _modelViewProj[0], 4 : -1 : 1
//var bool VIN.dummy : $vin. :  : 0 : 0
//var float4 color : $vin.COLOR : ATTR3 : 2 : 1
//var float4 position : $vin.POSITION : ATTR0 : 3 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 4 : 1
//var float2 t1 : $vin.TEXCOORD1 :  : 5 : 0
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEX0 : -1 : 1
//var float4 main_vertex.t1 : $vout.TEXCOORD1 : TEX1 : -1 : 1
//var float4 main_vertex.t2 : $vout.TEXCOORD2 : TEX2 : -1 : 1
//var float4 main_vertex.t3 : $vout.TEXCOORD3 : TEX3 : -1 : 1
//var float4 main_vertex.t4 : $vout.TEXCOORD4 : TEX4 : -1 : 1
//var float4 main_vertex.t5 : $vout.TEXCOORD5 : TEX5 : -1 : 1
//var float4 main_vertex.t6 : $vout.TEXCOORD6 : TEX6 : -1 : 1
//var float4 main_vertex.Color : $vout.COLOR : COL0 : -1 : 1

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
    vec4 _position2;
    vec2 _texCoord2;
    vec4 _t12;
    vec4 _t2;
    vec4 _t3;
    vec4 _t4;
    vec4 _t5;
    vec4 _t6;
    vec4 _Color;
};

float _TMP1;
float _TMP0;
uniform input _IN1;
vec4 _r0022;
uniform float _RESOLUTION_X;
uniform float _RESOLUTION_Y;
uniform vec4 _modelViewProj[4];

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    vec2 _ps;
    float _sx;
    float _sy;

    _r0022.x = dot(_modelViewProj[0], gl_Vertex);
    _r0022.y = dot(_modelViewProj[1], gl_Vertex);
    _r0022.z = dot(_modelViewProj[2], gl_Vertex);
    _r0022.w = dot(_modelViewProj[3], gl_Vertex);
    if (_RESOLUTION_X == 0.00000000E+00) { // if begin
        _TMP0 = _IN1._texture_size.x;
    } else {
        _TMP0 = _RESOLUTION_X;
    } // end if
    if (_RESOLUTION_Y == 0.00000000E+00) { // if begin
        _TMP1 = _IN1._texture_size.y;
    } else {
        _TMP1 = _RESOLUTION_Y;
    } // end if
    _ps = vec2(1.00000000E+00/_TMP0, 1.00000000E+00/_TMP1);
    _sx = _ps.x*5.00000000E-01;
    _sy = _ps.y*5.00000000E-01;
    _OUT._t12 = vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y, gl_MultiTexCoord0.x, gl_MultiTexCoord0.y) + vec4(-_ps.x, -_ps.y, _ps.x, -_ps.y);
    _OUT._t2 = vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y, gl_MultiTexCoord0.x, gl_MultiTexCoord0.y) + vec4(_ps.x, _ps.y, -_ps.x, _ps.y);
    _OUT._t3 = vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y, gl_MultiTexCoord0.x, gl_MultiTexCoord0.y) + vec4(-_sx, -_sy, _sx, -_sy);
    _OUT._t4 = vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y, gl_MultiTexCoord0.x, gl_MultiTexCoord0.y) + vec4(_sx, _sy, -_sx, _sy);
    _OUT._t5 = vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y, gl_MultiTexCoord0.x, gl_MultiTexCoord0.y) + vec4(-_ps.x, 0.00000000E+00, _ps.x, 0.00000000E+00);
    _OUT._t6 = vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y, gl_MultiTexCoord0.x, gl_MultiTexCoord0.y) + vec4(0.00000000E+00, -_ps.y, 0.00000000E+00, _ps.y);
    gl_TexCoord[2] = _OUT._t2;
    gl_TexCoord[5] = _OUT._t5;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[3] = _OUT._t3;
    gl_TexCoord[6] = _OUT._t6;
    gl_TexCoord[1] = _OUT._t12;
    gl_TexCoord[4] = _OUT._t4;
    gl_Position = _r0022;
    gl_FrontColor = gl_Color;
    return;
} // main end
