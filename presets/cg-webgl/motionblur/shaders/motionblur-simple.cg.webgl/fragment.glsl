// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/motionblur/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: motionblur/shaders/motionblur-simple.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.PREV
//semantic main_fragment.PREV1
//semantic main_fragment.PREV2
//semantic main_fragment.PREV3
//semantic main_fragment.PREV4
//semantic main_fragment.PREV5
//semantic main_fragment.PREV6
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  :  : 1 : 0
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float IN.frame_rotation :  :  : 1 : 0
//var sampler2D IN.texture : TEXUNIT0 : _IN1._texture 0 : 1 : 1
//var sampler2D PREV.texture :  : _PREV7._texture1 : 2 : 1
//var float2 PREV.tex_coord : $vin. :  : 2 : 0
//var sampler2D PREV1.texture :  : _PREV11._texture1 : 3 : 1
//var float2 PREV1.tex_coord : $vin. :  : 3 : 0
//var sampler2D PREV2.texture :  : _PREV21._texture1 : 4 : 1
//var float2 PREV2.tex_coord : $vin. :  : 4 : 0
//var sampler2D PREV3.texture :  : _PREV31._texture1 : 5 : 1
//var float2 PREV3.tex_coord : $vin. :  : 5 : 0
//var sampler2D PREV4.texture :  : _PREV41._texture1 : 6 : 1
//var float2 PREV4.tex_coord : $vin. :  : 6 : 0
//var sampler2D PREV5.texture :  : _PREV51._texture1 : 7 : 1
//var float2 PREV5.tex_coord : $vin. :  : 7 : 0
//var sampler2D PREV6.texture :  : _PREV61._texture1 : 8 : 1
//var float2 PREV6.tex_coord : $vin. :  : 8 : 0
//var float2 coords.tex : $vin.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 0 : 1
//var float2 coords.prev : $vin.gl_TexCoord[1].xy : gl_TexCoord[1].xy : 0 : 1
//var float2 coords.prev1 : $vin.gl_TexCoord[2].xy : gl_TexCoord[2].xy : 0 : 1
//var float2 coords.prev2 : $vin.gl_TexCoord[3].xy : gl_TexCoord[3].xy : 0 : 1
//var float2 coords.prev3 : $vin.gl_TexCoord[4].xy : gl_TexCoord[4].xy : 0 : 1
//var float2 coords.prev4 : $vin.gl_TexCoord[5].xy : gl_TexCoord[5].xy : 0 : 1
//var float2 coords.prev5 : $vin.gl_TexCoord[6].xy : gl_TexCoord[6].xy : 0 : 1
//var float2 coords.prev6 : $vin.gl_TexCoord[7].xy : gl_TexCoord[7].xy : 0 : 1
//var sampler2D PREV.texture :  : _PREV7._texture1 : 2 : 1
//var float2 PREV.tex_coord : $vin. :  : 2 : 0
//var sampler2D PREV1.texture :  : _PREV11._texture1 : 3 : 1
//var float2 PREV1.tex_coord : $vin. :  : 3 : 0
//var sampler2D PREV2.texture :  : _PREV21._texture1 : 4 : 1
//var float2 PREV2.tex_coord : $vin. :  : 4 : 0
//var sampler2D PREV3.texture :  : _PREV31._texture1 : 5 : 1
//var float2 PREV3.tex_coord : $vin. :  : 5 : 0
//var sampler2D PREV4.texture :  : _PREV41._texture1 : 6 : 1
//var float2 PREV4.tex_coord : $vin. :  : 6 : 0
//var sampler2D PREV5.texture :  : _PREV51._texture1 : 7 : 1
//var float2 PREV5.tex_coord : $vin. :  : 7 : 0
//var sampler2D PREV6.texture :  : _PREV61._texture1 : 8 : 1
//var float2 PREV6.tex_coord : $vin. :  : 8 : 0
//var float4 main_fragment.col : $vout.COLOR : COL : -1 : 1

#version 110

struct previous {
    sampler2D _texture1;
    vec2 _tex_coord;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
    sampler2D _texture;
};

struct tex_coords {
    vec2 _tex;
    vec2 _prev;
    vec2 _prev1;
    vec2 _prev2;
    vec2 _prev3;
    vec2 _prev4;
    vec2 _prev5;
    vec2 _prev6;
};

struct output {
    vec4 _col;
};

vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
tex_coords _coords1;
uniform input _IN1;
uniform previous _PREV7;
uniform previous _PREV11;
uniform previous _PREV21;
uniform previous _PREV31;
uniform previous _PREV41;
uniform previous _PREV51;
uniform previous _PREV61;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _color;

    _color = texture2D(_PREV61._texture1, gl_TexCoord[7].xy);
    _TMP0 = texture2D(_PREV51._texture1, gl_TexCoord[6].xy);
    _color = (_color + _TMP0)/2.00000000E+00;
    _TMP1 = texture2D(_PREV41._texture1, gl_TexCoord[5].xy);
    _color = (_color + _TMP1)/2.00000000E+00;
    _TMP2 = texture2D(_PREV31._texture1, gl_TexCoord[4].xy);
    _color = (_color + _TMP2)/2.00000000E+00;
    _TMP3 = texture2D(_PREV21._texture1, gl_TexCoord[3].xy);
    _color = (_color + _TMP3)/2.00000000E+00;
    _TMP4 = texture2D(_PREV11._texture1, gl_TexCoord[2].xy);
    _color = (_color + _TMP4)/2.00000000E+00;
    _TMP5 = texture2D(_PREV7._texture1, gl_TexCoord[1].xy);
    _color = (_color + _TMP5)/2.00000000E+00;
    _TMP6 = texture2D(_IN1._texture, gl_TexCoord[0].xy);
    _color = (_color + _TMP6)/2.00000000E+00;
    gl_FragColor = _color;
    return;
} // main end
