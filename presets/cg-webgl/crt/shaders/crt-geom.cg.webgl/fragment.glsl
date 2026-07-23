// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-geom.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic CRTgamma
//semantic monitorgamma
//semantic d
//semantic CURVATURE
//semantic R
//semantic cornersize
//semantic cornersmooth
//semantic x_tilt
//semantic y_tilt
//semantic overscan_x
//semantic overscan_y
//semantic DOTMASK
//semantic SHARPER
//semantic scanline_weight
//semantic lum
//semantic interlace_toggle
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size1 : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size1 : 1 : 1
//var float IN.frame_count :  : _IN1._frame_count1 : 1 : 1
//var float IN.frame_direction :  :  : 1 : 0
//var float CRTgamma :  : _CRTgamma : -1 : 1
//var float monitorgamma :  : _monitorgamma : -1 : 1
//var float d :  : _d : -1 : 1
//var float CURVATURE :  : _CURVATURE : -1 : 1
//var float R :  : _R : -1 : 1
//var float cornersize :  : _cornersize : -1 : 1
//var float cornersmooth :  : _cornersmooth : -1 : 1
//var float overscan_x :  : _overscan_x : -1 : 1
//var float overscan_y :  : _overscan_y : -1 : 1
//var float DOTMASK :  : _DOTMASK : -1 : 1
//var float scanline_weight :  : _scanline_weight : -1 : 1
//var float lum :  : _lum : -1 : 1
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VOUT.one : $vin.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 0 : 1
//var float VOUT.mod_factor : $vin._VOUT1._mod_factor1 : _VOUT1._mod_factor1 : 0 : 1
//var float2 VOUT.ilfac : $vin.gl_TexCoord[1].xy : gl_TexCoord[1].xy : 0 : 1
//var float3 VOUT.stretch : $vin.gl_TexCoord[2].xyz : gl_TexCoord[2].xyz : 0 : 1
//var float4 VOUT.sin_cos_angle : $vin.gl_TexCoord[3] : gl_TexCoord[3] : 0 : 1
//var float2 VOUT.TextureSize : $vin.gl_TexCoord[4].xy : gl_TexCoord[4].xy : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    float _frame_count1;
    float _frame_direction;
};

struct orig {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size3;
    vec2 _texture_size3;
    vec2 _output_size3;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord1;
    vec2 _one1;
    float _mod_factor1;
    vec2 _ilfac1;
    vec3 _stretch1;
    vec4 _sin_cos_angle3;
    vec2 _TextureSize1;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP64;
float _TMP63;
float _TMP62;
float _TMP37;
float _TMP47;
float _TMP48;
vec4 _TMP35;
float _TMP34;
vec4 _TMP60;
float _TMP56;
float _TMP55;
float _TMP54;
float _TMP53;
vec4 _TMP59;
float _TMP72;
float _TMP71;
float _TMP70;
float _TMP69;
vec4 _TMP58;
vec4 _TMP33;
float _TMP32;
vec4 _TMP31;
float _TMP30;
vec4 _TMP29;
vec4 _TMP57;
vec4 _TMP27;
vec4 _TMP25;
vec4 _TMP23;
vec4 _TMP21;
vec4 _TMP26;
vec4 _TMP24;
vec4 _TMP22;
vec4 _TMP20;
vec4 _TMP18;
vec4 _TMP16;
vec4 _TMP14;
vec4 _TMP12;
vec4 _TMP17;
vec4 _TMP15;
vec4 _TMP13;
vec4 _TMP11;
float _TMP10;
vec4 _TMP9;
vec4 _TMP8;
float _TMP52;
float _TMP51;
float _TMP50;
float _TMP49;
vec4 _TMP7;
vec2 _TMP6;
float _TMP4;
float _TMP46;
float _TMP3;
float _TMP45;
vec2 _TMP2;
vec2 _TMP1;
vec2 _TMP0;
float _TMP44;
float _TMP43;
float _TMP42;
float _TMP68;
float _TMP41;
float _TMP40;
float _TMP39;
float _TMP38;
float _TMP67;
float _TMP66;
float _TMP65;
out_vertex _VOUT1;
uniform input _IN1;
vec2 _xy0097;
vec2 _cd10097;
vec2 _cd20097;
vec2 _cdist0097;
float _dist0097;
vec2 _ilfloat0097;
vec2 _ratio_scale0097;
float _filter0097;
vec2 _uv_ratio0097;
vec4 _coeffs0097;
vec4 _weights0097;
vec4 _weights20097;
vec3 _mul_res0097;
vec3 _dotMaskWeights0097;
float _c0099;
vec2 _point_0099;
vec2 _tang0099;
vec2 _poc0099;
float _A0099;
float _B0099;
float _C0099;
float _a0099;
vec2 _uv0099;
float _r0099;
float _A0101;
float _B0101;
float _C0101;
float _a0107;
float _a0117;
float _negate0121;
float _x0121;
float _ret0121;
float _a0125;
float _a0129;
float _a0133;
vec2 _b0135;
float _TMP144;
float _x0145;
float _a0151;
float _x0153;
vec4 _TMP162;
vec4 _x0177;
vec2 _c0189;
vec4 _b0191;
vec4 _b0203;
vec2 _c0213;
vec4 _b0215;
vec2 _c0225;
vec4 _b0227;
vec4 _r0237;
vec4 _TMP238;
vec2 _c0245;
vec4 _b0247;
vec2 _c0257;
vec4 _b0259;
vec2 _c0269;
vec4 _b0271;
vec2 _c0281;
vec4 _b0283;
vec4 _r0293;
vec4 _TMP294;
vec4 _wid0301;
float _v0301;
vec4 _weights0301;
vec4 _x0313;
vec4 _a0323;
vec4 _TMP332;
vec4 _x0333;
vec4 _wid0345;
float _v0345;
float _distance0345;
vec4 _weights0345;
vec4 _x0357;
vec4 _a0367;
vec4 _TMP376;
vec4 _x0377;
vec4 _wid0389;
float _v0389;
vec4 _weights0389;
vec4 _x0401;
vec4 _a0411;
vec4 _TMP420;
vec4 _x0421;
float _a0433;
vec4 _wid0435;
float _v0435;
vec4 _weights0435;
vec4 _x0447;
vec4 _a0457;
vec4 _TMP466;
vec4 _x0467;
vec4 _wid0481;
float _v0481;
vec4 _weights0481;
vec4 _x0493;
vec4 _a0503;
vec4 _TMP512;
vec4 _x0513;
float _a0525;
vec4 _wid0527;
float _v0527;
vec4 _weights0527;
vec4 _x0539;
vec4 _a0549;
vec4 _TMP558;
vec4 _x0559;
float _a0571;
float _x0573;
float _x0577;
vec3 _a0579;
vec3 _b0579;
vec3 _b0581;
uniform float _CRTgamma;
uniform float _monitorgamma;
uniform float _d;
uniform float _CURVATURE;
uniform float _R;
uniform float _cornersize;
uniform float _cornersmooth;
uniform float _overscan_x;
uniform float _overscan_y;
uniform float _DOTMASK;
uniform float _scanline_weight;
uniform float _lum;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    if (_CURVATURE > 5.00000000E-01) { // if begin
        _cd10097 = gl_TexCoord[0].xy*(_IN1._texture_size1/_IN1._video_size1);
        _cd10097 = ((_cd10097 - vec2( 5.00000000E-01, 5.00000000E-01))*vec2( 1.00000000E+00, 7.50000000E-01))*gl_TexCoord[2].xyz.z + gl_TexCoord[2].xyz.xy;
        _TMP65 = dot(_cd10097, _cd10097);
        _A0101 = _TMP65 + _d*_d;
        _TMP66 = dot(_cd10097, gl_TexCoord[3].xy);
        _B0101 = 2.00000000E+00*(_R*(_TMP66 - _d*gl_TexCoord[3].z*gl_TexCoord[3].w) - _d*_d);
        _C0101 = _d*_d + 2.00000000E+00*_R*_d*gl_TexCoord[3].z*gl_TexCoord[3].w;
        _a0107 = _B0101*_B0101 - 4.00000000E+00*_A0101*_C0101;
        _TMP45 = inversesqrt(_a0107);
        _TMP67 = 1.00000000E+00/_TMP45;
        _c0099 = (-_B0101 - _TMP67)/(2.00000000E+00*_A0101);
        _point_0099 = vec2(_c0099, _c0099)*_cd10097;
        _point_0099 = _point_0099 - vec2(-_R, -_R)*gl_TexCoord[3].xy;
        _point_0099 = _point_0099/vec2(_R, _R);
        _tang0099 = gl_TexCoord[3].xy/gl_TexCoord[3].zw;
        _poc0099 = _point_0099/gl_TexCoord[3].zw;
        _TMP38 = dot(_tang0099, _tang0099);
        _A0099 = _TMP38 + 1.00000000E+00;
        _TMP39 = dot(_poc0099, _tang0099);
        _B0099 = -2.00000000E+00*_TMP39;
        _TMP40 = dot(_poc0099, _poc0099);
        _C0099 = _TMP40 - 1.00000000E+00;
        _a0117 = _B0099*_B0099 - 4.00000000E+00*_A0099*_C0099;
        _TMP45 = inversesqrt(_a0117);
        _TMP41 = 1.00000000E+00/_TMP45;
        _a0099 = (-_B0099 + _TMP41)/(2.00000000E+00*_A0099);
        _uv0099 = (_point_0099 - _a0099*gl_TexCoord[3].xy)/gl_TexCoord[3].zw;
        _negate0121 = float((_a0099 < 0.00000000E+00));
        _x0121 = abs(_a0099);
        _ret0121 = -1.87292993E-02*_x0121;
        _ret0121 = _ret0121 + 7.42610022E-02;
        _ret0121 = _ret0121*_x0121;
        _ret0121 = _ret0121 - 2.12114394E-01;
        _ret0121 = _ret0121*_x0121;
        _ret0121 = _ret0121 + 1.57072902E+00;
        _a0125 = 1.00000000E+00 - _x0121;
        _TMP45 = inversesqrt(_a0125);
        _TMP68 = 1.00000000E+00/_TMP45;
        _ret0121 = _ret0121*_TMP68;
        _ret0121 = _ret0121 - 2.00000000E+00*_negate0121*_ret0121;
        _TMP42 = _negate0121*3.14159298E+00 + _ret0121;
        _a0129 = _R*_TMP42;
        _TMP43 = abs(_a0129);
        _r0099 = max(_TMP43, 9.99999975E-06);
        _a0133 = _r0099/_R;
        _TMP44 = sin(_a0133);
        _TMP0 = (_uv0099*_r0099)/_TMP44;
        _xy0097 = (((_TMP0/vec2(_overscan_x/1.00000000E+02, _overscan_y/1.00000000E+02))/vec2( 1.00000000E+00, 7.50000000E-01) + vec2( 5.00000000E-01, 5.00000000E-01))*_IN1._video_size1)/_IN1._texture_size1;
    } else {
        _xy0097 = gl_TexCoord[0].xy;
    } // end if
    _cd20097 = _xy0097*(_IN1._texture_size1/_IN1._video_size1);
    _cd20097 = (_cd20097 - vec2( 5.00000000E-01, 5.00000000E-01))*vec2(_overscan_x/1.00000000E+02, _overscan_y/1.00000000E+02) + vec2( 5.00000000E-01, 5.00000000E-01);
    _b0135 = vec2( 1.00000000E+00, 1.00000000E+00) - _cd20097;
    _TMP1 = min(_cd20097, _b0135);
    _cd20097 = _TMP1*vec2( 1.00000000E+00, 7.50000000E-01);
    _cdist0097 = vec2(_cornersize, _cornersize);
    _TMP2 = min(_cd20097, _cdist0097);
    _cd20097 = _cdist0097 - _TMP2;
    _TMP3 = dot(_cd20097, _cd20097);
    _TMP45 = inversesqrt(_TMP3);
    _dist0097 = 1.00000000E+00/_TMP45;
    _x0145 = (_cdist0097.x - _dist0097)*_cornersmooth;
    _TMP46 = min(1.00000000E+00, _x0145);
    _TMP144 = max(0.00000000E+00, _TMP46);
    if (gl_TexCoord[1].xy.y > 1.50000000E+00) { // if begin
        _a0151 = _IN1._frame_count1/2.00000000E+00;
        if (_a0151 < 0.00000000E+00) { // if begin
            _x0153 = -_a0151;
            _TMP48 = floor(_x0153);
            _TMP47 = -_TMP48;
        } else {
            _TMP47 = floor(_a0151);
        } // end if
        _TMP4 = _IN1._frame_count1 - 2.00000000E+00*_TMP47;
    } else {
        _TMP4 = 0.00000000E+00;
    } // end if
    _ilfloat0097 = vec2(0.00000000E+00, _TMP4);
    _ratio_scale0097 = ((_xy0097*gl_TexCoord[4].xy - vec2( 5.00000000E-01, 5.00000000E-01)) + _ilfloat0097)/gl_TexCoord[1].xy;
    _filter0097 = _IN1._video_size1.y/_IN1._output_size1.y;
    _uv_ratio0097 = fract(_ratio_scale0097);
    _TMP6 = floor(_ratio_scale0097);
    _xy0097 = ((_TMP6*gl_TexCoord[1].xy + vec2( 5.00000000E-01, 5.00000000E-01)) - _ilfloat0097)/gl_TexCoord[4].xy;
    _coeffs0097 = 3.14159274E+00*vec4(1.00000000E+00 + _uv_ratio0097.x, _uv_ratio0097.x, 1.00000000E+00 - _uv_ratio0097.x, 2.00000000E+00 - _uv_ratio0097.x);
    _TMP7 = abs(_coeffs0097);
    _TMP162 = max(_TMP7, vec4( 9.99999975E-06, 9.99999975E-06, 9.99999975E-06, 9.99999975E-06));
    _TMP49 = sin(_TMP162.x);
    _TMP50 = sin(_TMP162.y);
    _TMP51 = sin(_TMP162.z);
    _TMP52 = sin(_TMP162.w);
    _TMP8 = vec4(_TMP49, _TMP50, _TMP51, _TMP52);
    _x0177 = _TMP162/2.00000000E+00;
    _TMP49 = sin(_x0177.x);
    _TMP50 = sin(_x0177.y);
    _TMP51 = sin(_x0177.z);
    _TMP52 = sin(_x0177.w);
    _TMP9 = vec4(_TMP49, _TMP50, _TMP51, _TMP52);
    _coeffs0097 = ((2.00000000E+00*_TMP8)*_TMP9)/(_TMP162*_TMP162);
    _TMP10 = dot(_coeffs0097, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _coeffs0097 = _coeffs0097/_TMP10;
    _c0189 = _xy0097 + vec2(-gl_TexCoord[0].xy.x, 0.00000000E+00);
    _TMP11 = texture2D(_decal, _c0189);
    _b0191 = vec4(_CRTgamma, _CRTgamma, _CRTgamma, _CRTgamma);
    _TMP53 = pow(_TMP11.x, _b0191.x);
    _TMP54 = pow(_TMP11.y, _b0191.y);
    _TMP55 = pow(_TMP11.z, _b0191.z);
    _TMP56 = pow(_TMP11.w, _b0191.w);
    _TMP12 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _TMP13 = texture2D(_decal, _xy0097);
    _b0203 = vec4(_CRTgamma, _CRTgamma, _CRTgamma, _CRTgamma);
    _TMP53 = pow(_TMP13.x, _b0203.x);
    _TMP54 = pow(_TMP13.y, _b0203.y);
    _TMP55 = pow(_TMP13.z, _b0203.z);
    _TMP56 = pow(_TMP13.w, _b0203.w);
    _TMP14 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _c0213 = _xy0097 + vec2(gl_TexCoord[0].xy.x, 0.00000000E+00);
    _TMP15 = texture2D(_decal, _c0213);
    _b0215 = vec4(_CRTgamma, _CRTgamma, _CRTgamma, _CRTgamma);
    _TMP53 = pow(_TMP15.x, _b0215.x);
    _TMP54 = pow(_TMP15.y, _b0215.y);
    _TMP55 = pow(_TMP15.z, _b0215.z);
    _TMP56 = pow(_TMP15.w, _b0215.w);
    _TMP16 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _c0225 = _xy0097 + vec2(2.00000000E+00*gl_TexCoord[0].xy.x, 0.00000000E+00);
    _TMP17 = texture2D(_decal, _c0225);
    _b0227 = vec4(_CRTgamma, _CRTgamma, _CRTgamma, _CRTgamma);
    _TMP53 = pow(_TMP17.x, _b0227.x);
    _TMP54 = pow(_TMP17.y, _b0227.y);
    _TMP55 = pow(_TMP17.z, _b0227.z);
    _TMP56 = pow(_TMP17.w, _b0227.w);
    _TMP18 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _r0237 = _coeffs0097.x*_TMP12;
    _r0237 = _r0237 + _coeffs0097.y*_TMP14;
    _r0237 = _r0237 + _coeffs0097.z*_TMP16;
    _r0237 = _r0237 + _coeffs0097.w*_TMP18;
    _TMP57 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _r0237);
    _TMP238 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP57);
    _c0245 = _xy0097 + vec2(-gl_TexCoord[0].xy.x, gl_TexCoord[0].xy.y);
    _TMP20 = texture2D(_decal, _c0245);
    _b0247 = vec4(_CRTgamma, _CRTgamma, _CRTgamma, _CRTgamma);
    _TMP53 = pow(_TMP20.x, _b0247.x);
    _TMP54 = pow(_TMP20.y, _b0247.y);
    _TMP55 = pow(_TMP20.z, _b0247.z);
    _TMP56 = pow(_TMP20.w, _b0247.w);
    _TMP21 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _c0257 = _xy0097 + vec2(0.00000000E+00, gl_TexCoord[0].xy.y);
    _TMP22 = texture2D(_decal, _c0257);
    _b0259 = vec4(_CRTgamma, _CRTgamma, _CRTgamma, _CRTgamma);
    _TMP53 = pow(_TMP22.x, _b0259.x);
    _TMP54 = pow(_TMP22.y, _b0259.y);
    _TMP55 = pow(_TMP22.z, _b0259.z);
    _TMP56 = pow(_TMP22.w, _b0259.w);
    _TMP23 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _c0269 = _xy0097 + gl_TexCoord[0].xy;
    _TMP24 = texture2D(_decal, _c0269);
    _b0271 = vec4(_CRTgamma, _CRTgamma, _CRTgamma, _CRTgamma);
    _TMP53 = pow(_TMP24.x, _b0271.x);
    _TMP54 = pow(_TMP24.y, _b0271.y);
    _TMP55 = pow(_TMP24.z, _b0271.z);
    _TMP56 = pow(_TMP24.w, _b0271.w);
    _TMP25 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _c0281 = _xy0097 + vec2(2.00000000E+00*gl_TexCoord[0].xy.x, gl_TexCoord[0].xy.y);
    _TMP26 = texture2D(_decal, _c0281);
    _b0283 = vec4(_CRTgamma, _CRTgamma, _CRTgamma, _CRTgamma);
    _TMP53 = pow(_TMP26.x, _b0283.x);
    _TMP54 = pow(_TMP26.y, _b0283.y);
    _TMP55 = pow(_TMP26.z, _b0283.z);
    _TMP56 = pow(_TMP26.w, _b0283.w);
    _TMP27 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _r0293 = _coeffs0097.x*_TMP21;
    _r0293 = _r0293 + _coeffs0097.y*_TMP23;
    _r0293 = _r0293 + _coeffs0097.z*_TMP25;
    _r0293 = _r0293 + _coeffs0097.w*_TMP27;
    _TMP57 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _r0293);
    _TMP294 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP57);
    _TMP53 = pow(_TMP238.x, 4.00000000E+00);
    _TMP54 = pow(_TMP238.y, 4.00000000E+00);
    _TMP55 = pow(_TMP238.z, 4.00000000E+00);
    _TMP56 = pow(_TMP238.w, 4.00000000E+00);
    _TMP58 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _wid0301 = 2.00000000E+00 + 2.00000000E+00*_TMP58;
    _v0301 = _uv_ratio0097.y/_scanline_weight;
    _weights0301 = vec4(_v0301, _v0301, _v0301, _v0301);
    _x0313 = 5.00000000E-01*_wid0301;
    _TMP69 = inversesqrt(_x0313.x);
    _TMP70 = inversesqrt(_x0313.y);
    _TMP71 = inversesqrt(_x0313.z);
    _TMP72 = inversesqrt(_x0313.w);
    _TMP59 = vec4(_TMP69, _TMP70, _TMP71, _TMP72);
    _a0323 = _weights0301*_TMP59;
    _TMP53 = pow(_a0323.x, _wid0301.x);
    _TMP54 = pow(_a0323.y, _wid0301.y);
    _TMP55 = pow(_a0323.z, _wid0301.z);
    _TMP56 = pow(_a0323.w, _wid0301.w);
    _TMP60 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _x0333 = -_TMP60;
    _TMP53 = pow(2.71828198E+00, _x0333.x);
    _TMP54 = pow(2.71828198E+00, _x0333.y);
    _TMP55 = pow(2.71828198E+00, _x0333.z);
    _TMP56 = pow(2.71828198E+00, _x0333.w);
    _TMP332 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _weights0097 = ((_lum + 1.39999998E+00)*_TMP332)/(6.00000024E-01 + 2.00000003E-01*_wid0301);
    _distance0345 = 1.00000000E+00 - _uv_ratio0097.y;
    _TMP53 = pow(_TMP294.x, 4.00000000E+00);
    _TMP54 = pow(_TMP294.y, 4.00000000E+00);
    _TMP55 = pow(_TMP294.z, 4.00000000E+00);
    _TMP56 = pow(_TMP294.w, 4.00000000E+00);
    _TMP58 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _wid0345 = 2.00000000E+00 + 2.00000000E+00*_TMP58;
    _v0345 = _distance0345/_scanline_weight;
    _weights0345 = vec4(_v0345, _v0345, _v0345, _v0345);
    _x0357 = 5.00000000E-01*_wid0345;
    _TMP69 = inversesqrt(_x0357.x);
    _TMP70 = inversesqrt(_x0357.y);
    _TMP71 = inversesqrt(_x0357.z);
    _TMP72 = inversesqrt(_x0357.w);
    _TMP59 = vec4(_TMP69, _TMP70, _TMP71, _TMP72);
    _a0367 = _weights0345*_TMP59;
    _TMP53 = pow(_a0367.x, _wid0345.x);
    _TMP54 = pow(_a0367.y, _wid0345.y);
    _TMP55 = pow(_a0367.z, _wid0345.z);
    _TMP56 = pow(_a0367.w, _wid0345.w);
    _TMP60 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _x0377 = -_TMP60;
    _TMP53 = pow(2.71828198E+00, _x0377.x);
    _TMP54 = pow(2.71828198E+00, _x0377.y);
    _TMP55 = pow(2.71828198E+00, _x0377.z);
    _TMP56 = pow(2.71828198E+00, _x0377.w);
    _TMP376 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _weights20097 = ((_lum + 1.39999998E+00)*_TMP376)/(6.00000024E-01 + 2.00000003E-01*_wid0345);
    _uv_ratio0097.y = _uv_ratio0097.y + 3.33333343E-01*_filter0097;
    _TMP53 = pow(_TMP238.x, 4.00000000E+00);
    _TMP54 = pow(_TMP238.y, 4.00000000E+00);
    _TMP55 = pow(_TMP238.z, 4.00000000E+00);
    _TMP56 = pow(_TMP238.w, 4.00000000E+00);
    _TMP58 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _wid0389 = 2.00000000E+00 + 2.00000000E+00*_TMP58;
    _v0389 = _uv_ratio0097.y/_scanline_weight;
    _weights0389 = vec4(_v0389, _v0389, _v0389, _v0389);
    _x0401 = 5.00000000E-01*_wid0389;
    _TMP69 = inversesqrt(_x0401.x);
    _TMP70 = inversesqrt(_x0401.y);
    _TMP71 = inversesqrt(_x0401.z);
    _TMP72 = inversesqrt(_x0401.w);
    _TMP59 = vec4(_TMP69, _TMP70, _TMP71, _TMP72);
    _a0411 = _weights0389*_TMP59;
    _TMP53 = pow(_a0411.x, _wid0389.x);
    _TMP54 = pow(_a0411.y, _wid0389.y);
    _TMP55 = pow(_a0411.z, _wid0389.z);
    _TMP56 = pow(_a0411.w, _wid0389.w);
    _TMP60 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _x0421 = -_TMP60;
    _TMP53 = pow(2.71828198E+00, _x0421.x);
    _TMP54 = pow(2.71828198E+00, _x0421.y);
    _TMP55 = pow(2.71828198E+00, _x0421.z);
    _TMP56 = pow(2.71828198E+00, _x0421.w);
    _TMP420 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _TMP29 = ((_lum + 1.39999998E+00)*_TMP420)/(6.00000024E-01 + 2.00000003E-01*_wid0389);
    _weights0097 = (_weights0097 + _TMP29)/3.00000000E+00;
    _a0433 = 1.00000000E+00 - _uv_ratio0097.y;
    _TMP30 = abs(_a0433);
    _TMP53 = pow(_TMP294.x, 4.00000000E+00);
    _TMP54 = pow(_TMP294.y, 4.00000000E+00);
    _TMP55 = pow(_TMP294.z, 4.00000000E+00);
    _TMP56 = pow(_TMP294.w, 4.00000000E+00);
    _TMP58 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _wid0435 = 2.00000000E+00 + 2.00000000E+00*_TMP58;
    _v0435 = _TMP30/_scanline_weight;
    _weights0435 = vec4(_v0435, _v0435, _v0435, _v0435);
    _x0447 = 5.00000000E-01*_wid0435;
    _TMP69 = inversesqrt(_x0447.x);
    _TMP70 = inversesqrt(_x0447.y);
    _TMP71 = inversesqrt(_x0447.z);
    _TMP72 = inversesqrt(_x0447.w);
    _TMP59 = vec4(_TMP69, _TMP70, _TMP71, _TMP72);
    _a0457 = _weights0435*_TMP59;
    _TMP53 = pow(_a0457.x, _wid0435.x);
    _TMP54 = pow(_a0457.y, _wid0435.y);
    _TMP55 = pow(_a0457.z, _wid0435.z);
    _TMP56 = pow(_a0457.w, _wid0435.w);
    _TMP60 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _x0467 = -_TMP60;
    _TMP53 = pow(2.71828198E+00, _x0467.x);
    _TMP54 = pow(2.71828198E+00, _x0467.y);
    _TMP55 = pow(2.71828198E+00, _x0467.z);
    _TMP56 = pow(2.71828198E+00, _x0467.w);
    _TMP466 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _TMP31 = ((_lum + 1.39999998E+00)*_TMP466)/(6.00000024E-01 + 2.00000003E-01*_wid0435);
    _weights20097 = (_weights20097 + _TMP31)/3.00000000E+00;
    _uv_ratio0097.y = _uv_ratio0097.y - 6.66666687E-01*_filter0097;
    _TMP32 = abs(_uv_ratio0097.y);
    _TMP53 = pow(_TMP238.x, 4.00000000E+00);
    _TMP54 = pow(_TMP238.y, 4.00000000E+00);
    _TMP55 = pow(_TMP238.z, 4.00000000E+00);
    _TMP56 = pow(_TMP238.w, 4.00000000E+00);
    _TMP58 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _wid0481 = 2.00000000E+00 + 2.00000000E+00*_TMP58;
    _v0481 = _TMP32/_scanline_weight;
    _weights0481 = vec4(_v0481, _v0481, _v0481, _v0481);
    _x0493 = 5.00000000E-01*_wid0481;
    _TMP69 = inversesqrt(_x0493.x);
    _TMP70 = inversesqrt(_x0493.y);
    _TMP71 = inversesqrt(_x0493.z);
    _TMP72 = inversesqrt(_x0493.w);
    _TMP59 = vec4(_TMP69, _TMP70, _TMP71, _TMP72);
    _a0503 = _weights0481*_TMP59;
    _TMP53 = pow(_a0503.x, _wid0481.x);
    _TMP54 = pow(_a0503.y, _wid0481.y);
    _TMP55 = pow(_a0503.z, _wid0481.z);
    _TMP56 = pow(_a0503.w, _wid0481.w);
    _TMP60 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _x0513 = -_TMP60;
    _TMP53 = pow(2.71828198E+00, _x0513.x);
    _TMP54 = pow(2.71828198E+00, _x0513.y);
    _TMP55 = pow(2.71828198E+00, _x0513.z);
    _TMP56 = pow(2.71828198E+00, _x0513.w);
    _TMP512 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _TMP33 = ((_lum + 1.39999998E+00)*_TMP512)/(6.00000024E-01 + 2.00000003E-01*_wid0481);
    _weights0097 = _weights0097 + _TMP33/3.00000000E+00;
    _a0525 = 1.00000000E+00 - _uv_ratio0097.y;
    _TMP34 = abs(_a0525);
    _TMP53 = pow(_TMP294.x, 4.00000000E+00);
    _TMP54 = pow(_TMP294.y, 4.00000000E+00);
    _TMP55 = pow(_TMP294.z, 4.00000000E+00);
    _TMP56 = pow(_TMP294.w, 4.00000000E+00);
    _TMP58 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _wid0527 = 2.00000000E+00 + 2.00000000E+00*_TMP58;
    _v0527 = _TMP34/_scanline_weight;
    _weights0527 = vec4(_v0527, _v0527, _v0527, _v0527);
    _x0539 = 5.00000000E-01*_wid0527;
    _TMP69 = inversesqrt(_x0539.x);
    _TMP70 = inversesqrt(_x0539.y);
    _TMP71 = inversesqrt(_x0539.z);
    _TMP72 = inversesqrt(_x0539.w);
    _TMP59 = vec4(_TMP69, _TMP70, _TMP71, _TMP72);
    _a0549 = _weights0527*_TMP59;
    _TMP53 = pow(_a0549.x, _wid0527.x);
    _TMP54 = pow(_a0549.y, _wid0527.y);
    _TMP55 = pow(_a0549.z, _wid0527.z);
    _TMP56 = pow(_a0549.w, _wid0527.w);
    _TMP60 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _x0559 = -_TMP60;
    _TMP53 = pow(2.71828198E+00, _x0559.x);
    _TMP54 = pow(2.71828198E+00, _x0559.y);
    _TMP55 = pow(2.71828198E+00, _x0559.z);
    _TMP56 = pow(2.71828198E+00, _x0559.w);
    _TMP558 = vec4(_TMP53, _TMP54, _TMP55, _TMP56);
    _TMP35 = ((_lum + 1.39999998E+00)*_TMP558)/(6.00000024E-01 + 2.00000003E-01*_wid0527);
    _weights20097 = _weights20097 + _TMP35/3.00000000E+00;
    _mul_res0097 = (_TMP238*_weights0097 + _TMP294*_weights20097).xyz;
    _mul_res0097 = _mul_res0097*vec3(_TMP144, _TMP144, _TMP144);
    _a0571 = _VOUT1._mod_factor1/2.00000000E+00;
    if (_a0571 < 0.00000000E+00) { // if begin
        _x0573 = -_a0571;
        _TMP48 = floor(_x0573);
        _TMP47 = -_TMP48;
    } else {
        _TMP47 = floor(_a0571);
    } // end if
    _x0577 = _VOUT1._mod_factor1 - 2.00000000E+00*_TMP47;
    _TMP37 = floor(_x0577);
    _a0579 = vec3(1.00000000E+00, 1.00000000E+00 - _DOTMASK, 1.00000000E+00);
    _b0579 = vec3(1.00000000E+00 - _DOTMASK, 1.00000000E+00, 1.00000000E+00 - _DOTMASK);
    _dotMaskWeights0097 = _a0579 + _TMP37*(_b0579 - _a0579);
    _mul_res0097 = _mul_res0097*_dotMaskWeights0097;
    _b0581 = vec3(1.00000000E+00/_monitorgamma, 1.00000000E+00/_monitorgamma, 1.00000000E+00/_monitorgamma);
    _TMP62 = pow(_mul_res0097.x, _b0581.x);
    _TMP63 = pow(_mul_res0097.y, _b0581.y);
    _TMP64 = pow(_mul_res0097.z, _b0581.z);
    _mul_res0097 = vec3(_TMP62, _TMP63, _TMP64);
    _ret_0 = vec4(_mul_res0097.x, _mul_res0097.y, _mul_res0097.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
