// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/pal/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: pal/shaders/pal-r57shell-moire-only.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size3 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size1 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size3;
    vec2 _output_size1;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size4;
    vec2 _output_size2;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size5;
    vec2 _output_size3;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord;
    vec4 _Color;
};

vec3 _TMP4;
vec3 _TMP3;
vec3 _TMP2;
float _TMP11;
float _TMP10;
float _TMP12;
float _TMP9;
float _TMP8;
float _TMP7;
float _TMP6;
vec2 _TMP5;
vec3 _TMP1;
vec3 _TMP0;
uniform input _IN1;
vec4 _TMP20;
vec2 _next0023;
vec2 _sample0023;
vec2 _l0023;
vec2 _r0023;
vec3 _top0023;
vec3 _bottom0023;
vec2 _TMP24;
vec2 _x0025;
float _b0029;
float _b0031;
vec2 _pos0033;
vec2 _uv0033;
vec4 _res0033;
float _alpha0033;
vec2 _sincv0033;
float _mc0033;
vec2 _x0035;
vec3 _r0041;
float _x0049;
float _x0055;
float _x0057;
float _x0061;
vec2 _pos0065;
vec2 _p0065;
vec2 _uv0065;
vec4 _res0065;
float _alpha0065;
vec2 _sincv0065;
float _mc0065;
vec2 _x0067;
vec3 _r0073;
float _x0081;
float _x0087;
float _x0089;
float _x0093;
float _t0097;
vec2 _pos0099;
vec2 _p0099;
vec2 _uv0099;
vec4 _res0099;
float _alpha0099;
vec2 _sincv0099;
float _mc0099;
vec2 _x0101;
vec3 _r0107;
float _x0115;
float _x0121;
float _x0123;
float _x0127;
vec2 _pos0131;
vec2 _p0131;
vec2 _uv0131;
vec4 _res0131;
float _alpha0131;
vec2 _sincv0131;
float _mc0131;
vec2 _x0133;
vec3 _r0139;
float _x0147;
float _x0153;
float _x0155;
float _x0159;
float _t0163;
float _t0165;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _sample0023 = 1.00000000E+00/_IN1._output_size1;
    _next0023 = vec2( 2.50000000E-01, 1.00000000E+00)/_IN1._texture_size3;
    _x0025 = vec2( 4.00000000E+00, 1.00000000E+00)*_IN1._texture_size3*gl_TexCoord[0].xy;
    _TMP24 = fract(_x0025);
    _sample0023 = _sample0023*vec2( 4.00000000E+00, 1.00000000E+00)*_IN1._texture_size3;
    if (_TMP24.x + _sample0023.x < 1.00000000E+00) { // if begin
        _l0023.x = _TMP24.x + _sample0023.x;
        _r0023.x = 0.00000000E+00;
    } else {
        _l0023.x = 1.00000000E+00 - _TMP24.x;
        _b0029 = (_TMP24.x + _sample0023.x) - 1.00000000E+00;
        _r0023.x = min(1.00000000E+00, _b0029);
    } // end if
    if (_TMP24.y + _sample0023.y < 1.00000000E+00) { // if begin
        _l0023.y = _TMP24.y + _sample0023.y;
        _r0023.y = 0.00000000E+00;
    } else {
        _l0023.y = 1.00000000E+00 - _TMP24.y;
        _b0031 = (_TMP24.y + _sample0023.y) - 1.00000000E+00;
        _r0023.y = min(1.00000000E+00, _b0031);
    } // end if
    _x0035 = gl_TexCoord[0].xy*_IN1._texture_size3;
    _pos0033 = floor(_x0035);
    _TMP5 = floor(_pos0033);
    _uv0033 = _TMP5/_IN1._texture_size3;
    _res0033 = texture2D(_decal, _uv0033);
    _r0041.x = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _res0033.xyz);
    _r0041.y = dot(vec3( -9.99099985E-02, -3.36089998E-01, 4.35999990E-01), _res0033.xyz);
    _r0041.z = dot(vec3( 6.15000010E-01, -5.58610022E-01, -5.63899986E-02), _res0033.xyz);
    _x0049 = gl_TexCoord[0].x*_IN1._texture_size3.x*4.00000000E+00;
    _TMP6 = floor(_x0049);
    _alpha0033 = (_TMP6/2.00000000E+00)*3.14199996E+00;
    _TMP7 = cos(_alpha0033);
    _TMP8 = sin(_alpha0033);
    _sincv0033 = vec2(_TMP7, _TMP8);
    _x0055 = _pos0033.y + 5.00000000E+00;
    _x0057 = _x0055/4.00000000E+00;
    _TMP12 = floor(_x0057);
    _TMP9 = _x0055 - 4.00000000E+00*_TMP12;
    if (_TMP9 < 2.00000000E+00) { // if begin
        _sincv0033.x = -_sincv0033.x;
    } // end if
    _x0061 = _pos0033.y/4.00000000E+00;
    _TMP12 = floor(_x0061);
    _TMP10 = _pos0033.y - 4.00000000E+00*_TMP12;
    if (_TMP10 >= 2.00000000E+00) { // if begin
        _sincv0033.y = -_sincv0033.y;
    } // end if
    _TMP11 = dot(_sincv0033, _r0041.zy);
    _mc0033 = 1.00000000E+00 + _TMP11/_r0041.x;
    _TMP0 = _res0033.xyz*_mc0033;
    _p0065 = gl_TexCoord[0].xy + vec2(_next0023.x, 0.00000000E+00);
    _x0067 = _p0065*_IN1._texture_size3;
    _pos0065 = floor(_x0067);
    _TMP5 = floor(_pos0065);
    _uv0065 = _TMP5/_IN1._texture_size3;
    _res0065 = texture2D(_decal, _uv0065);
    _r0073.x = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _res0065.xyz);
    _r0073.y = dot(vec3( -9.99099985E-02, -3.36089998E-01, 4.35999990E-01), _res0065.xyz);
    _r0073.z = dot(vec3( 6.15000010E-01, -5.58610022E-01, -5.63899986E-02), _res0065.xyz);
    _x0081 = _p0065.x*_IN1._texture_size3.x*4.00000000E+00;
    _TMP6 = floor(_x0081);
    _alpha0065 = (_TMP6/2.00000000E+00)*3.14199996E+00;
    _TMP7 = cos(_alpha0065);
    _TMP8 = sin(_alpha0065);
    _sincv0065 = vec2(_TMP7, _TMP8);
    _x0087 = _pos0065.y + 5.00000000E+00;
    _x0089 = _x0087/4.00000000E+00;
    _TMP12 = floor(_x0089);
    _TMP9 = _x0087 - 4.00000000E+00*_TMP12;
    if (_TMP9 < 2.00000000E+00) { // if begin
        _sincv0065.x = -_sincv0065.x;
    } // end if
    _x0093 = _pos0065.y/4.00000000E+00;
    _TMP12 = floor(_x0093);
    _TMP10 = _pos0065.y - 4.00000000E+00*_TMP12;
    if (_TMP10 >= 2.00000000E+00) { // if begin
        _sincv0065.y = -_sincv0065.y;
    } // end if
    _TMP11 = dot(_sincv0065, _r0073.zy);
    _mc0065 = 1.00000000E+00 + _TMP11/_r0073.x;
    _TMP1 = _res0065.xyz*_mc0065;
    _t0097 = _r0023.x/(_l0023.x + _r0023.x);
    _top0023 = _TMP0 + _t0097*(_TMP1 - _TMP0);
    _p0099 = gl_TexCoord[0].xy + vec2(0.00000000E+00, _next0023.y);
    _x0101 = _p0099*_IN1._texture_size3;
    _pos0099 = floor(_x0101);
    _TMP5 = floor(_pos0099);
    _uv0099 = _TMP5/_IN1._texture_size3;
    _res0099 = texture2D(_decal, _uv0099);
    _r0107.x = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _res0099.xyz);
    _r0107.y = dot(vec3( -9.99099985E-02, -3.36089998E-01, 4.35999990E-01), _res0099.xyz);
    _r0107.z = dot(vec3( 6.15000010E-01, -5.58610022E-01, -5.63899986E-02), _res0099.xyz);
    _x0115 = _p0099.x*_IN1._texture_size3.x*4.00000000E+00;
    _TMP6 = floor(_x0115);
    _alpha0099 = (_TMP6/2.00000000E+00)*3.14199996E+00;
    _TMP7 = cos(_alpha0099);
    _TMP8 = sin(_alpha0099);
    _sincv0099 = vec2(_TMP7, _TMP8);
    _x0121 = _pos0099.y + 5.00000000E+00;
    _x0123 = _x0121/4.00000000E+00;
    _TMP12 = floor(_x0123);
    _TMP9 = _x0121 - 4.00000000E+00*_TMP12;
    if (_TMP9 < 2.00000000E+00) { // if begin
        _sincv0099.x = -_sincv0099.x;
    } // end if
    _x0127 = _pos0099.y/4.00000000E+00;
    _TMP12 = floor(_x0127);
    _TMP10 = _pos0099.y - 4.00000000E+00*_TMP12;
    if (_TMP10 >= 2.00000000E+00) { // if begin
        _sincv0099.y = -_sincv0099.y;
    } // end if
    _TMP11 = dot(_sincv0099, _r0107.zy);
    _mc0099 = 1.00000000E+00 + _TMP11/_r0107.x;
    _TMP2 = _res0099.xyz*_mc0099;
    _p0131 = gl_TexCoord[0].xy + _next0023;
    _x0133 = _p0131*_IN1._texture_size3;
    _pos0131 = floor(_x0133);
    _TMP5 = floor(_pos0131);
    _uv0131 = _TMP5/_IN1._texture_size3;
    _res0131 = texture2D(_decal, _uv0131);
    _r0139.x = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _res0131.xyz);
    _r0139.y = dot(vec3( -9.99099985E-02, -3.36089998E-01, 4.35999990E-01), _res0131.xyz);
    _r0139.z = dot(vec3( 6.15000010E-01, -5.58610022E-01, -5.63899986E-02), _res0131.xyz);
    _x0147 = _p0131.x*_IN1._texture_size3.x*4.00000000E+00;
    _TMP6 = floor(_x0147);
    _alpha0131 = (_TMP6/2.00000000E+00)*3.14199996E+00;
    _TMP7 = cos(_alpha0131);
    _TMP8 = sin(_alpha0131);
    _sincv0131 = vec2(_TMP7, _TMP8);
    _x0153 = _pos0131.y + 5.00000000E+00;
    _x0155 = _x0153/4.00000000E+00;
    _TMP12 = floor(_x0155);
    _TMP9 = _x0153 - 4.00000000E+00*_TMP12;
    if (_TMP9 < 2.00000000E+00) { // if begin
        _sincv0131.x = -_sincv0131.x;
    } // end if
    _x0159 = _pos0131.y/4.00000000E+00;
    _TMP12 = floor(_x0159);
    _TMP10 = _pos0131.y - 4.00000000E+00*_TMP12;
    if (_TMP10 >= 2.00000000E+00) { // if begin
        _sincv0131.y = -_sincv0131.y;
    } // end if
    _TMP11 = dot(_sincv0131, _r0139.zy);
    _mc0131 = 1.00000000E+00 + _TMP11/_r0139.x;
    _TMP3 = _res0131.xyz*_mc0131;
    _t0163 = _r0023.x/(_l0023.x + _r0023.x);
    _bottom0023 = _TMP2 + _t0163*(_TMP3 - _TMP2);
    _t0165 = _r0023.y/(_l0023.y + _r0023.y);
    _TMP4 = _top0023 + _t0165*(_bottom0023 - _top0023);
    _TMP20 = vec4(_TMP4.x, _TMP4.y, _TMP4.z, 1.00000000E+00);
    gl_FragColor = _TMP20;
    return;
} // main end
