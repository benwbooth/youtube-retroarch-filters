// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-interlaced-halation -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-interlaced-halation/crt-interlaced-halation-pass2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.ORIG
//semantic main_fragment.IN
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 ORIG.tex_coord : $vin. :  : 2 : 0
//var float2 ORIG.video_size :  : _ORIG1._video_size : 2 : 1
//var float2 ORIG.texture_size :  : _ORIG1._texture_size : 2 : 1
//var float2 ORIG.output_size :  :  : 2 : 0
//var sampler2D ORIG.texture :  : _ORIG : 2 : 1
//var float2 IN.video_size :  : _IN1._video_size1 : 3 : 1
//var float2 IN.texture_size :  : _IN1._texture_size1 : 3 : 1
//var float2 IN.output_size :  :  : 3 : 0
//var float IN.frame_count :  : _IN1._frame_count : 3 : 1
//var float IN.frame_direction :  :  : 3 : 0
//var float IN.frame_rotation :  :  : 3 : 0
//var float4 VAR.color : $vin.COLOR :  : 0 : 0
//var float2 VAR.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VAR.one : $vin.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 0 : 1
//var float VAR.mod_factor : $vin. :  : 0 : 0
//var float2 VAR.ilfac : $vin.gl_TexCoord[1].xy : gl_TexCoord[1].xy : 0 : 1
//var float3 VAR.stretch : $vin.gl_TexCoord[2].xyz : gl_TexCoord[2].xyz : 0 : 1
//var float2 VAR.sinangle : $vin.gl_TexCoord[3].xy : gl_TexCoord[3].xy : 0 : 1
//var float2 VAR.cosangle : $vin.gl_TexCoord[4].xy : gl_TexCoord[4].xy : 0 : 1
//var float2 ORIG.tex_coord : $vin. :  : 2 : 0
//var float2 ORIG.video_size :  : _ORIG1._video_size : 2 : 1
//var float2 ORIG.texture_size :  : _ORIG1._texture_size : 2 : 1
//var float2 ORIG.output_size :  :  : 2 : 0
//var sampler2D ORIG.texture :  : _ORIG : 2 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct orig {
    vec2 _tex_coord;
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    sampler2D _texture;
};

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec4 _color1;
    vec2 _texCoord;
    vec2 _one;
    float _mod_factor;
    vec2 _ilfac;
    vec3 _stretch;
    vec2 _sinangle2;
    vec2 _cosangle2;
};

vec4 _ret_0;
float _TMP58;
float _TMP57;
float _TMP56;
float _TMP44;
float _TMP43;
float _TMP42;
float _TMP41;
vec3 _TMP29;
vec4 _TMP28;
float _TMP52;
float _TMP51;
float _TMP50;
float _TMP49;
vec4 _TMP54;
vec4 _TMP53;
vec4 _TMP26;
vec4 _TMP24;
vec4 _TMP22;
vec4 _TMP20;
vec4 _TMP25;
vec4 _TMP23;
vec4 _TMP21;
vec4 _TMP19;
vec4 _TMP17;
vec4 _TMP15;
vec4 _TMP13;
vec4 _TMP11;
vec4 _TMP16;
vec4 _TMP14;
vec4 _TMP12;
vec4 _TMP10;
float _TMP9;
vec4 _TMP8;
vec4 _TMP7;
float _TMP48;
float _TMP47;
float _TMP46;
float _TMP45;
vec4 _TMP6;
vec2 _TMP5;
float _TMP4;
float _TMP40;
float _TMP3;
float _TMP39;
vec2 _TMP2;
vec2 _TMP1;
vec2 _TMP0;
float _TMP38;
float _TMP37;
float _TMP36;
float _TMP62;
float _TMP35;
float _TMP34;
float _TMP33;
float _TMP32;
float _TMP61;
float _TMP60;
float _TMP59;
out_vertex _VAR1;
uniform sampler2D _decal1;
uniform orig _ORIG1;
uniform input _IN1;
float _c0071;
vec2 _point0071;
vec2 _tang0071;
vec2 _poc0071;
float _A0071;
float _B0071;
float _C0071;
float _a0071;
vec2 _uv0071;
float _r0071;
float _A0073;
float _B0073;
float _C0073;
float _a0079;
float _a0089;
float _negate0093;
float _x0093;
float _ret0093;
float _a0097;
float _a0101;
float _a0105;
vec2 _b0107;
float _TMP116;
float _x0117;
float _c0123;
float _a0125;
vec4 _TMP136;
vec4 _x0151;
vec2 _c0163;
vec2 _c0187;
vec2 _c0199;
vec4 _r0211;
vec4 _TMP212;
vec2 _c0219;
vec2 _c0231;
vec2 _c0243;
vec2 _c0255;
vec4 _r0267;
vec4 _TMP268;
vec4 _wid0275;
vec4 _weights0275;
vec4 _TMP276;
vec4 _x0277;
vec4 _wid0289;
vec4 _weights0289;
float _distance0289;
vec4 _TMP290;
vec4 _x0291;
uniform sampler2D _ORIG;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _cd;
    vec2 _xy2;
    vec2 _cd2;
    float _dist;
    vec2 _xy21;
    vec2 _ilfloat;
    vec2 _ratio_scale;
    vec2 _uv_ratio;
    vec4 _coeffs;
    vec4 _weights1;
    vec4 _weights2;
    vec3 _mul_res;

    _cd = gl_TexCoord[0].xy*(_ORIG1._texture_size/_ORIG1._video_size);
    _cd = ((_cd - vec2( 5.00000000E-01, 5.00000000E-01))*vec2( 1.00000000E+00, 7.50000000E-01))*gl_TexCoord[2].xyz.z + gl_TexCoord[2].xyz.xy;
    _TMP59 = dot(_cd, _cd);
    _A0073 = _TMP59 + 4.00000000E+00;
    _TMP60 = dot(_cd, gl_TexCoord[3].xy);
    _B0073 = 2.00000000E+00*(2.00000000E+00*(_TMP60 - 2.00000000E+00*gl_TexCoord[4].xy.x*gl_TexCoord[4].xy.y) - 4.00000000E+00);
    _C0073 = 4.00000000E+00 + 8.00000000E+00*gl_TexCoord[4].xy.x*gl_TexCoord[4].xy.y;
    _a0079 = _B0073*_B0073 - 4.00000000E+00*_A0073*_C0073;
    _TMP39 = inversesqrt(_a0079);
    _TMP61 = 1.00000000E+00/_TMP39;
    _c0071 = (-_B0073 - _TMP61)/(2.00000000E+00*_A0073);
    _point0071 = vec2(_c0071, _c0071)*_cd;
    _point0071 = _point0071 - vec2( -2.00000000E+00, -2.00000000E+00)*gl_TexCoord[3].xy;
    _point0071 = _point0071/vec2( 2.00000000E+00, 2.00000000E+00);
    _tang0071 = gl_TexCoord[3].xy/gl_TexCoord[4].xy;
    _poc0071 = _point0071/gl_TexCoord[4].xy;
    _TMP32 = dot(_tang0071, _tang0071);
    _A0071 = _TMP32 + 1.00000000E+00;
    _TMP33 = dot(_poc0071, _tang0071);
    _B0071 = -2.00000000E+00*_TMP33;
    _TMP34 = dot(_poc0071, _poc0071);
    _C0071 = _TMP34 - 1.00000000E+00;
    _a0089 = _B0071*_B0071 - 4.00000000E+00*_A0071*_C0071;
    _TMP39 = inversesqrt(_a0089);
    _TMP35 = 1.00000000E+00/_TMP39;
    _a0071 = (-_B0071 + _TMP35)/(2.00000000E+00*_A0071);
    _uv0071 = (_point0071 - _a0071*gl_TexCoord[3].xy)/gl_TexCoord[4].xy;
    _negate0093 = float((_a0071 < 0.00000000E+00));
    _x0093 = abs(_a0071);
    _ret0093 = -1.87292993E-02*_x0093;
    _ret0093 = _ret0093 + 7.42610022E-02;
    _ret0093 = _ret0093*_x0093;
    _ret0093 = _ret0093 - 2.12114394E-01;
    _ret0093 = _ret0093*_x0093;
    _ret0093 = _ret0093 + 1.57072902E+00;
    _a0097 = 1.00000000E+00 - _x0093;
    _TMP39 = inversesqrt(_a0097);
    _TMP62 = 1.00000000E+00/_TMP39;
    _ret0093 = _ret0093*_TMP62;
    _ret0093 = _ret0093 - 2.00000000E+00*_negate0093*_ret0093;
    _TMP36 = _negate0093*3.14159298E+00 + _ret0093;
    _a0101 = 2.00000000E+00*_TMP36;
    _TMP37 = abs(_a0101);
    _r0071 = max(_TMP37, 9.99999975E-06);
    _a0105 = _r0071/2.00000000E+00;
    _TMP38 = sin(_a0105);
    _TMP0 = (_uv0071*_r0071)/_TMP38;
    _xy2 = ((_TMP0/vec2( 1.00000000E+00, 7.50000000E-01) + vec2( 5.00000000E-01, 5.00000000E-01))*_ORIG1._video_size)/_ORIG1._texture_size;
    _cd2 = _xy2*(_ORIG1._texture_size/_ORIG1._video_size);
    _cd2 = (_cd2 - vec2( 5.00000000E-01, 5.00000000E-01)) + vec2( 5.00000000E-01, 5.00000000E-01);
    _b0107 = vec2( 1.00000000E+00, 1.00000000E+00) - _cd2;
    _TMP1 = min(_cd2, _b0107);
    _cd2 = _TMP1*vec2( 1.00000000E+00, 7.50000000E-01);
    _TMP2 = min(_cd2, vec2( 9.99999978E-03, 9.99999978E-03));
    _cd2 = vec2( 9.99999978E-03, 9.99999978E-03) - _TMP2;
    _TMP3 = dot(_cd2, _cd2);
    _TMP39 = inversesqrt(_TMP3);
    _dist = 1.00000000E+00/_TMP39;
    _x0117 = (9.99999978E-03 - _dist)*8.00000000E+02;
    _TMP40 = min(1.00000000E+00, _x0117);
    _TMP116 = max(0.00000000E+00, _TMP40);
    _xy21 = ((((_xy2*_ORIG1._texture_size)/_ORIG1._video_size - vec2( 5.00000000E-01, 5.00000000E-01)) + vec2( 5.00000000E-01, 5.00000000E-01))*_IN1._video_size1)/_IN1._texture_size1;
    if (gl_TexCoord[1].xy.y > 1.50000000E+00) { // if begin
        _a0125 = _IN1._frame_count/2.00000000E+00;
        _TMP41 = abs(_a0125);
        _TMP42 = fract(_TMP41);
        _TMP43 = abs(2.00000000E+00);
        _c0123 = _TMP42*_TMP43;
        if (_IN1._frame_count < 0.00000000E+00) { // if begin
            _TMP44 = -_c0123;
        } else {
            _TMP44 = _c0123;
        } // end if
        _TMP4 = _TMP44;
    } else {
        _TMP4 = 0.00000000E+00;
    } // end if
    _ilfloat = vec2(0.00000000E+00, _TMP4);
    _ratio_scale = ((_xy2*_IN1._texture_size1 - vec2( 5.00000000E-01, 5.00000000E-01)) + _ilfloat)/gl_TexCoord[1].xy;
    _uv_ratio = fract(_ratio_scale);
    _TMP5 = floor(_ratio_scale);
    _xy2 = ((_TMP5*gl_TexCoord[1].xy + vec2( 5.00000000E-01, 5.00000000E-01)) - _ilfloat)/_IN1._texture_size1;
    _coeffs = 3.14159274E+00*vec4(1.00000000E+00 + _uv_ratio.x, _uv_ratio.x, 1.00000000E+00 - _uv_ratio.x, 2.00000000E+00 - _uv_ratio.x);
    _TMP6 = abs(_coeffs);
    _TMP136 = max(_TMP6, vec4( 9.99999975E-06, 9.99999975E-06, 9.99999975E-06, 9.99999975E-06));
    _TMP45 = sin(_TMP136.x);
    _TMP46 = sin(_TMP136.y);
    _TMP47 = sin(_TMP136.z);
    _TMP48 = sin(_TMP136.w);
    _TMP7 = vec4(_TMP45, _TMP46, _TMP47, _TMP48);
    _x0151 = _TMP136/2.00000000E+00;
    _TMP45 = sin(_x0151.x);
    _TMP46 = sin(_x0151.y);
    _TMP47 = sin(_x0151.z);
    _TMP48 = sin(_x0151.w);
    _TMP8 = vec4(_TMP45, _TMP46, _TMP47, _TMP48);
    _coeffs = ((2.00000000E+00*_TMP7)*_TMP8)/(_TMP136*_TMP136);
    _TMP9 = dot(_coeffs, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _coeffs = _coeffs/_TMP9;
    _c0163 = _xy2 + vec2(-gl_TexCoord[0].xy.x, 0.00000000E+00);
    _TMP10 = texture2D(_ORIG, _c0163);
    _TMP49 = pow(_TMP10.x, 2.40000010E+00);
    _TMP50 = pow(_TMP10.y, 2.40000010E+00);
    _TMP51 = pow(_TMP10.z, 2.40000010E+00);
    _TMP52 = pow(_TMP10.w, 2.40000010E+00);
    _TMP11 = vec4(_TMP49, _TMP50, _TMP51, _TMP52);
    _TMP12 = texture2D(_ORIG, _xy2);
    _TMP49 = pow(_TMP12.x, 2.40000010E+00);
    _TMP50 = pow(_TMP12.y, 2.40000010E+00);
    _TMP51 = pow(_TMP12.z, 2.40000010E+00);
    _TMP52 = pow(_TMP12.w, 2.40000010E+00);
    _TMP13 = vec4(_TMP49, _TMP50, _TMP51, _TMP52);
    _c0187 = _xy2 + vec2(gl_TexCoord[0].xy.x, 0.00000000E+00);
    _TMP14 = texture2D(_ORIG, _c0187);
    _TMP49 = pow(_TMP14.x, 2.40000010E+00);
    _TMP50 = pow(_TMP14.y, 2.40000010E+00);
    _TMP51 = pow(_TMP14.z, 2.40000010E+00);
    _TMP52 = pow(_TMP14.w, 2.40000010E+00);
    _TMP15 = vec4(_TMP49, _TMP50, _TMP51, _TMP52);
    _c0199 = _xy2 + vec2(2.00000000E+00*gl_TexCoord[0].xy.x, 0.00000000E+00);
    _TMP16 = texture2D(_ORIG, _c0199);
    _TMP49 = pow(_TMP16.x, 2.40000010E+00);
    _TMP50 = pow(_TMP16.y, 2.40000010E+00);
    _TMP51 = pow(_TMP16.z, 2.40000010E+00);
    _TMP52 = pow(_TMP16.w, 2.40000010E+00);
    _TMP17 = vec4(_TMP49, _TMP50, _TMP51, _TMP52);
    _r0211 = _coeffs.x*_TMP11;
    _r0211 = _r0211 + _coeffs.y*_TMP13;
    _r0211 = _r0211 + _coeffs.z*_TMP15;
    _r0211 = _r0211 + _coeffs.w*_TMP17;
    _TMP53 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _r0211);
    _TMP212 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP53);
    _c0219 = _xy2 + vec2(-gl_TexCoord[0].xy.x, gl_TexCoord[0].xy.y);
    _TMP19 = texture2D(_ORIG, _c0219);
    _TMP49 = pow(_TMP19.x, 2.40000010E+00);
    _TMP50 = pow(_TMP19.y, 2.40000010E+00);
    _TMP51 = pow(_TMP19.z, 2.40000010E+00);
    _TMP52 = pow(_TMP19.w, 2.40000010E+00);
    _TMP20 = vec4(_TMP49, _TMP50, _TMP51, _TMP52);
    _c0231 = _xy2 + vec2(0.00000000E+00, gl_TexCoord[0].xy.y);
    _TMP21 = texture2D(_ORIG, _c0231);
    _TMP49 = pow(_TMP21.x, 2.40000010E+00);
    _TMP50 = pow(_TMP21.y, 2.40000010E+00);
    _TMP51 = pow(_TMP21.z, 2.40000010E+00);
    _TMP52 = pow(_TMP21.w, 2.40000010E+00);
    _TMP22 = vec4(_TMP49, _TMP50, _TMP51, _TMP52);
    _c0243 = _xy2 + gl_TexCoord[0].xy;
    _TMP23 = texture2D(_ORIG, _c0243);
    _TMP49 = pow(_TMP23.x, 2.40000010E+00);
    _TMP50 = pow(_TMP23.y, 2.40000010E+00);
    _TMP51 = pow(_TMP23.z, 2.40000010E+00);
    _TMP52 = pow(_TMP23.w, 2.40000010E+00);
    _TMP24 = vec4(_TMP49, _TMP50, _TMP51, _TMP52);
    _c0255 = _xy2 + vec2(2.00000000E+00*gl_TexCoord[0].xy.x, gl_TexCoord[0].xy.y);
    _TMP25 = texture2D(_ORIG, _c0255);
    _TMP49 = pow(_TMP25.x, 2.40000010E+00);
    _TMP50 = pow(_TMP25.y, 2.40000010E+00);
    _TMP51 = pow(_TMP25.z, 2.40000010E+00);
    _TMP52 = pow(_TMP25.w, 2.40000010E+00);
    _TMP26 = vec4(_TMP49, _TMP50, _TMP51, _TMP52);
    _r0267 = _coeffs.x*_TMP20;
    _r0267 = _r0267 + _coeffs.y*_TMP22;
    _r0267 = _r0267 + _coeffs.z*_TMP24;
    _r0267 = _r0267 + _coeffs.w*_TMP26;
    _TMP53 = min(vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _r0267);
    _TMP268 = max(vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP53);
    _TMP54 = _TMP212*_TMP212*_TMP212;
    _wid0275 = 3.00000012E-01 + 1.00000001E-01*_TMP54;
    _weights0275 = _uv_ratio.y/_wid0275;
    _x0277 = -_weights0275*_weights0275;
    _TMP49 = pow(2.71828198E+00, _x0277.x);
    _TMP50 = pow(2.71828198E+00, _x0277.y);
    _TMP51 = pow(2.71828198E+00, _x0277.z);
    _TMP52 = pow(2.71828198E+00, _x0277.w);
    _TMP276 = vec4(_TMP49, _TMP50, _TMP51, _TMP52);
    _weights1 = (4.00000006E-01*_TMP276)/_wid0275;
    _distance0289 = 1.00000000E+00 - _uv_ratio.y;
    _TMP54 = _TMP268*_TMP268*_TMP268;
    _wid0289 = 3.00000012E-01 + 1.00000001E-01*_TMP54;
    _weights0289 = _distance0289/_wid0289;
    _x0291 = -_weights0289*_weights0289;
    _TMP49 = pow(2.71828198E+00, _x0291.x);
    _TMP50 = pow(2.71828198E+00, _x0291.y);
    _TMP51 = pow(2.71828198E+00, _x0291.z);
    _TMP52 = pow(2.71828198E+00, _x0291.w);
    _TMP290 = vec4(_TMP49, _TMP50, _TMP51, _TMP52);
    _weights2 = (4.00000006E-01*_TMP290)/_wid0289;
    _mul_res = (_TMP212*_weights1 + _TMP268*_weights2).xyz;
    _TMP28 = texture2D(_decal1, _xy21);
    _TMP56 = pow(_TMP28.x, 2.20000005E+00);
    _TMP57 = pow(_TMP28.y, 2.20000005E+00);
    _TMP58 = pow(_TMP28.z, 2.20000005E+00);
    _TMP29 = vec3(_TMP56, _TMP57, _TMP58);
    _mul_res = _mul_res + _TMP29*1.00000001E-01;
    _mul_res = _mul_res*vec3(_TMP116, _TMP116, _TMP116);
    _TMP56 = pow(_mul_res.x, 4.54545438E-01);
    _TMP57 = pow(_mul_res.y, 4.54545438E-01);
    _TMP58 = pow(_mul_res.z, 4.54545438E-01);
    _mul_res = vec3(_TMP56, _TMP57, _TMP58);
    _ret_0 = vec4(_mul_res.x, _mul_res.y, _mul_res.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
