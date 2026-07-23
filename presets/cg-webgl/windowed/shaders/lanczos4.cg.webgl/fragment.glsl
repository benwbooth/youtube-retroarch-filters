// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/windowed/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: windowed/shaders/lanczos4.cg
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
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size2;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size3;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord1;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP11;
vec3 _TMP10;
vec3 _TMP9;
vec4 _TMP17;
float _TMP8;
vec4 _TMP7;
vec4 _TMP6;
float _TMP16;
float _TMP15;
float _TMP14;
float _TMP13;
vec4 _TMP5;
uniform input _IN1;
vec2 _stepxy0027;
vec2 _pos0027;
vec2 _f0027;
vec2 _xystart0027;
vec4 _xpos0027;
vec4 _linetaps0027;
vec4 _columntaps0027;
vec2 _x0029;
vec4 _ret0031;
vec4 _a0033;
vec4 _TMP34;
vec4 _x0049;
vec4 _ret0061;
vec4 _a0063;
vec4 _TMP64;
vec4 _x0079;
vec2 _c0095;
vec2 _c0099;
vec2 _c0103;
vec2 _c0107;
vec3 _r0109;
float _ypos0111;
vec2 _c0115;
vec2 _c0119;
vec2 _c0123;
vec2 _c0127;
vec3 _r0129;
float _ypos0131;
vec2 _c0135;
vec2 _c0139;
vec2 _c0143;
vec2 _c0147;
vec3 _r0149;
float _ypos0151;
vec2 _c0155;
vec2 _c0159;
vec2 _c0163;
vec2 _c0167;
vec3 _r0169;
vec3 _r0171;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _stepxy0027 = 1.00000000E+00/_IN1._texture_size1.xy;
    _pos0027 = gl_TexCoord[0].xy + _stepxy0027*5.00000000E-01;
    _x0029 = _pos0027/_stepxy0027;
    _f0027 = fract(_x0029);
    _xystart0027 = (-1.50000000E+00 - _f0027)*_stepxy0027 + _pos0027;
    _xpos0027 = vec4(_xystart0027.x, _xystart0027.x + _stepxy0027.x, _xystart0027.x + _stepxy0027.x*2.00000000E+00, _xystart0027.x + _stepxy0027.x*3.00000000E+00);
    _a0033 = 3.14159274E+00*vec4(1.00000000E+00 + _f0027.x, _f0027.x, 1.00000000E+00 - _f0027.x, 2.00000000E+00 - _f0027.x);
    _TMP5 = abs(_a0033);
    _TMP34 = max(_TMP5, vec4( 9.99999975E-06, 9.99999975E-06, 9.99999975E-06, 9.99999975E-06));
    _TMP13 = sin(_TMP34.x);
    _TMP14 = sin(_TMP34.y);
    _TMP15 = sin(_TMP34.z);
    _TMP16 = sin(_TMP34.w);
    _TMP6 = vec4(_TMP13, _TMP14, _TMP15, _TMP16);
    _x0049 = _TMP34/2.00000000E+00;
    _TMP13 = sin(_x0049.x);
    _TMP14 = sin(_x0049.y);
    _TMP15 = sin(_x0049.z);
    _TMP16 = sin(_x0049.w);
    _TMP7 = vec4(_TMP13, _TMP14, _TMP15, _TMP16);
    _ret0031 = (_TMP6*_TMP7)/(_TMP34*_TMP34);
    _TMP8 = dot(_ret0031, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _linetaps0027 = _ret0031/_TMP8;
    _a0063 = 3.14159274E+00*vec4(1.00000000E+00 + _f0027.y, _f0027.y, 1.00000000E+00 - _f0027.y, 2.00000000E+00 - _f0027.y);
    _TMP5 = abs(_a0063);
    _TMP64 = max(_TMP5, vec4( 9.99999975E-06, 9.99999975E-06, 9.99999975E-06, 9.99999975E-06));
    _TMP13 = sin(_TMP64.x);
    _TMP14 = sin(_TMP64.y);
    _TMP15 = sin(_TMP64.z);
    _TMP16 = sin(_TMP64.w);
    _TMP6 = vec4(_TMP13, _TMP14, _TMP15, _TMP16);
    _x0079 = _TMP64/2.00000000E+00;
    _TMP13 = sin(_x0079.x);
    _TMP14 = sin(_x0079.y);
    _TMP15 = sin(_x0079.z);
    _TMP16 = sin(_x0079.w);
    _TMP7 = vec4(_TMP13, _TMP14, _TMP15, _TMP16);
    _ret0061 = (_TMP6*_TMP7)/(_TMP64*_TMP64);
    _TMP8 = dot(_ret0061, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _columntaps0027 = _ret0061/_TMP8;
    _c0095 = vec2(_xpos0027.x, _xystart0027.y);
    _TMP17 = texture2D(_decal, _c0095);
    _TMP9 = _TMP17.xyz;
    _c0099 = vec2(_xpos0027.y, _xystart0027.y);
    _TMP17 = texture2D(_decal, _c0099);
    _TMP10 = _TMP17.xyz;
    _c0103 = vec2(_xpos0027.z, _xystart0027.y);
    _TMP17 = texture2D(_decal, _c0103);
    _TMP11 = _TMP17.xyz;
    _c0107 = vec2(_xpos0027.w, _xystart0027.y);
    _TMP17 = texture2D(_decal, _c0107);
    _r0109 = _linetaps0027.x*_TMP9;
    _r0109 = _r0109 + _linetaps0027.y*_TMP10;
    _r0109 = _r0109 + _linetaps0027.z*_TMP11;
    _r0109 = _r0109 + _linetaps0027.w*_TMP17.xyz;
    _ypos0111 = _xystart0027.y + _stepxy0027.y;
    _c0115 = vec2(_xpos0027.x, _ypos0111);
    _TMP17 = texture2D(_decal, _c0115);
    _TMP9 = _TMP17.xyz;
    _c0119 = vec2(_xpos0027.y, _ypos0111);
    _TMP17 = texture2D(_decal, _c0119);
    _TMP10 = _TMP17.xyz;
    _c0123 = vec2(_xpos0027.z, _ypos0111);
    _TMP17 = texture2D(_decal, _c0123);
    _TMP11 = _TMP17.xyz;
    _c0127 = vec2(_xpos0027.w, _ypos0111);
    _TMP17 = texture2D(_decal, _c0127);
    _r0129 = _linetaps0027.x*_TMP9;
    _r0129 = _r0129 + _linetaps0027.y*_TMP10;
    _r0129 = _r0129 + _linetaps0027.z*_TMP11;
    _r0129 = _r0129 + _linetaps0027.w*_TMP17.xyz;
    _ypos0131 = _xystart0027.y + _stepxy0027.y*2.00000000E+00;
    _c0135 = vec2(_xpos0027.x, _ypos0131);
    _TMP17 = texture2D(_decal, _c0135);
    _TMP9 = _TMP17.xyz;
    _c0139 = vec2(_xpos0027.y, _ypos0131);
    _TMP17 = texture2D(_decal, _c0139);
    _TMP10 = _TMP17.xyz;
    _c0143 = vec2(_xpos0027.z, _ypos0131);
    _TMP17 = texture2D(_decal, _c0143);
    _TMP11 = _TMP17.xyz;
    _c0147 = vec2(_xpos0027.w, _ypos0131);
    _TMP17 = texture2D(_decal, _c0147);
    _r0149 = _linetaps0027.x*_TMP9;
    _r0149 = _r0149 + _linetaps0027.y*_TMP10;
    _r0149 = _r0149 + _linetaps0027.z*_TMP11;
    _r0149 = _r0149 + _linetaps0027.w*_TMP17.xyz;
    _ypos0151 = _xystart0027.y + _stepxy0027.y*3.00000000E+00;
    _c0155 = vec2(_xpos0027.x, _ypos0151);
    _TMP17 = texture2D(_decal, _c0155);
    _TMP9 = _TMP17.xyz;
    _c0159 = vec2(_xpos0027.y, _ypos0151);
    _TMP17 = texture2D(_decal, _c0159);
    _TMP10 = _TMP17.xyz;
    _c0163 = vec2(_xpos0027.z, _ypos0151);
    _TMP17 = texture2D(_decal, _c0163);
    _TMP11 = _TMP17.xyz;
    _c0167 = vec2(_xpos0027.w, _ypos0151);
    _TMP17 = texture2D(_decal, _c0167);
    _r0169 = _linetaps0027.x*_TMP9;
    _r0169 = _r0169 + _linetaps0027.y*_TMP10;
    _r0169 = _r0169 + _linetaps0027.z*_TMP11;
    _r0169 = _r0169 + _linetaps0027.w*_TMP17.xyz;
    _r0171 = _columntaps0027.x*_r0109;
    _r0171 = _r0171 + _columntaps0027.y*_r0129;
    _r0171 = _r0171 + _columntaps0027.z*_r0149;
    _r0171 = _r0171 + _columntaps0027.w*_r0169;
    _ret_0 = vec4(_r0171.x, _r0171.y, _r0171.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
