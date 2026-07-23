// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/xbr-lv3-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-lv3-multipass/xbr-lv3-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.ORIG
//semantic main_fragment.IN
//semantic lines
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 ORIG.tex_coord : $vin. :  : 2 : 0
//var float2 ORIG.texture_size :  :  : 2 : 0
//var sampler2D ORIG.texture :  : _ORIG : 2 : 1
//var float2 IN.video_size :  :  : 3 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 3 : 1
//var float2 IN.output_size :  :  : 3 : 0
//var float IN.frame_count :  :  : 3 : 0
//var float IN.frame_direction :  :  : 3 : 0
//var float IN.frame_rotation :  :  : 3 : 0
//var float4 co.color : $vin.COLOR :  : 0 : 0
//var float2 co.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 co.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float2 co.orig_tex : $vin.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 0 : 1
//var float2 co.delta : $vin.gl_TexCoord[1].xy : gl_TexCoord[1].xy : 0 : 1
//var float2 ORIG.tex_coord : $vin. :  : 2 : 0
//var float2 ORIG.texture_size :  :  : 2 : 0
//var sampler2D ORIG.texture :  : _ORIG : 2 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct orig {
    vec2 _tex_coord;
    vec2 _texture_size;
    sampler2D _texture;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec4 _color1;
    vec2 _texCoord;
    vec4 _t1;
    vec2 _orig_tex;
    vec2 _delta;
};

vec4 _ret_0;
vec3 _TMP46;
float _TMP45;
float _TMP50;
vec3 _TMP44;
float _TMP43;
vec3 _TMP42;
vec3 _TMP41;
vec3 _TMP40;
float _TMP39;
vec2 _TMP38;
vec3 _TMP33;
vec3 _TMP34;
vec3 _TMP35;
vec3 _TMP36;
vec3 _TMP37;
vec3 _TMP28;
vec3 _TMP29;
vec3 _TMP30;
vec3 _TMP31;
vec3 _TMP32;
float _TMP27;
float _TMP26;
float _TMP52;
float _TMP53;
float _TMP25;
float _TMP24;
float _TMP23;
float _TMP49;
float _TMP48;
float _TMP47;
float _TMP22;
float _TMP21;
float _TMP20;
vec4 _TMP19;
float _TMP18;
vec4 _TMP17;
float _TMP16;
vec4 _TMP15;
vec4 _TMP51;
vec4 _TMP12;
vec4 _TMP11;
vec4 _TMP10;
vec4 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec2 _TMP0;
out_vertex _co1;
uniform sampler2D _decal1;
uniform orig _ORIG1;
uniform input _IN1;
vec2 _x0064;
vec2 _val0066;
float _x0068;
float _TMP69;
float _x0076;
float _TMP77;
float _x0084;
float _TMP85;
float _x0092;
float _TMP93;
vec2 _c0100;
vec2 _c0102;
vec2 _c0104;
vec2 _c0106;
vec2 _c0110;
vec2 _c0112;
vec2 _c0114;
vec4 _r0116;
vec4 _TMP119;
vec4 _x0126;
vec2 _c0134;
vec2 _c0140;
float _x0146;
float _x0150;
float _x0154;
float _x0158;
float _x0162;
float _x0166;
float _x0170;
float _x0172;
float _x0176;
float _x0180;
vec4 _info0182;
float _x0184;
float _x0188;
float _x0192;
float _x0194;
float _x0198;
float _x0202;
float _x0204;
float _x0208;
float _x0212;
float _x0214;
float _x0218;
float _x0222;
float _x0224;
float _x0228;
float _x0232;
float _x0236;
float _x0240;
float _x0244;
float _x0248;
float _x0250;
float _x0254;
float _x0258;
float _x0262;
float _x0266;
float _x0268;
float _x0272;
float _x0276;
float _x0280;
float _x0284;
float _x0288;
float _x0296;
float _TMP297;
float _x0314;
float _TMP315;
float _x0328;
float _TMP329;
uniform sampler2D _ORIG;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _px;
    float _pxr;
    float _pxd;
    float _edr3_nrl;
    float _edr3_ndu;
    vec2 _pos;
    vec2 _dir;
    vec2 _g1;
    vec2 _g2;
    vec4 _icomp;
    float _info1;
    float _info_nr;
    float _info_nd;
    float _aux;
    vec3 _slep;
    vec3 _fp1;
    vec3 _color;

    _x0064 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _TMP0 = fract(_x0064);
    _pos = _TMP0 - vec2( 5.00000000E-01, 5.00000000E-01);
    _val0066 = vec2(float((_pos.x > 0.00000000E+00)), float((_pos.y > 0.00000000E+00)));
    _dir = _val0066 - vec2(float((_pos.x < 0.00000000E+00)), float((_pos.y < 0.00000000E+00)));
    _x0068 = -_dir.y*_dir.x;
    _TMP50 = min(1.00000000E+00, _x0068);
    _TMP69 = max(0.00000000E+00, _TMP50);
    _x0076 = _dir.y*_dir.x;
    _TMP50 = min(1.00000000E+00, _x0076);
    _TMP77 = max(0.00000000E+00, _TMP50);
    _g1 = _dir*(_TMP69*gl_TexCoord[1].zw + _TMP77*gl_TexCoord[1].xy);
    _x0084 = _dir.y*_dir.x;
    _TMP50 = min(1.00000000E+00, _x0084);
    _TMP85 = max(0.00000000E+00, _TMP50);
    _x0092 = -_dir.y*_dir.x;
    _TMP50 = min(1.00000000E+00, _x0092);
    _TMP93 = max(0.00000000E+00, _TMP50);
    _g2 = _dir*(_TMP85*gl_TexCoord[1].zw + _TMP93*gl_TexCoord[1].xy);
    _c0100 = gl_TexCoord[0].xy + _g1;
    _TMP5 = texture2D(_ORIG, _c0100);
    _c0102 = gl_TexCoord[0].xy - _g2;
    _TMP6 = texture2D(_ORIG, _c0102);
    _c0104 = gl_TexCoord[0].xy - _g1;
    _TMP7 = texture2D(_ORIG, _c0104);
    _c0106 = gl_TexCoord[0].xy + _g2;
    _TMP8 = texture2D(_ORIG, _c0106);
    _TMP9 = texture2D(_ORIG, gl_TexCoord[0].xy);
    _c0110 = gl_TexCoord[0].xy + 2.00000000E+00*_g1;
    _TMP10 = texture2D(_ORIG, _c0110);
    _c0112 = gl_TexCoord[0].xy + _g1 + _g2;
    _TMP11 = texture2D(_ORIG, _c0112);
    _c0114 = gl_TexCoord[0].xy + 2.00000000E+00*_g2;
    _TMP12 = texture2D(_ORIG, _c0114);
    _r0116 = _dir.x*vec4( 1.00000000E+00, 1.00000000E+00, -1.00000000E+00, -1.00000000E+00);
    _r0116 = _r0116 + _dir.y*vec4( 1.00000000E+00, -1.00000000E+00, -1.00000000E+00, 1.00000000E+00);
    _TMP51 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _r0116);
    _TMP119 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP51);
    _x0126 = _TMP119 + 5.00000000E-01;
    _icomp = floor(_x0126);
    _TMP15 = texture2D(_decal1, gl_TexCoord[0].xy);
    _TMP16 = dot(_TMP15, _icomp);
    _info1 = 2.55000000E+02*_TMP16 + 5.00000000E-01;
    _c0134 = gl_TexCoord[0].xy + _g1;
    _TMP17 = texture2D(_decal1, _c0134);
    _TMP18 = dot(_TMP17, _icomp);
    _info_nr = 2.55000000E+02*_TMP18 + 5.00000000E-01;
    _c0140 = gl_TexCoord[0].xy + _g2;
    _TMP19 = texture2D(_decal1, _c0140);
    _TMP20 = dot(_TMP19, _icomp);
    _info_nd = 2.55000000E+02*_TMP20 + 5.00000000E-01;
    _x0146 = _info1/2.00000000E+00;
    if (_x0146 < 0.00000000E+00) { // if begin
        _x0150 = -_x0146;
        _TMP53 = floor(_x0150);
        _TMP52 = -_TMP53;
    } else {
        _TMP52 = floor(_x0146);
    } // end if
    _x0154 = _TMP52/2.00000000E+00;
    if (_x0154 < 0.00000000E+00) { // if begin
        _x0158 = -_x0154;
        _TMP53 = floor(_x0158);
        _TMP52 = -_TMP53;
    } else {
        _TMP52 = floor(_x0154);
    } // end if
    _x0162 = _TMP52/2.00000000E+00;
    if (_x0162 < 0.00000000E+00) { // if begin
        _x0166 = -_x0162;
        _TMP53 = floor(_x0166);
        _TMP52 = -_TMP53;
    } else {
        _TMP52 = floor(_x0162);
    } // end if
    _TMP21 = _x0162 - _TMP52;
    _x0170 = _TMP21 + 5.00000000E-01;
    _px.x = floor(_x0170);
    _x0172 = _TMP52/2.00000000E+00;
    if (_x0172 < 0.00000000E+00) { // if begin
        _x0176 = -_x0172;
        _TMP53 = floor(_x0176);
        _TMP52 = -_TMP53;
    } else {
        _TMP52 = floor(_x0172);
    } // end if
    _TMP22 = _x0172 - _TMP52;
    _x0180 = _TMP22 + 5.00000000E-01;
    _px.y = floor(_x0180);
    _x0184 = _TMP52/2.00000000E+00;
    if (_x0184 < 0.00000000E+00) { // if begin
        _x0188 = -_x0184;
        _TMP53 = floor(_x0188);
        _TMP52 = -_TMP53;
    } else {
        _TMP52 = floor(_x0184);
    } // end if
    _TMP47 = _x0184 - _TMP52;
    _x0192 = _TMP47 + 5.00000000E-01;
    _info0182.x = floor(_x0192);
    _x0194 = _TMP52/2.00000000E+00;
    if (_x0194 < 0.00000000E+00) { // if begin
        _x0198 = -_x0194;
        _TMP53 = floor(_x0198);
        _TMP52 = -_TMP53;
    } else {
        _TMP52 = floor(_x0194);
    } // end if
    _TMP48 = _x0194 - _TMP52;
    _x0202 = _TMP48 + 5.00000000E-01;
    _info0182.y = floor(_x0202);
    _x0204 = _TMP52/2.00000000E+00;
    if (_x0204 < 0.00000000E+00) { // if begin
        _x0208 = -_x0204;
        _TMP53 = floor(_x0208);
        _TMP52 = -_TMP53;
    } else {
        _TMP52 = floor(_x0204);
    } // end if
    _TMP49 = _x0204 - _TMP52;
    _x0212 = _TMP49 + 5.00000000E-01;
    _info0182.z = floor(_x0212);
    _info0182.w = _TMP52;
    _x0214 = _info_nr/2.00000000E+00;
    if (_x0214 < 0.00000000E+00) { // if begin
        _x0218 = -_x0214;
        _TMP53 = floor(_x0218);
        _TMP52 = -_TMP53;
    } else {
        _TMP52 = floor(_x0214);
    } // end if
    _TMP23 = _x0214 - _TMP52;
    _x0222 = _TMP23 + 5.00000000E-01;
    _edr3_nrl = floor(_x0222);
    _x0224 = _TMP52/2.00000000E+00;
    if (_x0224 < 0.00000000E+00) { // if begin
        _x0228 = -_x0224;
        _TMP53 = floor(_x0228);
        _TMP52 = -_TMP53;
    } else {
        _TMP52 = floor(_x0224);
    } // end if
    _x0232 = _TMP52/2.00000000E+00;
    if (_x0232 < 0.00000000E+00) { // if begin
        _x0236 = -_x0232;
        _TMP53 = floor(_x0236);
        _TMP52 = -_TMP53;
    } else {
        _TMP52 = floor(_x0232);
    } // end if
    _x0240 = _TMP52/2.00000000E+00;
    if (_x0240 < 0.00000000E+00) { // if begin
        _x0244 = -_x0240;
        _TMP53 = floor(_x0244);
        _TMP52 = -_TMP53;
    } else {
        _TMP52 = floor(_x0240);
    } // end if
    _TMP24 = _x0240 - _TMP52;
    _x0248 = _TMP24 + 5.00000000E-01;
    _pxr = floor(_x0248);
    _x0250 = _info_nd/2.00000000E+00;
    if (_x0250 < 0.00000000E+00) { // if begin
        _x0254 = -_x0250;
        _TMP53 = floor(_x0254);
        _TMP52 = -_TMP53;
    } else {
        _TMP52 = floor(_x0250);
    } // end if
    _x0258 = _TMP52/2.00000000E+00;
    if (_x0258 < 0.00000000E+00) { // if begin
        _x0262 = -_x0258;
        _TMP53 = floor(_x0262);
        _TMP52 = -_TMP53;
    } else {
        _TMP52 = floor(_x0258);
    } // end if
    _TMP25 = _x0258 - _TMP52;
    _x0266 = _TMP25 + 5.00000000E-01;
    _edr3_ndu = floor(_x0266);
    _x0268 = _TMP52/2.00000000E+00;
    if (_x0268 < 0.00000000E+00) { // if begin
        _x0272 = -_x0268;
        _TMP53 = floor(_x0272);
        _TMP52 = -_TMP53;
    } else {
        _TMP52 = floor(_x0268);
    } // end if
    _x0276 = _TMP52/2.00000000E+00;
    if (_x0276 < 0.00000000E+00) { // if begin
        _x0280 = -_x0276;
        _TMP53 = floor(_x0280);
        _TMP52 = -_TMP53;
    } else {
        _TMP52 = floor(_x0276);
    } // end if
    _TMP26 = _x0276 - _TMP52;
    _x0284 = _TMP26 + 5.00000000E-01;
    _pxd = floor(_x0284);
    _TMP27 = dot(vec4( 8.00000000E+00, 4.00000000E+00, 2.00000000E+00, 1.00000000E+00), _info0182);
    _x0288 = _TMP27 + 5.00000000E-01;
    _aux = floor(_x0288);
    if (_aux >= 6.00000000E+00) { // if begin
        if (_aux == 6.00000000E+00) { // if begin
            _TMP28 = vec3( -1.00000000E+00, 2.00000000E+00, 5.00000000E-01);
        } else {
            if (_aux == 7.00000000E+00) { // if begin
                _TMP29 = vec3( 2.00000000E+00, -1.00000000E+00, 5.00000000E-01);
            } else {
                if (_aux == 8.00000000E+00) { // if begin
                    _TMP30 = vec3( -1.00000000E+00, 3.00000000E+00, 5.00000000E-01);
                } else {
                    if (_aux == 9.00000000E+00) { // if begin
                        _TMP31 = vec3( 3.00000000E+00, -1.00000000E+00, 5.00000000E-01);
                    } else {
                        if (_aux == 1.00000000E+01) { // if begin
                            _TMP32 = vec3( 3.00000000E+00, 1.00000000E+00, 1.50000000E+00);
                        } else {
                            _TMP32 = vec3( 1.00000000E+00, 3.00000000E+00, 1.50000000E+00);
                        } // end if
                        _TMP31 = _TMP32;
                    } // end if
                    _TMP30 = _TMP31;
                } // end if
                _TMP29 = _TMP30;
            } // end if
            _TMP28 = _TMP29;
        } // end if
        _slep = _TMP28;
    } else {
        if (_aux == 0.00000000E+00) { // if begin
            _TMP33 = vec3( 1.00000000E+00, 1.00000000E+00, 7.50000000E-01);
        } else {
            if (_aux == 1.00000000E+00) { // if begin
                _TMP34 = vec3( 1.00000000E+00, 1.00000000E+00, 5.00000000E-01);
            } else {
                if (_aux == 2.00000000E+00) { // if begin
                    _TMP35 = vec3( 2.00000000E+00, 1.00000000E+00, 5.00000000E-01);
                } else {
                    if (_aux == 3.00000000E+00) { // if begin
                        _TMP36 = vec3( 1.00000000E+00, 2.00000000E+00, 5.00000000E-01);
                    } else {
                        if (_aux == 4.00000000E+00) { // if begin
                            _TMP37 = vec3( 3.00000000E+00, 1.00000000E+00, 5.00000000E-01);
                        } else {
                            _TMP37 = vec3( 1.00000000E+00, 3.00000000E+00, 5.00000000E-01);
                        } // end if
                        _TMP36 = _TMP37;
                    } // end if
                    _TMP35 = _TMP36;
                } // end if
                _TMP34 = _TMP35;
            } // end if
            _TMP33 = _TMP34;
        } // end if
        _slep = _TMP33;
    } // end if
    if (_dir.x*_dir.y > 0.00000000E+00) { // if begin
        _TMP38 = abs(_pos);
    } else {
        _TMP38 = abs(_pos.yx);
    } // end if
    _fp1 = vec3(_TMP38.y, _TMP38.x, -1.00000000E+00);
    _color = _TMP9.xyz;
    if (_aux < 1.00000000E+01) { // if begin
        _TMP39 = dot(_fp1, _slep);
        _x0296 = _TMP39/(2.00000000E+00*gl_TexCoord[1].xy.x) + 5.00000000E-01;
        _TMP50 = min(1.00000000E+00, _x0296);
        _TMP297 = max(0.00000000E+00, _TMP50);
        _TMP40 = _TMP8.xyz + _px.y*(_TMP5.xyz - _TMP8.xyz);
        _TMP41 = _TMP7.xyz + _px.y*(_TMP6.xyz - _TMP7.xyz);
        _TMP42 = _TMP40 + _px.x*(_TMP41 - _TMP40);
        _color = _TMP9.xyz + _TMP297*(_TMP42 - _TMP9.xyz);
    } else {
        if (bool(_edr3_nrl)) { // if begin
            _TMP43 = dot(_fp1, vec3( 3.00000000E+00, 1.00000000E+00, 1.50000000E+00));
            _x0314 = _TMP43/(2.00000000E+00*gl_TexCoord[1].xy.x) + 5.00000000E-01;
            _TMP50 = min(1.00000000E+00, _x0314);
            _TMP315 = max(0.00000000E+00, _TMP50);
            _TMP44 = _TMP11.xyz + _pxr*(_TMP10.xyz - _TMP11.xyz);
            _color = _TMP9.xyz + _TMP315*(_TMP44 - _TMP9.xyz);
        } else {
            if (bool(_edr3_ndu)) { // if begin
                _TMP45 = dot(_fp1, vec3( 1.00000000E+00, 3.00000000E+00, 1.50000000E+00));
                _x0328 = _TMP45/(2.00000000E+00*gl_TexCoord[1].xy.x) + 5.00000000E-01;
                _TMP50 = min(1.00000000E+00, _x0328);
                _TMP329 = max(0.00000000E+00, _TMP50);
                _TMP46 = _TMP12.xyz + _pxd*(_TMP11.xyz - _TMP12.xyz);
                _color = _TMP9.xyz + _TMP329*(_TMP46 - _TMP9.xyz);
            } // end if
        } // end if
    } // end if
    _ret_0 = vec4(_color.x, _color.y, _color.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
