// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/phosphor-trails.cg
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
//semantic main_fragment.s0 : TEXUNIT0
//semantic PHOSPHOR_TRAILS_RESPONSE_TIME
//semantic PHOSPHOR_TRAILS_THRESHOLD
//semantic RGB_to_YIQ
//var sampler2D PREV.texture :  : _PREV7._texture : 2 : 1
//var float2 PREV.tex_coord : $vin. :  : 2 : 0
//var sampler2D PREV1.texture :  : _PREV11._texture : 3 : 1
//var float2 PREV1.tex_coord : $vin. :  : 3 : 0
//var sampler2D PREV2.texture :  : _PREV21._texture : 4 : 1
//var float2 PREV2.tex_coord : $vin. :  : 4 : 0
//var sampler2D PREV3.texture :  : _PREV31._texture : 5 : 1
//var float2 PREV3.tex_coord : $vin. :  : 5 : 0
//var sampler2D PREV4.texture :  : _PREV41._texture : 6 : 1
//var float2 PREV4.tex_coord : $vin. :  : 6 : 0
//var sampler2D PREV5.texture :  : _PREV51._texture : 7 : 1
//var float2 PREV5.tex_coord : $vin. :  : 7 : 0
//var sampler2D PREV6.texture :  : _PREV61._texture : 8 : 1
//var float2 PREV6.tex_coord : $vin. :  : 8 : 0
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 9 : 1
//var float PHOSPHOR_TRAILS_RESPONSE_TIME :  : _PHOSPHOR_TRAILS_RESPONSE_TIME : -1 : 1
//var float PHOSPHOR_TRAILS_THRESHOLD :  : _PHOSPHOR_TRAILS_THRESHOLD : -1 : 1
//var float3x3 RGB_to_YIQ :  : _RGB_to_YIQ[0], 3 : -1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var sampler2D PREV.texture :  : _PREV7._texture : 2 : 1
//var float2 PREV.tex_coord : $vin. :  : 2 : 0
//var sampler2D PREV1.texture :  : _PREV11._texture : 3 : 1
//var float2 PREV1.tex_coord : $vin. :  : 3 : 0
//var sampler2D PREV2.texture :  : _PREV21._texture : 4 : 1
//var float2 PREV2.tex_coord : $vin. :  : 4 : 0
//var sampler2D PREV3.texture :  : _PREV31._texture : 5 : 1
//var float2 PREV3.tex_coord : $vin. :  : 5 : 0
//var sampler2D PREV4.texture :  : _PREV41._texture : 6 : 1
//var float2 PREV4.tex_coord : $vin. :  : 6 : 0
//var sampler2D PREV5.texture :  : _PREV51._texture : 7 : 1
//var float2 PREV5.tex_coord : $vin. :  : 7 : 0
//var sampler2D PREV6.texture :  : _PREV61._texture : 8 : 1
//var float2 PREV6.tex_coord : $vin. :  : 8 : 0
//var float4 main_fragment.col : $vout.COLOR : COL : -1 : 1
//default RGB_to_YIQ[0] = 0.299 0.587 0.114
//default RGB_to_YIQ[1] = 0.595716 -0.274453 -0.321263
//default RGB_to_YIQ[2] = 0.211456 -0.522591 0.311135

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct previous {
    sampler2D _texture;
    vec2 _tex_coord;
};

struct tex_coords {
    vec2 _tex;
    vec2 _prev;
    vec2 _prev11;
    vec2 _prev21;
    vec2 _prev31;
    vec2 _prev41;
    vec2 _prev51;
    vec2 _prev61;
};

struct output {
    vec4 _col;
};

float _TMP21;
float _TMP20;
float _TMP19;
float _TMP18;
float _TMP17;
float _TMP16;
float _TMP15;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform previous _PREV7;
uniform previous _PREV11;
uniform previous _PREV21;
uniform previous _PREV31;
uniform previous _PREV41;
uniform previous _PREV51;
uniform previous _PREV61;
uniform sampler2D _s01;
vec3 _r0054;
vec3 _r0056;
vec3 _r0058;
vec3 _r0060;
vec3 _r0062;
vec3 _r0064;
vec3 _r0066;
uniform float _PHOSPHOR_TRAILS_RESPONSE_TIME;
uniform float _PHOSPHOR_TRAILS_THRESHOLD;
uniform vec3 _RGB_to_YIQ[3];

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _input;
    vec4 _luma_trails;
    vec4 _screen;
    output _OUT;

    _TMP0 = texture2D(_s01, gl_TexCoord[0].xy);
    _TMP1 = texture2D(_PREV7._texture, gl_TexCoord[0].xy);
    _TMP2 = texture2D(_PREV11._texture, gl_TexCoord[0].xy);
    _TMP3 = texture2D(_PREV21._texture, gl_TexCoord[0].xy);
    _TMP4 = texture2D(_PREV31._texture, gl_TexCoord[0].xy);
    _TMP5 = texture2D(_PREV41._texture, gl_TexCoord[0].xy);
    _TMP6 = texture2D(_PREV51._texture, gl_TexCoord[0].xy);
    _TMP7 = texture2D(_PREV61._texture, gl_TexCoord[0].xy);
    _r0054 = _TMP1.x*_RGB_to_YIQ[0];
    _r0054 = _r0054 + _TMP1.y*_RGB_to_YIQ[1];
    _r0054 = _r0054 + _TMP1.z*_RGB_to_YIQ[2];
    _r0056 = _TMP2.x*_RGB_to_YIQ[0];
    _r0056 = _r0056 + _TMP2.y*_RGB_to_YIQ[1];
    _r0056 = _r0056 + _TMP2.z*_RGB_to_YIQ[2];
    _r0058 = _TMP3.x*_RGB_to_YIQ[0];
    _r0058 = _r0058 + _TMP3.y*_RGB_to_YIQ[1];
    _r0058 = _r0058 + _TMP3.z*_RGB_to_YIQ[2];
    _r0060 = _TMP4.x*_RGB_to_YIQ[0];
    _r0060 = _r0060 + _TMP4.y*_RGB_to_YIQ[1];
    _r0060 = _r0060 + _TMP4.z*_RGB_to_YIQ[2];
    _r0062 = _TMP5.x*_RGB_to_YIQ[0];
    _r0062 = _r0062 + _TMP5.y*_RGB_to_YIQ[1];
    _r0062 = _r0062 + _TMP5.z*_RGB_to_YIQ[2];
    _r0064 = _TMP6.x*_RGB_to_YIQ[0];
    _r0064 = _r0064 + _TMP6.y*_RGB_to_YIQ[1];
    _r0064 = _r0064 + _TMP6.z*_RGB_to_YIQ[2];
    _r0066 = _TMP7.x*_RGB_to_YIQ[0];
    _r0066 = _r0066 + _TMP7.y*_RGB_to_YIQ[1];
    _r0066 = _r0066 + _TMP7.z*_RGB_to_YIQ[2];
    _TMP15 = _PHOSPHOR_TRAILS_RESPONSE_TIME*_PHOSPHOR_TRAILS_RESPONSE_TIME;
    _input = _r0054.xxx*_TMP15;
    _TMP16 = _PHOSPHOR_TRAILS_RESPONSE_TIME*_PHOSPHOR_TRAILS_RESPONSE_TIME*_PHOSPHOR_TRAILS_RESPONSE_TIME;
    _input = _input + _r0056.xxx*_TMP16;
    _TMP17 = pow(_PHOSPHOR_TRAILS_RESPONSE_TIME, 4.00000000E+00);
    _input = _input + _r0058.xxx*_TMP17;
    _TMP18 = pow(_PHOSPHOR_TRAILS_RESPONSE_TIME, 5.00000000E+00);
    _input = _input + _r0060.xxx*_TMP18;
    _TMP19 = pow(_PHOSPHOR_TRAILS_RESPONSE_TIME, 6.00000000E+00);
    _input = _input + _r0062.xxx*_TMP19;
    _TMP20 = pow(_PHOSPHOR_TRAILS_RESPONSE_TIME, 7.00000000E+00);
    _input = _input + _r0064.xxx*_TMP20;
    _TMP21 = pow(_PHOSPHOR_TRAILS_RESPONSE_TIME, 8.00000000E+00);
    _input = _input + _r0066.xxx*_TMP21;
    _luma_trails = vec4(_input.x, _input.y, _input.z, 1.00000000E+00);
    if (_TMP0.x + _TMP0.y + _TMP0.z > _PHOSPHOR_TRAILS_THRESHOLD) { // if begin
        _screen = vec4(_TMP0.x, _TMP0.y, _TMP0.z, 0.00000000E+00);
    } else {
        _screen = vec4(_TMP0.x, _TMP0.y, _TMP0.z, 1.00000000E+00);
    } // end if
    _OUT._col = _screen + _screen.w*(_luma_trails - _screen);
    gl_FragColor = _OUT._col;
    return;
} // main end
