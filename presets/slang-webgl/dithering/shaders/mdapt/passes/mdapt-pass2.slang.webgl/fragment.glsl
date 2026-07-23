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
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float VL_LO;
    highp float VL_HI;
    highp float CB_LO;
    highp float CB_HI;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 sigmoid(highp vec2 signal)
{
    return smoothstep(vec2(params.VL_LO, params.CB_LO), vec2(params.VL_HI, params.CB_HI), signal);
}

void main()
{
    highp vec2 C = texture(Source, vTexCoord + (vec2(0.0) * params.SourceSize.zw)).xy;
    highp vec2 hits = vec2(0.0);
    highp vec2 L1 = texture(Source, vTexCoord + (vec2(-1.0, 0.0) * params.SourceSize.zw)).xy;
    highp vec2 R1 = texture(Source, vTexCoord + (vec2(1.0, 0.0) * params.SourceSize.zw)).xy;
    highp vec2 U1 = texture(Source, vTexCoord + (vec2(0.0, -1.0) * params.SourceSize.zw)).xy;
    highp vec2 D1 = texture(Source, vTexCoord + (vec2(0.0, 1.0) * params.SourceSize.zw)).xy;
    highp vec2 L2 = min(texture(Source, vTexCoord + (vec2(-2.0, 0.0) * params.SourceSize.zw)).xy, L1);
    highp vec2 R2 = min(texture(Source, vTexCoord + (vec2(2.0, 0.0) * params.SourceSize.zw)).xy, R1);
    highp vec2 U2 = min(texture(Source, vTexCoord + (vec2(0.0, -2.0) * params.SourceSize.zw)).xy, U1);
    highp vec2 D2 = min(texture(Source, vTexCoord + (vec2(0.0, 2.0) * params.SourceSize.zw)).xy, D1);
    highp vec2 UL = min(texture(Source, vTexCoord + (vec2(-1.0) * params.SourceSize.zw)).xy, max(L1, U1));
    highp vec2 UR = min(texture(Source, vTexCoord + (vec2(1.0, -1.0) * params.SourceSize.zw)).xy, max(R1, U1));
    highp vec2 DL = min(texture(Source, vTexCoord + (vec2(-1.0, 1.0) * params.SourceSize.zw)).xy, max(L1, D1));
    highp vec2 DR = min(texture(Source, vTexCoord + (vec2(1.0) * params.SourceSize.zw)).xy, max(R1, D1));
    highp vec2 ULL = min(texture(Source, vTexCoord + (vec2(-2.0, -1.0) * params.SourceSize.zw)).xy, max(L2, UL));
    highp vec2 URR = min(texture(Source, vTexCoord + (vec2(2.0, -1.0) * params.SourceSize.zw)).xy, max(R2, UR));
    highp vec2 DRR = min(texture(Source, vTexCoord + (vec2(2.0, 1.0) * params.SourceSize.zw)).xy, max(R2, DR));
    highp vec2 DLL = min(texture(Source, vTexCoord + (vec2(-2.0, 1.0) * params.SourceSize.zw)).xy, max(L2, DL));
    highp vec2 UUL = min(texture(Source, vTexCoord + (vec2(-1.0, -2.0) * params.SourceSize.zw)).xy, max(U2, UL));
    highp vec2 UUR = min(texture(Source, vTexCoord + (vec2(1.0, -2.0) * params.SourceSize.zw)).xy, max(U2, UR));
    highp vec2 DDR = min(texture(Source, vTexCoord + (vec2(1.0, 2.0) * params.SourceSize.zw)).xy, max(D2, DR));
    highp vec2 DDL = min(texture(Source, vTexCoord + (vec2(-1.0, 2.0) * params.SourceSize.zw)).xy, max(D2, DL));
    hits += min(texture(Source, vTexCoord + (vec2(-2.0) * params.SourceSize.zw)).xy, max(UUL, ULL));
    hits += min(texture(Source, vTexCoord + (vec2(2.0, -2.0) * params.SourceSize.zw)).xy, max(UUR, URR));
    hits += min(texture(Source, vTexCoord + (vec2(-2.0, 2.0) * params.SourceSize.zw)).xy, max(DDL, DLL));
    hits += min(texture(Source, vTexCoord + (vec2(2.0) * params.SourceSize.zw)).xy, max(DDR, DRR));
    hits += ((((((ULL + URR) + DRR) + DLL) + L2) + R2) + (vec2(0.0, 1.0) * ((((((((((((((C + U1) + U2) + D1) + D2) + L1) + R1) + UL) + UR) + DL) + DR) + UUL) + UUR) + DDR) + DDL)));
    highp vec2 param = hits;
    FragColor = vec4(C * sigmoid(param), C);
}

