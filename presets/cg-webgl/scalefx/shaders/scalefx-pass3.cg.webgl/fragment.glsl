// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalefx/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalefx/shaders/scalefx-pass3.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//semantic SFX_SCN
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float SFX_SCN :  : _SFX_SCN : -1 : 1
//var float2 VAR.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VAR.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VAR.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VAR.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VAR.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VAR.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
};

struct out_vertex {
    vec2 _texCoord;
    vec4 _t1;
    vec4 _t2;
    vec4 _t3;
    vec4 _t4;
    vec4 _Color;
};

vec4 _ret_0;
int _TMP56;
int _TMP57;
int _TMP58;
int _TMP59;
int _TMP60;
int _TMP61;
int _TMP62;
int _TMP63;
int _TMP48;
int _TMP49;
int _TMP50;
int _TMP51;
int _TMP52;
int _TMP53;
int _TMP54;
int _TMP55;
int _TMP40;
int _TMP41;
int _TMP42;
int _TMP43;
int _TMP44;
int _TMP45;
int _TMP46;
int _TMP47;
int _TMP32;
int _TMP33;
int _TMP34;
int _TMP35;
int _TMP36;
int _TMP37;
int _TMP38;
int _TMP39;
int _TMP24;
int _TMP25;
int _TMP26;
int _TMP27;
int _TMP28;
int _TMP29;
int _TMP30;
int _TMP31;
int _TMP16;
int _TMP17;
int _TMP18;
int _TMP19;
int _TMP20;
int _TMP21;
int _TMP22;
int _TMP23;
int _TMP8;
int _TMP9;
int _TMP10;
int _TMP11;
int _TMP12;
int _TMP13;
int _TMP14;
int _TMP15;
int _TMP0;
int _TMP1;
int _TMP2;
int _TMP3;
int _TMP4;
int _TMP5;
int _TMP6;
int _TMP7;
vec4 _TMP69;
vec4 _TMP68;
vec4 _TMP74;
vec4 _TMP73;
vec4 _TMP72;
vec4 _TMP65;
vec4 _TMP64;
vec4 _TMP71;
vec4 _TMP70;
vec4 _TMP67;
vec4 _TMP66;
uniform sampler2D _decal1;
vec4 _a0108;
vec4 _c0108;
vec4 _a0110;
vec4 _a0120;
vec4 _c0120;
vec4 _a0122;
vec4 _a0132;
vec4 _c0132;
vec4 _a0134;
vec4 _a0144;
vec4 _c0144;
vec4 _a0146;
vec4 _a0156;
vec4 _c0156;
vec4 _a0158;
vec4 _a0168;
vec4 _c0168;
vec4 _a0170;
vec4 _a0180;
vec4 _c0180;
vec4 _a0182;
vec4 _a0192;
vec4 _c0192;
vec4 _a0194;
vec4 _a0204;
vec4 _c0204;
vec4 _a0206;
vec4 _a0216;
vec4 _c0216;
vec4 _a0218;
vec4 _a0228;
vec4 _c0228;
vec4 _a0230;
vec4 _a0240;
vec4 _c0240;
vec4 _a0242;
vec4 _a0252;
vec4 _c0252;
vec4 _a0254;
vec4 _a0264;
vec4 _c0264;
vec4 _a0266;
vec4 _a0276;
vec4 _c0276;
vec4 _a0278;
vec4 _a0288;
vec4 _c0288;
vec4 _a0290;
vec4 _a0300;
vec4 _c0300;
vec4 _a0302;
vec4 _a0312;
vec4 _c0312;
vec4 _a0314;
vec4 _a0324;
vec4 _c0324;
vec4 _a0326;
vec4 _a0336;
vec4 _c0336;
vec4 _a0338;
vec4 _a0348;
vec4 _c0348;
vec4 _a0350;
vec4 _a0360;
vec4 _c0360;
vec4 _a0362;
vec4 _a0372;
vec4 _c0372;
vec4 _a0374;
vec4 _a0384;
vec4 _c0384;
vec4 _a0386;
vec4 _a0396;
vec4 _c0396;
vec4 _a0398;
vec4 _a0408;
vec4 _c0408;
vec4 _a0410;
vec4 _a0420;
vec4 _c0420;
vec4 _a0422;
vec4 _a0432;
vec4 _c0432;
vec4 _a0434;
uniform float _SFX_SCN;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _E;
    vec4 _D;
    vec4 _D0;
    vec4 _D1;
    vec4 _F;
    vec4 _F0;
    vec4 _F1;
    vec4 _B;
    vec4 _B0;
    vec4 _B1;
    vec4 _H;
    vec4 _H0;
    vec4 _H1;
    bvec4 _Ec;
    bvec4 _Eh;
    bvec4 _Ev;
    bvec4 _Eo;
    bvec4 _Dc;
    bvec4 _Dh;
    bvec4 _Do;
    bvec4 _D0c;
    bvec4 _D0h;
    bvec4 _D1h;
    bvec4 _Fc;
    bvec4 _Fh;
    bvec4 _Fo;
    bvec4 _F0c;
    bvec4 _F0h;
    bvec4 _F1h;
    bvec4 _Bc;
    bvec4 _Bv;
    bvec4 _Bo;
    bvec4 _B0c;
    bvec4 _B0v;
    bvec4 _B1v;
    bvec4 _Hc;
    bvec4 _Hv;
    bvec4 _Ho;
    bvec4 _H0c;
    bvec4 _H0v;
    bvec4 _H1v;
    bool _lvl1x;
    bool _lvl1y;
    bool _lvl1z;
    bool _lvl1w;
    bvec2 _lvl2x;
    bvec2 _lvl2y;
    bvec2 _lvl2z;
    bvec2 _lvl2w;
    bvec2 _lvl3x;
    bvec2 _lvl3y;
    bvec2 _lvl3z;
    bvec2 _lvl3w;
    bvec2 _lvl4x;
    bvec2 _lvl4y;
    bvec2 _lvl4z;
    bvec2 _lvl4w;
    bvec2 _lvl5x;
    bvec2 _lvl5y;
    bvec2 _lvl5z;
    bvec2 _lvl5w;
    bvec2 _lvl6x;
    bvec2 _lvl6y;
    bvec2 _lvl6z;
    bvec2 _lvl6w;
    vec4 _crn;
    vec4 _mid;

    _E = texture2D(_decal1, gl_TexCoord[0].xy);
    _D = texture2D(_decal1, gl_TexCoord[1].xw);
    _D0 = texture2D(_decal1, gl_TexCoord[1].yw);
    _D1 = texture2D(_decal1, gl_TexCoord[1].zw);
    _F = texture2D(_decal1, gl_TexCoord[2].xw);
    _F0 = texture2D(_decal1, gl_TexCoord[2].yw);
    _F1 = texture2D(_decal1, gl_TexCoord[2].zw);
    _B = texture2D(_decal1, gl_TexCoord[3].xy);
    _B0 = texture2D(_decal1, gl_TexCoord[3].xz);
    _B1 = texture2D(_decal1, gl_TexCoord[3].xw);
    _H = texture2D(_decal1, gl_TexCoord[4].xy);
    _H0 = texture2D(_decal1, gl_TexCoord[4].xz);
    _H1 = texture2D(_decal1, gl_TexCoord[4].xw);
    _a0108 = _E*1.50000000E+01 + 5.00000000E-01;
    _a0110 = _a0108/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0110);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0108 = _TMP73*_TMP74;
    _TMP64 = vec4(_a0108.x < 0.00000000E+00 ? (-_c0108).x : _c0108.x, _a0108.y < 0.00000000E+00 ? (-_c0108).y : _c0108.y, _a0108.z < 0.00000000E+00 ? (-_c0108).z : _c0108.z, _a0108.w < 0.00000000E+00 ? (-_c0108).w : _c0108.w);
    _TMP65 = floor(_TMP64);
    _Ec = bvec4(bool(_TMP65.x), bool(_TMP65.y), bool(_TMP65.z), bool(_TMP65.w));
    _a0120 = _E*7.50000000E+00 + 2.50000000E-01;
    _a0122 = _a0120/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0122);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0120 = _TMP73*_TMP74;
    _TMP66 = vec4(_a0120.x < 0.00000000E+00 ? (-_c0120).x : _c0120.x, _a0120.y < 0.00000000E+00 ? (-_c0120).y : _c0120.y, _a0120.z < 0.00000000E+00 ? (-_c0120).z : _c0120.z, _a0120.w < 0.00000000E+00 ? (-_c0120).w : _c0120.w);
    _TMP67 = floor(_TMP66);
    _Eh = bvec4(bool(_TMP67.x), bool(_TMP67.y), bool(_TMP67.z), bool(_TMP67.w));
    _a0132 = _E*3.75000000E+00 + 1.25000000E-01;
    _a0134 = _a0132/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0134);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0132 = _TMP73*_TMP74;
    _TMP68 = vec4(_a0132.x < 0.00000000E+00 ? (-_c0132).x : _c0132.x, _a0132.y < 0.00000000E+00 ? (-_c0132).y : _c0132.y, _a0132.z < 0.00000000E+00 ? (-_c0132).z : _c0132.z, _a0132.w < 0.00000000E+00 ? (-_c0132).w : _c0132.w);
    _TMP69 = floor(_TMP68);
    _Ev = bvec4(bool(_TMP69.x), bool(_TMP69.y), bool(_TMP69.z), bool(_TMP69.w));
    _a0144 = _E*1.87500000E+00 + 6.25000000E-02;
    _a0146 = _a0144/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0146);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0144 = _TMP73*_TMP74;
    _TMP70 = vec4(_a0144.x < 0.00000000E+00 ? (-_c0144).x : _c0144.x, _a0144.y < 0.00000000E+00 ? (-_c0144).y : _c0144.y, _a0144.z < 0.00000000E+00 ? (-_c0144).z : _c0144.z, _a0144.w < 0.00000000E+00 ? (-_c0144).w : _c0144.w);
    _TMP71 = floor(_TMP70);
    _Eo = bvec4(bool(_TMP71.x), bool(_TMP71.y), bool(_TMP71.z), bool(_TMP71.w));
    _a0156 = _D*1.50000000E+01 + 5.00000000E-01;
    _a0158 = _a0156/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0158);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0156 = _TMP73*_TMP74;
    _TMP64 = vec4(_a0156.x < 0.00000000E+00 ? (-_c0156).x : _c0156.x, _a0156.y < 0.00000000E+00 ? (-_c0156).y : _c0156.y, _a0156.z < 0.00000000E+00 ? (-_c0156).z : _c0156.z, _a0156.w < 0.00000000E+00 ? (-_c0156).w : _c0156.w);
    _TMP65 = floor(_TMP64);
    _Dc = bvec4(bool(_TMP65.x), bool(_TMP65.y), bool(_TMP65.z), bool(_TMP65.w));
    _a0168 = _D*7.50000000E+00 + 2.50000000E-01;
    _a0170 = _a0168/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0170);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0168 = _TMP73*_TMP74;
    _TMP66 = vec4(_a0168.x < 0.00000000E+00 ? (-_c0168).x : _c0168.x, _a0168.y < 0.00000000E+00 ? (-_c0168).y : _c0168.y, _a0168.z < 0.00000000E+00 ? (-_c0168).z : _c0168.z, _a0168.w < 0.00000000E+00 ? (-_c0168).w : _c0168.w);
    _TMP67 = floor(_TMP66);
    _Dh = bvec4(bool(_TMP67.x), bool(_TMP67.y), bool(_TMP67.z), bool(_TMP67.w));
    _a0180 = _D*1.87500000E+00 + 6.25000000E-02;
    _a0182 = _a0180/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0182);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0180 = _TMP73*_TMP74;
    _TMP70 = vec4(_a0180.x < 0.00000000E+00 ? (-_c0180).x : _c0180.x, _a0180.y < 0.00000000E+00 ? (-_c0180).y : _c0180.y, _a0180.z < 0.00000000E+00 ? (-_c0180).z : _c0180.z, _a0180.w < 0.00000000E+00 ? (-_c0180).w : _c0180.w);
    _TMP71 = floor(_TMP70);
    _Do = bvec4(bool(_TMP71.x), bool(_TMP71.y), bool(_TMP71.z), bool(_TMP71.w));
    _a0192 = _D0*1.50000000E+01 + 5.00000000E-01;
    _a0194 = _a0192/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0194);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0192 = _TMP73*_TMP74;
    _TMP64 = vec4(_a0192.x < 0.00000000E+00 ? (-_c0192).x : _c0192.x, _a0192.y < 0.00000000E+00 ? (-_c0192).y : _c0192.y, _a0192.z < 0.00000000E+00 ? (-_c0192).z : _c0192.z, _a0192.w < 0.00000000E+00 ? (-_c0192).w : _c0192.w);
    _TMP65 = floor(_TMP64);
    _D0c = bvec4(bool(_TMP65.x), bool(_TMP65.y), bool(_TMP65.z), bool(_TMP65.w));
    _a0204 = _D0*7.50000000E+00 + 2.50000000E-01;
    _a0206 = _a0204/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0206);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0204 = _TMP73*_TMP74;
    _TMP66 = vec4(_a0204.x < 0.00000000E+00 ? (-_c0204).x : _c0204.x, _a0204.y < 0.00000000E+00 ? (-_c0204).y : _c0204.y, _a0204.z < 0.00000000E+00 ? (-_c0204).z : _c0204.z, _a0204.w < 0.00000000E+00 ? (-_c0204).w : _c0204.w);
    _TMP67 = floor(_TMP66);
    _D0h = bvec4(bool(_TMP67.x), bool(_TMP67.y), bool(_TMP67.z), bool(_TMP67.w));
    _a0216 = _D1*7.50000000E+00 + 2.50000000E-01;
    _a0218 = _a0216/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0218);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0216 = _TMP73*_TMP74;
    _TMP66 = vec4(_a0216.x < 0.00000000E+00 ? (-_c0216).x : _c0216.x, _a0216.y < 0.00000000E+00 ? (-_c0216).y : _c0216.y, _a0216.z < 0.00000000E+00 ? (-_c0216).z : _c0216.z, _a0216.w < 0.00000000E+00 ? (-_c0216).w : _c0216.w);
    _TMP67 = floor(_TMP66);
    _D1h = bvec4(bool(_TMP67.x), bool(_TMP67.y), bool(_TMP67.z), bool(_TMP67.w));
    _a0228 = _F*1.50000000E+01 + 5.00000000E-01;
    _a0230 = _a0228/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0230);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0228 = _TMP73*_TMP74;
    _TMP64 = vec4(_a0228.x < 0.00000000E+00 ? (-_c0228).x : _c0228.x, _a0228.y < 0.00000000E+00 ? (-_c0228).y : _c0228.y, _a0228.z < 0.00000000E+00 ? (-_c0228).z : _c0228.z, _a0228.w < 0.00000000E+00 ? (-_c0228).w : _c0228.w);
    _TMP65 = floor(_TMP64);
    _Fc = bvec4(bool(_TMP65.x), bool(_TMP65.y), bool(_TMP65.z), bool(_TMP65.w));
    _a0240 = _F*7.50000000E+00 + 2.50000000E-01;
    _a0242 = _a0240/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0242);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0240 = _TMP73*_TMP74;
    _TMP66 = vec4(_a0240.x < 0.00000000E+00 ? (-_c0240).x : _c0240.x, _a0240.y < 0.00000000E+00 ? (-_c0240).y : _c0240.y, _a0240.z < 0.00000000E+00 ? (-_c0240).z : _c0240.z, _a0240.w < 0.00000000E+00 ? (-_c0240).w : _c0240.w);
    _TMP67 = floor(_TMP66);
    _Fh = bvec4(bool(_TMP67.x), bool(_TMP67.y), bool(_TMP67.z), bool(_TMP67.w));
    _a0252 = _F*1.87500000E+00 + 6.25000000E-02;
    _a0254 = _a0252/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0254);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0252 = _TMP73*_TMP74;
    _TMP70 = vec4(_a0252.x < 0.00000000E+00 ? (-_c0252).x : _c0252.x, _a0252.y < 0.00000000E+00 ? (-_c0252).y : _c0252.y, _a0252.z < 0.00000000E+00 ? (-_c0252).z : _c0252.z, _a0252.w < 0.00000000E+00 ? (-_c0252).w : _c0252.w);
    _TMP71 = floor(_TMP70);
    _Fo = bvec4(bool(_TMP71.x), bool(_TMP71.y), bool(_TMP71.z), bool(_TMP71.w));
    _a0264 = _F0*1.50000000E+01 + 5.00000000E-01;
    _a0266 = _a0264/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0266);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0264 = _TMP73*_TMP74;
    _TMP64 = vec4(_a0264.x < 0.00000000E+00 ? (-_c0264).x : _c0264.x, _a0264.y < 0.00000000E+00 ? (-_c0264).y : _c0264.y, _a0264.z < 0.00000000E+00 ? (-_c0264).z : _c0264.z, _a0264.w < 0.00000000E+00 ? (-_c0264).w : _c0264.w);
    _TMP65 = floor(_TMP64);
    _F0c = bvec4(bool(_TMP65.x), bool(_TMP65.y), bool(_TMP65.z), bool(_TMP65.w));
    _a0276 = _F0*7.50000000E+00 + 2.50000000E-01;
    _a0278 = _a0276/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0278);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0276 = _TMP73*_TMP74;
    _TMP66 = vec4(_a0276.x < 0.00000000E+00 ? (-_c0276).x : _c0276.x, _a0276.y < 0.00000000E+00 ? (-_c0276).y : _c0276.y, _a0276.z < 0.00000000E+00 ? (-_c0276).z : _c0276.z, _a0276.w < 0.00000000E+00 ? (-_c0276).w : _c0276.w);
    _TMP67 = floor(_TMP66);
    _F0h = bvec4(bool(_TMP67.x), bool(_TMP67.y), bool(_TMP67.z), bool(_TMP67.w));
    _a0288 = _F1*7.50000000E+00 + 2.50000000E-01;
    _a0290 = _a0288/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0290);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0288 = _TMP73*_TMP74;
    _TMP66 = vec4(_a0288.x < 0.00000000E+00 ? (-_c0288).x : _c0288.x, _a0288.y < 0.00000000E+00 ? (-_c0288).y : _c0288.y, _a0288.z < 0.00000000E+00 ? (-_c0288).z : _c0288.z, _a0288.w < 0.00000000E+00 ? (-_c0288).w : _c0288.w);
    _TMP67 = floor(_TMP66);
    _F1h = bvec4(bool(_TMP67.x), bool(_TMP67.y), bool(_TMP67.z), bool(_TMP67.w));
    _a0300 = _B*1.50000000E+01 + 5.00000000E-01;
    _a0302 = _a0300/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0302);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0300 = _TMP73*_TMP74;
    _TMP64 = vec4(_a0300.x < 0.00000000E+00 ? (-_c0300).x : _c0300.x, _a0300.y < 0.00000000E+00 ? (-_c0300).y : _c0300.y, _a0300.z < 0.00000000E+00 ? (-_c0300).z : _c0300.z, _a0300.w < 0.00000000E+00 ? (-_c0300).w : _c0300.w);
    _TMP65 = floor(_TMP64);
    _Bc = bvec4(bool(_TMP65.x), bool(_TMP65.y), bool(_TMP65.z), bool(_TMP65.w));
    _a0312 = _B*3.75000000E+00 + 1.25000000E-01;
    _a0314 = _a0312/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0314);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0312 = _TMP73*_TMP74;
    _TMP68 = vec4(_a0312.x < 0.00000000E+00 ? (-_c0312).x : _c0312.x, _a0312.y < 0.00000000E+00 ? (-_c0312).y : _c0312.y, _a0312.z < 0.00000000E+00 ? (-_c0312).z : _c0312.z, _a0312.w < 0.00000000E+00 ? (-_c0312).w : _c0312.w);
    _TMP69 = floor(_TMP68);
    _Bv = bvec4(bool(_TMP69.x), bool(_TMP69.y), bool(_TMP69.z), bool(_TMP69.w));
    _a0324 = _B*1.87500000E+00 + 6.25000000E-02;
    _a0326 = _a0324/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0326);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0324 = _TMP73*_TMP74;
    _TMP70 = vec4(_a0324.x < 0.00000000E+00 ? (-_c0324).x : _c0324.x, _a0324.y < 0.00000000E+00 ? (-_c0324).y : _c0324.y, _a0324.z < 0.00000000E+00 ? (-_c0324).z : _c0324.z, _a0324.w < 0.00000000E+00 ? (-_c0324).w : _c0324.w);
    _TMP71 = floor(_TMP70);
    _Bo = bvec4(bool(_TMP71.x), bool(_TMP71.y), bool(_TMP71.z), bool(_TMP71.w));
    _a0336 = _B0*1.50000000E+01 + 5.00000000E-01;
    _a0338 = _a0336/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0338);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0336 = _TMP73*_TMP74;
    _TMP64 = vec4(_a0336.x < 0.00000000E+00 ? (-_c0336).x : _c0336.x, _a0336.y < 0.00000000E+00 ? (-_c0336).y : _c0336.y, _a0336.z < 0.00000000E+00 ? (-_c0336).z : _c0336.z, _a0336.w < 0.00000000E+00 ? (-_c0336).w : _c0336.w);
    _TMP65 = floor(_TMP64);
    _B0c = bvec4(bool(_TMP65.x), bool(_TMP65.y), bool(_TMP65.z), bool(_TMP65.w));
    _a0348 = _B0*3.75000000E+00 + 1.25000000E-01;
    _a0350 = _a0348/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0350);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0348 = _TMP73*_TMP74;
    _TMP68 = vec4(_a0348.x < 0.00000000E+00 ? (-_c0348).x : _c0348.x, _a0348.y < 0.00000000E+00 ? (-_c0348).y : _c0348.y, _a0348.z < 0.00000000E+00 ? (-_c0348).z : _c0348.z, _a0348.w < 0.00000000E+00 ? (-_c0348).w : _c0348.w);
    _TMP69 = floor(_TMP68);
    _B0v = bvec4(bool(_TMP69.x), bool(_TMP69.y), bool(_TMP69.z), bool(_TMP69.w));
    _a0360 = _B1*3.75000000E+00 + 1.25000000E-01;
    _a0362 = _a0360/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0362);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0360 = _TMP73*_TMP74;
    _TMP68 = vec4(_a0360.x < 0.00000000E+00 ? (-_c0360).x : _c0360.x, _a0360.y < 0.00000000E+00 ? (-_c0360).y : _c0360.y, _a0360.z < 0.00000000E+00 ? (-_c0360).z : _c0360.z, _a0360.w < 0.00000000E+00 ? (-_c0360).w : _c0360.w);
    _TMP69 = floor(_TMP68);
    _B1v = bvec4(bool(_TMP69.x), bool(_TMP69.y), bool(_TMP69.z), bool(_TMP69.w));
    _a0372 = _H*1.50000000E+01 + 5.00000000E-01;
    _a0374 = _a0372/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0374);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0372 = _TMP73*_TMP74;
    _TMP64 = vec4(_a0372.x < 0.00000000E+00 ? (-_c0372).x : _c0372.x, _a0372.y < 0.00000000E+00 ? (-_c0372).y : _c0372.y, _a0372.z < 0.00000000E+00 ? (-_c0372).z : _c0372.z, _a0372.w < 0.00000000E+00 ? (-_c0372).w : _c0372.w);
    _TMP65 = floor(_TMP64);
    _Hc = bvec4(bool(_TMP65.x), bool(_TMP65.y), bool(_TMP65.z), bool(_TMP65.w));
    _a0384 = _H*3.75000000E+00 + 1.25000000E-01;
    _a0386 = _a0384/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0386);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0384 = _TMP73*_TMP74;
    _TMP68 = vec4(_a0384.x < 0.00000000E+00 ? (-_c0384).x : _c0384.x, _a0384.y < 0.00000000E+00 ? (-_c0384).y : _c0384.y, _a0384.z < 0.00000000E+00 ? (-_c0384).z : _c0384.z, _a0384.w < 0.00000000E+00 ? (-_c0384).w : _c0384.w);
    _TMP69 = floor(_TMP68);
    _Hv = bvec4(bool(_TMP69.x), bool(_TMP69.y), bool(_TMP69.z), bool(_TMP69.w));
    _a0396 = _H*1.87500000E+00 + 6.25000000E-02;
    _a0398 = _a0396/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0398);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0396 = _TMP73*_TMP74;
    _TMP70 = vec4(_a0396.x < 0.00000000E+00 ? (-_c0396).x : _c0396.x, _a0396.y < 0.00000000E+00 ? (-_c0396).y : _c0396.y, _a0396.z < 0.00000000E+00 ? (-_c0396).z : _c0396.z, _a0396.w < 0.00000000E+00 ? (-_c0396).w : _c0396.w);
    _TMP71 = floor(_TMP70);
    _Ho = bvec4(bool(_TMP71.x), bool(_TMP71.y), bool(_TMP71.z), bool(_TMP71.w));
    _a0408 = _H0*1.50000000E+01 + 5.00000000E-01;
    _a0410 = _a0408/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0410);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0408 = _TMP73*_TMP74;
    _TMP64 = vec4(_a0408.x < 0.00000000E+00 ? (-_c0408).x : _c0408.x, _a0408.y < 0.00000000E+00 ? (-_c0408).y : _c0408.y, _a0408.z < 0.00000000E+00 ? (-_c0408).z : _c0408.z, _a0408.w < 0.00000000E+00 ? (-_c0408).w : _c0408.w);
    _TMP65 = floor(_TMP64);
    _H0c = bvec4(bool(_TMP65.x), bool(_TMP65.y), bool(_TMP65.z), bool(_TMP65.w));
    _a0420 = _H0*3.75000000E+00 + 1.25000000E-01;
    _a0422 = _a0420/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0422);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0420 = _TMP73*_TMP74;
    _TMP68 = vec4(_a0420.x < 0.00000000E+00 ? (-_c0420).x : _c0420.x, _a0420.y < 0.00000000E+00 ? (-_c0420).y : _c0420.y, _a0420.z < 0.00000000E+00 ? (-_c0420).z : _c0420.z, _a0420.w < 0.00000000E+00 ? (-_c0420).w : _c0420.w);
    _TMP69 = floor(_TMP68);
    _H0v = bvec4(bool(_TMP69.x), bool(_TMP69.y), bool(_TMP69.z), bool(_TMP69.w));
    _a0432 = _H1*3.75000000E+00 + 1.25000000E-01;
    _a0434 = _a0432/vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00);
    _TMP72 = abs(_a0434);
    _TMP73 = fract(_TMP72);
    _TMP74 = abs(vec4( 2.00000000E+00, 2.00000000E+00, 2.00000000E+00, 2.00000000E+00));
    _c0432 = _TMP73*_TMP74;
    _TMP68 = vec4(_a0432.x < 0.00000000E+00 ? (-_c0432).x : _c0432.x, _a0432.y < 0.00000000E+00 ? (-_c0432).y : _c0432.y, _a0432.z < 0.00000000E+00 ? (-_c0432).z : _c0432.z, _a0432.w < 0.00000000E+00 ? (-_c0432).w : _c0432.w);
    _TMP69 = floor(_TMP68);
    _H1v = bvec4(bool(_TMP69.x), bool(_TMP69.y), bool(_TMP69.z), bool(_TMP69.w));
    _lvl1x = _Ec.x && (_Dc.z || _Bc.z || bool(_SFX_SCN));
    _lvl1y = _Ec.y && (_Fc.w || _Bc.w || bool(_SFX_SCN));
    _lvl1z = _Ec.z && (_Fc.x || _Hc.x || bool(_SFX_SCN));
    _lvl1w = _Ec.w && (_Dc.y || _Hc.y || bool(_SFX_SCN));
    _lvl2x = bvec2(_Ec.x && _Eh.y && _Dc.z, _Ec.y && _Eh.x && _Fc.w);
    _lvl2y = bvec2(_Ec.y && _Ev.z && _Bc.w, _Ec.z && _Ev.y && _Hc.x);
    _lvl2z = bvec2(_Ec.w && _Eh.z && _Dc.y, _Ec.z && _Eh.w && _Fc.x);
    _lvl2w = bvec2(_Ec.x && _Ev.w && _Bc.z, _Ec.w && _Ev.x && _Hc.y);
    _lvl3x = bvec2(_lvl2x.y && _Dh.y && _Dh.x && _Fh.z, _lvl2w.y && _Bv.w && _Bv.x && _Hv.z);
    _lvl3y = bvec2(_lvl2x.x && _Fh.x && _Fh.y && _Dh.w, _lvl2y.y && _Bv.z && _Bv.y && _Hv.w);
    _lvl3z = bvec2(_lvl2z.x && _Fh.w && _Fh.z && _Dh.x, _lvl2y.x && _Hv.y && _Hv.z && _Bv.x);
    _lvl3w = bvec2(_lvl2z.y && _Dh.z && _Dh.w && _Fh.y, _lvl2w.x && _Hv.x && _Hv.w && _Bv.y);
    _lvl4x = bvec2(_Dc.x && _Dh.y && _Eh.x && _Eh.y && _Fh.x && _Fh.y && _D0c.z && _D0h.w, _Bc.x && _Bv.w && _Ev.x && _Ev.w && _Hv.x && _Hv.w && _B0c.z && _B0v.y);
    _lvl4y = bvec2(_Fc.y && _Fh.x && _Eh.y && _Eh.x && _Dh.y && _Dh.x && _F0c.w && _F0h.z, _Bc.y && _Bv.z && _Ev.y && _Ev.z && _Hv.y && _Hv.z && _B0c.w && _B0v.x);
    _lvl4z = bvec2(_Fc.z && _Fh.w && _Eh.z && _Eh.w && _Dh.z && _Dh.w && _F0c.x && _F0h.y, _Hc.z && _Hv.y && _Ev.z && _Ev.y && _Bv.z && _Bv.y && _H0c.x && _H0v.w);
    _lvl4w = bvec2(_Dc.w && _Dh.z && _Eh.w && _Eh.z && _Fh.w && _Fh.z && _D0c.y && _D0h.x, _Hc.w && _Hv.x && _Ev.w && _Ev.x && _Bv.w && _Bv.x && _H0c.y && _H0v.z);
    _lvl5x = bvec2(_lvl4x.x && _F0h.x && _F0h.y && _D1h.z && _D1h.w, _lvl4y.x && _D0h.y && _D0h.x && _F1h.w && _F1h.z);
    _lvl5y = bvec2(_lvl4y.y && _H0v.y && _H0v.z && _B1v.w && _B1v.x, _lvl4z.y && _B0v.z && _B0v.y && _H1v.x && _H1v.w);
    _lvl5z = bvec2(_lvl4w.x && _F0h.w && _F0h.z && _D1h.y && _D1h.x, _lvl4z.x && _D0h.z && _D0h.w && _F1h.x && _F1h.y);
    _lvl5w = bvec2(_lvl4x.y && _H0v.x && _H0v.w && _B1v.z && _B1v.y, _lvl4w.y && _B0v.w && _B0v.x && _H1v.y && _H1v.z);
    _lvl6x = bvec2(_lvl5x.y && _D1h.y && _D1h.x, _lvl5w.y && _B1v.w && _B1v.x);
    _lvl6y = bvec2(_lvl5x.x && _F1h.x && _F1h.y, _lvl5y.y && _B1v.z && _B1v.y);
    _lvl6z = bvec2(_lvl5z.x && _F1h.w && _F1h.z, _lvl5y.x && _H1v.y && _H1v.z);
    _lvl6w = bvec2(_lvl5z.y && _D1h.z && _D1h.w, _lvl5w.x && _H1v.x && _H1v.w);
    if (_lvl1x && _Eo.x || _lvl3x.x && _Eo.y || _lvl4x.x && _Do.x || _lvl6x.x && _Fo.y) { // if begin
        _TMP0 = 5;
    } else {
        if (_lvl1x || _lvl3x.y && !_Eo.w || _lvl4x.y && !_Bo.x || _lvl6x.y && !_Ho.w) { // if begin
            _TMP1 = 1;
        } else {
            if (_lvl3x.x) { // if begin
                _TMP2 = 3;
            } else {
                if (_lvl3x.y) { // if begin
                    _TMP3 = 7;
                } else {
                    if (_lvl4x.x) { // if begin
                        _TMP4 = 2;
                    } else {
                        if (_lvl4x.y) { // if begin
                            _TMP5 = 6;
                        } else {
                            if (_lvl6x.x) { // if begin
                                _TMP6 = 4;
                            } else {
                                if (_lvl6x.y) { // if begin
                                    _TMP7 = 8;
                                } else {
                                    _TMP7 = 0;
                                } // end if
                                _TMP6 = _TMP7;
                            } // end if
                            _TMP5 = _TMP6;
                        } // end if
                        _TMP4 = _TMP5;
                    } // end if
                    _TMP3 = _TMP4;
                } // end if
                _TMP2 = _TMP3;
            } // end if
            _TMP1 = _TMP2;
        } // end if
        _TMP0 = _TMP1;
    } // end if
    _crn.x = float(_TMP0);
    if (_lvl1y && _Eo.y || _lvl3y.x && _Eo.x || _lvl4y.x && _Fo.y || _lvl6y.x && _Do.x) { // if begin
        _TMP8 = 5;
    } else {
        if (_lvl1y || _lvl3y.y && !_Eo.z || _lvl4y.y && !_Bo.y || _lvl6y.y && !_Ho.z) { // if begin
            _TMP9 = 3;
        } else {
            if (_lvl3y.x) { // if begin
                _TMP10 = 1;
            } else {
                if (_lvl3y.y) { // if begin
                    _TMP11 = 7;
                } else {
                    if (_lvl4y.x) { // if begin
                        _TMP12 = 4;
                    } else {
                        if (_lvl4y.y) { // if begin
                            _TMP13 = 6;
                        } else {
                            if (_lvl6y.x) { // if begin
                                _TMP14 = 2;
                            } else {
                                if (_lvl6y.y) { // if begin
                                    _TMP15 = 8;
                                } else {
                                    _TMP15 = 0;
                                } // end if
                                _TMP14 = _TMP15;
                            } // end if
                            _TMP13 = _TMP14;
                        } // end if
                        _TMP12 = _TMP13;
                    } // end if
                    _TMP11 = _TMP12;
                } // end if
                _TMP10 = _TMP11;
            } // end if
            _TMP9 = _TMP10;
        } // end if
        _TMP8 = _TMP9;
    } // end if
    _crn.y = float(_TMP8);
    if (_lvl1z && _Eo.z || _lvl3z.x && _Eo.w || _lvl4z.x && _Fo.z || _lvl6z.x && _Do.w) { // if begin
        _TMP16 = 7;
    } else {
        if (_lvl1z || _lvl3z.y && !_Eo.y || _lvl4z.y && !_Ho.z || _lvl6z.y && !_Bo.y) { // if begin
            _TMP17 = 3;
        } else {
            if (_lvl3z.x) { // if begin
                _TMP18 = 1;
            } else {
                if (_lvl3z.y) { // if begin
                    _TMP19 = 5;
                } else {
                    if (_lvl4z.x) { // if begin
                        _TMP20 = 4;
                    } else {
                        if (_lvl4z.y) { // if begin
                            _TMP21 = 8;
                        } else {
                            if (_lvl6z.x) { // if begin
                                _TMP22 = 2;
                            } else {
                                if (_lvl6z.y) { // if begin
                                    _TMP23 = 6;
                                } else {
                                    _TMP23 = 0;
                                } // end if
                                _TMP22 = _TMP23;
                            } // end if
                            _TMP21 = _TMP22;
                        } // end if
                        _TMP20 = _TMP21;
                    } // end if
                    _TMP19 = _TMP20;
                } // end if
                _TMP18 = _TMP19;
            } // end if
            _TMP17 = _TMP18;
        } // end if
        _TMP16 = _TMP17;
    } // end if
    _crn.z = float(_TMP16);
    if (_lvl1w && _Eo.w || _lvl3w.x && _Eo.z || _lvl4w.x && _Do.w || _lvl6w.x && _Fo.z) { // if begin
        _TMP24 = 7;
    } else {
        if (_lvl1w || _lvl3w.y && !_Eo.x || _lvl4w.y && !_Ho.w || _lvl6w.y && !_Bo.x) { // if begin
            _TMP25 = 1;
        } else {
            if (_lvl3w.x) { // if begin
                _TMP26 = 3;
            } else {
                if (_lvl3w.y) { // if begin
                    _TMP27 = 5;
                } else {
                    if (_lvl4w.x) { // if begin
                        _TMP28 = 2;
                    } else {
                        if (_lvl4w.y) { // if begin
                            _TMP29 = 8;
                        } else {
                            if (_lvl6w.x) { // if begin
                                _TMP30 = 4;
                            } else {
                                if (_lvl6w.y) { // if begin
                                    _TMP31 = 6;
                                } else {
                                    _TMP31 = 0;
                                } // end if
                                _TMP30 = _TMP31;
                            } // end if
                            _TMP29 = _TMP30;
                        } // end if
                        _TMP28 = _TMP29;
                    } // end if
                    _TMP27 = _TMP28;
                } // end if
                _TMP26 = _TMP27;
            } // end if
            _TMP25 = _TMP26;
        } // end if
        _TMP24 = _TMP25;
    } // end if
    _crn.w = float(_TMP24);
    if (_lvl2x.x && _Eo.x || _lvl2x.y && _Eo.y || _lvl5x.x && _Do.x || _lvl5x.y && _Fo.y) { // if begin
        _TMP32 = 5;
    } else {
        if (_lvl2x.x) { // if begin
            _TMP33 = 1;
        } else {
            if (_lvl2x.y) { // if begin
                _TMP34 = 3;
            } else {
                if (_lvl5x.x) { // if begin
                    _TMP35 = 2;
                } else {
                    if (_lvl5x.y) { // if begin
                        _TMP36 = 4;
                    } else {
                        if (_Ec.x && _Dc.z && _Ec.y && _Fc.w) { // if begin
                            if (_Eo.x) { // if begin
                                if (_Eo.y) { // if begin
                                    _TMP39 = 5;
                                } else {
                                    _TMP39 = 3;
                                } // end if
                                _TMP38 = _TMP39;
                            } else {
                                _TMP38 = 1;
                            } // end if
                            _TMP37 = _TMP38;
                        } else {
                            _TMP37 = 0;
                        } // end if
                        _TMP36 = _TMP37;
                    } // end if
                    _TMP35 = _TMP36;
                } // end if
                _TMP34 = _TMP35;
            } // end if
            _TMP33 = _TMP34;
        } // end if
        _TMP32 = _TMP33;
    } // end if
    _mid.x = float(_TMP32);
    if (_lvl2y.x && !_Eo.y || _lvl2y.y && !_Eo.z || _lvl5y.x && !_Bo.y || _lvl5y.y && !_Ho.z) { // if begin
        _TMP40 = 3;
    } else {
        if (_lvl2y.x) { // if begin
            _TMP41 = 5;
        } else {
            if (_lvl2y.y) { // if begin
                _TMP42 = 7;
            } else {
                if (_lvl5y.x) { // if begin
                    _TMP43 = 6;
                } else {
                    if (_lvl5y.y) { // if begin
                        _TMP44 = 8;
                    } else {
                        if (_Ec.y && _Bc.w && _Ec.z && _Hc.x) { // if begin
                            if (!_Eo.y) { // if begin
                                if (!_Eo.z) { // if begin
                                    _TMP47 = 3;
                                } else {
                                    _TMP47 = 7;
                                } // end if
                                _TMP46 = _TMP47;
                            } else {
                                _TMP46 = 5;
                            } // end if
                            _TMP45 = _TMP46;
                        } else {
                            _TMP45 = 0;
                        } // end if
                        _TMP44 = _TMP45;
                    } // end if
                    _TMP43 = _TMP44;
                } // end if
                _TMP42 = _TMP43;
            } // end if
            _TMP41 = _TMP42;
        } // end if
        _TMP40 = _TMP41;
    } // end if
    _mid.y = float(_TMP40);
    if (_lvl2z.x && _Eo.w || _lvl2z.y && _Eo.z || _lvl5z.x && _Do.w || _lvl5z.y && _Fo.z) { // if begin
        _TMP48 = 7;
    } else {
        if (_lvl2z.x) { // if begin
            _TMP49 = 1;
        } else {
            if (_lvl2z.y) { // if begin
                _TMP50 = 3;
            } else {
                if (_lvl5z.x) { // if begin
                    _TMP51 = 2;
                } else {
                    if (_lvl5z.y) { // if begin
                        _TMP52 = 4;
                    } else {
                        if (_Ec.z && _Fc.x && _Ec.w && _Dc.y) { // if begin
                            if (_Eo.z) { // if begin
                                if (_Eo.w) { // if begin
                                    _TMP55 = 7;
                                } else {
                                    _TMP55 = 1;
                                } // end if
                                _TMP54 = _TMP55;
                            } else {
                                _TMP54 = 3;
                            } // end if
                            _TMP53 = _TMP54;
                        } else {
                            _TMP53 = 0;
                        } // end if
                        _TMP52 = _TMP53;
                    } // end if
                    _TMP51 = _TMP52;
                } // end if
                _TMP50 = _TMP51;
            } // end if
            _TMP49 = _TMP50;
        } // end if
        _TMP48 = _TMP49;
    } // end if
    _mid.z = float(_TMP48);
    if (_lvl2w.x && !_Eo.x || _lvl2w.y && !_Eo.w || _lvl5w.x && !_Bo.x || _lvl5w.y && !_Ho.w) { // if begin
        _TMP56 = 1;
    } else {
        if (_lvl2w.x) { // if begin
            _TMP57 = 5;
        } else {
            if (_lvl2w.y) { // if begin
                _TMP58 = 7;
            } else {
                if (_lvl5w.x) { // if begin
                    _TMP59 = 6;
                } else {
                    if (_lvl5w.y) { // if begin
                        _TMP60 = 8;
                    } else {
                        if (_Ec.w && _Hc.y && _Ec.x && _Bc.z) { // if begin
                            if (!_Eo.w) { // if begin
                                if (!_Eo.x) { // if begin
                                    _TMP63 = 1;
                                } else {
                                    _TMP63 = 5;
                                } // end if
                                _TMP62 = _TMP63;
                            } else {
                                _TMP62 = 7;
                            } // end if
                            _TMP61 = _TMP62;
                        } else {
                            _TMP61 = 0;
                        } // end if
                        _TMP60 = _TMP61;
                    } // end if
                    _TMP59 = _TMP60;
                } // end if
                _TMP58 = _TMP59;
            } // end if
            _TMP57 = _TMP58;
        } // end if
        _TMP56 = _TMP57;
    } // end if
    _mid.w = float(_TMP56);
    _ret_0 = (_crn + 9.00000000E+00*_mid)/8.00000000E+01;
    gl_FragColor = _ret_0;
    return;
} // main end
