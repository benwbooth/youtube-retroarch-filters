// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/motionblur/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: motionblur/shaders/feedback.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.FEEDBACK
//semantic mixfactor
//var float2 IN.tex_coord : $vin. :  : 1 : 0
//var float4 IN.vertex_coord : $vin. :  : 1 : 0
//var float4x4 IN.mvp_matrix :  : , 4 : 1 : 0
//var sampler2D IN.texture :  : _IN1._texture : 1 : 1
//var float2 FEEDBACK.tex_coord : $vin. :  : 2 : 0
//var float4 FEEDBACK.vertex_coord : $vin. :  : 2 : 0
//var float4x4 FEEDBACK.mvp_matrix :  : , 4 : 2 : 0
//var sampler2D FEEDBACK.texture :  : _FEEDBACK1._texture : 2 : 1
//var float mixfactor :  : _mixfactor : -1 : 1
//var float2 vert.tex : $vin.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 0 : 1
//var float2 vert.feedback_tex : $vin.gl_TexCoord[1].xy : gl_TexCoord[1].xy : 0 : 1
//var float2 IN.tex_coord : $vin. :  : 1 : 0
//var float4 IN.vertex_coord : $vin. :  : 1 : 0
//var float4x4 IN.mvp_matrix :  : , 4 : 1 : 0
//var sampler2D IN.texture :  : _IN1._texture : 1 : 1
//var float2 FEEDBACK.tex_coord : $vin. :  : 2 : 0
//var float4 FEEDBACK.vertex_coord : $vin. :  : 2 : 0
//var float4x4 FEEDBACK.mvp_matrix :  : , 4 : 2 : 0
//var sampler2D FEEDBACK.texture :  : _FEEDBACK1._texture : 2 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _tex_coord;
    vec4 _vertex_coord;
    vec4 _mvp_matrix[4];
    sampler2D _texture;
};

struct vertex_data {
    vec2 _tex;
    vec2 _feedback_tex;
};

vec4 _ret_0;
float _TMP5;
float _TMP4;
float _TMP3;
float _TMP2;
vec4 _TMP1;
vec4 _TMP0;
vertex_data _vert1;
uniform input _IN1;
uniform input _FEEDBACK1;
uniform float _mixfactor;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _current;
    vec4 _fdback;
    vec4 _mixed;

    _TMP0 = texture2D(_IN1._texture, gl_TexCoord[0].xy);
    _TMP2 = pow(_TMP0.x, 2.20000005E+00);
    _TMP3 = pow(_TMP0.y, 2.20000005E+00);
    _TMP4 = pow(_TMP0.z, 2.20000005E+00);
    _TMP5 = pow(_TMP0.w, 2.20000005E+00);
    _current = vec4(_TMP2, _TMP3, _TMP4, _TMP5);
    _TMP1 = texture2D(_FEEDBACK1._texture, gl_TexCoord[1].xy);
    _TMP2 = pow(_TMP1.x, 2.20000005E+00);
    _TMP3 = pow(_TMP1.y, 2.20000005E+00);
    _TMP4 = pow(_TMP1.z, 2.20000005E+00);
    _TMP5 = pow(_TMP1.w, 2.20000005E+00);
    _fdback = vec4(_TMP2, _TMP3, _TMP4, _TMP5);
    _mixed = (1.00000000E+00 - _mixfactor)*_current + _mixfactor*_fdback;
    _TMP2 = pow(_mixed.x, 4.54545438E-01);
    _TMP3 = pow(_mixed.y, 4.54545438E-01);
    _TMP4 = pow(_mixed.z, 4.54545438E-01);
    _TMP5 = pow(_mixed.w, 4.54545438E-01);
    _ret_0 = vec4(_TMP2, _TMP3, _TMP4, _TMP5);
    gl_FragColor = _ret_0;
    return;
} // main end
