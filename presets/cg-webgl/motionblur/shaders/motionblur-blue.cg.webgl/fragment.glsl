// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/motionblur/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: motionblur/shaders/motionblur-blue.cg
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
//var float2 coords.tex : $vin.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 2 : 1
//var float2 coords.prev : $vin.gl_TexCoord[1].xy : gl_TexCoord[1].xy : 2 : 1
//var float2 coords.prev1 : $vin.gl_TexCoord[2].xy : gl_TexCoord[2].xy : 2 : 1
//var float2 coords.prev2 : $vin.gl_TexCoord[3].xy : gl_TexCoord[3].xy : 2 : 1
//var float2 coords.prev3 : $vin.gl_TexCoord[4].xy : gl_TexCoord[4].xy : 2 : 1
//var float2 coords.prev4 : $vin.gl_TexCoord[5].xy : gl_TexCoord[5].xy : 2 : 1
//var float2 coords.prev5 : $vin.gl_TexCoord[6].xy : gl_TexCoord[6].xy : 2 : 1
//var float2 coords.prev6 : $vin.gl_TexCoord[7].xy : gl_TexCoord[7].xy : 2 : 1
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
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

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

vec4 _TMP7;
vec4 _TMP11;
vec4 _TMP8;
float _TMP10;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform sampler2D _s01;
tex_coords _coords1;
uniform previous _PREV7;
uniform previous _PREV11;
uniform previous _PREV21;
uniform previous _PREV31;
uniform previous _PREV41;
uniform previous _PREV51;
uniform previous _PREV61;
float _x0041;
float _TMP42;
vec4 _x0049;
vec4 _TMP50;

 // main procedure, the original name was main_fragment
void main()
{

    float _blue_result;

    _TMP0 = texture2D(_PREV7._texture, gl_TexCoord[1].xy);
    _TMP1 = texture2D(_PREV11._texture, gl_TexCoord[2].xy);
    _TMP2 = texture2D(_PREV21._texture, gl_TexCoord[3].xy);
    _TMP3 = texture2D(_PREV31._texture, gl_TexCoord[4].xy);
    _TMP4 = texture2D(_PREV41._texture, gl_TexCoord[5].xy);
    _TMP5 = texture2D(_PREV51._texture, gl_TexCoord[6].xy);
    _TMP6 = texture2D(_PREV61._texture, gl_TexCoord[7].xy);
    _blue_result = _TMP0.z + _TMP1.z + _TMP2.z + _TMP3.z + _TMP4.z + _TMP5.z + _TMP6.z;
    _TMP7 = texture2D(_s01, gl_TexCoord[0].xy);
    _TMP8 = texture2D(_s01, gl_TexCoord[0].xy);
    _x0041 = _blue_result - 7.00000000E+00*_TMP8.z;
    _TMP10 = min(1.00000000E+00, _x0041);
    _TMP42 = max(0.00000000E+00, _TMP10);
    _x0049 = _TMP7 + 4.00000006E-01*vec4(0.00000000E+00, 0.00000000E+00, _TMP42, 1.00000000E+00);
    _TMP11 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0049);
    _TMP50 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP11);
    gl_FragColor = _TMP50;
    return;
} // main end
