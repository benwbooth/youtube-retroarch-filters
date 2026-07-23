// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/sharpen/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: sharpen/shaders/diff.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.ORIG
//semantic main_fragment.IN
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 1 : 1
//var float2 ORIG.video_size :  :  : 2 : 0
//var float2 ORIG.texture_size :  :  : 2 : 0
//var sampler2D ORIG.texture :  : _ORIG : 2 : 1
//var float4 VAR.color : $vin.COLOR :  : 0 : 0
//var float2 VAR.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct orig {
    vec2 _video_size;
    vec2 _texture_size;
    sampler2D _texture;
};

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec4 _color1;
    vec2 _texCoord;
};

vec4 _ret_0;
uniform sampler2D _s01;
uniform orig _ORIG1;
float _TMP10;
uniform sampler2D _ORIG;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _c0;
    vec4 _c1;
    vec3 _TMP5;

    _c0 = texture2D(_s01, gl_TexCoord[0].xy);
    _c1 = texture2D(_ORIG, gl_TexCoord[0].xy);
    _TMP10 = dot(_c0.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP5 = _c0.xyz - _c1.xyz;
    _ret_0 = vec4(_TMP5.x, _TMP5.y, _TMP5.z, _TMP10);
    gl_FragColor = _ret_0;
    return;
} // main end
