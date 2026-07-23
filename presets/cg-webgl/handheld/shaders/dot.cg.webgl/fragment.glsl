// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/dot.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 :  : 0 : 0
//var float4 VOUT.c00_10 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.c20_01 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.c21_02 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VOUT.c12_22 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float2 VOUT.c11 : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float2 VOUT.pixel_no : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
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
    vec2 _texCoord;
    vec4 _c00_101;
    vec4 _c20_011;
    vec4 _c21_021;
    vec4 _c12_221;
    vec2 _c111;
    vec2 _pixel_no2;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP16;
vec4 _TMP15;
vec2 _TMP17;
float _TMP20;
float _TMP21;
vec3 _TMP14;
vec4 _TMP13;
vec3 _TMP12;
vec4 _TMP11;
vec3 _TMP10;
vec4 _TMP9;
vec3 _TMP8;
vec4 _TMP7;
vec3 _TMP6;
vec4 _TMP5;
vec3 _TMP4;
vec4 _TMP3;
vec3 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
vec3 _mid_color0031;
vec3 _color0031;
vec3 _out_color0031;
float _TMP38;
vec2 _delta0039;
float _TMP46;
float _bright0047;
float _TMP52;
float _x0053;
float _TMP62;
vec2 _delta0063;
float _TMP70;
float _bright0071;
float _TMP76;
float _x0077;
float _TMP86;
vec2 _delta0087;
float _TMP94;
float _bright0095;
float _TMP100;
float _x0101;
float _TMP110;
vec2 _delta0111;
float _TMP118;
float _bright0119;
float _TMP124;
float _x0125;
float _TMP134;
vec2 _delta0135;
float _TMP142;
float _bright0143;
float _TMP148;
float _x0149;
float _TMP158;
vec2 _delta0159;
float _TMP166;
float _bright0167;
float _TMP172;
float _x0173;
float _TMP182;
vec2 _delta0183;
float _TMP190;
float _bright0191;
float _TMP196;
float _x0197;
float _TMP206;
vec2 _delta0207;
float _TMP214;
float _bright0215;
float _TMP220;
float _x0221;
float _TMP230;
vec2 _delta0231;
float _TMP238;
float _bright0239;
float _TMP244;
float _x0245;
vec3 _a0249;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[5].xy);
    _TMP17 = fract(gl_TexCoord[6].xy);
    _delta0039 = _TMP17 - vec2( 5.00000000E-01, 5.00000000E-01);
    _TMP20 = dot(_delta0039, _delta0039);
    _TMP21 = inversesqrt(_TMP20);
    _TMP38 = 1.00000000E+00/_TMP21;
    _bright0047 = dot(_TMP0.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _TMP46 = 1.04999995E+00 + _bright0047*-9.99999642E-02;
    _x0053 = -2.40000010E+00*_TMP38*_TMP46;
    _TMP52 = pow(2.71828198E+00, _x0053);
    _mid_color0031 = _TMP0.xyz*_TMP52;
    _TMP1 = texture2D(_decal, gl_TexCoord[1].xy);
    _TMP17 = fract(gl_TexCoord[6].xy);
    _delta0063 = _TMP17 - vec2( -5.00000000E-01, -5.00000000E-01);
    _TMP20 = dot(_delta0063, _delta0063);
    _TMP21 = inversesqrt(_TMP20);
    _TMP62 = 1.00000000E+00/_TMP21;
    _bright0071 = dot(_TMP1.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _TMP70 = 1.04999995E+00 + _bright0071*-9.99999642E-02;
    _x0077 = -2.40000010E+00*_TMP62*_TMP70;
    _TMP76 = pow(2.71828198E+00, _x0077);
    _TMP2 = _TMP1.xyz*_TMP76;
    _TMP3 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP17 = fract(gl_TexCoord[6].xy);
    _delta0087 = _TMP17 - vec2( 5.00000000E-01, -5.00000000E-01);
    _TMP20 = dot(_delta0087, _delta0087);
    _TMP21 = inversesqrt(_TMP20);
    _TMP86 = 1.00000000E+00/_TMP21;
    _bright0095 = dot(_TMP3.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _TMP94 = 1.04999995E+00 + _bright0095*-9.99999642E-02;
    _x0101 = -2.40000010E+00*_TMP86*_TMP94;
    _TMP100 = pow(2.71828198E+00, _x0101);
    _TMP4 = _TMP3.xyz*_TMP100;
    _color0031 = _TMP2 + _TMP4;
    _TMP5 = texture2D(_decal, gl_TexCoord[2].xy);
    _TMP17 = fract(gl_TexCoord[6].xy);
    _delta0111 = _TMP17 - vec2( 1.50000000E+00, -5.00000000E-01);
    _TMP20 = dot(_delta0111, _delta0111);
    _TMP21 = inversesqrt(_TMP20);
    _TMP110 = 1.00000000E+00/_TMP21;
    _bright0119 = dot(_TMP5.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _TMP118 = 1.04999995E+00 + _bright0119*-9.99999642E-02;
    _x0125 = -2.40000010E+00*_TMP110*_TMP118;
    _TMP124 = pow(2.71828198E+00, _x0125);
    _TMP6 = _TMP5.xyz*_TMP124;
    _color0031 = _color0031 + _TMP6;
    _TMP7 = texture2D(_decal, gl_TexCoord[2].zw);
    _TMP17 = fract(gl_TexCoord[6].xy);
    _delta0135 = _TMP17 - vec2( -5.00000000E-01, 5.00000000E-01);
    _TMP20 = dot(_delta0135, _delta0135);
    _TMP21 = inversesqrt(_TMP20);
    _TMP134 = 1.00000000E+00/_TMP21;
    _bright0143 = dot(_TMP7.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _TMP142 = 1.04999995E+00 + _bright0143*-9.99999642E-02;
    _x0149 = -2.40000010E+00*_TMP134*_TMP142;
    _TMP148 = pow(2.71828198E+00, _x0149);
    _TMP8 = _TMP7.xyz*_TMP148;
    _color0031 = _color0031 + _TMP8;
    _color0031 = _color0031 + _mid_color0031;
    _TMP9 = texture2D(_decal, gl_TexCoord[3].xy);
    _TMP17 = fract(gl_TexCoord[6].xy);
    _delta0159 = _TMP17 - vec2( 1.50000000E+00, 5.00000000E-01);
    _TMP20 = dot(_delta0159, _delta0159);
    _TMP21 = inversesqrt(_TMP20);
    _TMP158 = 1.00000000E+00/_TMP21;
    _bright0167 = dot(_TMP9.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _TMP166 = 1.04999995E+00 + _bright0167*-9.99999642E-02;
    _x0173 = -2.40000010E+00*_TMP158*_TMP166;
    _TMP172 = pow(2.71828198E+00, _x0173);
    _TMP10 = _TMP9.xyz*_TMP172;
    _color0031 = _color0031 + _TMP10;
    _TMP11 = texture2D(_decal, gl_TexCoord[3].zw);
    _TMP17 = fract(gl_TexCoord[6].xy);
    _delta0183 = _TMP17 - vec2( -5.00000000E-01, 1.50000000E+00);
    _TMP20 = dot(_delta0183, _delta0183);
    _TMP21 = inversesqrt(_TMP20);
    _TMP182 = 1.00000000E+00/_TMP21;
    _bright0191 = dot(_TMP11.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _TMP190 = 1.04999995E+00 + _bright0191*-9.99999642E-02;
    _x0197 = -2.40000010E+00*_TMP182*_TMP190;
    _TMP196 = pow(2.71828198E+00, _x0197);
    _TMP12 = _TMP11.xyz*_TMP196;
    _color0031 = _color0031 + _TMP12;
    _TMP13 = texture2D(_decal, gl_TexCoord[4].xy);
    _TMP17 = fract(gl_TexCoord[6].xy);
    _delta0207 = _TMP17 - vec2( 5.00000000E-01, 1.50000000E+00);
    _TMP20 = dot(_delta0207, _delta0207);
    _TMP21 = inversesqrt(_TMP20);
    _TMP206 = 1.00000000E+00/_TMP21;
    _bright0215 = dot(_TMP13.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _TMP214 = 1.04999995E+00 + _bright0215*-9.99999642E-02;
    _x0221 = -2.40000010E+00*_TMP206*_TMP214;
    _TMP220 = pow(2.71828198E+00, _x0221);
    _TMP14 = _TMP13.xyz*_TMP220;
    _color0031 = _color0031 + _TMP14;
    _TMP15 = texture2D(_decal, gl_TexCoord[4].zw);
    _TMP17 = fract(gl_TexCoord[6].xy);
    _delta0231 = _TMP17 - vec2( 1.50000000E+00, 1.50000000E+00);
    _TMP20 = dot(_delta0231, _delta0231);
    _TMP21 = inversesqrt(_TMP20);
    _TMP230 = 1.00000000E+00/_TMP21;
    _bright0239 = dot(_TMP15.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _TMP238 = 1.04999995E+00 + _bright0239*-9.99999642E-02;
    _x0245 = -2.40000010E+00*_TMP230*_TMP238;
    _TMP244 = pow(2.71828198E+00, _x0245);
    _TMP16 = _TMP15.xyz*_TMP244;
    _color0031 = _color0031 + _TMP16;
    _a0249 = 1.20000005E+00*_mid_color0031;
    _out_color0031 = _a0249 + 6.49999976E-01*(_color0031 - _a0249);
    _ret_0 = vec4(_out_color0031.x, _out_color0031.y, _out_color0031.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
