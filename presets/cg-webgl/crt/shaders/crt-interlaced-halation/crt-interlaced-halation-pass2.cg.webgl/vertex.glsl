// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-interlaced-halation -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-interlaced-halation/crt-interlaced-halation-pass2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.ORIG
//semantic main_vertex.IN
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 3 : 1
//var float2 ORIG.tex_coord : $vin. :  : 4 : 0
//var float2 ORIG.video_size :  : _ORIG1._video_size : 4 : 1
//var float2 ORIG.texture_size :  : _ORIG1._texture_size : 4 : 1
//var float2 ORIG.output_size :  :  : 4 : 0
//var sampler2D ORIG.texture :  :  : 4 : 0
//var float2 IN.video_size :  : _IN1._video_size1 : 5 : 1
//var float2 IN.texture_size :  :  : 5 : 0
//var float2 IN.output_size :  : _IN1._output_size1 : 5 : 1
//var float IN.frame_count :  :  : 5 : 0
//var float IN.frame_direction :  :  : 5 : 0
//var float IN.frame_rotation :  :  : 5 : 0
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 color : $vin.COLOR : ATTR3 : 1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 2 : 1
//var float2 ORIG.tex_coord : $vin. :  : 4 : 0
//var float2 ORIG.video_size :  : _ORIG1._video_size : 4 : 1
//var float2 ORIG.texture_size :  : _ORIG1._texture_size : 4 : 1
//var float2 ORIG.output_size :  :  : 4 : 0
//var sampler2D ORIG.texture :  :  : 4 : 0
//var float4 main_vertex.position : $vout.POSITION : POSITION : -1 : 1
//var float4 main_vertex.color : $vout.COLOR : COLOR : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEXCOORD0 : -1 : 1
//var float2 main_vertex.one : $vout.gl_TexCoord[0].xy : gl_TexCoord[0].xy : -1 : 1
//var float main_vertex.mod_factor : $vout._ret_0._mod_factor : _ret_0._mod_factor : -1 : 1
//var float2 main_vertex.ilfac : $vout.gl_TexCoord[1].xy : gl_TexCoord[1].xy : -1 : 1
//var float3 main_vertex.stretch : $vout.gl_TexCoord[2].xyz : gl_TexCoord[2].xyz : -1 : 1
//var float2 main_vertex.sinangle : $vout.gl_TexCoord[3].xy : gl_TexCoord[3].xy : -1 : 1
//var float2 main_vertex.cosangle : $vout.gl_TexCoord[4].xy : gl_TexCoord[4].xy : -1 : 1

#version 110

struct orig {
    vec2 _tex_coord;
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    sampler2D _texture;
};

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec4 _position1;
    vec4 _color1;
    vec2 _texCoord1;
    vec2 _one;
    float _mod_factor;
    vec2 _ilfac;
    vec3 _stretch;
    vec2 _sinangle4;
    vec2 _cosangle4;
};

out_vertex _ret_0;
float _TMP0;
float _TMP11;
float _TMP10;
vec2 _TMP9;
vec2 _TMP8;
float _TMP24;
float _TMP23;
float _TMP22;
float _TMP21;
float _TMP20;
float _TMP19;
float _TMP28;
vec2 _TMP7;
vec2 _TMP6;
float _TMP18;
float _TMP17;
float _TMP16;
float _TMP29;
float _TMP15;
float _TMP14;
float _TMP13;
float _TMP12;
float _TMP27;
float _TMP26;
float _TMP25;
float _TMP5;
float _TMP4;
float _TMP3;
float _TMP2;
uniform vec4 _modelViewProj1[4];
uniform orig _ORIG1;
uniform input _IN1;
vec4 _r0035;
vec2 _c0057;
vec2 _lo0057;
vec2 _hi0057;
vec2 _TMP330057;
float _c0059;
vec2 _xy0059;
vec2 _point0059;
vec2 _tang0059;
vec2 _poc0059;
float _A0059;
float _B0059;
float _C0059;
float _a0059;
vec2 _uv0059;
float _r0059;
float _A0061;
float _B0061;
float _C0061;
float _a0067;
float _a0077;
float _negate0081;
float _x0081;
float _ret0081;
float _a0085;
float _a0089;
float _a0093;
vec2 _uv0095;
float _r0095;
float _x0095;
float _D0095;
float _a0107;
float _a0109;
vec2 _uv0113;
float _r0113;
float _x0113;
float _D0113;
float _a0125;
float _a0127;
vec2 _uv0131;
float _r0131;
float _x0131;
float _D0131;
float _a0143;
float _a0145;
vec2 _uv0149;
float _r0149;
float _x0149;
float _D0149;
float _a0161;
float _a0163;
float _a0167;
float _b0167;
float _x0169;
float _TMP170;

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;

    _r0035.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0035.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0035.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0035.w = dot(_modelViewProj1[3], gl_Vertex);
    _TMP2 = sin(0.00000000E+00);
    _TMP3 = sin(-1.50000006E-01);
    _OUT._sinangle4 = vec2(_TMP2, _TMP3);
    _TMP4 = cos(0.00000000E+00);
    _TMP5 = cos(-1.50000006E-01);
    _OUT._cosangle4 = vec2(_TMP4, _TMP5);
    _xy0059 = (-2.00000000E+00*_OUT._sinangle4)/(1.00000000E+00 + _OUT._cosangle4.x*_OUT._cosangle4.y);
    _TMP25 = dot(_xy0059, _xy0059);
    _A0061 = _TMP25 + 4.00000000E+00;
    _TMP26 = dot(_xy0059, _OUT._sinangle4);
    _B0061 = 2.00000000E+00*(2.00000000E+00*(_TMP26 - 2.00000000E+00*_OUT._cosangle4.x*_OUT._cosangle4.y) - 4.00000000E+00);
    _C0061 = 4.00000000E+00 + 8.00000000E+00*_OUT._cosangle4.x*_OUT._cosangle4.y;
    _a0067 = _B0061*_B0061 - 4.00000000E+00*_A0061*_C0061;
    _TMP28 = inversesqrt(_a0067);
    _TMP27 = 1.00000000E+00/_TMP28;
    _c0059 = (-_B0061 - _TMP27)/(2.00000000E+00*_A0061);
    _point0059 = vec2(_c0059, _c0059)*_xy0059;
    _point0059 = _point0059 - vec2( -2.00000000E+00, -2.00000000E+00)*_OUT._sinangle4;
    _point0059 = _point0059/vec2( 2.00000000E+00, 2.00000000E+00);
    _tang0059 = _OUT._sinangle4/_OUT._cosangle4;
    _poc0059 = _point0059/_OUT._cosangle4;
    _TMP12 = dot(_tang0059, _tang0059);
    _A0059 = _TMP12 + 1.00000000E+00;
    _TMP13 = dot(_poc0059, _tang0059);
    _B0059 = -2.00000000E+00*_TMP13;
    _TMP14 = dot(_poc0059, _poc0059);
    _C0059 = _TMP14 - 1.00000000E+00;
    _a0077 = _B0059*_B0059 - 4.00000000E+00*_A0059*_C0059;
    _TMP28 = inversesqrt(_a0077);
    _TMP15 = 1.00000000E+00/_TMP28;
    _a0059 = (-_B0059 + _TMP15)/(2.00000000E+00*_A0059);
    _uv0059 = (_point0059 - _a0059*_OUT._sinangle4)/_OUT._cosangle4;
    _negate0081 = float((_a0059 < 0.00000000E+00));
    _x0081 = abs(_a0059);
    _ret0081 = -1.87292993E-02*_x0081;
    _ret0081 = _ret0081 + 7.42610022E-02;
    _ret0081 = _ret0081*_x0081;
    _ret0081 = _ret0081 - 2.12114394E-01;
    _ret0081 = _ret0081*_x0081;
    _ret0081 = _ret0081 + 1.57072902E+00;
    _a0085 = 1.00000000E+00 - _x0081;
    _TMP28 = inversesqrt(_a0085);
    _TMP29 = 1.00000000E+00/_TMP28;
    _ret0081 = _ret0081*_TMP29;
    _ret0081 = _ret0081 - 2.00000000E+00*_negate0081*_ret0081;
    _TMP16 = _negate0081*3.14159298E+00 + _ret0081;
    _a0089 = 2.00000000E+00*_TMP16;
    _TMP17 = abs(_a0089);
    _r0059 = max(_TMP17, 9.99999975E-06);
    _a0093 = _r0059/2.00000000E+00;
    _TMP18 = sin(_a0093);
    _c0057 = (_uv0059*_r0059)/_TMP18;
    _uv0095 = vec2(-5.00000000E-01, _c0057.y);
    _TMP19 = dot(_uv0095, _uv0095);
    _TMP28 = inversesqrt(_TMP19);
    _TMP20 = 1.00000000E+00/_TMP28;
    _TMP21 = abs(_TMP20);
    _r0095 = max(_TMP21, 9.99999975E-06);
    _a0107 = _r0095/2.00000000E+00;
    _TMP22 = sin(_a0107);
    _uv0095 = _uv0095*(_TMP22/_r0095);
    _a0109 = _r0095/2.00000000E+00;
    _TMP23 = cos(_a0109);
    _x0095 = 1.00000000E+00 - _TMP23;
    _TMP24 = dot(_uv0095, _OUT._sinangle4);
    _D0095 = 1.00000000E+00 + _x0095*_OUT._cosangle4.x*_OUT._cosangle4.y + _TMP24;
    _TMP6 = (2.00000000E+00*(_uv0095*_OUT._cosangle4 - _x0095*_OUT._sinangle4))/_D0095;
    _uv0113 = vec2(_c0057.x, -3.75000000E-01);
    _TMP19 = dot(_uv0113, _uv0113);
    _TMP28 = inversesqrt(_TMP19);
    _TMP20 = 1.00000000E+00/_TMP28;
    _TMP21 = abs(_TMP20);
    _r0113 = max(_TMP21, 9.99999975E-06);
    _a0125 = _r0113/2.00000000E+00;
    _TMP22 = sin(_a0125);
    _uv0113 = _uv0113*(_TMP22/_r0113);
    _a0127 = _r0113/2.00000000E+00;
    _TMP23 = cos(_a0127);
    _x0113 = 1.00000000E+00 - _TMP23;
    _TMP24 = dot(_uv0113, _OUT._sinangle4);
    _D0113 = 1.00000000E+00 + _x0113*_OUT._cosangle4.x*_OUT._cosangle4.y + _TMP24;
    _TMP7 = (2.00000000E+00*(_uv0113*_OUT._cosangle4 - _x0113*_OUT._sinangle4))/_D0113;
    _lo0057 = vec2(_TMP6.x, _TMP7.y)/vec2( 1.00000000E+00, 7.50000000E-01);
    _uv0131 = vec2(5.00000000E-01, _c0057.y);
    _TMP19 = dot(_uv0131, _uv0131);
    _TMP28 = inversesqrt(_TMP19);
    _TMP20 = 1.00000000E+00/_TMP28;
    _TMP21 = abs(_TMP20);
    _r0131 = max(_TMP21, 9.99999975E-06);
    _a0143 = _r0131/2.00000000E+00;
    _TMP22 = sin(_a0143);
    _uv0131 = _uv0131*(_TMP22/_r0131);
    _a0145 = _r0131/2.00000000E+00;
    _TMP23 = cos(_a0145);
    _x0131 = 1.00000000E+00 - _TMP23;
    _TMP24 = dot(_uv0131, _OUT._sinangle4);
    _D0131 = 1.00000000E+00 + _x0131*_OUT._cosangle4.x*_OUT._cosangle4.y + _TMP24;
    _TMP8 = (2.00000000E+00*(_uv0131*_OUT._cosangle4 - _x0131*_OUT._sinangle4))/_D0131;
    _uv0149 = vec2(_c0057.x, 3.75000000E-01);
    _TMP19 = dot(_uv0149, _uv0149);
    _TMP28 = inversesqrt(_TMP19);
    _TMP20 = 1.00000000E+00/_TMP28;
    _TMP21 = abs(_TMP20);
    _r0149 = max(_TMP21, 9.99999975E-06);
    _a0161 = _r0149/2.00000000E+00;
    _TMP22 = sin(_a0161);
    _uv0149 = _uv0149*(_TMP22/_r0149);
    _a0163 = _r0149/2.00000000E+00;
    _TMP23 = cos(_a0163);
    _x0149 = 1.00000000E+00 - _TMP23;
    _TMP24 = dot(_uv0149, _OUT._sinangle4);
    _D0149 = 1.00000000E+00 + _x0149*_OUT._cosangle4.x*_OUT._cosangle4.y + _TMP24;
    _TMP9 = (2.00000000E+00*(_uv0149*_OUT._cosangle4 - _x0149*_OUT._sinangle4))/_D0149;
    _hi0057 = vec2(_TMP8.x, _TMP9.y)/vec2( 1.00000000E+00, 7.50000000E-01);
    _a0167 = _hi0057.x - _lo0057.x;
    _b0167 = _hi0057.y - _lo0057.y;
    _TMP10 = max(_a0167, _b0167);
    _TMP330057 = ((_hi0057 + _lo0057)*vec2( 1.00000000E+00, 7.50000000E-01))*5.00000000E-01;
    _OUT._stretch = vec3(_TMP330057.x, _TMP330057.y, _TMP10);
    _x0169 = _IN1._video_size1.y/2.00000000E+02;
    _TMP0 = floor(_x0169);
    _TMP11 = min(2.00000000E+00, _TMP0);
    _TMP170 = max(1.00000000E+00, _TMP11);
    _OUT._ilfac = vec2(1.00000000E+00, _TMP170);
    _OUT._one = _OUT._ilfac/_ORIG1._texture_size;
    _OUT._mod_factor = (gl_MultiTexCoord0.x*_ORIG1._texture_size.x*_IN1._output_size1.x)/_ORIG1._video_size.x;
    _ret_0._position1 = _r0035;
    _ret_0._color1 = gl_Color;
    _ret_0._texCoord1 = gl_MultiTexCoord0.xy;
    gl_TexCoord[0].xy = _OUT._one;
    _ret_0._mod_factor = _OUT._mod_factor;
    gl_TexCoord[1].xy = _OUT._ilfac;
    gl_TexCoord[2].xyz = _OUT._stretch;
    gl_TexCoord[3].xy = _OUT._sinangle4;
    gl_TexCoord[4].xy = _OUT._cosangle4;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_Position = _r0035;
    gl_FrontColor = gl_Color;
    return;
} // main end
