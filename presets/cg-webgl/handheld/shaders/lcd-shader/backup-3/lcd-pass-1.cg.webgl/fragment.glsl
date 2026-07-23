// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/lcd-shader/backup-3 -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/lcd-shader/backup-3/lcd-pass-1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  :  : 2 : 0
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var sampler2D IN.texture : TEXUNIT0 : _IN1._texture 0 : 2 : 1
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float texData.dX : $vin.TEXCOORD1 : TEX1 : 1 : 1
//var float texData.two_dX : $vin.TEXCOORD2 : TEX2 : 1 : 1
//var float texData.three_dX : $vin.TEXCOORD3 : TEX3 : 1 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    sampler2D _texture;
};

struct texture_data {
    float _dX;
    float _two_dX;
    float _three_dX;
};

vec4 _ret_0;
float _TMP5;
float _TMP4;
float _TMP3;
float _TMP7;
vec4 _TMP2;
vec3 _TMP0;
vec3 _TMP1;
float _TMP6;
uniform input _IN1;
float _x0013;

 // main procedure, the original name was main_fragment
void main()
{

    float _modX;
    vec4 _out_color;

    _x0013 = gl_TexCoord[0].x/gl_TexCoord[3].x;
    _TMP6 = floor(_x0013);
    _modX = gl_TexCoord[0].x - gl_TexCoord[3].x*_TMP6;
    if (_modX < gl_TexCoord[1].x) { // if begin
        _TMP0 = vec3( 1.00000000E+00, 0.00000000E+00, 1.00000000E+00);
    } else {
        if (_modX < gl_TexCoord[2].x) { // if begin
            _TMP1 = vec3( 1.00000000E+00, 1.00000000E+00, 0.00000000E+00);
        } else {
            _TMP1 = vec3( 0.00000000E+00, 1.00000000E+00, 1.00000000E+00);
        } // end if
        _TMP0 = _TMP1;
    } // end if
    _TMP2 = texture2D(_IN1._texture, gl_TexCoord[0].xy);
    _out_color = vec4(float(_TMP2.x), float(_TMP2.y), float(_TMP2.z), float(_TMP2.w));
    _TMP7 = min(float(_out_color.x), float(_TMP0.x));
    _TMP3 = float(_TMP7);
    _TMP7 = min(float(_out_color.y), float(_TMP0.y));
    _TMP4 = float(_TMP7);
    _TMP7 = min(float(_out_color.z), float(_TMP0.z));
    _TMP5 = float(_TMP7);
    _out_color.xyz = vec3(_TMP3, _TMP4, _TMP5);
    _ret_0 = vec4(float(_out_color.x), float(_out_color.y), float(_out_color.z), float(_out_color.w));
    gl_FragColor = _ret_0;
    return;
} // main end
