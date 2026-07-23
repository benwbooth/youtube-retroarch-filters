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
    highp float USE_DYNAMIC_SHARPNESS;
    highp float USE_SHARPENING_BIAS;
    highp float DYNAMIC_SHARPNESS_MIN;
    highp float DYNAMIC_SHARPNESS_MAX;
    highp float STATIC_SHARPNESS;
    highp float DDT_THRESHOLD;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 loc;
in highp vec4 t1;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float luma(highp vec3 color)
{
    return dot(color, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
}

highp float linearStep(highp float edge0, highp float edge1, highp float t)
{
    return clamp((t - edge0) / (edge1 - edge0), 0.0, 1.0);
}

highp float sharpSmooth(highp float t, highp float sharpness)
{
    highp float param = sharpness;
    highp float param_1 = 1.0 - sharpness;
    highp float param_2 = t;
    return linearStep(param, param_1, param_2);
}

highp vec3 fastBarycentric(highp vec2 p, highp float sharpness)
{
    highp float param = (1.0 - p.x) - p.y;
    highp float param_1 = sharpness;
    highp float l0 = sharpSmooth(param, param_1);
    highp float param_2 = p.x;
    highp float param_3 = sharpness;
    highp float l1 = sharpSmooth(param_2, param_3);
    return vec3(l0, l1, (1.0 - l0) - l1);
}

highp vec3 triangleInterpolate(highp vec3 t1_1, highp vec3 t2, highp vec3 t3, highp vec3 t4, highp vec2 c, highp float sharpness)
{
    bool altTriangle = (1.0 - c.x) < c.y;
    bvec3 _152 = bvec3(altTriangle);
    highp vec3 cornerColor = vec3(_152.x ? t3.x : t1_1.x, _152.y ? t3.y : t1_1.y, _152.z ? t3.z : t1_1.z);
    highp vec2 _156;
    if (altTriangle)
    {
        _156 = vec2(1.0 - c.y, 1.0 - c.x);
    }
    else
    {
        _156 = c;
    }
    highp vec2 triangleCoords = _156;
    highp vec2 param = triangleCoords;
    highp float param_1 = sharpness;
    highp vec3 weights = fastBarycentric(param, param_1);
    return ((cornerColor * weights.x) + (t2 * weights.y)) + (t4 * weights.z);
}

highp vec3 quadBilinear(highp vec3 a, highp vec3 b, highp vec3 c, highp vec3 d, highp vec2 p, highp float sharpness)
{
    highp float param = p.x;
    highp float param_1 = sharpness;
    highp float x = sharpSmooth(param, param_1);
    highp float param_2 = p.y;
    highp float param_3 = sharpness;
    highp float y = sharpSmooth(param_2, param_3);
    return mix(mix(a, b, vec3(x)), mix(c, d, vec3(x)), vec3(y));
}

void main()
{
    highp vec2 pos = fract(loc) - vec2(0.5);
    highp vec2 dir = sign(pos);
    highp float sharpness = params.STATIC_SHARPNESS * 0.5;
    highp vec2 g1 = dir * t1.xy;
    highp vec2 g2 = dir * t1.zw;
    highp vec3 A = texture(Source, vTexCoord).xyz;
    highp vec3 B = texture(Source, vTexCoord + g1).xyz;
    highp vec3 C = texture(Source, vTexCoord + g2).xyz;
    highp vec3 D = texture(Source, (vTexCoord + g1) + g2).xyz;
    highp vec3 A1 = texture(Source, vTexCoord - g2).xyz;
    highp vec3 B1 = texture(Source, (vTexCoord + g1) - g2).xyz;
    highp vec3 A0 = texture(Source, vTexCoord - g1).xyz;
    highp vec3 C0 = texture(Source, (vTexCoord - g1) + g2).xyz;
    highp vec3 B2 = texture(Source, vTexCoord + (g1 * 2.0)).xyz;
    highp vec3 D2 = texture(Source, (vTexCoord + (g1 * 2.0)) + g2).xyz;
    highp vec3 C3 = texture(Source, vTexCoord + (g2 * 2.0)).xyz;
    highp vec3 D3 = texture(Source, (vTexCoord + g1) + (g2 * 2.0)).xyz;
    highp vec3 param = A;
    highp float a = luma(param);
    highp vec3 param_1 = B;
    highp float b = luma(param_1);
    highp vec3 param_2 = C;
    highp float c = luma(param_2);
    highp vec3 param_3 = D;
    highp float d = luma(param_3);
    if (params.USE_DYNAMIC_SHARPNESS == 1.0)
    {
        highp float lmax = max(max(a, b), max(c, d));
        highp float lmin = min(min(a, b), min(c, d));
        highp float contrast = (lmax - lmin) / ((lmax + lmin) + 0.0500000007450580596923828125);
        if (params.USE_SHARPENING_BIAS == 1.0)
        {
            contrast = sqrt(contrast);
        }
        sharpness = mix(params.DYNAMIC_SHARPNESS_MIN * 0.5, params.DYNAMIC_SHARPNESS_MAX * 0.5, contrast);
    }
    highp vec3 param_4 = A1;
    highp float a1 = luma(param_4);
    highp vec3 param_5 = B1;
    highp float b1 = luma(param_5);
    highp vec3 param_6 = A0;
    highp float a0 = luma(param_6);
    highp vec3 param_7 = C0;
    highp float c0 = luma(param_7);
    highp vec3 param_8 = B2;
    highp float b2 = luma(param_8);
    highp vec3 param_9 = D2;
    highp float d2 = luma(param_9);
    highp vec3 param_10 = C3;
    highp float c3 = luma(param_10);
    highp vec3 param_11 = D3;
    highp float d3 = luma(param_11);
    highp float p = abs(pos.x);
    highp float q = abs(pos.y);
    highp float wd1 = ((4.0 * abs(a - d)) + (1.0 * (((abs(b - a1) + abs(b - d2)) + abs(c - a0)) + abs(c - d3)))) + ((-1.0) * (abs(a1 - d2) + abs(a0 - d3)));
    highp float wd2 = ((4.0 * abs(b - c)) + (1.0 * (((abs(a - b1) + abs(a - c0)) + abs(d - b2)) + abs(d - c3)))) + ((-1.0) * (abs(b1 - c0) + abs(b2 - c3)));
    highp float irlv1 = ((abs(a - b) + abs(a - c)) + abs(d - c)) + abs(d - b);
    highp vec3 color;
    if ((((wd1 + (0.100000001490116119384765625 * params.DDT_THRESHOLD)) * params.DDT_THRESHOLD) < wd2) && (irlv1 > 0.0))
    {
        highp vec3 param_12 = B;
        highp vec3 param_13 = D;
        highp vec3 param_14 = C;
        highp vec3 param_15 = A;
        highp vec2 param_16 = vec2(q, 1.0 - p);
        highp float param_17 = sharpness;
        color = triangleInterpolate(param_12, param_13, param_14, param_15, param_16, param_17);
    }
    else
    {
        if ((wd1 > ((wd2 + (0.100000001490116119384765625 * params.DDT_THRESHOLD)) * params.DDT_THRESHOLD)) && (irlv1 > 0.0))
        {
            highp vec3 param_18 = A;
            highp vec3 param_19 = B;
            highp vec3 param_20 = D;
            highp vec3 param_21 = C;
            highp vec2 param_22 = vec2(p, q);
            highp float param_23 = sharpness;
            color = triangleInterpolate(param_18, param_19, param_20, param_21, param_22, param_23);
        }
        else
        {
            highp vec3 param_24 = A;
            highp vec3 param_25 = B;
            highp vec3 param_26 = C;
            highp vec3 param_27 = D;
            highp vec2 param_28 = vec2(p, q);
            highp float param_29 = sharpness;
            color = quadBilinear(param_24, param_25, param_26, param_27, param_28, param_29);
        }
    }
    FragColor = vec4(color, 1.0);
}

