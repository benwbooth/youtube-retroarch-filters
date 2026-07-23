// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/mudlord/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: mudlord/shaders/blur.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.s0 : TEXUNIT0
//semantic BLUR_FACTOR
//semantic samples
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 2 : 1
//var float4 VAR.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VAR.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VAR.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VAR.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VAR.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VAR.t5 : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float4 VAR.t6 : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct out_vertex {
    vec4 _texCoord;
    vec4 _t1;
    vec4 _t2;
    vec4 _t3;
    vec4 _t4;
    vec4 _t5;
    vec4 _t6;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

vec4 _ret_0;
vec4 _TMP11;
vec4 _TMP10;
vec4 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform sampler2D _s01;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _color;

    _color = texture2D(_s01, gl_TexCoord[0].xy);
    _TMP0 = texture2D(_s01, gl_TexCoord[1].xy);
    _color = _color + _TMP0;
    _TMP1 = texture2D(_s01, gl_TexCoord[1].zw);
    _color = _color + _TMP1;
    _TMP2 = texture2D(_s01, gl_TexCoord[2].xy);
    _color = _color + _TMP2;
    _TMP3 = texture2D(_s01, gl_TexCoord[2].zw);
    _color = _color + _TMP3;
    _TMP4 = texture2D(_s01, gl_TexCoord[3].xy);
    _color = _color + _TMP4;
    _TMP5 = texture2D(_s01, gl_TexCoord[3].zw);
    _color = _color + _TMP5;
    _TMP6 = texture2D(_s01, gl_TexCoord[4].xy);
    _color = _color + _TMP6;
    _TMP7 = texture2D(_s01, gl_TexCoord[4].zw);
    _color = _color + _TMP7;
    _TMP8 = texture2D(_s01, gl_TexCoord[5].xy);
    _color = _color + _TMP8;
    _TMP9 = texture2D(_s01, gl_TexCoord[5].zw);
    _color = _color + _TMP9;
    _TMP10 = texture2D(_s01, gl_TexCoord[6].xy);
    _color = _color + _TMP10;
    _TMP11 = texture2D(_s01, gl_TexCoord[6].zw);
    _color = _color + _TMP11;
    _ret_0 = _color/1.30000000E+01;
    gl_FragColor = _ret_0;
    return;
} // main end
