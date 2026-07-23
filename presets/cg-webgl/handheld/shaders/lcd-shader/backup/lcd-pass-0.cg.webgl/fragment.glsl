// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/lcd-shader/backup -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/lcd-shader/backup/lcd-pass-0.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//var float2 IN.video_size :  : _IN1._video_size : 1 : 1
//var float2 IN.texture_size :  :  : 1 : 0
//var float2 IN.output_size :  : _IN1._output_size : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var sampler2D IN.texture : TEXUNIT0 : _IN1._texture 0 : 1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    sampler2D _texture;
};

float _TMP1;
vec4 _TMP0;
uniform input _IN1;
float _y0009;
float _x0011;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _out_color;
    float _scale;
    float _dY;
    float _modY;

    _TMP0 = texture2D(_IN1._texture, gl_TexCoord[0].xy);
    _out_color = vec4(_TMP0.x, _TMP0.y, _TMP0.z, 1.00000000E+00);
    _scale = _IN1._output_size.y/_IN1._video_size.y;
    _dY = dFdy(gl_TexCoord[0].y);
    _y0009 = _scale*_dY;
    _x0011 = gl_TexCoord[0].y/_y0009;
    _TMP1 = floor(_x0011);
    _modY = gl_TexCoord[0].y - _y0009*_TMP1;
    if (_modY < _dY) { // if begin
        _out_color = vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    } // end if
    gl_FragColor = _out_color;
    return;
} // main end
