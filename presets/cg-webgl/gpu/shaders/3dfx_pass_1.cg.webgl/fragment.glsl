// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/gpu/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: gpu/shaders/3dfx_pass_1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size3;
    vec2 _texture_size3;
    vec2 _output_size3;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec4 _Color;
    vec2 _texCoord;
};

vec4 _TMP1;
vec4 _TMP0;
uniform input _IN1;
vec4 _final0007;
vec2 _pixel0007;
vec3 _pixelmake10007;
vec3 _pixeldiff10007;
vec3 _pixeldiffleft10007;
vec2 _c0011;
vec2 _c0013;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _final0007 = texture2D(_decal, gl_TexCoord[0].xy);
    _pixel0007.x = 1.00000000E+00/_IN1._texture_size1.x;
    _c0011 = gl_TexCoord[0].xy + vec2(_pixel0007.x, 0.00000000E+00);
    _TMP0 = texture2D(_decal, _c0011);
    _c0013 = gl_TexCoord[0].xy + vec2(-_pixel0007.x, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0013);
    _pixeldiff10007.xyz = _TMP1.xyz - _final0007.xyz;
    _pixeldiffleft10007.xyz = _TMP0.xyz - _final0007.xyz;
    if (_pixeldiff10007.x > 3.99999991E-02) { // if begin
        _pixeldiff10007.x = 3.99999991E-02;
    } // end if
    if (_pixeldiff10007.y > 1.99999996E-02) { // if begin
        _pixeldiff10007.y = 1.99999996E-02;
    } // end if
    if (_pixeldiff10007.z > 3.99999991E-02) { // if begin
        _pixeldiff10007.z = 3.99999991E-02;
    } // end if
    if (_pixeldiff10007.x < -3.99999991E-02) { // if begin
        _pixeldiff10007.x = -3.99999991E-02;
    } // end if
    if (_pixeldiff10007.y < -1.99999996E-02) { // if begin
        _pixeldiff10007.y = -1.99999996E-02;
    } // end if
    if (_pixeldiff10007.z < -3.99999991E-02) { // if begin
        _pixeldiff10007.z = -3.99999991E-02;
    } // end if
    if (_pixeldiffleft10007.x > 3.99999991E-02) { // if begin
        _pixeldiffleft10007.x = 3.99999991E-02;
    } // end if
    if (_pixeldiffleft10007.y > 1.99999996E-02) { // if begin
        _pixeldiffleft10007.y = 1.99999996E-02;
    } // end if
    if (_pixeldiffleft10007.z > 3.99999991E-02) { // if begin
        _pixeldiffleft10007.z = 3.99999991E-02;
    } // end if
    if (_pixeldiffleft10007.x < -3.99999991E-02) { // if begin
        _pixeldiffleft10007.x = -3.99999991E-02;
    } // end if
    if (_pixeldiffleft10007.y < -1.99999996E-02) { // if begin
        _pixeldiffleft10007.y = -1.99999996E-02;
    } // end if
    if (_pixeldiffleft10007.z < -3.99999991E-02) { // if begin
        _pixeldiffleft10007.z = -3.99999991E-02;
    } // end if
    _pixelmake10007.xyz = _pixeldiff10007.xyz/4.00000000E+00 + _pixeldiffleft10007.xyz/1.60000000E+01;
    _final0007.xyz = _final0007.xyz + _pixelmake10007.xyz;
    gl_FragColor = _final0007;
    return;
} // main end
