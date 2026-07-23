// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/console-border/shader-files -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/console-border/shader-files/gb-pass-5.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.BORDER
//semantic main_fragment.IN
//semantic SCALE
//semantic OUT_X
//semantic OUT_Y
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 2 : 1
//var sampler2D BORDER :  : _BORDER1 : 3 : 1
//var float2 tex : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float2 tex_border : $vin.TEXCOORD1 : TEX1 : 1 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
};

vec4 _ret_0;
uniform sampler2D _s01;
uniform sampler2D _BORDER1;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _frame;
    vec4 _border;

    _frame = texture2D(_s01, gl_TexCoord[0].xy);
    _border = texture2D(_BORDER1, gl_TexCoord[1].xy);
    _ret_0 = _frame + _border.w*(_border - _frame);
    gl_FragColor = _ret_0;
    return;
} // main end
