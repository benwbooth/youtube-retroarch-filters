// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/lcd_cgwg -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/lcd_cgwg/lcd-grid.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic GRID_STRENGTH
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size1 : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float GRID_STRENGTH :  : _GRID_STRENGTH : -1 : 1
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

float _TMP24;
float _TMP23;
float _TMP22;
float _TMP21;
vec2 _TMP25;
vec4 _TMP17;
vec4 _TMP16;
vec2 _TMP15;
vec4 _TMP14;
vec4 _TMP13;
vec2 _TMP12;
vec4 _TMP11;
vec4 _TMP10;
vec2 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec2 _TMP6;
float _TMP5;
float _TMP4;
float _TMP3;
float _TMP20;
float _TMP19;
float _TMP26;
float _TMP2;
float _TMP1;
float _TMP0;
float _TMP18;
uniform input _IN1;
vec4 _TMP32;
vec2 _texelSize0033;
vec2 _subtexelSize0033;
vec2 _range0033;
float _left0033;
float _top0033;
float _right0033;
float _bottom0033;
float _subpix0033;
float _rsubpix0033;
vec4 _lcol0033;
vec4 _rcol0033;
vec4 _topLeftColor0033;
vec4 _bottomRightColor0033;
vec4 _bottomLeftColor0033;
vec4 _topRightColor0033;
vec2 _border0033;
float _totalArea0033;
vec4 _averageColor0033;
float _x0035;
float _x0037;
float _x0039;
float _TMP40;
float _x0041;
float _TMP46;
float _x0047;
float _z20053;
float _z40053;
float _z80053;
float _z20055;
float _z40055;
float _z80055;
float _TMP58;
float _x0059;
float _TMP64;
float _x0065;
float _z20071;
float _z40071;
float _z80071;
float _z20073;
float _z40073;
float _z80073;
float _x0075;
float _TMP76;
float _x0077;
float _TMP82;
float _x0083;
float _z20089;
float _z40089;
float _z80089;
float _z20091;
float _z40091;
float _z80091;
float _x0093;
float _TMP94;
float _x0095;
float _TMP100;
float _x0101;
float _z20107;
float _z40107;
float _z80107;
float _z20109;
float _z40109;
float _z80109;
float _x0111;
float _TMP112;
float _x0113;
float _TMP118;
float _x0119;
float _z20125;
float _z40125;
float _z80125;
float _z20127;
float _z40127;
float _z80127;
float _x0129;
float _TMP130;
float _x0131;
float _TMP136;
float _x0137;
float _z20143;
float _z40143;
float _z80143;
float _z20145;
float _z40145;
float _z80145;
vec2 _x0147;
vec2 _c0149;
vec2 _x0161;
vec2 _c0163;
vec2 _x0175;
vec2 _c0177;
vec2 _x0189;
vec2 _c0191;
vec2 _x0203;
vec2 _TMP204;
vec2 _b0205;
vec2 _x0205;
vec2 _a0205;
vec2 _TMP210;
vec2 _b0211;
vec2 _x0211;
vec2 _a0211;
uniform sampler2D _decal;
uniform float _GRID_STRENGTH;

 // main procedure, the original name was main_fragment
void main()
{


    _texelSize0033 = 1.00000000E+00/_IN1._texture_size1;
    _subtexelSize0033 = _texelSize0033/vec2( 3.00000000E+00, 1.00000000E+00);
    _range0033 = _IN1._video_size1/(_IN1._output_size1*_IN1._texture_size1);
    _left0033 = gl_TexCoord[0].x - _texelSize0033.x*5.00000000E-01;
    _top0033 = gl_TexCoord[0].y + _range0033.y;
    _right0033 = gl_TexCoord[0].x + _texelSize0033.x*5.00000000E-01;
    _bottom0033 = gl_TexCoord[0].y - _range0033.y;
    _x0035 = gl_TexCoord[0].x/_subtexelSize0033.x + 1.50000000E+00;
    _x0037 = _x0035/3.00000000E+00;
    _TMP18 = floor(_x0037);
    _subpix0033 = _x0035 - 3.00000000E+00*_TMP18;
    _rsubpix0033 = _range0033.x/_subtexelSize0033.x;
    _x0039 = _subpix0033 + 1.00000000E+00;
    _x0041 = (_x0039 - _rsubpix0033)/1.50000000E+00;
    _TMP26 = min(1.00000000E+00, _x0041);
    _TMP40 = max(-1.00000000E+00, _TMP26);
    _x0047 = (_x0039 + _rsubpix0033)/1.50000000E+00;
    _TMP26 = min(1.00000000E+00, _x0047);
    _TMP46 = max(-1.00000000E+00, _TMP26);
    _z20053 = _TMP46*_TMP46;
    _z40053 = _z20053*_z20053;
    _z80053 = _z40053*_z40053;
    _TMP19 = (((((_TMP46 - 6.66666687E-01*_TMP46*_z20053) - 2.00000003E-01*_TMP46*_z40053) + 5.71428597E-01*_TMP46*_z20053*_z40053) - 1.11111112E-01*_TMP46*_z80053) - 1.81818187E-01*_TMP46*_z20053*_z80053) + 7.69230798E-02*_TMP46*_z40053*_z80053;
    _z20055 = _TMP40*_TMP40;
    _z40055 = _z20055*_z20055;
    _z80055 = _z40055*_z40055;
    _TMP20 = (((((_TMP40 - 6.66666687E-01*_TMP40*_z20055) - 2.00000003E-01*_TMP40*_z40055) + 5.71428597E-01*_TMP40*_z20055*_z40055) - 1.11111112E-01*_TMP40*_z80055) - 1.81818187E-01*_TMP40*_z20055*_z80055) + 7.69230798E-02*_TMP40*_z40055*_z80055;
    _TMP0 = (1.50000000E+00*(_TMP19 - _TMP20))/(2.00000000E+00*_rsubpix0033);
    _x0059 = (_subpix0033 - _rsubpix0033)/1.50000000E+00;
    _TMP26 = min(1.00000000E+00, _x0059);
    _TMP58 = max(-1.00000000E+00, _TMP26);
    _x0065 = (_subpix0033 + _rsubpix0033)/1.50000000E+00;
    _TMP26 = min(1.00000000E+00, _x0065);
    _TMP64 = max(-1.00000000E+00, _TMP26);
    _z20071 = _TMP64*_TMP64;
    _z40071 = _z20071*_z20071;
    _z80071 = _z40071*_z40071;
    _TMP19 = (((((_TMP64 - 6.66666687E-01*_TMP64*_z20071) - 2.00000003E-01*_TMP64*_z40071) + 5.71428597E-01*_TMP64*_z20071*_z40071) - 1.11111112E-01*_TMP64*_z80071) - 1.81818187E-01*_TMP64*_z20071*_z80071) + 7.69230798E-02*_TMP64*_z40071*_z80071;
    _z20073 = _TMP58*_TMP58;
    _z40073 = _z20073*_z20073;
    _z80073 = _z40073*_z40073;
    _TMP20 = (((((_TMP58 - 6.66666687E-01*_TMP58*_z20073) - 2.00000003E-01*_TMP58*_z40073) + 5.71428597E-01*_TMP58*_z20073*_z40073) - 1.11111112E-01*_TMP58*_z80073) - 1.81818187E-01*_TMP58*_z20073*_z80073) + 7.69230798E-02*_TMP58*_z40073*_z80073;
    _TMP1 = (1.50000000E+00*(_TMP19 - _TMP20))/(2.00000000E+00*_rsubpix0033);
    _x0075 = _subpix0033 - 1.00000000E+00;
    _x0077 = (_x0075 - _rsubpix0033)/1.50000000E+00;
    _TMP26 = min(1.00000000E+00, _x0077);
    _TMP76 = max(-1.00000000E+00, _TMP26);
    _x0083 = (_x0075 + _rsubpix0033)/1.50000000E+00;
    _TMP26 = min(1.00000000E+00, _x0083);
    _TMP82 = max(-1.00000000E+00, _TMP26);
    _z20089 = _TMP82*_TMP82;
    _z40089 = _z20089*_z20089;
    _z80089 = _z40089*_z40089;
    _TMP19 = (((((_TMP82 - 6.66666687E-01*_TMP82*_z20089) - 2.00000003E-01*_TMP82*_z40089) + 5.71428597E-01*_TMP82*_z20089*_z40089) - 1.11111112E-01*_TMP82*_z80089) - 1.81818187E-01*_TMP82*_z20089*_z80089) + 7.69230798E-02*_TMP82*_z40089*_z80089;
    _z20091 = _TMP76*_TMP76;
    _z40091 = _z20091*_z20091;
    _z80091 = _z40091*_z40091;
    _TMP20 = (((((_TMP76 - 6.66666687E-01*_TMP76*_z20091) - 2.00000003E-01*_TMP76*_z40091) + 5.71428597E-01*_TMP76*_z20091*_z40091) - 1.11111112E-01*_TMP76*_z80091) - 1.81818187E-01*_TMP76*_z20091*_z80091) + 7.69230798E-02*_TMP76*_z40091*_z80091;
    _TMP2 = (1.50000000E+00*(_TMP19 - _TMP20))/(2.00000000E+00*_rsubpix0033);
    _lcol0033 = vec4(_TMP0, _TMP1, _TMP2, 0.00000000E+00);
    _x0093 = _subpix0033 - 2.00000000E+00;
    _x0095 = (_x0093 - _rsubpix0033)/1.50000000E+00;
    _TMP26 = min(1.00000000E+00, _x0095);
    _TMP94 = max(-1.00000000E+00, _TMP26);
    _x0101 = (_x0093 + _rsubpix0033)/1.50000000E+00;
    _TMP26 = min(1.00000000E+00, _x0101);
    _TMP100 = max(-1.00000000E+00, _TMP26);
    _z20107 = _TMP100*_TMP100;
    _z40107 = _z20107*_z20107;
    _z80107 = _z40107*_z40107;
    _TMP19 = (((((_TMP100 - 6.66666687E-01*_TMP100*_z20107) - 2.00000003E-01*_TMP100*_z40107) + 5.71428597E-01*_TMP100*_z20107*_z40107) - 1.11111112E-01*_TMP100*_z80107) - 1.81818187E-01*_TMP100*_z20107*_z80107) + 7.69230798E-02*_TMP100*_z40107*_z80107;
    _z20109 = _TMP94*_TMP94;
    _z40109 = _z20109*_z20109;
    _z80109 = _z40109*_z40109;
    _TMP20 = (((((_TMP94 - 6.66666687E-01*_TMP94*_z20109) - 2.00000003E-01*_TMP94*_z40109) + 5.71428597E-01*_TMP94*_z20109*_z40109) - 1.11111112E-01*_TMP94*_z80109) - 1.81818187E-01*_TMP94*_z20109*_z80109) + 7.69230798E-02*_TMP94*_z40109*_z80109;
    _TMP3 = (1.50000000E+00*(_TMP19 - _TMP20))/(2.00000000E+00*_rsubpix0033);
    _x0111 = _subpix0033 - 3.00000000E+00;
    _x0113 = (_x0111 - _rsubpix0033)/1.50000000E+00;
    _TMP26 = min(1.00000000E+00, _x0113);
    _TMP112 = max(-1.00000000E+00, _TMP26);
    _x0119 = (_x0111 + _rsubpix0033)/1.50000000E+00;
    _TMP26 = min(1.00000000E+00, _x0119);
    _TMP118 = max(-1.00000000E+00, _TMP26);
    _z20125 = _TMP118*_TMP118;
    _z40125 = _z20125*_z20125;
    _z80125 = _z40125*_z40125;
    _TMP19 = (((((_TMP118 - 6.66666687E-01*_TMP118*_z20125) - 2.00000003E-01*_TMP118*_z40125) + 5.71428597E-01*_TMP118*_z20125*_z40125) - 1.11111112E-01*_TMP118*_z80125) - 1.81818187E-01*_TMP118*_z20125*_z80125) + 7.69230798E-02*_TMP118*_z40125*_z80125;
    _z20127 = _TMP112*_TMP112;
    _z40127 = _z20127*_z20127;
    _z80127 = _z40127*_z40127;
    _TMP20 = (((((_TMP112 - 6.66666687E-01*_TMP112*_z20127) - 2.00000003E-01*_TMP112*_z40127) + 5.71428597E-01*_TMP112*_z20127*_z40127) - 1.11111112E-01*_TMP112*_z80127) - 1.81818187E-01*_TMP112*_z20127*_z80127) + 7.69230798E-02*_TMP112*_z40127*_z80127;
    _TMP4 = (1.50000000E+00*(_TMP19 - _TMP20))/(2.00000000E+00*_rsubpix0033);
    _x0129 = _subpix0033 - 4.00000000E+00;
    _x0131 = (_x0129 - _rsubpix0033)/1.50000000E+00;
    _TMP26 = min(1.00000000E+00, _x0131);
    _TMP130 = max(-1.00000000E+00, _TMP26);
    _x0137 = (_x0129 + _rsubpix0033)/1.50000000E+00;
    _TMP26 = min(1.00000000E+00, _x0137);
    _TMP136 = max(-1.00000000E+00, _TMP26);
    _z20143 = _TMP136*_TMP136;
    _z40143 = _z20143*_z20143;
    _z80143 = _z40143*_z40143;
    _TMP19 = (((((_TMP136 - 6.66666687E-01*_TMP136*_z20143) - 2.00000003E-01*_TMP136*_z40143) + 5.71428597E-01*_TMP136*_z20143*_z40143) - 1.11111112E-01*_TMP136*_z80143) - 1.81818187E-01*_TMP136*_z20143*_z80143) + 7.69230798E-02*_TMP136*_z40143*_z80143;
    _z20145 = _TMP130*_TMP130;
    _z40145 = _z20145*_z20145;
    _z80145 = _z40145*_z40145;
    _TMP20 = (((((_TMP130 - 6.66666687E-01*_TMP130*_z20145) - 2.00000003E-01*_TMP130*_z40145) + 5.71428597E-01*_TMP130*_z20145*_z40145) - 1.11111112E-01*_TMP130*_z80145) - 1.81818187E-01*_TMP130*_z20145*_z80145) + 7.69230798E-02*_TMP130*_z40145*_z80145;
    _TMP5 = (1.50000000E+00*(_TMP19 - _TMP20))/(2.00000000E+00*_rsubpix0033);
    _rcol0033 = vec4(_TMP3, _TMP4, _TMP5, 0.00000000E+00);
    _x0147 = vec2(_left0033, _top0033)/_texelSize0033;
    _TMP6 = floor(_x0147);
    _c0149 = (_TMP6 + 5.00000000E-01)*_texelSize0033;
    _TMP7 = texture2D(_decal, _c0149);
    _TMP21 = pow(_TMP7.x, 2.20000005E+00);
    _TMP22 = pow(_TMP7.y, 2.20000005E+00);
    _TMP23 = pow(_TMP7.z, 2.20000005E+00);
    _TMP24 = pow(_TMP7.w, 2.20000005E+00);
    _TMP8 = vec4(_TMP21, _TMP22, _TMP23, _TMP24);
    _topLeftColor0033 = _TMP8*_lcol0033;
    _x0161 = vec2(_right0033, _bottom0033)/_texelSize0033;
    _TMP9 = floor(_x0161);
    _c0163 = (_TMP9 + 5.00000000E-01)*_texelSize0033;
    _TMP10 = texture2D(_decal, _c0163);
    _TMP21 = pow(_TMP10.x, 2.20000005E+00);
    _TMP22 = pow(_TMP10.y, 2.20000005E+00);
    _TMP23 = pow(_TMP10.z, 2.20000005E+00);
    _TMP24 = pow(_TMP10.w, 2.20000005E+00);
    _TMP11 = vec4(_TMP21, _TMP22, _TMP23, _TMP24);
    _bottomRightColor0033 = _TMP11*_rcol0033;
    _x0175 = vec2(_left0033, _bottom0033)/_texelSize0033;
    _TMP12 = floor(_x0175);
    _c0177 = (_TMP12 + 5.00000000E-01)*_texelSize0033;
    _TMP13 = texture2D(_decal, _c0177);
    _TMP21 = pow(_TMP13.x, 2.20000005E+00);
    _TMP22 = pow(_TMP13.y, 2.20000005E+00);
    _TMP23 = pow(_TMP13.z, 2.20000005E+00);
    _TMP24 = pow(_TMP13.w, 2.20000005E+00);
    _TMP14 = vec4(_TMP21, _TMP22, _TMP23, _TMP24);
    _bottomLeftColor0033 = _TMP14*_lcol0033;
    _x0189 = vec2(_right0033, _top0033)/_texelSize0033;
    _TMP15 = floor(_x0189);
    _c0191 = (_TMP15 + 5.00000000E-01)*_texelSize0033;
    _TMP16 = texture2D(_decal, _c0191);
    _TMP21 = pow(_TMP16.x, 2.20000005E+00);
    _TMP22 = pow(_TMP16.y, 2.20000005E+00);
    _TMP23 = pow(_TMP16.z, 2.20000005E+00);
    _TMP24 = pow(_TMP16.w, 2.20000005E+00);
    _TMP17 = vec4(_TMP21, _TMP22, _TMP23, _TMP24);
    _topRightColor0033 = _TMP17*_rcol0033;
    _x0203 = gl_TexCoord[0].xy/_subtexelSize0033 + 5.00000000E-01;
    _border0033 = floor(_x0203);
    _x0205 = (_border0033 + vec2(0.00000000E+00, +_GRID_STRENGTH))*_subtexelSize0033;
    _a0205 = vec2(_left0033, _bottom0033);
    _b0205 = vec2(_right0033, _top0033);
    _TMP25 = min(_b0205, _x0205);
    _TMP204 = max(_a0205, _TMP25);
    _x0211 = (_border0033 + vec2(0.00000000E+00, -_GRID_STRENGTH))*_subtexelSize0033;
    _a0211 = vec2(_left0033, _bottom0033);
    _b0211 = vec2(_right0033, _top0033);
    _TMP25 = min(_b0211, _x0211);
    _TMP210 = max(_a0211, _TMP25);
    _totalArea0033 = 2.00000000E+00*_range0033.y;
    _averageColor0033 = ((_top0033 - _TMP204.y)/_totalArea0033)*_topLeftColor0033;
    _averageColor0033 = _averageColor0033 + ((_TMP210.y - _bottom0033)/_totalArea0033)*_bottomRightColor0033;
    _averageColor0033 = _averageColor0033 + ((_TMP210.y - _bottom0033)/_totalArea0033)*_bottomLeftColor0033;
    _averageColor0033 = _averageColor0033 + ((_top0033 - _TMP204.y)/_totalArea0033)*_topRightColor0033;
    _TMP21 = pow(_averageColor0033.x, 4.54545438E-01);
    _TMP22 = pow(_averageColor0033.y, 4.54545438E-01);
    _TMP23 = pow(_averageColor0033.z, 4.54545438E-01);
    _TMP24 = pow(_averageColor0033.w, 4.54545438E-01);
    _TMP32 = vec4(_TMP21, _TMP22, _TMP23, _TMP24);
    gl_FragColor = _TMP32;
    return;
} // main end
