// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/glow -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/glow/lanczos_horiz.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.s0 : TEXUNIT0
//var float2 IN.video_size :  :  : 0 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 0 : 1
//var float2 IN.output_size :  :  : 0 : 0
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 2 : 1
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
vec4 _TMP4;
float _TMP6;
float _TMP5;
float _TMP1;
uniform input _IN1;
data _vertex1;
uniform sampler2D _s01;
float _TMP15;
float _x0016;
float _TMP21;
float _x0022;
vec2 _c0028;

 // main procedure, the original name was main_fragment
void main()
{

    float _texel;
    float _phase;
    float _base_phase;
    vec2 _tex;
    vec3 _col;
    int _i1;
    float _phase1;
    float _g1;

    _texel = floor(_vertex1._pix_no);
    _phase = _vertex1._pix_no - _texel;
    _base_phase = _phase - 5.00000000E-01;
    _tex = vec2((_texel + 5.00000000E-01)/_IN1._texture_size.x, gl_TexCoord[0].xy.y);
    _col = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _i1 = -2;
    for (; _i1 <= 2; _i1 = _i1 + 1) { // for begin
        _phase1 = _base_phase - float(_i1);
        _TMP1 = abs(_phase1);
        if (_TMP1 < 2.00000000E+00) { // if begin
            _TMP5 = abs(_phase1);
            if (_TMP5 < 1.00000005E-03) { // if begin
                _TMP15 = 1.00000000E+00;
            } else {
                _x0016 = _phase1*3.14159274E+00;
                _TMP6 = sin(_x0016);
                _TMP15 = _TMP6/_x0016;
            } // end if
            _x0022 = 5.00000000E-01*_phase1;
            _TMP5 = abs(_x0022);
            if (_TMP5 < 1.00000005E-03) { // if begin
                _TMP21 = 1.00000000E+00;
            } else {
                _x0022 = _x0022*3.14159274E+00;
                _TMP6 = sin(_x0022);
                _TMP21 = _TMP6/_x0022;
            } // end if
            _g1 = _TMP15*_TMP21;
            _c0028 = _tex + vec2(float(_i1)*_vertex1._one, 0.00000000E+00);
            _TMP4 = texture2D(_s01, _c0028);
            _col = _col + _TMP4.xyz*_g1;
        } // end if
    } // end for
    _ret_0 = vec4(_col.x, _col.y, _col.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
