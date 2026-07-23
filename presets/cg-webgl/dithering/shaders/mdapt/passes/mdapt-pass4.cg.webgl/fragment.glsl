// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/dithering/shaders/mdapt/passes -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: dithering/shaders/mdapt/passes/mdapt-pass4.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.PASSPREV5 : TEXUNIT1
//semantic main_fragment.IN
//semantic VL
//semantic CB
//semantic DEBUG
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 PASSPREV5.video_size : $vin. :  : 0 : 0
//var float2 PASSPREV5.texture_size : $vin. :  : 0 : 0
//var float2 PASSPREV5.output_size : $vin. :  : 0 : 0
//var sampler2D PASSPREV5.texture :  : _PASSPREV5 1 : 0 : 1
//var float VL :  : _VL : -1 : 1
//var float CB :  : _CB : -1 : 1
//var float DEBUG :  : _DEBUG : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 PASSPREV5.video_size : $vin. :  : 0 : 0
//var float2 PASSPREV5.texture_size : $vin. :  : 0 : 0
//var float2 PASSPREV5.output_size : $vin. :  : 0 : 0
//var sampler2D PASSPREV5.texture :  : _PASSPREV5 1 : 0 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 1 : 1
//var float2 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 1 : 1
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
    sampler2D _texture1;
};

struct prev {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    sampler2D _texture;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord1;
    vec2 _t11;
};

vec4 _ret_0;
vec3 _TMP40;
float _TMP49;
float _TMP48;
float _TMP47;
float _TMP46;
float _TMP45;
float _TMP44;
float _TMP43;
vec4 _TMP27;
vec4 _TMP26;
vec4 _TMP25;
vec4 _TMP24;
vec4 _TMP23;
vec4 _TMP22;
vec4 _TMP21;
vec4 _TMP20;
float _TMP19;
float _TMP18;
float _TMP17;
vec4 _TMP12;
vec4 _TMP11;
float _TMP10;
vec2 _TMP42;
vec2 _TMP41;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec3 _TMP58;
vec4 _C0059;
float _prVL0059;
float _prCB0059;
vec3 _fVL0059;
vec3 _fCB0059;
float _prSum10059;
float _eqCL10059;
float _eqCR10059;
float _eqCU10059;
float _eqCD10059;
float _prSum20059;
bool _TMP60;
vec2 _c0066;
vec2 _c0068;
vec2 _c0070;
vec2 _c0072;
vec2 _c0074;
vec2 _c0076;
vec2 _TMP77;
vec2 _TMP85;
vec2 _TMP89;
vec2 _c0096;
vec2 _c0098;
bool _TMP99;
bvec3 _a0102;
bool _TMP103;
bvec3 _a0106;
bool _TMP107;
bvec3 _a0110;
bool _TMP111;
bvec3 _a0114;
float _TMP115;
float _TMP119;
float _TMP123;
float _TMP127;
vec2 _c0138;
vec2 _c0140;
vec2 _c0142;
vec2 _c0144;
vec2 _c0146;
vec2 _c0148;
vec2 _c0150;
vec2 _c0152;
float _TMP153;
float _TMP157;
float _TMP161;
float _TMP165;
bool _TMP169;
bvec3 _a0172;
float _TMP173;
float _b0174;
bool _TMP177;
bvec3 _a0180;
float _TMP181;
float _b0182;
bool _TMP185;
bvec3 _a0188;
float _TMP189;
float _b0190;
bool _TMP193;
bvec3 _a0196;
float _TMP197;
float _b0198;
float _TMP201;
uniform float _VL;
uniform float _CB;
uniform float _DEBUG;
uniform sampler2D _decal;
uniform sampler2D _PASSPREV5;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP60 = true;
    _C0059 = texture2D(_decal, gl_TexCoord[0].xy);
    _TMP1 = texture2D(_PASSPREV5, gl_TexCoord[0].xy);
    _c0066 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP2 = texture2D(_decal, _c0066);
    _c0068 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP3 = texture2D(_PASSPREV5, _c0068);
    _c0070 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP4 = texture2D(_decal, _c0070);
    _c0072 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _TMP5 = texture2D(_PASSPREV5, _c0072);
    _c0074 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, -1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP6 = texture2D(_decal, _c0074);
    _c0076 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, 1.00000000E+00)*gl_TexCoord[1].xy;
    _TMP7 = texture2D(_decal, _c0076);
    _prVL0059 = 0.00000000E+00;
    _prCB0059 = 0.00000000E+00;
    _fVL0059 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _fCB0059 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    _TMP41 = max(_TMP6.xy, _TMP7.xy);
    _TMP42 = max(_TMP4.xy, _TMP41);
    _TMP77 = max(_TMP2.xy, _TMP42);
    _TMP85 = min(_C0059.zw, _TMP77);
    _TMP89 = max(_C0059.xy, _TMP85);
    if (bool(_VL)) { // if begin
        _prSum10059 = _TMP2.x + _TMP4.x;
        _prVL0059 = max(_TMP2.x, _TMP4.x);
        if (_prVL0059 == 0.00000000E+00) { // if begin
            _TMP10 = 1.00000000E+00;
        } else {
            _TMP10 = _prSum10059/_prVL0059;
        } // end if
        _fVL0059 = (_TMP10*_TMP1.xyz + _TMP2.x*_TMP3.xyz + _TMP4.x*_TMP5.xyz)/(_TMP10 + _prSum10059);
        _prVL0059 = _TMP89.x;
    } // end if
    if (bool(_CB)) { // if begin
        _c0096 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, -1.00000000E+00)*gl_TexCoord[1].xy;
        _TMP11 = texture2D(_PASSPREV5, _c0096);
        _c0098 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, 1.00000000E+00)*gl_TexCoord[1].xy;
        _TMP12 = texture2D(_PASSPREV5, _c0098);
        _a0102 = bvec3(_TMP1.x == _TMP3.x, _TMP1.y == _TMP3.y, _TMP1.z == _TMP3.z);
        _TMP99 = _a0102.x && _a0102.y && _a0102.z;
        _eqCL10059 = float(_TMP99);
        _a0106 = bvec3(_TMP1.x == _TMP5.x, _TMP1.y == _TMP5.y, _TMP1.z == _TMP5.z);
        _TMP103 = _a0106.x && _a0106.y && _a0106.z;
        _eqCR10059 = float(_TMP103);
        _a0110 = bvec3(_TMP1.x == _TMP11.x, _TMP1.y == _TMP11.y, _TMP1.z == _TMP11.z);
        _TMP107 = _a0110.x && _a0110.y && _a0110.z;
        _eqCU10059 = float(_TMP107);
        _a0114 = bvec3(_TMP1.x == _TMP12.x, _TMP1.y == _TMP12.y, _TMP1.z == _TMP12.z);
        _TMP111 = _a0114.x && _a0114.y && _a0114.z;
        _eqCD10059 = float(_TMP111);
        _TMP115 = max(_TMP6.y, _eqCU10059);
        _TMP119 = max(_TMP7.y, _eqCD10059);
        _TMP123 = max(_TMP2.y, _eqCL10059);
        _TMP127 = max(_TMP4.y, _eqCR10059);
        _prSum20059 = _TMP115 + _TMP119 + _TMP123 + _TMP127;
        _TMP17 = max(_TMP115, _TMP119);
        _TMP18 = max(_TMP127, _TMP17);
        _prCB0059 = max(_TMP123, _TMP18);
        if (_prCB0059 == 0.00000000E+00) { // if begin
            _TMP19 = 1.00000000E+00;
        } else {
            _TMP19 = _prSum20059/_prCB0059;
        } // end if
        _fCB0059 = (_TMP19*_TMP1.xyz + _TMP115*_TMP11.xyz + _TMP119*_TMP12.xyz + _TMP123*_TMP3.xyz + _TMP127*_TMP5.xyz)/(_TMP19 + _prSum20059);
        _c0138 = gl_TexCoord[0].xy + -gl_TexCoord[1].xy;
        _TMP20 = texture2D(_decal, _c0138);
        _c0140 = gl_TexCoord[0].xy + -gl_TexCoord[1].xy;
        _TMP21 = texture2D(_PASSPREV5, _c0140);
        _c0142 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, -1.00000000E+00)*gl_TexCoord[1].xy;
        _TMP22 = texture2D(_decal, _c0142);
        _c0144 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, -1.00000000E+00)*gl_TexCoord[1].xy;
        _TMP23 = texture2D(_PASSPREV5, _c0144);
        _c0146 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, 1.00000000E+00)*gl_TexCoord[1].xy;
        _TMP24 = texture2D(_decal, _c0146);
        _c0148 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, 1.00000000E+00)*gl_TexCoord[1].xy;
        _TMP25 = texture2D(_PASSPREV5, _c0148);
        _c0150 = gl_TexCoord[0].xy + gl_TexCoord[1].xy;
        _TMP26 = texture2D(_decal, _c0150);
        _c0152 = gl_TexCoord[0].xy + gl_TexCoord[1].xy;
        _TMP27 = texture2D(_PASSPREV5, _c0152);
        _TMP153 = min(_TMP2.y, _eqCL10059);
        _TMP157 = min(_TMP4.y, _eqCR10059);
        _TMP161 = min(_TMP6.y, _eqCU10059);
        _TMP165 = min(_TMP7.y, _eqCD10059);
        _a0172 = bvec3(_TMP1.x == _TMP21.x, _TMP1.y == _TMP21.y, _TMP1.z == _TMP21.z);
        _TMP169 = _a0172.x && _a0172.y && _a0172.z;
        _b0174 = float(_TMP169);
        _TMP173 = min(_TMP20.y, _b0174);
        _a0180 = bvec3(_TMP1.x == _TMP23.x, _TMP1.y == _TMP23.y, _TMP1.z == _TMP23.z);
        _TMP177 = _a0180.x && _a0180.y && _a0180.z;
        _b0182 = float(_TMP177);
        _TMP181 = min(_TMP22.y, _b0182);
        _a0188 = bvec3(_TMP1.x == _TMP25.x, _TMP1.y == _TMP25.y, _TMP1.z == _TMP25.z);
        _TMP185 = _a0188.x && _a0188.y && _a0188.z;
        _b0190 = float(_TMP185);
        _TMP189 = min(_TMP24.y, _b0190);
        _a0196 = bvec3(_TMP1.x == _TMP27.x, _TMP1.y == _TMP27.y, _TMP1.z == _TMP27.z);
        _TMP193 = _a0196.x && _a0196.y && _a0196.z;
        _b0198 = float(_TMP193);
        _TMP197 = min(_TMP26.y, _b0198);
        _TMP43 = max(_TMP189, _TMP197);
        _TMP44 = max(_TMP181, _TMP43);
        _TMP45 = max(_TMP173, _TMP44);
        _TMP46 = max(_TMP165, _TMP45);
        _TMP47 = max(_TMP161, _TMP46);
        _TMP48 = max(_TMP157, _TMP47);
        _TMP49 = max(_TMP153, _TMP48);
        _TMP201 = max(_TMP89.y, _TMP49);
        _prCB0059 = _TMP201;
    } // end if
    if (bool(_DEBUG)) { // if begin
        _TMP58 = vec3(_prVL0059, _prCB0059, 0.00000000E+00);
        _TMP60 = false;
    } // end if
    if (_TMP60) { // if begin
        if (_prCB0059 >= _prVL0059) { // if begin
            _TMP40 = _TMP1.xyz + _prCB0059*(_fCB0059 - _TMP1.xyz);
        } else {
            _TMP40 = _TMP1.xyz + _prVL0059*(_fVL0059 - _TMP1.xyz);
        } // end if
        _TMP58 = _TMP40;
    } // end if
    _ret_0 = vec4(_TMP58.x, _TMP58.y, _TMP58.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
