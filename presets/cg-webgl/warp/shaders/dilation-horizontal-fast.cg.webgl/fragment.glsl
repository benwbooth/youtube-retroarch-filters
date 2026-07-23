// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/warp/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: warp/shaders/dilation-horizontal-fast.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float4 VAR.color : $vin.COLOR :  : 0 : 0
//var float2 VAR.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VAR.t1 : $vin.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
};

struct out_vertex {
    vec4 _color;
    vec2 _texCoord;
    vec2 _t1;
};

vec4 _ret_0;
vec3 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
out_vertex _VAR1;
uniform sampler2D _decal1;
vec2 _c0009;
vec2 _c0013;

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _res;

    _c0009 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, 0.00000000E+00)*gl_TexCoord[0].xy;
    _TMP0 = texture2D(_decal1, _c0009);
    _TMP1 = texture2D(_decal1, gl_TexCoord[0].xy);
    _c0013 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, 0.00000000E+00)*gl_TexCoord[0].xy;
    _TMP2 = texture2D(_decal1, _c0013);
    _TMP3 = max(_TMP2.xyz, _TMP0.xyz);
    _res = max(_TMP1.xyz, _TMP3);
    _ret_0 = vec4(_res.x, _res.y, _res.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
