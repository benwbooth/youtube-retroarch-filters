// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-geom.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.IN
//semantic CRTgamma
//semantic monitorgamma
//semantic d
//semantic CURVATURE
//semantic R
//semantic cornersize
//semantic cornersmooth
//semantic x_tilt
//semantic y_tilt
//semantic overscan_x
//semantic overscan_y
//semantic DOTMASK
//semantic SHARPER
//semantic scanline_weight
//semantic lum
//semantic interlace_toggle
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float d :  : _d : -1 : 1
//var float R :  : _R : -1 : 1
//var float x_tilt :  : _x_tilt : -1 : 1
//var float y_tilt :  : _y_tilt : -1 : 1
//var float SHARPER :  : _SHARPER : -1 : 1
//var float interlace_toggle :  : _interlace_toggle : -1 : 1
//var float4x4 modelViewProj :  : _modelViewProj[0], 4 : -1 : 1
//var bool VIN.dummy : $vin. :  : 0 : 0
//var float4 color : $vin.COLOR : ATTR3 : 2 : 1
//var float4 position : $vin.POSITION : ATTR0 : 3 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 4 : 1
//var float2 t1 : $vin.TEXCOORD1 :  : 5 : 0
//var float4 main_vertex.position : $vout.POSITION : POSITION : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD0 : TEXCOORD0 : -1 : 1
//var float2 main_vertex.one : $vout.gl_TexCoord[0].xy : gl_TexCoord[0].xy : -1 : 1
//var float main_vertex.mod_factor : $vout._ret_0._mod_factor : _ret_0._mod_factor : -1 : 1
//var float2 main_vertex.ilfac : $vout.gl_TexCoord[1].xy : gl_TexCoord[1].xy : -1 : 1
//var float3 main_vertex.stretch : $vout.gl_TexCoord[2].xyz : gl_TexCoord[2].xyz : -1 : 1
//var float4 main_vertex.sin_cos_angle : $vout.gl_TexCoord[3] : gl_TexCoord[3] : -1 : 1
//var float2 main_vertex.TextureSize : $vout.gl_TexCoord[4].xy : gl_TexCoord[4].xy : -1 : 1
//var float4 main_vertex.Color : $vout.COLOR : COLOR : -1 : 1

#version 110

#extension GL_EXT_gpu_shader4 : enable

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec4 _position1;
    vec2 _texCoord1;
    vec2 _one;
    float _mod_factor;
    vec2 _ilfac;
    vec3 _stretch;
    vec4 _sin_cos_angle4;
    vec2 _TextureSize;
    vec4 _Color;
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
uniform input _IN1;
vec4 _r0052;
vec2 _x0062;
vec2 _x0068;
vec2 _c0074;
vec2 _lo0074;
vec2 _hi0074;
vec2 _TMP500074;
float _c0076;
vec2 _xy0076;
vec2 _point_0076;
vec2 _tang0076;
vec2 _poc0076;
float _A0076;
float _B0076;
float _C0076;
float _a0076;
vec2 _uv0076;
float _r0076;
float _A0078;
float _B0078;
float _C0078;
float _a0084;
float _a0094;
float _negate0098;
float _x0098;
float _ret0098;
float _a0102;
float _a0106;
float _a0110;
vec2 _uv0112;
float _r0112;
float _x0112;
float _D0112;
float _a0124;
float _a0126;
vec2 _uv0130;
float _r0130;
float _x0130;
float _D0130;
float _a0142;
float _a0144;
vec2 _uv0148;
float _r0148;
float _x0148;
float _D0148;
float _a0160;
float _a0162;
vec2 _uv0166;
float _r0166;
float _x0166;
float _D0166;
float _a0178;
float _a0180;
float _a0184;
float _b0184;
float _x0186;
float _TMP187;
uniform float _d;
uniform float _R;
uniform float _x_tilt;
uniform float _y_tilt;
uniform float _SHARPER;
uniform float _interlace_toggle;
uniform vec4 _modelViewProj[4];

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    vec2 _sinangle;
    vec2 _cosangle;

    _r0052.x = dot(_modelViewProj[0], gl_Vertex);
    _r0052.y = dot(_modelViewProj[1], gl_Vertex);
    _r0052.z = dot(_modelViewProj[2], gl_Vertex);
    _r0052.w = dot(_modelViewProj[3], gl_Vertex);
    _x0062 = vec2(_x_tilt, _y_tilt);
    _TMP2 = sin(_x0062.x);
    _TMP3 = sin(_x0062.y);
    _sinangle = vec2(_TMP2, _TMP3);
    _x0068 = vec2(_x_tilt, _y_tilt);
    _TMP4 = cos(_x0068.x);
    _TMP5 = cos(_x0068.y);
    _cosangle = vec2(_TMP4, _TMP5);
    _OUT._sin_cos_angle4 = vec4(_sinangle.x, _sinangle.y, _cosangle.x, _cosangle.y);
    _xy0076 = (-_R*_OUT._sin_cos_angle4.xy)/(1.00000000E+00 + (_R/_d)*_OUT._sin_cos_angle4.z*_OUT._sin_cos_angle4.w);
    _TMP25 = dot(_xy0076, _xy0076);
    _A0078 = _TMP25 + _d*_d;
    _TMP26 = dot(_xy0076, _OUT._sin_cos_angle4.xy);
    _B0078 = 2.00000000E+00*(_R*(_TMP26 - _d*_OUT._sin_cos_angle4.z*_OUT._sin_cos_angle4.w) - _d*_d);
    _C0078 = _d*_d + 2.00000000E+00*_R*_d*_OUT._sin_cos_angle4.z*_OUT._sin_cos_angle4.w;
    _a0084 = _B0078*_B0078 - 4.00000000E+00*_A0078*_C0078;
    _TMP28 = inversesqrt(_a0084);
    _TMP27 = 1.00000000E+00/_TMP28;
    _c0076 = (-_B0078 - _TMP27)/(2.00000000E+00*_A0078);
    _point_0076 = vec2(_c0076, _c0076)*_xy0076;
    _point_0076 = _point_0076 - vec2(-_R, -_R)*_OUT._sin_cos_angle4.xy;
    _point_0076 = _point_0076/vec2(_R, _R);
    _tang0076 = _OUT._sin_cos_angle4.xy/_OUT._sin_cos_angle4.zw;
    _poc0076 = _point_0076/_OUT._sin_cos_angle4.zw;
    _TMP12 = dot(_tang0076, _tang0076);
    _A0076 = _TMP12 + 1.00000000E+00;
    _TMP13 = dot(_poc0076, _tang0076);
    _B0076 = -2.00000000E+00*_TMP13;
    _TMP14 = dot(_poc0076, _poc0076);
    _C0076 = _TMP14 - 1.00000000E+00;
    _a0094 = _B0076*_B0076 - 4.00000000E+00*_A0076*_C0076;
    _TMP28 = inversesqrt(_a0094);
    _TMP15 = 1.00000000E+00/_TMP28;
    _a0076 = (-_B0076 + _TMP15)/(2.00000000E+00*_A0076);
    _uv0076 = (_point_0076 - _a0076*_OUT._sin_cos_angle4.xy)/_OUT._sin_cos_angle4.zw;
    _negate0098 = float((_a0076 < 0.00000000E+00));
    _x0098 = abs(_a0076);
    _ret0098 = -1.87292993E-02*_x0098;
    _ret0098 = _ret0098 + 7.42610022E-02;
    _ret0098 = _ret0098*_x0098;
    _ret0098 = _ret0098 - 2.12114394E-01;
    _ret0098 = _ret0098*_x0098;
    _ret0098 = _ret0098 + 1.57072902E+00;
    _a0102 = 1.00000000E+00 - _x0098;
    _TMP28 = inversesqrt(_a0102);
    _TMP29 = 1.00000000E+00/_TMP28;
    _ret0098 = _ret0098*_TMP29;
    _ret0098 = _ret0098 - 2.00000000E+00*_negate0098*_ret0098;
    _TMP16 = _negate0098*3.14159298E+00 + _ret0098;
    _a0106 = _R*_TMP16;
    _TMP17 = abs(_a0106);
    _r0076 = max(_TMP17, 9.99999975E-06);
    _a0110 = _r0076/_R;
    _TMP18 = sin(_a0110);
    _c0074 = (_uv0076*_r0076)/_TMP18;
    _uv0112 = vec2(-5.00000000E-01, _c0074.y);
    _TMP19 = dot(_uv0112, _uv0112);
    _TMP28 = inversesqrt(_TMP19);
    _TMP20 = 1.00000000E+00/_TMP28;
    _TMP21 = abs(_TMP20);
    _r0112 = max(_TMP21, 9.99999975E-06);
    _a0124 = _r0112/_R;
    _TMP22 = sin(_a0124);
    _uv0112 = _uv0112*(_TMP22/_r0112);
    _a0126 = _r0112/_R;
    _TMP23 = cos(_a0126);
    _x0112 = 1.00000000E+00 - _TMP23;
    _TMP24 = dot(_uv0112, _OUT._sin_cos_angle4.xy);
    _D0112 = _d/_R + _x0112*_OUT._sin_cos_angle4.z*_OUT._sin_cos_angle4.w + _TMP24;
    _TMP6 = (_d*(_uv0112*_OUT._sin_cos_angle4.zw - _x0112*_OUT._sin_cos_angle4.xy))/_D0112;
    _uv0130 = vec2(_c0074.x, -3.75000000E-01);
    _TMP19 = dot(_uv0130, _uv0130);
    _TMP28 = inversesqrt(_TMP19);
    _TMP20 = 1.00000000E+00/_TMP28;
    _TMP21 = abs(_TMP20);
    _r0130 = max(_TMP21, 9.99999975E-06);
    _a0142 = _r0130/_R;
    _TMP22 = sin(_a0142);
    _uv0130 = _uv0130*(_TMP22/_r0130);
    _a0144 = _r0130/_R;
    _TMP23 = cos(_a0144);
    _x0130 = 1.00000000E+00 - _TMP23;
    _TMP24 = dot(_uv0130, _OUT._sin_cos_angle4.xy);
    _D0130 = _d/_R + _x0130*_OUT._sin_cos_angle4.z*_OUT._sin_cos_angle4.w + _TMP24;
    _TMP7 = (_d*(_uv0130*_OUT._sin_cos_angle4.zw - _x0130*_OUT._sin_cos_angle4.xy))/_D0130;
    _lo0074 = vec2(_TMP6.x, _TMP7.y)/vec2( 1.00000000E+00, 7.50000000E-01);
    _uv0148 = vec2(5.00000000E-01, _c0074.y);
    _TMP19 = dot(_uv0148, _uv0148);
    _TMP28 = inversesqrt(_TMP19);
    _TMP20 = 1.00000000E+00/_TMP28;
    _TMP21 = abs(_TMP20);
    _r0148 = max(_TMP21, 9.99999975E-06);
    _a0160 = _r0148/_R;
    _TMP22 = sin(_a0160);
    _uv0148 = _uv0148*(_TMP22/_r0148);
    _a0162 = _r0148/_R;
    _TMP23 = cos(_a0162);
    _x0148 = 1.00000000E+00 - _TMP23;
    _TMP24 = dot(_uv0148, _OUT._sin_cos_angle4.xy);
    _D0148 = _d/_R + _x0148*_OUT._sin_cos_angle4.z*_OUT._sin_cos_angle4.w + _TMP24;
    _TMP8 = (_d*(_uv0148*_OUT._sin_cos_angle4.zw - _x0148*_OUT._sin_cos_angle4.xy))/_D0148;
    _uv0166 = vec2(_c0074.x, 3.75000000E-01);
    _TMP19 = dot(_uv0166, _uv0166);
    _TMP28 = inversesqrt(_TMP19);
    _TMP20 = 1.00000000E+00/_TMP28;
    _TMP21 = abs(_TMP20);
    _r0166 = max(_TMP21, 9.99999975E-06);
    _a0178 = _r0166/_R;
    _TMP22 = sin(_a0178);
    _uv0166 = _uv0166*(_TMP22/_r0166);
    _a0180 = _r0166/_R;
    _TMP23 = cos(_a0180);
    _x0166 = 1.00000000E+00 - _TMP23;
    _TMP24 = dot(_uv0166, _OUT._sin_cos_angle4.xy);
    _D0166 = _d/_R + _x0166*_OUT._sin_cos_angle4.z*_OUT._sin_cos_angle4.w + _TMP24;
    _TMP9 = (_d*(_uv0166*_OUT._sin_cos_angle4.zw - _x0166*_OUT._sin_cos_angle4.xy))/_D0166;
    _hi0074 = vec2(_TMP8.x, _TMP9.y)/vec2( 1.00000000E+00, 7.50000000E-01);
    _a0184 = _hi0074.x - _lo0074.x;
    _b0184 = _hi0074.y - _lo0074.y;
    _TMP10 = max(_a0184, _b0184);
    _TMP500074 = ((_hi0074 + _lo0074)*vec2( 1.00000000E+00, 7.50000000E-01))*5.00000000E-01;
    _OUT._stretch = vec3(_TMP500074.x, _TMP500074.y, _TMP10);
    _OUT._TextureSize = vec2(_SHARPER*_IN1._texture_size.x, _IN1._texture_size.y);
    _x0186 = _IN1._video_size.y/(2.00000000E+02*_interlace_toggle);
    _TMP0 = floor(_x0186);
    _TMP11 = min(2.00000000E+00, _TMP0);
    _TMP187 = max(1.00000000E+00, _TMP11);
    _OUT._ilfac = vec2(1.00000000E+00, _TMP187);
    _OUT._one = _OUT._ilfac/_OUT._TextureSize;
    _OUT._mod_factor = (gl_MultiTexCoord0.x*_IN1._texture_size.x*_IN1._output_size.x)/_IN1._video_size.x;
    _ret_0._position1 = _r0052;
    _ret_0._texCoord1 = gl_MultiTexCoord0.xy;
    gl_TexCoord[0].xy = _OUT._one;
    _ret_0._mod_factor = _OUT._mod_factor;
    gl_TexCoord[1].xy = _OUT._ilfac;
    gl_TexCoord[2].xyz = _OUT._stretch;
    gl_TexCoord[3] = _OUT._sin_cos_angle4;
    gl_TexCoord[4].xy = _OUT._TextureSize;
    _ret_0._Color = gl_Color;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_Position = _r0052;
    gl_FrontColor = gl_Color;
    return;
} // main end
