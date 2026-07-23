// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-lottes-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-lottes-multipass/horz7minus1.cg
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
vec3 _e0013;
vec3 _f0013;
vec2 _pos0043;
float _TMP46;
float _pos0047;
float _x0051;
float _TMP52;
float _pos0053;
float _x0057;
float _TMP58;
float _pos0059;
float _x0063;
float _TMP64;
float _x0069;
float _TMP70;
float _pos0071;
float _x0075;
float _TMP76;
float _pos0077;
float _x0081;
float _TMP82;
float _pos0083;
float _x0087;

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
    _e0013 = _TMP2.xyz;
    _TMP2 = texture2D(_REFERENCE1._texture, gl_TexCoord[0].xy);
    _f0013 = _TMP2.xyz;
    _TMP2 = texture2D(_REFERENCE1._texture, gl_TexCoord[0].xy);
    _pos0043 = gl_TexCoord[0].xy*_IN1._texture_size.xy;
    _TMP3 = floor(_pos0043);
    _TMP1 = -((_pos0043 - _TMP3) - vec2( 5.00000000E-01, 5.00000000E-01));
    _pos0047 = _TMP1.x - 3.00000000E+00;
    _TMP4 = abs(_pos0047);
    _TMP5 = _TMP4*_TMP4;
    _x0051 = -1.50000000E+00*_TMP5;
    _TMP46 = exp2(_x0051);
    _pos0053 = _TMP1.x - 2.00000000E+00;
    _TMP4 = abs(_pos0053);
    _TMP5 = _TMP4*_TMP4;
    _x0057 = -1.50000000E+00*_TMP5;
    _TMP52 = exp2(_x0057);
    _pos0059 = _TMP1.x - 1.00000000E+00;
    _TMP4 = abs(_pos0059);
    _TMP5 = _TMP4*_TMP4;
    _x0063 = -1.50000000E+00*_TMP5;
    _TMP58 = exp2(_x0063);
    _TMP4 = abs(_TMP1.x);
    _TMP5 = _TMP4*_TMP4;
    _x0069 = -1.50000000E+00*_TMP5;
    _TMP64 = exp2(_x0069);
    _pos0071 = _TMP1.x + 1.00000000E+00;
    _TMP4 = abs(_pos0071);
    _TMP5 = _TMP4*_TMP4;
    _x0075 = -1.50000000E+00*_TMP5;
    _TMP70 = exp2(_x0075);
    _pos0077 = _TMP1.x + 2.00000000E+00;
    _TMP4 = abs(_pos0077);
    _TMP5 = _TMP4*_TMP4;
    _x0081 = -1.50000000E+00*_TMP5;
    _TMP76 = exp2(_x0081);
    _pos0083 = _TMP1.x + 3.00000000E+00;
    _TMP4 = abs(_pos0083);
    _TMP5 = _TMP4*_TMP4;
    _x0087 = -1.50000000E+00*_TMP5;
    _TMP82 = exp2(_x0087);
    _TMP0 = (_a0013*_TMP46 + _b0013*_TMP52 + _c0013*_TMP58 + _d0013*_TMP64 + _e0013*_TMP70 + _f0013*_TMP76 + _TMP2.xyz*_TMP82)/(_TMP46 + _TMP52 + _TMP58 + _TMP64 + _TMP70 + _TMP76 + _TMP82);
    _OUT._color = vec4(_TMP0.x, _TMP0.y, _TMP0.z, 1.00000000E+00);
    gl_FragColor = _OUT._color;
    return;
} // main end
