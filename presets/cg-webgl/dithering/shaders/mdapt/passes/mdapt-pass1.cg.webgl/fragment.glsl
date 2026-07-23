// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/dithering/shaders/mdapt/passes -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: dithering/shaders/mdapt/passes/mdapt-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord1;
    vec2 _t11;
};

vec4 _ret_0;
vec2 _TMP0;
float _TMP25;
float _TMP24;
float _TMP23;
float _TMP22;
vec4 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec2 _c0036;
vec2 _c0038;
vec2 _c0040;
vec2 _c0042;
vec2 _c0044;
vec2 _c0046;
vec2 _c0048;
vec2 _c0050;
float _TMP51;
float _TMP55;
float _TMP61;
float _TMP65;
float _TMP71;
float _TMP75;
float _TMP79;
float _TMP83;
float _TMP87;
float _TMP91;
float _TMP95;
float _TMP99;
float _TMP103;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP1 = texture2D(_decal, gl_TexCoord[0].xy);
    _c0036 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP2 = texture2D(_decal, _c0036);
    _c0038 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP3 = texture2D(_decal, _c0038);
    _c0040 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, 1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP4 = texture2D(_decal, _c0040);
    _c0042 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, -1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP5 = texture2D(_decal, _c0042);
    _c0044 = gl_TexCoord[0].xy + -gl_TexCoord[1].xy;
    _TMP6 = texture2D(_decal, _c0044);
    _c0046 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, -1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP7 = texture2D(_decal, _c0046);
    _c0048 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, 1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP8 = texture2D(_decal, _c0048);
    _c0050 = gl_TexCoord[0].xy + gl_TexCoord[1].xy;
    _TMP9 = texture2D(_decal, _c0050);
    _TMP51 = max(_TMP5.x, _TMP4.x);
    _TMP22 = min(_TMP3.z, _TMP51);
    _TMP55 = min(_TMP2.z, _TMP22);
    _TMP61 = max(_TMP2.y, _TMP3.y);
    _TMP22 = min(_TMP4.z, _TMP61);
    _TMP65 = min(_TMP5.z, _TMP22);
    _TMP71 = min(_TMP6.z, _TMP7.z);
    _TMP75 = min(_TMP8.z, _TMP9.z);
    _TMP79 = max(_TMP71, _TMP75);
    _TMP83 = min(_TMP1.x, _TMP79);
    _TMP87 = min(_TMP6.z, _TMP8.z);
    _TMP91 = min(_TMP7.z, _TMP9.z);
    _TMP95 = max(_TMP87, _TMP91);
    _TMP99 = min(_TMP1.y, _TMP95);
    _TMP23 = max(_TMP83, _TMP99);
    _TMP24 = max(_TMP65, _TMP23);
    _TMP25 = max(_TMP55, _TMP24);
    _TMP103 = max(_TMP1.z, _TMP25);
    _TMP0 = vec2(_TMP1.x, _TMP103);
    _ret_0 = vec4(_TMP0.x, _TMP0.y, 1.00000000E+00, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
