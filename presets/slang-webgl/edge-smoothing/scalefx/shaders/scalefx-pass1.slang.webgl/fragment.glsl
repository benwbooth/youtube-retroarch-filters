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
    highp float SFX_CLR;
    highp float SFX_SAA;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float str(highp float d, highp vec2 a, highp vec2 b)
{
    highp float diff = a.x - a.y;
    highp float wght1 = max(params.SFX_CLR - d, 0.0) / params.SFX_CLR;
    highp float _64;
    if ((min(a.x, b.x) + a.x) > (min(a.y, b.y) + a.y))
    {
        _64 = diff;
    }
    else
    {
        _64 = -diff;
    }
    highp float wght2 = clamp((1.0 - d) + _64, 0.0, 1.0);
    bool _77 = params.SFX_SAA == 1.0;
    bool _90;
    if (!_77)
    {
        _90 = (2.0 * d) < (a.x + a.y);
    }
    else
    {
        _90 = _77;
    }
    highp float _91;
    if (_90)
    {
        _91 = (wght1 * wght2) * (a.x * a.y);
    }
    else
    {
        _91 = 0.0;
    }
    return _91;
}

void main()
{
    highp vec4 A = textureOffset(Source, vTexCoord, ivec2(-1));
    highp vec4 B = textureOffset(Source, vTexCoord, ivec2(0, -1));
    highp vec4 D = textureOffset(Source, vTexCoord, ivec2(-1, 0));
    highp vec4 E = textureOffset(Source, vTexCoord, ivec2(0));
    highp vec4 F = textureOffset(Source, vTexCoord, ivec2(1, 0));
    highp vec4 G = textureOffset(Source, vTexCoord, ivec2(-1, 1));
    highp vec4 H = textureOffset(Source, vTexCoord, ivec2(0, 1));
    highp vec4 I = textureOffset(Source, vTexCoord, ivec2(1));
    highp float param = D.z;
    highp vec2 param_1 = vec2(D.w, E.y);
    highp vec2 param_2 = vec2(A.w, D.y);
    highp vec4 res;
    res.x = str(param, param_1, param_2);
    highp float param_3 = F.x;
    highp vec2 param_4 = vec2(E.w, E.y);
    highp vec2 param_5 = vec2(B.w, F.y);
    res.y = str(param_3, param_4, param_5);
    highp float param_6 = H.z;
    highp vec2 param_7 = vec2(E.w, H.y);
    highp vec2 param_8 = vec2(H.w, I.y);
    res.z = str(param_6, param_7, param_8);
    highp float param_9 = H.x;
    highp vec2 param_10 = vec2(D.w, H.y);
    highp vec2 param_11 = vec2(G.w, G.y);
    res.w = str(param_9, param_10, param_11);
    FragColor = res;
}

