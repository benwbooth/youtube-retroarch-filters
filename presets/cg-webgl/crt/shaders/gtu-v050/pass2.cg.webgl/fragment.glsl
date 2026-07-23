// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/gtu-v050 -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/gtu-v050/pass2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic signalResolution
//semantic signalResolutionI
//semantic signalResolutionQ
//semantic compositeConnection
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float signalResolution :  : _signalResolution : -1 : 1
//var float signalResolutionI :  : _signalResolutionI : -1 : 1
//var float signalResolutionQ :  : _signalResolutionQ : -1 : 1
//var float compositeConnection :  : _compositeConnection : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size3;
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
vec3 _TMP19;
float _TMP9;
float _TMP18;
float _TMP16;
float _TMP15;
float _TMP13;
float _TMP17;
float _TMP24;
float _TMP23;
float _TMP22;
float _TMP14;
float _TMP21;
float _TMP20;
vec4 _TMP8;
float _TMP7;
float _TMP6;
float _TMP5;
vec4 _TMP4;
float _TMP12;
float _TMP3;
float _TMP2;
uniform input _IN1;
float _offset0036;
vec3 _tempColor0036;
float _range0036;
float _i0036;
float _X0036;
float _x0038;
float _v0044;
float _x0046;
float _v0048;
float _x0050;
vec2 _c0052;
float _b0054;
float _a0060;
float _b0060;
float _a0066;
float _b0066;
float _a0074;
float _b0074;
float _b0076;
float _a0082;
float _b0082;
float _b0084;
float _b0088;
float _a0094;
float _b0094;
float _a0100;
float _b0100;
float _a0108;
float _b0108;
float _b0110;
float _a0116;
float _b0116;
float _b0118;
float _b0122;
float _a0128;
float _b0128;
float _a0134;
float _b0134;
float _a0142;
float _b0142;
float _b0144;
float _a0150;
float _b0150;
float _b0152;
vec2 _c0156;
float _b0158;
float _a0164;
float _b0164;
float _a0170;
float _b0170;
float _a0178;
float _b0178;
float _b0180;
float _a0186;
float _b0186;
float _b0188;
vec3 _r0194;
vec3 _TMP195;
vec3 _TMP201;
uniform float _signalResolution;
uniform float _signalResolutionI;
uniform float _signalResolutionQ;
uniform float _compositeConnection;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0038 = gl_TexCoord[0].x*_IN1._texture_size1.x - 5.00000000E-01;
    _offset0036 = fract(_x0038);
    _tempColor0036 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
    if (bool(_compositeConnection)) { // if begin
        _TMP2 = min(_signalResolution, _signalResolutionI);
        _TMP3 = min(_TMP2, _signalResolutionQ);
        _v0044 = 5.00000000E-01 + _IN1._video_size1.x/_TMP3;
        _x0046 = -_v0044;
        _TMP12 = floor(_x0046);
        _range0036 = -_TMP12;
    } else {
        _v0048 = 5.00000000E-01 + _IN1._video_size1.x/_signalResolution;
        _x0050 = -_v0048;
        _TMP12 = floor(_x0050);
        _range0036 = -_TMP12;
    } // end if
    if (bool(_compositeConnection)) { // if begin
        _i0036 = -_range0036;
        for (; _i0036 < _range0036 + 2.00000000E+00; _i0036 = _i0036 + 1.00000000E+00) { // for begin
            _X0036 = _offset0036 - _i0036;
            _c0052 = vec2(gl_TexCoord[0].x - _X0036/_IN1._texture_size1.x, gl_TexCoord[0].y);
            _TMP4 = texture2D(_decal, _c0052);
            _b0054 = _signalResolution/_IN1._video_size1.x;
            _TMP20 = abs(_X0036);
            _a0060 = _TMP20 + 5.00000000E-01;
            _b0060 = 1.00000000E+00/_b0054;
            _TMP21 = min(_a0060, _b0060);
            _TMP13 = 3.14159274E+00*_b0054*_TMP21;
            _TMP20 = abs(_X0036);
            _a0066 = _TMP20 + 5.00000000E-01;
            _b0066 = 1.00000000E+00/_b0054;
            _TMP21 = min(_a0066, _b0066);
            _TMP14 = 3.14159274E+00*_b0054*_TMP21;
            _TMP15 = sin(_TMP14);
            _TMP22 = abs(_X0036);
            _a0074 = _TMP22 - 5.00000000E-01;
            _b0074 = -1.00000000E+00/_b0054;
            _TMP23 = max(_a0074, _b0074);
            _b0076 = 1.00000000E+00/_b0054;
            _TMP24 = min(_TMP23, _b0076);
            _TMP16 = 3.14159274E+00*_b0054*_TMP24;
            _TMP22 = abs(_X0036);
            _a0082 = _TMP22 - 5.00000000E-01;
            _b0082 = -1.00000000E+00/_b0054;
            _TMP23 = max(_a0082, _b0082);
            _b0084 = 1.00000000E+00/_b0054;
            _TMP24 = min(_TMP23, _b0084);
            _TMP17 = 3.14159274E+00*_b0054*_TMP24;
            _TMP18 = sin(_TMP17);
            _TMP5 = (((_TMP13 + _TMP15) - _TMP16) - _TMP18)/6.28318548E+00;
            _b0088 = _signalResolutionI/_IN1._video_size1.x;
            _TMP20 = abs(_X0036);
            _a0094 = _TMP20 + 5.00000000E-01;
            _b0094 = 1.00000000E+00/_b0088;
            _TMP21 = min(_a0094, _b0094);
            _TMP13 = 3.14159274E+00*_b0088*_TMP21;
            _TMP20 = abs(_X0036);
            _a0100 = _TMP20 + 5.00000000E-01;
            _b0100 = 1.00000000E+00/_b0088;
            _TMP21 = min(_a0100, _b0100);
            _TMP14 = 3.14159274E+00*_b0088*_TMP21;
            _TMP15 = sin(_TMP14);
            _TMP22 = abs(_X0036);
            _a0108 = _TMP22 - 5.00000000E-01;
            _b0108 = -1.00000000E+00/_b0088;
            _TMP23 = max(_a0108, _b0108);
            _b0110 = 1.00000000E+00/_b0088;
            _TMP24 = min(_TMP23, _b0110);
            _TMP16 = 3.14159274E+00*_b0088*_TMP24;
            _TMP22 = abs(_X0036);
            _a0116 = _TMP22 - 5.00000000E-01;
            _b0116 = -1.00000000E+00/_b0088;
            _TMP23 = max(_a0116, _b0116);
            _b0118 = 1.00000000E+00/_b0088;
            _TMP24 = min(_TMP23, _b0118);
            _TMP17 = 3.14159274E+00*_b0088*_TMP24;
            _TMP18 = sin(_TMP17);
            _TMP6 = (((_TMP13 + _TMP15) - _TMP16) - _TMP18)/6.28318548E+00;
            _b0122 = _signalResolutionQ/_IN1._video_size1.x;
            _TMP20 = abs(_X0036);
            _a0128 = _TMP20 + 5.00000000E-01;
            _b0128 = 1.00000000E+00/_b0122;
            _TMP21 = min(_a0128, _b0128);
            _TMP13 = 3.14159274E+00*_b0122*_TMP21;
            _TMP20 = abs(_X0036);
            _a0134 = _TMP20 + 5.00000000E-01;
            _b0134 = 1.00000000E+00/_b0122;
            _TMP21 = min(_a0134, _b0134);
            _TMP14 = 3.14159274E+00*_b0122*_TMP21;
            _TMP15 = sin(_TMP14);
            _TMP22 = abs(_X0036);
            _a0142 = _TMP22 - 5.00000000E-01;
            _b0142 = -1.00000000E+00/_b0122;
            _TMP23 = max(_a0142, _b0142);
            _b0144 = 1.00000000E+00/_b0122;
            _TMP24 = min(_TMP23, _b0144);
            _TMP16 = 3.14159274E+00*_b0122*_TMP24;
            _TMP22 = abs(_X0036);
            _a0150 = _TMP22 - 5.00000000E-01;
            _b0150 = -1.00000000E+00/_b0122;
            _TMP23 = max(_a0150, _b0150);
            _b0152 = 1.00000000E+00/_b0122;
            _TMP24 = min(_TMP23, _b0152);
            _TMP17 = 3.14159274E+00*_b0122*_TMP24;
            _TMP18 = sin(_TMP17);
            _TMP7 = (((_TMP13 + _TMP15) - _TMP16) - _TMP18)/6.28318548E+00;
            _tempColor0036 = _tempColor0036 + vec3(_TMP4.x*_TMP5, _TMP4.y*_TMP6, _TMP4.z*_TMP7);
        } // end for
    } else {
        _i0036 = -_range0036;
        for (; _i0036 < _range0036 + 2.00000000E+00; _i0036 = _i0036 + 1.00000000E+00) { // for begin
            _X0036 = _offset0036 - _i0036;
            _c0156 = vec2(gl_TexCoord[0].x - _X0036/_IN1._texture_size1.x, gl_TexCoord[0].y);
            _TMP8 = texture2D(_decal, _c0156);
            _b0158 = _signalResolution/_IN1._video_size1.x;
            _TMP20 = abs(_X0036);
            _a0164 = _TMP20 + 5.00000000E-01;
            _b0164 = 1.00000000E+00/_b0158;
            _TMP21 = min(_a0164, _b0164);
            _TMP13 = 3.14159274E+00*_b0158*_TMP21;
            _TMP20 = abs(_X0036);
            _a0170 = _TMP20 + 5.00000000E-01;
            _b0170 = 1.00000000E+00/_b0158;
            _TMP21 = min(_a0170, _b0170);
            _TMP14 = 3.14159274E+00*_b0158*_TMP21;
            _TMP15 = sin(_TMP14);
            _TMP22 = abs(_X0036);
            _a0178 = _TMP22 - 5.00000000E-01;
            _b0178 = -1.00000000E+00/_b0158;
            _TMP23 = max(_a0178, _b0178);
            _b0180 = 1.00000000E+00/_b0158;
            _TMP24 = min(_TMP23, _b0180);
            _TMP16 = 3.14159274E+00*_b0158*_TMP24;
            _TMP22 = abs(_X0036);
            _a0186 = _TMP22 - 5.00000000E-01;
            _b0186 = -1.00000000E+00/_b0158;
            _TMP23 = max(_a0186, _b0186);
            _b0188 = 1.00000000E+00/_b0158;
            _TMP24 = min(_TMP23, _b0188);
            _TMP17 = 3.14159274E+00*_b0158*_TMP24;
            _TMP18 = sin(_TMP17);
            _TMP9 = (((_TMP13 + _TMP15) - _TMP16) - _TMP18)/6.28318548E+00;
            _tempColor0036 = _tempColor0036 + _TMP8.xyz*_TMP9;
        } // end for
    } // end if
    if (bool(_compositeConnection)) { // if begin
        _r0194 = _tempColor0036.xxx + _tempColor0036.y*vec3( 9.56300020E-01, -2.72100002E-01, -1.10699999E+00);
        _r0194 = _r0194 + _tempColor0036.z*vec3( 6.20999992E-01, -6.47400022E-01, 1.70459998E+00);
        _TMP19 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _r0194);
        _TMP195 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP19);
        _tempColor0036 = _TMP195;
    } else {
        _TMP19 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _tempColor0036);
        _TMP201 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP19);
        _tempColor0036 = _TMP201;
    } // end if
    _ret_0 = vec4(_tempColor0036.x, _tempColor0036.y, _tempColor0036.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
