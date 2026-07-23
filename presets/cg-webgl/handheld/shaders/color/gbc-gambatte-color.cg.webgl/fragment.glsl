// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/color -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/color/gbc-gambatte-color.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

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
    vec2 _texCoord1;
    vec4 _Color;
};

vec4 _color0007;
vec3 _r0013;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _color0007 = texture2D(_decal, gl_TexCoord[0].xy);
    _r0013.x = dot(vec3( 8.12500000E-01, 1.25000000E-01, 6.25000000E-02), _color0007.xyz);
    _r0013.y = dot(vec3( 0.00000000E+00, 7.50000000E-01, 2.50000000E-01), _color0007.xyz);
    _r0013.z = dot(vec3( 1.87500000E-01, 1.25000000E-01, 6.87500000E-01), _color0007.xyz);
    _color0007.xyz = _r0013;
    gl_FragColor = _color0007;
    return;
} // main end
