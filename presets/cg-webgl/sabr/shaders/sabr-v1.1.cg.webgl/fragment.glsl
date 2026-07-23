// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/sabr/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: sabr/shaders/sabr-v1.1.cg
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
//var float4 VOUT.xyp_1_2_3 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.xyp_5_10_15 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.xyp_6_7_8 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VOUT.xyp_9_14_9 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VOUT.xyp_11_12_13 : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float4 VOUT.xyp_16_17_18 : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
//var float4 VOUT.xyp_21_22_23 : $vin.TEXCOORD7 : TEXCOORD7 : 0 : 1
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
    vec2 _texCoord;
    vec4 _xyp_1_2_31;
    vec4 _xyp_5_10_151;
    vec4 _xyp_6_7_81;
    vec4 _xyp_9_14_91;
    vec4 _xyp_11_12_131;
    vec4 _xyp_16_17_181;
    vec4 _xyp_21_22_231;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP53;
vec3 _TMP52;
vec3 _TMP51;
vec3 _TMP50;
float _TMP46;
float _TMP47;
float _TMP48;
float _TMP49;
float _TMP42;
float _TMP43;
float _TMP44;
float _TMP45;
float _TMP38;
float _TMP39;
float _TMP40;
float _TMP41;
float _TMP34;
float _TMP35;
float _TMP36;
float _TMP37;
bvec4 _TMP31;
bvec4 _TMP30;
bvec4 _TMP29;
bvec4 _TMP28;
bvec4 _TMP27;
bvec4 _TMP26;
bvec4 _TMP25;
bvec4 _TMP24;
bvec4 _TMP23;
bvec4 _TMP22;
bvec4 _TMP21;
vec4 _TMP64;
float _TMP57;
float _TMP56;
float _TMP55;
float _TMP54;
vec4 _TMP20;
vec4 _TMP19;
vec4 _TMP18;
vec4 _TMP17;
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
vec4 _TMP0;
uniform input _IN1;
vec4 _p70071;
vec4 _p80071;
vec4 _p120071;
vec4 _p140071;
vec4 _p190071;
vec4 _p230071;
vec2 _fp0071;
vec4 _t450071;
vec4 _t150071;
vec4 _t600071;
bvec4 _fx450071;
bvec4 _fx150071;
bvec4 _fx600071;
bvec4 _fxrn0071;
vec4 _ma450071;
vec4 _ma150071;
vec4 _ma600071;
vec4 _marn0071;
vec4 _e450071;
vec4 _econt0071;
bvec4 _r450071;
bvec4 _r150071;
bvec4 _r600071;
bvec4 _edr450071;
bvec4 _edr150071;
bvec4 _edr600071;
bvec4 _edrrn0071;
vec4 _px0071;
vec3 _res0071;
vec2 _x0175;
vec4 _x0179;
vec4 _TMP180;
vec4 _x0189;
vec4 _TMP190;
vec4 _x0199;
vec4 _TMP200;
vec4 _x0209;
vec4 _TMP210;
vec4 _TMP218;
vec4 _a0221;
vec4 _TMP222;
vec4 _a0225;
vec4 _TMP226;
vec4 _a0229;
vec4 _TMP230;
vec4 _a0233;
vec4 _TMP234;
vec4 _a0237;
vec4 _TMP240;
vec4 _a0243;
vec4 _TMP244;
vec4 _a0247;
vec4 _TMP248;
vec4 _a0251;
vec4 _TMP252;
vec4 _a0255;
vec4 _TMP256;
vec4 _a0259;
vec4 _TMP260;
vec4 _a0263;
vec4 _TMP264;
vec4 _a0267;
vec4 _TMP270;
vec4 _a0273;
vec4 _TMP276;
vec4 _a0279;
vec4 _TMP282;
vec4 _a0285;
vec4 _TMP288;
vec4 _a0291;
vec4 _TMP294;
vec4 _a0297;
vec4 _TMP300;
vec4 _a0303;
vec4 _TMP306;
vec4 _a0309;
vec4 _TMP312;
vec4 _a0315;
vec4 _TMP318;
vec4 _a0321;
vec4 _TMP324;
vec4 _a0327;
vec4 _TMP330;
vec4 _a0333;
vec4 _TMP334;
vec4 _a0337;
vec4 _TMP338;
vec4 _a0341;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[1].xw);
    _TMP1 = texture2D(_decal, gl_TexCoord[1].yw);
    _TMP2 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP3 = texture2D(_decal, gl_TexCoord[3].xw);
    _TMP4 = texture2D(_decal, gl_TexCoord[3].yw);
    _TMP5 = texture2D(_decal, gl_TexCoord[3].zw);
    _TMP6 = texture2D(_decal, gl_TexCoord[5].xw);
    _TMP7 = texture2D(_decal, gl_TexCoord[5].yw);
    _TMP8 = texture2D(_decal, gl_TexCoord[5].zw);
    _TMP9 = texture2D(_decal, gl_TexCoord[6].xw);
    _TMP10 = texture2D(_decal, gl_TexCoord[6].yw);
    _TMP11 = texture2D(_decal, gl_TexCoord[6].zw);
    _TMP12 = texture2D(_decal, gl_TexCoord[7].xw);
    _TMP13 = texture2D(_decal, gl_TexCoord[7].yw);
    _TMP14 = texture2D(_decal, gl_TexCoord[7].zw);
    _TMP15 = texture2D(_decal, gl_TexCoord[2].xy);
    _TMP16 = texture2D(_decal, gl_TexCoord[2].xz);
    _TMP17 = texture2D(_decal, gl_TexCoord[2].xw);
    _TMP18 = texture2D(_decal, gl_TexCoord[4].xy);
    _TMP19 = texture2D(_decal, gl_TexCoord[4].xz);
    _TMP20 = texture2D(_decal, gl_TexCoord[4].xw);
    _TMP54 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP4.xyz);
    _TMP55 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP6.xyz);
    _TMP56 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP10.xyz);
    _TMP57 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP8.xyz);
    _p70071 = vec4(_TMP54, _TMP55, _TMP56, _TMP57);
    _TMP54 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP5.xyz);
    _TMP55 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP3.xyz);
    _TMP56 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP9.xyz);
    _TMP57 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP11.xyz);
    _p80071 = vec4(_TMP54, _TMP55, _TMP56, _TMP57);
    _TMP54 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP7.xyz);
    _TMP55 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP7.xyz);
    _TMP56 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP7.xyz);
    _TMP57 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP7.xyz);
    _p120071 = vec4(_TMP54, _TMP55, _TMP56, _TMP57);
    _TMP54 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP19.xyz);
    _TMP55 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP1.xyz);
    _TMP56 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP16.xyz);
    _TMP57 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP13.xyz);
    _p140071 = vec4(_TMP54, _TMP55, _TMP56, _TMP57);
    _TMP54 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP20.xyz);
    _TMP55 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP2.xyz);
    _TMP56 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP15.xyz);
    _TMP57 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP12.xyz);
    _p190071 = vec4(_TMP54, _TMP55, _TMP56, _TMP57);
    _TMP54 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP14.xyz);
    _TMP55 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP18.xyz);
    _TMP56 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP0.xyz);
    _TMP57 = dot(vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02), _TMP17.xyz);
    _p230071 = vec4(_TMP54, _TMP55, _TMP56, _TMP57);
    _x0175 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _fp0071 = fract(_x0175);
    _t450071 = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp0071.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp0071.x;
    _t150071 = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp0071.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp0071.x;
    _t600071 = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp0071.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp0071.x;
    _fx450071 = bvec4(_t450071.x > 1.29999995E+00, _t450071.y > 3.00000012E-01, _t450071.z > -6.99999988E-01, _t450071.w > 3.00000012E-01);
    _fx150071 = bvec4(_t150071.x > 8.99999976E-01, _t150071.y > 8.00000012E-01, _t150071.z > -6.00000024E-01, _t150071.w > -2.00000003E-01);
    _fx600071 = bvec4(_t600071.x > 1.79999995E+00, _t600071.y > -1.00000001E-01, _t600071.z > -1.20000005E+00, _t600071.w > 4.00000006E-01);
    _fxrn0071 = bvec4(_t450071.x > 1.50000000E+00, _t450071.y > 5.00000000E-01, _t450071.z > -5.00000000E-01, _t450071.w > 5.00000000E-01);
    _x0179 = (_t450071 - vec4( 1.10000002E+00, 9.99999940E-02, -8.99999976E-01, 9.99999940E-02))/vec4( 7.99999952E-01, 7.99999952E-01, 7.99999952E-01, 7.99999952E-01);
    _TMP64 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0179);
    _TMP180 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP64);
    _ma450071 = _TMP180*_TMP180*(3.00000000E+00 - 2.00000000E+00*_TMP180);
    _x0189 = (_t150071 - vec4( 8.00000012E-01, 6.00000024E-01, -6.99999988E-01, -4.00000006E-01))/vec4( 4.00000036E-01, 7.99999952E-01, 3.99999976E-01, 8.00000012E-01);
    _TMP64 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0189);
    _TMP190 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP64);
    _ma150071 = _TMP190*_TMP190*(3.00000000E+00 - 2.00000000E+00*_TMP190);
    _x0199 = (_t600071 - vec4( 1.60000002E+00, -2.00000003E-01, -1.39999998E+00, 3.00000012E-01))/vec4( 8.00000072E-01, 4.00000006E-01, 7.99999952E-01, 3.99999976E-01);
    _TMP64 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0199);
    _TMP200 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP64);
    _ma600071 = _TMP200*_TMP200*(3.00000000E+00 - 2.00000000E+00*_TMP200);
    _x0209 = (_t450071 - vec4( 1.30000007E+00, 3.00000012E-01, -6.99999988E-01, 3.00000012E-01))/vec4( 7.99999833E-01, 8.00000012E-01, 8.00000012E-01, 8.00000012E-01);
    _TMP64 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0209);
    _TMP210 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP64);
    _marn0071 = _TMP210*_TMP210*(3.00000000E+00 - 2.00000000E+00*_TMP210);
    _a0221 = _p120071 - _p80071;
    _TMP218 = abs(_a0221);
    _a0225 = _p120071 - _p80071.zwxy;
    _TMP222 = abs(_a0225);
    _a0229 = _p80071.wxyz - _p140071.wxyz;
    _TMP226 = abs(_a0229);
    _a0233 = _p80071.wxyz - _p140071;
    _TMP230 = abs(_a0233);
    _a0237 = _p70071.zwxy - _p70071.wxyz;
    _TMP234 = abs(_a0237);
    _e450071 = _TMP218 + _TMP222 + _TMP226 + _TMP230 + 4.00000000E+00*_TMP234;
    _a0243 = _p70071.zwxy - _p70071.yzwx;
    _TMP240 = abs(_a0243);
    _a0247 = _p70071.zwxy - _p230071;
    _TMP244 = abs(_a0247);
    _a0251 = _p70071.wxyz - _p70071;
    _TMP248 = abs(_a0251);
    _a0255 = _p70071.wxyz - _p190071;
    _TMP252 = abs(_a0255);
    _a0259 = _p120071 - _p80071.wxyz;
    _TMP256 = abs(_a0259);
    _econt0071 = _TMP240 + _TMP244 + _TMP248 + _TMP252 + 4.00000000E+00*_TMP256;
    _a0263 = _p70071.wxyz - _p80071.zwxy;
    _TMP260 = abs(_a0263);
    _a0267 = _p80071 - _p70071.zwxy;
    _TMP264 = abs(_a0267);
    _a0273 = _p70071.wxyz - _p70071;
    _TMP270 = abs(_a0273);
    _TMP21 = bvec4(_TMP270.x < 4.16666657E-01, _TMP270.y < 4.16666657E-01, _TMP270.z < 4.16666657E-01, _TMP270.w < 4.16666657E-01);
    _a0279 = _p70071.wxyz - _p80071;
    _TMP276 = abs(_a0279);
    _TMP22 = bvec4(_TMP276.x < 4.16666657E-01, _TMP276.y < 4.16666657E-01, _TMP276.z < 4.16666657E-01, _TMP276.w < 4.16666657E-01);
    _a0285 = _p70071.zwxy - _p70071.yzwx;
    _TMP282 = abs(_a0285);
    _TMP23 = bvec4(_TMP282.x < 4.16666657E-01, _TMP282.y < 4.16666657E-01, _TMP282.z < 4.16666657E-01, _TMP282.w < 4.16666657E-01);
    _a0291 = _p70071.zwxy - _p80071.zwxy;
    _TMP288 = abs(_a0291);
    _TMP24 = bvec4(_TMP288.x < 4.16666657E-01, _TMP288.y < 4.16666657E-01, _TMP288.z < 4.16666657E-01, _TMP288.w < 4.16666657E-01);
    _a0297 = _p120071 - _p80071.wxyz;
    _TMP294 = abs(_a0297);
    _TMP25 = bvec4(_TMP294.x < 4.16666657E-01, _TMP294.y < 4.16666657E-01, _TMP294.z < 4.16666657E-01, _TMP294.w < 4.16666657E-01);
    _a0303 = _p70071.wxyz - _p140071;
    _TMP300 = abs(_a0303);
    _TMP26 = bvec4(_TMP300.x < 4.16666657E-01, _TMP300.y < 4.16666657E-01, _TMP300.z < 4.16666657E-01, _TMP300.w < 4.16666657E-01);
    _a0309 = _p70071.wxyz - _p190071;
    _TMP306 = abs(_a0309);
    _TMP27 = bvec4(_TMP306.x < 4.16666657E-01, _TMP306.y < 4.16666657E-01, _TMP306.z < 4.16666657E-01, _TMP306.w < 4.16666657E-01);
    _a0315 = _p70071.zwxy - _p140071.wxyz;
    _TMP312 = abs(_a0315);
    _TMP28 = bvec4(_TMP312.x < 4.16666657E-01, _TMP312.y < 4.16666657E-01, _TMP312.z < 4.16666657E-01, _TMP312.w < 4.16666657E-01);
    _a0321 = _p70071.zwxy - _p230071;
    _TMP318 = abs(_a0321);
    _TMP29 = bvec4(_TMP318.x < 4.16666657E-01, _TMP318.y < 4.16666657E-01, _TMP318.z < 4.16666657E-01, _TMP318.w < 4.16666657E-01);
    _a0327 = _p120071 - _p80071.zwxy;
    _TMP324 = abs(_a0327);
    _TMP30 = bvec4(_TMP324.x < 4.16666657E-01, _TMP324.y < 4.16666657E-01, _TMP324.z < 4.16666657E-01, _TMP324.w < 4.16666657E-01);
    _a0333 = _p120071 - _p80071;
    _TMP330 = abs(_a0333);
    _TMP31 = bvec4(_TMP330.x < 4.16666657E-01, _TMP330.y < 4.16666657E-01, _TMP330.z < 4.16666657E-01, _TMP330.w < 4.16666657E-01);
    _r450071 = bvec4(_p120071.x != _p70071.w && _p120071.x != _p70071.z && (!_TMP21.x && !_TMP22.x || !_TMP23.x && !_TMP24.x || _TMP25.x && (!_TMP26.x && !_TMP27.x || !_TMP28.x && !_TMP29.x) || _TMP30.x || _TMP31.x), _p120071.y != _p70071.x && _p120071.y != _p70071.w && (!_TMP21.y && !_TMP22.y || !_TMP23.y && !_TMP24.y || _TMP25.y && (!_TMP26.y && !_TMP27.y || !_TMP28.y && !_TMP29.y) || _TMP30.y || _TMP31.y), _p120071.z != _p70071.y && _p120071.z != _p70071.x && (!_TMP21.z && !_TMP22.z || !_TMP23.z && !_TMP24.z || _TMP25.z && (!_TMP26.z && !_TMP27.z || !_TMP28.z && !_TMP29.z) || _TMP30.z || _TMP31.z), _p120071.w != _p70071.z && _p120071.w != _p70071.y && (!_TMP21.w && !_TMP22.w || !_TMP23.w && !_TMP24.w || _TMP25.w && (!_TMP26.w && !_TMP27.w || !_TMP28.w && !_TMP29.w) || _TMP30.w || _TMP31.w));
    _r150071 = bvec4(_p120071.x != _p80071.z && _p70071.y != _p80071.z, _p120071.y != _p80071.w && _p70071.z != _p80071.w, _p120071.z != _p80071.x && _p70071.w != _p80071.x, _p120071.w != _p80071.y && _p70071.x != _p80071.y);
    _r600071 = bvec4(_p120071.x != _p80071.x && _p70071.x != _p80071.x, _p120071.y != _p80071.y && _p70071.y != _p80071.y, _p120071.z != _p80071.z && _p70071.z != _p80071.z, _p120071.w != _p80071.w && _p70071.w != _p80071.w);
    _edr450071 = bvec4(_e450071.x < _econt0071.x && _r450071.x, _e450071.y < _econt0071.y && _r450071.y, _e450071.z < _econt0071.z && _r450071.z, _e450071.w < _econt0071.w && _r450071.w);
    _edr150071 = bvec4(_edr450071.x && (2.00000000E+00*_TMP260).x <= _TMP264.x && _r150071.x, _edr450071.y && (2.00000000E+00*_TMP260).y <= _TMP264.y && _r150071.y, _edr450071.z && (2.00000000E+00*_TMP260).z <= _TMP264.z && _r150071.z, _edr450071.w && (2.00000000E+00*_TMP260).w <= _TMP264.w && _r150071.w);
    _edr600071 = bvec4(_edr450071.x && (2.00000000E+00*_TMP264).x <= _TMP260.x && _r600071.x, _edr450071.y && (2.00000000E+00*_TMP264).y <= _TMP260.y && _r600071.y, _edr450071.z && (2.00000000E+00*_TMP264).z <= _TMP260.z && _r600071.z, _edr450071.w && (2.00000000E+00*_TMP264).w <= _TMP260.w && _r600071.w);
    _edrrn0071 = bvec4(_e450071.x <= _econt0071.x, _e450071.y <= _econt0071.y, _e450071.z <= _econt0071.z, _e450071.w <= _econt0071.w);
    _a0337 = _p120071 - _p70071.zwxy;
    _TMP334 = abs(_a0337);
    _a0341 = _p120071 - _p70071.wxyz;
    _TMP338 = abs(_a0341);
    _px0071 = vec4(float((_TMP338.x >= _TMP334.x)), float((_TMP338.y >= _TMP334.y)), float((_TMP338.z >= _TMP334.z)), float((_TMP338.w >= _TMP334.w)));
    if (_edr150071.x && _fx150071.x) { // if begin
        _TMP34 = _ma150071.x;
    } else {
        if (_edr600071.x && _fx600071.x) { // if begin
            _TMP35 = _ma600071.x;
        } else {
            if (_edr450071.x && _fx450071.x) { // if begin
                _TMP36 = _ma450071.x;
            } else {
                if (_edrrn0071.x && _fxrn0071.x) { // if begin
                    _TMP37 = _marn0071.x;
                } else {
                    _TMP37 = 0.00000000E+00;
                } // end if
                _TMP36 = _TMP37;
            } // end if
            _TMP35 = _TMP36;
        } // end if
        _TMP34 = _TMP35;
    } // end if
    if (_edr150071.y && _fx150071.y) { // if begin
        _TMP38 = _ma150071.y;
    } else {
        if (_edr600071.y && _fx600071.y) { // if begin
            _TMP39 = _ma600071.y;
        } else {
            if (_edr450071.y && _fx450071.y) { // if begin
                _TMP40 = _ma450071.y;
            } else {
                if (_edrrn0071.y && _fxrn0071.y) { // if begin
                    _TMP41 = _marn0071.y;
                } else {
                    _TMP41 = 0.00000000E+00;
                } // end if
                _TMP40 = _TMP41;
            } // end if
            _TMP39 = _TMP40;
        } // end if
        _TMP38 = _TMP39;
    } // end if
    if (_edr150071.z && _fx150071.z) { // if begin
        _TMP42 = _ma150071.z;
    } else {
        if (_edr600071.z && _fx600071.z) { // if begin
            _TMP43 = _ma600071.z;
        } else {
            if (_edr450071.z && _fx450071.z) { // if begin
                _TMP44 = _ma450071.z;
            } else {
                if (_edrrn0071.z && _fxrn0071.z) { // if begin
                    _TMP45 = _marn0071.z;
                } else {
                    _TMP45 = 0.00000000E+00;
                } // end if
                _TMP44 = _TMP45;
            } // end if
            _TMP43 = _TMP44;
        } // end if
        _TMP42 = _TMP43;
    } // end if
    if (_edr150071.w && _fx150071.w) { // if begin
        _TMP46 = _ma150071.w;
    } else {
        if (_edr600071.w && _fx600071.w) { // if begin
            _TMP47 = _ma600071.w;
        } else {
            if (_edr450071.w && _fx450071.w) { // if begin
                _TMP48 = _ma450071.w;
            } else {
                if (_edrrn0071.w && _fxrn0071.w) { // if begin
                    _TMP49 = _marn0071.w;
                } else {
                    _TMP49 = 0.00000000E+00;
                } // end if
                _TMP48 = _TMP49;
            } // end if
            _TMP47 = _TMP48;
        } // end if
        _TMP46 = _TMP47;
    } // end if
    _TMP50 = _TMP8.xyz + _px0071.x*(_TMP10.xyz - _TMP8.xyz);
    _res0071 = _TMP7.xyz + _TMP34*(_TMP50 - _TMP7.xyz);
    _TMP51 = _TMP4.xyz + _px0071.y*(_TMP8.xyz - _TMP4.xyz);
    _res0071 = _res0071 + _TMP38*(_TMP51 - _res0071);
    _TMP52 = _TMP6.xyz + _px0071.z*(_TMP4.xyz - _TMP6.xyz);
    _res0071 = _res0071 + _TMP42*(_TMP52 - _res0071);
    _TMP53 = _TMP10.xyz + _px0071.w*(_TMP6.xyz - _TMP10.xyz);
    _res0071 = _res0071 + _TMP46*(_TMP53 - _res0071);
    _ret_0 = vec4(_res0071.x, _res0071.y, _res0071.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
