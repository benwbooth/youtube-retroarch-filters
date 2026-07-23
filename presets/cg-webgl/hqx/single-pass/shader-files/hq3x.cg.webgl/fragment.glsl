// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/hqx/single-pass/shader-files -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: hqx/single-pass/shader-files/hq3x.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic LUT : TEXUNIT1
//semantic modelViewProj
//semantic trY
//semantic trU
//semantic trV
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var sampler2D LUT : TEXUNIT1 : _LUT 1 : -1 : 1
//var float trY :  : _trY : -1 : 1
//var float trU :  : _trU : -1 : 1
//var float trV :  : _trV : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float2 VOUT.ps : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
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
    vec2 _texCoord1;
    vec4 _t11;
    vec4 _t21;
    vec4 _t31;
    vec2 _ps1;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP44;
vec4 _TMP40;
float _TMP39;
float _TMP37;
vec2 _TMP38;
float _TMP36;
float _TMP35;
float _TMP34;
float _TMP43;
bool _TMP33;
bool _TMP32;
bool _TMP31;
bool _TMP30;
vec3 _TMP42;
bool _TMP29;
bool _TMP28;
bool _TMP27;
bool _TMP26;
bool _TMP25;
bool _TMP24;
bool _TMP23;
bool _TMP22;
vec4 _TMP20;
vec4 _TMP18;
vec4 _TMP16;
vec4 _TMP14;
vec4 _TMP11;
vec4 _TMP9;
vec4 _TMP7;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec2 _TMP0;
uniform input _IN1;
vec2 _fp0067;
vec2 _quad0067;
vec3 _w10067;
vec3 _w20067;
vec3 _w30067;
vec3 _w40067;
vec3 _w50067;
vec3 _w60067;
vec3 _w70067;
vec3 _w80067;
vec3 _w90067;
bvec3 _TMP540067[3];
bvec4 _cross0067;
vec2 _index0067;
vec4 _weights0067;
float _sum0067;
vec2 _x0069;
vec2 _val0071;
vec2 _a0071;
vec2 _c0075;
vec2 _c0077;
vec2 _c0079;
vec3 _r0083;
vec3 _v0083;
vec3 _r0093;
vec3 _v0093;
vec3 _r0103;
vec3 _v0103;
vec3 _r0113;
vec3 _v0113;
vec3 _r0121;
vec3 _v0121;
vec3 _r0131;
vec3 _v0131;
vec3 _r0141;
vec3 _v0141;
vec3 _r0151;
vec3 _v0151;
vec3 _r0161;
vec3 _v0161;
bvec3 _res0169;
vec3 _a0171;
bvec3 _res0173;
vec3 _a0175;
bvec3 _res0177;
vec3 _a0179;
bvec3 _res0181;
vec3 _a0183;
bvec3 _res0185;
vec3 _a0187;
bvec3 _res0189;
vec3 _a0191;
bvec3 _res0193;
vec3 _a0195;
bvec3 _res0197;
vec3 _a0199;
bvec3 _res0201;
vec3 _a0203;
bvec3 _res0205;
vec3 _a0207;
bvec3 _res0209;
vec3 _a0211;
bvec3 _res0213;
vec3 _a0215;
vec3 _a0217;
vec3 _a0219;
vec3 _a0221;
vec4 _a0223;
vec2 _x0225;
vec2 _c0229;
vec3 _r0235;
vec4 _v0235;
uniform sampler2D _decal;
uniform sampler2D _LUT;
uniform float _trY;
uniform float _trU;
uniform float _trV;
vec3 _yuv_threshold;

 // main procedure, the original name was main_fragment
void main()
{


    _yuv_threshold = vec3(float((_trY/2.55000000E+02)), float((_trU/2.55000000E+02)), float((_trV/2.55000000E+02)));
    _x0069 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _fp0067 = fract(_x0069);
    _a0071 = -5.00000000E-01 + _fp0067;
    _val0071 = vec2(float((_a0071.x > 0.00000000E+00)), float((_a0071.y > 0.00000000E+00)));
    _TMP0 = _val0071 - vec2(float((_a0071.x < 0.00000000E+00)), float((_a0071.y < 0.00000000E+00)));
    _quad0067 = vec2(float(_TMP0.x), float(_TMP0.y));
    _TMP1 = texture2D(_decal, gl_TexCoord[0].xy);
    _c0075 = gl_TexCoord[0].xy + vec2(gl_TexCoord[4].x, gl_TexCoord[4].y)*vec2(float(_quad0067.x), float(_quad0067.y));
    _TMP2 = texture2D(_decal, _c0075);
    _c0077 = gl_TexCoord[0].xy + vec2(gl_TexCoord[4].x, 0.00000000E+00)*vec2(float(_quad0067.x), float(_quad0067.y));
    _TMP3 = texture2D(_decal, _c0077);
    _c0079 = gl_TexCoord[0].xy + vec2(0.00000000E+00, gl_TexCoord[4].y)*vec2(float(_quad0067.x), float(_quad0067.y));
    _TMP4 = texture2D(_decal, _c0079);
    _TMP5 = texture2D(_decal, gl_TexCoord[1].xw);
    _v0083 = vec3(float(_TMP5.x), float(_TMP5.y), float(_TMP5.z));
    _TMP43 = dot(vec3( 2.99072266E-01, 5.86914062E-01, 1.14013672E-01), vec3(float(_v0083.x), float(_v0083.y), float(_v0083.z)));
    _r0083.x = float(_TMP43);
    _TMP43 = dot(vec3( -1.68945312E-01, -3.31054688E-01, 5.00000000E-01), vec3(float(_v0083.x), float(_v0083.y), float(_v0083.z)));
    _r0083.y = float(_TMP43);
    _TMP43 = dot(vec3( 5.00000000E-01, -4.18945312E-01, -8.09936523E-02), vec3(float(_v0083.x), float(_v0083.y), float(_v0083.z)));
    _r0083.z = float(_TMP43);
    _w10067 = vec3(float(_r0083.x), float(_r0083.y), float(_r0083.z));
    _TMP7 = texture2D(_decal, gl_TexCoord[1].yw);
    _v0093 = vec3(float(_TMP7.x), float(_TMP7.y), float(_TMP7.z));
    _TMP43 = dot(vec3( 2.99072266E-01, 5.86914062E-01, 1.14013672E-01), vec3(float(_v0093.x), float(_v0093.y), float(_v0093.z)));
    _r0093.x = float(_TMP43);
    _TMP43 = dot(vec3( -1.68945312E-01, -3.31054688E-01, 5.00000000E-01), vec3(float(_v0093.x), float(_v0093.y), float(_v0093.z)));
    _r0093.y = float(_TMP43);
    _TMP43 = dot(vec3( 5.00000000E-01, -4.18945312E-01, -8.09936523E-02), vec3(float(_v0093.x), float(_v0093.y), float(_v0093.z)));
    _r0093.z = float(_TMP43);
    _w20067 = vec3(float(_r0093.x), float(_r0093.y), float(_r0093.z));
    _TMP9 = texture2D(_decal, gl_TexCoord[1].zw);
    _v0103 = vec3(float(_TMP9.x), float(_TMP9.y), float(_TMP9.z));
    _TMP43 = dot(vec3( 2.99072266E-01, 5.86914062E-01, 1.14013672E-01), vec3(float(_v0103.x), float(_v0103.y), float(_v0103.z)));
    _r0103.x = float(_TMP43);
    _TMP43 = dot(vec3( -1.68945312E-01, -3.31054688E-01, 5.00000000E-01), vec3(float(_v0103.x), float(_v0103.y), float(_v0103.z)));
    _r0103.y = float(_TMP43);
    _TMP43 = dot(vec3( 5.00000000E-01, -4.18945312E-01, -8.09936523E-02), vec3(float(_v0103.x), float(_v0103.y), float(_v0103.z)));
    _r0103.z = float(_TMP43);
    _w30067 = vec3(float(_r0103.x), float(_r0103.y), float(_r0103.z));
    _TMP11 = texture2D(_decal, gl_TexCoord[2].xw);
    _v0113 = vec3(float(_TMP11.x), float(_TMP11.y), float(_TMP11.z));
    _TMP43 = dot(vec3( 2.99072266E-01, 5.86914062E-01, 1.14013672E-01), vec3(float(_v0113.x), float(_v0113.y), float(_v0113.z)));
    _r0113.x = float(_TMP43);
    _TMP43 = dot(vec3( -1.68945312E-01, -3.31054688E-01, 5.00000000E-01), vec3(float(_v0113.x), float(_v0113.y), float(_v0113.z)));
    _r0113.y = float(_TMP43);
    _TMP43 = dot(vec3( 5.00000000E-01, -4.18945312E-01, -8.09936523E-02), vec3(float(_v0113.x), float(_v0113.y), float(_v0113.z)));
    _r0113.z = float(_TMP43);
    _w40067 = vec3(float(_r0113.x), float(_r0113.y), float(_r0113.z));
    _v0121 = vec3(float(_TMP1.x), float(_TMP1.y), float(_TMP1.z));
    _TMP43 = dot(vec3( 2.99072266E-01, 5.86914062E-01, 1.14013672E-01), vec3(float(_v0121.x), float(_v0121.y), float(_v0121.z)));
    _r0121.x = float(_TMP43);
    _TMP43 = dot(vec3( -1.68945312E-01, -3.31054688E-01, 5.00000000E-01), vec3(float(_v0121.x), float(_v0121.y), float(_v0121.z)));
    _r0121.y = float(_TMP43);
    _TMP43 = dot(vec3( 5.00000000E-01, -4.18945312E-01, -8.09936523E-02), vec3(float(_v0121.x), float(_v0121.y), float(_v0121.z)));
    _r0121.z = float(_TMP43);
    _w50067 = vec3(float(_r0121.x), float(_r0121.y), float(_r0121.z));
    _TMP14 = texture2D(_decal, gl_TexCoord[2].zw);
    _v0131 = vec3(float(_TMP14.x), float(_TMP14.y), float(_TMP14.z));
    _TMP43 = dot(vec3( 2.99072266E-01, 5.86914062E-01, 1.14013672E-01), vec3(float(_v0131.x), float(_v0131.y), float(_v0131.z)));
    _r0131.x = float(_TMP43);
    _TMP43 = dot(vec3( -1.68945312E-01, -3.31054688E-01, 5.00000000E-01), vec3(float(_v0131.x), float(_v0131.y), float(_v0131.z)));
    _r0131.y = float(_TMP43);
    _TMP43 = dot(vec3( 5.00000000E-01, -4.18945312E-01, -8.09936523E-02), vec3(float(_v0131.x), float(_v0131.y), float(_v0131.z)));
    _r0131.z = float(_TMP43);
    _w60067 = vec3(float(_r0131.x), float(_r0131.y), float(_r0131.z));
    _TMP16 = texture2D(_decal, gl_TexCoord[3].xw);
    _v0141 = vec3(float(_TMP16.x), float(_TMP16.y), float(_TMP16.z));
    _TMP43 = dot(vec3( 2.99072266E-01, 5.86914062E-01, 1.14013672E-01), vec3(float(_v0141.x), float(_v0141.y), float(_v0141.z)));
    _r0141.x = float(_TMP43);
    _TMP43 = dot(vec3( -1.68945312E-01, -3.31054688E-01, 5.00000000E-01), vec3(float(_v0141.x), float(_v0141.y), float(_v0141.z)));
    _r0141.y = float(_TMP43);
    _TMP43 = dot(vec3( 5.00000000E-01, -4.18945312E-01, -8.09936523E-02), vec3(float(_v0141.x), float(_v0141.y), float(_v0141.z)));
    _r0141.z = float(_TMP43);
    _w70067 = vec3(float(_r0141.x), float(_r0141.y), float(_r0141.z));
    _TMP18 = texture2D(_decal, gl_TexCoord[3].yw);
    _v0151 = vec3(float(_TMP18.x), float(_TMP18.y), float(_TMP18.z));
    _TMP43 = dot(vec3( 2.99072266E-01, 5.86914062E-01, 1.14013672E-01), vec3(float(_v0151.x), float(_v0151.y), float(_v0151.z)));
    _r0151.x = float(_TMP43);
    _TMP43 = dot(vec3( -1.68945312E-01, -3.31054688E-01, 5.00000000E-01), vec3(float(_v0151.x), float(_v0151.y), float(_v0151.z)));
    _r0151.y = float(_TMP43);
    _TMP43 = dot(vec3( 5.00000000E-01, -4.18945312E-01, -8.09936523E-02), vec3(float(_v0151.x), float(_v0151.y), float(_v0151.z)));
    _r0151.z = float(_TMP43);
    _w80067 = vec3(float(_r0151.x), float(_r0151.y), float(_r0151.z));
    _TMP20 = texture2D(_decal, gl_TexCoord[3].zw);
    _v0161 = vec3(float(_TMP20.x), float(_TMP20.y), float(_TMP20.z));
    _TMP43 = dot(vec3( 2.99072266E-01, 5.86914062E-01, 1.14013672E-01), vec3(float(_v0161.x), float(_v0161.y), float(_v0161.z)));
    _r0161.x = float(_TMP43);
    _TMP43 = dot(vec3( -1.68945312E-01, -3.31054688E-01, 5.00000000E-01), vec3(float(_v0161.x), float(_v0161.y), float(_v0161.z)));
    _r0161.y = float(_TMP43);
    _TMP43 = dot(vec3( 5.00000000E-01, -4.18945312E-01, -8.09936523E-02), vec3(float(_v0161.x), float(_v0161.y), float(_v0161.z)));
    _r0161.z = float(_TMP43);
    _w90067 = vec3(float(_r0161.x), float(_r0161.y), float(_r0161.z));
    _a0171 = (_w50067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_w10067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP42 = abs(_a0171);
    _res0169 = bvec3(_TMP42.x > float(_yuv_threshold.x), _TMP42.y > float(_yuv_threshold.y), _TMP42.z > float(_yuv_threshold.z));
    _TMP22 = _res0169.x || _res0169.y || _res0169.z;
    _a0175 = (_w50067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_w20067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP42 = abs(_a0175);
    _res0173 = bvec3(_TMP42.x > float(_yuv_threshold.x), _TMP42.y > float(_yuv_threshold.y), _TMP42.z > float(_yuv_threshold.z));
    _TMP23 = _res0173.x || _res0173.y || _res0173.z;
    _a0179 = (_w50067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_w30067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP42 = abs(_a0179);
    _res0177 = bvec3(_TMP42.x > float(_yuv_threshold.x), _TMP42.y > float(_yuv_threshold.y), _TMP42.z > float(_yuv_threshold.z));
    _TMP24 = _res0177.x || _res0177.y || _res0177.z;
    _a0183 = (_w50067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_w40067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP42 = abs(_a0183);
    _res0181 = bvec3(_TMP42.x > float(_yuv_threshold.x), _TMP42.y > float(_yuv_threshold.y), _TMP42.z > float(_yuv_threshold.z));
    _TMP25 = _res0181.x || _res0181.y || _res0181.z;
    _a0187 = (_w50067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_w60067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP42 = abs(_a0187);
    _res0185 = bvec3(_TMP42.x > float(_yuv_threshold.x), _TMP42.y > float(_yuv_threshold.y), _TMP42.z > float(_yuv_threshold.z));
    _TMP26 = _res0185.x || _res0185.y || _res0185.z;
    _a0191 = (_w50067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_w70067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP42 = abs(_a0191);
    _res0189 = bvec3(_TMP42.x > float(_yuv_threshold.x), _TMP42.y > float(_yuv_threshold.y), _TMP42.z > float(_yuv_threshold.z));
    _TMP27 = _res0189.x || _res0189.y || _res0189.z;
    _a0195 = (_w50067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_w80067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP42 = abs(_a0195);
    _res0193 = bvec3(_TMP42.x > float(_yuv_threshold.x), _TMP42.y > float(_yuv_threshold.y), _TMP42.z > float(_yuv_threshold.z));
    _TMP28 = _res0193.x || _res0193.y || _res0193.z;
    _a0199 = (_w50067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_w90067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP42 = abs(_a0199);
    _res0197 = bvec3(_TMP42.x > float(_yuv_threshold.x), _TMP42.y > float(_yuv_threshold.y), _TMP42.z > float(_yuv_threshold.z));
    _TMP29 = _res0197.x || _res0197.y || _res0197.z;
    _TMP540067[0] = bvec3(_TMP22, _TMP23, _TMP24);
    _TMP540067[1] = bvec3(_TMP25, false, _TMP26);
    _TMP540067[2] = bvec3(_TMP27, _TMP28, _TMP29);
    _a0203 = (_w40067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_w20067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP42 = abs(_a0203);
    _res0201 = bvec3(_TMP42.x > float(_yuv_threshold.x), _TMP42.y > float(_yuv_threshold.y), _TMP42.z > float(_yuv_threshold.z));
    _TMP30 = _res0201.x || _res0201.y || _res0201.z;
    _a0207 = (_w20067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_w60067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP42 = abs(_a0207);
    _res0205 = bvec3(_TMP42.x > float(_yuv_threshold.x), _TMP42.y > float(_yuv_threshold.y), _TMP42.z > float(_yuv_threshold.z));
    _TMP31 = _res0205.x || _res0205.y || _res0205.z;
    _a0211 = (_w80067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_w40067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP42 = abs(_a0211);
    _res0209 = bvec3(_TMP42.x > float(_yuv_threshold.x), _TMP42.y > float(_yuv_threshold.y), _TMP42.z > float(_yuv_threshold.z));
    _TMP32 = _res0209.x || _res0209.y || _res0209.z;
    _a0215 = (_w60067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01)) - (_w80067 + vec3( 0.00000000E+00, 5.00000000E-01, 5.00000000E-01));
    _TMP42 = abs(_a0215);
    _res0213 = bvec3(_TMP42.x > float(_yuv_threshold.x), _TMP42.y > float(_yuv_threshold.y), _TMP42.z > float(_yuv_threshold.z));
    _TMP33 = _res0213.x || _res0213.y || _res0213.z;
    _cross0067 = bvec4(_TMP30, _TMP31, _TMP32, _TMP33);
    _a0217 = vec3(float(_TMP540067[0].x), float(_TMP540067[0].y), float(_TMP540067[0].z));
    _TMP43 = dot(vec3(float(_a0217.x), float(_a0217.y), float(_a0217.z)), vec3( 1.00000000E+00, 2.00000000E+00, 4.00000000E+00));
    _TMP34 = float(_TMP43);
    _a0219 = vec3(float(_TMP540067[1].x), float(_TMP540067[1].y), float(_TMP540067[1].z));
    _TMP43 = dot(vec3(float(_a0219.x), float(_a0219.y), float(_a0219.z)), vec3( 8.00000000E+00, 0.00000000E+00, 1.60000000E+01));
    _TMP35 = float(_TMP43);
    _a0221 = vec3(float(_TMP540067[2].x), float(_TMP540067[2].y), float(_TMP540067[2].z));
    _TMP43 = dot(vec3(float(_a0221.x), float(_a0221.y), float(_a0221.z)), vec3( 3.20000000E+01, 6.40000000E+01, 1.28000000E+02));
    _TMP36 = float(_TMP43);
    _index0067.x = _TMP34 + _TMP35 + _TMP36;
    _a0223 = vec4(float(_cross0067.x), float(_cross0067.y), float(_cross0067.z), float(_cross0067.w));
    _TMP44 = dot(vec4(float(_a0223.x), float(_a0223.y), float(_a0223.z), float(_a0223.w)), vec4( 1.00000000E+00, 2.00000000E+00, 4.00000000E+00, 8.00000000E+00));
    _TMP37 = float(_TMP44);
    _x0225 = _fp0067*3.00000000E+00;
    _TMP38 = floor(_x0225);
    _TMP39 = dot(_TMP38, vec2( 1.00000000E+00, 3.00000000E+00));
    _index0067.y = float((float((_TMP37*9.00000000E+00)) + _TMP39));
    _c0229 = vec2(float((_index0067*vec2( 3.90625000E-03, 6.94274902E-03) + vec2( 1.95312500E-03, 3.47137451E-03)).x), float((_index0067*vec2( 3.90625000E-03, 6.94274902E-03) + vec2( 1.95312500E-03, 3.47137451E-03)).y));
    _TMP40 = texture2D(_LUT, _c0229);
    _weights0067 = vec4(float(_TMP40.x), float(_TMP40.y), float(_TMP40.z), float(_TMP40.w));
    _TMP44 = dot(vec4(float(_weights0067.x), float(_weights0067.y), float(_weights0067.z), float(_weights0067.w)), vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _sum0067 = float(_TMP44);
    _v0235 = vec4(float((_weights0067/_sum0067).x), float((_weights0067/_sum0067).y), float((_weights0067/_sum0067).z), float((_weights0067/_sum0067).w));
    _r0235 = _v0235.x*_TMP1.xyz;
    _r0235 = _r0235 + _v0235.y*_TMP2.xyz;
    _r0235 = _r0235 + _v0235.z*_TMP3.xyz;
    _r0235 = _r0235 + _v0235.w*_TMP4.xyz;
    _ret_0 = vec4(_r0235.x, _r0235.y, _r0235.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
