// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/console-border/shader-files -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/console-border/shader-files/gb-pass-3.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//semantic shadow_blur2
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 5 : 1
//var float2 IN.video_size :  :  : 6 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 6 : 1
//var float2 IN.output_size :  : _IN1._output_size : 6 : 1
//var float IN.frame_count :  :  : 6 : 0
//var sampler2D IN.texture : TEXUNIT0 :  0 : 6 : 0
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 oPosition : $vout.POSITION : HPOS : 1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float2 oTexCoord : $vout.TEXCOORD0 : TEX0 : 3 : 1
//var float2 oTexInfo.texel : $vout.TEXCOORD1 : TEX1 : 4 : 1
//var float2 oTexInfo.lower_bound : $vout.TEXCOORD2 : TEX2 : 4 : 1
//var float2 oTexInfo.upper_bound : $vout.TEXCOORD3 : TEX3 : 4 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    sampler2D _texture;
};

struct texture_info {
    vec2 _texel1;
    vec2 _lower_bound;
    vec2 _upper_bound;
};

vec4 _oPosition1;
texture_info _oTexInfo1;
vec2 _oTexCoord1;
uniform vec4 _modelViewProj1[4];
uniform input _IN1;
vec4 _r0005;

 // main procedure, the original name was main_vertex
void main()
{

    vec2 _texel;
    texture_info _TMP3;

    _r0005.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0005.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0005.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0005.w = dot(_modelViewProj1[3], gl_Vertex);
    _oPosition1 = _r0005;
    _oTexCoord1 = gl_MultiTexCoord0.xy;
    _texel = 1.00000000E+00/_IN1._texture_size;
    _TMP3._upper_bound = _texel*(_IN1._output_size - 1.00000000E+00);
    _oTexInfo1._texel1 = _texel;
    _oTexInfo1._lower_bound = vec2( 0.00000000E+00, 0.00000000E+00);
    _oTexInfo1._upper_bound = _TMP3._upper_bound;
    gl_TexCoord[2].xy = vec2( 0.00000000E+00, 0.00000000E+00);
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[3].xy = _TMP3._upper_bound;
    gl_TexCoord[1].xy = _texel;
    gl_Position = _r0005;
} // main end
