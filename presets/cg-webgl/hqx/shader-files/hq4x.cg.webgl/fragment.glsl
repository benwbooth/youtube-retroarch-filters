// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/hqx/shader-files -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: hqx/shader-files/hq4x.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.ORIG : TEXCOORD2
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic LUT : TEXUNIT1
//semantic modelViewProj
//var float2 ORIG.video_size : $vin. :  : 0 : 0
//var float2 ORIG.texture_size : $vin. :  : 0 : 0
//var float2 ORIG.output_size : $vin. :  : 0 : 0
//var sampler2D ORIG.texture :  : _ORIG : 0 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var sampler2D LUT : TEXUNIT1 : _LUT 1 : -1 : 1
//var float2 ORIG.video_size : $vin. :  : 0 : 0
//var float2 ORIG.texture_size : $vin. :  : 0 : 0
//var float2 ORIG.output_size : $vin. :  : 0 : 0
//var sampler2D ORIG.texture :  : _ORIG : 0 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 1 : 1
//var float2 VOUT.ps : $vin.TEXCOORD1 : TEXCOORD1 : 1 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 1 : 0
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
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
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
    vec2 _ps1;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP6;
vec2 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform input _IN1;
vec2 _fp0016;
vec2 _quad0016;
vec2 _index0016;
vec4 _weights0016;
float _sum0016;
vec2 _x0018;
vec2 _val0020;
vec2 _a0020;
vec2 _c0024;
vec2 _c0026;
vec2 _c0028;
vec2 _x0032;
vec2 _c0036;
vec3 _r0042;
vec4 _v0042;
uniform sampler2D _decal;
uniform sampler2D _LUT;
uniform sampler2D _ORIG;

 // main procedure, the original name was main_fragment
void main()
{


    _x0018 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _fp0016 = fract(_x0018);
    _a0020 = -5.00000000E-01 + _fp0016;
    _val0020 = vec2(float((_a0020.x > 0.00000000E+00)), float((_a0020.y > 0.00000000E+00)));
    _quad0016 = _val0020 - vec2(float((_a0020.x < 0.00000000E+00)), float((_a0020.y < 0.00000000E+00)));
    _TMP0 = texture2D(_ORIG, gl_TexCoord[0].xy);
    _c0024 = gl_TexCoord[0].xy + vec2(gl_TexCoord[1].x, gl_TexCoord[1].y)*_quad0016;
    _TMP1 = texture2D(_ORIG, _c0024);
    _c0026 = gl_TexCoord[0].xy + vec2(gl_TexCoord[1].x, 0.00000000E+00)*_quad0016;
    _TMP2 = texture2D(_ORIG, _c0026);
    _c0028 = gl_TexCoord[0].xy + vec2(0.00000000E+00, gl_TexCoord[1].y)*_quad0016;
    _TMP3 = texture2D(_ORIG, _c0028);
    _TMP4 = texture2D(_decal, gl_TexCoord[0].xy);
    _index0016 = _TMP4.xy*vec2( 2.55000000E+02, 2.40000000E+02);
    _x0032 = _fp0016*4.00000000E+00;
    _TMP5 = floor(_x0032);
    _TMP6 = dot(_TMP5, vec2( 1.00000000E+00, 4.00000000E+00));
    _index0016.y = _index0016.y + _TMP6;
    _c0036 = _index0016*vec2( 3.90625000E-03, 3.90625000E-03) + vec2( 1.95312500E-03, 1.95312500E-03);
    _weights0016 = texture2D(_LUT, _c0036);
    _sum0016 = dot(_weights0016, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _v0042 = _weights0016/_sum0016;
    _r0042 = _v0042.x*_TMP0.xyz;
    _r0042 = _r0042 + _v0042.y*_TMP1.xyz;
    _r0042 = _r0042 + _v0042.z*_TMP2.xyz;
    _r0042 = _r0042 + _v0042.w*_TMP3.xyz;
    _ret_0 = vec4(_r0042.x, _r0042.y, _r0042.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
