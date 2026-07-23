// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/anti-aliasing/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: anti-aliasing/shaders/advanced-aa.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic dt
//semantic AA_RESOLUTION_X
//semantic AA_RESOLUTION_Y
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float4x4 modelViewProj :  : _modelViewProj[0], 4 : -1 : 1
//var float AA_RESOLUTION_X :  : _AA_RESOLUTION_X : -1 : 1
//var float AA_RESOLUTION_Y :  : _AA_RESOLUTION_Y : -1 : 1
//var bool VIN.dummy : $vin. :  : 0 : 0
//var float4 color : $vin.COLOR : ATTR3 : 2 : 1
//var float4 position : $vin.POSITION : ATTR0 : 3 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 4 : 1
//var float2 t1 : $vin.TEXCOORD1 :  : 5 : 0
//var float4 main_vertex.Color : $vout.COLOR : COL0 : -1 : 1
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float4 main_vertex.t1 : $vout.TEXCOORD1 : TEX1 : -1 : 1
//var float4 main_vertex.t2 : $vout.TEXCOORD2 : TEX2 : -1 : 1
//var float4 main_vertex.t3 : $vout.TEXCOORD3 : TEX3 : -1 : 1
//var float4 main_vertex.t4 : $vout.TEXCOORD4 : TEX4 : -1 : 1
//var float2 main_vertex.CT : $vout.TEXCOORD5 : TEX5 : -1 : 1
//default dt = 1 1 1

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
    vec4 _Color;
    vec4 _position2;
    vec4 _t12;
    vec4 _t2;
    vec4 _t3;
    vec4 _t4;
    vec2 _CT;
};

float _TMP1;
float _TMP0;
uniform input _IN1;
vec4 _r0010;
uniform vec4 _modelViewProj[4];
uniform float _AA_RESOLUTION_X;
uniform float _AA_RESOLUTION_Y;

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    vec2 _ps;
    float _dx;
    float _dy;
    vec2 _texCoord1;

    _r0010.x = dot(_modelViewProj[0], gl_Vertex);
    _r0010.y = dot(_modelViewProj[1], gl_Vertex);
    _r0010.z = dot(_modelViewProj[2], gl_Vertex);
    _r0010.w = dot(_modelViewProj[3], gl_Vertex);
    if (_AA_RESOLUTION_X == 0.00000000E+00) { // if begin
        _TMP0 = _IN1._texture_size.x;
    } else {
        _TMP0 = _AA_RESOLUTION_X;
    } // end if
    if (_AA_RESOLUTION_Y == 0.00000000E+00) { // if begin
        _TMP1 = _IN1._texture_size.y;
    } else {
        _TMP1 = _AA_RESOLUTION_Y;
    } // end if
    _ps = vec2(1.00000000E+00/_TMP0, 1.00000000E+00/_TMP1);
    _dx = _ps.x*5.00000000E-01;
    _dy = _ps.y*5.00000000E-01;
    _texCoord1 = gl_MultiTexCoord0.xy + vec2( 1.00000001E-07, 1.00000001E-07);
    _OUT._t12.xy = _texCoord1 + vec2(-_dx, 0.00000000E+00);
    _OUT._t2.xy = _texCoord1 + vec2(_dx, 0.00000000E+00);
    _OUT._t3.xy = _texCoord1 + vec2(0.00000000E+00, -_dy);
    _OUT._t4.xy = _texCoord1 + vec2(0.00000000E+00, _dy);
    _OUT._t12.zw = _texCoord1 + vec2(-_dx, -_dy);
    _OUT._t2.zw = _texCoord1 + vec2(-_dx, _dy);
    _OUT._t3.zw = _texCoord1 + vec2(_dx, -_dy);
    _OUT._t4.zw = _texCoord1 + vec2(_dx, _dy);
    gl_TexCoord[2] = _OUT._t2;
    gl_TexCoord[5].xy = _texCoord1;
    gl_TexCoord[3] = _OUT._t3;
    gl_TexCoord[1] = _OUT._t12;
    gl_TexCoord[4] = _OUT._t4;
    gl_Position = _r0010;
    gl_FrontColor = gl_Color;
    return;
} // main end
