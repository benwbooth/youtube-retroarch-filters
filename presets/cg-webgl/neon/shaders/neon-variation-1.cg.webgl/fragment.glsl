// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/neon/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: neon/shaders/neon-variation-1.cg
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
    vec2 _texCoord1;
};

vec4 _ret_0;
vec3 _TMP15;
vec3 _TMP14;
float _TMP13;
float _TMP12;
float _TMP11;
float _TMP10;
float _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform input _IN1;
vec2 _delta0022;
vec3 _first0022;
vec3 _second0022;
vec3 _mid_horiz0022;
vec3 _mid_vert0022;
vec3 _res0022;
vec3 _TMP200022;
vec2 _c0024;
vec2 _c0026;
vec2 _c0028;
vec2 _c0030;
vec2 _c0034;
vec2 _c0036;
vec2 _c0038;
vec2 _c0040;
float _x0042;
float _x0046;
float _x0050;
float _x0054;
float _x0058;
vec3 _a0064;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _delta0022 = 5.00000000E-01/_IN1._texture_size1;
    _c0024 = gl_TexCoord[0].xy + vec2(-_delta0022.x, -_delta0022.y);
    _TMP0 = texture2D(_decal, _c0024);
    _c0026 = gl_TexCoord[0].xy + vec2(-_delta0022.x, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0026);
    _c0028 = gl_TexCoord[0].xy + vec2(-_delta0022.x, _delta0022.y);
    _TMP2 = texture2D(_decal, _c0028);
    _c0030 = gl_TexCoord[0].xy + vec2(0.00000000E+00, -_delta0022.y);
    _TMP3 = texture2D(_decal, _c0030);
    _c0034 = gl_TexCoord[0].xy + vec2(0.00000000E+00, _delta0022.y);
    _TMP5 = texture2D(_decal, _c0034);
    _c0036 = gl_TexCoord[0].xy + vec2(_delta0022.x, -_delta0022.y);
    _TMP6 = texture2D(_decal, _c0036);
    _c0038 = gl_TexCoord[0].xy + vec2(_delta0022.x, 0.00000000E+00);
    _TMP7 = texture2D(_decal, _c0038);
    _c0040 = gl_TexCoord[0].xy + vec2(_delta0022.x, _delta0022.y);
    _TMP8 = texture2D(_decal, _c0040);
    _x0042 = gl_TexCoord[0].x*_IN1._texture_size1.x + 5.00000000E-01;
    _TMP9 = fract(_x0042);
    _first0022 = _TMP0.xyz + _TMP9*(_TMP6.xyz - _TMP0.xyz);
    _x0046 = gl_TexCoord[0].x*_IN1._texture_size1.x + 5.00000000E-01;
    _TMP10 = fract(_x0046);
    _second0022 = _TMP2.xyz + _TMP10*(_TMP8.xyz - _TMP2.xyz);
    _x0050 = gl_TexCoord[0].x*_IN1._texture_size1.x + 5.00000000E-01;
    _TMP11 = fract(_x0050);
    _mid_horiz0022 = _TMP1.xyz + _TMP11*(_TMP7.xyz - _TMP1.xyz);
    _x0054 = gl_TexCoord[0].y*_IN1._texture_size1.y + 5.00000000E-01;
    _TMP12 = fract(_x0054);
    _mid_vert0022 = _TMP3.xyz + _TMP12*(_TMP5.xyz - _TMP3.xyz);
    _x0058 = gl_TexCoord[0].y*_IN1._texture_size1.y + 5.00000000E-01;
    _TMP13 = fract(_x0058);
    _res0022 = _first0022 + _TMP13*(_second0022 - _first0022);
    _TMP14 = _mid_horiz0022 + 5.00000000E-01*(_mid_vert0022 - _mid_horiz0022);
    _a0064 = _res0022 - _TMP14;
    _TMP15 = abs(_a0064);
    _TMP200022 = 2.80000001E-01*(_res0022 + _mid_horiz0022 + _mid_vert0022) + 4.69999981E+00*_TMP15;
    _ret_0 = vec4(_TMP200022.x, _TMP200022.y, _TMP200022.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
