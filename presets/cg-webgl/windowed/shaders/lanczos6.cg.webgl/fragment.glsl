// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/windowed/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: windowed/shaders/lanczos6.cg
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
vec3 _TMP9;
vec3 _TMP8;
vec3 _TMP7;
vec3 _TMP6;
vec3 _TMP5;
vec3 _TMP4;
vec3 _TMP17;
vec3 _TMP16;
vec3 _TMP15;
vec3 _TMP14;
vec3 _TMP13;
vec4 _TMP22;
float _TMP3;
float _TMP2;
float _TMP1;
float _TMP0;
vec3 _TMP12;
vec3 _TMP11;
float _TMP21;
float _TMP20;
float _TMP19;
vec3 _TMP10;
uniform input _IN1;
vec2 _stepxy0030;
vec2 _pos0030;
vec2 _f0030;
vec3 _linetaps10030;
vec3 _linetaps20030;
vec3 _columntaps10030;
vec3 _columntaps20030;
float _suml0030;
float _sumc0030;
vec2 _xystart0030;
vec3 _xpos10030;
vec3 _xpos20030;
vec3 _TMP280030;
vec2 _x0032;
float _x0034;
vec3 _a0036;
vec3 _TMP37;
vec3 _x0050;
float _x0058;
vec3 _a0060;
vec3 _TMP61;
vec3 _x0074;
float _x0082;
vec3 _a0084;
vec3 _TMP85;
vec3 _x0098;
float _x0106;
vec3 _a0108;
vec3 _TMP109;
vec3 _x0122;
vec2 _c0142;
vec2 _c0146;
vec2 _c0150;
vec2 _c0154;
vec2 _c0158;
vec2 _c0162;
float _ypos0164;
vec2 _c0168;
vec2 _c0172;
vec2 _c0176;
vec2 _c0180;
vec2 _c0184;
vec2 _c0188;
float _ypos0190;
vec2 _c0194;
vec2 _c0198;
vec2 _c0202;
vec2 _c0206;
vec2 _c0210;
vec2 _c0214;
float _ypos0216;
vec2 _c0220;
vec2 _c0224;
vec2 _c0228;
vec2 _c0232;
vec2 _c0236;
vec2 _c0240;
float _ypos0242;
vec2 _c0246;
vec2 _c0250;
vec2 _c0254;
vec2 _c0258;
vec2 _c0262;
vec2 _c0266;
float _ypos0268;
vec2 _c0272;
vec2 _c0276;
vec2 _c0280;
vec2 _c0284;
vec2 _c0288;
vec2 _c0292;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _stepxy0030 = 1.00000000E+00/_IN1._texture_size1.xy;
    _pos0030 = gl_TexCoord[0].xy + _stepxy0030*5.00000000E-01;
    _x0032 = _pos0030/_stepxy0030;
    _f0030 = fract(_x0032);
    _x0034 = 5.00000000E-01 - _f0030.x*5.00000000E-01;
    _a0036 = 6.28318548E+00*vec3(_x0034 - 1.50000000E+00, _x0034 - 5.00000000E-01, _x0034 + 5.00000000E-01);
    _TMP10 = abs(_a0036);
    _TMP37 = max(_TMP10, vec3( 9.99999975E-06, 9.99999975E-06, 9.99999975E-06));
    _TMP19 = sin(_TMP37.x);
    _TMP20 = sin(_TMP37.y);
    _TMP21 = sin(_TMP37.z);
    _TMP11 = vec3(_TMP19, _TMP20, _TMP21);
    _x0050 = _TMP37/3.00000000E+00;
    _TMP19 = sin(_x0050.x);
    _TMP20 = sin(_x0050.y);
    _TMP21 = sin(_x0050.z);
    _TMP12 = vec3(_TMP19, _TMP20, _TMP21);
    _linetaps10030 = (_TMP11*_TMP12)/(_TMP37*_TMP37);
    _x0058 = 1.00000000E+00 - _f0030.x*5.00000000E-01;
    _a0060 = 6.28318548E+00*vec3(_x0058 - 1.50000000E+00, _x0058 - 5.00000000E-01, _x0058 + 5.00000000E-01);
    _TMP10 = abs(_a0060);
    _TMP61 = max(_TMP10, vec3( 9.99999975E-06, 9.99999975E-06, 9.99999975E-06));
    _TMP19 = sin(_TMP61.x);
    _TMP20 = sin(_TMP61.y);
    _TMP21 = sin(_TMP61.z);
    _TMP11 = vec3(_TMP19, _TMP20, _TMP21);
    _x0074 = _TMP61/3.00000000E+00;
    _TMP19 = sin(_x0074.x);
    _TMP20 = sin(_x0074.y);
    _TMP21 = sin(_x0074.z);
    _TMP12 = vec3(_TMP19, _TMP20, _TMP21);
    _linetaps20030 = (_TMP11*_TMP12)/(_TMP61*_TMP61);
    _x0082 = 5.00000000E-01 - _f0030.y*5.00000000E-01;
    _a0084 = 6.28318548E+00*vec3(_x0082 - 1.50000000E+00, _x0082 - 5.00000000E-01, _x0082 + 5.00000000E-01);
    _TMP10 = abs(_a0084);
    _TMP85 = max(_TMP10, vec3( 9.99999975E-06, 9.99999975E-06, 9.99999975E-06));
    _TMP19 = sin(_TMP85.x);
    _TMP20 = sin(_TMP85.y);
    _TMP21 = sin(_TMP85.z);
    _TMP11 = vec3(_TMP19, _TMP20, _TMP21);
    _x0098 = _TMP85/3.00000000E+00;
    _TMP19 = sin(_x0098.x);
    _TMP20 = sin(_x0098.y);
    _TMP21 = sin(_x0098.z);
    _TMP12 = vec3(_TMP19, _TMP20, _TMP21);
    _columntaps10030 = (_TMP11*_TMP12)/(_TMP85*_TMP85);
    _x0106 = 1.00000000E+00 - _f0030.y*5.00000000E-01;
    _a0108 = 6.28318548E+00*vec3(_x0106 - 1.50000000E+00, _x0106 - 5.00000000E-01, _x0106 + 5.00000000E-01);
    _TMP10 = abs(_a0108);
    _TMP109 = max(_TMP10, vec3( 9.99999975E-06, 9.99999975E-06, 9.99999975E-06));
    _TMP19 = sin(_TMP109.x);
    _TMP20 = sin(_TMP109.y);
    _TMP21 = sin(_TMP109.z);
    _TMP11 = vec3(_TMP19, _TMP20, _TMP21);
    _x0122 = _TMP109/3.00000000E+00;
    _TMP19 = sin(_x0122.x);
    _TMP20 = sin(_x0122.y);
    _TMP21 = sin(_x0122.z);
    _TMP12 = vec3(_TMP19, _TMP20, _TMP21);
    _columntaps20030 = (_TMP11*_TMP12)/(_TMP109*_TMP109);
    _TMP0 = dot(_linetaps10030, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP1 = dot(_linetaps20030, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _suml0030 = _TMP0 + _TMP1;
    _TMP2 = dot(_columntaps10030, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _TMP3 = dot(_columntaps20030, vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _sumc0030 = _TMP2 + _TMP3;
    _linetaps10030 = _linetaps10030/_suml0030;
    _linetaps20030 = _linetaps20030/_suml0030;
    _columntaps10030 = _columntaps10030/_sumc0030;
    _columntaps20030 = _columntaps20030/_sumc0030;
    _xystart0030 = (-2.50000000E+00 - _f0030)*_stepxy0030 + _pos0030;
    _xpos10030 = vec3(_xystart0030.x, _xystart0030.x + _stepxy0030.x, _xystart0030.x + _stepxy0030.x*2.00000000E+00);
    _xpos20030 = vec3(_xystart0030.x + _stepxy0030.x*3.00000000E+00, _xystart0030.x + _stepxy0030.x*4.00000000E+00, _xystart0030.x + _stepxy0030.x*5.00000000E+00);
    _c0142 = vec2(_xpos10030.x, _xystart0030.y);
    _TMP22 = texture2D(_decal, _c0142);
    _TMP13 = _TMP22.xyz;
    _c0146 = vec2(_xpos10030.y, _xystart0030.y);
    _TMP22 = texture2D(_decal, _c0146);
    _TMP14 = _TMP22.xyz;
    _c0150 = vec2(_xpos10030.z, _xystart0030.y);
    _TMP22 = texture2D(_decal, _c0150);
    _TMP15 = _TMP22.xyz;
    _c0154 = vec2(_xpos20030.x, _xystart0030.y);
    _TMP22 = texture2D(_decal, _c0154);
    _TMP16 = _TMP22.xyz;
    _c0158 = vec2(_xpos20030.y, _xystart0030.y);
    _TMP22 = texture2D(_decal, _c0158);
    _TMP17 = _TMP22.xyz;
    _c0162 = vec2(_xpos20030.z, _xystart0030.y);
    _TMP22 = texture2D(_decal, _c0162);
    _TMP4 = _TMP13*_linetaps10030.x + _TMP14*_linetaps20030.x + _TMP15*_linetaps10030.y + _TMP16*_linetaps20030.y + _TMP17*_linetaps10030.z + _TMP22.xyz*_linetaps20030.z;
    _ypos0164 = _xystart0030.y + _stepxy0030.y;
    _c0168 = vec2(_xpos10030.x, _ypos0164);
    _TMP22 = texture2D(_decal, _c0168);
    _TMP13 = _TMP22.xyz;
    _c0172 = vec2(_xpos10030.y, _ypos0164);
    _TMP22 = texture2D(_decal, _c0172);
    _TMP14 = _TMP22.xyz;
    _c0176 = vec2(_xpos10030.z, _ypos0164);
    _TMP22 = texture2D(_decal, _c0176);
    _TMP15 = _TMP22.xyz;
    _c0180 = vec2(_xpos20030.x, _ypos0164);
    _TMP22 = texture2D(_decal, _c0180);
    _TMP16 = _TMP22.xyz;
    _c0184 = vec2(_xpos20030.y, _ypos0164);
    _TMP22 = texture2D(_decal, _c0184);
    _TMP17 = _TMP22.xyz;
    _c0188 = vec2(_xpos20030.z, _ypos0164);
    _TMP22 = texture2D(_decal, _c0188);
    _TMP5 = _TMP13*_linetaps10030.x + _TMP14*_linetaps20030.x + _TMP15*_linetaps10030.y + _TMP16*_linetaps20030.y + _TMP17*_linetaps10030.z + _TMP22.xyz*_linetaps20030.z;
    _ypos0190 = _xystart0030.y + _stepxy0030.y*2.00000000E+00;
    _c0194 = vec2(_xpos10030.x, _ypos0190);
    _TMP22 = texture2D(_decal, _c0194);
    _TMP13 = _TMP22.xyz;
    _c0198 = vec2(_xpos10030.y, _ypos0190);
    _TMP22 = texture2D(_decal, _c0198);
    _TMP14 = _TMP22.xyz;
    _c0202 = vec2(_xpos10030.z, _ypos0190);
    _TMP22 = texture2D(_decal, _c0202);
    _TMP15 = _TMP22.xyz;
    _c0206 = vec2(_xpos20030.x, _ypos0190);
    _TMP22 = texture2D(_decal, _c0206);
    _TMP16 = _TMP22.xyz;
    _c0210 = vec2(_xpos20030.y, _ypos0190);
    _TMP22 = texture2D(_decal, _c0210);
    _TMP17 = _TMP22.xyz;
    _c0214 = vec2(_xpos20030.z, _ypos0190);
    _TMP22 = texture2D(_decal, _c0214);
    _TMP6 = _TMP13*_linetaps10030.x + _TMP14*_linetaps20030.x + _TMP15*_linetaps10030.y + _TMP16*_linetaps20030.y + _TMP17*_linetaps10030.z + _TMP22.xyz*_linetaps20030.z;
    _ypos0216 = _xystart0030.y + _stepxy0030.y*3.00000000E+00;
    _c0220 = vec2(_xpos10030.x, _ypos0216);
    _TMP22 = texture2D(_decal, _c0220);
    _TMP13 = _TMP22.xyz;
    _c0224 = vec2(_xpos10030.y, _ypos0216);
    _TMP22 = texture2D(_decal, _c0224);
    _TMP14 = _TMP22.xyz;
    _c0228 = vec2(_xpos10030.z, _ypos0216);
    _TMP22 = texture2D(_decal, _c0228);
    _TMP15 = _TMP22.xyz;
    _c0232 = vec2(_xpos20030.x, _ypos0216);
    _TMP22 = texture2D(_decal, _c0232);
    _TMP16 = _TMP22.xyz;
    _c0236 = vec2(_xpos20030.y, _ypos0216);
    _TMP22 = texture2D(_decal, _c0236);
    _TMP17 = _TMP22.xyz;
    _c0240 = vec2(_xpos20030.z, _ypos0216);
    _TMP22 = texture2D(_decal, _c0240);
    _TMP7 = _TMP13*_linetaps10030.x + _TMP14*_linetaps20030.x + _TMP15*_linetaps10030.y + _TMP16*_linetaps20030.y + _TMP17*_linetaps10030.z + _TMP22.xyz*_linetaps20030.z;
    _ypos0242 = _xystart0030.y + _stepxy0030.y*4.00000000E+00;
    _c0246 = vec2(_xpos10030.x, _ypos0242);
    _TMP22 = texture2D(_decal, _c0246);
    _TMP13 = _TMP22.xyz;
    _c0250 = vec2(_xpos10030.y, _ypos0242);
    _TMP22 = texture2D(_decal, _c0250);
    _TMP14 = _TMP22.xyz;
    _c0254 = vec2(_xpos10030.z, _ypos0242);
    _TMP22 = texture2D(_decal, _c0254);
    _TMP15 = _TMP22.xyz;
    _c0258 = vec2(_xpos20030.x, _ypos0242);
    _TMP22 = texture2D(_decal, _c0258);
    _TMP16 = _TMP22.xyz;
    _c0262 = vec2(_xpos20030.y, _ypos0242);
    _TMP22 = texture2D(_decal, _c0262);
    _TMP17 = _TMP22.xyz;
    _c0266 = vec2(_xpos20030.z, _ypos0242);
    _TMP22 = texture2D(_decal, _c0266);
    _TMP8 = _TMP13*_linetaps10030.x + _TMP14*_linetaps20030.x + _TMP15*_linetaps10030.y + _TMP16*_linetaps20030.y + _TMP17*_linetaps10030.z + _TMP22.xyz*_linetaps20030.z;
    _ypos0268 = _xystart0030.y + _stepxy0030.y*5.00000000E+00;
    _c0272 = vec2(_xpos10030.x, _ypos0268);
    _TMP22 = texture2D(_decal, _c0272);
    _TMP13 = _TMP22.xyz;
    _c0276 = vec2(_xpos10030.y, _ypos0268);
    _TMP22 = texture2D(_decal, _c0276);
    _TMP14 = _TMP22.xyz;
    _c0280 = vec2(_xpos10030.z, _ypos0268);
    _TMP22 = texture2D(_decal, _c0280);
    _TMP15 = _TMP22.xyz;
    _c0284 = vec2(_xpos20030.x, _ypos0268);
    _TMP22 = texture2D(_decal, _c0284);
    _TMP16 = _TMP22.xyz;
    _c0288 = vec2(_xpos20030.y, _ypos0268);
    _TMP22 = texture2D(_decal, _c0288);
    _TMP17 = _TMP22.xyz;
    _c0292 = vec2(_xpos20030.z, _ypos0268);
    _TMP22 = texture2D(_decal, _c0292);
    _TMP9 = _TMP13*_linetaps10030.x + _TMP14*_linetaps20030.x + _TMP15*_linetaps10030.y + _TMP16*_linetaps20030.y + _TMP17*_linetaps10030.z + _TMP22.xyz*_linetaps20030.z;
    _TMP280030 = _TMP4*_columntaps10030.x + _TMP5*_columntaps20030.x + _TMP6*_columntaps10030.y + _TMP7*_columntaps20030.y + _TMP8*_columntaps10030.z + _TMP9*_columntaps20030.z;
    _ret_0 = vec4(_TMP280030.x, _TMP280030.y, _TMP280030.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
