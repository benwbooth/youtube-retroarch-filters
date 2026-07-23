// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur10x10shared-last-pass-gamma-encode-every-fbo.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float2 IN.video_size :  : _IN1._video_size : 4 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 4 : 1
//var float2 IN.output_size :  : _IN1._output_size : 4 : 1
//var float IN.frame_count :  :  : 4 : 0
//var float IN.frame_direction :  :  : 4 : 0
//var float IN.frame_rotation :  :  : 4 : 0
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 color : $vin.COLOR :  : 1 : 0
//var float2 tex_uv : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float4 main_vertex.tex_uv : $vout.TEXCOORD0 : TEX0 : -1 : 1
//var float4 main_vertex.output_pixel_num : $vout.TEXCOORD1 : TEX1 : -1 : 1
//var float2 main_vertex.blur_dxdy : $vout.TEXCOORD2 : TEX2 : -1 : 1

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
    vec4 _position2;
    vec4 _tex_uv2;
    vec4 _output_pixel_num;
    vec2 _blur_dxdy;
};

vec2 _TMP0;
float _TMP2;
float _TMP1;
uniform vec4 _modelViewProj1[4];
uniform input _IN1;
vec4 _r0007;
vec2 _x0017;

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    vec2 _dxdy_scale;
    vec2 _video_uv;

    _r0007.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0007.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0007.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0007.w = dot(_modelViewProj1[3], gl_Vertex);
    _dxdy_scale = _IN1._video_size/_IN1._output_size;
    _OUT._blur_dxdy = _dxdy_scale/_IN1._texture_size;
    _video_uv = gl_MultiTexCoord0.xy*(_IN1._texture_size/_IN1._video_size);
    _OUT._output_pixel_num.xy = _IN1._output_size*vec2(_video_uv.x, _video_uv.y);
    _OUT._output_pixel_num.zw = _IN1._output_size*(_r0007.xy*5.00000000E-01 + vec2( 5.00000000E-01, 5.00000000E-01));
    _x0017 = _IN1._video_size/_IN1._output_size;
    _TMP1 = log2(_x0017.x);
    _TMP2 = log2(_x0017.y);
    _TMP0 = vec2(_TMP1, _TMP2);
    _OUT._tex_uv2 = vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y, 0.00000000E+00, _TMP0.y);
    gl_TexCoord[2].xy = _OUT._blur_dxdy;
    gl_TexCoord[0] = _OUT._tex_uv2;
    gl_TexCoord[1] = _OUT._output_pixel_num;
    gl_Position = _r0007;
    return;
} // main end
