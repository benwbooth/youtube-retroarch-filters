#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
};

uniform Push params;

uniform highp sampler2D scalefx_pass0;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 dom(highp vec3 x, highp vec3 y, highp vec3 z, highp vec3 w)
{
    return (vec4(x.y, y.y, z.y, w.y) * 2.0) - (vec4(x.x, y.x, z.x, w.x) + vec4(x.z, y.z, z.z, w.z));
}

highp float clear(highp vec2 crn, highp vec2 a, highp vec2 b)
{
    bool _77 = crn.x >= max(min(a.x, a.y), min(b.x, b.y));
    bool _94;
    if (_77)
    {
        _94 = crn.y >= max(min(a.x, b.y), min(b.x, a.y));
    }
    else
    {
        _94 = _77;
    }
    return float(_94);
}

void main()
{
    highp vec4 A = textureOffset(scalefx_pass0, vTexCoord, ivec2(-1));
    highp vec4 B = textureOffset(scalefx_pass0, vTexCoord, ivec2(0, -1));
    highp vec4 D = textureOffset(scalefx_pass0, vTexCoord, ivec2(-1, 0));
    highp vec4 E = textureOffset(scalefx_pass0, vTexCoord, ivec2(0));
    highp vec4 F = textureOffset(scalefx_pass0, vTexCoord, ivec2(1, 0));
    highp vec4 G = textureOffset(scalefx_pass0, vTexCoord, ivec2(-1, 1));
    highp vec4 H = textureOffset(scalefx_pass0, vTexCoord, ivec2(0, 1));
    highp vec4 I = textureOffset(scalefx_pass0, vTexCoord, ivec2(1));
    highp vec4 As = textureOffset(Source, vTexCoord, ivec2(-1));
    highp vec4 Bs = textureOffset(Source, vTexCoord, ivec2(0, -1));
    highp vec4 Cs = textureOffset(Source, vTexCoord, ivec2(1, -1));
    highp vec4 Ds = textureOffset(Source, vTexCoord, ivec2(-1, 0));
    highp vec4 Es = textureOffset(Source, vTexCoord, ivec2(0));
    highp vec4 Fs = textureOffset(Source, vTexCoord, ivec2(1, 0));
    highp vec4 Gs = textureOffset(Source, vTexCoord, ivec2(-1, 1));
    highp vec4 Hs = textureOffset(Source, vTexCoord, ivec2(0, 1));
    highp vec4 Is = textureOffset(Source, vTexCoord, ivec2(1));
    highp vec4 jSx = vec4(As.z, Bs.w, Es.x, Ds.y);
    highp vec3 param = As.yzw;
    highp vec3 param_1 = Bs.zwx;
    highp vec3 param_2 = Es.wxy;
    highp vec3 param_3 = Ds.xyz;
    highp vec4 jDx = dom(param, param_1, param_2, param_3);
    highp vec4 jSy = vec4(Bs.z, Cs.w, Fs.x, Es.y);
    highp vec3 param_4 = Bs.yzw;
    highp vec3 param_5 = Cs.zwx;
    highp vec3 param_6 = Fs.wxy;
    highp vec3 param_7 = Es.xyz;
    highp vec4 jDy = dom(param_4, param_5, param_6, param_7);
    highp vec4 jSz = vec4(Es.z, Fs.w, Is.x, Hs.y);
    highp vec3 param_8 = Es.yzw;
    highp vec3 param_9 = Fs.zwx;
    highp vec3 param_10 = Is.wxy;
    highp vec3 param_11 = Hs.xyz;
    highp vec4 jDz = dom(param_8, param_9, param_10, param_11);
    highp vec4 jSw = vec4(Ds.z, Es.w, Hs.x, Gs.y);
    highp vec3 param_12 = Ds.yzw;
    highp vec3 param_13 = Es.zwx;
    highp vec3 param_14 = Hs.wxy;
    highp vec3 param_15 = Gs.xyz;
    highp vec4 jDw = dom(param_12, param_13, param_14, param_15);
    highp vec4 zero4 = vec4(0.0);
    highp vec4 jx = min((vec4(1.0) - step(jDx, zero4)) * ((step(jDx.yzwx, zero4) * step(jDx.wxyz, zero4)) + (vec4(1.0) - step(jDx + jDx.zwxy, jDx.yzwx + jDx.wxyz))), vec4(1.0));
    highp vec4 jy = min((vec4(1.0) - step(jDy, zero4)) * ((step(jDy.yzwx, zero4) * step(jDy.wxyz, zero4)) + (vec4(1.0) - step(jDy + jDy.zwxy, jDy.yzwx + jDy.wxyz))), vec4(1.0));
    highp vec4 jz = min((vec4(1.0) - step(jDz, zero4)) * ((step(jDz.yzwx, zero4) * step(jDz.wxyz, zero4)) + (vec4(1.0) - step(jDz + jDz.zwxy, jDz.yzwx + jDz.wxyz))), vec4(1.0));
    highp vec4 jw = min((vec4(1.0) - step(jDw, zero4)) * ((step(jDw.yzwx, zero4) * step(jDw.wxyz, zero4)) + (vec4(1.0) - step(jDw + jDw.zwxy, jDw.yzwx + jDw.wxyz))), vec4(1.0));
    highp vec4 res;
    res.x = min(jx.z + ((((1.0 - jx.y) * (1.0 - jx.w)) * (1.0 - step(jSx.z, 0.0))) * (jx.x + (1.0 - step(jSx.x + jSx.z, jSx.y + jSx.w)))), 1.0);
    res.y = min(jy.w + ((((1.0 - jy.z) * (1.0 - jy.x)) * (1.0 - step(jSy.w, 0.0))) * (jy.y + (1.0 - step(jSy.y + jSy.w, jSy.x + jSy.z)))), 1.0);
    res.z = min(jz.x + ((((1.0 - jz.w) * (1.0 - jz.y)) * (1.0 - step(jSz.x, 0.0))) * (jz.z + (1.0 - step(jSz.x + jSz.z, jSz.y + jSz.w)))), 1.0);
    res.w = min(jw.y + ((((1.0 - jw.x) * (1.0 - jw.z)) * (1.0 - step(jSw.y, 0.0))) * (jw.w + (1.0 - step(jSw.y + jSw.w, jSw.x + jSw.z)))), 1.0);
    res = min(res * (vec4(jx.z, jy.w, jz.x, jw.y) + (vec4(1.0) - (res.wxyz * res.yzwx))), vec4(1.0));
    highp vec2 param_16 = vec2(D.z, E.x);
    highp vec2 param_17 = vec2(D.w, E.y);
    highp vec2 param_18 = vec2(A.w, D.y);
    highp vec4 clr;
    clr.x = clear(param_16, param_17, param_18);
    highp vec2 param_19 = vec2(F.x, E.z);
    highp vec2 param_20 = vec2(E.w, E.y);
    highp vec2 param_21 = vec2(B.w, F.y);
    clr.y = clear(param_19, param_20, param_21);
    highp vec2 param_22 = vec2(H.z, I.x);
    highp vec2 param_23 = vec2(E.w, H.y);
    highp vec2 param_24 = vec2(H.w, I.y);
    clr.z = clear(param_22, param_23, param_24);
    highp vec2 param_25 = vec2(H.x, G.z);
    highp vec2 param_26 = vec2(D.w, H.y);
    highp vec2 param_27 = vec2(G.w, G.y);
    clr.w = clear(param_25, param_26, param_27);
    highp vec4 h = vec4(min(D.w, A.w), min(E.w, B.w), min(E.w, H.w), min(D.w, G.w));
    highp vec4 v = vec4(min(E.y, D.y), min(E.y, F.y), min(H.y, I.y), min(H.y, G.y));
    highp vec4 orien = vec4(1.0) - step(h + vec4(D.w, E.w, E.w, D.w), v + vec4(E.y, E.y, H.y, H.y));
    highp vec4 hori = (vec4(1.0) - step(v, h)) * clr;
    highp vec4 vert = (vec4(1.0) - step(h, v)) * clr;
    FragColor = (((res + (hori * 2.0)) + (vert * 4.0)) + (orien * 8.0)) / vec4(15.0);
}

