// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/dithering/shaders/mdapt/passes -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: dithering/shaders/mdapt/passes/mdapt-pass2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic VL_LO
//semantic VL_HI
//semantic CB_LO
//semantic CB_HI
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float VL_LO :  : _VL_LO : -1 : 1
//var float VL_HI :  : _VL_HI : -1 : 1
//var float CB_LO :  : _CB_LO : -1 : 1
//var float CB_HI :  : _CB_HI : -1 : 1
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
vec2 _TMP46;
vec2 _TMP44;
vec2 _TMP43;
vec4 _TMP42;
vec2 _TMP41;
vec2 _TMP40;
vec4 _TMP39;
vec2 _TMP38;
vec2 _TMP37;
vec4 _TMP36;
vec2 _TMP35;
vec2 _TMP34;
vec4 _TMP33;
vec2 _TMP32;
vec4 _TMP31;
vec2 _TMP30;
vec4 _TMP29;
vec2 _TMP28;
vec4 _TMP27;
vec2 _TMP26;
vec4 _TMP25;
vec2 _TMP24;
vec4 _TMP23;
vec2 _TMP22;
vec4 _TMP21;
vec2 _TMP20;
vec4 _TMP19;
vec2 _TMP18;
vec4 _TMP17;
vec2 _TMP16;
vec4 _TMP15;
vec2 _TMP14;
vec4 _TMP13;
vec2 _TMP12;
vec4 _TMP11;
vec2 _TMP10;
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
vec2 _hits0058;
vec2 _L20058;
vec2 _R20058;
vec2 _U20058;
vec2 _D20058;
vec2 _UL0058;
vec2 _UR0058;
vec2 _DL0058;
vec2 _DR0058;
vec2 _ULL0058;
vec2 _URR0058;
vec2 _DRR0058;
vec2 _DLL0058;
vec2 _UUL0058;
vec2 _UUR0058;
vec2 _DDR0058;
vec2 _DDL0058;
vec2 _TMP550058;
vec2 _c0062;
vec2 _c0064;
vec2 _c0066;
vec2 _c0068;
vec2 _c0070;
vec2 _c0074;
vec2 _c0078;
vec2 _c0082;
vec2 _c0086;
vec2 _c0092;
vec2 _c0098;
vec2 _c0104;
vec2 _c0110;
vec2 _c0116;
vec2 _c0122;
vec2 _c0128;
vec2 _c0134;
vec2 _c0140;
vec2 _c0146;
vec2 _c0152;
vec2 _c0158;
vec2 _c0164;
vec2 _c0170;
vec2 _c0176;
vec2 _TMP181;
vec2 _a0184;
vec2 _b0184;
vec2 _x0186;
vec2 _TMP187;
uniform float _VL_LO;
uniform float _VL_HI;
uniform float _CB_LO;
uniform float _CB_HI;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _c0062 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP1 = texture2D(_decal, _c0062);
    _c0064 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP2 = texture2D(_decal, _c0064);
    _c0066 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, -1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP3 = texture2D(_decal, _c0066);
    _c0068 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, 1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP4 = texture2D(_decal, _c0068);
    _c0070 = gl_TexCoord[0].xy + vec2( -2.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP5 = texture2D(_decal, _c0070);
    _L20058 = min(_TMP5.xy, _TMP1.xy);
    _c0074 = gl_TexCoord[0].xy + vec2( 2.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP6 = texture2D(_decal, _c0074);
    _R20058 = min(_TMP6.xy, _TMP2.xy);
    _c0078 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, -2.00000000E+00)*gl_TexCoord[1].xy;
    _TMP7 = texture2D(_decal, _c0078);
    _U20058 = min(_TMP7.xy, _TMP3.xy);
    _c0082 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, 2.00000000E+00)*gl_TexCoord[1].xy;
    _TMP8 = texture2D(_decal, _c0082);
    _D20058 = min(_TMP8.xy, _TMP4.xy);
    _c0086 = gl_TexCoord[0].xy + -gl_TexCoord[1].xy;
    _TMP9 = texture2D(_decal, _c0086);
    _TMP10 = max(_TMP1.xy, _TMP3.xy);
    _UL0058 = min(_TMP9.xy, _TMP10);
    _c0092 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, -1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP11 = texture2D(_decal, _c0092);
    _TMP12 = max(_TMP2.xy, _TMP3.xy);
    _UR0058 = min(_TMP11.xy, _TMP12);
    _c0098 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, 1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP13 = texture2D(_decal, _c0098);
    _TMP14 = max(_TMP1.xy, _TMP4.xy);
    _DL0058 = min(_TMP13.xy, _TMP14);
    _c0104 = gl_TexCoord[0].xy + gl_TexCoord[1].xy;
    _TMP15 = texture2D(_decal, _c0104);
    _TMP16 = max(_TMP2.xy, _TMP4.xy);
    _DR0058 = min(_TMP15.xy, _TMP16);
    _c0110 = gl_TexCoord[0].xy + vec2( -2.00000000E+00, -1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP17 = texture2D(_decal, _c0110);
    _TMP18 = max(_L20058, _UL0058);
    _ULL0058 = min(_TMP17.xy, _TMP18);
    _c0116 = gl_TexCoord[0].xy + vec2( 2.00000000E+00, -1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP19 = texture2D(_decal, _c0116);
    _TMP20 = max(_R20058, _UR0058);
    _URR0058 = min(_TMP19.xy, _TMP20);
    _c0122 = gl_TexCoord[0].xy + vec2( 2.00000000E+00, 1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP21 = texture2D(_decal, _c0122);
    _TMP22 = max(_R20058, _DR0058);
    _DRR0058 = min(_TMP21.xy, _TMP22);
    _c0128 = gl_TexCoord[0].xy + vec2( -2.00000000E+00, 1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP23 = texture2D(_decal, _c0128);
    _TMP24 = max(_L20058, _DL0058);
    _DLL0058 = min(_TMP23.xy, _TMP24);
    _c0134 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, -2.00000000E+00)*gl_TexCoord[1].xy;
    _TMP25 = texture2D(_decal, _c0134);
    _TMP26 = max(_U20058, _UL0058);
    _UUL0058 = min(_TMP25.xy, _TMP26);
    _c0140 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, -2.00000000E+00)*gl_TexCoord[1].xy;
    _TMP27 = texture2D(_decal, _c0140);
    _TMP28 = max(_U20058, _UR0058);
    _UUR0058 = min(_TMP27.xy, _TMP28);
    _c0146 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, 2.00000000E+00)*gl_TexCoord[1].xy;
    _TMP29 = texture2D(_decal, _c0146);
    _TMP30 = max(_D20058, _DR0058);
    _DDR0058 = min(_TMP29.xy, _TMP30);
    _c0152 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, 2.00000000E+00)*gl_TexCoord[1].xy;
    _TMP31 = texture2D(_decal, _c0152);
    _TMP32 = max(_D20058, _DL0058);
    _DDL0058 = min(_TMP31.xy, _TMP32);
    _c0158 = gl_TexCoord[0].xy + vec2( -2.00000000E+00, -2.00000000E+00)*gl_TexCoord[1].xy;
    _TMP33 = texture2D(_decal, _c0158);
    _TMP34 = max(_UUL0058, _ULL0058);
    _TMP35 = min(_TMP33.xy, _TMP34);
    _c0164 = gl_TexCoord[0].xy + vec2( 2.00000000E+00, -2.00000000E+00)*gl_TexCoord[1].xy;
    _TMP36 = texture2D(_decal, _c0164);
    _TMP37 = max(_UUR0058, _URR0058);
    _TMP38 = min(_TMP36.xy, _TMP37);
    _hits0058 = _TMP35 + _TMP38;
    _c0170 = gl_TexCoord[0].xy + vec2( -2.00000000E+00, 2.00000000E+00)*gl_TexCoord[1].xy;
    _TMP39 = texture2D(_decal, _c0170);
    _TMP40 = max(_DDL0058, _DLL0058);
    _TMP41 = min(_TMP39.xy, _TMP40);
    _hits0058 = _hits0058 + _TMP41;
    _c0176 = gl_TexCoord[0].xy + vec2( 2.00000000E+00, 2.00000000E+00)*gl_TexCoord[1].xy;
    _TMP42 = texture2D(_decal, _c0176);
    _TMP43 = max(_DDR0058, _DRR0058);
    _TMP44 = min(_TMP42.xy, _TMP43);
    _hits0058 = _hits0058 + _TMP44;
    _hits0058 = _hits0058 + _ULL0058 + _URR0058 + _DRR0058 + _DLL0058 + _L20058 + _R20058 + vec2( 0.00000000E+00, 1.00000000E+00)*(_TMP0.xy + _TMP3.xy + _U20058 + _TMP4.xy + _D20058 + _TMP1.xy + _TMP2.xy + _UL0058 + _UR0058 + _DL0058 + _DR0058 + _UUL0058 + _UUR0058 + _DDR0058 + _DDL0058);
    _a0184 = vec2(_VL_LO, _CB_LO);
    _b0184 = vec2(_VL_HI, _CB_HI);
    _x0186 = (_hits0058 - _a0184)/(_b0184 - _a0184);
    _TMP46 = min(vec2( 1.00000000E+00, 1.00000000E+00), _x0186);
    _TMP187 = max(vec2( 0.00000000E+00, 0.00000000E+00), _TMP46);
    _TMP181 = _TMP187*_TMP187*(3.00000000E+00 - 2.00000000E+00*_TMP187);
    _TMP550058 = _TMP0.xy*_TMP181;
    _ret_0 = vec4(_TMP550058.x, _TMP550058.y, _TMP0.x, _TMP0.y);
    gl_FragColor = _ret_0;
    return;
} // main end
