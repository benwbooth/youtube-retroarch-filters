#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
};

uniform UBO _968;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 str(highp vec4 crn, highp vec4 ort)
{
    return (vec4(1.0) - step(crn, vec4(0.64999997615814208984375))) * max((crn * 2.0) - (ort + ort.wxyz), vec4(0.0));
}

highp vec4 dom(highp vec3 strx, highp vec3 stry, highp vec3 strz, highp vec3 strw)
{
    highp vec4 res;
    res.x = max((2.0 * strx.y) - (strx.x + strx.z), 0.0);
    res.y = max((2.0 * stry.y) - (stry.x + stry.z), 0.0);
    res.z = max((2.0 * strz.y) - (strz.x + strz.z), 0.0);
    res.w = max((2.0 * strw.y) - (strw.x + strw.z), 0.0);
    return res;
}

highp float clear(highp vec2 crn, highp vec4 ort)
{
    highp vec4 res = (step(crn.xyxy, vec4(0.64999997615814208984375)) + step(crn.xyxy, ort)) + step(crn.xyxy, ort.wxyz);
    return min(((res.x * res.y) * res.z) * res.w, 1.0);
}

void main()
{
    highp vec4 A = textureOffset(Source, vTexCoord, ivec2(-1));
    highp vec4 B = textureOffset(Source, vTexCoord, ivec2(0, -1));
    highp vec4 C = textureOffset(Source, vTexCoord, ivec2(1, -1));
    highp vec4 D = textureOffset(Source, vTexCoord, ivec2(-1, 0));
    highp vec4 E = textureOffset(Source, vTexCoord, ivec2(0));
    highp vec4 F = textureOffset(Source, vTexCoord, ivec2(1, 0));
    highp vec4 G = textureOffset(Source, vTexCoord, ivec2(-1, 1));
    highp vec4 H = textureOffset(Source, vTexCoord, ivec2(0, 1));
    highp vec4 I = textureOffset(Source, vTexCoord, ivec2(1));
    highp vec4 J = textureOffset(Source, vTexCoord, ivec2(-1, 2));
    highp vec4 K = textureOffset(Source, vTexCoord, ivec2(0, 2));
    highp vec4 L = textureOffset(Source, vTexCoord, ivec2(1, 2));
    highp vec4 M = textureOffset(Source, vTexCoord, ivec2(-2, -1));
    highp vec4 N = textureOffset(Source, vTexCoord, ivec2(-2, 0));
    highp vec4 O = textureOffset(Source, vTexCoord, ivec2(-2, 1));
    highp vec4 P = textureOffset(Source, vTexCoord, ivec2(2, -1));
    highp vec4 Q = textureOffset(Source, vTexCoord, ivec2(2, 0));
    highp vec4 R = textureOffset(Source, vTexCoord, ivec2(2, 1));
    highp vec4 param = vec4(M.z, B.x, D.zx);
    highp vec4 param_1 = vec4(A.yw, D.y, M.w);
    highp vec4 As = str(param, param_1);
    highp vec4 param_2 = vec4(A.z, C.x, E.zx);
    highp vec4 param_3 = vec4(B.yw, E.y, A.w);
    highp vec4 Bs = str(param_2, param_3);
    highp vec4 param_4 = vec4(B.z, P.x, F.zx);
    highp vec4 param_5 = vec4(C.yw, F.y, B.w);
    highp vec4 Cs = str(param_4, param_5);
    highp vec4 param_6 = vec4(N.z, E.x, G.zx);
    highp vec4 param_7 = vec4(D.yw, G.y, N.w);
    highp vec4 Ds = str(param_6, param_7);
    highp vec4 param_8 = vec4(D.z, F.x, H.zx);
    highp vec4 param_9 = vec4(E.yw, H.y, D.w);
    highp vec4 Es = str(param_8, param_9);
    highp vec4 param_10 = vec4(E.z, Q.x, I.zx);
    highp vec4 param_11 = vec4(F.yw, I.y, E.w);
    highp vec4 Fs = str(param_10, param_11);
    highp vec4 param_12 = vec4(O.z, H.x, J.zx);
    highp vec4 param_13 = vec4(G.yw, J.y, O.w);
    highp vec4 Gs = str(param_12, param_13);
    highp vec4 param_14 = vec4(G.z, I.x, K.zx);
    highp vec4 param_15 = vec4(H.yw, K.y, G.w);
    highp vec4 Hs = str(param_14, param_15);
    highp vec4 param_16 = vec4(H.z, R.x, L.zx);
    highp vec4 param_17 = vec4(I.yw, L.y, H.w);
    highp vec4 Is = str(param_16, param_17);
    highp vec4 jSx = vec4(As.z, Bs.w, Es.x, Ds.y);
    highp vec3 param_18 = As.yzw;
    highp vec3 param_19 = Bs.zwx;
    highp vec3 param_20 = Es.wxy;
    highp vec3 param_21 = Ds.xyz;
    highp vec4 jDx = dom(param_18, param_19, param_20, param_21);
    highp vec4 jSy = vec4(Bs.z, Cs.w, Fs.x, Es.y);
    highp vec3 param_22 = Bs.yzw;
    highp vec3 param_23 = Cs.zwx;
    highp vec3 param_24 = Fs.wxy;
    highp vec3 param_25 = Es.xyz;
    highp vec4 jDy = dom(param_22, param_23, param_24, param_25);
    highp vec4 jSz = vec4(Es.z, Fs.w, Is.x, Hs.y);
    highp vec3 param_26 = Es.yzw;
    highp vec3 param_27 = Fs.zwx;
    highp vec3 param_28 = Is.wxy;
    highp vec3 param_29 = Hs.xyz;
    highp vec4 jDz = dom(param_26, param_27, param_28, param_29);
    highp vec4 jSw = vec4(Ds.z, Es.w, Hs.x, Gs.y);
    highp vec3 param_30 = Ds.yzw;
    highp vec3 param_31 = Es.zwx;
    highp vec3 param_32 = Hs.wxy;
    highp vec3 param_33 = Gs.xyz;
    highp vec4 jDw = dom(param_30, param_31, param_32, param_33);
    highp vec4 jx = (vec4(1.0) - step(jDx, vec4(0.0))) * (vec4(1.0) - step(jDx + jDx.zwxy, jDx.yzwx + jDx.wxyz));
    highp vec4 jy = (vec4(1.0) - step(jDy, vec4(0.0))) * (vec4(1.0) - step(jDy + jDy.zwxy, jDy.yzwx + jDy.wxyz));
    highp vec4 jz = (vec4(1.0) - step(jDz, vec4(0.0))) * (vec4(1.0) - step(jDz + jDz.zwxy, jDz.yzwx + jDz.wxyz));
    highp vec4 jw = (vec4(1.0) - step(jDw, vec4(0.0))) * (vec4(1.0) - step(jDw + jDw.zwxy, jDw.yzwx + jDw.wxyz));
    highp vec4 res;
    res.x = min(jx.z + (((1.0 - jx.y) * (1.0 - jx.w)) * ((1.0 - step(jSx.z, 0.0)) * (jx.x + (1.0 - step(jSx.x + jSx.z, jSx.y + jSx.w))))), 1.0);
    res.y = min(jy.w + (((1.0 - jy.z) * (1.0 - jy.x)) * ((1.0 - step(jSy.w, 0.0)) * (jy.y + (1.0 - step(jSy.y + jSy.w, jSy.x + jSy.z))))), 1.0);
    res.z = min(jz.x + (((1.0 - jz.w) * (1.0 - jz.y)) * ((1.0 - step(jSz.x, 0.0)) * (jz.z + (1.0 - step(jSz.x + jSz.z, jSz.y + jSz.w))))), 1.0);
    res.w = min(jw.y + (((1.0 - jw.x) * (1.0 - jw.z)) * ((1.0 - step(jSw.y, 0.0)) * (jw.w + (1.0 - step(jSw.y + jSw.w, jSw.x + jSw.z))))), 1.0);
    res = min(res * (vec4(jx.z, jy.w, jz.x, jw.y) + (vec4(1.0) - (res.wxyz * res.yzwx))), vec4(1.0));
    highp vec2 param_34 = vec2(D.z, E.x);
    highp vec4 param_35 = vec4(A.w, E.y, D.wy);
    highp vec4 clr;
    clr.x = clear(param_34, param_35);
    highp vec2 param_36 = vec2(E.z, F.x);
    highp vec4 param_37 = vec4(B.w, F.y, E.wy);
    clr.y = clear(param_36, param_37);
    highp vec2 param_38 = vec2(H.z, I.x);
    highp vec4 param_39 = vec4(E.w, I.y, H.wy);
    clr.z = clear(param_38, param_39);
    highp vec2 param_40 = vec2(G.z, H.x);
    highp vec4 param_41 = vec4(D.w, H.y, G.wy);
    clr.w = clear(param_40, param_41);
    highp vec4 low = max(vec4(E.yw, H.y, D.w), vec4(0.64999997615814208984375));
    highp vec4 hori = vec4(float(low.x < max(D.w, A.w)), float(low.x < max(E.w, B.w)), float(low.z < max(E.w, H.w)), float(low.z < max(D.w, G.w))) * clr;
    highp vec4 vert = vec4(float(low.w < max(E.y, D.y)), float(low.y < max(E.y, F.y)), float(low.y < max(H.y, I.y)), float(low.w < max(H.y, G.y))) * clr;
    highp vec4 orie = vec4(float(A.w < D.y), float(B.w <= F.y), float(H.w < I.y), float(G.w <= G.y));
    FragColor = (((res + (hori * 2.0)) + (vert * 4.0)) + (orie * 8.0)) / vec4(15.0);
}

