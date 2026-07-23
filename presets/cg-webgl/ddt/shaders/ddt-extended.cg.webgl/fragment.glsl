// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/ddt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: ddt/shaders/ddt-extended.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float2 VOUT.loc : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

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
    vec2 _texCoord1;
    vec4 _t11;
    vec2 _loc1;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP52;
float _TMP51;
float _TMP50;
float _TMP49;
float _TMP48;
float _TMP47;
float _TMP46;
float _TMP45;
float _TMP44;
float _TMP43;
float _TMP42;
float _TMP41;
float _TMP40;
float _TMP39;
float _TMP38;
float _TMP37;
float _TMP36;
float _TMP35;
float _TMP34;
float _TMP33;
float _TMP32;
float _TMP31;
float _TMP30;
float _TMP29;
float _TMP28;
float _TMP27;
float _TMP26;
float _TMP25;
float _TMP24;
float _TMP23;
float _TMP22;
float _TMP21;
float _TMP20;
float _TMP19;
float _TMP18;
float _TMP17;
float _TMP53;
float _TMP54;
vec4 _TMP16;
vec4 _TMP15;
vec4 _TMP14;
vec4 _TMP13;
vec4 _TMP12;
vec4 _TMP11;
vec4 _TMP10;
vec4 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec2 _TMP0;
vec2 _pos0061;
vec2 _dir0061;
vec2 _g10061;
vec2 _g20061;
vec3 _B0061;
vec3 _C0061;
vec3 _D0061;
float _p0061;
float _q0061;
float _count10061;
float _count20061;
vec3 _color0061;
vec2 _val0065;
vec2 _c0069;
vec2 _c0071;
vec2 _c0073;
vec2 _c0075;
vec2 _c0077;
vec2 _c0079;
vec2 _c0081;
vec2 _c0083;
vec2 _c0085;
vec2 _c0087;
vec2 _c0089;
vec2 _c0091;
vec2 _c0093;
vec2 _c0095;
vec2 _c0097;
float _TMP98;
float _TMP102;
float _TMP106;
float _TMP110;
float _TMP114;
float _TMP118;
float _TMP122;
float _TMP126;
float _TMP130;
float _TMP134;
float _TMP138;
float _TMP142;
float _TMP146;
float _TMP150;
float _TMP154;
float _TMP158;
float _TMP166;
vec2 _v0167;
float _TMP174;
vec2 _v0175;
float _a0183;
float _a0185;
float _a0187;
float _a0189;
float _a0191;
float _a0193;
float _a0195;
float _a0197;
float _a0199;
float _a0201;
float _a0203;
float _a0205;
float _a0207;
float _a0209;
float _a0211;
float _a0213;
float _a0215;
float _a0217;
float _a0219;
float _a0221;
float _a0223;
float _a0225;
float _a0227;
float _a0229;
float _a0231;
float _a0233;
float _a0235;
float _a0237;
float _a0239;
float _a0241;
float _a0243;
float _a0245;
float _a0247;
float _a0249;
float _a0251;
float _a0253;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = fract(gl_TexCoord[2].xy);
    _pos0061 = _TMP0 - vec2( 5.00000000E-01, 5.00000000E-01);
    _val0065 = vec2(float((_pos0061.x > 0.00000000E+00)), float((_pos0061.y > 0.00000000E+00)));
    _dir0061 = _val0065 - vec2(float((_pos0061.x < 0.00000000E+00)), float((_pos0061.y < 0.00000000E+00)));
    _g10061 = _dir0061*gl_TexCoord[1].xy;
    _g20061 = _dir0061*gl_TexCoord[1].zw;
    _TMP1 = texture2D(_decal, gl_TexCoord[0].xy);
    _c0069 = gl_TexCoord[0].xy + _g10061;
    _TMP2 = texture2D(_decal, _c0069);
    _B0061 = _TMP2.xyz;
    _c0071 = gl_TexCoord[0].xy + _g20061;
    _TMP3 = texture2D(_decal, _c0071);
    _C0061 = _TMP3.xyz;
    _c0073 = gl_TexCoord[0].xy + _g10061 + _g20061;
    _TMP4 = texture2D(_decal, _c0073);
    _D0061 = _TMP4.xyz;
    _c0075 = (gl_TexCoord[0].xy - _g10061) - _g20061;
    _TMP5 = texture2D(_decal, _c0075);
    _c0077 = gl_TexCoord[0].xy - _g20061;
    _TMP6 = texture2D(_decal, _c0077);
    _c0079 = (gl_TexCoord[0].xy + _g10061) - _g20061;
    _TMP7 = texture2D(_decal, _c0079);
    _c0081 = (gl_TexCoord[0].xy + 2.00000000E+00*_g10061) - _g20061;
    _TMP8 = texture2D(_decal, _c0081);
    _c0083 = gl_TexCoord[0].xy - _g10061;
    _TMP9 = texture2D(_decal, _c0083);
    _c0085 = (gl_TexCoord[0].xy - _g10061) + _g20061;
    _TMP10 = texture2D(_decal, _c0085);
    _c0087 = gl_TexCoord[0].xy + 2.00000000E+00*_g10061;
    _TMP11 = texture2D(_decal, _c0087);
    _c0089 = gl_TexCoord[0].xy + 2.00000000E+00*_g10061 + _g20061;
    _TMP12 = texture2D(_decal, _c0089);
    _c0091 = (gl_TexCoord[0].xy - _g10061) + 2.00000000E+00*_g20061;
    _TMP13 = texture2D(_decal, _c0091);
    _c0093 = gl_TexCoord[0].xy + 2.00000000E+00*_g20061;
    _TMP14 = texture2D(_decal, _c0093);
    _c0095 = gl_TexCoord[0].xy + _g10061 + 2.00000000E+00*_g20061;
    _TMP15 = texture2D(_decal, _c0095);
    _c0097 = gl_TexCoord[0].xy + 2.00000000E+00*_g10061 + 2.00000000E+00*_g20061;
    _TMP16 = texture2D(_decal, _c0097);
    _TMP98 = dot(_TMP1.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP102 = dot(_TMP2.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP106 = dot(_TMP3.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP110 = dot(_TMP4.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP114 = dot(_TMP5.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP118 = dot(_TMP6.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP122 = dot(_TMP7.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP126 = dot(_TMP8.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP130 = dot(_TMP9.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP134 = dot(_TMP10.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP138 = dot(_TMP11.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP142 = dot(_TMP12.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP146 = dot(_TMP13.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP150 = dot(_TMP14.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP154 = dot(_TMP15.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _TMP158 = dot(_TMP16.xyz, vec3( 6.55360000E+04, 2.55000000E+02, 1.00000000E+00));
    _p0061 = abs(_pos0061.x);
    _q0061 = abs(_pos0061.y);
    _v0167 = _g10061 - _pos0061;
    _TMP53 = dot(_v0167, _v0167);
    _TMP54 = inversesqrt(_TMP53);
    _TMP166 = 1.00000000E+00/_TMP54;
    _v0175 = _g20061 - _pos0061;
    _TMP53 = dot(_v0175, _v0175);
    _TMP54 = inversesqrt(_TMP53);
    _TMP174 = 1.00000000E+00/_TMP54;
    _a0183 = _TMP114 - _TMP98;
    _TMP17 = abs(_a0183);
    _a0185 = _TMP118 - _TMP130;
    _TMP18 = abs(_a0185);
    _count10061 = float((_TMP17 < _TMP18));
    _a0187 = _TMP114 - _TMP98;
    _TMP19 = abs(_a0187);
    _a0189 = _TMP118 - _TMP130;
    _TMP20 = abs(_a0189);
    _count20061 = float((_TMP19 > _TMP20));
    _a0191 = _TMP118 - _TMP102;
    _TMP21 = abs(_a0191);
    _a0193 = _TMP122 - _TMP98;
    _TMP22 = abs(_a0193);
    _count10061 = _count10061 + float((_TMP21 < _TMP22));
    _a0195 = _TMP118 - _TMP102;
    _TMP23 = abs(_a0195);
    _a0197 = _TMP122 - _TMP98;
    _TMP24 = abs(_a0197);
    _count20061 = _count20061 + float((_TMP23 > _TMP24));
    _a0199 = _TMP122 - _TMP138;
    _TMP25 = abs(_a0199);
    _a0201 = _TMP126 - _TMP102;
    _TMP26 = abs(_a0201);
    _count10061 = _count10061 + float((_TMP25 < _TMP26));
    _a0203 = _TMP122 - _TMP138;
    _TMP27 = abs(_a0203);
    _a0205 = _TMP126 - _TMP102;
    _TMP28 = abs(_a0205);
    _count20061 = _count20061 + float((_TMP27 > _TMP28));
    _a0207 = _TMP130 - _TMP106;
    _TMP29 = abs(_a0207);
    _a0209 = _TMP134 - _TMP98;
    _TMP30 = abs(_a0209);
    _count10061 = _count10061 + float((_TMP29 < _TMP30));
    _a0211 = _TMP130 - _TMP106;
    _TMP31 = abs(_a0211);
    _a0213 = _TMP134 - _TMP98;
    _TMP32 = abs(_a0213);
    _count20061 = _count20061 + float((_TMP31 > _TMP32));
    _a0215 = _TMP102 - _TMP142;
    _TMP33 = abs(_a0215);
    _a0217 = _TMP138 - _TMP110;
    _TMP34 = abs(_a0217);
    _count10061 = _count10061 + float((_TMP33 < _TMP34));
    _a0219 = _TMP102 - _TMP142;
    _TMP35 = abs(_a0219);
    _a0221 = _TMP138 - _TMP110;
    _TMP36 = abs(_a0221);
    _count20061 = _count20061 + float((_TMP35 > _TMP36));
    _a0223 = _TMP134 - _TMP150;
    _TMP37 = abs(_a0223);
    _a0225 = _TMP106 - _TMP146;
    _TMP38 = abs(_a0225);
    _count10061 = _count10061 + float((_TMP37 < _TMP38));
    _a0227 = _TMP134 - _TMP150;
    _TMP39 = abs(_a0227);
    _a0229 = _TMP106 - _TMP146;
    _TMP40 = abs(_a0229);
    _count20061 = _count20061 + float((_TMP39 > _TMP40));
    _a0231 = _TMP154 - _TMP106;
    _TMP41 = abs(_a0231);
    _a0233 = _TMP150 - _TMP110;
    _TMP42 = abs(_a0233);
    _count10061 = _count10061 + float((_TMP41 < _TMP42));
    _a0235 = _TMP154 - _TMP106;
    _TMP43 = abs(_a0235);
    _a0237 = _TMP150 - _TMP110;
    _TMP44 = abs(_a0237);
    _count20061 = _count20061 + float((_TMP43 > _TMP44));
    _a0239 = _TMP158 - _TMP110;
    _TMP45 = abs(_a0239);
    _a0241 = _TMP154 - _TMP142;
    _TMP46 = abs(_a0241);
    _count10061 = _count10061 + float((_TMP45 < _TMP46));
    _a0243 = _TMP158 - _TMP110;
    _TMP47 = abs(_a0243);
    _a0245 = _TMP154 - _TMP142;
    _TMP48 = abs(_a0245);
    _count20061 = _count20061 + float((_TMP47 > _TMP48));
    _a0247 = _TMP98 - _TMP110;
    _TMP49 = abs(_a0247);
    _a0249 = _TMP102 - _TMP106;
    _TMP50 = abs(_a0249);
    if (_count10061 >= 5.00000000E+00 || _TMP49 < _TMP50 && _count20061 <= 4.00000000E+00) { // if begin
        if (_TMP166 < _TMP174) { // if begin
            _C0061 = (_TMP1.xyz + _TMP4.xyz) - _TMP2.xyz;
        } else {
            if (_TMP166 >= _TMP174) { // if begin
                _B0061 = (_TMP1.xyz + _TMP4.xyz) - _TMP3.xyz;
            } // end if
        } // end if
    } else {
        _a0251 = _TMP98 - _TMP110;
        _TMP51 = abs(_a0251);
        _a0253 = _TMP102 - _TMP106;
        _TMP52 = abs(_a0253);
        if (_count20061 >= 5.00000000E+00 || _TMP51 > _TMP52) { // if begin
            _D0061 = (_TMP2.xyz + _TMP3.xyz) - _TMP1.xyz;
        } // end if
    } // end if
    _color0061 = ((1.00000000E+00 - _p0061)*(1.00000000E+00 - _q0061))*_TMP1.xyz + (_p0061*(1.00000000E+00 - _q0061))*_B0061 + ((1.00000000E+00 - _p0061)*_q0061)*_C0061 + (_p0061*_q0061)*_D0061;
    _ret_0 = vec4(_color0061.x, _color0061.y, _color0061.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
