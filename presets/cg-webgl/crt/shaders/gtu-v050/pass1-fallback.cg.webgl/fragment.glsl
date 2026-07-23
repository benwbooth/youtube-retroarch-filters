// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/gtu-v050 -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/gtu-v050/pass1-fallback.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic compositeConnection
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float compositeConnection :  : _compositeConnection : -1 : 1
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

vec4 _c0008;
vec3 _r0014;
uniform float _compositeConnection;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _c0008 = texture2D(_decal, gl_TexCoord[0].xy);
    if (bool(_compositeConnection)) { // if begin
        _r0014 = _c0008.x*vec3( 2.98999995E-01, 5.95716000E-01, 2.11456001E-01);
        _r0014 = _r0014 + _c0008.y*vec3( 5.87000012E-01, -2.74453014E-01, -5.22590995E-01);
        _r0014 = _r0014 + _c0008.z*vec3( 1.14000000E-01, -3.21262985E-01, 3.11134994E-01);
        _c0008.xyz = _r0014;
    } // end if
    gl_FragColor = _c0008;
    return;
} // main end
