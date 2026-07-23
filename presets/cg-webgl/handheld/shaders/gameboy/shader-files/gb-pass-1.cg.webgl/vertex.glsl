// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/gameboy/shader-files -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/gameboy/shader-files/gb-pass-1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.IN
//semantic blending_mode
//semantic adjacent_texel_alpha_blending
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
//var float2 oBlurCoords.tex_coord_1 : $vout.TEXCOORD1 : TEX1 : 4 : 1
//var float2 oBlurCoords.tex_coord_2 : $vout.TEXCOORD2 : TEX2 : 4 : 1
//var float2 oBlurCoords.tex_coord_3 : $vout.TEXCOORD3 : TEX3 : 4 : 1
//var float2 oBlurCoords.tex_coord_4 : $vout.TEXCOORD4 : TEX4 : 4 : 1
//var float2 oBlurCoords.lower_bound : $vout.TEXCOORD5 : TEX5 : 4 : 1
//var float2 oBlurCoords.upper_bound : $vout.TEXCOORD6 : TEX6 : 4 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    sampler2D _texture;
};

struct blur_coords {
    vec2 _tex_coord_1;
    vec2 _tex_coord_2;
    vec2 _tex_coord_3;
    vec2 _tex_coord_4;
    vec2 _lower_bound;
    vec2 _upper_bound;
};

vec4 _oPosition1;
blur_coords _oBlurCoords1;
vec2 _oTexCoord1;
uniform vec4 _modelViewProj1[4];
uniform input _IN1;
vec4 _r0006;

 // main procedure, the original name was main_vertex
void main()
{

    vec2 _texel;
    blur_coords _TMP4;

    _r0006.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0006.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0006.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0006.w = dot(_modelViewProj1[3], gl_Vertex);
    _oPosition1 = _r0006;
    _oTexCoord1 = gl_MultiTexCoord0.xy;
    _texel = vec2(float((1.00000000E+00/_IN1._texture_size).x), float((1.00000000E+00/_IN1._texture_size).y));
    _TMP4._tex_coord_1 = vec2(float((gl_MultiTexCoord0.xy + vec2(0.00000000E+00, float(_texel.y))).x), float((gl_MultiTexCoord0.xy + vec2(0.00000000E+00, float(_texel.y))).y));
    _TMP4._tex_coord_2 = vec2(float((gl_MultiTexCoord0.xy + vec2(0.00000000E+00, float(-_texel.y))).x), float((gl_MultiTexCoord0.xy + vec2(0.00000000E+00, float(-_texel.y))).y));
    _TMP4._tex_coord_3 = vec2(float((gl_MultiTexCoord0.xy + vec2(float(_texel.x), 0.00000000E+00)).x), float((gl_MultiTexCoord0.xy + vec2(float(_texel.x), 0.00000000E+00)).y));
    _TMP4._tex_coord_4 = vec2(float((gl_MultiTexCoord0.xy + vec2(float(-_texel.x), 0.00000000E+00)).x), float((gl_MultiTexCoord0.xy + vec2(float(-_texel.x), 0.00000000E+00)).y));
    _TMP4._upper_bound = vec2(float((vec2(float(_texel.x), float(_texel.y))*(_IN1._output_size - 2.00000000E+00)).x), float((vec2(float(_texel.x), float(_texel.y))*(_IN1._output_size - 2.00000000E+00)).y));
    _oBlurCoords1._tex_coord_1 = _TMP4._tex_coord_1;
    _oBlurCoords1._tex_coord_2 = _TMP4._tex_coord_2;
    _oBlurCoords1._tex_coord_3 = _TMP4._tex_coord_3;
    _oBlurCoords1._tex_coord_4 = _TMP4._tex_coord_4;
    _oBlurCoords1._lower_bound = vec2( 0.00000000E+00, 0.00000000E+00);
    _oBlurCoords1._upper_bound = _TMP4._upper_bound;
    gl_TexCoord[2].xy = vec2(float(_TMP4._tex_coord_2.x), float(_TMP4._tex_coord_2.y));
    gl_TexCoord[5].xy = vec2( 0.00000000E+00, 0.00000000E+00);
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[3].xy = vec2(float(_TMP4._tex_coord_3.x), float(_TMP4._tex_coord_3.y));
    gl_TexCoord[6].xy = vec2(float(_TMP4._upper_bound.x), float(_TMP4._upper_bound.y));
    gl_TexCoord[1].xy = vec2(float(_TMP4._tex_coord_1.x), float(_TMP4._tex_coord_1.y));
    gl_TexCoord[4].xy = vec2(float(_TMP4._tex_coord_4.x), float(_TMP4._tex_coord_4.y));
    gl_Position = _r0006;
} // main end
