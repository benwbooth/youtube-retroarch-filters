// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/glow -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/glow/blur_horiz.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.IN
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float2 tex : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

vec4 _ret_0;
vec4 _TMP1;
uniform sampler2D _s01;
uniform input _IN1;
float _TMP5;
float _x0006;
vec2 _c0010;

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _col;
    float _dx;
    float _k_total;
    int _i1;
    vec3 _TMP4;

    _col = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _dx = 4.00000000E+00/_IN1._texture_size.x;
    _k_total = 0.00000000E+00;
    _i1 = -4;
    for (; _i1 <= 4; _i1 = _i1 + 1) { // for begin
        _x0006 = float((-3.49999994E-01*float(_i1)*float(_i1)));
        _TMP5 = pow(2.71828198E+00, _x0006);
        _k_total = _k_total + _TMP5;
        _c0010 = gl_TexCoord[0].xy + vec2(float(_i1)*_dx, 0.00000000E+00);
        _TMP1 = texture2D(_s01, _c0010);
        _col = _col + _TMP5*_TMP1.xyz;
    } // end for
    _TMP4 = _col/_k_total;
    _ret_0 = vec4(_TMP4.x, _TMP4.y, _TMP4.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
