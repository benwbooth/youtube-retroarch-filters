// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/lcd-shader/backup-3 -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/lcd-shader/backup-3/lcd-pass-2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.PASS1
//semantic main_fragment.IN
//var sampler2D PASS1.texture : TEXUNIT1 : _PASS11._texture 1 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  :  : 2 : 0
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var sampler2D IN.texture : TEXUNIT0 : _IN1._texture1 0 : 2 : 1
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    sampler2D _texture1;
};

struct pass_1 {
    sampler2D _texture;
};

uniform pass_1 _PASS11;
uniform input _IN1;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _out_color;
    vec4 _scene_color;

    _out_color = texture2D(_IN1._texture1, gl_TexCoord[0].xy);
    _scene_color = texture2D(_PASS11._texture, gl_TexCoord[0].xy);
    _out_color.xyz = _out_color.xyz*9.00390625E-01 + _scene_color.xyz*9.96093750E-02;
    if (_out_color.w == 0.00000000E+00) { // if begin
        gl_FragColor = vec4( 0.00000000E+00, 0.00000000E+00, 1.00000001E-01, 0.00000000E+00);
        return;
    } // end if
    gl_FragColor = _out_color;
    return;
} // main end
