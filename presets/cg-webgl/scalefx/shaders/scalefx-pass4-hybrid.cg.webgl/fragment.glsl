// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalefx/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalefx/shaders/scalefx-pass4-hybrid.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//semantic main_fragment.PASSPREV5
//semantic SFX_RAA
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float2 PASSPREV5.texture_size : $vin. :  : 3 : 0
//var float2 PASSPREV5.tex_coord : $vin. :  : 3 : 0
//var sampler2D PASSPREV5.texture :  : _PASSPREV5 : 3 : 1
//var float SFX_RAA :  : _SFX_RAA : -1 : 1
//var float2 VAR.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VAR.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VAR.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VAR.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VAR.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VAR.Color : $vin.COLOR :  : 0 : 0
//var float2 PASSPREV5.texture_size : $vin. :  : 3 : 0
//var float2 PASSPREV5.tex_coord : $vin. :  : 3 : 0
//var sampler2D PASSPREV5.texture :  : _PASSPREV5 : 3 : 1
//var float3 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
};

struct prev {
    vec2 _texture_size1;
    vec2 _tex_coord;
    sampler2D _texture;
};

struct out_vertex {
    vec2 _texCoord;
    vec4 _t11;
    vec4 _t21;
    vec4 _t3;
    vec4 _t4;
    vec4 _Color;
};

vec3 _TMP32;
vec3 _TMP40;
vec3 _TMP31;
vec3 _TMP30;
vec3 _TMP29;
vec3 _TMP28;
vec3 _TMP27;
vec3 _TMP26;
vec3 _TMP39;
vec3 _TMP38;
vec3 _TMP37;
vec3 _TMP36;
vec3 _TMP35;
float _TMP25;
float _TMP24;
vec3 _TMP17;
vec3 _TMP18;
vec3 _TMP19;
vec3 _TMP20;
vec3 _TMP21;
vec3 _TMP22;
vec3 _TMP23;
vec4 _TMP16;
vec4 _TMP15;
vec4 _TMP14;
vec4 _TMP13;
vec4 _TMP12;
vec4 _TMP11;
vec4 _TMP10;
vec4 _TMP9;
vec4 _TMP8;
vec3 _TMP0;
vec3 _TMP3;
vec3 _TMP6;
vec3 _TMP7;
vec3 _TMP4;
vec3 _TMP5;
vec3 _TMP1;
vec3 _TMP2;
vec4 _TMP34;
vec4 _TMP43;
vec4 _TMP42;
vec4 _TMP41;
vec4 _TMP33;
uniform sampler2D _decal1;
uniform input _IN1;
uniform prev _PASSPREV51;
vec2 _x0055;
vec2 _x0057;
vec2 _c0059;
vec2 _c0061;
vec4 _TMP62;
vec4 _a0065;
vec4 _c0065;
vec4 _a0067;
vec4 _TMP74;
vec4 _a0077;
vec4 _c0077;
vec4 _a0079;
vec4 _TMP86;
vec4 _a0089;
vec4 _c0089;
vec4 _a0091;
vec4 _TMP98;
vec4 _a0101;
vec4 _c0101;
vec4 _a0103;
vec4 _TMP110;
vec4 _a0113;
vec4 _c0113;
vec4 _a0115;
vec4 _TMP122;
vec4 _a0125;
vec4 _c0125;
vec4 _a0127;
vec3 _TMP490153[4];
vec3 _m0153;
vec3 _t0153;
vec3 _TMP156;
vec3 _y0157;
vec3 _TMP168;
vec3 _a0169;
vec3 _TMP490175[4];
vec3 _m0175;
vec3 _t0175;
vec3 _TMP178;
vec3 _y0179;
vec3 _TMP190;
vec3 _a0191;
vec3 _TMP212;
vec3 _x0213;
uniform float _SFX_RAA;
uniform sampler2D _PASSPREV5;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _E;
    vec2 _fc;
    vec2 _fp;
    vec4 _hn;
    vec4 _vn;
    vec2 _w;
    vec3 _a;
    vec3 _b;

    _E = texture2D(_decal1, gl_TexCoord[0].xy);
    _x0055 = gl_TexCoord[0].xy*_IN1._texture_size;
    _fc = fract(_x0055);
    _x0057 = 3.00000000E+00*_fc;
    _fp = floor(_x0057);
    _c0059 = gl_TexCoord[0].xy + vec2(_fp.x - 1.00000000E+00, 0.00000000E+00)/_IN1._texture_size;
    _hn = texture2D(_decal1, _c0059);
    _c0061 = gl_TexCoord[0].xy + vec2(0.00000000E+00, _fp.y - 1.00000000E+00)/_IN1._texture_size;
    _vn = texture2D(_decal1, _c0061);
    _a0065 = _E*8.00000000E+01 + 5.00000000E-01;
    _a0067 = _a0065/vec4( 9.00000000E+00, 9.00000000E+00, 9.00000000E+00, 9.00000000E+00);
    _TMP41 = abs(_a0067);
    _TMP42 = fract(_TMP41);
    _TMP43 = abs(vec4( 9.00000000E+00, 9.00000000E+00, 9.00000000E+00, 9.00000000E+00));
    _c0065 = _TMP42*_TMP43;
    _TMP33 = vec4(_a0065.x < 0.00000000E+00 ? (-_c0065).x : _c0065.x, _a0065.y < 0.00000000E+00 ? (-_c0065).y : _c0065.y, _a0065.z < 0.00000000E+00 ? (-_c0065).z : _c0065.z, _a0065.w < 0.00000000E+00 ? (-_c0065).w : _c0065.w);
    _TMP62 = floor(_TMP33);
    _a0077 = _hn*8.00000000E+01 + 5.00000000E-01;
    _a0079 = _a0077/vec4( 9.00000000E+00, 9.00000000E+00, 9.00000000E+00, 9.00000000E+00);
    _TMP41 = abs(_a0079);
    _TMP42 = fract(_TMP41);
    _TMP43 = abs(vec4( 9.00000000E+00, 9.00000000E+00, 9.00000000E+00, 9.00000000E+00));
    _c0077 = _TMP42*_TMP43;
    _TMP33 = vec4(_a0077.x < 0.00000000E+00 ? (-_c0077).x : _c0077.x, _a0077.y < 0.00000000E+00 ? (-_c0077).y : _c0077.y, _a0077.z < 0.00000000E+00 ? (-_c0077).z : _c0077.z, _a0077.w < 0.00000000E+00 ? (-_c0077).w : _c0077.w);
    _TMP74 = floor(_TMP33);
    _a0089 = _vn*8.00000000E+01 + 5.00000000E-01;
    _a0091 = _a0089/vec4( 9.00000000E+00, 9.00000000E+00, 9.00000000E+00, 9.00000000E+00);
    _TMP41 = abs(_a0091);
    _TMP42 = fract(_TMP41);
    _TMP43 = abs(vec4( 9.00000000E+00, 9.00000000E+00, 9.00000000E+00, 9.00000000E+00));
    _c0089 = _TMP42*_TMP43;
    _TMP33 = vec4(_a0089.x < 0.00000000E+00 ? (-_c0089).x : _c0089.x, _a0089.y < 0.00000000E+00 ? (-_c0089).y : _c0089.y, _a0089.z < 0.00000000E+00 ? (-_c0089).z : _c0089.z, _a0089.w < 0.00000000E+00 ? (-_c0089).w : _c0089.w);
    _TMP86 = floor(_TMP33);
    _a0101 = _E*8.88888836E+00 + 5.55550009E-02;
    _a0103 = _a0101/vec4( 9.00000000E+00, 9.00000000E+00, 9.00000000E+00, 9.00000000E+00);
    _TMP41 = abs(_a0103);
    _TMP42 = fract(_TMP41);
    _TMP43 = abs(vec4( 9.00000000E+00, 9.00000000E+00, 9.00000000E+00, 9.00000000E+00));
    _c0101 = _TMP42*_TMP43;
    _TMP34 = vec4(_a0101.x < 0.00000000E+00 ? (-_c0101).x : _c0101.x, _a0101.y < 0.00000000E+00 ? (-_c0101).y : _c0101.y, _a0101.z < 0.00000000E+00 ? (-_c0101).z : _c0101.z, _a0101.w < 0.00000000E+00 ? (-_c0101).w : _c0101.w);
    _TMP98 = floor(_TMP34);
    _a0113 = _hn*8.88888836E+00 + 5.55550009E-02;
    _a0115 = _a0113/vec4( 9.00000000E+00, 9.00000000E+00, 9.00000000E+00, 9.00000000E+00);
    _TMP41 = abs(_a0115);
    _TMP42 = fract(_TMP41);
    _TMP43 = abs(vec4( 9.00000000E+00, 9.00000000E+00, 9.00000000E+00, 9.00000000E+00));
    _c0113 = _TMP42*_TMP43;
    _TMP34 = vec4(_a0113.x < 0.00000000E+00 ? (-_c0113).x : _c0113.x, _a0113.y < 0.00000000E+00 ? (-_c0113).y : _c0113.y, _a0113.z < 0.00000000E+00 ? (-_c0113).z : _c0113.z, _a0113.w < 0.00000000E+00 ? (-_c0113).w : _c0113.w);
    _TMP110 = floor(_TMP34);
    _a0125 = _vn*8.88888836E+00 + 5.55550009E-02;
    _a0127 = _a0125/vec4( 9.00000000E+00, 9.00000000E+00, 9.00000000E+00, 9.00000000E+00);
    _TMP41 = abs(_a0127);
    _TMP42 = fract(_TMP41);
    _TMP43 = abs(vec4( 9.00000000E+00, 9.00000000E+00, 9.00000000E+00, 9.00000000E+00));
    _c0125 = _TMP42*_TMP43;
    _TMP34 = vec4(_a0125.x < 0.00000000E+00 ? (-_c0125).x : _c0125.x, _a0125.y < 0.00000000E+00 ? (-_c0125).y : _c0125.y, _a0125.z < 0.00000000E+00 ? (-_c0125).z : _c0125.z, _a0125.w < 0.00000000E+00 ? (-_c0125).w : _c0125.w);
    _TMP122 = floor(_TMP34);
    if (_fp.y == 0.00000000E+00) { // if begin
        if (_fp.x == 0.00000000E+00) { // if begin
            _TMP1 = vec3(_TMP62.x, _TMP74.y, _TMP86.w);
        } else {
            if (_fp.x == 1.00000000E+00) { // if begin
                _TMP2 = vec3(_TMP98.x, 0.00000000E+00, _TMP122.z);
            } else {
                _TMP2 = vec3(_TMP62.y, _TMP74.x, _TMP86.z);
            } // end if
            _TMP1 = _TMP2;
        } // end if
        _TMP0 = _TMP1;
    } else {
        if (_fp.y == 1.00000000E+00) { // if begin
            if (_fp.x == 0.00000000E+00) { // if begin
                _TMP4 = vec3(_TMP98.w, _TMP110.y, 0.00000000E+00);
            } else {
                if (_fp.x == 1.00000000E+00) { // if begin
                    _TMP5 = vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00);
                } else {
                    _TMP5 = vec3(_TMP98.y, _TMP110.w, 0.00000000E+00);
                } // end if
                _TMP4 = _TMP5;
            } // end if
            _TMP3 = _TMP4;
        } else {
            if (_fp.x == 0.00000000E+00) { // if begin
                _TMP6 = vec3(_TMP62.w, _TMP74.z, _TMP86.x);
            } else {
                if (_fp.x == 1.00000000E+00) { // if begin
                    _TMP7 = vec3(_TMP98.z, 0.00000000E+00, _TMP122.x);
                } else {
                    _TMP7 = vec3(_TMP62.z, _TMP74.w, _TMP86.y);
                } // end if
                _TMP6 = _TMP7;
            } // end if
            _TMP3 = _TMP6;
        } // end if
        _TMP0 = _TMP3;
    } // end if
    _TMP8 = texture2D(_PASSPREV5, gl_TexCoord[1].xw);
    _TMP9 = texture2D(_PASSPREV5, gl_TexCoord[3].xy);
    _TMP10 = texture2D(_PASSPREV5, gl_TexCoord[3].zw);
    _TMP11 = texture2D(_PASSPREV5, gl_TexCoord[4].xy);
    _TMP12 = texture2D(_PASSPREV5, gl_TexCoord[4].zw);
    _TMP13 = texture2D(_PASSPREV5, gl_TexCoord[1].yw);
    _TMP14 = texture2D(_PASSPREV5, gl_TexCoord[1].zw);
    _TMP15 = texture2D(_PASSPREV5, gl_TexCoord[2].xy);
    _TMP16 = texture2D(_PASSPREV5, gl_TexCoord[2].zw);
    if (_TMP0.x == 1.00000000E+00) { // if begin
        _TMP17 = _TMP13.xyz;
    } else {
        if (_TMP0.x == 2.00000000E+00) { // if begin
            _TMP18 = _TMP14.xyz;
        } else {
            if (_TMP0.x == 3.00000000E+00) { // if begin
                _TMP19 = _TMP15.xyz;
            } else {
                if (_TMP0.x == 4.00000000E+00) { // if begin
                    _TMP20 = _TMP16.xyz;
                } else {
                    if (_TMP0.x == 5.00000000E+00) { // if begin
                        _TMP21 = _TMP9.xyz;
                    } else {
                        if (_TMP0.x == 6.00000000E+00) { // if begin
                            _TMP22 = _TMP10.xyz;
                        } else {
                            if (_TMP0.x == 7.00000000E+00) { // if begin
                                _TMP23 = _TMP11.xyz;
                            } else {
                                _TMP23 = _TMP12.xyz;
                            } // end if
                            _TMP22 = _TMP23;
                        } // end if
                        _TMP21 = _TMP22;
                    } // end if
                    _TMP20 = _TMP21;
                } // end if
                _TMP19 = _TMP20;
            } // end if
            _TMP18 = _TMP19;
        } // end if
        _TMP17 = _TMP18;
    } // end if
    _w = 2.00000000E+00*_fc - 1.00000000E+00;
    if (_TMP0.y == 0.00000000E+00) { // if begin
        _TMP24 = _w.x;
    } else {
        _TMP24 = 0.00000000E+00;
    } // end if
    if (_TMP0.z == 0.00000000E+00) { // if begin
        _TMP25 = _w.y;
    } else {
        _TMP25 = 0.00000000E+00;
    } // end if
    _TMP490153[0] = _TMP13.xyz - _TMP14.xyz;
    _TMP490153[1] = _TMP8.xyz - _TMP13.xyz;
    _TMP490153[2] = _TMP15.xyz - _TMP8.xyz;
    _TMP490153[3] = _TMP16.xyz - _TMP15.xyz;
    _TMP35 = vec3(float((5.00000000E-01 >= _TMP8.x)), float((5.00000000E-01 >= _TMP8.y)), float((5.00000000E-01 >= _TMP8.z)));
    _y0157 = 1.00000000E+00 - _TMP8.xyz;
    _TMP156 = _TMP8.xyz + _TMP35*(_y0157 - _TMP8.xyz);
    _TMP36 = abs(_TMP490153[1]);
    _TMP37 = abs(_TMP490153[2]);
    _TMP38 = min(_TMP36, _TMP37);
    _TMP39 = min(_TMP156, _TMP38);
    _m0153 = _SFX_RAA*_TMP39;
    _t0153 = (7.00000000E+00*(_TMP490153[1] + _TMP490153[2]) - 3.00000000E+00*(_TMP490153[0] + _TMP490153[3]))/1.60000000E+01;
    _a0169 = -_m0153;
    _TMP40 = min(_m0153, _t0153);
    _TMP168 = max(_a0169, _TMP40);
    _TMP490175[0] = _TMP9.xyz - _TMP10.xyz;
    _TMP490175[1] = _TMP8.xyz - _TMP9.xyz;
    _TMP490175[2] = _TMP11.xyz - _TMP8.xyz;
    _TMP490175[3] = _TMP12.xyz - _TMP11.xyz;
    _TMP35 = vec3(float((5.00000000E-01 >= _TMP8.x)), float((5.00000000E-01 >= _TMP8.y)), float((5.00000000E-01 >= _TMP8.z)));
    _y0179 = 1.00000000E+00 - _TMP8.xyz;
    _TMP178 = _TMP8.xyz + _TMP35*(_y0179 - _TMP8.xyz);
    _TMP36 = abs(_TMP490175[1]);
    _TMP37 = abs(_TMP490175[2]);
    _TMP38 = min(_TMP36, _TMP37);
    _TMP39 = min(_TMP178, _TMP38);
    _m0175 = _SFX_RAA*_TMP39;
    _t0175 = (7.00000000E+00*(_TMP490175[1] + _TMP490175[2]) - 3.00000000E+00*(_TMP490175[0] + _TMP490175[3]))/1.60000000E+01;
    _a0191 = -_m0175;
    _TMP40 = min(_m0175, _t0175);
    _TMP190 = max(_a0191, _TMP40);
    _TMP26 = min(_TMP9.xyz, _TMP13.xyz);
    _TMP27 = min(_TMP26, _TMP8.xyz);
    _TMP28 = min(_TMP27, _TMP15.xyz);
    _a = min(_TMP28, _TMP11.xyz);
    _TMP29 = max(_TMP9.xyz, _TMP13.xyz);
    _TMP30 = max(_TMP29, _TMP8.xyz);
    _TMP31 = max(_TMP30, _TMP15.xyz);
    _b = max(_TMP31, _TMP11.xyz);
    _x0213 = _TMP8.xyz + _TMP24*_TMP168 + _TMP25*_TMP190;
    _TMP40 = min(_b, _x0213);
    _TMP212 = max(_a, _TMP40);
    if (_TMP0.x != 0.00000000E+00) { // if begin
        _TMP32 = _TMP17;
    } else {
        _TMP32 = _TMP212;
    } // end if
    gl_FragColor.xyz = _TMP32;
    return;
} // main end
