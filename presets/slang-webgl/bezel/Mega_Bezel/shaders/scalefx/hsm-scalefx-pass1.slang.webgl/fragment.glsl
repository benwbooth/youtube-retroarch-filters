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

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec4 HSM_TextureOffset(highp sampler2D in_sampler, highp vec2 in_coord, highp vec2 pixel_offset, highp vec2 texture_size)
{
    highp vec2 uv_offset = pixel_offset / params.SourceSize.xy;
    return texture(in_sampler, in_coord + uv_offset);
}

highp float str(highp float d, highp vec2 a, highp vec2 b)
{
    highp float diff = a.x - a.y;
    highp float wght1 = max(params.SFX_CLR - d, 0.0) / params.SFX_CLR;
    highp float _89;
    if ((min(a.x, b.x) + a.x) > (min(a.y, b.y) + a.y))
    {
        _89 = diff;
    }
    else
    {
        _89 = -diff;
    }
    highp float wght2 = clamp((1.0 - d) + _89, 0.0, 1.0);
    bool _102 = params.SFX_SAA == 1.0;
    bool _115;
    if (!_102)
    {
        _115 = (2.0 * d) < (a.x + a.y);
    }
    else
    {
        _115 = _102;
    }
    highp float _116;
    if (_115)
    {
        _116 = (wght1 * wght2) * (a.x * a.y);
    }
    else
    {
        _116 = 0.0;
    }
    return _116;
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
    highp vec2 param_2 = params.SourceSize.xy;
    highp vec4 A = HSM_TextureOffset(Source, param, param_1, param_2);
    highp vec2 param_3 = vTexCoord;
    highp vec2 param_4 = vec2(0.0, -1.0);
    highp vec2 param_5 = params.SourceSize.xy;
    highp vec4 B = HSM_TextureOffset(Source, param_3, param_4, param_5);
    highp vec2 param_6 = vTexCoord;
    highp vec2 param_7 = vec2(-1.0, 0.0);
    highp vec2 param_8 = params.SourceSize.xy;
    highp vec4 D = HSM_TextureOffset(Source, param_6, param_7, param_8);
    highp vec2 param_9 = vTexCoord;
    highp vec2 param_10 = vec2(0.0);
    highp vec2 param_11 = params.SourceSize.xy;
    highp vec4 E = HSM_TextureOffset(Source, param_9, param_10, param_11);
    highp vec2 param_12 = vTexCoord;
    highp vec2 param_13 = vec2(1.0, 0.0);
    highp vec2 param_14 = params.SourceSize.xy;
    highp vec4 F = HSM_TextureOffset(Source, param_12, param_13, param_14);
    highp vec2 param_15 = vTexCoord;
    highp vec2 param_16 = vec2(-1.0, 1.0);
    highp vec2 param_17 = params.SourceSize.xy;
    highp vec4 G = HSM_TextureOffset(Source, param_15, param_16, param_17);
    highp vec2 param_18 = vTexCoord;
    highp vec2 param_19 = vec2(0.0, 1.0);
    highp vec2 param_20 = params.SourceSize.xy;
    highp vec4 H = HSM_TextureOffset(Source, param_18, param_19, param_20);
    highp vec2 param_21 = vTexCoord;
    highp vec2 param_22 = vec2(1.0);
    highp vec2 param_23 = params.SourceSize.xy;
    highp vec4 I = HSM_TextureOffset(Source, param_21, param_22, param_23);
    highp float param_24 = D.z;
    highp vec2 param_25 = vec2(D.w, E.y);
    highp vec2 param_26 = vec2(A.w, D.y);
    highp vec4 res;
    res.x = str(param_24, param_25, param_26);
    highp float param_27 = F.x;
    highp vec2 param_28 = vec2(E.w, E.y);
    highp vec2 param_29 = vec2(B.w, F.y);
    res.y = str(param_27, param_28, param_29);
    highp float param_30 = H.z;
    highp vec2 param_31 = vec2(E.w, H.y);
    highp vec2 param_32 = vec2(H.w, I.y);
    res.z = str(param_30, param_31, param_32);
    highp float param_33 = H.x;
    highp vec2 param_34 = vec2(D.w, H.y);
    highp vec2 param_35 = vec2(G.w, G.y);
    res.w = str(param_33, param_34, param_35);
    FragColor = res;
}

