// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/console-border/shader-files -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/console-border/shader-files/gb-pass-2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic shadow_blur1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  :  : 2 : 0
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var sampler2D IN.texture : TEXUNIT0 : _IN1._texture1 0 : 2 : 1
//var float shadow_blur1 :  : _shadow_blur1 : -1 : 1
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
float _TMP120015[5];
vec4 _out_color0015;
vec2 _TMP16;
vec2 _TMP24;
vec2 _x0025;
vec2 _TMP32;
vec2 _x0033;
uniform float _shadow_blur1;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP120015[2] = float((1.29999995E-01 - _shadow_blur1/1.00000000E+02));
    _TMP120015[3] = float((1.29999995E-01 - (3.00000000E+00*_shadow_blur1)/1.00000000E+02));
    _TMP120015[4] = float((1.29999995E-01 - (5.00000000E+00*_shadow_blur1)/1.00000000E+02));
    _TMP8 = min(gl_TexCoord[3].xy, gl_TexCoord[0].xy);
    _TMP16 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP3 = texture2D(_IN1._texture1, _TMP16);
    _out_color0015 = vec4(float((_TMP3*1.29882812E-01).x), float((_TMP3*1.29882812E-01).y), float((_TMP3*1.29882812E-01).z), float((_TMP3*1.29882812E-01).w));
    _x0025 = gl_TexCoord[0].xy + vec2(float(float(gl_TexCoord[1].x)), 0.00000000E+00);
    _TMP8 = min(gl_TexCoord[3].xy, _x0025);
    _TMP24 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP5 = texture2D(_IN1._texture1, _TMP24);
    _out_color0015.w = float((float(_out_color0015.w) + _TMP5.w*1.29882812E-01));
    _x0033 = gl_TexCoord[0].xy - vec2(float(float(gl_TexCoord[1].x)), 0.00000000E+00);
    _TMP8 = min(gl_TexCoord[3].xy, _x0033);
    _TMP32 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP7 = texture2D(_IN1._texture1, _TMP32);
    _out_color0015.w = float((float(_out_color0015.w) + _TMP7.w*1.29882812E-01));
    _x0025 = gl_TexCoord[0].xy + vec2(float(float((2.00000000E+00*gl_TexCoord[1].x))), 0.00000000E+00);
    _TMP8 = min(gl_TexCoord[3].xy, _x0025);
    _TMP24 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP5 = texture2D(_IN1._texture1, _TMP24);
    _out_color0015.w = float((float(_out_color0015.w) + _TMP5.w*float(_TMP120015[2])));
    _x0033 = gl_TexCoord[0].xy - vec2(float(float((2.00000000E+00*gl_TexCoord[1].x))), 0.00000000E+00);
    _TMP8 = min(gl_TexCoord[3].xy, _x0033);
    _TMP32 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP7 = texture2D(_IN1._texture1, _TMP32);
    _out_color0015.w = float((float(_out_color0015.w) + _TMP7.w*float(_TMP120015[2])));
    _x0025 = gl_TexCoord[0].xy + vec2(float(float((3.00000000E+00*gl_TexCoord[1].x))), 0.00000000E+00);
    _TMP8 = min(gl_TexCoord[3].xy, _x0025);
    _TMP24 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP5 = texture2D(_IN1._texture1, _TMP24);
    _out_color0015.w = float((float(_out_color0015.w) + _TMP5.w*float(_TMP120015[3])));
    _x0033 = gl_TexCoord[0].xy - vec2(float(float((3.00000000E+00*gl_TexCoord[1].x))), 0.00000000E+00);
    _TMP8 = min(gl_TexCoord[3].xy, _x0033);
    _TMP32 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP7 = texture2D(_IN1._texture1, _TMP32);
    _out_color0015.w = float((float(_out_color0015.w) + _TMP7.w*float(_TMP120015[3])));
    _x0025 = gl_TexCoord[0].xy + vec2(float(float((4.00000000E+00*gl_TexCoord[1].x))), 0.00000000E+00);
    _TMP8 = min(gl_TexCoord[3].xy, _x0025);
    _TMP24 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP5 = texture2D(_IN1._texture1, _TMP24);
    _out_color0015.w = float((float(_out_color0015.w) + _TMP5.w*float(_TMP120015[4])));
    _x0033 = gl_TexCoord[0].xy - vec2(float(float((4.00000000E+00*gl_TexCoord[1].x))), 0.00000000E+00);
    _TMP8 = min(gl_TexCoord[3].xy, _x0033);
    _TMP32 = max(gl_TexCoord[2].xy, _TMP8);
    _TMP7 = texture2D(_IN1._texture1, _TMP32);
    _out_color0015.w = float((float(_out_color0015.w) + _TMP7.w*float(_TMP120015[4])));
    _ret_0 = vec4(float(_out_color0015.x), float(_out_color0015.y), float(_out_color0015.z), float(_out_color0015.w));
    gl_FragColor = _ret_0;
    return;
} // main end
