// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/phosphorlut-v3 -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/phosphorlut-v3/phosphorlut-pass0.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.texture : TEXUNIT0
//semantic main_fragment.PHOSPHOR_LUT : TEXUNIT1
//semantic PHOSPHOR_SCALE_X
//semantic PHOSPHOR_SCALE_Y
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float IN.frame_rotation :  :  : 1 : 0
//var sampler2D IN.texture : TEXUNIT0 : _IN1._texture1 0 : 1 : 1
//var sampler2D PHOSPHOR_LUT : TEXUNIT1 : _PHOSPHOR_LUT1 1 : 3 : 1
//var float PHOSPHOR_SCALE_X :  : _PHOSPHOR_SCALE_X : -1 : 1
//var float PHOSPHOR_SCALE_Y :  : _PHOSPHOR_SCALE_Y : -1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float4 main_fragment.color : $vout.COLOR : COL : -1 : 1

#version 110

struct output {
    vec4 _color;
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

float _TMP1;
float _TMP0;
uniform input _IN1;
uniform sampler2D _PHOSPHOR_LUT1;
float _x0008;
float _x0010;
uniform float _PHOSPHOR_SCALE_X;
uniform float _PHOSPHOR_SCALE_Y;

 // main procedure, the original name was main_fragment
void main()
{

    output _OUT;
    vec2 _LUTeffectiveCoord;
    vec4 _image;
    vec4 _screen;

    _x0008 = (gl_TexCoord[0].x*_IN1._texture_size.x)/_PHOSPHOR_SCALE_X;
    _TMP0 = fract(_x0008);
    _x0010 = (gl_TexCoord[0].y*_IN1._texture_size.y)/_PHOSPHOR_SCALE_Y;
    _TMP1 = fract(_x0010);
    _LUTeffectiveCoord = vec2(_TMP0, _TMP1);
    _image = texture2D(_IN1._texture1, gl_TexCoord[0].xy);
    _screen = texture2D(_PHOSPHOR_LUT1, _LUTeffectiveCoord);
    _OUT._color = _screen*_image;
    gl_FragColor = _OUT._color;
    return;
} // main end
