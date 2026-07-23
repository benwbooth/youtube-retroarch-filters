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
    highp float MDAPTMODE;
    highp float MDAPTPWR;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float eq(highp vec3 A, highp vec3 B)
{
    highp vec3 diff = A - B;
    highp float ravg = (A.x + B.x) * 0.5;
    diff *= (diff * vec3(2.0 + ravg, 4.0, 3.0 - ravg));
    return pow(smoothstep(3.0, 0.0, sqrt((diff.x + diff.y) + diff.z)), params.MDAPTPWR);
}

highp float and_(highp float a, highp float b, highp float c, highp float d, highp float e, highp float f)
{
    return min(a, min(b, min(c, min(d, min(e, f)))));
}

void main()
{
    highp vec3 C = texture(Source, vTexCoord + (vec2(0.0) * params.SourceSize.zw)).xyz;
    highp vec3 L = texture(Source, vTexCoord + (vec2(-1.0, 0.0) * params.SourceSize.zw)).xyz;
    highp vec3 R = texture(Source, vTexCoord + (vec2(1.0, 0.0) * params.SourceSize.zw)).xyz;
    highp vec3 U = texture(Source, vTexCoord + (vec2(0.0, -1.0) * params.SourceSize.zw)).xyz;
    highp vec3 D = texture(Source, vTexCoord + (vec2(0.0, 1.0) * params.SourceSize.zw)).xyz;
    highp vec3 res = vec3(0.0);
    if (params.MDAPTMODE > 0.5)
    {
        res.x = float(all(equal(L, R)) && any(notEqual(C, L)));
        res.y = float(all(equal(U, D)) && any(notEqual(C, U)));
        bool _188 = res.x != 0.0;
        bool _194;
        if (_188)
        {
            _194 = res.y != 0.0;
        }
        else
        {
            _194 = _188;
        }
        res.z = float(_194 && all(equal(L, U)));
    }
    else
    {
        highp vec3 dCL = normalize(C - L);
        highp vec3 dCR = normalize(C - R);
        highp vec3 dCD = normalize(C - D);
        highp vec3 dCU = normalize(C - U);
        highp vec3 param = L;
        highp vec3 param_1 = R;
        res.x = clamp(dot(dCL, dCR), 0.0, 1.0) * eq(param, param_1);
        highp vec3 param_2 = U;
        highp vec3 param_3 = D;
        res.y = clamp(dot(dCU, dCD), 0.0, 1.0) * eq(param_2, param_3);
        highp vec3 param_4 = L;
        highp vec3 param_5 = U;
        highp vec3 param_6 = L;
        highp vec3 param_7 = D;
        highp vec3 param_8 = R;
        highp vec3 param_9 = U;
        highp vec3 param_10 = R;
        highp vec3 param_11 = D;
        highp float param_12 = res.x;
        highp float param_13 = res.y;
        highp float param_14 = clamp(dot(dCL, dCU), 0.0, 1.0) * eq(param_4, param_5);
        highp float param_15 = clamp(dot(dCL, dCD), 0.0, 1.0) * eq(param_6, param_7);
        highp float param_16 = clamp(dot(dCR, dCU), 0.0, 1.0) * eq(param_8, param_9);
        highp float param_17 = clamp(dot(dCR, dCD), 0.0, 1.0) * eq(param_10, param_11);
        res.z = and_(param_12, param_13, param_14, param_15, param_16, param_17);
    }
    FragColor = vec4(res, 1.0);
}

