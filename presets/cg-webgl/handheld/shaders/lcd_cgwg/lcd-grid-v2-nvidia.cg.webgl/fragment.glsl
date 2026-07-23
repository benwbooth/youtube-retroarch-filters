// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/lcd_cgwg -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/lcd_cgwg/lcd-grid-v2-nvidia.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic RSUBPIX_R
//semantic RSUBPIX_G
//semantic RSUBPIX_B
//semantic GSUBPIX_R
//semantic GSUBPIX_G
//semantic GSUBPIX_B
//semantic BSUBPIX_R
//semantic BSUBPIX_G
//semantic BSUBPIX_B
//semantic gain
//semantic gamma
//semantic blacklevel
//semantic ambient
//semantic BGR
//semantic coeffs_x
//semantic coeffs_y
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size1 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float RSUBPIX_R :  : _RSUBPIX_R : -1 : 1
//var float RSUBPIX_G :  : _RSUBPIX_G : -1 : 1
//var float RSUBPIX_B :  : _RSUBPIX_B : -1 : 1
//var float GSUBPIX_R :  : _GSUBPIX_R : -1 : 1
//var float GSUBPIX_G :  : _GSUBPIX_G : -1 : 1
//var float GSUBPIX_B :  : _GSUBPIX_B : -1 : 1
//var float BSUBPIX_R :  : _BSUBPIX_R : -1 : 1
//var float BSUBPIX_G :  : _BSUBPIX_G : -1 : 1
//var float BSUBPIX_B :  : _BSUBPIX_B : -1 : 1
//var float gain :  : _gain : -1 : 1
//var float gamma :  : _gamma : -1 : 1
//var float blacklevel :  : _blacklevel : -1 : 1
//var float ambient :  : _ambient : -1 : 1
//var float BGR :  : _BGR : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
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
    vec2 _texCoord1;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP16;
float _TMP19;
float _TMP18;
float _TMP17;
vec3 _TMP15;
vec4 _TMP14;
vec3 _TMP13;
vec4 _TMP12;
vec3 _TMP11;
vec4 _TMP10;
vec3 _TMP9;
vec4 _TMP8;
float _TMP22;
float _TMP7;
float _TMP6;
float _TMP5;
float _TMP4;
float _TMP3;
float _TMP2;
vec2 _TMP1;
uniform input _IN1;
vec2 _texelSize0046;
vec2 _range0046;
vec3 _cred0046;
vec3 _cgreen0046;
vec3 _cblue0046;
ivec2 _tli0046;
float _subpix0046;
float _rsubpix0046;
vec3 _lcol0046;
vec3 _rcol0046;
float _tcol0046;
float _bcol0046;
vec3 _topLeftColor0046;
vec3 _bottomRightColor0046;
vec3 _bottomLeftColor0046;
vec3 _topRightColor0046;
vec3 _averageColor0046;
vec3 _a0048;
vec3 _a0056;
vec3 _a0064;
vec2 _x0072;
float _x0074;
float _TMP75;
float _x0076;
float _TMP81;
float _x0082;
float _z20088;
float _zn0088;
float _ret0088;
float _z20090;
float _zn0090;
float _ret0090;
float _TMP93;
float _x0094;
float _TMP99;
float _x0100;
float _z20106;
float _zn0106;
float _ret0106;
float _z20108;
float _zn0108;
float _ret0108;
float _x0110;
float _TMP111;
float _x0112;
float _TMP117;
float _x0118;
float _z20124;
float _zn0124;
float _ret0124;
float _z20126;
float _zn0126;
float _ret0126;
float _x0128;
float _TMP129;
float _x0130;
float _TMP135;
float _x0136;
float _z20142;
float _zn0142;
float _ret0142;
float _z20144;
float _zn0144;
float _ret0144;
float _x0146;
float _TMP147;
float _x0148;
float _TMP153;
float _x0154;
float _z20160;
float _zn0160;
float _ret0160;
float _z20162;
float _zn0162;
float _ret0162;
float _x0164;
float _TMP165;
float _x0166;
float _TMP171;
float _x0172;
float _z20178;
float _zn0178;
float _ret0178;
float _z20180;
float _zn0180;
float _ret0180;
float _TMP183;
float _x0184;
float _TMP189;
float _x0190;
float _z20196;
float _zn0196;
float _ret0196;
float _z20198;
float _zn0198;
float _ret0198;
float _x0200;
float _TMP201;
float _x0202;
float _TMP207;
float _x0208;
float _z20214;
float _zn0214;
float _ret0214;
float _z20216;
float _zn0216;
float _ret0216;
vec2 _c0218;
vec3 _a0220;
vec2 _c0228;
vec3 _a0230;
vec2 _c0238;
vec3 _a0240;
vec2 _c0248;
vec3 _a0250;
vec3 _r0258;
uniform sampler2D _decal;
uniform float _RSUBPIX_R;
uniform float _RSUBPIX_G;
uniform float _RSUBPIX_B;
uniform float _GSUBPIX_R;
uniform float _GSUBPIX_G;
uniform float _GSUBPIX_B;
uniform float _BSUBPIX_R;
uniform float _BSUBPIX_G;
uniform float _BSUBPIX_B;
uniform float _gain;
uniform float _gamma;
uniform float _blacklevel;
uniform float _ambient;
uniform float _BGR;

 // main procedure, the original name was main_fragment
void main()
{


    _texelSize0046 = 1.00000000E+00/_IN1._texture_size1;
    _range0046 = _IN1._video_size1/(_IN1._output_size1*_IN1._texture_size1);
    _a0048 = vec3(_RSUBPIX_R, _RSUBPIX_G, _RSUBPIX_B);
    _TMP17 = pow(_a0048.x, 2.20000005E+00);
    _TMP18 = pow(_a0048.y, 2.20000005E+00);
    _TMP19 = pow(_a0048.z, 2.20000005E+00);
    _cred0046 = vec3(_TMP17, _TMP18, _TMP19);
    _a0056 = vec3(_GSUBPIX_R, _GSUBPIX_G, _GSUBPIX_B);
    _TMP17 = pow(_a0056.x, 2.20000005E+00);
    _TMP18 = pow(_a0056.y, 2.20000005E+00);
    _TMP19 = pow(_a0056.z, 2.20000005E+00);
    _cgreen0046 = vec3(_TMP17, _TMP18, _TMP19);
    _a0064 = vec3(_BSUBPIX_R, _BSUBPIX_G, _BSUBPIX_B);
    _TMP17 = pow(_a0064.x, 2.20000005E+00);
    _TMP18 = pow(_a0064.y, 2.20000005E+00);
    _TMP19 = pow(_a0064.z, 2.20000005E+00);
    _cblue0046 = vec3(_TMP17, _TMP18, _TMP19);
    _x0072 = gl_TexCoord[0].xy/_texelSize0046 - vec2( 4.99900013E-01, 4.99900013E-01);
    _TMP1 = floor(_x0072);
    _tli0046 = ivec2(int(_TMP1.x), int(_TMP1.y));
    _subpix0046 = ((gl_TexCoord[0].x/_texelSize0046.x - 4.99900013E-01) - float(_tli0046.x))*3.00000000E+00;
    _rsubpix0046 = (_range0046.x/_texelSize0046.x)*3.00000000E+00;
    _x0074 = _subpix0046 + 1.00000000E+00;
    _x0076 = (_x0074 - _rsubpix0046*5.00000000E-01)/1.50000000E+00;
    _TMP22 = min(1.00000000E+00, _x0076);
    _TMP75 = max(-1.00000000E+00, _TMP22);
    _x0082 = (_x0074 + _rsubpix0046*5.00000000E-01)/1.50000000E+00;
    _TMP22 = min(1.00000000E+00, _x0082);
    _TMP81 = max(-1.00000000E+00, _TMP22);
    _z20088 = _TMP81*_TMP81;
    _zn0088 = _TMP81*_z20088;
    _ret0088 = _TMP81 + _zn0088*-6.66666687E-01;
    _zn0088 = _zn0088*_z20088;
    _ret0088 = _ret0088 + _zn0088*-2.00000003E-01;
    _zn0088 = _zn0088*_z20088;
    _ret0088 = _ret0088 + _zn0088*5.71428597E-01;
    _zn0088 = _zn0088*_z20088;
    _ret0088 = _ret0088 + _zn0088*-1.11111112E-01;
    _zn0088 = _zn0088*_z20088;
    _ret0088 = _ret0088 + _zn0088*-1.81818187E-01;
    _zn0088 = _zn0088*_z20088;
    _ret0088 = _ret0088 + _zn0088*7.69230798E-02;
    _z20090 = _TMP75*_TMP75;
    _zn0090 = _TMP75*_z20090;
    _ret0090 = _TMP75 + _zn0090*-6.66666687E-01;
    _zn0090 = _zn0090*_z20090;
    _ret0090 = _ret0090 + _zn0090*-2.00000003E-01;
    _zn0090 = _zn0090*_z20090;
    _ret0090 = _ret0090 + _zn0090*5.71428597E-01;
    _zn0090 = _zn0090*_z20090;
    _ret0090 = _ret0090 + _zn0090*-1.11111112E-01;
    _zn0090 = _zn0090*_z20090;
    _ret0090 = _ret0090 + _zn0090*-1.81818187E-01;
    _zn0090 = _zn0090*_z20090;
    _ret0090 = _ret0090 + _zn0090*7.69230798E-02;
    _TMP2 = (1.50000000E+00*(_ret0088 - _ret0090))/_rsubpix0046;
    _x0094 = (_subpix0046 - _rsubpix0046*5.00000000E-01)/1.50000000E+00;
    _TMP22 = min(1.00000000E+00, _x0094);
    _TMP93 = max(-1.00000000E+00, _TMP22);
    _x0100 = (_subpix0046 + _rsubpix0046*5.00000000E-01)/1.50000000E+00;
    _TMP22 = min(1.00000000E+00, _x0100);
    _TMP99 = max(-1.00000000E+00, _TMP22);
    _z20106 = _TMP99*_TMP99;
    _zn0106 = _TMP99*_z20106;
    _ret0106 = _TMP99 + _zn0106*-6.66666687E-01;
    _zn0106 = _zn0106*_z20106;
    _ret0106 = _ret0106 + _zn0106*-2.00000003E-01;
    _zn0106 = _zn0106*_z20106;
    _ret0106 = _ret0106 + _zn0106*5.71428597E-01;
    _zn0106 = _zn0106*_z20106;
    _ret0106 = _ret0106 + _zn0106*-1.11111112E-01;
    _zn0106 = _zn0106*_z20106;
    _ret0106 = _ret0106 + _zn0106*-1.81818187E-01;
    _zn0106 = _zn0106*_z20106;
    _ret0106 = _ret0106 + _zn0106*7.69230798E-02;
    _z20108 = _TMP93*_TMP93;
    _zn0108 = _TMP93*_z20108;
    _ret0108 = _TMP93 + _zn0108*-6.66666687E-01;
    _zn0108 = _zn0108*_z20108;
    _ret0108 = _ret0108 + _zn0108*-2.00000003E-01;
    _zn0108 = _zn0108*_z20108;
    _ret0108 = _ret0108 + _zn0108*5.71428597E-01;
    _zn0108 = _zn0108*_z20108;
    _ret0108 = _ret0108 + _zn0108*-1.11111112E-01;
    _zn0108 = _zn0108*_z20108;
    _ret0108 = _ret0108 + _zn0108*-1.81818187E-01;
    _zn0108 = _zn0108*_z20108;
    _ret0108 = _ret0108 + _zn0108*7.69230798E-02;
    _TMP3 = (1.50000000E+00*(_ret0106 - _ret0108))/_rsubpix0046;
    _x0110 = _subpix0046 - 1.00000000E+00;
    _x0112 = (_x0110 - _rsubpix0046*5.00000000E-01)/1.50000000E+00;
    _TMP22 = min(1.00000000E+00, _x0112);
    _TMP111 = max(-1.00000000E+00, _TMP22);
    _x0118 = (_x0110 + _rsubpix0046*5.00000000E-01)/1.50000000E+00;
    _TMP22 = min(1.00000000E+00, _x0118);
    _TMP117 = max(-1.00000000E+00, _TMP22);
    _z20124 = _TMP117*_TMP117;
    _zn0124 = _TMP117*_z20124;
    _ret0124 = _TMP117 + _zn0124*-6.66666687E-01;
    _zn0124 = _zn0124*_z20124;
    _ret0124 = _ret0124 + _zn0124*-2.00000003E-01;
    _zn0124 = _zn0124*_z20124;
    _ret0124 = _ret0124 + _zn0124*5.71428597E-01;
    _zn0124 = _zn0124*_z20124;
    _ret0124 = _ret0124 + _zn0124*-1.11111112E-01;
    _zn0124 = _zn0124*_z20124;
    _ret0124 = _ret0124 + _zn0124*-1.81818187E-01;
    _zn0124 = _zn0124*_z20124;
    _ret0124 = _ret0124 + _zn0124*7.69230798E-02;
    _z20126 = _TMP111*_TMP111;
    _zn0126 = _TMP111*_z20126;
    _ret0126 = _TMP111 + _zn0126*-6.66666687E-01;
    _zn0126 = _zn0126*_z20126;
    _ret0126 = _ret0126 + _zn0126*-2.00000003E-01;
    _zn0126 = _zn0126*_z20126;
    _ret0126 = _ret0126 + _zn0126*5.71428597E-01;
    _zn0126 = _zn0126*_z20126;
    _ret0126 = _ret0126 + _zn0126*-1.11111112E-01;
    _zn0126 = _zn0126*_z20126;
    _ret0126 = _ret0126 + _zn0126*-1.81818187E-01;
    _zn0126 = _zn0126*_z20126;
    _ret0126 = _ret0126 + _zn0126*7.69230798E-02;
    _TMP4 = (1.50000000E+00*(_ret0124 - _ret0126))/_rsubpix0046;
    _lcol0046 = vec3(_TMP2, _TMP3, _TMP4);
    _x0128 = _subpix0046 - 2.00000000E+00;
    _x0130 = (_x0128 - _rsubpix0046*5.00000000E-01)/1.50000000E+00;
    _TMP22 = min(1.00000000E+00, _x0130);
    _TMP129 = max(-1.00000000E+00, _TMP22);
    _x0136 = (_x0128 + _rsubpix0046*5.00000000E-01)/1.50000000E+00;
    _TMP22 = min(1.00000000E+00, _x0136);
    _TMP135 = max(-1.00000000E+00, _TMP22);
    _z20142 = _TMP135*_TMP135;
    _zn0142 = _TMP135*_z20142;
    _ret0142 = _TMP135 + _zn0142*-6.66666687E-01;
    _zn0142 = _zn0142*_z20142;
    _ret0142 = _ret0142 + _zn0142*-2.00000003E-01;
    _zn0142 = _zn0142*_z20142;
    _ret0142 = _ret0142 + _zn0142*5.71428597E-01;
    _zn0142 = _zn0142*_z20142;
    _ret0142 = _ret0142 + _zn0142*-1.11111112E-01;
    _zn0142 = _zn0142*_z20142;
    _ret0142 = _ret0142 + _zn0142*-1.81818187E-01;
    _zn0142 = _zn0142*_z20142;
    _ret0142 = _ret0142 + _zn0142*7.69230798E-02;
    _z20144 = _TMP129*_TMP129;
    _zn0144 = _TMP129*_z20144;
    _ret0144 = _TMP129 + _zn0144*-6.66666687E-01;
    _zn0144 = _zn0144*_z20144;
    _ret0144 = _ret0144 + _zn0144*-2.00000003E-01;
    _zn0144 = _zn0144*_z20144;
    _ret0144 = _ret0144 + _zn0144*5.71428597E-01;
    _zn0144 = _zn0144*_z20144;
    _ret0144 = _ret0144 + _zn0144*-1.11111112E-01;
    _zn0144 = _zn0144*_z20144;
    _ret0144 = _ret0144 + _zn0144*-1.81818187E-01;
    _zn0144 = _zn0144*_z20144;
    _ret0144 = _ret0144 + _zn0144*7.69230798E-02;
    _TMP5 = (1.50000000E+00*(_ret0142 - _ret0144))/_rsubpix0046;
    _x0146 = _subpix0046 - 3.00000000E+00;
    _x0148 = (_x0146 - _rsubpix0046*5.00000000E-01)/1.50000000E+00;
    _TMP22 = min(1.00000000E+00, _x0148);
    _TMP147 = max(-1.00000000E+00, _TMP22);
    _x0154 = (_x0146 + _rsubpix0046*5.00000000E-01)/1.50000000E+00;
    _TMP22 = min(1.00000000E+00, _x0154);
    _TMP153 = max(-1.00000000E+00, _TMP22);
    _z20160 = _TMP153*_TMP153;
    _zn0160 = _TMP153*_z20160;
    _ret0160 = _TMP153 + _zn0160*-6.66666687E-01;
    _zn0160 = _zn0160*_z20160;
    _ret0160 = _ret0160 + _zn0160*-2.00000003E-01;
    _zn0160 = _zn0160*_z20160;
    _ret0160 = _ret0160 + _zn0160*5.71428597E-01;
    _zn0160 = _zn0160*_z20160;
    _ret0160 = _ret0160 + _zn0160*-1.11111112E-01;
    _zn0160 = _zn0160*_z20160;
    _ret0160 = _ret0160 + _zn0160*-1.81818187E-01;
    _zn0160 = _zn0160*_z20160;
    _ret0160 = _ret0160 + _zn0160*7.69230798E-02;
    _z20162 = _TMP147*_TMP147;
    _zn0162 = _TMP147*_z20162;
    _ret0162 = _TMP147 + _zn0162*-6.66666687E-01;
    _zn0162 = _zn0162*_z20162;
    _ret0162 = _ret0162 + _zn0162*-2.00000003E-01;
    _zn0162 = _zn0162*_z20162;
    _ret0162 = _ret0162 + _zn0162*5.71428597E-01;
    _zn0162 = _zn0162*_z20162;
    _ret0162 = _ret0162 + _zn0162*-1.11111112E-01;
    _zn0162 = _zn0162*_z20162;
    _ret0162 = _ret0162 + _zn0162*-1.81818187E-01;
    _zn0162 = _zn0162*_z20162;
    _ret0162 = _ret0162 + _zn0162*7.69230798E-02;
    _TMP6 = (1.50000000E+00*(_ret0160 - _ret0162))/_rsubpix0046;
    _x0164 = _subpix0046 - 4.00000000E+00;
    _x0166 = (_x0164 - _rsubpix0046*5.00000000E-01)/1.50000000E+00;
    _TMP22 = min(1.00000000E+00, _x0166);
    _TMP165 = max(-1.00000000E+00, _TMP22);
    _x0172 = (_x0164 + _rsubpix0046*5.00000000E-01)/1.50000000E+00;
    _TMP22 = min(1.00000000E+00, _x0172);
    _TMP171 = max(-1.00000000E+00, _TMP22);
    _z20178 = _TMP171*_TMP171;
    _zn0178 = _TMP171*_z20178;
    _ret0178 = _TMP171 + _zn0178*-6.66666687E-01;
    _zn0178 = _zn0178*_z20178;
    _ret0178 = _ret0178 + _zn0178*-2.00000003E-01;
    _zn0178 = _zn0178*_z20178;
    _ret0178 = _ret0178 + _zn0178*5.71428597E-01;
    _zn0178 = _zn0178*_z20178;
    _ret0178 = _ret0178 + _zn0178*-1.11111112E-01;
    _zn0178 = _zn0178*_z20178;
    _ret0178 = _ret0178 + _zn0178*-1.81818187E-01;
    _zn0178 = _zn0178*_z20178;
    _ret0178 = _ret0178 + _zn0178*7.69230798E-02;
    _z20180 = _TMP165*_TMP165;
    _zn0180 = _TMP165*_z20180;
    _ret0180 = _TMP165 + _zn0180*-6.66666687E-01;
    _zn0180 = _zn0180*_z20180;
    _ret0180 = _ret0180 + _zn0180*-2.00000003E-01;
    _zn0180 = _zn0180*_z20180;
    _ret0180 = _ret0180 + _zn0180*5.71428597E-01;
    _zn0180 = _zn0180*_z20180;
    _ret0180 = _ret0180 + _zn0180*-1.11111112E-01;
    _zn0180 = _zn0180*_z20180;
    _ret0180 = _ret0180 + _zn0180*-1.81818187E-01;
    _zn0180 = _zn0180*_z20180;
    _ret0180 = _ret0180 + _zn0180*7.69230798E-02;
    _TMP7 = (1.50000000E+00*(_ret0178 - _ret0180))/_rsubpix0046;
    _rcol0046 = vec3(_TMP5, _TMP6, _TMP7);
    if (_BGR > 5.00000000E-01) { // if begin
        _lcol0046.xyz = _lcol0046.zyx;
        _rcol0046.xyz = _rcol0046.zyx;
    } // end if
    _subpix0046 = (gl_TexCoord[0].y/_texelSize0046.y - 4.99900013E-01) - float(_tli0046.y);
    _rsubpix0046 = _range0046.y/_texelSize0046.y;
    _x0184 = (_subpix0046 - _rsubpix0046*5.00000000E-01)/6.29999995E-01;
    _TMP22 = min(1.00000000E+00, _x0184);
    _TMP183 = max(-1.00000000E+00, _TMP22);
    _x0190 = (_subpix0046 + _rsubpix0046*5.00000000E-01)/6.29999995E-01;
    _TMP22 = min(1.00000000E+00, _x0190);
    _TMP189 = max(-1.00000000E+00, _TMP22);
    _z20196 = _TMP189*_TMP189;
    _zn0196 = _TMP189*_z20196;
    _zn0196 = _zn0196*_z20196;
    _ret0196 = _TMP189 + _zn0196*-8.00000012E-01;
    _zn0196 = _zn0196*_z20196;
    _ret0196 = _ret0196 + _zn0196*2.85714298E-01;
    _zn0196 = _zn0196*_z20196;
    _ret0196 = _ret0196 + _zn0196*4.44444448E-01;
    _zn0196 = _zn0196*_z20196;
    _ret0196 = _ret0196 + _zn0196*-3.63636374E-01;
    _zn0196 = _zn0196*_z20196;
    _ret0196 = _ret0196 + _zn0196*7.69230798E-02;
    _z20198 = _TMP183*_TMP183;
    _zn0198 = _TMP183*_z20198;
    _zn0198 = _zn0198*_z20198;
    _ret0198 = _TMP183 + _zn0198*-8.00000012E-01;
    _zn0198 = _zn0198*_z20198;
    _ret0198 = _ret0198 + _zn0198*2.85714298E-01;
    _zn0198 = _zn0198*_z20198;
    _ret0198 = _ret0198 + _zn0198*4.44444448E-01;
    _zn0198 = _zn0198*_z20198;
    _ret0198 = _ret0198 + _zn0198*-3.63636374E-01;
    _zn0198 = _zn0198*_z20198;
    _ret0198 = _ret0198 + _zn0198*7.69230798E-02;
    _tcol0046 = (6.29999995E-01*(_ret0196 - _ret0198))/_rsubpix0046;
    _x0200 = _subpix0046 - 1.00000000E+00;
    _x0202 = (_x0200 - _rsubpix0046*5.00000000E-01)/6.29999995E-01;
    _TMP22 = min(1.00000000E+00, _x0202);
    _TMP201 = max(-1.00000000E+00, _TMP22);
    _x0208 = (_x0200 + _rsubpix0046*5.00000000E-01)/6.29999995E-01;
    _TMP22 = min(1.00000000E+00, _x0208);
    _TMP207 = max(-1.00000000E+00, _TMP22);
    _z20214 = _TMP207*_TMP207;
    _zn0214 = _TMP207*_z20214;
    _zn0214 = _zn0214*_z20214;
    _ret0214 = _TMP207 + _zn0214*-8.00000012E-01;
    _zn0214 = _zn0214*_z20214;
    _ret0214 = _ret0214 + _zn0214*2.85714298E-01;
    _zn0214 = _zn0214*_z20214;
    _ret0214 = _ret0214 + _zn0214*4.44444448E-01;
    _zn0214 = _zn0214*_z20214;
    _ret0214 = _ret0214 + _zn0214*-3.63636374E-01;
    _zn0214 = _zn0214*_z20214;
    _ret0214 = _ret0214 + _zn0214*7.69230798E-02;
    _z20216 = _TMP201*_TMP201;
    _zn0216 = _TMP201*_z20216;
    _zn0216 = _zn0216*_z20216;
    _ret0216 = _TMP201 + _zn0216*-8.00000012E-01;
    _zn0216 = _zn0216*_z20216;
    _ret0216 = _ret0216 + _zn0216*2.85714298E-01;
    _zn0216 = _zn0216*_z20216;
    _ret0216 = _ret0216 + _zn0216*4.44444448E-01;
    _zn0216 = _zn0216*_z20216;
    _ret0216 = _ret0216 + _zn0216*-3.63636374E-01;
    _zn0216 = _zn0216*_z20216;
    _ret0216 = _ret0216 + _zn0216*7.69230798E-02;
    _bcol0046 = (6.29999995E-01*(_ret0214 - _ret0216))/_rsubpix0046;
    _c0218 = (vec2(float(_tli0046.x), float(_tli0046.y)) + 5.00000000E-01)*_texelSize0046;
    _TMP8 = texture2D(_decal, _c0218);
    _a0220 = vec3(_gain, _gain, _gain)*_TMP8.xyz + vec3(_blacklevel, _blacklevel, _blacklevel);
    _TMP17 = pow(_a0220.x, _gamma);
    _TMP18 = pow(_a0220.y, _gamma);
    _TMP19 = pow(_a0220.z, _gamma);
    _TMP9 = vec3(_TMP17, _TMP18, _TMP19);
    _topLeftColor0046 = (_TMP9 + vec3(_ambient, _ambient, _ambient))*_lcol0046*vec3(_tcol0046, _tcol0046, _tcol0046);
    _c0228 = (vec2(float((_tli0046 + ivec2(1, 1)).x), float((_tli0046 + ivec2(1, 1)).y)) + 5.00000000E-01)*_texelSize0046;
    _TMP10 = texture2D(_decal, _c0228);
    _a0230 = vec3(_gain, _gain, _gain)*_TMP10.xyz + vec3(_blacklevel, _blacklevel, _blacklevel);
    _TMP17 = pow(_a0230.x, _gamma);
    _TMP18 = pow(_a0230.y, _gamma);
    _TMP19 = pow(_a0230.z, _gamma);
    _TMP11 = vec3(_TMP17, _TMP18, _TMP19);
    _bottomRightColor0046 = (_TMP11 + vec3(_ambient, _ambient, _ambient))*_rcol0046*vec3(_bcol0046, _bcol0046, _bcol0046);
    _c0238 = (vec2(float((_tli0046 + ivec2(0, 1)).x), float((_tli0046 + ivec2(0, 1)).y)) + 5.00000000E-01)*_texelSize0046;
    _TMP12 = texture2D(_decal, _c0238);
    _a0240 = vec3(_gain, _gain, _gain)*_TMP12.xyz + vec3(_blacklevel, _blacklevel, _blacklevel);
    _TMP17 = pow(_a0240.x, _gamma);
    _TMP18 = pow(_a0240.y, _gamma);
    _TMP19 = pow(_a0240.z, _gamma);
    _TMP13 = vec3(_TMP17, _TMP18, _TMP19);
    _bottomLeftColor0046 = (_TMP13 + vec3(_ambient, _ambient, _ambient))*_lcol0046*vec3(_bcol0046, _bcol0046, _bcol0046);
    _c0248 = (vec2(float((_tli0046 + ivec2(1, 0)).x), float((_tli0046 + ivec2(1, 0)).y)) + 5.00000000E-01)*_texelSize0046;
    _TMP14 = texture2D(_decal, _c0248);
    _a0250 = vec3(_gain, _gain, _gain)*_TMP14.xyz + vec3(_blacklevel, _blacklevel, _blacklevel);
    _TMP17 = pow(_a0250.x, _gamma);
    _TMP18 = pow(_a0250.y, _gamma);
    _TMP19 = pow(_a0250.z, _gamma);
    _TMP15 = vec3(_TMP17, _TMP18, _TMP19);
    _topRightColor0046 = (_TMP15 + vec3(_ambient, _ambient, _ambient))*_rcol0046*vec3(_tcol0046, _tcol0046, _tcol0046);
    _averageColor0046 = _topLeftColor0046 + _bottomRightColor0046 + _bottomLeftColor0046 + _topRightColor0046;
    _r0258 = _averageColor0046.x*_cred0046;
    _r0258 = _r0258 + _averageColor0046.y*_cgreen0046;
    _r0258 = _r0258 + _averageColor0046.z*_cblue0046;
    _TMP17 = pow(_r0258.x, 4.54545438E-01);
    _TMP18 = pow(_r0258.y, 4.54545438E-01);
    _TMP19 = pow(_r0258.z, 4.54545438E-01);
    _TMP16 = vec3(_TMP17, _TMP18, _TMP19);
    _ret_0 = vec4(_TMP16.x, _TMP16.y, _TMP16.z, 0.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
