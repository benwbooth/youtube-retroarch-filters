// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/glow -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/glow/gauss_horiz.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.s0 : TEXUNIT0
//semantic HORIZ_GAUSS_WIDTH
//var float2 IN.video_size :  :  : 0 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 0 : 1
//var float2 IN.output_size :  :  : 0 : 0
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 2 : 1
//var float HORIZ_GAUSS_WIDTH :  : _HORIZ_GAUSS_WIDTH : -1 : 1
//var float2 vertex.tex : $vin.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 1 : 1
//var float vertex.pix_no : $vin._vertex1._pix_no : _vertex1._pix_no : 1 : 1
//var float vertex.one : $vin._vertex1._one : _vertex1._one : 1 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct data {
    vec2 _tex1;
    float _pix_no;
    float _one;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
};

vec4 _ret_0;
vec4 _TMP2;
uniform input _IN1;
data _vertex1;
uniform sampler2D _s01;
float _TMP10;
float _x0011;
vec2 _c0015;
uniform float _HORIZ_GAUSS_WIDTH;

 // main procedure, the original name was main_fragment
void main()
{

    float _texel;
    float _phase;
    float _base_phase;
    vec2 _tex;
    vec3 _col;
    float _phase1;
    float _g1;

    _texel = floor(_vertex1._pix_no);
    _phase = _vertex1._pix_no - _texel;
    _base_phase = _phase - 5.00000000E-01;
    _tex = vec2((_texel + 5.00000000E-01)/_IN1._texture_size.x, gl_TexCoord[0].xy.y);
    _phase1 = _base_phase - -2.00000000E+00;
    _x0011 = (-5.00000000E-01*_phase1*_phase1)/(_HORIZ_GAUSS_WIDTH*_HORIZ_GAUSS_WIDTH);
    _TMP10 = pow(2.71828198E+00, _x0011);
    _g1 = (3.79999995E-01*_TMP10)/_HORIZ_GAUSS_WIDTH;
    _c0015 = _tex + vec2(-2.00000000E+00*_vertex1._one, 0.00000000E+00);
    _TMP2 = texture2D(_s01, _c0015);
    _col = _TMP2.xyz*_g1;
    _phase1 = _base_phase - -1.00000000E+00;
    _x0011 = (-5.00000000E-01*_phase1*_phase1)/(_HORIZ_GAUSS_WIDTH*_HORIZ_GAUSS_WIDTH);
    _TMP10 = pow(2.71828198E+00, _x0011);
    _g1 = (3.79999995E-01*_TMP10)/_HORIZ_GAUSS_WIDTH;
    _c0015 = _tex + vec2(-_vertex1._one, 0.00000000E+00);
    _TMP2 = texture2D(_s01, _c0015);
    _col = _col + _TMP2.xyz*_g1;
    _x0011 = (-5.00000000E-01*_base_phase*_base_phase)/(_HORIZ_GAUSS_WIDTH*_HORIZ_GAUSS_WIDTH);
    _TMP10 = pow(2.71828198E+00, _x0011);
    _g1 = (3.79999995E-01*_TMP10)/_HORIZ_GAUSS_WIDTH;
    _TMP2 = texture2D(_s01, _tex);
    _col = _col + _TMP2.xyz*_g1;
    _phase1 = _base_phase - 1.00000000E+00;
    _x0011 = (-5.00000000E-01*_phase1*_phase1)/(_HORIZ_GAUSS_WIDTH*_HORIZ_GAUSS_WIDTH);
    _TMP10 = pow(2.71828198E+00, _x0011);
    _g1 = (3.79999995E-01*_TMP10)/_HORIZ_GAUSS_WIDTH;
    _c0015 = _tex + vec2(_vertex1._one, 0.00000000E+00);
    _TMP2 = texture2D(_s01, _c0015);
    _col = _col + _TMP2.xyz*_g1;
    _phase1 = _base_phase - 2.00000000E+00;
    _x0011 = (-5.00000000E-01*_phase1*_phase1)/(_HORIZ_GAUSS_WIDTH*_HORIZ_GAUSS_WIDTH);
    _TMP10 = pow(2.71828198E+00, _x0011);
    _g1 = (3.79999995E-01*_TMP10)/_HORIZ_GAUSS_WIDTH;
    _c0015 = _tex + vec2(2.00000000E+00*_vertex1._one, 0.00000000E+00);
    _TMP2 = texture2D(_s01, _c0015);
    _col = _col + _TMP2.xyz*_g1;
    _ret_0 = vec4(_col.x, _col.y, _col.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
