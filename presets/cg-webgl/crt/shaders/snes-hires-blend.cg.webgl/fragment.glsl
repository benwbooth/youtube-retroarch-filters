// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/snes-hires-blend.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size3;
    vec2 _texture_size3;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord1;
    vec4 _t11;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP5;
vec3 _TMP6;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
float _TMP1;
uniform input _IN1;
float _x0015;
float _TMP16;
float _x0019;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0015 = 5.00000000E-01*gl_TexCoord[0].x*_IN1._texture_size1.x;
    _TMP1 = fract(_x0015);
    _x0019 = _TMP1 + 5.00000000E-01;
    _TMP16 = floor(_x0019);
    _TMP2 = texture2D(_decal, gl_TexCoord[1].xw);
    _TMP3 = texture2D(_decal, gl_TexCoord[1].yw);
    _TMP4 = texture2D(_decal, gl_TexCoord[1].zw);
    if (_IN1._video_size1.x > 5.00000000E+02) { // if begin
        if (_TMP16 == 0.00000000E+00) { // if begin
            _TMP6 = _TMP3.xyz + 5.00000000E-01*(_TMP4.xyz - _TMP3.xyz);
        } else {
            _TMP6 = _TMP3.xyz + 5.00000000E-01*(_TMP2.xyz - _TMP3.xyz);
        } // end if
        _TMP5 = _TMP6;
    } else {
        _TMP5 = _TMP3.xyz;
    } // end if
    _ret_0 = vec4(_TMP5.x, _TMP5.y, _TMP5.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
