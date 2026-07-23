// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalefx/shaders/old -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalefx/shaders/old/scalefx-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//semantic SFX_CLR
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float SFX_CLR :  : _SFX_CLR : -1 : 1
//var float2 VAR.texCoord : $vin.TEXCOORD0 :  : 0 : 0
//var float4 VAR.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VAR.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VAR.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VAR.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VAR.t5 : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float4 VAR.t6 : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
//var float4 VAR.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
};

struct out_vertex {
    vec2 _texCoord;
    vec4 _t1;
    vec4 _t2;
    vec4 _t3;
    vec4 _t4;
    vec4 _t5;
    vec4 _t6;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP7;
float _TMP6;
float _TMP5;
float _TMP4;
float _TMP3;
float _TMP2;
float _TMP1;
float _TMP0;
uniform sampler2D _decal1;
vec4 _crn0073;
vec4 _ort0073;
vec4 _TMP74;
vec4 _a0075;
vec4 _crn0079;
vec4 _ort0079;
vec4 _TMP80;
vec4 _a0081;
vec4 _crn0085;
vec4 _ort0085;
vec4 _TMP86;
vec4 _a0087;
vec4 _crn0091;
vec4 _ort0091;
vec4 _TMP92;
vec4 _a0093;
vec4 _crn0097;
vec4 _ort0097;
vec4 _TMP98;
vec4 _a0099;
vec4 _crn0103;
vec4 _ort0103;
vec4 _TMP104;
vec4 _a0105;
vec4 _crn0109;
vec4 _ort0109;
vec4 _TMP110;
vec4 _a0111;
vec4 _crn0115;
vec4 _ort0115;
vec4 _TMP116;
vec4 _a0117;
vec4 _crn0121;
vec4 _ort0121;
vec4 _TMP122;
vec4 _a0123;
vec4 _res0127;
float _a0129;
float _a0131;
float _a0133;
float _a0135;
vec4 _res0137;
float _a0139;
float _a0141;
float _a0143;
float _a0145;
vec4 _res0147;
float _a0149;
float _a0151;
float _a0153;
float _a0155;
vec4 _res0157;
float _a0159;
float _a0161;
float _a0163;
float _a0165;
bool _TMP166;
vec2 _crn0167;
vec4 _ort0167;
bvec4 _a0169;
bool _TMP170;
vec2 _crn0171;
vec4 _ort0171;
bvec4 _a0173;
bool _TMP174;
vec2 _crn0175;
vec4 _ort0175;
bvec4 _a0177;
bool _TMP178;
vec2 _crn0179;
vec4 _ort0179;
bvec4 _a0181;
vec4 _TMP182;
vec4 _a0183;
uniform float _SFX_CLR;
float _THR;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _A;
    vec4 _B;
    vec4 _C;
    vec4 _D;
    vec4 _E;
    vec4 _F;
    vec4 _G;
    vec4 _H;
    vec4 _I;
    vec4 _J;
    vec4 _K;
    vec4 _L;
    vec4 _M;
    vec4 _N;
    vec4 _O;
    vec4 _P;
    vec4 _Q;
    vec4 _R;
    vec4 _As;
    vec4 _Bs;
    vec4 _Cs;
    vec4 _Ds;
    vec4 _Es;
    vec4 _Fs;
    vec4 _Gs;
    vec4 _Hs;
    vec4 _Is;
    vec4 _jSx;
    vec4 _jSy;
    vec4 _jSz;
    vec4 _jSw;
    bvec4 _jx;
    bvec4 _jy;
    bvec4 _jz;
    bvec4 _jw;
    bvec4 _res1;
    bvec4 _hori;
    bvec4 _vert;
    bvec4 _or;

    _THR = 1.00000000E+00 - _SFX_CLR;
    _A = texture2D(_decal1, gl_TexCoord[1].xw);
    _B = texture2D(_decal1, gl_TexCoord[1].yw);
    _C = texture2D(_decal1, gl_TexCoord[1].zw);
    _D = texture2D(_decal1, gl_TexCoord[2].xw);
    _E = texture2D(_decal1, gl_TexCoord[2].yw);
    _F = texture2D(_decal1, gl_TexCoord[2].zw);
    _G = texture2D(_decal1, gl_TexCoord[3].xw);
    _H = texture2D(_decal1, gl_TexCoord[3].yw);
    _I = texture2D(_decal1, gl_TexCoord[3].zw);
    _J = texture2D(_decal1, gl_TexCoord[4].xw);
    _K = texture2D(_decal1, gl_TexCoord[4].yw);
    _L = texture2D(_decal1, gl_TexCoord[4].zw);
    _M = texture2D(_decal1, gl_TexCoord[5].xy);
    _N = texture2D(_decal1, gl_TexCoord[5].xz);
    _O = texture2D(_decal1, gl_TexCoord[5].xw);
    _P = texture2D(_decal1, gl_TexCoord[6].xy);
    _Q = texture2D(_decal1, gl_TexCoord[6].xz);
    _R = texture2D(_decal1, gl_TexCoord[6].xw);
    _crn0073 = vec4(_M.z, _B.x, _D.z, _D.x);
    _ort0073 = vec4(_A.y, _A.w, _D.y, _M.w);
    _a0075 = 2.00000000E+00*_crn0073 - (_ort0073 + _ort0073.wxyz);
    _TMP74 = max(_a0075, vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _As = vec4(_crn0073.x > _THR ? _TMP74.x : 0.00000000E+00, _crn0073.y > _THR ? _TMP74.y : 0.00000000E+00, _crn0073.z > _THR ? _TMP74.z : 0.00000000E+00, _crn0073.w > _THR ? _TMP74.w : 0.00000000E+00);
    _crn0079 = vec4(_A.z, _C.x, _E.z, _E.x);
    _ort0079 = vec4(_B.y, _B.w, _E.y, _A.w);
    _a0081 = 2.00000000E+00*_crn0079 - (_ort0079 + _ort0079.wxyz);
    _TMP80 = max(_a0081, vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _Bs = vec4(_crn0079.x > _THR ? _TMP80.x : 0.00000000E+00, _crn0079.y > _THR ? _TMP80.y : 0.00000000E+00, _crn0079.z > _THR ? _TMP80.z : 0.00000000E+00, _crn0079.w > _THR ? _TMP80.w : 0.00000000E+00);
    _crn0085 = vec4(_B.z, _P.x, _F.z, _F.x);
    _ort0085 = vec4(_C.y, _C.w, _F.y, _B.w);
    _a0087 = 2.00000000E+00*_crn0085 - (_ort0085 + _ort0085.wxyz);
    _TMP86 = max(_a0087, vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _Cs = vec4(_crn0085.x > _THR ? _TMP86.x : 0.00000000E+00, _crn0085.y > _THR ? _TMP86.y : 0.00000000E+00, _crn0085.z > _THR ? _TMP86.z : 0.00000000E+00, _crn0085.w > _THR ? _TMP86.w : 0.00000000E+00);
    _crn0091 = vec4(_N.z, _E.x, _G.z, _G.x);
    _ort0091 = vec4(_D.y, _D.w, _G.y, _N.w);
    _a0093 = 2.00000000E+00*_crn0091 - (_ort0091 + _ort0091.wxyz);
    _TMP92 = max(_a0093, vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _Ds = vec4(_crn0091.x > _THR ? _TMP92.x : 0.00000000E+00, _crn0091.y > _THR ? _TMP92.y : 0.00000000E+00, _crn0091.z > _THR ? _TMP92.z : 0.00000000E+00, _crn0091.w > _THR ? _TMP92.w : 0.00000000E+00);
    _crn0097 = vec4(_D.z, _F.x, _H.z, _H.x);
    _ort0097 = vec4(_E.y, _E.w, _H.y, _D.w);
    _a0099 = 2.00000000E+00*_crn0097 - (_ort0097 + _ort0097.wxyz);
    _TMP98 = max(_a0099, vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _Es = vec4(_crn0097.x > _THR ? _TMP98.x : 0.00000000E+00, _crn0097.y > _THR ? _TMP98.y : 0.00000000E+00, _crn0097.z > _THR ? _TMP98.z : 0.00000000E+00, _crn0097.w > _THR ? _TMP98.w : 0.00000000E+00);
    _crn0103 = vec4(_E.z, _Q.x, _I.z, _I.x);
    _ort0103 = vec4(_F.y, _F.w, _I.y, _E.w);
    _a0105 = 2.00000000E+00*_crn0103 - (_ort0103 + _ort0103.wxyz);
    _TMP104 = max(_a0105, vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _Fs = vec4(_crn0103.x > _THR ? _TMP104.x : 0.00000000E+00, _crn0103.y > _THR ? _TMP104.y : 0.00000000E+00, _crn0103.z > _THR ? _TMP104.z : 0.00000000E+00, _crn0103.w > _THR ? _TMP104.w : 0.00000000E+00);
    _crn0109 = vec4(_O.z, _H.x, _J.z, _J.x);
    _ort0109 = vec4(_G.y, _G.w, _J.y, _O.w);
    _a0111 = 2.00000000E+00*_crn0109 - (_ort0109 + _ort0109.wxyz);
    _TMP110 = max(_a0111, vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _Gs = vec4(_crn0109.x > _THR ? _TMP110.x : 0.00000000E+00, _crn0109.y > _THR ? _TMP110.y : 0.00000000E+00, _crn0109.z > _THR ? _TMP110.z : 0.00000000E+00, _crn0109.w > _THR ? _TMP110.w : 0.00000000E+00);
    _crn0115 = vec4(_G.z, _I.x, _K.z, _K.x);
    _ort0115 = vec4(_H.y, _H.w, _K.y, _G.w);
    _a0117 = 2.00000000E+00*_crn0115 - (_ort0115 + _ort0115.wxyz);
    _TMP116 = max(_a0117, vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _Hs = vec4(_crn0115.x > _THR ? _TMP116.x : 0.00000000E+00, _crn0115.y > _THR ? _TMP116.y : 0.00000000E+00, _crn0115.z > _THR ? _TMP116.z : 0.00000000E+00, _crn0115.w > _THR ? _TMP116.w : 0.00000000E+00);
    _crn0121 = vec4(_H.z, _R.x, _L.z, _L.x);
    _ort0121 = vec4(_I.y, _I.w, _L.y, _H.w);
    _a0123 = 2.00000000E+00*_crn0121 - (_ort0121 + _ort0121.wxyz);
    _TMP122 = max(_a0123, vec4( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _Is = vec4(_crn0121.x > _THR ? _TMP122.x : 0.00000000E+00, _crn0121.y > _THR ? _TMP122.y : 0.00000000E+00, _crn0121.z > _THR ? _TMP122.z : 0.00000000E+00, _crn0121.w > _THR ? _TMP122.w : 0.00000000E+00);
    _jSx = vec4(_As.z, _Bs.w, _Es.x, _Ds.y);
    _a0129 = 2.00000000E+00*_As.z - (_As.y + _As.w);
    _res0127.x = max(_a0129, 0.00000000E+00);
    _a0131 = 2.00000000E+00*_Bs.w - (_Bs.z + _Bs.x);
    _res0127.y = max(_a0131, 0.00000000E+00);
    _a0133 = 2.00000000E+00*_Es.x - (_Es.w + _Es.y);
    _res0127.z = max(_a0133, 0.00000000E+00);
    _a0135 = 2.00000000E+00*_Ds.y - (_Ds.x + _Ds.z);
    _res0127.w = max(_a0135, 0.00000000E+00);
    _jSy = vec4(_Bs.z, _Cs.w, _Fs.x, _Es.y);
    _a0139 = 2.00000000E+00*_Bs.z - (_Bs.y + _Bs.w);
    _res0137.x = max(_a0139, 0.00000000E+00);
    _a0141 = 2.00000000E+00*_Cs.w - (_Cs.z + _Cs.x);
    _res0137.y = max(_a0141, 0.00000000E+00);
    _a0143 = 2.00000000E+00*_Fs.x - (_Fs.w + _Fs.y);
    _res0137.z = max(_a0143, 0.00000000E+00);
    _a0145 = 2.00000000E+00*_Es.y - (_Es.x + _Es.z);
    _res0137.w = max(_a0145, 0.00000000E+00);
    _jSz = vec4(_Es.z, _Fs.w, _Is.x, _Hs.y);
    _a0149 = 2.00000000E+00*_Es.z - (_Es.y + _Es.w);
    _res0147.x = max(_a0149, 0.00000000E+00);
    _a0151 = 2.00000000E+00*_Fs.w - (_Fs.z + _Fs.x);
    _res0147.y = max(_a0151, 0.00000000E+00);
    _a0153 = 2.00000000E+00*_Is.x - (_Is.w + _Is.y);
    _res0147.z = max(_a0153, 0.00000000E+00);
    _a0155 = 2.00000000E+00*_Hs.y - (_Hs.x + _Hs.z);
    _res0147.w = max(_a0155, 0.00000000E+00);
    _jSw = vec4(_Ds.z, _Es.w, _Hs.x, _Gs.y);
    _a0159 = 2.00000000E+00*_Ds.z - (_Ds.y + _Ds.w);
    _res0157.x = max(_a0159, 0.00000000E+00);
    _a0161 = 2.00000000E+00*_Es.w - (_Es.z + _Es.x);
    _res0157.y = max(_a0161, 0.00000000E+00);
    _a0163 = 2.00000000E+00*_Hs.x - (_Hs.w + _Hs.y);
    _res0157.z = max(_a0163, 0.00000000E+00);
    _a0165 = 2.00000000E+00*_Gs.y - (_Gs.x + _Gs.z);
    _res0157.w = max(_a0165, 0.00000000E+00);
    _jx = bvec4(_res0127.x != 0.00000000E+00 && (_res0127 + _res0127.zwxy).x > (_res0127.yzwx + _res0127.wxyz).x, _res0127.y != 0.00000000E+00 && (_res0127 + _res0127.zwxy).y > (_res0127.yzwx + _res0127.wxyz).y, _res0127.z != 0.00000000E+00 && (_res0127 + _res0127.zwxy).z > (_res0127.yzwx + _res0127.wxyz).z, _res0127.w != 0.00000000E+00 && (_res0127 + _res0127.zwxy).w > (_res0127.yzwx + _res0127.wxyz).w);
    _jy = bvec4(_res0137.x != 0.00000000E+00 && (_res0137 + _res0137.zwxy).x > (_res0137.yzwx + _res0137.wxyz).x, _res0137.y != 0.00000000E+00 && (_res0137 + _res0137.zwxy).y > (_res0137.yzwx + _res0137.wxyz).y, _res0137.z != 0.00000000E+00 && (_res0137 + _res0137.zwxy).z > (_res0137.yzwx + _res0137.wxyz).z, _res0137.w != 0.00000000E+00 && (_res0137 + _res0137.zwxy).w > (_res0137.yzwx + _res0137.wxyz).w);
    _jz = bvec4(_res0147.x != 0.00000000E+00 && (_res0147 + _res0147.zwxy).x > (_res0147.yzwx + _res0147.wxyz).x, _res0147.y != 0.00000000E+00 && (_res0147 + _res0147.zwxy).y > (_res0147.yzwx + _res0147.wxyz).y, _res0147.z != 0.00000000E+00 && (_res0147 + _res0147.zwxy).z > (_res0147.yzwx + _res0147.wxyz).z, _res0147.w != 0.00000000E+00 && (_res0147 + _res0147.zwxy).w > (_res0147.yzwx + _res0147.wxyz).w);
    _jw = bvec4(_res0157.x != 0.00000000E+00 && (_res0157 + _res0157.zwxy).x > (_res0157.yzwx + _res0157.wxyz).x, _res0157.y != 0.00000000E+00 && (_res0157 + _res0157.zwxy).y > (_res0157.yzwx + _res0157.wxyz).y, _res0157.z != 0.00000000E+00 && (_res0157 + _res0157.zwxy).z > (_res0157.yzwx + _res0157.wxyz).z, _res0157.w != 0.00000000E+00 && (_res0157 + _res0157.zwxy).w > (_res0157.yzwx + _res0157.wxyz).w);
    _res1.x = _jx.z || !(_jx.y || _jx.w) && _jSx.z != 0.00000000E+00 && (_jx.x || _jSx.x + _jSx.z > _jSx.y + _jSx.w);
    _res1.y = _jy.w || !(_jy.z || _jy.x) && _jSy.w != 0.00000000E+00 && (_jy.y || _jSy.y + _jSy.w > _jSy.x + _jSy.z);
    _res1.z = _jz.x || !(_jz.w || _jz.y) && _jSz.x != 0.00000000E+00 && (_jz.z || _jSz.x + _jSz.z > _jSz.y + _jSz.w);
    _res1.w = _jw.y || !(_jw.x || _jw.z) && _jSw.y != 0.00000000E+00 && (_jw.w || _jSw.y + _jSw.w > _jSw.x + _jSw.z);
    _res1 = bvec4(_res1.x && (_jx.z || !(_res1.w && _res1.y)), _res1.y && (_jy.w || !(_res1.x && _res1.z)), _res1.z && (_jz.x || !(_res1.y && _res1.w)), _res1.w && (_jw.y || !(_res1.z && _res1.x)));
    _crn0167 = vec2(_D.z, _E.x);
    _ort0167 = vec4(_A.w, _E.y, _D.w, _D.y);
    _a0169 = bvec4(_crn0167.x <= _THR || _crn0167.x <= _ort0167.x || _crn0167.x <= _ort0167.w, _crn0167.y <= _THR || _crn0167.y <= _ort0167.y || _crn0167.y <= _ort0167.x, _crn0167.x <= _THR || _crn0167.x <= _ort0167.z || _crn0167.x <= _ort0167.y, _crn0167.y <= _THR || _crn0167.y <= _ort0167.w || _crn0167.y <= _ort0167.z);
    _TMP166 = _a0169.x && _a0169.y && _a0169.z && _a0169.w;
    _crn0171 = vec2(_E.z, _F.x);
    _ort0171 = vec4(_B.w, _F.y, _E.w, _E.y);
    _a0173 = bvec4(_crn0171.x <= _THR || _crn0171.x <= _ort0171.x || _crn0171.x <= _ort0171.w, _crn0171.y <= _THR || _crn0171.y <= _ort0171.y || _crn0171.y <= _ort0171.x, _crn0171.x <= _THR || _crn0171.x <= _ort0171.z || _crn0171.x <= _ort0171.y, _crn0171.y <= _THR || _crn0171.y <= _ort0171.w || _crn0171.y <= _ort0171.z);
    _TMP170 = _a0173.x && _a0173.y && _a0173.z && _a0173.w;
    _crn0175 = vec2(_H.z, _I.x);
    _ort0175 = vec4(_E.w, _I.y, _H.w, _H.y);
    _a0177 = bvec4(_crn0175.x <= _THR || _crn0175.x <= _ort0175.x || _crn0175.x <= _ort0175.w, _crn0175.y <= _THR || _crn0175.y <= _ort0175.y || _crn0175.y <= _ort0175.x, _crn0175.x <= _THR || _crn0175.x <= _ort0175.z || _crn0175.x <= _ort0175.y, _crn0175.y <= _THR || _crn0175.y <= _ort0175.w || _crn0175.y <= _ort0175.z);
    _TMP174 = _a0177.x && _a0177.y && _a0177.z && _a0177.w;
    _crn0179 = vec2(_G.z, _H.x);
    _ort0179 = vec4(_D.w, _H.y, _G.w, _G.y);
    _a0181 = bvec4(_crn0179.x <= _THR || _crn0179.x <= _ort0179.x || _crn0179.x <= _ort0179.w, _crn0179.y <= _THR || _crn0179.y <= _ort0179.y || _crn0179.y <= _ort0179.x, _crn0179.x <= _THR || _crn0179.x <= _ort0179.z || _crn0179.x <= _ort0179.y, _crn0179.y <= _THR || _crn0179.y <= _ort0179.w || _crn0179.y <= _ort0179.z);
    _TMP178 = _a0181.x && _a0181.y && _a0181.z && _a0181.w;
    _a0183 = vec4(_E.y, _E.w, _H.y, _D.w);
    _TMP182 = max(_a0183, vec4(_THR, _THR, _THR, _THR));
    _TMP0 = max(_D.w, _A.w);
    _TMP1 = max(_E.w, _B.w);
    _TMP2 = max(_E.w, _H.w);
    _TMP3 = max(_D.w, _G.w);
    _hori = bvec4(_TMP182.x < _TMP0 && _TMP166, _TMP182.x < _TMP1 && _TMP170, _TMP182.z < _TMP2 && _TMP174, _TMP182.z < _TMP3 && _TMP178);
    _TMP4 = max(_E.y, _D.y);
    _TMP5 = max(_E.y, _F.y);
    _TMP6 = max(_H.y, _I.y);
    _TMP7 = max(_H.y, _G.y);
    _vert = bvec4(_TMP182.w < _TMP4 && _TMP166, _TMP182.y < _TMP5 && _TMP170, _TMP182.y < _TMP6 && _TMP174, _TMP182.w < _TMP7 && _TMP178);
    _or = bvec4(_A.w < _D.y, _B.w <= _F.y, _H.w < _I.y, _G.w <= _G.y);
    _ret_0 = (vec4(float(_res1.x), float(_res1.y), float(_res1.z), float(_res1.w)) + 2.00000000E+00*vec4(float(_hori.x), float(_hori.y), float(_hori.z), float(_hori.w)) + 4.00000000E+00*vec4(float(_vert.x), float(_vert.y), float(_vert.z), float(_vert.w)) + 8.00000000E+00*vec4(float(_or.x), float(_or.y), float(_or.z), float(_or.w)))/1.50000000E+01;
    gl_FragColor = _ret_0;
    return;
} // main end
