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
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D mdapt_refpass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 or_(highp vec2 a, highp vec2 b, highp vec2 c, highp vec2 d)
{
    return max(a, max(b, max(c, d)));
}

highp vec2 and_(highp vec2 a, highp vec2 b)
{
    return min(a, b);
}

highp vec2 or_(highp vec2 a, highp vec2 b)
{
    return max(a, b);
}

bool eq(highp vec3 A, highp vec3 B)
{
    return all(equal(A, B));
}

highp float or_(highp float a, highp float b, highp float c, highp float d, highp float e, highp float f, highp float g, highp float h, highp float i)
{
    return max(a, max(b, max(c, max(d, max(e, max(f, max(g, max(h, i))))))));
}

void main()
{
    highp vec4 C = texture(Source, vTexCoord + (vec2(0.0) * params.SourceSize.zw));
    highp vec3 c = texture(mdapt_refpass, vTexCoord + (vec2(0.0) * params.SourceSize.zw)).xyz;
    highp vec2 L = texture(Source, vTexCoord + (vec2(-1.0, 0.0) * params.SourceSize.zw)).xy;
    highp vec3 l = texture(mdapt_refpass, vTexCoord + (vec2(-1.0, 0.0) * params.SourceSize.zw)).xyz;
    highp vec2 R = texture(Source, vTexCoord + (vec2(1.0, 0.0) * params.SourceSize.zw)).xy;
    highp vec3 r = texture(mdapt_refpass, vTexCoord + (vec2(1.0, 0.0) * params.SourceSize.zw)).xyz;
    highp vec2 U = texture(Source, vTexCoord + (vec2(0.0, -1.0) * params.SourceSize.zw)).xy;
    highp vec3 u = texture(mdapt_refpass, vTexCoord + (vec2(0.0, -1.0) * params.SourceSize.zw)).xyz;
    highp vec2 D = texture(Source, vTexCoord + (vec2(0.0, 1.0) * params.SourceSize.zw)).xy;
    highp vec3 d = texture(mdapt_refpass, vTexCoord + (vec2(0.0, 1.0) * params.SourceSize.zw)).xyz;
    highp float UL = texture(Source, vTexCoord + (vec2(-1.0) * params.SourceSize.zw)).y;
    highp vec3 ul = texture(mdapt_refpass, vTexCoord + (vec2(-1.0) * params.SourceSize.zw)).xyz;
    highp float UR = texture(Source, vTexCoord + (vec2(1.0, -1.0) * params.SourceSize.zw)).y;
    highp vec3 ur = texture(mdapt_refpass, vTexCoord + (vec2(1.0, -1.0) * params.SourceSize.zw)).xyz;
    highp float DL = texture(Source, vTexCoord + (vec2(-1.0, 1.0) * params.SourceSize.zw)).y;
    highp vec3 dl = texture(mdapt_refpass, vTexCoord + (vec2(-1.0, 1.0) * params.SourceSize.zw)).xyz;
    highp float DR = texture(Source, vTexCoord + (vec2(1.0) * params.SourceSize.zw)).y;
    highp vec3 dr = texture(mdapt_refpass, vTexCoord + (vec2(1.0) * params.SourceSize.zw)).xyz;
    highp vec2 param = L;
    highp vec2 param_1 = R;
    highp vec2 param_2 = U;
    highp vec2 param_3 = D;
    highp vec2 param_4 = C.zw;
    highp vec2 param_5 = or_(param, param_1, param_2, param_3);
    highp vec2 param_6 = C.xy;
    highp vec2 param_7 = and_(param_4, param_5);
    highp vec2 _317 = or_(param_6, param_7);
    C.x = _317.x;
    C.y = _317.y;
    highp vec3 param_8 = c;
    highp vec3 param_9 = u;
    highp vec3 param_10 = c;
    highp vec3 param_11 = d;
    highp vec3 param_12 = c;
    highp vec3 param_13 = l;
    highp vec3 param_14 = c;
    highp vec3 param_15 = r;
    highp vec3 param_16 = c;
    highp vec3 param_17 = ul;
    highp vec3 param_18 = c;
    highp vec3 param_19 = ur;
    highp vec3 param_20 = c;
    highp vec3 param_21 = dl;
    highp vec3 param_22 = c;
    highp vec3 param_23 = dr;
    highp float param_24 = C.y;
    highp float param_25 = min(U.y, float(eq(param_8, param_9)));
    highp float param_26 = min(D.y, float(eq(param_10, param_11)));
    highp float param_27 = min(L.y, float(eq(param_12, param_13)));
    highp float param_28 = min(R.y, float(eq(param_14, param_15)));
    highp float param_29 = min(UL, float(eq(param_16, param_17)));
    highp float param_30 = min(UR, float(eq(param_18, param_19)));
    highp float param_31 = min(DL, float(eq(param_20, param_21)));
    highp float param_32 = min(DR, float(eq(param_22, param_23)));
    C.y = or_(param_24, param_25, param_26, param_27, param_28, param_29, param_30, param_31, param_32);
    FragColor = C;
}

