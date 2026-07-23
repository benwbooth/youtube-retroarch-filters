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
    highp vec4 scalefx_pass0Size;
    highp float HSM_SCALEFX_ON;
    highp float SFX_CLR;
    highp float SFX_SAA;
    highp float SFX_SCN;
    highp float SFX_RAA;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D scalefx_pass0;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec4 HSM_TextureOffset(highp sampler2D in_sampler, highp vec2 in_coord, highp vec2 pixel_offset, highp vec2 texture_size)
{
    highp vec2 uv_offset = pixel_offset / params.SourceSize.xy;
    return texture(in_sampler, in_coord + uv_offset);
}

highp vec4 dom(highp vec3 x, highp vec3 y, highp vec3 z, highp vec3 w)
{
    return (vec4(x.y, y.y, z.y, w.y) * 2.0) - (vec4(x.x, y.x, z.x, w.x) + vec4(x.z, y.z, z.z, w.z));
}

highp float clear(highp vec2 crn, highp vec2 a, highp vec2 b)
{
    bool _106 = crn.x >= max(min(a.x, a.y), min(b.x, b.y));
    bool _123;
    if (_106)
    {
        _123 = crn.y >= max(min(a.x, b.y), min(b.x, a.y));
    }
    else
    {
        _123 = _106;
    }
    return float(_123);
}

void main()
{
    if (params.HSM_SCALEFX_ON < 0.5)
    {
        FragColor = texture(Source, vTexCoord);
        return;
    }
    highp vec2 param = vTexCoord;
    highp vec2 param_1 = vec2(-1.0);
    highp vec2 param_2 = params.scalefx_pass0Size.xy;
    highp vec4 A = HSM_TextureOffset(scalefx_pass0, param, param_1, param_2);
    highp vec2 param_3 = vTexCoord;
    highp vec2 param_4 = vec2(0.0, -1.0);
    highp vec2 param_5 = params.scalefx_pass0Size.xy;
    highp vec4 B = HSM_TextureOffset(scalefx_pass0, param_3, param_4, param_5);
    highp vec2 param_6 = vTexCoord;
    highp vec2 param_7 = vec2(-1.0, 0.0);
    highp vec2 param_8 = params.scalefx_pass0Size.xy;
    highp vec4 D = HSM_TextureOffset(scalefx_pass0, param_6, param_7, param_8);
    highp vec2 param_9 = vTexCoord;
    highp vec2 param_10 = vec2(0.0);
    highp vec2 param_11 = params.scalefx_pass0Size.xy;
    highp vec4 E = HSM_TextureOffset(scalefx_pass0, param_9, param_10, param_11);
    highp vec2 param_12 = vTexCoord;
    highp vec2 param_13 = vec2(1.0, 0.0);
    highp vec2 param_14 = params.scalefx_pass0Size.xy;
    highp vec4 F = HSM_TextureOffset(scalefx_pass0, param_12, param_13, param_14);
    highp vec2 param_15 = vTexCoord;
    highp vec2 param_16 = vec2(-1.0, 1.0);
    highp vec2 param_17 = params.scalefx_pass0Size.xy;
    highp vec4 G = HSM_TextureOffset(scalefx_pass0, param_15, param_16, param_17);
    highp vec2 param_18 = vTexCoord;
    highp vec2 param_19 = vec2(0.0, 1.0);
    highp vec2 param_20 = params.scalefx_pass0Size.xy;
    highp vec4 H = HSM_TextureOffset(scalefx_pass0, param_18, param_19, param_20);
    highp vec2 param_21 = vTexCoord;
    highp vec2 param_22 = vec2(1.0);
    highp vec2 param_23 = params.scalefx_pass0Size.xy;
    highp vec4 I = HSM_TextureOffset(scalefx_pass0, param_21, param_22, param_23);
    highp vec2 param_24 = vTexCoord;
    highp vec2 param_25 = vec2(-1.0);
    highp vec2 param_26 = params.SourceSize.xy;
    highp vec4 As = HSM_TextureOffset(Source, param_24, param_25, param_26);
    highp vec2 param_27 = vTexCoord;
    highp vec2 param_28 = vec2(0.0, -1.0);
    highp vec2 param_29 = params.SourceSize.xy;
    highp vec4 Bs = HSM_TextureOffset(Source, param_27, param_28, param_29);
    highp vec2 param_30 = vTexCoord;
    highp vec2 param_31 = vec2(1.0, -1.0);
    highp vec2 param_32 = params.SourceSize.xy;
    highp vec4 Cs = HSM_TextureOffset(Source, param_30, param_31, param_32);
    highp vec2 param_33 = vTexCoord;
    highp vec2 param_34 = vec2(-1.0, 0.0);
    highp vec2 param_35 = params.SourceSize.xy;
    highp vec4 Ds = HSM_TextureOffset(Source, param_33, param_34, param_35);
    highp vec2 param_36 = vTexCoord;
    highp vec2 param_37 = vec2(0.0);
    highp vec2 param_38 = params.SourceSize.xy;
    highp vec4 Es = HSM_TextureOffset(Source, param_36, param_37, param_38);
    highp vec2 param_39 = vTexCoord;
    highp vec2 param_40 = vec2(1.0, 0.0);
    highp vec2 param_41 = params.SourceSize.xy;
    highp vec4 Fs = HSM_TextureOffset(Source, param_39, param_40, param_41);
    highp vec2 param_42 = vTexCoord;
    highp vec2 param_43 = vec2(-1.0, 1.0);
    highp vec2 param_44 = params.SourceSize.xy;
    highp vec4 Gs = HSM_TextureOffset(Source, param_42, param_43, param_44);
    highp vec2 param_45 = vTexCoord;
    highp vec2 param_46 = vec2(0.0, 1.0);
    highp vec2 param_47 = params.SourceSize.xy;
    highp vec4 Hs = HSM_TextureOffset(Source, param_45, param_46, param_47);
    highp vec2 param_48 = vTexCoord;
    highp vec2 param_49 = vec2(1.0);
    highp vec2 param_50 = params.SourceSize.xy;
    highp vec4 Is = HSM_TextureOffset(Source, param_48, param_49, param_50);
    highp vec4 jSx = vec4(As.z, Bs.w, Es.x, Ds.y);
    highp vec3 param_51 = As.yzw;
    highp vec3 param_52 = Bs.zwx;
    highp vec3 param_53 = Es.wxy;
    highp vec3 param_54 = Ds.xyz;
    highp vec4 jDx = dom(param_51, param_52, param_53, param_54);
    highp vec4 jSy = vec4(Bs.z, Cs.w, Fs.x, Es.y);
    highp vec3 param_55 = Bs.yzw;
    highp vec3 param_56 = Cs.zwx;
    highp vec3 param_57 = Fs.wxy;
    highp vec3 param_58 = Es.xyz;
    highp vec4 jDy = dom(param_55, param_56, param_57, param_58);
    highp vec4 jSz = vec4(Es.z, Fs.w, Is.x, Hs.y);
    highp vec3 param_59 = Es.yzw;
    highp vec3 param_60 = Fs.zwx;
    highp vec3 param_61 = Is.wxy;
    highp vec3 param_62 = Hs.xyz;
    highp vec4 jDz = dom(param_59, param_60, param_61, param_62);
    highp vec4 jSw = vec4(Ds.z, Es.w, Hs.x, Gs.y);
    highp vec3 param_63 = Ds.yzw;
    highp vec3 param_64 = Es.zwx;
    highp vec3 param_65 = Hs.wxy;
    highp vec3 param_66 = Gs.xyz;
    highp vec4 jDw = dom(param_63, param_64, param_65, param_66);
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
    highp vec2 param_67 = vec2(D.z, E.x);
    highp vec2 param_68 = vec2(D.w, E.y);
    highp vec2 param_69 = vec2(A.w, D.y);
    highp vec4 clr;
    clr.x = clear(param_67, param_68, param_69);
    highp vec2 param_70 = vec2(F.x, E.z);
    highp vec2 param_71 = vec2(E.w, E.y);
    highp vec2 param_72 = vec2(B.w, F.y);
    clr.y = clear(param_70, param_71, param_72);
    highp vec2 param_73 = vec2(H.z, I.x);
    highp vec2 param_74 = vec2(E.w, H.y);
    highp vec2 param_75 = vec2(H.w, I.y);
    clr.z = clear(param_73, param_74, param_75);
    highp vec2 param_76 = vec2(H.x, G.z);
    highp vec2 param_77 = vec2(D.w, H.y);
    highp vec2 param_78 = vec2(G.w, G.y);
    clr.w = clear(param_76, param_77, param_78);
    highp vec4 h = vec4(min(D.w, A.w), min(E.w, B.w), min(E.w, H.w), min(D.w, G.w));
    highp vec4 v = vec4(min(E.y, D.y), min(E.y, F.y), min(H.y, I.y), min(H.y, G.y));
    highp vec4 orien = vec4(1.0) - step(h + vec4(D.w, E.w, E.w, D.w), v + vec4(E.y, E.y, H.y, H.y));
    highp vec4 hori = (vec4(1.0) - step(v, h)) * clr;
    highp vec4 vert = (vec4(1.0) - step(h, v)) * clr;
    FragColor = (((res + (hori * 2.0)) + (vert * 4.0)) + (orien * 8.0)) / vec4(15.0);
}

