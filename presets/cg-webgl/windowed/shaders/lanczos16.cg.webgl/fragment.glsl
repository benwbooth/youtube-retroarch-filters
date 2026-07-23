// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/windowed/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: windowed/shaders/lanczos16.cg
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
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VOUT.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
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
    vec4 _t41;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP18;
float _TMP17;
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
vec4 _TMP20;
vec4 _TMP19;
float _TMP24;
float _TMP23;
float _TMP22;
float _TMP21;
uniform input _IN1;
vec2 _fract0035;
vec3 _TMP330035[4];
vec3 _TMP300035[4];
vec3 _TMP290035;
vec2 _x0037;
vec4 _x0039;
vec4 _res0039;
vec4 _x0041;
vec4 _x0051;
vec4 _x0061;
vec4 _res0061;
vec4 _x0063;
vec4 _x0073;
vec3 _r0115;
vec3 _r0117;
vec3 _r0119;
vec3 _r0121;
vec3 _r0123;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0037 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _fract0035 = fract(_x0037);
    _x0039 = vec4(1.00000000E+00 + _fract0035.x, _fract0035.x, 1.00000000E+00 - _fract0035.x, 2.00000000E+00 - _fract0035.x);
    _x0041 = _x0039*1.57079637E+00;
    _TMP21 = sin(_x0041.x);
    _TMP22 = sin(_x0041.y);
    _TMP23 = sin(_x0041.z);
    _TMP24 = sin(_x0041.w);
    _TMP19 = vec4(_TMP21, _TMP22, _TMP23, _TMP24);
    _x0051 = _x0039*3.14159274E+00;
    _TMP21 = sin(_x0051.x);
    _TMP22 = sin(_x0051.y);
    _TMP23 = sin(_x0051.z);
    _TMP24 = sin(_x0051.w);
    _TMP20 = vec4(_TMP21, _TMP22, _TMP23, _TMP24);
    _res0039 = vec4(_x0039.x == 0.00000000E+00 ? 4.93480253E+00 : ((_TMP19*_TMP20)/(_x0039*_x0039)).x, _x0039.y == 0.00000000E+00 ? 4.93480253E+00 : ((_TMP19*_TMP20)/(_x0039*_x0039)).y, _x0039.z == 0.00000000E+00 ? 4.93480253E+00 : ((_TMP19*_TMP20)/(_x0039*_x0039)).z, _x0039.w == 0.00000000E+00 ? 4.93480253E+00 : ((_TMP19*_TMP20)/(_x0039*_x0039)).w);
    _x0061 = vec4(1.00000000E+00 + _fract0035.y, _fract0035.y, 1.00000000E+00 - _fract0035.y, 2.00000000E+00 - _fract0035.y);
    _x0063 = _x0061*1.57079637E+00;
    _TMP21 = sin(_x0063.x);
    _TMP22 = sin(_x0063.y);
    _TMP23 = sin(_x0063.z);
    _TMP24 = sin(_x0063.w);
    _TMP19 = vec4(_TMP21, _TMP22, _TMP23, _TMP24);
    _x0073 = _x0061*3.14159274E+00;
    _TMP21 = sin(_x0073.x);
    _TMP22 = sin(_x0073.y);
    _TMP23 = sin(_x0073.z);
    _TMP24 = sin(_x0073.w);
    _TMP20 = vec4(_TMP21, _TMP22, _TMP23, _TMP24);
    _res0061 = vec4(_x0061.x == 0.00000000E+00 ? 4.93480253E+00 : ((_TMP19*_TMP20)/(_x0061*_x0061)).x, _x0061.y == 0.00000000E+00 ? 4.93480253E+00 : ((_TMP19*_TMP20)/(_x0061*_x0061)).y, _x0061.z == 0.00000000E+00 ? 4.93480253E+00 : ((_TMP19*_TMP20)/(_x0061*_x0061)).z, _x0061.w == 0.00000000E+00 ? 4.93480253E+00 : ((_TMP19*_TMP20)/(_x0061*_x0061)).w);
    _TMP0 = texture2D(_decal, gl_TexCoord[1].xz);
    _TMP1 = texture2D(_decal, gl_TexCoord[1].yz);
    _TMP2 = texture2D(_decal, gl_TexCoord[2].xz);
    _TMP3 = texture2D(_decal, gl_TexCoord[2].yz);
    _TMP4 = texture2D(_decal, gl_TexCoord[1].xw);
    _TMP5 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP6 = texture2D(_decal, gl_TexCoord[2].xw);
    _TMP7 = texture2D(_decal, gl_TexCoord[2].yw);
    _TMP8 = texture2D(_decal, gl_TexCoord[3].xz);
    _TMP9 = texture2D(_decal, gl_TexCoord[3].yz);
    _TMP10 = texture2D(_decal, gl_TexCoord[4].xz);
    _TMP11 = texture2D(_decal, gl_TexCoord[4].yz);
    _TMP12 = texture2D(_decal, gl_TexCoord[3].xw);
    _TMP13 = texture2D(_decal, gl_TexCoord[3].yw);
    _TMP14 = texture2D(_decal, gl_TexCoord[4].xw);
    _TMP15 = texture2D(_decal, gl_TexCoord[4].yw);
    _TMP330035[0] = -_TMP0.xyz;
    _TMP330035[3] = -_TMP3.xyz;
    _r0115 = _res0039.x*_TMP330035[0];
    _r0115 = _r0115 + _res0039.y*_TMP1.xyz;
    _r0115 = _r0115 + _res0039.z*_TMP2.xyz;
    _r0115 = _r0115 + _res0039.w*_TMP330035[3];
    _r0117 = _res0039.x*_TMP4.xyz;
    _r0117 = _r0117 + _res0039.y*_TMP5.xyz;
    _r0117 = _r0117 + _res0039.z*_TMP6.xyz;
    _r0117 = _r0117 + _res0039.w*_TMP7.xyz;
    _r0119 = _res0039.x*_TMP8.xyz;
    _r0119 = _r0119 + _res0039.y*_TMP9.xyz;
    _r0119 = _r0119 + _res0039.z*_TMP10.xyz;
    _r0119 = _r0119 + _res0039.w*_TMP11.xyz;
    _TMP300035[0] = -_TMP12.xyz;
    _TMP300035[3] = -_TMP15.xyz;
    _r0121 = _res0039.x*_TMP300035[0];
    _r0121 = _r0121 + _res0039.y*_TMP13.xyz;
    _r0121 = _r0121 + _res0039.z*_TMP14.xyz;
    _r0121 = _r0121 + _res0039.w*_TMP300035[3];
    _r0123 = _res0061.x*_r0115;
    _r0123 = _r0123 + _res0061.y*_r0117;
    _r0123 = _r0123 + _res0061.z*_r0119;
    _r0123 = _r0123 + _res0061.w*_r0121;
    _TMP17 = dot(_res0039, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP18 = dot(_res0061, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP290035 = _r0123/(_TMP17*_TMP18 - 2.00000000E+00*(_res0039.x + _res0039.w)*(_res0061.x + _res0061.w));
    _ret_0 = vec4(_TMP290035.x, _TMP290035.y, _TMP290035.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
