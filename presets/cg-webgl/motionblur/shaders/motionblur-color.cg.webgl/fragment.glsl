// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/motionblur/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: motionblur/shaders/motionblur-color.cg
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
//var float2 coords.tex : $vin.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 2 : 1
//var float2 coords.prev : $vin.gl_TexCoord[1].xy : gl_TexCoord[1].xy : 2 : 1
//var float2 coords.prev1 : $vin.gl_TexCoord[2].xy : gl_TexCoord[2].xy : 2 : 1
//var float2 coords.prev2 : $vin. :  : 2 : 0
//var float2 coords.prev3 : $vin. :  : 2 : 0
//var float2 coords.prev4 : $vin. :  : 2 : 0
//var float2 coords.prev5 : $vin. :  : 2 : 0
//var float2 coords.prev6 : $vin. :  : 2 : 0
//var sampler2D PREV.texture :  : _PREV7._texture : 3 : 1
//var float2 PREV.tex_coord : $vin. :  : 3 : 0
//var sampler2D PREV1.texture :  : _PREV11._texture : 4 : 1
//var float2 PREV1.tex_coord : $vin. :  : 4 : 0
//var sampler2D PREV2.texture :  : _PREV21._texture : 5 : 0
//var float2 PREV2.tex_coord : $vin. :  : 5 : 0
//var sampler2D PREV3.texture :  : _PREV31._texture : 6 : 0
//var float2 PREV3.tex_coord : $vin. :  : 6 : 0
//var sampler2D PREV4.texture :  : _PREV41._texture : 7 : 0
//var float2 PREV4.tex_coord : $vin. :  : 7 : 0
//var sampler2D PREV5.texture :  : _PREV51._texture : 8 : 0
//var float2 PREV5.tex_coord : $vin. :  : 8 : 0
//var sampler2D PREV6.texture :  : _PREV61._texture : 9 : 0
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

vec4 _TMP6;
vec4 _TMP14;
vec4 _TMP11;
float _TMP13;
vec4 _TMP9;
vec4 _TMP7;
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
float _x0042;
float _TMP43;
float _x0052;
float _TMP53;
float _x0062;
float _TMP63;
vec4 _x0070;
vec4 _TMP71;

 // main procedure, the original name was main_fragment
void main()
{

    float _red_result;
    float _green_result;
    float _blue_result;

    _TMP0 = texture2D(_PREV7._texture, gl_TexCoord[1].xy);
    _TMP1 = texture2D(_PREV11._texture, gl_TexCoord[2].xy);
    _red_result = _TMP0.x + _TMP1.x;
    _TMP2 = texture2D(_PREV7._texture, gl_TexCoord[1].xy);
    _TMP3 = texture2D(_PREV11._texture, gl_TexCoord[2].xy);
    _green_result = _TMP2.y + _TMP3.y;
    _TMP4 = texture2D(_PREV7._texture, gl_TexCoord[1].xy);
    _TMP5 = texture2D(_PREV11._texture, gl_TexCoord[2].xy);
    _blue_result = _TMP4.z + _TMP5.z;
    _TMP6 = texture2D(_s01, gl_TexCoord[0].xy);
    _TMP7 = texture2D(_s01, gl_TexCoord[0].xy);
    _x0042 = _red_result - 7.00000000E+00*_TMP7.x;
    _TMP13 = min(1.00000000E+00, _x0042);
    _TMP43 = max(0.00000000E+00, _TMP13);
    _TMP9 = texture2D(_s01, gl_TexCoord[0].xy);
    _x0052 = _green_result - 7.00000000E+00*_TMP9.y;
    _TMP13 = min(1.00000000E+00, _x0052);
    _TMP53 = max(0.00000000E+00, _TMP13);
    _TMP11 = texture2D(_s01, gl_TexCoord[0].xy);
    _x0062 = _blue_result - 7.00000000E+00*_TMP11.z;
    _TMP13 = min(1.00000000E+00, _x0062);
    _TMP63 = max(0.00000000E+00, _TMP13);
    _x0070 = _TMP6 + 4.00000006E-01*vec4(_TMP43, _TMP53, _TMP63, 1.00000000E+00);
    _TMP14 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0070);
    _TMP71 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP14);
    gl_FragColor = _TMP71;
    return;
} // main end
