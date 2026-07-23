// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/gpu/shaders/old -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: gpu/shaders/old/3dfx_pass_1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float4 main_fragment.color : $vout.COLOR : COL : -1 : 1

#version 110

struct output {
    vec4 _color;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

float _TMP0;
uniform sampler2D _decal1;
uniform input _IN1;
float _x0008;
float _y0010;
float _y0012;
float _y0014;

 // main procedure, the original name was main_fragment
void main()
{

    output _OUT;
    float _leifx_linegamma;
    vec2 _dithet;
    float _horzline1;
    float _leifx_gamma;

    _OUT._color = texture2D(_decal1, gl_TexCoord[0].xy);
    _leifx_linegamma = 1.50000006E-01;
    _dithet.y = gl_TexCoord[0].y*_IN1._texture_size.y;
    _x0008 = _dithet.y/2.00000000E+00;
    _TMP0 = floor(_x0008);
    _horzline1 = _dithet.y - 2.00000000E+00*_TMP0;
    if (_horzline1 < 1.00000000E+00) { // if begin
        _leifx_linegamma = 0.00000000E+00;
    } // end if
    _leifx_gamma = 1.14999998E+00 + _leifx_linegamma;
    _y0010 = 1.00000000E+00/_leifx_gamma;
    _OUT._color.x = pow(_OUT._color.x, _y0010);
    _y0012 = 1.00000000E+00/_leifx_gamma;
    _OUT._color.y = pow(_OUT._color.y, _y0012);
    _y0014 = 1.00000000E+00/_leifx_gamma;
    _OUT._color.z = pow(_OUT._color.z, _y0014);
    gl_FragColor = _OUT._color;
    return;
} // main end
