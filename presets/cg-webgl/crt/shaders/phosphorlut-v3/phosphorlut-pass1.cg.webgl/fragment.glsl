// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/phosphorlut-v3 -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/phosphorlut-v3/phosphorlut-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.texture : TEXUNIT0
//semantic main_fragment.PASSPREV3
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  :  : 1 : 0
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float IN.frame_rotation :  :  : 1 : 0
//var sampler2D IN.texture : TEXUNIT0 : _IN1._texture1 0 : 1 : 1
//var sampler2D PASSPREV3.texture : TEXUNIT1 : _PASSPREV31._texture3 1 : 3 : 1
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float4 main_fragment.color : $vout.COLOR : COL : -1 : 1

#version 110

struct output {
    vec4 _color;
};

struct pass_1 {
    sampler2D _texture3;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
    sampler2D _texture1;
};

uniform input _IN1;
uniform pass_1 _PASSPREV31;

 // main procedure, the original name was main_fragment
void main()
{

    output _OUT;
    vec4 _pass1;
    vec4 _pass2;

    _pass1 = texture2D(_IN1._texture1, gl_TexCoord[0].xy);
    _pass2 = texture2D(_PASSPREV31._texture3, gl_TexCoord[0].xy);
    _OUT._color = 1.00000000E+00 - (1.00000000E+00 - _pass1*1.60000002E+00)*(1.00000000E+00 - _pass2);
    gl_FragColor = _OUT._color;
    return;
} // main end
