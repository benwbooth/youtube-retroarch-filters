// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/sabr/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: sabr/shaders/sabr-v3.0.cg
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
vec3 _TMP46;
float _TMP45;
float _TMP44;
float _TMP43;
vec3 _TMP42;
vec3 _TMP41;
vec3 _TMP40;
vec3 _TMP39;
vec3 _TMP38;
vec3 _TMP37;
vec3 _TMP36;
vec3 _TMP35;
vec4 _TMP34;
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
vec4 _TMP57;
float _TMP50;
float _TMP49;
float _TMP48;
float _TMP47;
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
vec4 _p70064;
vec4 _p80064;
vec4 _p120064;
vec4 _p140064;
vec4 _p190064;
vec4 _p230064;
vec2 _fp0064;
vec4 _ma450064;
vec4 _ma300064;
vec4 _ma600064;
vec4 _marn0064;
vec4 _e450064;
vec4 _econt0064;
bvec4 _r450064;
bvec4 _r300064;
bvec4 _r600064;
bvec4 _edr450064;
bvec4 _edrrn0064;
bvec4 _edr300064;
bvec4 _edr600064;
vec4 _final450064;
vec4 _final300064;
vec4 _final600064;
vec4 _final360064;
vec4 _finalrn0064;
vec4 _px0064;
vec4 _mac0064;
vec3 _res10064;
vec3 _res20064;
vec2 _x0168;
vec4 _x0170;
vec4 _x0172;
vec4 _TMP173;
vec4 _x0180;
vec4 _x0182;
vec4 _TMP183;
vec4 _x0190;
vec4 _x0192;
vec4 _TMP193;
vec4 _x0200;
vec4 _x0202;
vec4 _TMP203;
vec4 _TMP211;
vec4 _a0214;
vec4 _TMP215;
vec4 _a0218;
vec4 _TMP219;
vec4 _a0222;
vec4 _TMP223;
vec4 _a0226;
vec4 _TMP227;
vec4 _a0230;
vec4 _TMP233;
vec4 _a0236;
vec4 _TMP237;
vec4 _a0240;
vec4 _TMP241;
vec4 _a0244;
vec4 _TMP245;
vec4 _a0248;
vec4 _TMP249;
vec4 _a0252;
vec4 _TMP253;
vec4 _a0256;
vec4 _TMP257;
vec4 _a0260;
vec4 _TMP263;
vec4 _a0266;
vec4 _TMP269;
vec4 _a0272;
vec4 _TMP275;
vec4 _a0278;
vec4 _TMP281;
vec4 _a0284;
vec4 _TMP287;
vec4 _a0290;
vec4 _TMP293;
vec4 _a0296;
vec4 _TMP299;
vec4 _a0302;
vec4 _TMP305;
vec4 _a0308;
vec4 _TMP311;
vec4 _a0314;
vec4 _TMP317;
vec4 _a0320;
vec4 _TMP323;
vec4 _a0326;
vec4 _TMP327;
vec4 _a0330;
vec4 _TMP331;
vec4 _a0334;
vec3 _df0372;
vec3 _a0374;
vec3 _df0376;
vec3 _a0378;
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
    _TMP47 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP4.xyz);
    _TMP48 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP6.xyz);
    _TMP49 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP10.xyz);
    _TMP50 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP8.xyz);
    _p70064 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
    _TMP47 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP5.xyz);
    _TMP48 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP3.xyz);
    _TMP49 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP9.xyz);
    _TMP50 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP11.xyz);
    _p80064 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
    _TMP47 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP7.xyz);
    _TMP48 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP7.xyz);
    _TMP49 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP7.xyz);
    _TMP50 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP7.xyz);
    _p120064 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
    _TMP47 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP19.xyz);
    _TMP48 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP1.xyz);
    _TMP49 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP16.xyz);
    _TMP50 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP13.xyz);
    _p140064 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
    _TMP47 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP20.xyz);
    _TMP48 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP2.xyz);
    _TMP49 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP15.xyz);
    _TMP50 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP12.xyz);
    _p190064 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
    _TMP47 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP14.xyz);
    _TMP48 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP18.xyz);
    _TMP49 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP0.xyz);
    _TMP50 = dot(vec3( 2.09999993E-01, 7.20000029E-01, 7.00000003E-02), _TMP17.xyz);
    _p230064 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
    _x0168 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _fp0064 = fract(_x0168);
    _x0170 = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp0064.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp0064.x;
    _x0172 = (_x0170 - vec4( 1.10000002E+00, 9.99999940E-02, -8.99999976E-01, 9.99999940E-02))/vec4( 7.99999952E-01, 7.99999952E-01, 7.99999952E-01, 7.99999952E-01);
    _TMP57 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0172);
    _TMP173 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP57);
    _ma450064 = _TMP173*_TMP173*(3.00000000E+00 - 2.00000000E+00*_TMP173);
    _x0180 = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp0064.y + vec4( 5.00000000E-01, 2.00000000E+00, -5.00000000E-01, -2.00000000E+00)*_fp0064.x;
    _x0182 = (_x0180 - vec4( 8.00000012E-01, 6.00000024E-01, -6.99999988E-01, -4.00000006E-01))/vec4( 4.00000036E-01, 7.99999952E-01, 3.99999976E-01, 8.00000012E-01);
    _TMP57 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0182);
    _TMP183 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP57);
    _ma300064 = _TMP183*_TMP183*(3.00000000E+00 - 2.00000000E+00*_TMP183);
    _x0190 = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp0064.y + vec4( 2.00000000E+00, 5.00000000E-01, -2.00000000E+00, -5.00000000E-01)*_fp0064.x;
    _x0192 = (_x0190 - vec4( 1.60000002E+00, -2.00000003E-01, -1.39999998E+00, 3.00000012E-01))/vec4( 8.00000072E-01, 4.00000006E-01, 7.99999952E-01, 3.99999976E-01);
    _TMP57 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0192);
    _TMP193 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP57);
    _ma600064 = _TMP193*_TMP193*(3.00000000E+00 - 2.00000000E+00*_TMP193);
    _x0200 = vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00)*_fp0064.y + vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00)*_fp0064.x;
    _x0202 = (_x0200 - vec4( 1.30000007E+00, 3.00000012E-01, -6.99999988E-01, 3.00000012E-01))/vec4( 7.99999833E-01, 8.00000012E-01, 8.00000012E-01, 8.00000012E-01);
    _TMP57 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0202);
    _TMP203 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP57);
    _marn0064 = _TMP203*_TMP203*(3.00000000E+00 - 2.00000000E+00*_TMP203);
    _a0214 = _p120064 - _p80064;
    _TMP211 = abs(_a0214);
    _a0218 = _p120064 - _p80064.zwxy;
    _TMP215 = abs(_a0218);
    _a0222 = _p80064.wxyz - _p140064.wxyz;
    _TMP219 = abs(_a0222);
    _a0226 = _p80064.wxyz - _p140064;
    _TMP223 = abs(_a0226);
    _a0230 = _p70064.zwxy - _p70064.wxyz;
    _TMP227 = abs(_a0230);
    _e450064 = _TMP211 + _TMP215 + _TMP219 + _TMP223 + 4.00000000E+00*_TMP227;
    _a0236 = _p70064.zwxy - _p70064.yzwx;
    _TMP233 = abs(_a0236);
    _a0240 = _p70064.zwxy - _p230064;
    _TMP237 = abs(_a0240);
    _a0244 = _p70064.wxyz - _p70064;
    _TMP241 = abs(_a0244);
    _a0248 = _p70064.wxyz - _p190064;
    _TMP245 = abs(_a0248);
    _a0252 = _p120064 - _p80064.wxyz;
    _TMP249 = abs(_a0252);
    _econt0064 = _TMP233 + _TMP237 + _TMP241 + _TMP245 + 4.00000000E+00*_TMP249;
    _a0256 = _p70064.wxyz - _p80064.zwxy;
    _TMP253 = abs(_a0256);
    _a0260 = _p80064 - _p70064.zwxy;
    _TMP257 = abs(_a0260);
    _a0266 = _p70064.wxyz - _p70064;
    _TMP263 = abs(_a0266);
    _TMP21 = bvec4(_TMP263.x < 3.19999993E-01, _TMP263.y < 3.19999993E-01, _TMP263.z < 3.19999993E-01, _TMP263.w < 3.19999993E-01);
    _a0272 = _p70064.wxyz - _p80064;
    _TMP269 = abs(_a0272);
    _TMP22 = bvec4(_TMP269.x < 3.19999993E-01, _TMP269.y < 3.19999993E-01, _TMP269.z < 3.19999993E-01, _TMP269.w < 3.19999993E-01);
    _a0278 = _p70064.zwxy - _p70064.yzwx;
    _TMP275 = abs(_a0278);
    _TMP23 = bvec4(_TMP275.x < 3.19999993E-01, _TMP275.y < 3.19999993E-01, _TMP275.z < 3.19999993E-01, _TMP275.w < 3.19999993E-01);
    _a0284 = _p70064.zwxy - _p80064.zwxy;
    _TMP281 = abs(_a0284);
    _TMP24 = bvec4(_TMP281.x < 3.19999993E-01, _TMP281.y < 3.19999993E-01, _TMP281.z < 3.19999993E-01, _TMP281.w < 3.19999993E-01);
    _a0290 = _p120064 - _p80064.wxyz;
    _TMP287 = abs(_a0290);
    _TMP25 = bvec4(_TMP287.x < 3.19999993E-01, _TMP287.y < 3.19999993E-01, _TMP287.z < 3.19999993E-01, _TMP287.w < 3.19999993E-01);
    _a0296 = _p70064.wxyz - _p140064;
    _TMP293 = abs(_a0296);
    _TMP26 = bvec4(_TMP293.x < 3.19999993E-01, _TMP293.y < 3.19999993E-01, _TMP293.z < 3.19999993E-01, _TMP293.w < 3.19999993E-01);
    _a0302 = _p70064.wxyz - _p190064;
    _TMP299 = abs(_a0302);
    _TMP27 = bvec4(_TMP299.x < 3.19999993E-01, _TMP299.y < 3.19999993E-01, _TMP299.z < 3.19999993E-01, _TMP299.w < 3.19999993E-01);
    _a0308 = _p70064.zwxy - _p140064.wxyz;
    _TMP305 = abs(_a0308);
    _TMP28 = bvec4(_TMP305.x < 3.19999993E-01, _TMP305.y < 3.19999993E-01, _TMP305.z < 3.19999993E-01, _TMP305.w < 3.19999993E-01);
    _a0314 = _p70064.zwxy - _p230064;
    _TMP311 = abs(_a0314);
    _TMP29 = bvec4(_TMP311.x < 3.19999993E-01, _TMP311.y < 3.19999993E-01, _TMP311.z < 3.19999993E-01, _TMP311.w < 3.19999993E-01);
    _a0320 = _p120064 - _p80064.zwxy;
    _TMP317 = abs(_a0320);
    _TMP30 = bvec4(_TMP317.x < 3.19999993E-01, _TMP317.y < 3.19999993E-01, _TMP317.z < 3.19999993E-01, _TMP317.w < 3.19999993E-01);
    _a0326 = _p120064 - _p80064;
    _TMP323 = abs(_a0326);
    _TMP31 = bvec4(_TMP323.x < 3.19999993E-01, _TMP323.y < 3.19999993E-01, _TMP323.z < 3.19999993E-01, _TMP323.w < 3.19999993E-01);
    _r450064 = bvec4(_p120064.x != _p70064.w && _p120064.x != _p70064.z && (!_TMP21.x && !_TMP22.x || !_TMP23.x && !_TMP24.x || _TMP25.x && (!_TMP26.x && !_TMP27.x || !_TMP28.x && !_TMP29.x) || _TMP30.x || _TMP31.x), _p120064.y != _p70064.x && _p120064.y != _p70064.w && (!_TMP21.y && !_TMP22.y || !_TMP23.y && !_TMP24.y || _TMP25.y && (!_TMP26.y && !_TMP27.y || !_TMP28.y && !_TMP29.y) || _TMP30.y || _TMP31.y), _p120064.z != _p70064.y && _p120064.z != _p70064.x && (!_TMP21.z && !_TMP22.z || !_TMP23.z && !_TMP24.z || _TMP25.z && (!_TMP26.z && !_TMP27.z || !_TMP28.z && !_TMP29.z) || _TMP30.z || _TMP31.z), _p120064.w != _p70064.z && _p120064.w != _p70064.y && (!_TMP21.w && !_TMP22.w || !_TMP23.w && !_TMP24.w || _TMP25.w && (!_TMP26.w && !_TMP27.w || !_TMP28.w && !_TMP29.w) || _TMP30.w || _TMP31.w));
    _r300064 = bvec4(_p120064.x != _p80064.z && _p70064.y != _p80064.z, _p120064.y != _p80064.w && _p70064.z != _p80064.w, _p120064.z != _p80064.x && _p70064.w != _p80064.x, _p120064.w != _p80064.y && _p70064.x != _p80064.y);
    _r600064 = bvec4(_p120064.x != _p80064.x && _p70064.x != _p80064.x, _p120064.y != _p80064.y && _p70064.y != _p80064.y, _p120064.z != _p80064.z && _p70064.z != _p80064.z, _p120064.w != _p80064.w && _p70064.w != _p80064.w);
    _edr450064 = bvec4(_e450064.x < _econt0064.x && _r450064.x, _e450064.y < _econt0064.y && _r450064.y, _e450064.z < _econt0064.z && _r450064.z, _e450064.w < _econt0064.w && _r450064.w);
    _edrrn0064 = bvec4(_e450064.x <= _econt0064.x, _e450064.y <= _econt0064.y, _e450064.z <= _econt0064.z, _e450064.w <= _econt0064.w);
    _edr300064 = bvec4((_TMP253*2.00000000E+00).x <= _TMP257.x && _r300064.x, (_TMP253*2.00000000E+00).y <= _TMP257.y && _r300064.y, (_TMP253*2.00000000E+00).z <= _TMP257.z && _r300064.z, (_TMP253*2.00000000E+00).w <= _TMP257.w && _r300064.w);
    _edr600064 = bvec4((_TMP257*2.00000000E+00).x <= _TMP253.x && _r600064.x, (_TMP257*2.00000000E+00).y <= _TMP253.y && _r600064.y, (_TMP257*2.00000000E+00).z <= _TMP253.z && _r600064.z, (_TMP257*2.00000000E+00).w <= _TMP253.w && _r600064.w);
    _final450064 = vec4(float((!_edr300064.x && !_edr600064.x && _edr450064.x)), float((!_edr300064.y && !_edr600064.y && _edr450064.y)), float((!_edr300064.z && !_edr600064.z && _edr450064.z)), float((!_edr300064.w && !_edr600064.w && _edr450064.w)));
    _final300064 = vec4(float((_edr450064.x && _edr300064.x && !_edr600064.x)), float((_edr450064.y && _edr300064.y && !_edr600064.y)), float((_edr450064.z && _edr300064.z && !_edr600064.z)), float((_edr450064.w && _edr300064.w && !_edr600064.w)));
    _final600064 = vec4(float((_edr450064.x && _edr600064.x && !_edr300064.x)), float((_edr450064.y && _edr600064.y && !_edr300064.y)), float((_edr450064.z && _edr600064.z && !_edr300064.z)), float((_edr450064.w && _edr600064.w && !_edr300064.w)));
    _final360064 = vec4(float((_edr450064.x && _edr300064.x && _edr600064.x)), float((_edr450064.y && _edr300064.y && _edr600064.y)), float((_edr450064.z && _edr300064.z && _edr600064.z)), float((_edr450064.w && _edr300064.w && _edr600064.w)));
    _finalrn0064 = vec4(float((!_edr450064.x && _edrrn0064.x)), float((!_edr450064.y && _edrrn0064.y)), float((!_edr450064.z && _edrrn0064.z)), float((!_edr450064.w && _edrrn0064.w)));
    _a0330 = _p120064 - _p70064.zwxy;
    _TMP327 = abs(_a0330);
    _a0334 = _p120064 - _p70064.wxyz;
    _TMP331 = abs(_a0334);
    _px0064 = vec4(float((_TMP331.x >= _TMP327.x)), float((_TMP331.y >= _TMP327.y)), float((_TMP331.z >= _TMP327.z)), float((_TMP331.w >= _TMP327.w)));
    _TMP34 = max(_ma300064, _ma600064);
    _mac0064 = _final360064*_TMP34 + _final300064*_ma300064 + _final600064*_ma600064 + _final450064*_ma450064 + _finalrn0064*_marn0064;
    _TMP35 = _TMP8.xyz + _px0064.x*(_TMP10.xyz - _TMP8.xyz);
    _res10064 = _TMP7.xyz + _mac0064.x*(_TMP35 - _TMP7.xyz);
    _TMP36 = _TMP4.xyz + _px0064.y*(_TMP8.xyz - _TMP4.xyz);
    _res10064 = _res10064 + _mac0064.y*(_TMP36 - _res10064);
    _TMP37 = _TMP6.xyz + _px0064.z*(_TMP4.xyz - _TMP6.xyz);
    _res10064 = _res10064 + _mac0064.z*(_TMP37 - _res10064);
    _TMP38 = _TMP10.xyz + _px0064.w*(_TMP6.xyz - _TMP10.xyz);
    _res10064 = _res10064 + _mac0064.w*(_TMP38 - _res10064);
    _TMP39 = _TMP10.xyz + _px0064.w*(_TMP6.xyz - _TMP10.xyz);
    _res20064 = _TMP7.xyz + _mac0064.w*(_TMP39 - _TMP7.xyz);
    _TMP40 = _TMP6.xyz + _px0064.z*(_TMP4.xyz - _TMP6.xyz);
    _res20064 = _res20064 + _mac0064.z*(_TMP40 - _res20064);
    _TMP41 = _TMP4.xyz + _px0064.y*(_TMP8.xyz - _TMP4.xyz);
    _res20064 = _res20064 + _mac0064.y*(_TMP41 - _res20064);
    _TMP42 = _TMP8.xyz + _px0064.x*(_TMP10.xyz - _TMP8.xyz);
    _res20064 = _res20064 + _mac0064.x*(_TMP42 - _res20064);
    _a0374 = _TMP7.xyz - _res10064;
    _df0372 = abs(_a0374);
    _TMP43 = _df0372.x + _df0372.y + _df0372.z;
    _a0378 = _TMP7.xyz - _res20064;
    _df0376 = abs(_a0378);
    _TMP44 = _df0376.x + _df0376.y + _df0376.z;
    _TMP45 = float((_TMP44 >= _TMP43));
    _TMP46 = _res10064 + _TMP45*(_res20064 - _res10064);
    _ret_0 = vec4(_TMP46.x, _TMP46.y, _TMP46.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
