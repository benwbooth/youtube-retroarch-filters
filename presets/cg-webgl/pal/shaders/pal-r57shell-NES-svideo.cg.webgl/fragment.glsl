// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/pal/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: pal/shaders/pal-r57shell-NES-svideo.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.tex : TEXUNIT0
//semantic main_fragment.IN
//var sampler2D tex : TEXUNIT0 : _tex3 0 : 0 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN3._texture_size : 2 : 1
//var float2 IN.output_size :  : _IN3._output_size : 2 : 1
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float2 coords : $vin.TEXCOORD0 : TEX0 : 1 : 1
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
float _TMP10;
float _TMP9;
float _TMP8;
float _TMP7;
float _TMP11;
float _TMP6;
vec2 _TMP5;
uniform sampler2D _tex3;
uniform input _IN3;
vec2 _next0021;
vec2 _sample0021;
vec2 _l0021;
vec2 _r0021;
vec2 _TMP22;
vec2 _x0023;
float _b0027;
float _b0029;
vec2 _pos0031;
vec2 _uv0031;
vec4 _res0031;
vec3 _yuv0031;
float _alpha0031;
vec2 _x0033;
vec3 _r0039;
float _x0047;
float _x0049;
float _x0051;
vec2 _a0057;
vec2 _b0057;
vec3 _r0059;
vec2 _pos0067;
vec2 _p0067;
vec2 _uv0067;
vec4 _res0067;
vec3 _yuv0067;
float _alpha0067;
vec2 _x0069;
vec3 _r0075;
float _x0083;
float _x0085;
float _x0087;
vec2 _a0093;
vec2 _b0093;
vec3 _r0095;
vec3 _TMP102;
float _a0103;
vec2 _pos0107;
vec2 _p0107;
vec2 _uv0107;
vec4 _res0107;
vec3 _yuv0107;
float _alpha0107;
vec2 _x0109;
vec3 _r0115;
float _x0123;
float _x0125;
float _x0127;
vec2 _a0133;
vec2 _b0133;
vec3 _r0135;
vec2 _pos0143;
vec2 _p0143;
vec2 _uv0143;
vec4 _res0143;
vec3 _yuv0143;
float _alpha0143;
vec2 _x0145;
vec3 _r0151;
float _x0159;
float _x0161;
float _x0163;
vec2 _a0169;
vec2 _b0169;
vec3 _r0171;
vec3 _TMP178;
float _a0179;
vec3 _TMP182;
float _a0183;

 // main procedure, the original name was main_fragment
void main()
{


    _sample0021 = 1.00000000E+00/_IN3._output_size;
    _next0021 = vec2( 2.50000000E-01, 1.00000000E+00)/_IN3._texture_size;
    _x0023 = vec2( 4.00000000E+00, 1.00000000E+00)*_IN3._texture_size*gl_TexCoord[0].xy;
    _TMP22 = fract(_x0023);
    _sample0021 = _sample0021*vec2( 4.00000000E+00, 1.00000000E+00)*_IN3._texture_size;
    if (_TMP22.x + _sample0021.x < 1.00000000E+00) { // if begin
        _l0021.x = _TMP22.x + _sample0021.x;
        _r0021.x = 0.00000000E+00;
    } else {
        _l0021.x = 1.00000000E+00 - _TMP22.x;
        _b0027 = (_TMP22.x + _sample0021.x) - 1.00000000E+00;
        _r0021.x = min(1.00000000E+00, _b0027);
    } // end if
    if (_TMP22.y + _sample0021.y < 1.00000000E+00) { // if begin
        _l0021.y = _TMP22.y + _sample0021.y;
        _r0021.y = 0.00000000E+00;
    } else {
        _l0021.y = 1.00000000E+00 - _TMP22.y;
        _b0029 = (_TMP22.y + _sample0021.y) - 1.00000000E+00;
        _r0021.y = min(1.00000000E+00, _b0029);
    } // end if
    _x0033 = gl_TexCoord[0].xy*_IN3._texture_size;
    _pos0031 = floor(_x0033);
    _TMP5 = floor(_pos0031);
    _uv0031 = _TMP5/_IN3._texture_size;
    _res0031 = texture2D(_tex3, _uv0031);
    _r0039.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _res0031.xyz);
    _r0039.y = dot(vec3( -2.98999995E-01, -5.87000012E-01, 8.85999978E-01), _res0031.xyz);
    _r0039.z = dot(vec3( 7.00999975E-01, -5.87000012E-01, -1.14000000E-01), _res0031.xyz);
    _yuv0031 = _r0039;
    _x0047 = gl_TexCoord[0].y*_IN3._texture_size.y;
    _TMP6 = floor(_x0047);
    _alpha0031 = (gl_TexCoord[0].x*_IN3._texture_size.x*1.66666675E+00 + _TMP6*3.33344012E-01)*3.14199996E+00;
    _x0049 = gl_TexCoord[0].y*_IN3._texture_size.y;
    _x0051 = _x0049/2.00000000E+00;
    _TMP11 = floor(_x0051);
    _TMP7 = _x0049 - 2.00000000E+00*_TMP11;
    if (_TMP7 < 1.00000000E+00) { // if begin
        _alpha0031 = 3.14199996E+00 - _alpha0031;
    } // end if
    _TMP8 = sin(_alpha0031);
    _TMP9 = cos(_alpha0031);
    _a0057 = _r0039.yz*vec2( 4.92000014E-01, 8.76999974E-01);
    _b0057 = vec2(_TMP8, _TMP9);
    _TMP10 = dot(_a0057, _b0057);
    _yuv0031.x = _r0039.x + _TMP10;
    _r0059.x = dot(vec3( 1.00000000E+00, 0.00000000E+00, 1.00000000E+00), _yuv0031);
    _r0059.y = dot(vec3( 1.00000000E+00, -1.94207832E-01, -5.09369671E-01), _yuv0031);
    _r0059.z = dot(vec3( 1.00000000E+00, 1.00000000E+00, 0.00000000E+00), _yuv0031);
    _p0067 = gl_TexCoord[0].xy + vec2(_next0021.x, 0.00000000E+00);
    _x0069 = _p0067*_IN3._texture_size;
    _pos0067 = floor(_x0069);
    _TMP5 = floor(_pos0067);
    _uv0067 = _TMP5/_IN3._texture_size;
    _res0067 = texture2D(_tex3, _uv0067);
    _r0075.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _res0067.xyz);
    _r0075.y = dot(vec3( -2.98999995E-01, -5.87000012E-01, 8.85999978E-01), _res0067.xyz);
    _r0075.z = dot(vec3( 7.00999975E-01, -5.87000012E-01, -1.14000000E-01), _res0067.xyz);
    _yuv0067 = _r0075;
    _x0083 = _p0067.y*_IN3._texture_size.y;
    _TMP6 = floor(_x0083);
    _alpha0067 = (_p0067.x*_IN3._texture_size.x*1.66666675E+00 + _TMP6*3.33344012E-01)*3.14199996E+00;
    _x0085 = _p0067.y*_IN3._texture_size.y;
    _x0087 = _x0085/2.00000000E+00;
    _TMP11 = floor(_x0087);
    _TMP7 = _x0085 - 2.00000000E+00*_TMP11;
    if (_TMP7 < 1.00000000E+00) { // if begin
        _alpha0067 = 3.14199996E+00 - _alpha0067;
    } // end if
    _TMP8 = sin(_alpha0067);
    _TMP9 = cos(_alpha0067);
    _a0093 = _r0075.yz*vec2( 4.92000014E-01, 8.76999974E-01);
    _b0093 = vec2(_TMP8, _TMP9);
    _TMP10 = dot(_a0093, _b0093);
    _yuv0067.x = _r0075.x + _TMP10;
    _r0095.x = dot(vec3( 1.00000000E+00, 0.00000000E+00, 1.00000000E+00), _yuv0067);
    _r0095.y = dot(vec3( 1.00000000E+00, -1.94207832E-01, -5.09369671E-01), _yuv0067);
    _r0095.z = dot(vec3( 1.00000000E+00, 1.00000000E+00, 0.00000000E+00), _yuv0067);
    _a0103 = _r0021.x/(_l0021.x + _r0021.x);
    _TMP102 = _r0059 + _a0103*(_r0095 - _r0059);
    _p0107 = gl_TexCoord[0].xy + vec2(0.00000000E+00, _next0021.y);
    _x0109 = _p0107*_IN3._texture_size;
    _pos0107 = floor(_x0109);
    _TMP5 = floor(_pos0107);
    _uv0107 = _TMP5/_IN3._texture_size;
    _res0107 = texture2D(_tex3, _uv0107);
    _r0115.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _res0107.xyz);
    _r0115.y = dot(vec3( -2.98999995E-01, -5.87000012E-01, 8.85999978E-01), _res0107.xyz);
    _r0115.z = dot(vec3( 7.00999975E-01, -5.87000012E-01, -1.14000000E-01), _res0107.xyz);
    _yuv0107 = _r0115;
    _x0123 = _p0107.y*_IN3._texture_size.y;
    _TMP6 = floor(_x0123);
    _alpha0107 = (_p0107.x*_IN3._texture_size.x*1.66666675E+00 + _TMP6*3.33344012E-01)*3.14199996E+00;
    _x0125 = _p0107.y*_IN3._texture_size.y;
    _x0127 = _x0125/2.00000000E+00;
    _TMP11 = floor(_x0127);
    _TMP7 = _x0125 - 2.00000000E+00*_TMP11;
    if (_TMP7 < 1.00000000E+00) { // if begin
        _alpha0107 = 3.14199996E+00 - _alpha0107;
    } // end if
    _TMP8 = sin(_alpha0107);
    _TMP9 = cos(_alpha0107);
    _a0133 = _r0115.yz*vec2( 4.92000014E-01, 8.76999974E-01);
    _b0133 = vec2(_TMP8, _TMP9);
    _TMP10 = dot(_a0133, _b0133);
    _yuv0107.x = _r0115.x + _TMP10;
    _r0135.x = dot(vec3( 1.00000000E+00, 0.00000000E+00, 1.00000000E+00), _yuv0107);
    _r0135.y = dot(vec3( 1.00000000E+00, -1.94207832E-01, -5.09369671E-01), _yuv0107);
    _r0135.z = dot(vec3( 1.00000000E+00, 1.00000000E+00, 0.00000000E+00), _yuv0107);
    _p0143 = gl_TexCoord[0].xy + _next0021;
    _x0145 = _p0143*_IN3._texture_size;
    _pos0143 = floor(_x0145);
    _TMP5 = floor(_pos0143);
    _uv0143 = _TMP5/_IN3._texture_size;
    _res0143 = texture2D(_tex3, _uv0143);
    _r0151.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _res0143.xyz);
    _r0151.y = dot(vec3( -2.98999995E-01, -5.87000012E-01, 8.85999978E-01), _res0143.xyz);
    _r0151.z = dot(vec3( 7.00999975E-01, -5.87000012E-01, -1.14000000E-01), _res0143.xyz);
    _yuv0143 = _r0151;
    _x0159 = _p0143.y*_IN3._texture_size.y;
    _TMP6 = floor(_x0159);
    _alpha0143 = (_p0143.x*_IN3._texture_size.x*1.66666675E+00 + _TMP6*3.33344012E-01)*3.14199996E+00;
    _x0161 = _p0143.y*_IN3._texture_size.y;
    _x0163 = _x0161/2.00000000E+00;
    _TMP11 = floor(_x0163);
    _TMP7 = _x0161 - 2.00000000E+00*_TMP11;
    if (_TMP7 < 1.00000000E+00) { // if begin
        _alpha0143 = 3.14199996E+00 - _alpha0143;
    } // end if
    _TMP8 = sin(_alpha0143);
    _TMP9 = cos(_alpha0143);
    _a0169 = _r0151.yz*vec2( 4.92000014E-01, 8.76999974E-01);
    _b0169 = vec2(_TMP8, _TMP9);
    _TMP10 = dot(_a0169, _b0169);
    _yuv0143.x = _r0151.x + _TMP10;
    _r0171.x = dot(vec3( 1.00000000E+00, 0.00000000E+00, 1.00000000E+00), _yuv0143);
    _r0171.y = dot(vec3( 1.00000000E+00, -1.94207832E-01, -5.09369671E-01), _yuv0143);
    _r0171.z = dot(vec3( 1.00000000E+00, 1.00000000E+00, 0.00000000E+00), _yuv0143);
    _a0179 = _r0021.x/(_l0021.x + _r0021.x);
    _TMP178 = _r0135 + _a0179*(_r0171 - _r0135);
    _a0183 = _r0021.y/(_l0021.y + _r0021.y);
    _TMP182 = _TMP102 + _a0183*(_TMP178 - _TMP102);
    _ret_0 = vec4(_TMP182.x, _TMP182.y, _TMP182.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
