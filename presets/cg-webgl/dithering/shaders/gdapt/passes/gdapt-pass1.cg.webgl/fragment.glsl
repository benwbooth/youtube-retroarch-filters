// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/dithering/shaders/gdapt/passes -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: dithering/shaders/gdapt/passes/gdapt-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic STEPS
//semantic DEBUG
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float STEPS :  : _STEPS : -1 : 1
//var float DEBUG :  : _DEBUG : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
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
    vec2 _t11;
};

vec3 _TMP50;
float _TMP49;
float _TMP48;
float _TMP47;
float _TMP45;
vec4 _TMP46;
float _TMP44;
float _TMP43;
vec4 _TMP42;
float _TMP41;
float _TMP40;
vec4 _TMP39;
float _TMP38;
float _TMP37;
vec4 _TMP36;
float _TMP35;
vec4 _TMP34;
vec4 _TMP33;
vec4 _TMP32;
vec4 _TMP31;
float _TMP30;
float _TMP29;
float _TMP27;
vec4 _TMP28;
float _TMP26;
float _TMP25;
vec4 _TMP24;
float _TMP23;
float _TMP22;
vec4 _TMP21;
float _TMP20;
vec4 _TMP19;
vec4 _TMP18;
vec4 _TMP17;
float _TMP16;
float _TMP15;
float _TMP13;
vec4 _TMP14;
float _TMP12;
float _TMP11;
vec4 _TMP10;
float _TMP9;
vec4 _TMP8;
vec4 _TMP7;
float _TMP6;
float _TMP5;
float _TMP3;
vec4 _TMP4;
float _TMP2;
vec4 _TMP1;
float _TMP0;
vec4 _TMP58;
vec4 _C0059;
vec4 _L0059;
vec4 _R0059;
float _str0059;
float _tmp10059;
float _tmp110059;
float _tmp210059;
float _tmp120059;
float _tmp220059;
float _tmp310059;
float _sum0059;
float _wght0059;
bool _TMP60;
vec2 _c0064;
vec2 _c0066;
vec2 _c0072;
vec2 _c0078;
vec2 _c0086;
vec2 _c0090;
vec2 _c0094;
vec2 _c0102;
vec2 _c0110;
vec2 _c0114;
vec2 _c0118;
vec2 _c0122;
vec2 _c0128;
vec2 _c0136;
vec2 _c0144;
vec2 _c0148;
vec2 _c0152;
vec2 _c0156;
vec2 _c0160;
vec2 _c0166;
vec2 _c0172;
vec2 _c0180;
vec3 _b0190;
uniform float _STEPS;
uniform float _DEBUG;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP60 = true;
    _C0059 = texture2D(_decal, gl_TexCoord[0].xy);
    _c0064 = gl_TexCoord[0].xy + vec2( -1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _L0059 = texture2D(_decal, _c0064);
    _c0066 = gl_TexCoord[0].xy + vec2( 1.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
    _R0059 = texture2D(_decal, _c0066);
    if (_STEPS == 0.00000000E+00) { // if begin
        _str0059 = _C0059.w;
    } else {
        if (_STEPS == 1.00000000E+00) { // if begin
            _TMP0 = max(_L0059.w, _R0059.w);
            _str0059 = min(_TMP0, _C0059.w);
        } else {
            if (_STEPS == 2.00000000E+00) { // if begin
                _c0072 = gl_TexCoord[0].xy + vec2( -2.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                _TMP1 = texture2D(_decal, _c0072);
                _TMP2 = max(_TMP1.w, _R0059.w);
                _TMP3 = min(_TMP2, _L0059.w);
                _c0078 = gl_TexCoord[0].xy + vec2( 2.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                _TMP4 = texture2D(_decal, _c0078);
                _TMP5 = min(_R0059.w, _TMP4.w);
                _TMP6 = max(_TMP3, _TMP5);
                _str0059 = min(_TMP6, _C0059.w);
            } else {
                if (_STEPS == 3.00000000E+00) { // if begin
                    _c0086 = gl_TexCoord[0].xy + vec2( 2.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                    _TMP7 = texture2D(_decal, _c0086);
                    _tmp10059 = min(_R0059.w, _TMP7.w);
                    _c0090 = gl_TexCoord[0].xy + vec2( -3.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                    _TMP8 = texture2D(_decal, _c0090);
                    _TMP9 = max(_TMP8.w, _R0059.w);
                    _c0094 = gl_TexCoord[0].xy + vec2( -2.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                    _TMP10 = texture2D(_decal, _c0094);
                    _TMP11 = min(_TMP9, _TMP10.w);
                    _TMP12 = max(_TMP11, _tmp10059);
                    _TMP13 = min(_TMP12, _L0059.w);
                    _c0102 = gl_TexCoord[0].xy + vec2( 3.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                    _TMP14 = texture2D(_decal, _c0102);
                    _TMP15 = min(_tmp10059, _TMP14.w);
                    _TMP16 = max(_TMP13, _TMP15);
                    _str0059 = min(_TMP16, _C0059.w);
                } else {
                    if (_STEPS == 4.00000000E+00) { // if begin
                        _c0110 = gl_TexCoord[0].xy + vec2( 2.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                        _TMP17 = texture2D(_decal, _c0110);
                        _tmp110059 = min(_R0059.w, _TMP17.w);
                        _c0114 = gl_TexCoord[0].xy + vec2( 3.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                        _TMP18 = texture2D(_decal, _c0114);
                        _tmp210059 = min(_tmp110059, _TMP18.w);
                        _c0118 = gl_TexCoord[0].xy + vec2( -4.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                        _TMP19 = texture2D(_decal, _c0118);
                        _TMP20 = max(_TMP19.w, _R0059.w);
                        _c0122 = gl_TexCoord[0].xy + vec2( -3.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                        _TMP21 = texture2D(_decal, _c0122);
                        _TMP22 = min(_TMP20, _TMP21.w);
                        _TMP23 = max(_TMP22, _tmp110059);
                        _c0128 = gl_TexCoord[0].xy + vec2( -2.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                        _TMP24 = texture2D(_decal, _c0128);
                        _TMP25 = min(_TMP23, _TMP24.w);
                        _TMP26 = max(_TMP25, _tmp210059);
                        _TMP27 = min(_TMP26, _L0059.w);
                        _c0136 = gl_TexCoord[0].xy + vec2( 4.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                        _TMP28 = texture2D(_decal, _c0136);
                        _TMP29 = min(_tmp210059, _TMP28.w);
                        _TMP30 = max(_TMP27, _TMP29);
                        _str0059 = min(_TMP30, _C0059.w);
                    } else {
                        _c0144 = gl_TexCoord[0].xy + vec2( 2.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                        _TMP31 = texture2D(_decal, _c0144);
                        _tmp120059 = min(_R0059.w, _TMP31.w);
                        _c0148 = gl_TexCoord[0].xy + vec2( 3.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                        _TMP32 = texture2D(_decal, _c0148);
                        _tmp220059 = min(_tmp120059, _TMP32.w);
                        _c0152 = gl_TexCoord[0].xy + vec2( 4.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                        _TMP33 = texture2D(_decal, _c0152);
                        _tmp310059 = min(_tmp220059, _TMP33.w);
                        _c0156 = gl_TexCoord[0].xy + vec2( -5.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                        _TMP34 = texture2D(_decal, _c0156);
                        _TMP35 = max(_TMP34.w, _R0059.w);
                        _c0160 = gl_TexCoord[0].xy + vec2( -4.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                        _TMP36 = texture2D(_decal, _c0160);
                        _TMP37 = min(_TMP35, _TMP36.w);
                        _TMP38 = max(_TMP37, _tmp120059);
                        _c0166 = gl_TexCoord[0].xy + vec2( -3.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                        _TMP39 = texture2D(_decal, _c0166);
                        _TMP40 = min(_TMP38, _TMP39.w);
                        _TMP41 = max(_TMP40, _tmp220059);
                        _c0172 = gl_TexCoord[0].xy + vec2( -2.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                        _TMP42 = texture2D(_decal, _c0172);
                        _TMP43 = min(_TMP41, _TMP42.w);
                        _TMP44 = max(_TMP43, _tmp310059);
                        _TMP45 = min(_TMP44, _L0059.w);
                        _c0180 = gl_TexCoord[0].xy + vec2( 5.00000000E+00, 0.00000000E+00)*gl_TexCoord[1].xy;
                        _TMP46 = texture2D(_decal, _c0180);
                        _TMP47 = min(_tmp310059, _TMP46.w);
                        _TMP48 = max(_TMP45, _TMP47);
                        _str0059 = min(_TMP48, _C0059.w);
                    } // end if
                } // end if
            } // end if
        } // end if
    } // end if
    if (bool(_DEBUG)) { // if begin
        _TMP58 = vec4(_str0059, _str0059, _str0059, _str0059);
        _TMP60 = false;
    } // end if
    if (_TMP60) { // if begin
        _sum0059 = _L0059.w + _R0059.w;
        _wght0059 = max(_L0059.w, _R0059.w);
        if (_wght0059 == 0.00000000E+00) { // if begin
            _TMP49 = 1.00000000E+00;
        } else {
            _TMP49 = _sum0059/_wght0059;
        } // end if
        _b0190 = (_TMP49*_C0059.xyz + _L0059.w*_L0059.xyz + _R0059.w*_R0059.xyz)/(_TMP49 + _sum0059);
        _TMP50 = _C0059.xyz + _str0059*(_b0190 - _C0059.xyz);
        _TMP58 = vec4(_TMP50.x, _TMP50.y, _TMP50.z, 1.00000000E+00);
    } // end if
    gl_FragColor = _TMP58;
    return;
} // main end
