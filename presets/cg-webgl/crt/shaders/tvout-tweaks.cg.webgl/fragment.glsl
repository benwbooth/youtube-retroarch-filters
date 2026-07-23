// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/tvout-tweaks.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic TVOUT_RESOLUTION
//semantic TVOUT_COMPOSITE_CONNECTION
//semantic TVOUT_TV_COLOR_LEVELS
//semantic TVOUT_RESOLUTION_Y
//semantic TVOUT_RESOLUTION_I
//semantic TVOUT_RESOLUTION_Q
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float TVOUT_RESOLUTION :  : _TVOUT_RESOLUTION : -1 : 1
//var float TVOUT_COMPOSITE_CONNECTION :  : _TVOUT_COMPOSITE_CONNECTION : -1 : 1
//var float TVOUT_TV_COLOR_LEVELS :  : _TVOUT_TV_COLOR_LEVELS : -1 : 1
//var float TVOUT_RESOLUTION_Y :  : _TVOUT_RESOLUTION_Y : -1 : 1
//var float TVOUT_RESOLUTION_I :  : _TVOUT_RESOLUTION_I : -1 : 1
//var float TVOUT_RESOLUTION_Q :  : _TVOUT_RESOLUTION_Q : -1 : 1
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
vec3 _TMP28;
float _TMP27;
float _TMP41;
float _TMP40;
float _TMP39;
float _TMP38;
float _TMP37;
float _TMP36;
float _TMP35;
vec4 _TMP26;
float _TMP42;
float _TMP25;
vec4 _TMP24;
float _TMP23;
vec4 _TMP22;
float _TMP21;
vec4 _TMP20;
float _TMP19;
float _TMP18;
float _TMP17;
vec4 _TMP15;
float _TMP14;
float _TMP13;
float _TMP12;
vec4 _TMP10;
float _TMP9;
float _TMP8;
float _TMP7;
vec4 _TMP5;
float _TMP4;
float _TMP3;
float _TMP2;
vec4 _TMP0;
uniform input _IN1;
vec3 _tempColor0062;
float _offset0062;
float _oneT0062;
float _oneI0062;
float _X0062;
float _x0064;
vec2 _c0066;
vec3 _TMP67;
float _TMP71;
float _x0072;
float _TMP79;
float _x0080;
float _TMP87;
float _x0088;
float _TMP95;
float _x0096;
float _TMP103;
float _x0104;
float _TMP111;
float _x0112;
vec3 _r0118;
float _b0126;
float _d0126;
float _e0126;
float _a0130;
float _b0130;
float _a0134;
float _b0134;
float _b0136;
float _b0142;
float _d0142;
float _e0142;
float _a0146;
float _b0146;
float _a0150;
float _b0150;
float _b0152;
float _b0158;
float _d0158;
float _e0158;
float _a0162;
float _b0162;
float _a0166;
float _b0166;
float _b0168;
vec2 _c0174;
vec3 _TMP175;
float _TMP179;
float _x0180;
float _TMP187;
float _x0188;
float _TMP195;
float _x0196;
float _TMP203;
float _x0204;
float _TMP211;
float _x0212;
float _TMP219;
float _x0220;
vec3 _r0226;
float _b0234;
float _d0234;
float _e0234;
float _a0238;
float _b0238;
float _a0242;
float _b0242;
float _b0244;
float _b0250;
float _d0250;
float _e0250;
float _a0254;
float _b0254;
float _a0258;
float _b0258;
float _b0260;
float _b0266;
float _d0266;
float _e0266;
float _a0270;
float _b0270;
float _a0274;
float _b0274;
float _b0276;
vec2 _c0282;
vec3 _TMP283;
float _TMP287;
float _x0288;
float _TMP295;
float _x0296;
float _TMP303;
float _x0304;
float _TMP311;
float _x0312;
float _TMP319;
float _x0320;
float _TMP327;
float _x0328;
vec3 _r0334;
float _b0342;
float _d0342;
float _e0342;
float _a0346;
float _b0346;
float _a0350;
float _b0350;
float _b0352;
float _b0358;
float _d0358;
float _e0358;
float _a0362;
float _b0362;
float _a0366;
float _b0366;
float _b0368;
float _b0374;
float _d0374;
float _e0374;
float _a0378;
float _b0378;
float _a0382;
float _b0382;
float _b0384;
vec2 _c0390;
vec3 _TMP391;
float _TMP395;
float _x0396;
float _TMP403;
float _x0404;
float _TMP411;
float _x0412;
float _TMP419;
float _x0420;
float _TMP427;
float _x0428;
float _TMP435;
float _x0436;
vec3 _r0442;
float _b0450;
float _d0450;
float _e0450;
float _a0454;
float _b0454;
float _a0458;
float _b0458;
float _b0460;
float _b0466;
float _d0466;
float _e0466;
float _a0470;
float _b0470;
float _a0474;
float _b0474;
float _b0476;
float _b0482;
float _d0482;
float _e0482;
float _a0486;
float _b0486;
float _a0490;
float _b0490;
float _b0492;
vec2 _c0498;
vec3 _TMP499;
float _TMP503;
float _x0504;
float _TMP511;
float _x0512;
float _TMP519;
float _x0520;
float _TMP527;
float _x0528;
float _TMP535;
float _x0536;
float _TMP543;
float _x0544;
float _b0550;
float _d0550;
float _e0550;
float _a0554;
float _b0554;
float _a0558;
float _b0558;
float _b0560;
vec2 _c0566;
vec3 _TMP567;
float _TMP571;
float _x0572;
float _TMP579;
float _x0580;
float _TMP587;
float _x0588;
float _TMP595;
float _x0596;
float _TMP603;
float _x0604;
float _TMP611;
float _x0612;
float _b0618;
float _d0618;
float _e0618;
float _a0622;
float _b0622;
float _a0626;
float _b0626;
float _b0628;
vec2 _c0634;
vec3 _TMP635;
float _TMP639;
float _x0640;
float _TMP647;
float _x0648;
float _TMP655;
float _x0656;
float _TMP663;
float _x0664;
float _TMP671;
float _x0672;
float _TMP679;
float _x0680;
float _b0686;
float _d0686;
float _e0686;
float _a0690;
float _b0690;
float _a0694;
float _b0694;
float _b0696;
vec2 _c0702;
vec3 _TMP703;
float _TMP707;
float _x0708;
float _TMP715;
float _x0716;
float _TMP723;
float _x0724;
float _TMP731;
float _x0732;
float _TMP739;
float _x0740;
float _TMP747;
float _x0748;
float _b0754;
float _d0754;
float _e0754;
float _a0758;
float _b0758;
float _a0762;
float _b0762;
float _b0764;
vec3 _r0770;
uniform float _TVOUT_RESOLUTION;
uniform float _TVOUT_COMPOSITE_CONNECTION;
uniform float _TVOUT_TV_COLOR_LEVELS;
uniform float _TVOUT_RESOLUTION_Y;
uniform float _TVOUT_RESOLUTION_I;
uniform float _TVOUT_RESOLUTION_Q;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0064 = gl_TexCoord[0].x*_IN1._texture_size1.x - 5.00000000E-01;
    _offset0062 = fract(_x0064);
    _oneT0062 = 1.00000000E+00/_IN1._texture_size1.x;
    _oneI0062 = 1.00000000E+00/_IN1._video_size1.x;
    if (bool(_TVOUT_COMPOSITE_CONNECTION)) { // if begin
        _X0062 = _offset0062 - -1.00000000E+00;
        _c0066 = vec2(gl_TexCoord[0].x - _X0062*_oneT0062, gl_TexCoord[0].y);
        _TMP0 = texture2D(_decal, _c0066);
        if (bool(_TVOUT_TV_COLOR_LEVELS)) { // if begin
            if (bool(_TVOUT_COMPOSITE_CONNECTION)) { // if begin
                _x0072 = ((_TMP0.x - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0072);
                _TMP71 = max(0.00000000E+00, _TMP42);
                _x0080 = ((_TMP0.y - 6.44531250E-02)*2.56000000E+02)/2.24000000E+02;
                _TMP42 = min(1.00000000E+00, _x0080);
                _TMP79 = max(0.00000000E+00, _TMP42);
                _x0088 = ((_TMP0.z - 6.44531250E-02)*2.56000000E+02)/2.24000000E+02;
                _TMP42 = min(1.00000000E+00, _x0088);
                _TMP87 = max(0.00000000E+00, _TMP42);
                _TMP67 = vec3(_TMP71, _TMP79, _TMP87);
            } else {
                _x0096 = ((_TMP0.x - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0096);
                _TMP95 = max(0.00000000E+00, _TMP42);
                _x0104 = ((_TMP0.y - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0104);
                _TMP103 = max(0.00000000E+00, _TMP42);
                _x0112 = ((_TMP0.z - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0112);
                _TMP111 = max(0.00000000E+00, _TMP42);
                _TMP67 = vec3(_TMP95, _TMP103, _TMP111);
            } // end if
        } else {
            _TMP67 = _TMP0.xyz;
        } // end if
        _r0118.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _TMP67);
        _r0118.y = dot(vec3( 5.95716000E-01, -2.74453014E-01, -3.21262985E-01), _TMP67);
        _r0118.z = dot(vec3( 2.11456001E-01, -5.22590995E-01, 3.11134994E-01), _TMP67);
        _b0126 = _TVOUT_RESOLUTION_Y*_oneI0062;
        _TMP35 = abs(_X0062);
        _a0130 = _TMP35 + 5.00000000E-01;
        _b0130 = 1.00000000E+00/_b0126;
        _TMP36 = min(_a0130, _b0130);
        _d0126 = 3.14159274E+00*_b0126*_TMP36;
        _TMP37 = abs(_X0062);
        _a0134 = _TMP37 - 5.00000000E-01;
        _b0134 = -1.00000000E+00/_b0126;
        _TMP38 = max(_a0134, _b0134);
        _b0136 = 1.00000000E+00/_b0126;
        _TMP39 = min(_TMP38, _b0136);
        _e0126 = 3.14159274E+00*_b0126*_TMP39;
        _TMP40 = sin(_d0126);
        _TMP41 = sin(_e0126);
        _TMP2 = (((_d0126 + _TMP40) - _e0126) - _TMP41)/6.28318548E+00;
        _b0142 = _TVOUT_RESOLUTION_I*_oneI0062;
        _TMP35 = abs(_X0062);
        _a0146 = _TMP35 + 5.00000000E-01;
        _b0146 = 1.00000000E+00/_b0142;
        _TMP36 = min(_a0146, _b0146);
        _d0142 = 3.14159274E+00*_b0142*_TMP36;
        _TMP37 = abs(_X0062);
        _a0150 = _TMP37 - 5.00000000E-01;
        _b0150 = -1.00000000E+00/_b0142;
        _TMP38 = max(_a0150, _b0150);
        _b0152 = 1.00000000E+00/_b0142;
        _TMP39 = min(_TMP38, _b0152);
        _e0142 = 3.14159274E+00*_b0142*_TMP39;
        _TMP40 = sin(_d0142);
        _TMP41 = sin(_e0142);
        _TMP3 = (((_d0142 + _TMP40) - _e0142) - _TMP41)/6.28318548E+00;
        _b0158 = _TVOUT_RESOLUTION_Q*_oneI0062;
        _TMP35 = abs(_X0062);
        _a0162 = _TMP35 + 5.00000000E-01;
        _b0162 = 1.00000000E+00/_b0158;
        _TMP36 = min(_a0162, _b0162);
        _d0158 = 3.14159274E+00*_b0158*_TMP36;
        _TMP37 = abs(_X0062);
        _a0166 = _TMP37 - 5.00000000E-01;
        _b0166 = -1.00000000E+00/_b0158;
        _TMP38 = max(_a0166, _b0166);
        _b0168 = 1.00000000E+00/_b0158;
        _TMP39 = min(_TMP38, _b0168);
        _e0158 = 3.14159274E+00*_b0158*_TMP39;
        _TMP40 = sin(_d0158);
        _TMP41 = sin(_e0158);
        _TMP4 = (((_d0158 + _TMP40) - _e0158) - _TMP41)/6.28318548E+00;
        _tempColor0062 = vec3(_r0118.x*_TMP2, _r0118.y*_TMP3, _r0118.z*_TMP4);
        _c0174 = vec2(gl_TexCoord[0].x - _offset0062*_oneT0062, gl_TexCoord[0].y);
        _TMP5 = texture2D(_decal, _c0174);
        if (bool(_TVOUT_TV_COLOR_LEVELS)) { // if begin
            if (bool(_TVOUT_COMPOSITE_CONNECTION)) { // if begin
                _x0180 = ((_TMP5.x - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0180);
                _TMP179 = max(0.00000000E+00, _TMP42);
                _x0188 = ((_TMP5.y - 6.44531250E-02)*2.56000000E+02)/2.24000000E+02;
                _TMP42 = min(1.00000000E+00, _x0188);
                _TMP187 = max(0.00000000E+00, _TMP42);
                _x0196 = ((_TMP5.z - 6.44531250E-02)*2.56000000E+02)/2.24000000E+02;
                _TMP42 = min(1.00000000E+00, _x0196);
                _TMP195 = max(0.00000000E+00, _TMP42);
                _TMP175 = vec3(_TMP179, _TMP187, _TMP195);
            } else {
                _x0204 = ((_TMP5.x - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0204);
                _TMP203 = max(0.00000000E+00, _TMP42);
                _x0212 = ((_TMP5.y - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0212);
                _TMP211 = max(0.00000000E+00, _TMP42);
                _x0220 = ((_TMP5.z - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0220);
                _TMP219 = max(0.00000000E+00, _TMP42);
                _TMP175 = vec3(_TMP203, _TMP211, _TMP219);
            } // end if
        } else {
            _TMP175 = _TMP5.xyz;
        } // end if
        _r0226.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _TMP175);
        _r0226.y = dot(vec3( 5.95716000E-01, -2.74453014E-01, -3.21262985E-01), _TMP175);
        _r0226.z = dot(vec3( 2.11456001E-01, -5.22590995E-01, 3.11134994E-01), _TMP175);
        _b0234 = _TVOUT_RESOLUTION_Y*_oneI0062;
        _TMP35 = abs(_offset0062);
        _a0238 = _TMP35 + 5.00000000E-01;
        _b0238 = 1.00000000E+00/_b0234;
        _TMP36 = min(_a0238, _b0238);
        _d0234 = 3.14159274E+00*_b0234*_TMP36;
        _TMP37 = abs(_offset0062);
        _a0242 = _TMP37 - 5.00000000E-01;
        _b0242 = -1.00000000E+00/_b0234;
        _TMP38 = max(_a0242, _b0242);
        _b0244 = 1.00000000E+00/_b0234;
        _TMP39 = min(_TMP38, _b0244);
        _e0234 = 3.14159274E+00*_b0234*_TMP39;
        _TMP40 = sin(_d0234);
        _TMP41 = sin(_e0234);
        _TMP7 = (((_d0234 + _TMP40) - _e0234) - _TMP41)/6.28318548E+00;
        _b0250 = _TVOUT_RESOLUTION_I*_oneI0062;
        _TMP35 = abs(_offset0062);
        _a0254 = _TMP35 + 5.00000000E-01;
        _b0254 = 1.00000000E+00/_b0250;
        _TMP36 = min(_a0254, _b0254);
        _d0250 = 3.14159274E+00*_b0250*_TMP36;
        _TMP37 = abs(_offset0062);
        _a0258 = _TMP37 - 5.00000000E-01;
        _b0258 = -1.00000000E+00/_b0250;
        _TMP38 = max(_a0258, _b0258);
        _b0260 = 1.00000000E+00/_b0250;
        _TMP39 = min(_TMP38, _b0260);
        _e0250 = 3.14159274E+00*_b0250*_TMP39;
        _TMP40 = sin(_d0250);
        _TMP41 = sin(_e0250);
        _TMP8 = (((_d0250 + _TMP40) - _e0250) - _TMP41)/6.28318548E+00;
        _b0266 = _TVOUT_RESOLUTION_Q*_oneI0062;
        _TMP35 = abs(_offset0062);
        _a0270 = _TMP35 + 5.00000000E-01;
        _b0270 = 1.00000000E+00/_b0266;
        _TMP36 = min(_a0270, _b0270);
        _d0266 = 3.14159274E+00*_b0266*_TMP36;
        _TMP37 = abs(_offset0062);
        _a0274 = _TMP37 - 5.00000000E-01;
        _b0274 = -1.00000000E+00/_b0266;
        _TMP38 = max(_a0274, _b0274);
        _b0276 = 1.00000000E+00/_b0266;
        _TMP39 = min(_TMP38, _b0276);
        _e0266 = 3.14159274E+00*_b0266*_TMP39;
        _TMP40 = sin(_d0266);
        _TMP41 = sin(_e0266);
        _TMP9 = (((_d0266 + _TMP40) - _e0266) - _TMP41)/6.28318548E+00;
        _tempColor0062 = _tempColor0062 + vec3(_r0226.x*_TMP7, _r0226.y*_TMP8, _r0226.z*_TMP9);
        _X0062 = _offset0062 - 1.00000000E+00;
        _c0282 = vec2(gl_TexCoord[0].x - _X0062*_oneT0062, gl_TexCoord[0].y);
        _TMP10 = texture2D(_decal, _c0282);
        if (bool(_TVOUT_TV_COLOR_LEVELS)) { // if begin
            if (bool(_TVOUT_COMPOSITE_CONNECTION)) { // if begin
                _x0288 = ((_TMP10.x - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0288);
                _TMP287 = max(0.00000000E+00, _TMP42);
                _x0296 = ((_TMP10.y - 6.44531250E-02)*2.56000000E+02)/2.24000000E+02;
                _TMP42 = min(1.00000000E+00, _x0296);
                _TMP295 = max(0.00000000E+00, _TMP42);
                _x0304 = ((_TMP10.z - 6.44531250E-02)*2.56000000E+02)/2.24000000E+02;
                _TMP42 = min(1.00000000E+00, _x0304);
                _TMP303 = max(0.00000000E+00, _TMP42);
                _TMP283 = vec3(_TMP287, _TMP295, _TMP303);
            } else {
                _x0312 = ((_TMP10.x - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0312);
                _TMP311 = max(0.00000000E+00, _TMP42);
                _x0320 = ((_TMP10.y - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0320);
                _TMP319 = max(0.00000000E+00, _TMP42);
                _x0328 = ((_TMP10.z - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0328);
                _TMP327 = max(0.00000000E+00, _TMP42);
                _TMP283 = vec3(_TMP311, _TMP319, _TMP327);
            } // end if
        } else {
            _TMP283 = _TMP10.xyz;
        } // end if
        _r0334.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _TMP283);
        _r0334.y = dot(vec3( 5.95716000E-01, -2.74453014E-01, -3.21262985E-01), _TMP283);
        _r0334.z = dot(vec3( 2.11456001E-01, -5.22590995E-01, 3.11134994E-01), _TMP283);
        _b0342 = _TVOUT_RESOLUTION_Y*_oneI0062;
        _TMP35 = abs(_X0062);
        _a0346 = _TMP35 + 5.00000000E-01;
        _b0346 = 1.00000000E+00/_b0342;
        _TMP36 = min(_a0346, _b0346);
        _d0342 = 3.14159274E+00*_b0342*_TMP36;
        _TMP37 = abs(_X0062);
        _a0350 = _TMP37 - 5.00000000E-01;
        _b0350 = -1.00000000E+00/_b0342;
        _TMP38 = max(_a0350, _b0350);
        _b0352 = 1.00000000E+00/_b0342;
        _TMP39 = min(_TMP38, _b0352);
        _e0342 = 3.14159274E+00*_b0342*_TMP39;
        _TMP40 = sin(_d0342);
        _TMP41 = sin(_e0342);
        _TMP12 = (((_d0342 + _TMP40) - _e0342) - _TMP41)/6.28318548E+00;
        _b0358 = _TVOUT_RESOLUTION_I*_oneI0062;
        _TMP35 = abs(_X0062);
        _a0362 = _TMP35 + 5.00000000E-01;
        _b0362 = 1.00000000E+00/_b0358;
        _TMP36 = min(_a0362, _b0362);
        _d0358 = 3.14159274E+00*_b0358*_TMP36;
        _TMP37 = abs(_X0062);
        _a0366 = _TMP37 - 5.00000000E-01;
        _b0366 = -1.00000000E+00/_b0358;
        _TMP38 = max(_a0366, _b0366);
        _b0368 = 1.00000000E+00/_b0358;
        _TMP39 = min(_TMP38, _b0368);
        _e0358 = 3.14159274E+00*_b0358*_TMP39;
        _TMP40 = sin(_d0358);
        _TMP41 = sin(_e0358);
        _TMP13 = (((_d0358 + _TMP40) - _e0358) - _TMP41)/6.28318548E+00;
        _b0374 = _TVOUT_RESOLUTION_Q*_oneI0062;
        _TMP35 = abs(_X0062);
        _a0378 = _TMP35 + 5.00000000E-01;
        _b0378 = 1.00000000E+00/_b0374;
        _TMP36 = min(_a0378, _b0378);
        _d0374 = 3.14159274E+00*_b0374*_TMP36;
        _TMP37 = abs(_X0062);
        _a0382 = _TMP37 - 5.00000000E-01;
        _b0382 = -1.00000000E+00/_b0374;
        _TMP38 = max(_a0382, _b0382);
        _b0384 = 1.00000000E+00/_b0374;
        _TMP39 = min(_TMP38, _b0384);
        _e0374 = 3.14159274E+00*_b0374*_TMP39;
        _TMP40 = sin(_d0374);
        _TMP41 = sin(_e0374);
        _TMP14 = (((_d0374 + _TMP40) - _e0374) - _TMP41)/6.28318548E+00;
        _tempColor0062 = _tempColor0062 + vec3(_r0334.x*_TMP12, _r0334.y*_TMP13, _r0334.z*_TMP14);
        _X0062 = _offset0062 - 2.00000000E+00;
        _c0390 = vec2(gl_TexCoord[0].x - _X0062*_oneT0062, gl_TexCoord[0].y);
        _TMP15 = texture2D(_decal, _c0390);
        if (bool(_TVOUT_TV_COLOR_LEVELS)) { // if begin
            if (bool(_TVOUT_COMPOSITE_CONNECTION)) { // if begin
                _x0396 = ((_TMP15.x - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0396);
                _TMP395 = max(0.00000000E+00, _TMP42);
                _x0404 = ((_TMP15.y - 6.44531250E-02)*2.56000000E+02)/2.24000000E+02;
                _TMP42 = min(1.00000000E+00, _x0404);
                _TMP403 = max(0.00000000E+00, _TMP42);
                _x0412 = ((_TMP15.z - 6.44531250E-02)*2.56000000E+02)/2.24000000E+02;
                _TMP42 = min(1.00000000E+00, _x0412);
                _TMP411 = max(0.00000000E+00, _TMP42);
                _TMP391 = vec3(_TMP395, _TMP403, _TMP411);
            } else {
                _x0420 = ((_TMP15.x - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0420);
                _TMP419 = max(0.00000000E+00, _TMP42);
                _x0428 = ((_TMP15.y - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0428);
                _TMP427 = max(0.00000000E+00, _TMP42);
                _x0436 = ((_TMP15.z - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0436);
                _TMP435 = max(0.00000000E+00, _TMP42);
                _TMP391 = vec3(_TMP419, _TMP427, _TMP435);
            } // end if
        } else {
            _TMP391 = _TMP15.xyz;
        } // end if
        _r0442.x = dot(vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01), _TMP391);
        _r0442.y = dot(vec3( 5.95716000E-01, -2.74453014E-01, -3.21262985E-01), _TMP391);
        _r0442.z = dot(vec3( 2.11456001E-01, -5.22590995E-01, 3.11134994E-01), _TMP391);
        _b0450 = _TVOUT_RESOLUTION_Y*_oneI0062;
        _TMP35 = abs(_X0062);
        _a0454 = _TMP35 + 5.00000000E-01;
        _b0454 = 1.00000000E+00/_b0450;
        _TMP36 = min(_a0454, _b0454);
        _d0450 = 3.14159274E+00*_b0450*_TMP36;
        _TMP37 = abs(_X0062);
        _a0458 = _TMP37 - 5.00000000E-01;
        _b0458 = -1.00000000E+00/_b0450;
        _TMP38 = max(_a0458, _b0458);
        _b0460 = 1.00000000E+00/_b0450;
        _TMP39 = min(_TMP38, _b0460);
        _e0450 = 3.14159274E+00*_b0450*_TMP39;
        _TMP40 = sin(_d0450);
        _TMP41 = sin(_e0450);
        _TMP17 = (((_d0450 + _TMP40) - _e0450) - _TMP41)/6.28318548E+00;
        _b0466 = _TVOUT_RESOLUTION_I*_oneI0062;
        _TMP35 = abs(_X0062);
        _a0470 = _TMP35 + 5.00000000E-01;
        _b0470 = 1.00000000E+00/_b0466;
        _TMP36 = min(_a0470, _b0470);
        _d0466 = 3.14159274E+00*_b0466*_TMP36;
        _TMP37 = abs(_X0062);
        _a0474 = _TMP37 - 5.00000000E-01;
        _b0474 = -1.00000000E+00/_b0466;
        _TMP38 = max(_a0474, _b0474);
        _b0476 = 1.00000000E+00/_b0466;
        _TMP39 = min(_TMP38, _b0476);
        _e0466 = 3.14159274E+00*_b0466*_TMP39;
        _TMP40 = sin(_d0466);
        _TMP41 = sin(_e0466);
        _TMP18 = (((_d0466 + _TMP40) - _e0466) - _TMP41)/6.28318548E+00;
        _b0482 = _TVOUT_RESOLUTION_Q*_oneI0062;
        _TMP35 = abs(_X0062);
        _a0486 = _TMP35 + 5.00000000E-01;
        _b0486 = 1.00000000E+00/_b0482;
        _TMP36 = min(_a0486, _b0486);
        _d0482 = 3.14159274E+00*_b0482*_TMP36;
        _TMP37 = abs(_X0062);
        _a0490 = _TMP37 - 5.00000000E-01;
        _b0490 = -1.00000000E+00/_b0482;
        _TMP38 = max(_a0490, _b0490);
        _b0492 = 1.00000000E+00/_b0482;
        _TMP39 = min(_TMP38, _b0492);
        _e0482 = 3.14159274E+00*_b0482*_TMP39;
        _TMP40 = sin(_d0482);
        _TMP41 = sin(_e0482);
        _TMP19 = (((_d0482 + _TMP40) - _e0482) - _TMP41)/6.28318548E+00;
        _tempColor0062 = _tempColor0062 + vec3(_r0442.x*_TMP17, _r0442.y*_TMP18, _r0442.z*_TMP19);
    } else {
        _X0062 = _offset0062 - -1.00000000E+00;
        _c0498 = vec2(gl_TexCoord[0].x - _X0062*_oneT0062, gl_TexCoord[0].y);
        _TMP20 = texture2D(_decal, _c0498);
        if (bool(_TVOUT_TV_COLOR_LEVELS)) { // if begin
            if (bool(_TVOUT_COMPOSITE_CONNECTION)) { // if begin
                _x0504 = ((_TMP20.x - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0504);
                _TMP503 = max(0.00000000E+00, _TMP42);
                _x0512 = ((_TMP20.y - 6.44531250E-02)*2.56000000E+02)/2.24000000E+02;
                _TMP42 = min(1.00000000E+00, _x0512);
                _TMP511 = max(0.00000000E+00, _TMP42);
                _x0520 = ((_TMP20.z - 6.44531250E-02)*2.56000000E+02)/2.24000000E+02;
                _TMP42 = min(1.00000000E+00, _x0520);
                _TMP519 = max(0.00000000E+00, _TMP42);
                _TMP499 = vec3(_TMP503, _TMP511, _TMP519);
            } else {
                _x0528 = ((_TMP20.x - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0528);
                _TMP527 = max(0.00000000E+00, _TMP42);
                _x0536 = ((_TMP20.y - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0536);
                _TMP535 = max(0.00000000E+00, _TMP42);
                _x0544 = ((_TMP20.z - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0544);
                _TMP543 = max(0.00000000E+00, _TMP42);
                _TMP499 = vec3(_TMP527, _TMP535, _TMP543);
            } // end if
        } else {
            _TMP499 = _TMP20.xyz;
        } // end if
        _b0550 = _TVOUT_RESOLUTION*_oneI0062;
        _TMP35 = abs(_X0062);
        _a0554 = _TMP35 + 5.00000000E-01;
        _b0554 = 1.00000000E+00/_b0550;
        _TMP36 = min(_a0554, _b0554);
        _d0550 = 3.14159274E+00*_b0550*_TMP36;
        _TMP37 = abs(_X0062);
        _a0558 = _TMP37 - 5.00000000E-01;
        _b0558 = -1.00000000E+00/_b0550;
        _TMP38 = max(_a0558, _b0558);
        _b0560 = 1.00000000E+00/_b0550;
        _TMP39 = min(_TMP38, _b0560);
        _e0550 = 3.14159274E+00*_b0550*_TMP39;
        _TMP40 = sin(_d0550);
        _TMP41 = sin(_e0550);
        _TMP21 = (((_d0550 + _TMP40) - _e0550) - _TMP41)/6.28318548E+00;
        _tempColor0062 = _TMP499*_TMP21;
        _c0566 = vec2(gl_TexCoord[0].x - _offset0062*_oneT0062, gl_TexCoord[0].y);
        _TMP22 = texture2D(_decal, _c0566);
        if (bool(_TVOUT_TV_COLOR_LEVELS)) { // if begin
            if (bool(_TVOUT_COMPOSITE_CONNECTION)) { // if begin
                _x0572 = ((_TMP22.x - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0572);
                _TMP571 = max(0.00000000E+00, _TMP42);
                _x0580 = ((_TMP22.y - 6.44531250E-02)*2.56000000E+02)/2.24000000E+02;
                _TMP42 = min(1.00000000E+00, _x0580);
                _TMP579 = max(0.00000000E+00, _TMP42);
                _x0588 = ((_TMP22.z - 6.44531250E-02)*2.56000000E+02)/2.24000000E+02;
                _TMP42 = min(1.00000000E+00, _x0588);
                _TMP587 = max(0.00000000E+00, _TMP42);
                _TMP567 = vec3(_TMP571, _TMP579, _TMP587);
            } else {
                _x0596 = ((_TMP22.x - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0596);
                _TMP595 = max(0.00000000E+00, _TMP42);
                _x0604 = ((_TMP22.y - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0604);
                _TMP603 = max(0.00000000E+00, _TMP42);
                _x0612 = ((_TMP22.z - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0612);
                _TMP611 = max(0.00000000E+00, _TMP42);
                _TMP567 = vec3(_TMP595, _TMP603, _TMP611);
            } // end if
        } else {
            _TMP567 = _TMP22.xyz;
        } // end if
        _b0618 = _TVOUT_RESOLUTION*_oneI0062;
        _TMP35 = abs(_offset0062);
        _a0622 = _TMP35 + 5.00000000E-01;
        _b0622 = 1.00000000E+00/_b0618;
        _TMP36 = min(_a0622, _b0622);
        _d0618 = 3.14159274E+00*_b0618*_TMP36;
        _TMP37 = abs(_offset0062);
        _a0626 = _TMP37 - 5.00000000E-01;
        _b0626 = -1.00000000E+00/_b0618;
        _TMP38 = max(_a0626, _b0626);
        _b0628 = 1.00000000E+00/_b0618;
        _TMP39 = min(_TMP38, _b0628);
        _e0618 = 3.14159274E+00*_b0618*_TMP39;
        _TMP40 = sin(_d0618);
        _TMP41 = sin(_e0618);
        _TMP23 = (((_d0618 + _TMP40) - _e0618) - _TMP41)/6.28318548E+00;
        _tempColor0062 = _tempColor0062 + _TMP567*_TMP23;
        _X0062 = _offset0062 - 1.00000000E+00;
        _c0634 = vec2(gl_TexCoord[0].x - _X0062*_oneT0062, gl_TexCoord[0].y);
        _TMP24 = texture2D(_decal, _c0634);
        if (bool(_TVOUT_TV_COLOR_LEVELS)) { // if begin
            if (bool(_TVOUT_COMPOSITE_CONNECTION)) { // if begin
                _x0640 = ((_TMP24.x - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0640);
                _TMP639 = max(0.00000000E+00, _TMP42);
                _x0648 = ((_TMP24.y - 6.44531250E-02)*2.56000000E+02)/2.24000000E+02;
                _TMP42 = min(1.00000000E+00, _x0648);
                _TMP647 = max(0.00000000E+00, _TMP42);
                _x0656 = ((_TMP24.z - 6.44531250E-02)*2.56000000E+02)/2.24000000E+02;
                _TMP42 = min(1.00000000E+00, _x0656);
                _TMP655 = max(0.00000000E+00, _TMP42);
                _TMP635 = vec3(_TMP639, _TMP647, _TMP655);
            } else {
                _x0664 = ((_TMP24.x - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0664);
                _TMP663 = max(0.00000000E+00, _TMP42);
                _x0672 = ((_TMP24.y - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0672);
                _TMP671 = max(0.00000000E+00, _TMP42);
                _x0680 = ((_TMP24.z - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0680);
                _TMP679 = max(0.00000000E+00, _TMP42);
                _TMP635 = vec3(_TMP663, _TMP671, _TMP679);
            } // end if
        } else {
            _TMP635 = _TMP24.xyz;
        } // end if
        _b0686 = _TVOUT_RESOLUTION*_oneI0062;
        _TMP35 = abs(_X0062);
        _a0690 = _TMP35 + 5.00000000E-01;
        _b0690 = 1.00000000E+00/_b0686;
        _TMP36 = min(_a0690, _b0690);
        _d0686 = 3.14159274E+00*_b0686*_TMP36;
        _TMP37 = abs(_X0062);
        _a0694 = _TMP37 - 5.00000000E-01;
        _b0694 = -1.00000000E+00/_b0686;
        _TMP38 = max(_a0694, _b0694);
        _b0696 = 1.00000000E+00/_b0686;
        _TMP39 = min(_TMP38, _b0696);
        _e0686 = 3.14159274E+00*_b0686*_TMP39;
        _TMP40 = sin(_d0686);
        _TMP41 = sin(_e0686);
        _TMP25 = (((_d0686 + _TMP40) - _e0686) - _TMP41)/6.28318548E+00;
        _tempColor0062 = _tempColor0062 + _TMP635*_TMP25;
        _X0062 = _offset0062 - 2.00000000E+00;
        _c0702 = vec2(gl_TexCoord[0].x - _X0062*_oneT0062, gl_TexCoord[0].y);
        _TMP26 = texture2D(_decal, _c0702);
        if (bool(_TVOUT_TV_COLOR_LEVELS)) { // if begin
            if (bool(_TVOUT_COMPOSITE_CONNECTION)) { // if begin
                _x0708 = ((_TMP26.x - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0708);
                _TMP707 = max(0.00000000E+00, _TMP42);
                _x0716 = ((_TMP26.y - 6.44531250E-02)*2.56000000E+02)/2.24000000E+02;
                _TMP42 = min(1.00000000E+00, _x0716);
                _TMP715 = max(0.00000000E+00, _TMP42);
                _x0724 = ((_TMP26.z - 6.44531250E-02)*2.56000000E+02)/2.24000000E+02;
                _TMP42 = min(1.00000000E+00, _x0724);
                _TMP723 = max(0.00000000E+00, _TMP42);
                _TMP703 = vec3(_TMP707, _TMP715, _TMP723);
            } else {
                _x0732 = ((_TMP26.x - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0732);
                _TMP731 = max(0.00000000E+00, _TMP42);
                _x0740 = ((_TMP26.y - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0740);
                _TMP739 = max(0.00000000E+00, _TMP42);
                _x0748 = ((_TMP26.z - 6.44531250E-02)*2.56000000E+02)/2.20000000E+02;
                _TMP42 = min(1.00000000E+00, _x0748);
                _TMP747 = max(0.00000000E+00, _TMP42);
                _TMP703 = vec3(_TMP731, _TMP739, _TMP747);
            } // end if
        } else {
            _TMP703 = _TMP26.xyz;
        } // end if
        _b0754 = _TVOUT_RESOLUTION*_oneI0062;
        _TMP35 = abs(_X0062);
        _a0758 = _TMP35 + 5.00000000E-01;
        _b0758 = 1.00000000E+00/_b0754;
        _TMP36 = min(_a0758, _b0758);
        _d0754 = 3.14159274E+00*_b0754*_TMP36;
        _TMP37 = abs(_X0062);
        _a0762 = _TMP37 - 5.00000000E-01;
        _b0762 = -1.00000000E+00/_b0754;
        _TMP38 = max(_a0762, _b0762);
        _b0764 = 1.00000000E+00/_b0754;
        _TMP39 = min(_TMP38, _b0764);
        _e0754 = 3.14159274E+00*_b0754*_TMP39;
        _TMP40 = sin(_d0754);
        _TMP41 = sin(_e0754);
        _TMP27 = (((_d0754 + _TMP40) - _e0754) - _TMP41)/6.28318548E+00;
        _tempColor0062 = _tempColor0062 + _TMP703*_TMP27;
    } // end if
    if (bool(_TVOUT_COMPOSITE_CONNECTION)) { // if begin
        _r0770.x = dot(vec3( 1.00000000E+00, 9.56300020E-01, 6.20999992E-01), _tempColor0062);
        _r0770.y = dot(vec3( 1.00000000E+00, -2.72100002E-01, -6.47400022E-01), _tempColor0062);
        _r0770.z = dot(vec3( 1.00000000E+00, -1.10699999E+00, 1.70459998E+00), _tempColor0062);
        _TMP28 = _r0770;
    } else {
        _TMP28 = _tempColor0062;
    } // end if
    _ret_0 = vec4(_TMP28.x, _TMP28.y, _TMP28.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
