// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/dithering/shaders/mdapt/passes -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: dithering/shaders/mdapt/passes/mdapt-pass3.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.PASSPREV4 : TEXUNIT1
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 PASSPREV4.video_size : $vin. :  : 0 : 0
//var float2 PASSPREV4.texture_size : $vin. :  : 0 : 0
//var float2 PASSPREV4.output_size : $vin. :  : 0 : 0
//var sampler2D PASSPREV4.texture :  : _PASSPREV4 1 : 0 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 PASSPREV4.video_size : $vin. :  : 0 : 0
//var float2 PASSPREV4.texture_size : $vin. :  : 0 : 0
//var float2 PASSPREV4.output_size : $vin. :  : 0 : 0
//var sampler2D PASSPREV4.texture :  : _PASSPREV4 1 : 0 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 1 : 1
//var float2 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 1 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct prev {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    sampler2D _texture;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord1;
    vec2 _t11;
};

float _TMP43;
float _TMP42;
float _TMP41;
float _TMP40;
float _TMP39;
float _TMP38;
float _TMP37;
vec2 _TMP36;
vec2 _TMP35;
vec4 _TMP16;
vec4 _TMP15;
vec4 _TMP14;
vec4 _TMP13;
vec4 _TMP12;
vec4 _TMP11;
vec4 _TMP10;
vec4 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
vec4 _C0049;
vec2 _c0055;
vec2 _c0057;
vec2 _c0059;
vec2 _c0061;
vec2 _c0063;
vec2 _c0065;
vec2 _c0067;
vec2 _c0069;
vec2 _c0071;
vec2 _c0073;
vec2 _c0075;
vec2 _c0077;
vec2 _c0079;
vec2 _c0081;
vec2 _c0083;
vec2 _c0085;
vec2 _TMP86;
vec2 _TMP94;
vec2 _TMP98;
bool _TMP102;
bvec3 _a0105;
float _TMP106;
float _b0107;
bool _TMP110;
bvec3 _a0113;
float _TMP114;
float _b0115;
bool _TMP118;
bvec3 _a0121;
float _TMP122;
float _b0123;
bool _TMP126;
bvec3 _a0129;
float _TMP130;
float _b0131;
bool _TMP134;
bvec3 _a0137;
vec2 _TMP138;
vec2 _b0139;
bool _TMP142;
bvec3 _a0145;
vec2 _TMP146;
vec2 _b0147;
bool _TMP150;
bvec3 _a0153;
vec2 _TMP154;
vec2 _b0155;
bool _TMP158;
bvec3 _a0161;
vec2 _TMP162;
vec2 _b0163;
float _TMP166;
uniform sampler2D _decal;
uniform sampler2D _PASSPREV4;

 // main procedure, the original name was main_fragment
void main()
{


    _C0049 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP0 = texture2D(_PASSPREV4, gl_TexCoord[0].xy);
    _c0055 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP1 = texture2D(_decal, _c0055);
    _c0057 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP2 = texture2D(_PASSPREV4, _c0057);
    _c0059 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP3 = texture2D(_decal, _c0059);
    _c0061 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP4 = texture2D(_PASSPREV4, _c0061);
    _c0063 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, -1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP5 = texture2D(_decal, _c0063);
    _c0065 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, -1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP6 = texture2D(_PASSPREV4, _c0065);
    _c0067 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, 1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP7 = texture2D(_decal, _c0067);
    _c0069 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, 1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP8 = texture2D(_PASSPREV4, _c0069);
    _c0071 = gl_TexCoord[0].xy + -gl_TexCoord[1].xy;
    _TMP9 = texture2D(_decal, _c0071);
    _c0073 = gl_TexCoord[0].xy + -gl_TexCoord[1].xy;
    _TMP10 = texture2D(_PASSPREV4, _c0073);
    _c0075 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, -1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_decal, _c0075);
    _c0077 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, -1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP12 = texture2D(_PASSPREV4, _c0077);
    _c0079 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, 1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP13 = texture2D(_decal, _c0079);
    _c0081 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, 1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP14 = texture2D(_PASSPREV4, _c0081);
    _c0083 = gl_TexCoord[0].xy + gl_TexCoord[1].xy;
    _TMP15 = texture2D(_decal, _c0083);
    _c0085 = gl_TexCoord[0].xy + gl_TexCoord[1].xy;
    _TMP16 = texture2D(_PASSPREV4, _c0085);
    _TMP35 = max(_TMP5.xy, _TMP7.xy);
    _TMP36 = max(_TMP3.xy, _TMP35);
    _TMP86 = max(_TMP1.xy, _TMP36);
    _TMP94 = min(_C0049.zw, _TMP86);
    _TMP98 = max(_C0049.xy, _TMP94);
    _C0049.xy = _TMP98;
    _a0105 = bvec3(_TMP0.x == _TMP6.x, _TMP0.y == _TMP6.y, _TMP0.z == _TMP6.z);
    _TMP102 = _a0105.x && _a0105.y && _a0105.z;
    _b0107 = float(_TMP102);
    _TMP106 = min(_TMP5.y, _b0107);
    _a0113 = bvec3(_TMP0.x == _TMP8.x, _TMP0.y == _TMP8.y, _TMP0.z == _TMP8.z);
    _TMP110 = _a0113.x && _a0113.y && _a0113.z;
    _b0115 = float(_TMP110);
    _TMP114 = min(_TMP7.y, _b0115);
    _a0121 = bvec3(_TMP0.x == _TMP2.x, _TMP0.y == _TMP2.y, _TMP0.z == _TMP2.z);
    _TMP118 = _a0121.x && _a0121.y && _a0121.z;
    _b0123 = float(_TMP118);
    _TMP122 = min(_TMP1.y, _b0123);
    _a0129 = bvec3(_TMP0.x == _TMP4.x, _TMP0.y == _TMP4.y, _TMP0.z == _TMP4.z);
    _TMP126 = _a0129.x && _a0129.y && _a0129.z;
    _b0131 = float(_TMP126);
    _TMP130 = min(_TMP3.y, _b0131);
    _a0137 = bvec3(_TMP0.x == _TMP10.x, _TMP0.y == _TMP10.y, _TMP0.z == _TMP10.z);
    _TMP134 = _a0137.x && _a0137.y && _a0137.z;
    _b0139 = vec2(float(_TMP134), float(_TMP134));
    _TMP138 = min(_TMP9.yy, _b0139);
    _a0145 = bvec3(_TMP0.x == _TMP12.x, _TMP0.y == _TMP12.y, _TMP0.z == _TMP12.z);
    _TMP142 = _a0145.x && _a0145.y && _a0145.z;
    _b0147 = vec2(float(_TMP142), float(_TMP142));
    _TMP146 = min(_TMP11.yy, _b0147);
    _a0153 = bvec3(_TMP0.x == _TMP14.x, _TMP0.y == _TMP14.y, _TMP0.z == _TMP14.z);
    _TMP150 = _a0153.x && _a0153.y && _a0153.z;
    _b0155 = vec2(float(_TMP150), float(_TMP150));
    _TMP154 = min(_TMP13.yy, _b0155);
    _a0161 = bvec3(_TMP0.x == _TMP16.x, _TMP0.y == _TMP16.y, _TMP0.z == _TMP16.z);
    _TMP158 = _a0161.x && _a0161.y && _a0161.z;
    _b0163 = vec2(float(_TMP158), float(_TMP158));
    _TMP162 = min(_TMP15.yy, _b0163);
    _TMP37 = max(_TMP154.x, _TMP162.x);
    _TMP38 = max(_TMP146.x, _TMP37);
    _TMP39 = max(_TMP138.x, _TMP38);
    _TMP40 = max(_TMP130, _TMP39);
    _TMP41 = max(_TMP122, _TMP40);
    _TMP42 = max(_TMP114, _TMP41);
    _TMP43 = max(_TMP106, _TMP42);
    _TMP166 = max(_TMP98.y, _TMP43);
    _C0049.y = _TMP166;
    gl_FragColor = _C0049;
    return;
} // main end
