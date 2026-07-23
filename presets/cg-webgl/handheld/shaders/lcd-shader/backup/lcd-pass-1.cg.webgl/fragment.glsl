// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/lcd-shader/backup -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/lcd-shader/backup/lcd-pass-1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  :  : 1 : 0
//var float2 IN.output_size :  :  : 1 : 0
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

float _TMP2;
float _TMP1;
float _TMP0;
float _TMP3;
uniform input _IN1;
float _y0010;
float _x0012;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _out_color;
    float _dX;
    float _modX;
    vec4 _tmp_color1;

    _out_color = texture2D(_IN1._texture, gl_TexCoord[0].xy);
    _dX = dFdx(gl_TexCoord[0].x);
    _y0010 = 3.00000000E+00*_dX;
    _x0012 = gl_TexCoord[0].x/_y0010;
    _TMP3 = floor(_x0012);
    _modX = gl_TexCoord[0].x - _y0010*_TMP3;
    if (_out_color.w > 0.00000000E+00) { // if begin
        if (_modX < _dX) { // if begin
            _tmp_color1 = vec4( 1.00000000E+00, 0.00000000E+00, 1.00000000E+00, 1.00000000E+00);
        } else {
            if (_modX < 2.00000000E+00*_dX) { // if begin
                _tmp_color1 = vec4( 1.00000000E+00, 1.00000000E+00, 0.00000000E+00, 1.00000000E+00);
            } else {
                _tmp_color1 = vec4( 0.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00);
            } // end if
        } // end if
        _TMP0 = min(_out_color.x, _tmp_color1.x);
        _TMP1 = min(_out_color.y, _tmp_color1.y);
        _TMP2 = min(_out_color.z, _tmp_color1.z);
        _out_color.xyz = vec3(_TMP0, _TMP1, _TMP2);
    } // end if
    gl_FragColor = _out_color;
    return;
} // main end
