// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalefx/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalefx/shaders/scalefx-pass2.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//semantic main_fragment.PASSPREV2
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 PASSPREV2.texture_size : $vin. :  : 3 : 0
//var float2 PASSPREV2.tex_coord : $vin. :  : 3 : 0
//var sampler2D PASSPREV2.texture :  : _PASSPREV2 : 3 : 1
//var float2 VAR.texCoord : $vin.TEXCOORD0 :  : 0 : 0
//var float4 VAR.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VAR.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VAR.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VAR.Color : $vin.COLOR :  : 0 : 0
//var float2 PASSPREV2.texture_size : $vin. :  : 3 : 0
//var float2 PASSPREV2.tex_coord : $vin. :  : 3 : 0
//var sampler2D PASSPREV2.texture :  : _PASSPREV2 : 3 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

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
    vec4 _t1;
    vec4 _t2;
    vec4 _t3;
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
float _TMP13;
float _TMP10;
float _TMP12;
float _TMP11;
float _TMP9;
float _TMP8;
uniform sampler2D _decal1;
uniform prev _PASSPREV21;
vec2 _a0061;
vec2 _b0061;
vec2 _crn0061;
vec2 _a0075;
vec2 _b0075;
vec2 _crn0075;
vec2 _a0089;
vec2 _b0089;
vec2 _crn0089;
vec2 _a0103;
vec2 _b0103;
vec2 _crn0103;
uniform sampler2D _PASSPREV2;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _A;
    vec4 _B;
    vec4 _D;
    vec4 _E;
    vec4 _F;
    vec4 _G;
    vec4 _H;
    vec4 _I;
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
    vec4 _jDx;
    vec4 _jSy;
    vec4 _jDy;
    vec4 _jSz;
    vec4 _jDz;
    vec4 _jSw;
    vec4 _jDw;
    bvec4 _jx;
    bvec4 _jy;
    bvec4 _jz;
    bvec4 _jw;
    bvec4 _res;
    bvec4 _clr;
    vec4 _h;
    vec4 _v;
    bvec4 _or;
    bvec4 _hori;
    bvec4 _vert;

    _A = texture2D(_PASSPREV2, gl_TexCoord[1].xw);
    _B = texture2D(_PASSPREV2, gl_TexCoord[1].yw);
    _D = texture2D(_PASSPREV2, gl_TexCoord[2].xw);
    _E = texture2D(_PASSPREV2, gl_TexCoord[2].yw);
    _F = texture2D(_PASSPREV2, gl_TexCoord[2].zw);
    _G = texture2D(_PASSPREV2, gl_TexCoord[3].xw);
    _H = texture2D(_PASSPREV2, gl_TexCoord[3].yw);
    _I = texture2D(_PASSPREV2, gl_TexCoord[3].zw);
    _As = texture2D(_decal1, gl_TexCoord[1].xw);
    _Bs = texture2D(_decal1, gl_TexCoord[1].yw);
    _Cs = texture2D(_decal1, gl_TexCoord[1].zw);
    _Ds = texture2D(_decal1, gl_TexCoord[2].xw);
    _Es = texture2D(_decal1, gl_TexCoord[2].yw);
    _Fs = texture2D(_decal1, gl_TexCoord[2].zw);
    _Gs = texture2D(_decal1, gl_TexCoord[3].xw);
    _Hs = texture2D(_decal1, gl_TexCoord[3].yw);
    _Is = texture2D(_decal1, gl_TexCoord[3].zw);
    _jSx = vec4(_As.z, _Bs.w, _Es.x, _Ds.y);
    _jDx = 2.00000000E+00*vec4(_As.z, _Bs.w, _Es.x, _Ds.y) - (vec4(_As.y, _Bs.z, _Es.w, _Ds.x) + vec4(_As.w, _Bs.x, _Es.y, _Ds.z));
    _jSy = vec4(_Bs.z, _Cs.w, _Fs.x, _Es.y);
    _jDy = 2.00000000E+00*vec4(_Bs.z, _Cs.w, _Fs.x, _Es.y) - (vec4(_Bs.y, _Cs.z, _Fs.w, _Es.x) + vec4(_Bs.w, _Cs.x, _Fs.y, _Es.z));
    _jSz = vec4(_Es.z, _Fs.w, _Is.x, _Hs.y);
    _jDz = 2.00000000E+00*vec4(_Es.z, _Fs.w, _Is.x, _Hs.y) - (vec4(_Es.y, _Fs.z, _Is.w, _Hs.x) + vec4(_Es.w, _Fs.x, _Is.y, _Hs.z));
    _jSw = vec4(_Ds.z, _Es.w, _Hs.x, _Gs.y);
    _jDw = 2.00000000E+00*vec4(_Ds.z, _Es.w, _Hs.x, _Gs.y) - (vec4(_Ds.y, _Es.z, _Hs.w, _Gs.x) + vec4(_Ds.w, _Es.x, _Hs.y, _Gs.z));
    _jx = bvec4(_jDx.x > 0.00000000E+00 && (_jDx.y <= 0.00000000E+00 && _jDx.w <= 0.00000000E+00 || (_jDx + _jDx.zwxy).x > (_jDx.yzwx + _jDx.wxyz).x), _jDx.y > 0.00000000E+00 && (_jDx.z <= 0.00000000E+00 && _jDx.x <= 0.00000000E+00 || (_jDx + _jDx.zwxy).y > (_jDx.yzwx + _jDx.wxyz).y), _jDx.z > 0.00000000E+00 && (_jDx.w <= 0.00000000E+00 && _jDx.y <= 0.00000000E+00 || (_jDx + _jDx.zwxy).z > (_jDx.yzwx + _jDx.wxyz).z), _jDx.w > 0.00000000E+00 && (_jDx.x <= 0.00000000E+00 && _jDx.z <= 0.00000000E+00 || (_jDx + _jDx.zwxy).w > (_jDx.yzwx + _jDx.wxyz).w));
    _jy = bvec4(_jDy.x > 0.00000000E+00 && (_jDy.y <= 0.00000000E+00 && _jDy.w <= 0.00000000E+00 || (_jDy + _jDy.zwxy).x > (_jDy.yzwx + _jDy.wxyz).x), _jDy.y > 0.00000000E+00 && (_jDy.z <= 0.00000000E+00 && _jDy.x <= 0.00000000E+00 || (_jDy + _jDy.zwxy).y > (_jDy.yzwx + _jDy.wxyz).y), _jDy.z > 0.00000000E+00 && (_jDy.w <= 0.00000000E+00 && _jDy.y <= 0.00000000E+00 || (_jDy + _jDy.zwxy).z > (_jDy.yzwx + _jDy.wxyz).z), _jDy.w > 0.00000000E+00 && (_jDy.x <= 0.00000000E+00 && _jDy.z <= 0.00000000E+00 || (_jDy + _jDy.zwxy).w > (_jDy.yzwx + _jDy.wxyz).w));
    _jz = bvec4(_jDz.x > 0.00000000E+00 && (_jDz.y <= 0.00000000E+00 && _jDz.w <= 0.00000000E+00 || (_jDz + _jDz.zwxy).x > (_jDz.yzwx + _jDz.wxyz).x), _jDz.y > 0.00000000E+00 && (_jDz.z <= 0.00000000E+00 && _jDz.x <= 0.00000000E+00 || (_jDz + _jDz.zwxy).y > (_jDz.yzwx + _jDz.wxyz).y), _jDz.z > 0.00000000E+00 && (_jDz.w <= 0.00000000E+00 && _jDz.y <= 0.00000000E+00 || (_jDz + _jDz.zwxy).z > (_jDz.yzwx + _jDz.wxyz).z), _jDz.w > 0.00000000E+00 && (_jDz.x <= 0.00000000E+00 && _jDz.z <= 0.00000000E+00 || (_jDz + _jDz.zwxy).w > (_jDz.yzwx + _jDz.wxyz).w));
    _jw = bvec4(_jDw.x > 0.00000000E+00 && (_jDw.y <= 0.00000000E+00 && _jDw.w <= 0.00000000E+00 || (_jDw + _jDw.zwxy).x > (_jDw.yzwx + _jDw.wxyz).x), _jDw.y > 0.00000000E+00 && (_jDw.z <= 0.00000000E+00 && _jDw.x <= 0.00000000E+00 || (_jDw + _jDw.zwxy).y > (_jDw.yzwx + _jDw.wxyz).y), _jDw.z > 0.00000000E+00 && (_jDw.w <= 0.00000000E+00 && _jDw.y <= 0.00000000E+00 || (_jDw + _jDw.zwxy).z > (_jDw.yzwx + _jDw.wxyz).z), _jDw.w > 0.00000000E+00 && (_jDw.x <= 0.00000000E+00 && _jDw.z <= 0.00000000E+00 || (_jDw + _jDw.zwxy).w > (_jDw.yzwx + _jDw.wxyz).w));
    _res.x = _jx.z || !(_jx.y || _jx.w) && _jSx.z != 0.00000000E+00 && (_jx.x || _jSx.x + _jSx.z > _jSx.y + _jSx.w);
    _res.y = _jy.w || !(_jy.z || _jy.x) && _jSy.w != 0.00000000E+00 && (_jy.y || _jSy.y + _jSy.w > _jSy.x + _jSy.z);
    _res.z = _jz.x || !(_jz.w || _jz.y) && _jSz.x != 0.00000000E+00 && (_jz.z || _jSz.x + _jSz.z > _jSz.y + _jSz.w);
    _res.w = _jw.y || !(_jw.x || _jw.z) && _jSw.y != 0.00000000E+00 && (_jw.w || _jSw.y + _jSw.w > _jSw.x + _jSw.z);
    _res = bvec4(_res.x && (_jx.z || !(_res.w && _res.y)), _res.y && (_jy.w || !(_res.x && _res.z)), _res.z && (_jz.x || !(_res.y && _res.w)), _res.w && (_jw.y || !(_res.z && _res.x)));
    _crn0061 = vec2(_D.z, _E.x);
    _a0061 = vec2(_D.w, _E.y);
    _b0061 = vec2(_A.w, _D.y);
    _TMP8 = min(_a0061.x, _a0061.y);
    _TMP9 = min(_b0061.x, _b0061.y);
    _TMP10 = max(_TMP8, _TMP9);
    _TMP11 = min(_a0061.x, _b0061.y);
    _TMP12 = min(_b0061.x, _a0061.y);
    _TMP13 = max(_TMP11, _TMP12);
    _clr.x = _crn0061.x >= _TMP10 && _crn0061.y >= _TMP13;
    _crn0075 = vec2(_F.x, _E.z);
    _a0075 = vec2(_E.w, _E.y);
    _b0075 = vec2(_B.w, _F.y);
    _TMP8 = min(_a0075.x, _a0075.y);
    _TMP9 = min(_b0075.x, _b0075.y);
    _TMP10 = max(_TMP8, _TMP9);
    _TMP11 = min(_a0075.x, _b0075.y);
    _TMP12 = min(_b0075.x, _a0075.y);
    _TMP13 = max(_TMP11, _TMP12);
    _clr.y = _crn0075.x >= _TMP10 && _crn0075.y >= _TMP13;
    _crn0089 = vec2(_H.z, _I.x);
    _a0089 = vec2(_E.w, _H.y);
    _b0089 = vec2(_H.w, _I.y);
    _TMP8 = min(_a0089.x, _a0089.y);
    _TMP9 = min(_b0089.x, _b0089.y);
    _TMP10 = max(_TMP8, _TMP9);
    _TMP11 = min(_a0089.x, _b0089.y);
    _TMP12 = min(_b0089.x, _a0089.y);
    _TMP13 = max(_TMP11, _TMP12);
    _clr.z = _crn0089.x >= _TMP10 && _crn0089.y >= _TMP13;
    _crn0103 = vec2(_H.x, _G.z);
    _a0103 = vec2(_D.w, _H.y);
    _b0103 = vec2(_G.w, _G.y);
    _TMP8 = min(_a0103.x, _a0103.y);
    _TMP9 = min(_b0103.x, _b0103.y);
    _TMP10 = max(_TMP8, _TMP9);
    _TMP11 = min(_a0103.x, _b0103.y);
    _TMP12 = min(_b0103.x, _a0103.y);
    _TMP13 = max(_TMP11, _TMP12);
    _clr.w = _crn0103.x >= _TMP10 && _crn0103.y >= _TMP13;
    _TMP0 = min(_D.w, _A.w);
    _TMP1 = min(_E.w, _B.w);
    _TMP2 = min(_E.w, _H.w);
    _TMP3 = min(_D.w, _G.w);
    _h = vec4(_TMP0, _TMP1, _TMP2, _TMP3);
    _TMP4 = min(_E.y, _D.y);
    _TMP5 = min(_E.y, _F.y);
    _TMP6 = min(_H.y, _I.y);
    _TMP7 = min(_H.y, _G.y);
    _v = vec4(_TMP4, _TMP5, _TMP6, _TMP7);
    _or = bvec4((_h + vec4(_D.w, _E.w, _E.w, _D.w)).x > (_v + vec4(_E.y, _E.y, _H.y, _H.y)).x, (_h + vec4(_D.w, _E.w, _E.w, _D.w)).y > (_v + vec4(_E.y, _E.y, _H.y, _H.y)).y, (_h + vec4(_D.w, _E.w, _E.w, _D.w)).z > (_v + vec4(_E.y, _E.y, _H.y, _H.y)).z, (_h + vec4(_D.w, _E.w, _E.w, _D.w)).w > (_v + vec4(_E.y, _E.y, _H.y, _H.y)).w);
    _hori = bvec4(_h.x < _v.x && _clr.x, _h.y < _v.y && _clr.y, _h.z < _v.z && _clr.z, _h.w < _v.w && _clr.w);
    _vert = bvec4(_h.x > _v.x && _clr.x, _h.y > _v.y && _clr.y, _h.z > _v.z && _clr.z, _h.w > _v.w && _clr.w);
    _ret_0 = (vec4(float(_res.x), float(_res.y), float(_res.z), float(_res.w)) + 2.00000000E+00*vec4(float(_hori.x), float(_hori.y), float(_hori.z), float(_hori.w)) + 4.00000000E+00*vec4(float(_vert.x), float(_vert.y), float(_vert.z), float(_vert.w)) + 8.00000000E+00*vec4(float(_or.x), float(_or.y), float(_or.z), float(_or.w)))/1.50000000E+01;
    gl_FragColor = _ret_0;
    return;
} // main end
