// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/sharpsmoother.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic max_w
//semantic min_w
//semantic smoot
//semantic lumad
//semantic mtric
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float max_w :  : _max_w : -1 : 1
//var float min_w :  : _min_w : -1 : 1
//var float smoot :  : _smoot : -1 : 1
//var float lumad :  : _lumad : -1 : 1
//var float mtric :  : _mtric : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VOUT.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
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
    sampler2D _texture;
};

struct prev {
    vec2 _video_size3;
    vec2 _texture_size3;
    vec2 _output_size3;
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
    vec4 _t41;
};

vec4 _ret_0;
float _TMP18;
float _TMP17;
float _TMP13;
float _TMP22;
float _TMP16;
vec3 _TMP15;
vec3 _TMP14;
float _TMP21;
float _TMP20;
float _TMP19;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
float _w000034;
float _w220034;
float _w200034;
float _w020034;
vec3 _TMP320034;
vec3 _a0058;
vec3 _b0060;
vec3 _a0072;
float _TMP73;
float _x0074;
vec3 _a0084;
vec3 _b0086;
vec3 _a0098;
float _TMP99;
float _x0100;
vec3 _a0110;
vec3 _b0112;
vec3 _a0124;
float _TMP125;
float _x0126;
vec3 _a0136;
vec3 _b0138;
vec3 _a0150;
float _TMP151;
float _x0152;
vec3 _a0162;
vec3 _b0164;
vec3 _a0176;
float _TMP177;
float _x0178;
vec3 _a0188;
vec3 _b0190;
vec3 _a0202;
float _TMP203;
float _x0204;
vec3 _a0214;
vec3 _b0216;
vec3 _a0228;
float _TMP229;
float _x0230;
vec3 _a0240;
vec3 _b0242;
vec3 _a0254;
float _TMP255;
float _x0256;
uniform float _max_w;
uniform float _min_w;
uniform float _smoot;
uniform float _lumad;
uniform float _mtric;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[1].xy);
    _TMP1 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP2 = texture2D(_decal, gl_TexCoord[2].xy);
    _TMP3 = texture2D(_decal, gl_TexCoord[4].zw);
    _TMP4 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP5 = texture2D(_decal, gl_TexCoord[2].zw);
    _TMP6 = texture2D(_decal, gl_TexCoord[4].xy);
    _TMP7 = texture2D(_decal, gl_TexCoord[3].zw);
    _TMP8 = texture2D(_decal, gl_TexCoord[3].xy);
    _TMP13 = pow(3.00000000E+00, _mtric);
    _a0058 = _TMP4.xyz - _TMP1.xyz;
    _TMP14 = abs(_a0058);
    _b0060 = vec3(1.00000000E+00/_mtric, 1.00000000E+00/_mtric, 1.00000000E+00/_mtric);
    _TMP19 = pow(_TMP14.x, _b0060.x);
    _TMP20 = pow(_TMP14.y, _b0060.y);
    _TMP21 = pow(_TMP14.z, _b0060.z);
    _TMP15 = vec3(_TMP19, _TMP20, _TMP21);
    _TMP16 = dot(_TMP15, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP17 = pow(_TMP16, _mtric);
    _a0072 = _TMP4.xyz + _TMP1.xyz;
    _TMP18 = dot(_a0072, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _x0074 = _smoot - (((6.00000000E+00 + _lumad)/_TMP13)*_TMP17)/(_TMP18 + _lumad);
    _TMP22 = min(_max_w, _x0074);
    _TMP73 = max(_min_w, _TMP22);
    _TMP13 = pow(3.00000000E+00, _mtric);
    _a0084 = _TMP4.xyz - _TMP5.xyz;
    _TMP14 = abs(_a0084);
    _b0086 = vec3(1.00000000E+00/_mtric, 1.00000000E+00/_mtric, 1.00000000E+00/_mtric);
    _TMP19 = pow(_TMP14.x, _b0086.x);
    _TMP20 = pow(_TMP14.y, _b0086.y);
    _TMP21 = pow(_TMP14.z, _b0086.z);
    _TMP15 = vec3(_TMP19, _TMP20, _TMP21);
    _TMP16 = dot(_TMP15, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP17 = pow(_TMP16, _mtric);
    _a0098 = _TMP4.xyz + _TMP5.xyz;
    _TMP18 = dot(_a0098, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _x0100 = _smoot - (((6.00000000E+00 + _lumad)/_TMP13)*_TMP17)/(_TMP18 + _lumad);
    _TMP22 = min(_max_w, _x0100);
    _TMP99 = max(_min_w, _TMP22);
    _TMP13 = pow(3.00000000E+00, _mtric);
    _a0110 = _TMP4.xyz - _TMP7.xyz;
    _TMP14 = abs(_a0110);
    _b0112 = vec3(1.00000000E+00/_mtric, 1.00000000E+00/_mtric, 1.00000000E+00/_mtric);
    _TMP19 = pow(_TMP14.x, _b0112.x);
    _TMP20 = pow(_TMP14.y, _b0112.y);
    _TMP21 = pow(_TMP14.z, _b0112.z);
    _TMP15 = vec3(_TMP19, _TMP20, _TMP21);
    _TMP16 = dot(_TMP15, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP17 = pow(_TMP16, _mtric);
    _a0124 = _TMP4.xyz + _TMP7.xyz;
    _TMP18 = dot(_a0124, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _x0126 = _smoot - (((6.00000000E+00 + _lumad)/_TMP13)*_TMP17)/(_TMP18 + _lumad);
    _TMP22 = min(_max_w, _x0126);
    _TMP125 = max(_min_w, _TMP22);
    _TMP13 = pow(3.00000000E+00, _mtric);
    _a0136 = _TMP4.xyz - _TMP3.xyz;
    _TMP14 = abs(_a0136);
    _b0138 = vec3(1.00000000E+00/_mtric, 1.00000000E+00/_mtric, 1.00000000E+00/_mtric);
    _TMP19 = pow(_TMP14.x, _b0138.x);
    _TMP20 = pow(_TMP14.y, _b0138.y);
    _TMP21 = pow(_TMP14.z, _b0138.z);
    _TMP15 = vec3(_TMP19, _TMP20, _TMP21);
    _TMP16 = dot(_TMP15, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP17 = pow(_TMP16, _mtric);
    _a0150 = _TMP4.xyz + _TMP3.xyz;
    _TMP18 = dot(_a0150, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _x0152 = _smoot - (((6.00000000E+00 + _lumad)/_TMP13)*_TMP17)/(_TMP18 + _lumad);
    _TMP22 = min(_max_w, _x0152);
    _TMP151 = max(_min_w, _TMP22);
    _TMP13 = pow(3.00000000E+00, _mtric);
    _a0162 = _TMP4.xyz - _TMP0.xyz;
    _TMP14 = abs(_a0162);
    _b0164 = vec3(1.00000000E+00/_mtric, 1.00000000E+00/_mtric, 1.00000000E+00/_mtric);
    _TMP19 = pow(_TMP14.x, _b0164.x);
    _TMP20 = pow(_TMP14.y, _b0164.y);
    _TMP21 = pow(_TMP14.z, _b0164.z);
    _TMP15 = vec3(_TMP19, _TMP20, _TMP21);
    _TMP16 = dot(_TMP15, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP17 = pow(_TMP16, _mtric);
    _a0176 = _TMP4.xyz + _TMP0.xyz;
    _TMP18 = dot(_a0176, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _x0178 = _smoot - (((6.00000000E+00 + _lumad)/_TMP13)*_TMP17)/(_TMP18 + _lumad);
    _TMP22 = min(_max_w, _x0178);
    _TMP177 = max(_min_w, _TMP22);
    _w000034 = _TMP177*7.50000000E-01;
    _TMP13 = pow(3.00000000E+00, _mtric);
    _a0188 = _TMP4.xyz - _TMP8.xyz;
    _TMP14 = abs(_a0188);
    _b0190 = vec3(1.00000000E+00/_mtric, 1.00000000E+00/_mtric, 1.00000000E+00/_mtric);
    _TMP19 = pow(_TMP14.x, _b0190.x);
    _TMP20 = pow(_TMP14.y, _b0190.y);
    _TMP21 = pow(_TMP14.z, _b0190.z);
    _TMP15 = vec3(_TMP19, _TMP20, _TMP21);
    _TMP16 = dot(_TMP15, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP17 = pow(_TMP16, _mtric);
    _a0202 = _TMP4.xyz + _TMP8.xyz;
    _TMP18 = dot(_a0202, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _x0204 = _smoot - (((6.00000000E+00 + _lumad)/_TMP13)*_TMP17)/(_TMP18 + _lumad);
    _TMP22 = min(_max_w, _x0204);
    _TMP203 = max(_min_w, _TMP22);
    _w220034 = _TMP203*7.50000000E-01;
    _TMP13 = pow(3.00000000E+00, _mtric);
    _a0214 = _TMP4.xyz - _TMP2.xyz;
    _TMP14 = abs(_a0214);
    _b0216 = vec3(1.00000000E+00/_mtric, 1.00000000E+00/_mtric, 1.00000000E+00/_mtric);
    _TMP19 = pow(_TMP14.x, _b0216.x);
    _TMP20 = pow(_TMP14.y, _b0216.y);
    _TMP21 = pow(_TMP14.z, _b0216.z);
    _TMP15 = vec3(_TMP19, _TMP20, _TMP21);
    _TMP16 = dot(_TMP15, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP17 = pow(_TMP16, _mtric);
    _a0228 = _TMP4.xyz + _TMP2.xyz;
    _TMP18 = dot(_a0228, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _x0230 = _smoot - (((6.00000000E+00 + _lumad)/_TMP13)*_TMP17)/(_TMP18 + _lumad);
    _TMP22 = min(_max_w, _x0230);
    _TMP229 = max(_min_w, _TMP22);
    _w200034 = _TMP229*7.50000000E-01;
    _TMP13 = pow(3.00000000E+00, _mtric);
    _a0240 = _TMP4.xyz - _TMP6.xyz;
    _TMP14 = abs(_a0240);
    _b0242 = vec3(1.00000000E+00/_mtric, 1.00000000E+00/_mtric, 1.00000000E+00/_mtric);
    _TMP19 = pow(_TMP14.x, _b0242.x);
    _TMP20 = pow(_TMP14.y, _b0242.y);
    _TMP21 = pow(_TMP14.z, _b0242.z);
    _TMP15 = vec3(_TMP19, _TMP20, _TMP21);
    _TMP16 = dot(_TMP15, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP17 = pow(_TMP16, _mtric);
    _a0254 = _TMP4.xyz + _TMP6.xyz;
    _TMP18 = dot(_a0254, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _x0256 = _smoot - (((6.00000000E+00 + _lumad)/_TMP13)*_TMP17)/(_TMP18 + _lumad);
    _TMP22 = min(_max_w, _x0256);
    _TMP255 = max(_min_w, _TMP22);
    _w020034 = _TMP255*7.50000000E-01;
    _TMP320034 = _TMP73*_TMP1.xyz + _TMP99*_TMP5.xyz + _TMP125*_TMP7.xyz + _TMP151*_TMP3.xyz + _w000034*_TMP0.xyz + _w220034*_TMP8.xyz + _w200034*_TMP2.xyz + _w020034*_TMP6.xyz + ((((((((1.00000000E+00 - _TMP73) - _TMP99) - _TMP125) - _TMP151) - _w000034) - _w220034) - _w200034) - _w020034)*_TMP4.xyz;
    _ret_0 = vec4(_TMP320034.x, _TMP320034.y, _TMP320034.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
