// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-lottes-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-lottes-multipass/horz5minus2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.IN
//semantic main_fragment.REFERENCE
//semantic IN_global
//semantic s0_global
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float2 REFERENCE.video_size :  :  : 3 : 0
//var float2 REFERENCE.texture_size :  :  : 3 : 0
//var float2 REFERENCE.output_size :  :  : 3 : 0
//var sampler2D REFERENCE.texture :  : _REFERENCE1._texture : 3 : 1
//var float2 tex : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float4 main_fragment.color : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct prev {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    sampler2D _texture;
};

struct output {
    vec4 _color;
};

vec3 _TMP0;
float _TMP5;
float _TMP4;
vec2 _TMP1;
vec2 _TMP3;
vec4 _TMP2;
uniform input _IN1;
uniform prev _REFERENCE1;
vec3 _a0013;
vec3 _b0013;
vec3 _c0013;
vec3 _d0013;
vec2 _pos0035;
float _TMP38;
float _pos0039;
float _x0043;
float _TMP44;
float _pos0045;
float _x0049;
float _TMP50;
float _x0055;
float _TMP56;
float _pos0057;
float _x0061;
float _TMP62;
float _pos0063;
float _x0067;

 // main procedure, the original name was main_fragment
void main()
{

    output _OUT;

    _TMP2 = texture2D(_REFERENCE1._texture, gl_TexCoord[0].xy);
    _a0013 = _TMP2.xyz;
    _TMP2 = texture2D(_REFERENCE1._texture, gl_TexCoord[0].xy);
    _b0013 = _TMP2.xyz;
    _TMP2 = texture2D(_REFERENCE1._texture, gl_TexCoord[0].xy);
    _c0013 = _TMP2.xyz;
    _TMP2 = texture2D(_REFERENCE1._texture, gl_TexCoord[0].xy);
    _d0013 = _TMP2.xyz;
    _TMP2 = texture2D(_REFERENCE1._texture, gl_TexCoord[0].xy);
    _pos0035 = gl_TexCoord[0].xy*_IN1._texture_size.xy;
    _TMP3 = floor(_pos0035);
    _TMP1 = -((_pos0035 - _TMP3) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos0039 = _TMP1.x - 2.00000000E+00;
    _TMP4 = abs(_pos0039);
    _TMP5 = _TMP4*_TMP4;
    _x0043 = -3.00000000E+00*_TMP5;
    _TMP38 = exp2(_x0043);
    _pos0045 = _TMP1.x - 1.00000000E+00;
    _TMP4 = abs(_pos0045);
    _TMP5 = _TMP4*_TMP4;
    _x0049 = -3.00000000E+00*_TMP5;
    _TMP44 = exp2(_x0049);
    _TMP4 = abs(_TMP1.x);
    _TMP5 = _TMP4*_TMP4;
    _x0055 = -3.00000000E+00*_TMP5;
    _TMP50 = exp2(_x0055);
    _pos0057 = _TMP1.x + 1.00000000E+00;
    _TMP4 = abs(_pos0057);
    _TMP5 = _TMP4*_TMP4;
    _x0061 = -3.00000000E+00*_TMP5;
    _TMP56 = exp2(_x0061);
    _pos0063 = _TMP1.x + 2.00000000E+00;
    _TMP4 = abs(_pos0063);
    _TMP5 = _TMP4*_TMP4;
    _x0067 = -3.00000000E+00*_TMP5;
    _TMP62 = exp2(_x0067);
    _TMP0 = (_a0013*_TMP38 + _b0013*_TMP44 + _c0013*_TMP50 + _d0013*_TMP56 + _TMP2.xyz*_TMP62)/(_TMP38 + _TMP44 + _TMP50 + _TMP56 + _TMP62);
    _OUT._color = vec4(_TMP0.x, _TMP0.y, _TMP0.z, 1.00000000E+00);
    gl_FragColor = _OUT._color;
    return;
} // main end
