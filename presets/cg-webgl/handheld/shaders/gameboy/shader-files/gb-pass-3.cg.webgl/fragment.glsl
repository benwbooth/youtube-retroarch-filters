// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/gameboy/shader-files -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/gameboy/shader-files/gb-pass-3.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  :  : 2 : 0
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var sampler2D IN.texture : TEXUNIT0 : _IN1._texture1 0 : 2 : 1
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float2 texInfo.texel : $vin.TEXCOORD1 : TEX1 : 1 : 1
//var float2 texInfo.lower_bound : $vin.TEXCOORD2 : TEX2 : 1 : 1
//var float2 texInfo.upper_bound : $vin.TEXCOORD3 : TEX3 : 1 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    sampler2D _texture1;
};

struct texture_info {
    vec2 _texel;
    vec2 _lower_bound;
    vec2 _upper_bound;
};

vec4 _ret_0;
vec4 _TMP7;
vec2 _TMP8;
vec4 _TMP5;
vec4 _TMP3;
uniform input _IN1;
vec4 _out_color0014;
vec2 _TMP15;
vec2 _TMP23;
vec2 _x0024;
vec2 _TMP31;
vec2 _x0032;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP8 = min(gl_TexCoord[3].xy, gl_TexCoord[0].xy);
    _TMP15 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP3 = texture2D(_IN1._texture1, _TMP15);
    _out_color0014 = vec4(float((_TMP3*1.34765625E-01).x), float((_TMP3*1.34765625E-01).y), float((_TMP3*1.34765625E-01).z), float((_TMP3*1.34765625E-01).w));
    _x0024 = gl_TexCoord[0].xy + vec2(0.00000000E+00, float(float(gl_TexCoord[1].y)));
    _TMP8 = min(gl_TexCoord[3].xy, _x0024);
    _TMP23 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP5 = texture2D(_IN1._texture1, _TMP23);
    _out_color0014.w = float((float(_out_color0014.w) + _TMP5.w*1.30859375E-01));
    _x0032 = gl_TexCoord[0].xy - vec2(0.00000000E+00, float(float(gl_TexCoord[1].y)));
    _TMP8 = min(gl_TexCoord[3].xy, _x0032);
    _TMP31 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP7 = texture2D(_IN1._texture1, _TMP31);
    _out_color0014.w = float((float(_out_color0014.w) + _TMP7.w*1.30859375E-01));
    _x0024 = gl_TexCoord[0].xy + vec2(0.00000000E+00, float(float((2.00000000E+00*gl_TexCoord[1].y))));
    _TMP8 = min(gl_TexCoord[3].xy, _x0024);
    _TMP23 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP5 = texture2D(_IN1._texture1, _TMP23);
    _out_color0014.w = float((float(_out_color0014.w) + _TMP5.w*1.19140625E-01));
    _x0032 = gl_TexCoord[0].xy - vec2(0.00000000E+00, float(float((2.00000000E+00*gl_TexCoord[1].y))));
    _TMP8 = min(gl_TexCoord[3].xy, _x0032);
    _TMP31 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP7 = texture2D(_IN1._texture1, _TMP31);
    _out_color0014.w = float((float(_out_color0014.w) + _TMP7.w*1.19140625E-01));
    _x0024 = gl_TexCoord[0].xy + vec2(0.00000000E+00, float(float((3.00000000E+00*gl_TexCoord[1].y))));
    _TMP8 = min(gl_TexCoord[3].xy, _x0024);
    _TMP23 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP5 = texture2D(_IN1._texture1, _TMP23);
    _out_color0014.w = float((float(_out_color0014.w) + _TMP5.w*1.01562500E-01));
    _x0032 = gl_TexCoord[0].xy - vec2(0.00000000E+00, float(float((3.00000000E+00*gl_TexCoord[1].y))));
    _TMP8 = min(gl_TexCoord[3].xy, _x0032);
    _TMP31 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP7 = texture2D(_IN1._texture1, _TMP31);
    _out_color0014.w = float((float(_out_color0014.w) + _TMP7.w*1.01562500E-01));
    _x0024 = gl_TexCoord[0].xy + vec2(0.00000000E+00, float(float((4.00000000E+00*gl_TexCoord[1].y))));
    _TMP8 = min(gl_TexCoord[3].xy, _x0024);
    _TMP23 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP5 = texture2D(_IN1._texture1, _TMP23);
    _out_color0014.w = float((float(_out_color0014.w) + _TMP5.w*8.20312500E-02));
    _x0032 = gl_TexCoord[0].xy - vec2(0.00000000E+00, float(float((4.00000000E+00*gl_TexCoord[1].y))));
    _TMP8 = min(gl_TexCoord[3].xy, _x0032);
    _TMP31 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP7 = texture2D(_IN1._texture1, _TMP31);
    _out_color0014.w = float((float(_out_color0014.w) + _TMP7.w*8.20312500E-02));
    _ret_0 = vec4(float(_out_color0014.x), float(_out_color0014.y), float(_out_color0014.z), float(_out_color0014.w));
    gl_FragColor = _ret_0;
    return;
} // main end
