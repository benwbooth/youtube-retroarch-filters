// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/xbr-lv2-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-lv2-multipass/xbr-lv2-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.ORIG
//semantic main_fragment.IN
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 ORIG.tex_coord : $vin. :  : 2 : 0
//var float2 ORIG.texture_size :  :  : 2 : 0
//var sampler2D ORIG.texture :  : _ORIG : 2 : 1
//var float2 IN.video_size :  : _IN1._video_size : 3 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 3 : 1
//var float2 IN.output_size :  : _IN1._output_size : 3 : 1
//var float IN.frame_count :  :  : 3 : 0
//var float IN.frame_direction :  :  : 3 : 0
//var float IN.frame_rotation :  :  : 3 : 0
//var float4 co.color : $vin.COLOR :  : 0 : 0
//var float2 co.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 co.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 co.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 co.t3 : $vin.TEXCOORD3 :  : 0 : 0
//var float2 co.orig_tex : $vin. :  : 0 : 0
//var float2 ORIG.tex_coord : $vin. :  : 2 : 0
//var float2 ORIG.texture_size :  :  : 2 : 0
//var sampler2D ORIG.texture :  : _ORIG : 2 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct orig {
    vec2 _tex_coord;
    vec2 _texture_size;
    sampler2D _texture;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec4 _color;
    vec2 _texCoord;
    vec4 _t1;
    vec4 _t2;
    vec4 _t3;
    vec2 _orig_tex;
};

vec4 _ret_0;
vec3 _TMP15;
vec3 _TMP13;
vec3 _TMP11;
vec3 _TMP9;
vec3 _TMP14;
vec3 _TMP12;
vec3 _TMP10;
vec3 _TMP8;
vec4 _TMP7;
float _TMP19;
float _TMP21;
float _TMP22;
float _TMP18;
float _TMP17;
vec3 _TMP16;
vec4 _TMP20;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform sampler2D _decal1;
uniform orig _ORIG1;
uniform input _IN1;
vec2 _x0034;
vec4 _r0046;
vec4 _r0056;
vec4 _x0066;
vec4 _TMP67;
vec4 _x0074;
vec4 _TMP75;
vec4 _x0082;
vec4 _TMP83;
vec3 _TMP91;
vec3 _x0096;
vec4 _info0098;
float _x0100;
float _x0104;
float _x0108;
float _x0110;
float _x0114;
float _x0118;
float _x0120;
float _x0124;
float _x0128;
vec4 _info0130;
float _x0132;
float _x0136;
float _x0140;
float _x0142;
float _x0146;
float _x0150;
float _x0152;
float _x0156;
float _x0160;
vec4 _info0162;
float _x0164;
float _x0168;
float _x0172;
float _x0174;
float _x0178;
float _x0182;
float _x0184;
float _x0188;
float _x0192;
vec4 _TMP193;
vec4 _a0196;
vec4 _TMP197;
vec4 _a0200;
float _t0206;
float _t0210;
float _t0214;
float _t0218;
vec4 _r0222;
vec4 _TMP231;
vec4 _a0234;
uniform sampler2D _ORIG;

 // main procedure, the original name was main_fragment
void main()
{

    bvec4 _px;
    vec4 _fx;
    vec4 _fx_left;
    vec4 _fx_up;
    vec2 _fp;
    vec2 _delta;
    vec4 _fx45;
    vec4 _fx30;
    vec4 _fx60;
    vec4 _info1;
    vec4 _maximo;
    vec3 _res;
    float _mx;

    _x0034 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _fp = fract(_x0034);
    _TMP0 = texture2D(_ORIG, gl_TexCoord[1].xy);
    _TMP1 = texture2D(_ORIG, gl_TexCoord[2].xw);
    _TMP2 = texture2D(_ORIG, gl_TexCoord[2].yw);
    _TMP3 = texture2D(_ORIG, gl_TexCoord[2].zw);
    _TMP4 = texture2D(_ORIG, gl_TexCoord[1].xw);
    _r0046.x = dot(_TMP0.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0046.y = dot(_TMP1.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0046.z = dot(_TMP4.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0046.w = dot(_TMP3.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0056.x = dot(_TMP2.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0056.y = dot(_TMP2.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0056.z = dot(_TMP2.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0056.w = dot(_TMP2.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _fx = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp.x;
    _fx_left = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp.x;
    _fx_up = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp.x;
    _delta = vec2(_IN1._video_size.x/_IN1._output_size.x, (5.00000000E-01*_IN1._video_size.x)/_IN1._output_size.x);
    _x0066 = ((_fx + _delta.xxxx) - vec4( 1.50000000E+00, 5.00000000E-01, -5.00000000E-01, 5.00000000E-01))/(2.00000000E+00*_delta.xxxx);
    _TMP20 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0066);
    _TMP67 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP20);
    _x0074 = ((_fx_left + _delta.yxyx) - vec4( 1.00000000E+00, 1.00000000E+00, -5.00000000E-01, 0.00000000E+00))/(2.00000000E+00*_delta.yxyx);
    _TMP20 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0074);
    _TMP75 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP20);
    _x0082 = ((_fx_up + _delta.xyxy) - vec4( 2.00000000E+00, 0.00000000E+00, -1.00000000E+00, 5.00000000E-01))/(2.00000000E+00*_delta.xyxy);
    _TMP20 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0082);
    _TMP83 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP20);
    _info1 = texture2D(_decal1, gl_TexCoord[0].xy);
    _TMP16 = _info1.xyz*vec3( 2.55000000E+02, 2.55000000E+02, 2.55000000E+02);
    _x0096 = _TMP16 + 5.00000000E-01;
    _TMP91 = floor(_x0096);
    _x0100 = _TMP91.x/2.00000000E+00;
    if (_x0100 < 0.00000000E+00) { // if begin
        _x0104 = -_x0100;
        _TMP22 = floor(_x0104);
        _TMP21 = -_TMP22;
    } else {
        _TMP21 = floor(_x0100);
    } // end if
    _TMP17 = _x0100 - _TMP21;
    _x0108 = _TMP17 + 5.00000000E-01;
    _info0098.w = floor(_x0108);
    _x0110 = _TMP21/2.00000000E+00;
    if (_x0110 < 0.00000000E+00) { // if begin
        _x0114 = -_x0110;
        _TMP22 = floor(_x0114);
        _TMP21 = -_TMP22;
    } else {
        _TMP21 = floor(_x0110);
    } // end if
    _TMP18 = _x0110 - _TMP21;
    _x0118 = _TMP18 + 5.00000000E-01;
    _info0098.z = floor(_x0118);
    _x0120 = _TMP21/2.00000000E+00;
    if (_x0120 < 0.00000000E+00) { // if begin
        _x0124 = -_x0120;
        _TMP22 = floor(_x0124);
        _TMP21 = -_TMP22;
    } else {
        _TMP21 = floor(_x0120);
    } // end if
    _TMP19 = _x0120 - _TMP21;
    _x0128 = _TMP19 + 5.00000000E-01;
    _info0098.y = floor(_x0128);
    _info0098.x = _TMP21;
    _x0132 = _TMP91.y/2.00000000E+00;
    if (_x0132 < 0.00000000E+00) { // if begin
        _x0136 = -_x0132;
        _TMP22 = floor(_x0136);
        _TMP21 = -_TMP22;
    } else {
        _TMP21 = floor(_x0132);
    } // end if
    _TMP17 = _x0132 - _TMP21;
    _x0140 = _TMP17 + 5.00000000E-01;
    _info0130.w = floor(_x0140);
    _x0142 = _TMP21/2.00000000E+00;
    if (_x0142 < 0.00000000E+00) { // if begin
        _x0146 = -_x0142;
        _TMP22 = floor(_x0146);
        _TMP21 = -_TMP22;
    } else {
        _TMP21 = floor(_x0142);
    } // end if
    _TMP18 = _x0142 - _TMP21;
    _x0150 = _TMP18 + 5.00000000E-01;
    _info0130.z = floor(_x0150);
    _x0152 = _TMP21/2.00000000E+00;
    if (_x0152 < 0.00000000E+00) { // if begin
        _x0156 = -_x0152;
        _TMP22 = floor(_x0156);
        _TMP21 = -_TMP22;
    } else {
        _TMP21 = floor(_x0152);
    } // end if
    _TMP19 = _x0152 - _TMP21;
    _x0160 = _TMP19 + 5.00000000E-01;
    _info0130.y = floor(_x0160);
    _info0130.x = _TMP21;
    _x0164 = _TMP91.z/2.00000000E+00;
    if (_x0164 < 0.00000000E+00) { // if begin
        _x0168 = -_x0164;
        _TMP22 = floor(_x0168);
        _TMP21 = -_TMP22;
    } else {
        _TMP21 = floor(_x0164);
    } // end if
    _TMP17 = _x0164 - _TMP21;
    _x0172 = _TMP17 + 5.00000000E-01;
    _info0162.w = floor(_x0172);
    _x0174 = _TMP21/2.00000000E+00;
    if (_x0174 < 0.00000000E+00) { // if begin
        _x0178 = -_x0174;
        _TMP22 = floor(_x0178);
        _TMP21 = -_TMP22;
    } else {
        _TMP21 = floor(_x0174);
    } // end if
    _TMP18 = _x0174 - _TMP21;
    _x0182 = _TMP18 + 5.00000000E-01;
    _info0162.z = floor(_x0182);
    _x0184 = _TMP21/2.00000000E+00;
    if (_x0184 < 0.00000000E+00) { // if begin
        _x0188 = -_x0184;
        _TMP22 = floor(_x0188);
        _TMP21 = -_TMP22;
    } else {
        _TMP21 = floor(_x0184);
    } // end if
    _TMP19 = _x0184 - _TMP21;
    _x0192 = _TMP19 + 5.00000000E-01;
    _info0162.y = floor(_x0192);
    _info0162.x = _TMP21;
    _fx45 = _info0098*_TMP67;
    _fx30 = _info0130*_TMP75;
    _fx60 = _info0162*_TMP83;
    _a0196 = _r0056 - _r0046.wxyz;
    _TMP193 = abs(_a0196);
    _a0200 = _r0056 - _r0046.zwxy;
    _TMP197 = abs(_a0200);
    _px = bvec4(_TMP193.x <= _TMP197.x, _TMP193.y <= _TMP197.y, _TMP193.z <= _TMP197.z, _TMP193.w <= _TMP197.w);
    _TMP7 = max(_fx30, _fx60);
    _maximo = max(_TMP7, _fx45);
    _t0206 = float(_px.x);
    _TMP8 = _TMP4.xyz + _t0206*(_TMP3.xyz - _TMP4.xyz);
    _TMP9 = _TMP2.xyz + _maximo.x*(_TMP8 - _TMP2.xyz);
    _t0210 = float(_px.y);
    _TMP10 = _TMP3.xyz + _t0210*(_TMP0.xyz - _TMP3.xyz);
    _TMP11 = _TMP2.xyz + _maximo.y*(_TMP10 - _TMP2.xyz);
    _t0214 = float(_px.z);
    _TMP12 = _TMP0.xyz + _t0214*(_TMP1.xyz - _TMP0.xyz);
    _TMP13 = _TMP2.xyz + _maximo.z*(_TMP12 - _TMP2.xyz);
    _t0218 = float(_px.w);
    _TMP14 = _TMP1.xyz + _t0218*(_TMP4.xyz - _TMP1.xyz);
    _TMP15 = _TMP2.xyz + _maximo.w*(_TMP14 - _TMP2.xyz);
    _r0222.x = dot(_TMP9, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0222.y = dot(_TMP11, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0222.z = dot(_TMP13, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0222.w = dot(_TMP15, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _a0234 = _r0222 - _r0056;
    _TMP231 = abs(_a0234);
    _res = _TMP9;
    _mx = _TMP231.x;
    if (_TMP231.y > _TMP231.x) { // if begin
        _res = _TMP11;
        _mx = _TMP231.y;
    } // end if
    if (_TMP231.z > _mx) { // if begin
        _res = _TMP13;
        _mx = _TMP231.z;
    } // end if
    if (_TMP231.w > _mx) { // if begin
        _res = _TMP15;
    } // end if
    _ret_0 = vec4(_res.x, _res.y, _res.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
