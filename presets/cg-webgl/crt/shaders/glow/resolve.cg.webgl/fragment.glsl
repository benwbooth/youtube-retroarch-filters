// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/glow -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/glow/resolve.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.IN
//semantic main_fragment.PASSPREV4
//semantic BLOOM_STRENGTH
//semantic OUTPUT_GAMMA
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 1 : 1
//var float2 PASSPREV4.video_size :  :  : 3 : 0
//var float2 PASSPREV4.texture_size :  :  : 3 : 0
//var sampler2D PASSPREV4.texture :  : _PASSPREV4 : 3 : 1
//var float2 PASSPREV4.tex_coord : $vin. :  : 3 : 0
//var float BLOOM_STRENGTH :  : _BLOOM_STRENGTH : -1 : 1
//var float OUTPUT_GAMMA :  : _OUTPUT_GAMMA : -1 : 1
//var float2 vert.tex : $vin.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 0 : 1
//var float2 vert.prev : $vin.gl_TexCoord[1].xy : gl_TexCoord[1].xy : 0 : 1
//var float2 PASSPREV4.video_size :  :  : 3 : 0
//var float2 PASSPREV4.texture_size :  :  : 3 : 0
//var sampler2D PASSPREV4.texture :  : _PASSPREV4 : 3 : 1
//var float2 PASSPREV4.tex_coord : $vin. :  : 3 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct prev {
    vec2 _video_size1;
    vec2 _texture_size1;
    sampler2D _texture;
    vec2 _tex_coord;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
};

struct VertexData {
    vec2 _tex;
    vec2 _prev;
};

vec4 _ret_0;
vec3 _TMP3;
float _TMP6;
float _TMP5;
float _TMP4;
vec3 _TMP7;
vec4 _TMP1;
vec4 _TMP0;
VertexData _vert1;
uniform sampler2D _s01;
uniform prev _PASSPREV41;
vec3 _TMP21;
vec3 _b0028;
uniform float _BLOOM_STRENGTH;
uniform float _OUTPUT_GAMMA;
uniform sampler2D _PASSPREV4;

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _source;

    _TMP0 = texture2D(_PASSPREV4, gl_TexCoord[1].xy);
    _source = 1.14999998E+00*_TMP0.xyz;
    _TMP1 = texture2D(_s01, gl_TexCoord[0].xy);
    _source = _source + _BLOOM_STRENGTH*_TMP1.xyz;
    _TMP7 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _source);
    _TMP21 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP7);
    _b0028 = vec3(1.00000000E+00/_OUTPUT_GAMMA, 1.00000000E+00/_OUTPUT_GAMMA, 1.00000000E+00/_OUTPUT_GAMMA);
    _TMP4 = pow(_TMP21.x, _b0028.x);
    _TMP5 = pow(_TMP21.y, _b0028.y);
    _TMP6 = pow(_TMP21.z, _b0028.z);
    _TMP3 = vec3(_TMP4, _TMP5, _TMP6);
    _ret_0 = vec4(_TMP3.x, _TMP3.y, _TMP3.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
