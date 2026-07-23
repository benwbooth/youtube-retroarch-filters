// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/srgb-helpers -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: srgb-helpers/last-pass-gamma-correct.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.input_texture : TEXUNIT0
//semantic main_fragment.IN
//var sampler2D input_texture : TEXUNIT0 : _input_texture1 0 : 1 : 1
//var float2 VAR.tex_uv : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec2 _tex_uv;
};

vec4 _ret_0;
vec3 _TMP3;
float _TMP6;
float _TMP5;
float _TMP4;
vec4 _TMP1;
uniform sampler2D _input_texture1;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP1 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _TMP4 = pow(_TMP1.x, 4.54545438E-01);
    _TMP5 = pow(_TMP1.y, 4.54545438E-01);
    _TMP6 = pow(_TMP1.z, 4.54545438E-01);
    _TMP3 = vec3(_TMP4, _TMP5, _TMP6);
    _ret_0 = vec4(_TMP3.x, _TMP3.y, _TMP3.z, _TMP1.w);
    gl_FragColor = _ret_0;
    return;
} // main end
