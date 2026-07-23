// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/bicubic/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: bicubic/shaders/bicubic-fast.cg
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
//var float4 VOUT.t5 : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float4 VOUT.t6 : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
//var float4 VOUT.t7 : $vin.TEXCOORD7 : TEXCOORD7 : 0 : 1
//var float2 VOUT.t8 : $vin.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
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
    vec4 _t51;
    vec4 _t61;
    vec4 _t71;
    vec2 _t81;
    vec4 _Color;
};

vec4 _ret_0;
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
out_vertex _VOUT1;
uniform input _IN1;
vec2 _fp0036;
vec4 _TMP320036[4];
vec4 _TMP310036[4];
vec4 _TMP300036[4];
vec4 _TMP280036;
vec4 _TMP270036[1];
vec2 _x0038;
vec4 _C0072;
vec4 _C0082[1];
vec4 _C0084;
float _C0094;
vec4 _C0096;
float _C0106;
vec4 _C0108;
float _C0118;
vec4 _TMP119;
vec4 _TMP120;
vec4 _TMP121;
vec4 _TMP122;
vec4 _TMP123;
vec4 _TMP124;
vec4 _TMP125;
vec4 _TMP126;
vec4 _TMP127;
vec4 _TMP128;
vec4 _TMP129;
vec4 _TMP130;
vec4 _TMP131;
vec4 _TMP132;
vec4 _TMP133;
vec4 _TMP134;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0038 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _fp0036 = fract(_x0038);
    _TMP0 = texture2D(_decal, gl_TexCoord[1].xy);
    _TMP1 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP2 = texture2D(_decal, gl_TexCoord[2].xy);
    _TMP3 = texture2D(_decal, gl_TexCoord[2].zw);
    _TMP4 = texture2D(_decal, gl_TexCoord[3].xy);
    _TMP5 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP6 = texture2D(_decal, gl_TexCoord[3].zw);
    _TMP7 = texture2D(_decal, gl_TexCoord[4].xy);
    _TMP8 = texture2D(_decal, gl_TexCoord[4].zw);
    _TMP9 = texture2D(_decal, gl_TexCoord[5].xy);
    _TMP10 = texture2D(_decal, gl_TexCoord[5].zw);
    _TMP11 = texture2D(_decal, gl_TexCoord[6].xy);
    _TMP12 = texture2D(_decal, gl_TexCoord[6].zw);
    _TMP13 = texture2D(_decal, gl_TexCoord[7].xy);
    _TMP14 = texture2D(_decal, gl_TexCoord[7].zw);
    _TMP15 = texture2D(_decal, gl_TexCoord[0].xy.xy);
    _TMP320036[0] = vec4(_TMP0.x, _TMP1.x, _TMP2.x, _TMP3.x);
    _TMP320036[1] = vec4(_TMP4.x, _TMP5.x, _TMP6.x, _TMP7.x);
    _TMP320036[2] = vec4(_TMP8.x, _TMP9.x, _TMP10.x, _TMP11.x);
    _TMP320036[3] = vec4(_TMP12.x, _TMP13.x, _TMP14.x, _TMP15.x);
    _TMP310036[0] = vec4(_TMP0.y, _TMP1.y, _TMP2.y, _TMP3.y);
    _TMP310036[1] = vec4(_TMP4.y, _TMP5.y, _TMP6.y, _TMP7.y);
    _TMP310036[2] = vec4(_TMP8.y, _TMP9.y, _TMP10.y, _TMP11.y);
    _TMP310036[3] = vec4(_TMP12.y, _TMP13.y, _TMP14.y, _TMP15.y);
    _TMP300036[0] = vec4(_TMP0.z, _TMP1.z, _TMP2.z, _TMP3.z);
    _TMP300036[1] = vec4(_TMP4.z, _TMP5.z, _TMP6.z, _TMP7.z);
    _TMP300036[2] = vec4(_TMP8.z, _TMP9.z, _TMP10.z, _TMP11.z);
    _TMP300036[3] = vec4(_TMP12.z, _TMP13.z, _TMP14.z, _TMP15.z);
    _TMP280036[0] = _fp0036.x*_fp0036.x*_fp0036.x;
    _TMP280036[1] = _fp0036.x*_fp0036.x;
    _TMP280036[2] = _fp0036.x;
    _TMP119.x = _TMP280036[0];
    _TMP119.y = _TMP280036[1];
    _TMP119.z = _TMP280036[2];
    _TMP119.w = 1.00000000E+00;
    _C0072[0] = dot(vec4( -1.66666672E-01, 5.00000000E-01, -3.33333343E-01, 0.00000000E+00), _TMP119);
    _TMP120.x = _TMP280036[0];
    _TMP120.y = _TMP280036[1];
    _TMP120.z = _TMP280036[2];
    _TMP120.w = 1.00000000E+00;
    _C0072[1] = dot(vec4( 5.00000000E-01, -1.00000000E+00, -5.00000000E-01, 1.00000000E+00), _TMP120);
    _TMP121.x = _TMP280036[0];
    _TMP121.y = _TMP280036[1];
    _TMP121.z = _TMP280036[2];
    _TMP121.w = 1.00000000E+00;
    _C0072[2] = dot(vec4( -5.00000000E-01, 5.00000000E-01, 1.00000000E+00, 0.00000000E+00), _TMP121);
    _TMP122.x = _TMP280036[0];
    _TMP122.y = _TMP280036[1];
    _TMP122.z = _TMP280036[2];
    _TMP122.w = 1.00000000E+00;
    _C0072[3] = dot(vec4( 1.66666672E-01, 0.00000000E+00, -1.66666672E-01, 0.00000000E+00), _TMP122);
    _TMP270036[0] = vec4(_fp0036.y*_fp0036.y*_fp0036.y, _fp0036.y*_fp0036.y, _fp0036.y, 1.00000000E+00);
    _C0082[0] = _TMP270036[0].x*vec4( -1.66666672E-01, 5.00000000E-01, -5.00000000E-01, 1.66666672E-01) + _TMP270036[0].y*vec4( 5.00000000E-01, -1.00000000E+00, 5.00000000E-01, 0.00000000E+00) + _TMP270036[0].z*vec4( -3.33333343E-01, -5.00000000E-01, 1.00000000E+00, -1.66666672E-01) + _TMP270036[0].w*vec4( 0.00000000E+00, 1.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _TMP123.x = _C0072[0];
    _TMP123.y = _C0072[1];
    _TMP123.z = _C0072[2];
    _TMP123.w = _C0072[3];
    _C0084[0] = dot(_TMP320036[0], _TMP123);
    _TMP124.x = _C0072[0];
    _TMP124.y = _C0072[1];
    _TMP124.z = _C0072[2];
    _TMP124.w = _C0072[3];
    _C0084[1] = dot(_TMP320036[1], _TMP124);
    _TMP125.x = _C0072[0];
    _TMP125.y = _C0072[1];
    _TMP125.z = _C0072[2];
    _TMP125.w = _C0072[3];
    _C0084[2] = dot(_TMP320036[2], _TMP125);
    _TMP126.x = _C0072[0];
    _TMP126.y = _C0072[1];
    _TMP126.z = _C0072[2];
    _TMP126.w = _C0072[3];
    _C0084[3] = dot(_TMP320036[3], _TMP126);
    _C0094 = _C0082[0].x*_C0084[0] + _C0082[0].y*_C0084[1] + _C0082[0].z*_C0084[2] + _C0082[0].w*_C0084[3];
    _TMP127.x = _C0072[0];
    _TMP127.y = _C0072[1];
    _TMP127.z = _C0072[2];
    _TMP127.w = _C0072[3];
    _C0096[0] = dot(_TMP310036[0], _TMP127);
    _TMP128.x = _C0072[0];
    _TMP128.y = _C0072[1];
    _TMP128.z = _C0072[2];
    _TMP128.w = _C0072[3];
    _C0096[1] = dot(_TMP310036[1], _TMP128);
    _TMP129.x = _C0072[0];
    _TMP129.y = _C0072[1];
    _TMP129.z = _C0072[2];
    _TMP129.w = _C0072[3];
    _C0096[2] = dot(_TMP310036[2], _TMP129);
    _TMP130.x = _C0072[0];
    _TMP130.y = _C0072[1];
    _TMP130.z = _C0072[2];
    _TMP130.w = _C0072[3];
    _C0096[3] = dot(_TMP310036[3], _TMP130);
    _C0106 = _C0082[0].x*_C0096[0] + _C0082[0].y*_C0096[1] + _C0082[0].z*_C0096[2] + _C0082[0].w*_C0096[3];
    _TMP131.x = _C0072[0];
    _TMP131.y = _C0072[1];
    _TMP131.z = _C0072[2];
    _TMP131.w = _C0072[3];
    _C0108[0] = dot(_TMP300036[0], _TMP131);
    _TMP132.x = _C0072[0];
    _TMP132.y = _C0072[1];
    _TMP132.z = _C0072[2];
    _TMP132.w = _C0072[3];
    _C0108[1] = dot(_TMP300036[1], _TMP132);
    _TMP133.x = _C0072[0];
    _TMP133.y = _C0072[1];
    _TMP133.z = _C0072[2];
    _TMP133.w = _C0072[3];
    _C0108[2] = dot(_TMP300036[2], _TMP133);
    _TMP134.x = _C0072[0];
    _TMP134.y = _C0072[1];
    _TMP134.z = _C0072[2];
    _TMP134.w = _C0072[3];
    _C0108[3] = dot(_TMP300036[3], _TMP134);
    _C0118 = _C0082[0].x*_C0108[0] + _C0082[0].y*_C0108[1] + _C0082[0].z*_C0108[2] + _C0082[0].w*_C0108[3];
    _ret_0 = vec4(_C0094, _C0106, _C0118, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
