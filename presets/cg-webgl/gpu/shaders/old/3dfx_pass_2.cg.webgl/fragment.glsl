// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/gpu/shaders/old -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: gpu/shaders/old/3dfx_pass_2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//semantic LEIFX_BLURFACTOR
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 IN.video_size :  : _IN1._video_size : 2 : 1
//var float2 IN.texture_size :  :  : 2 : 0
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float LEIFX_BLURFACTOR :  : _LEIFX_BLURFACTOR : -1 : 1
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

vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform sampler2D _decal1;
uniform input _IN1;
vec2 _c0009;
vec2 _c0011;
uniform float _LEIFX_BLURFACTOR;

 // main procedure, the original name was main_fragment
void main()
{

    output _OUT;
    vec2 _pixel;
    float _blendy;
    float _blenda;
    vec3 _pixel1;
    vec3 _pixel2;
    vec3 _pixel0;
    vec3 _pixelblend;
    float _gary1;
    float _gary2;
    float _mean;

    _OUT._color = texture2D(_decal1, gl_TexCoord[0].xy);
    _pixel.x = 1.00000000E+00/_IN1._video_size.x;
    _c0009 = gl_TexCoord[0].xy + vec2(_pixel.x*1.50000006E-01, 0.00000000E+00);
    _TMP0 = texture2D(_decal1, _c0009);
    _c0011 = gl_TexCoord[0].xy + vec2(-_pixel.x*2.19999999E-01, 0.00000000E+00);
    _TMP1 = texture2D(_decal1, _c0011);
    _TMP2 = texture2D(_decal1, gl_TexCoord[0].xy);
    _gary1 = dot(_TMP0.xyz, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _gary2 = dot(_TMP1.xyz, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _mean = _gary1 - _gary2;
    if (_mean < 0.00000000E+00) { // if begin
        _mean = -_mean;
    } // end if
    if (_mean > 1.00000000E+00) { // if begin
        _mean = 1.00000000E+00;
    } // end if
    _mean = pow(_mean, _LEIFX_BLURFACTOR);
    if (_mean > 1.00000000E+00) { // if begin
        _mean = 1.00000000E+00;
    } // end if
    _blendy = 1.00000000E+00 - _mean;
    _blenda = 1.00000000E+00 - _blendy;
    _pixel0 = _TMP2.xyz/3.00000000E+00;
    _pixel1 = _TMP0.xyz/3.00000000E+00;
    _pixel2 = _TMP1.xyz/3.00000000E+00;
    _pixelblend.xyz = _pixel0 + _pixel1 + _pixel2;
    _OUT._color.xyz = _pixelblend.xyz*_blendy + _OUT._color.xyz*_blenda;
    gl_FragColor = _OUT._color;
    return;
} // main end
