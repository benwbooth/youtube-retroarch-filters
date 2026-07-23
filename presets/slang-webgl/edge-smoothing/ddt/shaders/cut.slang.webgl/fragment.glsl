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
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 screenCoords;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp float luma(highp vec3 v)
{
    return v.y;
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

highp vec3 triangleInterpolate(highp vec3 t1, highp vec3 t2, highp vec3 t3, highp vec3 t4, highp vec2 c, highp float sharpness)
{
    bool altTriangle = (1.0 - c.x) < c.y;
    bvec3 _148 = bvec3(altTriangle);
    highp vec3 cornerColor = vec3(_148.x ? t3.x : t1.x, _148.y ? t3.y : t1.y, _148.z ? t3.z : t1.z);
    highp vec2 _152;
    if (altTriangle)
    {
        _152 = vec2(1.0 - c.y, 1.0 - c.x);
    }
    else
    {
        _152 = c;
    }
    highp vec2 triangleCoords = _152;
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
    highp float sharpness = params.STATIC_SHARPNESS * 0.5;
    highp vec2 relativeCoords = floor(screenCoords);
    highp vec2 c1 = ((relativeCoords + vec2(0.0)) + vec2(0.5)) / params.SourceSize.xy;
    highp vec2 c2 = ((relativeCoords + vec2(1.0, 0.0)) + vec2(0.5)) / params.SourceSize.xy;
    highp vec2 c3 = ((relativeCoords + vec2(1.0)) + vec2(0.5)) / params.SourceSize.xy;
    highp vec2 c4 = ((relativeCoords + vec2(0.0, 1.0)) + vec2(0.5)) / params.SourceSize.xy;
    highp vec3 t1 = texture(Source, c1).xyz;
    highp vec3 t2 = texture(Source, c2).xyz;
    highp vec3 t3 = texture(Source, c3).xyz;
    highp vec3 t4 = texture(Source, c4).xyz;
    highp vec3 param = t1;
    highp float l1 = luma(param);
    highp vec3 param_1 = t2;
    highp float l2 = luma(param_1);
    highp vec3 param_2 = t3;
    highp float l3 = luma(param_2);
    highp vec3 param_3 = t4;
    highp float l4 = luma(param_3);
    if (params.USE_DYNAMIC_SHARPNESS == 1.0)
    {
        highp float lmax = max(max(l1, l2), max(l3, l4));
        highp float lmin = min(min(l1, l2), min(l3, l4));
        highp float contrast = (lmax - lmin) / ((lmax + lmin) + 0.0500000007450580596923828125);
        if (params.USE_SHARPENING_BIAS == 1.0)
        {
            contrast = sqrt(contrast);
        }
        sharpness = mix(params.DYNAMIC_SHARPNESS_MIN * 0.5, params.DYNAMIC_SHARPNESS_MAX * 0.5, contrast);
    }
    highp vec2 pxCoords = fract(screenCoords);
    highp float diagonal1Strength = abs(l1 - l3);
    highp float diagonal2Strength = abs(l2 - l4);
    bool altTriangulation = diagonal1Strength < diagonal2Strength;
    bvec3 _355 = bvec3(altTriangulation);
    bvec3 _360 = bvec3(altTriangulation);
    bvec3 _365 = bvec3(altTriangulation);
    bvec3 _370 = bvec3(altTriangulation);
    highp vec2 _373;
    if (altTriangulation)
    {
        _373 = vec2(pxCoords.y, 1.0 - pxCoords.x);
    }
    else
    {
        _373 = pxCoords;
    }
    highp vec3 param_4 = vec3(_355.x ? t2.x : t1.x, _355.y ? t2.y : t1.y, _355.z ? t2.z : t1.z);
    highp vec3 param_5 = vec3(_360.x ? t3.x : t2.x, _360.y ? t3.y : t2.y, _360.z ? t3.z : t2.z);
    highp vec3 param_6 = vec3(_365.x ? t4.x : t3.x, _365.y ? t4.y : t3.y, _365.z ? t4.z : t3.z);
    highp vec3 param_7 = vec3(_370.x ? t1.x : t4.x, _370.y ? t1.y : t4.y, _370.z ? t1.z : t4.z);
    highp vec2 param_8 = _373;
    highp float param_9 = sharpness;
    highp vec3 cd = triangleInterpolate(param_4, param_5, param_6, param_7, param_8, param_9);
    highp float minDiagonal = min(diagonal1Strength, diagonal2Strength);
    highp float maxDiagonal = max(diagonal1Strength, diagonal2Strength);
    bool diagonal = ((minDiagonal * 4.0) + 0.0500000007450580596923828125) < maxDiagonal;
    highp vec3 _410;
    if (diagonal)
    {
        _410 = cd;
    }
    else
    {
        highp vec3 param_10 = t1;
        highp vec3 param_11 = t2;
        highp vec3 param_12 = t4;
        highp vec3 param_13 = t3;
        highp vec2 param_14 = pxCoords;
        highp float param_15 = sharpness;
        _410 = quadBilinear(param_10, param_11, param_12, param_13, param_14, param_15);
    }
    highp vec3 final = _410;
    FragColor = vec4(final, 1.0);
}

