// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/gpu/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: gpu/shaders/3dfx_pass_2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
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
    vec4 _Color;
    vec2 _texCoord;
};

vec4 _final0006;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _final0006 = texture2D(_decal, gl_TexCoord[0].xy);
    _final0006.x = pow(_final0006.x, 1.00000000E+00);
    _final0006.y = pow(_final0006.y, 1.00000000E+00);
    _final0006.z = pow(_final0006.z, 1.00000000E+00);
    gl_FragColor = _final0006;
    return;
} // main end
