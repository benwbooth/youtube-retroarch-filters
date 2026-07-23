// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/motionblur/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: motionblur/shaders/braid-rewind.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.IN
//semantic main_fragment.PREV
//semantic main_fragment.PREV1
//semantic main_fragment.PREV2
//semantic main_fragment.PREV3
//semantic main_fragment.PREV4
//semantic main_fragment.PREV5
//semantic main_fragment.PREV6
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 0 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  :  : 2 : 0
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  : _IN1._frame_direction : 2 : 1
//var float IN.frame_rotation :  :  : 2 : 0
//var sampler2D PREV.texture :  : _PREV7._texture : 3 : 1
//var float2 PREV.tex_coord : $vin. :  : 3 : 0
//var sampler2D PREV1.texture :  : _PREV11._texture : 4 : 1
//var float2 PREV1.tex_coord : $vin. :  : 4 : 0
//var sampler2D PREV2.texture :  : _PREV21._texture : 5 : 1
//var float2 PREV2.tex_coord : $vin. :  : 5 : 0
//var sampler2D PREV3.texture :  : _PREV31._texture : 6 : 1
//var float2 PREV3.tex_coord : $vin. :  : 6 : 0
//var sampler2D PREV4.texture :  : _PREV41._texture : 7 : 1
//var float2 PREV4.tex_coord : $vin. :  : 7 : 0
//var sampler2D PREV5.texture :  : _PREV51._texture : 8 : 1
//var float2 PREV5.tex_coord : $vin. :  : 8 : 0
//var sampler2D PREV6.texture :  : _PREV61._texture : 9 : 1
//var float2 PREV6.tex_coord : $vin. :  : 9 : 0
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 1 : 1
//var sampler2D PREV.texture :  : _PREV7._texture : 3 : 1
//var float2 PREV.tex_coord : $vin. :  : 3 : 0
//var sampler2D PREV1.texture :  : _PREV11._texture : 4 : 1
//var float2 PREV1.tex_coord : $vin. :  : 4 : 0
//var sampler2D PREV2.texture :  : _PREV21._texture : 5 : 1
//var float2 PREV2.tex_coord : $vin. :  : 5 : 0
//var sampler2D PREV3.texture :  : _PREV31._texture : 6 : 1
//var float2 PREV3.tex_coord : $vin. :  : 6 : 0
//var sampler2D PREV4.texture :  : _PREV41._texture : 7 : 1
//var float2 PREV4.tex_coord : $vin. :  : 7 : 0
//var sampler2D PREV5.texture :  : _PREV51._texture : 8 : 1
//var float2 PREV5.tex_coord : $vin. :  : 8 : 0
//var sampler2D PREV6.texture :  : _PREV61._texture : 9 : 1
//var float2 PREV6.tex_coord : $vin. :  : 9 : 0
//var float4 main_fragment.col : $vout.COLOR : COL : -1 : 1

#version 110

struct previous {
    sampler2D _texture;
    vec2 _tex_coord;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct output {
    vec4 _col;
};

vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform sampler2D _s01;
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

    vec4 _current;
    vec4 _color;

    _current = texture2D(_s01, gl_TexCoord[0].xy);
    _color = texture2D(_PREV61._texture, gl_TexCoord[0].xy);
    _TMP0 = texture2D(_PREV51._texture, gl_TexCoord[0].xy);
    _color = _color + _TMP0;
    _TMP1 = texture2D(_PREV41._texture, gl_TexCoord[0].xy);
    _color = _color + _TMP1;
    _TMP2 = texture2D(_PREV31._texture, gl_TexCoord[0].xy);
    _color = _color + _TMP2;
    _TMP3 = texture2D(_PREV21._texture, gl_TexCoord[0].xy);
    _color = _color + _TMP3;
    _TMP4 = texture2D(_PREV11._texture, gl_TexCoord[0].xy);
    _color = _color + _TMP4;
    _TMP5 = texture2D(_PREV7._texture, gl_TexCoord[0].xy);
    _color = _color + _TMP5;
    _color = _color + _current;
    if (_IN1._frame_direction < 0.00000000E+00) { // if begin
        _current = ((_current + _color/7.00000000E+00)/2.00000000E+00)*vec4( 1.00000000E+00, 8.00000012E-01, 6.00000024E-01, 1.00000000E+00);
    } // end if
    gl_FragColor = _current;
    return;
} // main end
