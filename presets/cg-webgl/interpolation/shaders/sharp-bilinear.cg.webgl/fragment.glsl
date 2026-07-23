// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/interpolation/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: interpolation/shaders/sharp-bilinear.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic SHARP_BILINEAR_PRE_SCALE
//semantic AUTO_PRESCALE
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 :  : 0 : 0
//var float2 VOUT.precalc_texel : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float2 VOUT.precalc_scale : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size3;
    vec2 _texture_size3;
    vec2 _output_size3;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord1;
    vec2 _precalc_texel1;
    vec2 _precalc_scale1;
    vec4 _Color;
};

vec2 _TMP1;
uniform input _IN1;
vec4 _TMP8;
vec2 _texel_floored0009;
vec2 _s0009;
vec2 _region_range0009;
vec2 _center_dist0009;
vec2 _f0009;
vec2 _mod_texel0009;
vec2 _TMP14;
vec2 _a0015;
vec2 _c0021;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _texel_floored0009 = floor(gl_TexCoord[1].xy);
    _s0009 = fract(gl_TexCoord[1].xy);
    _region_range0009 = 5.00000000E-01 - 5.00000000E-01/gl_TexCoord[2].xy;
    _center_dist0009 = _s0009 - 5.00000000E-01;
    _a0015 = -_region_range0009;
    _TMP1 = min(_region_range0009, _center_dist0009);
    _TMP14 = max(_a0015, _TMP1);
    _f0009 = (_center_dist0009 - _TMP14)*gl_TexCoord[2].xy + 5.00000000E-01;
    _mod_texel0009 = _texel_floored0009 + _f0009;
    _c0021 = _mod_texel0009/_IN1._texture_size1;
    _TMP8 = texture2D(_decal, _c0021);
    gl_FragColor = _TMP8;
    return;
} // main end
