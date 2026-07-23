// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-easymode-halation -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-easymode-halation/blur_horiz.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size2;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size3;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord;
    vec4 _Color;
};

vec4 _ret_0;
vec4 _TMP1;
uniform input _IN1;
vec3 _col0008;
float _dx0008;
float _k_total0008;
int _i10008;
vec3 _TMP60008;
float _TMP9;
float _x0010;
vec2 _c0014;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _col0008 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _dx0008 = 1.00000000E+00/_IN1._texture_size1.x;
    _k_total0008 = 0.00000000E+00;
    _i10008 = -4;
    for (; _i10008 <= 4; _i10008 = _i10008 + 1) { // for begin
        _x0010 = float((-3.49999994E-01*float(_i10008)*float(_i10008)));
        _TMP9 = pow(2.71828198E+00, _x0010);
        _k_total0008 = _k_total0008 + _TMP9;
        _c0014 = gl_TexCoord[0].xy + vec2(float(_i10008)*_dx0008, 0.00000000E+00);
        _TMP1 = texture2D(_decal, _c0014);
        _col0008 = _col0008 + _TMP9*_TMP1.xyz;
    } // end for
    _TMP60008 = _col0008/_k_total0008;
    _ret_0 = vec4(_TMP60008.x, _TMP60008.y, _TMP60008.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
