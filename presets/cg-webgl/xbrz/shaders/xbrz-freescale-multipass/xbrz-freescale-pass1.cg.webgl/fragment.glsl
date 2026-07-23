// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbrz/shaders/xbrz-freescale-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbrz/shaders/xbrz-freescale-multipass/xbrz-freescale-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//semantic main_fragment.PASSPREV2
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  :  : 2 : 0
//var float2 IN.output_size :  : _IN1._output_size1 : 2 : 1
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float2 PASSPREV2.video_size :  :  : 3 : 0
//var float2 PASSPREV2.texture_size :  : _PASSPREV21._texture_size1 : 3 : 1
//var float2 PASSPREV2.output_size :  :  : 3 : 0
//var float PASSPREV2.frame_count :  :  : 3 : 0
//var float PASSPREV2.frame_direction :  :  : 3 : 0
//var sampler2D PASSPREV2.texture :  : _PASSPREV2 : 3 : 1
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float4 main_fragment.color : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size1;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct passprev {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size2;
    float _frame_count1;
    float _frame_direction1;
    sampler2D _texture;
};

struct output {
    vec4 _color;
};

float _TMP44;
float _TMP43;
float _TMP45;
float _TMP38;
float _TMP42;
float _TMP41;
float _TMP40;
float _TMP39;
float _TMP33;
vec2 _TMP30;
float _TMP29;
float _TMP27;
vec2 _TMP24;
float _TMP23;
float _TMP21;
vec2 _TMP18;
float _TMP17;
float _TMP15;
vec2 _TMP12;
float _TMP11;
vec4 _TMP10;
vec4 _TMP37;
vec4 _TMP36;
vec4 _TMP35;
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
uniform sampler2D _decal1;
uniform input _IN1;
uniform passprev _PASSPREV21;
vec2 _scale0051;
vec2 _pos0051;
vec2 _coord0051;
vec4 _info0051;
vec4 _blendResult0051;
vec4 _doLineBlend0051;
vec4 _haveShallowLine0051;
vec4 _haveSteepLine0051;
vec3 _res0051;
vec2 _origin10051;
vec2 _direction10051;
vec3 _blendPix10051;
vec2 _origin20051;
vec2 _direction20051;
vec3 _blendPix20051;
vec2 _origin30051;
vec2 _direction30051;
vec3 _blendPix30051;
vec2 _origin40051;
vec2 _direction40051;
vec3 _blendPix40051;
vec2 _x0053;
vec2 _c0055;
vec2 _c0057;
vec2 _c0061;
vec2 _c0063;
vec4 _x0067;
vec4 _c0069;
vec4 _a0071;
vec4 _a0079;
vec4 _c0079;
vec4 _a0081;
vec4 _a0089;
vec4 _c0089;
vec4 _a0091;
vec4 _a0099;
vec4 _c0099;
vec4 _a0101;
float _TMP112;
vec3 _diff0113;
float _Y0113;
float _Cb0113;
float _Cr0113;
float _a0117;
float _TMP120;
vec3 _diff0121;
float _Y0121;
float _Cb0121;
float _Cr0121;
float _a0125;
float _TMP132;
vec2 _P00133;
vec2 _proj0133;
vec2 _distv0133;
vec2 _orth0133;
float _side0133;
float _v0133;
float _val0141;
vec2 _a0143;
float _a0153;
float _b0153;
float _x0155;
float _TMP156;
float _TMP168;
vec3 _diff0169;
float _Y0169;
float _Cb0169;
float _Cr0169;
float _a0173;
float _TMP176;
vec3 _diff0177;
float _Y0177;
float _Cb0177;
float _Cr0177;
float _a0181;
float _TMP188;
vec2 _P00189;
vec2 _proj0189;
vec2 _distv0189;
vec2 _orth0189;
float _side0189;
float _v0189;
float _val0197;
vec2 _a0199;
float _a0209;
float _b0209;
float _x0211;
float _TMP212;
float _TMP224;
vec3 _diff0225;
float _Y0225;
float _Cb0225;
float _Cr0225;
float _a0229;
float _TMP232;
vec3 _diff0233;
float _Y0233;
float _Cb0233;
float _Cr0233;
float _a0237;
float _TMP244;
vec2 _P00245;
vec2 _proj0245;
vec2 _distv0245;
vec2 _orth0245;
float _side0245;
float _v0245;
float _val0253;
vec2 _a0255;
float _a0265;
float _b0265;
float _x0267;
float _TMP268;
float _TMP280;
vec3 _diff0281;
float _Y0281;
float _Cb0281;
float _Cr0281;
float _a0285;
float _TMP288;
vec3 _diff0289;
float _Y0289;
float _Cb0289;
float _Cr0289;
float _a0293;
float _TMP300;
vec2 _P00301;
vec2 _proj0301;
vec2 _distv0301;
vec2 _orth0301;
float _side0301;
float _v0301;
float _val0309;
vec2 _a0311;
float _a0321;
float _b0321;
float _x0323;
float _TMP324;
uniform sampler2D _PASSPREV2;

 // main procedure, the original name was main_fragment
void main()
{

    output _OUT;

    _scale0051 = _IN1._output_size1.xy/_PASSPREV21._texture_size1.xy;
    _x0053 = gl_TexCoord[0].xy*_PASSPREV21._texture_size1.xy;
    _TMP0 = fract(_x0053);
    _pos0051 = _TMP0 - vec2( 5.00000000E-01, 5.00000000E-01);
    _coord0051 = gl_TexCoord[0].xy - _pos0051/_PASSPREV21._texture_size1.xy;
    _c0055 = _coord0051 + (1.00000000E+00/_PASSPREV21._texture_size1.xy)*vec2( 0.00000000E+00, -1.00000000E+00);
    _TMP1 = texture2D(_PASSPREV2, _c0055);
    _c0057 = _coord0051 + (1.00000000E+00/_PASSPREV21._texture_size1.xy)*vec2( -1.00000000E+00, 0.00000000E+00);
    _TMP2 = texture2D(_PASSPREV2, _c0057);
    _TMP3 = texture2D(_PASSPREV2, _coord0051);
    _c0061 = _coord0051 + (1.00000000E+00/_PASSPREV21._texture_size1.xy)*vec2( 1.00000000E+00, 0.00000000E+00);
    _TMP4 = texture2D(_PASSPREV2, _c0061);
    _c0063 = _coord0051 + (1.00000000E+00/_PASSPREV21._texture_size1.xy)*vec2( 0.00000000E+00, 1.00000000E+00);
    _TMP5 = texture2D(_PASSPREV2, _c0063);
    _TMP6 = texture2D(_decal1, _coord0051);
    _x0067 = _TMP6*2.55000000E+02 + 5.00000000E-01;
    _info0051 = floor(_x0067);
    _a0071 = _info0051/vec4( 4.00000000E+00, 4.00000000E+00, 4.00000000E+00, 4.00000000E+00);
    _TMP35 = abs(_a0071);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(vec4( 4.00000000E+00, 4.00000000E+00, 4.00000000E+00, 4.00000000E+00));
    _c0069 = _TMP36*_TMP37;
    _TMP7 = vec4(_info0051.x < 0.00000000E+00 ? (-_c0069).x : _c0069.x, _info0051.y < 0.00000000E+00 ? (-_c0069).y : _c0069.y, _info0051.z < 0.00000000E+00 ? (-_c0069).z : _c0069.z, _info0051.w < 0.00000000E+00 ? (-_c0069).w : _c0069.w);
    _blendResult0051 = floor(_TMP7);
    _a0079 = _info0051/4.00000000E+00;
    _a0081 = _a0079/vec4( 4.00000000E+00, 4.00000000E+00, 4.00000000E+00, 4.00000000E+00);
    _TMP35 = abs(_a0081);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(vec4( 4.00000000E+00, 4.00000000E+00, 4.00000000E+00, 4.00000000E+00));
    _c0079 = _TMP36*_TMP37;
    _TMP8 = vec4(_a0079.x < 0.00000000E+00 ? (-_c0079).x : _c0079.x, _a0079.y < 0.00000000E+00 ? (-_c0079).y : _c0079.y, _a0079.z < 0.00000000E+00 ? (-_c0079).z : _c0079.z, _a0079.w < 0.00000000E+00 ? (-_c0079).w : _c0079.w);
    _doLineBlend0051 = floor(_TMP8);
    _a0089 = _info0051/1.60000000E+01;
    _a0091 = _a0089/vec4( 4.00000000E+00, 4.00000000E+00, 4.00000000E+00, 4.00000000E+00);
    _TMP35 = abs(_a0091);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(vec4( 4.00000000E+00, 4.00000000E+00, 4.00000000E+00, 4.00000000E+00));
    _c0089 = _TMP36*_TMP37;
    _TMP9 = vec4(_a0089.x < 0.00000000E+00 ? (-_c0089).x : _c0089.x, _a0089.y < 0.00000000E+00 ? (-_c0089).y : _c0089.y, _a0089.z < 0.00000000E+00 ? (-_c0089).z : _c0089.z, _a0089.w < 0.00000000E+00 ? (-_c0089).w : _c0089.w);
    _haveShallowLine0051 = floor(_TMP9);
    _a0099 = _info0051/6.40000000E+01;
    _a0101 = _a0099/vec4( 4.00000000E+00, 4.00000000E+00, 4.00000000E+00, 4.00000000E+00);
    _TMP35 = abs(_a0101);
    _TMP36 = fract(_TMP35);
    _TMP37 = abs(vec4( 4.00000000E+00, 4.00000000E+00, 4.00000000E+00, 4.00000000E+00));
    _c0099 = _TMP36*_TMP37;
    _TMP10 = vec4(_a0099.x < 0.00000000E+00 ? (-_c0099).x : _c0099.x, _a0099.y < 0.00000000E+00 ? (-_c0099).y : _c0099.y, _a0099.z < 0.00000000E+00 ? (-_c0099).z : _c0099.z, _a0099.w < 0.00000000E+00 ? (-_c0099).w : _c0099.w);
    _haveSteepLine0051 = floor(_TMP10);
    _res0051 = _TMP3.xyz;
    if (_blendResult0051.z > 0.00000000E+00) { // if begin
        _TMP38 = inversesqrt(2.00000000E+00);
        _TMP11 = 1.00000000E+00/_TMP38;
        _origin10051 = vec2(0.00000000E+00, 1.00000000E+00/_TMP11);
        _direction10051 = vec2( 1.00000000E+00, -1.00000000E+00);
        if (_doLineBlend0051.z > 0.00000000E+00) { // if begin
            if (_haveShallowLine0051.z > 0.00000000E+00) { // if begin
                _TMP12 = vec2( 0.00000000E+00, 2.50000000E-01);
            } else {
                _TMP12 = vec2( 0.00000000E+00, 5.00000000E-01);
            } // end if
            _origin10051 = _TMP12;
            _direction10051.x = 1.00000000E+00 + _haveShallowLine0051.z;
            _direction10051.y = -1.00000000E+00 - _haveSteepLine0051.z;
        } // end if
        _diff0113 = _TMP3.xyz - _TMP4.xyz;
        _Y0113 = dot(_diff0113.xyz, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0113 = 5.31519055E-01*(_diff0113.z - _Y0113);
        _Cr0113 = 6.78149998E-01*(_diff0113.x - _Y0113);
        _a0117 = _Y0113*_Y0113 + _Cb0113*_Cb0113 + _Cr0113*_Cr0113;
        _TMP38 = inversesqrt(_a0117);
        _TMP112 = 1.00000000E+00/_TMP38;
        _diff0121 = _TMP3.xyz - _TMP5.xyz;
        _Y0121 = dot(_diff0121.xyz, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0121 = 5.31519055E-01*(_diff0121.z - _Y0121);
        _Cr0121 = 6.78149998E-01*(_diff0121.x - _Y0121);
        _a0125 = _Y0121*_Y0121 + _Cb0121*_Cb0121 + _Cr0121*_Cr0121;
        _TMP38 = inversesqrt(_a0125);
        _TMP120 = 1.00000000E+00/_TMP38;
        _TMP15 = float((_TMP120 >= _TMP112));
        _blendPix10051 = _TMP5.xyz + _TMP15*(_TMP4.xyz - _TMP5.xyz);
        _P00133 = _pos0051 - _origin10051;
        _TMP39 = dot(_P00133, _direction10051);
        _TMP40 = dot(_direction10051, _direction10051);
        _proj0133 = _direction10051*(_TMP39/_TMP40);
        _distv0133 = _P00133 - _proj0133;
        _orth0133 = vec2(-_direction10051.y, _direction10051.x);
        _TMP41 = dot(_P00133, _orth0133);
        _val0141 = float((_TMP41 > 0.00000000E+00));
        _side0133 = _val0141 - float((_TMP41 < 0.00000000E+00));
        _a0143 = _distv0133*_scale0051;
        _TMP42 = length(_a0143);
        _v0133 = _side0133*_TMP42;
        _TMP38 = inversesqrt(2.00000000E+00);
        _TMP43 = 1.00000000E+00/_TMP38;
        _TMP38 = inversesqrt(2.00000000E+00);
        _TMP44 = 1.00000000E+00/_TMP38;
        _a0153 = -_TMP43/2.00000000E+00;
        _b0153 = _TMP44/2.00000000E+00;
        _x0155 = (_v0133 - _a0153)/(_b0153 - _a0153);
        _TMP45 = min(1.00000000E+00, _x0155);
        _TMP156 = max(0.00000000E+00, _TMP45);
        _TMP132 = _TMP156*_TMP156*(3.00000000E+00 - 2.00000000E+00*_TMP156);
        _res0051 = _TMP3.xyz + _TMP132*(_blendPix10051 - _TMP3.xyz);
    } // end if
    if (_blendResult0051.w > 0.00000000E+00) { // if begin
        _TMP38 = inversesqrt(2.00000000E+00);
        _TMP17 = 1.00000000E+00/_TMP38;
        _origin20051 = vec2(-1.00000000E+00/_TMP17, 0.00000000E+00);
        _direction20051 = vec2( 1.00000000E+00, 1.00000000E+00);
        if (_doLineBlend0051.w > 0.00000000E+00) { // if begin
            if (_haveShallowLine0051.w > 0.00000000E+00) { // if begin
                _TMP18 = vec2( -2.50000000E-01, 0.00000000E+00);
            } else {
                _TMP18 = vec2( -5.00000000E-01, 0.00000000E+00);
            } // end if
            _origin20051 = _TMP18;
            _direction20051.y = 1.00000000E+00 + _haveShallowLine0051.w;
            _direction20051.x = 1.00000000E+00 + _haveSteepLine0051.w;
        } // end if
        _diff0169 = _TMP3.xyz - _TMP2.xyz;
        _Y0169 = dot(_diff0169.xyz, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0169 = 5.31519055E-01*(_diff0169.z - _Y0169);
        _Cr0169 = 6.78149998E-01*(_diff0169.x - _Y0169);
        _a0173 = _Y0169*_Y0169 + _Cb0169*_Cb0169 + _Cr0169*_Cr0169;
        _TMP38 = inversesqrt(_a0173);
        _TMP168 = 1.00000000E+00/_TMP38;
        _diff0177 = _TMP3.xyz - _TMP5.xyz;
        _Y0177 = dot(_diff0177.xyz, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0177 = 5.31519055E-01*(_diff0177.z - _Y0177);
        _Cr0177 = 6.78149998E-01*(_diff0177.x - _Y0177);
        _a0181 = _Y0177*_Y0177 + _Cb0177*_Cb0177 + _Cr0177*_Cr0177;
        _TMP38 = inversesqrt(_a0181);
        _TMP176 = 1.00000000E+00/_TMP38;
        _TMP21 = float((_TMP176 >= _TMP168));
        _blendPix20051 = _TMP5.xyz + _TMP21*(_TMP2.xyz - _TMP5.xyz);
        _P00189 = _pos0051 - _origin20051;
        _TMP39 = dot(_P00189, _direction20051);
        _TMP40 = dot(_direction20051, _direction20051);
        _proj0189 = _direction20051*(_TMP39/_TMP40);
        _distv0189 = _P00189 - _proj0189;
        _orth0189 = vec2(-_direction20051.y, _direction20051.x);
        _TMP41 = dot(_P00189, _orth0189);
        _val0197 = float((_TMP41 > 0.00000000E+00));
        _side0189 = _val0197 - float((_TMP41 < 0.00000000E+00));
        _a0199 = _distv0189*_scale0051;
        _TMP42 = length(_a0199);
        _v0189 = _side0189*_TMP42;
        _TMP38 = inversesqrt(2.00000000E+00);
        _TMP43 = 1.00000000E+00/_TMP38;
        _TMP38 = inversesqrt(2.00000000E+00);
        _TMP44 = 1.00000000E+00/_TMP38;
        _a0209 = -_TMP43/2.00000000E+00;
        _b0209 = _TMP44/2.00000000E+00;
        _x0211 = (_v0189 - _a0209)/(_b0209 - _a0209);
        _TMP45 = min(1.00000000E+00, _x0211);
        _TMP212 = max(0.00000000E+00, _TMP45);
        _TMP188 = _TMP212*_TMP212*(3.00000000E+00 - 2.00000000E+00*_TMP212);
        _res0051 = _res0051 + _TMP188*(_blendPix20051 - _res0051);
    } // end if
    if (_blendResult0051.y > 0.00000000E+00) { // if begin
        _TMP38 = inversesqrt(2.00000000E+00);
        _TMP23 = 1.00000000E+00/_TMP38;
        _origin30051 = vec2(1.00000000E+00/_TMP23, 0.00000000E+00);
        _direction30051 = vec2( -1.00000000E+00, -1.00000000E+00);
        if (_doLineBlend0051.y > 0.00000000E+00) { // if begin
            if (_haveShallowLine0051.y > 0.00000000E+00) { // if begin
                _TMP24 = vec2( 2.50000000E-01, 0.00000000E+00);
            } else {
                _TMP24 = vec2( 5.00000000E-01, 0.00000000E+00);
            } // end if
            _origin30051 = _TMP24;
            _direction30051.y = -1.00000000E+00 - _haveShallowLine0051.y;
            _direction30051.x = -1.00000000E+00 - _haveSteepLine0051.y;
        } // end if
        _diff0225 = _TMP3.xyz - _TMP1.xyz;
        _Y0225 = dot(_diff0225.xyz, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0225 = 5.31519055E-01*(_diff0225.z - _Y0225);
        _Cr0225 = 6.78149998E-01*(_diff0225.x - _Y0225);
        _a0229 = _Y0225*_Y0225 + _Cb0225*_Cb0225 + _Cr0225*_Cr0225;
        _TMP38 = inversesqrt(_a0229);
        _TMP224 = 1.00000000E+00/_TMP38;
        _diff0233 = _TMP3.xyz - _TMP4.xyz;
        _Y0233 = dot(_diff0233.xyz, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0233 = 5.31519055E-01*(_diff0233.z - _Y0233);
        _Cr0233 = 6.78149998E-01*(_diff0233.x - _Y0233);
        _a0237 = _Y0233*_Y0233 + _Cb0233*_Cb0233 + _Cr0233*_Cr0233;
        _TMP38 = inversesqrt(_a0237);
        _TMP232 = 1.00000000E+00/_TMP38;
        _TMP27 = float((_TMP232 >= _TMP224));
        _blendPix30051 = _TMP4.xyz + _TMP27*(_TMP1.xyz - _TMP4.xyz);
        _P00245 = _pos0051 - _origin30051;
        _TMP39 = dot(_P00245, _direction30051);
        _TMP40 = dot(_direction30051, _direction30051);
        _proj0245 = _direction30051*(_TMP39/_TMP40);
        _distv0245 = _P00245 - _proj0245;
        _orth0245 = vec2(-_direction30051.y, _direction30051.x);
        _TMP41 = dot(_P00245, _orth0245);
        _val0253 = float((_TMP41 > 0.00000000E+00));
        _side0245 = _val0253 - float((_TMP41 < 0.00000000E+00));
        _a0255 = _distv0245*_scale0051;
        _TMP42 = length(_a0255);
        _v0245 = _side0245*_TMP42;
        _TMP38 = inversesqrt(2.00000000E+00);
        _TMP43 = 1.00000000E+00/_TMP38;
        _TMP38 = inversesqrt(2.00000000E+00);
        _TMP44 = 1.00000000E+00/_TMP38;
        _a0265 = -_TMP43/2.00000000E+00;
        _b0265 = _TMP44/2.00000000E+00;
        _x0267 = (_v0245 - _a0265)/(_b0265 - _a0265);
        _TMP45 = min(1.00000000E+00, _x0267);
        _TMP268 = max(0.00000000E+00, _TMP45);
        _TMP244 = _TMP268*_TMP268*(3.00000000E+00 - 2.00000000E+00*_TMP268);
        _res0051 = _res0051 + _TMP244*(_blendPix30051 - _res0051);
    } // end if
    if (_blendResult0051.x > 0.00000000E+00) { // if begin
        _TMP38 = inversesqrt(2.00000000E+00);
        _TMP29 = 1.00000000E+00/_TMP38;
        _origin40051 = vec2(0.00000000E+00, -1.00000000E+00/_TMP29);
        _direction40051 = vec2( -1.00000000E+00, 1.00000000E+00);
        if (_doLineBlend0051.x > 0.00000000E+00) { // if begin
            if (_haveShallowLine0051.x > 0.00000000E+00) { // if begin
                _TMP30 = vec2( 0.00000000E+00, -2.50000000E-01);
            } else {
                _TMP30 = vec2( 0.00000000E+00, -5.00000000E-01);
            } // end if
            _origin40051 = _TMP30;
            _direction40051.x = -1.00000000E+00 - _haveShallowLine0051.x;
            _direction40051.y = 1.00000000E+00 + _haveSteepLine0051.x;
        } // end if
        _diff0281 = _TMP3.xyz - _TMP1.xyz;
        _Y0281 = dot(_diff0281.xyz, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0281 = 5.31519055E-01*(_diff0281.z - _Y0281);
        _Cr0281 = 6.78149998E-01*(_diff0281.x - _Y0281);
        _a0285 = _Y0281*_Y0281 + _Cb0281*_Cb0281 + _Cr0281*_Cr0281;
        _TMP38 = inversesqrt(_a0285);
        _TMP280 = 1.00000000E+00/_TMP38;
        _diff0289 = _TMP3.xyz - _TMP2.xyz;
        _Y0289 = dot(_diff0289.xyz, vec3( 2.62699991E-01, 6.77999973E-01, 5.93000017E-02));
        _Cb0289 = 5.31519055E-01*(_diff0289.z - _Y0289);
        _Cr0289 = 6.78149998E-01*(_diff0289.x - _Y0289);
        _a0293 = _Y0289*_Y0289 + _Cb0289*_Cb0289 + _Cr0289*_Cr0289;
        _TMP38 = inversesqrt(_a0293);
        _TMP288 = 1.00000000E+00/_TMP38;
        _TMP33 = float((_TMP288 >= _TMP280));
        _blendPix40051 = _TMP2.xyz + _TMP33*(_TMP1.xyz - _TMP2.xyz);
        _P00301 = _pos0051 - _origin40051;
        _TMP39 = dot(_P00301, _direction40051);
        _TMP40 = dot(_direction40051, _direction40051);
        _proj0301 = _direction40051*(_TMP39/_TMP40);
        _distv0301 = _P00301 - _proj0301;
        _orth0301 = vec2(-_direction40051.y, _direction40051.x);
        _TMP41 = dot(_P00301, _orth0301);
        _val0309 = float((_TMP41 > 0.00000000E+00));
        _side0301 = _val0309 - float((_TMP41 < 0.00000000E+00));
        _a0311 = _distv0301*_scale0051;
        _TMP42 = length(_a0311);
        _v0301 = _side0301*_TMP42;
        _TMP38 = inversesqrt(2.00000000E+00);
        _TMP43 = 1.00000000E+00/_TMP38;
        _TMP38 = inversesqrt(2.00000000E+00);
        _TMP44 = 1.00000000E+00/_TMP38;
        _a0321 = -_TMP43/2.00000000E+00;
        _b0321 = _TMP44/2.00000000E+00;
        _x0323 = (_v0301 - _a0321)/(_b0321 - _a0321);
        _TMP45 = min(1.00000000E+00, _x0323);
        _TMP324 = max(0.00000000E+00, _TMP45);
        _TMP300 = _TMP324*_TMP324*(3.00000000E+00 - 2.00000000E+00*_TMP324);
        _res0051 = _res0051 + _TMP300*(_blendPix40051 - _res0051);
    } // end if
    _OUT._color = vec4(_res0051.x, _res0051.y, _res0051.z, 1.00000000E+00);
    gl_FragColor = _OUT._color;
    return;
} // main end
