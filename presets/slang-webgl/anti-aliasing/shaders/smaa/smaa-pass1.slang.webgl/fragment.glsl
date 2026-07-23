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
    highp float SMAA_THRESHOLD;
    highp float SMAA_MAX_SEARCH_STEPS;
    highp float SMAA_MAX_SEARCH_STEPS_DIAG;
    highp float SMAA_CORNER_ROUNDING;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D areaTex;
uniform highp sampler2D searchTex;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp vec2 pixcoord;
in highp vec4 offset[3];
highp float THRESHOLD;
highp float MAX_SEARCH_STEPS;
highp float MAX_SEARCH_STEPS_DIAG;
highp float CORNER_ROUNDING;

highp vec2 SMAASearchDiag1(highp sampler2D edgesTex, highp vec2 texcoord, highp vec2 dir, inout highp vec2 e)
{
    highp vec4 coord = vec4(texcoord, -1.0, 1.0);
    highp vec3 t = vec3(vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).xy, 1.0);
    for (;;)
    {
        bool _231 = coord.z < (MAX_SEARCH_STEPS_DIAG - 1.0);
        bool _238;
        if (_231)
        {
            _238 = coord.w > 0.89999997615814208984375;
        }
        else
        {
            _238 = _231;
        }
        if (_238)
        {
            highp vec4 _244 = coord;
            highp vec3 _246 = t * vec3(dir, 1.0) + _244.xyz;
            coord.x = _246.x;
            coord.y = _246.y;
            coord.z = _246.z;
            e = textureLod(edgesTex, coord.xy, 0.0).xy;
            coord.w = dot(e, vec2(0.5));
            continue;
        }
        else
        {
            break;
        }
    }
    return coord.zw;
}

highp vec4 SMAADecodeDiagBilinearAccess(inout highp vec4 e)
{
    highp vec4 _180 = e;
    highp vec4 _182 = e;
    highp vec2 _188 = _180.xz * abs((_182.xz * 5.0) - vec2(3.75));
    e.x = _188.x;
    e.z = _188.y;
    return round(e);
}

void SMAAMovc(bvec2 cond, inout highp vec2 variable, highp vec2 value)
{
    if (cond.x)
    {
        variable.x = value.x;
    }
    if (cond.y)
    {
        variable.y = value.y;
    }
}

highp vec2 SMAAAreaDiag(highp sampler2D areaTex_1, highp vec2 dist, highp vec2 e, highp float offset_1)
{
    highp vec2 texcoord = vec2(20.0) * e + dist;
    texcoord = vec2(0.0062500000931322574615478515625, 0.001785714295692741870880126953125) * texcoord + vec2(0.00312500004656612873077392578125, 0.0008928571478463709354400634765625);
    texcoord.x += 0.5;
    texcoord.y += (0.14285714924335479736328125 * offset_1);
    return textureLod(areaTex_1, texcoord, 0.0).xy;
}

highp vec2 SMAADecodeDiagBilinearAccess(inout highp vec2 e)
{
    e.x *= abs((5.0 * e.x) - 3.75);
    return round(e);
}

highp vec2 SMAASearchDiag2(highp sampler2D edgesTex, highp vec2 texcoord, highp vec2 dir, inout highp vec2 e)
{
    highp vec4 coord = vec4(texcoord, -1.0, 1.0);
    coord.x += (0.25 * vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).x);
    highp vec3 t = vec3(vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).xy, 1.0);
    for (;;)
    {
        bool _312 = coord.z < (MAX_SEARCH_STEPS_DIAG - 1.0);
        bool _318;
        if (_312)
        {
            _318 = coord.w > 0.89999997615814208984375;
        }
        else
        {
            _318 = _312;
        }
        if (_318)
        {
            highp vec4 _324 = coord;
            highp vec3 _326 = t * vec3(dir, 1.0) + _324.xyz;
            coord.x = _326.x;
            coord.y = _326.y;
            coord.z = _326.z;
            e = textureLod(edgesTex, coord.xy, 0.0).xy;
            highp vec2 param = e;
            highp vec2 _340 = SMAADecodeDiagBilinearAccess(param);
            e = _340;
            coord.w = dot(e, vec2(0.5));
            continue;
        }
        else
        {
            break;
        }
    }
    return coord.zw;
}

highp vec2 SMAACalculateDiagWeights(highp sampler2D edgesTex, highp sampler2D areaTex_1, highp vec2 texcoord, highp vec2 e, highp vec4 subsampleIndices)
{
    highp vec2 weights = vec2(0.0);
    highp vec4 d;
    highp vec2 end;
    if (e.x > 0.0)
    {
        highp vec2 param = texcoord;
        highp vec2 param_1 = vec2(-1.0, 1.0);
        highp vec2 param_2;
        highp vec2 _393 = SMAASearchDiag1(edgesTex, param, param_1, param_2);
        end = param_2;
        d.x = _393.x;
        d.z = _393.y;
        d.x += float(end.y > 0.89999997615814208984375);
    }
    else
    {
        d.x = 0.0;
        d.z = 0.0;
    }
    highp vec2 param_3 = texcoord;
    highp vec2 param_4 = vec2(1.0, -1.0);
    highp vec2 param_5;
    highp vec2 _417 = SMAASearchDiag1(edgesTex, param_3, param_4, param_5);
    end = param_5;
    d.y = _417.x;
    d.w = _417.y;
    if ((d.x + d.y) > 2.0)
    {
        highp vec4 coords = vec4((-d.x) + 0.25, d.x, d.y, (-d.y) - 0.25) * vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).xyxy + texcoord.xyxy;
        highp vec2 _467 = textureLodOffset(edgesTex, coords.xy, 0.0, ivec2(-1, 0)).xy;
        highp vec4 c;
        c.x = _467.x;
        c.y = _467.y;
        highp vec2 _478 = textureLodOffset(edgesTex, coords.zw, 0.0, ivec2(1, 0)).xy;
        c.z = _478.x;
        c.w = _478.y;
        highp vec4 param_6 = c;
        highp vec4 _485 = SMAADecodeDiagBilinearAccess(param_6);
        c = vec4(_485.y, _485.x, _485.w, _485.z);
        highp vec2 cc = vec2(2.0) * c.xz + c.yw;
        bvec2 param_7 = notEqual(step(vec2(0.89999997615814208984375), d.zw), vec2(0.0));
        highp vec2 param_8 = cc;
        highp vec2 param_9 = vec2(0.0);
        SMAAMovc(param_7, param_8, param_9);
        cc = param_8;
        highp vec2 param_10 = d.xy;
        highp vec2 param_11 = cc;
        highp float param_12 = subsampleIndices.z;
        weights += SMAAAreaDiag(areaTex_1, param_10, param_11, param_12);
    }
    highp vec2 param_13 = texcoord;
    highp vec2 param_14 = vec2(-1.0);
    highp vec2 param_15;
    highp vec2 _522 = SMAASearchDiag2(edgesTex, param_13, param_14, param_15);
    end = param_15;
    d.x = _522.x;
    d.z = _522.y;
    if (textureLodOffset(edgesTex, texcoord, 0.0, ivec2(1, 0)).x > 0.0)
    {
        highp vec2 param_16 = texcoord;
        highp vec2 param_17 = vec2(1.0);
        highp vec2 param_18;
        highp vec2 _540 = SMAASearchDiag2(edgesTex, param_16, param_17, param_18);
        end = param_18;
        d.y = _540.x;
        d.w = _540.y;
        d.y += float(end.y > 0.89999997615814208984375);
    }
    else
    {
        d.y = 0.0;
        d.w = 0.0;
    }
    if ((d.x + d.y) > 2.0)
    {
        highp vec4 coords_1 = vec4(-d.x, -d.x, d.y, d.y) * vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).xyxy + texcoord.xyxy;
        highp vec4 c_1;
        c_1.x = textureLodOffset(edgesTex, coords_1.xy, 0.0, ivec2(-1, 0)).y;
        c_1.y = textureLodOffset(edgesTex, coords_1.xy, 0.0, ivec2(0, -1)).x;
        highp vec2 _610 = textureLodOffset(edgesTex, coords_1.zw, 0.0, ivec2(1, 0)).yx;
        c_1.z = _610.x;
        c_1.w = _610.y;
        highp vec2 cc_1 = vec2(2.0) * c_1.xz + c_1.yw;
        bvec2 param_19 = notEqual(step(vec2(0.89999997615814208984375), d.zw), vec2(0.0));
        highp vec2 param_20 = cc_1;
        highp vec2 param_21 = vec2(0.0);
        SMAAMovc(param_19, param_20, param_21);
        cc_1 = param_20;
        highp vec2 param_22 = d.xy;
        highp vec2 param_23 = cc_1;
        highp float param_24 = subsampleIndices.w;
        weights += SMAAAreaDiag(areaTex_1, param_22, param_23, param_24).yx;
    }
    return weights;
}

highp float SMAASearchLength(highp sampler2D searchTex_1, highp vec2 e, highp float offset_1)
{
    highp vec2 scale = vec2(33.0, -33.0);
    highp vec2 bias = vec2(66.0, 33.0) * vec2(offset_1, 1.0);
    scale += vec2(-1.0, 1.0);
    bias += vec2(0.5, -0.5);
    scale *= vec2(0.015625, 0.0625);
    bias *= vec2(0.015625, 0.0625);
    return textureLod(searchTex_1, scale * e + bias, 0.0).x;
}

highp float SMAASearchXLeft(highp sampler2D edgesTex, highp sampler2D searchTex_1, inout highp vec2 texcoord, highp float end)
{
    highp vec2 e = vec2(0.0, 1.0);
    for (;;)
    {
        bool _689 = texcoord.x > end;
        bool _696;
        if (_689)
        {
            _696 = e.y > 0.828100025653839111328125;
        }
        else
        {
            _696 = _689;
        }
        bool _702;
        if (_696)
        {
            _702 = e.x == 0.0;
        }
        else
        {
            _702 = _696;
        }
        if (_702)
        {
            e = textureLod(edgesTex, texcoord, 0.0).xy;
            texcoord = vec2(-2.0, -0.0) * vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).xy + texcoord;
            continue;
        }
        else
        {
            break;
        }
    }
    highp vec2 param = e;
    highp float param_1 = 0.0;
    highp float offset_1 = (-2.007874011993408203125) * SMAASearchLength(searchTex_1, param, param_1) + 3.25;
    return vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).x * offset_1 + texcoord.x;
}

highp float SMAASearchXRight(highp sampler2D edgesTex, highp sampler2D searchTex_1, inout highp vec2 texcoord, highp float end)
{
    highp vec2 e = vec2(0.0, 1.0);
    for (;;)
    {
        bool _755 = texcoord.x < end;
        bool _761;
        if (_755)
        {
            _761 = e.y > 0.828100025653839111328125;
        }
        else
        {
            _761 = _755;
        }
        bool _767;
        if (_761)
        {
            _767 = e.x == 0.0;
        }
        else
        {
            _767 = _761;
        }
        if (_767)
        {
            e = textureLod(edgesTex, texcoord, 0.0).xy;
            texcoord = vec2(2.0, 0.0) * vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).xy + texcoord;
            continue;
        }
        else
        {
            break;
        }
    }
    highp vec2 param = e;
    highp float param_1 = 0.5;
    highp float offset_1 = (-2.007874011993408203125) * SMAASearchLength(searchTex_1, param, param_1) + 3.25;
    return (-vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).x) * offset_1 + texcoord.x;
}

highp vec2 SMAAArea(highp sampler2D areaTex_1, highp vec2 dist, highp float e1, highp float e2, highp float offset_1)
{
    highp vec2 texcoord = vec2(16.0) * round(vec2(e1, e2) * 4.0) + dist;
    texcoord = vec2(0.0062500000931322574615478515625, 0.001785714295692741870880126953125) * texcoord + vec2(0.00312500004656612873077392578125, 0.0008928571478463709354400634765625);
    texcoord.y = 0.14285714924335479736328125 * offset_1 + texcoord.y;
    return textureLod(areaTex_1, texcoord, 0.0).xy;
}

void SMAADetectHorizontalCornerPattern(highp sampler2D edgesTex, inout highp vec2 weights, highp vec4 texcoord, highp vec2 d)
{
    highp vec2 leftRight = step(d, d.yx);
    highp vec2 rounding = leftRight * (1.0 - (CORNER_ROUNDING / 100.0));
    rounding /= vec2(leftRight.x + leftRight.y);
    highp vec2 factor = vec2(1.0);
    factor.x -= (rounding.x * textureLodOffset(edgesTex, texcoord.xy, 0.0, ivec2(0, 1)).x);
    factor.x -= (rounding.y * textureLodOffset(edgesTex, texcoord.zw, 0.0, ivec2(1)).x);
    factor.y -= (rounding.x * textureLodOffset(edgesTex, texcoord.xy, 0.0, ivec2(0, -2)).x);
    factor.y -= (rounding.y * textureLodOffset(edgesTex, texcoord.zw, 0.0, ivec2(1, -2)).x);
    weights *= clamp(factor, vec2(0.0), vec2(1.0));
}

highp float SMAASearchYUp(highp sampler2D edgesTex, highp sampler2D searchTex_1, inout highp vec2 texcoord, highp float end)
{
    highp vec2 e = vec2(1.0, 0.0);
    for (;;)
    {
        bool _818 = texcoord.y > end;
        bool _824;
        if (_818)
        {
            _824 = e.x > 0.828100025653839111328125;
        }
        else
        {
            _824 = _818;
        }
        bool _830;
        if (_824)
        {
            _830 = e.y == 0.0;
        }
        else
        {
            _830 = _824;
        }
        if (_830)
        {
            e = textureLod(edgesTex, texcoord, 0.0).xy;
            texcoord = vec2(-0.0, -2.0) * vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).xy + texcoord;
            continue;
        }
        else
        {
            break;
        }
    }
    highp vec2 param = e.yx;
    highp float param_1 = 0.0;
    highp float offset_1 = (-2.007874011993408203125) * SMAASearchLength(searchTex_1, param, param_1) + 3.25;
    return vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).y * offset_1 + texcoord.y;
}

highp float SMAASearchYDown(highp sampler2D edgesTex, highp sampler2D searchTex_1, inout highp vec2 texcoord, highp float end)
{
    highp vec2 e = vec2(1.0, 0.0);
    for (;;)
    {
        bool _880 = texcoord.y < end;
        bool _886;
        if (_880)
        {
            _886 = e.x > 0.828100025653839111328125;
        }
        else
        {
            _886 = _880;
        }
        bool _892;
        if (_886)
        {
            _892 = e.y == 0.0;
        }
        else
        {
            _892 = _886;
        }
        if (_892)
        {
            e = textureLod(edgesTex, texcoord, 0.0).xy;
            texcoord = vec2(0.0, 2.0) * vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).xy + texcoord;
            continue;
        }
        else
        {
            break;
        }
    }
    highp vec2 param = e.yx;
    highp float param_1 = 0.5;
    highp float offset_1 = (-2.007874011993408203125) * SMAASearchLength(searchTex_1, param, param_1) + 3.25;
    return (-vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).y) * offset_1 + texcoord.y;
}

void SMAADetectVerticalCornerPattern(highp sampler2D edgesTex, inout highp vec2 weights, highp vec4 texcoord, highp vec2 d)
{
    highp vec2 leftRight = step(d, d.yx);
    highp vec2 rounding = leftRight * (1.0 - (CORNER_ROUNDING / 100.0));
    rounding /= vec2(leftRight.x + leftRight.y);
    highp vec2 factor = vec2(1.0);
    factor.x -= (rounding.x * textureLodOffset(edgesTex, texcoord.xy, 0.0, ivec2(1, 0)).y);
    factor.x -= (rounding.y * textureLodOffset(edgesTex, texcoord.zw, 0.0, ivec2(1)).y);
    factor.y -= (rounding.x * textureLodOffset(edgesTex, texcoord.xy, 0.0, ivec2(-2, 0)).y);
    factor.y -= (rounding.y * textureLodOffset(edgesTex, texcoord.zw, 0.0, ivec2(-2, 1)).y);
    weights *= clamp(factor, vec2(0.0), vec2(1.0));
}

highp vec4 SMAABlendingWeightCalculationPS(highp vec2 texcoord, highp vec2 pixcoord_1, highp vec4 offset_1[3], highp sampler2D edgesTex, highp sampler2D areaTex_1, highp sampler2D searchTex_1, highp vec4 subsampleIndices)
{
    highp vec4 weights = vec4(0.0);
    highp vec2 e = texture(edgesTex, texcoord).xy;
    if (e.y > 0.0)
    {
        highp vec2 param = texcoord;
        highp vec2 param_1 = e;
        highp vec4 param_2 = subsampleIndices;
        highp vec2 _1132 = SMAACalculateDiagWeights(edgesTex, areaTex_1, param, param_1, param_2);
        weights.x = _1132.x;
        weights.y = _1132.y;
        if (weights.x == (-weights.y))
        {
            highp vec2 param_3 = offset_1[0].xy;
            highp float param_4 = offset_1[2].x;
            highp float _1154 = SMAASearchXLeft(edgesTex, searchTex_1, param_3, param_4);
            highp vec3 coords;
            coords.x = _1154;
            coords.y = offset_1[1].y;
            highp vec2 d;
            d.x = coords.x;
            highp float e1 = textureLod(edgesTex, coords.xy, 0.0).x;
            highp vec2 param_5 = offset_1[0].zw;
            highp float param_6 = offset_1[2].y;
            highp float _1176 = SMAASearchXRight(edgesTex, searchTex_1, param_5, param_6);
            coords.z = _1176;
            d.y = coords.z;
            d = abs(round(vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).zz * d + (-pixcoord_1.xx)));
            highp vec2 sqrt_d = sqrt(d);
            highp float e2 = textureLodOffset(edgesTex, coords.zy, 0.0, ivec2(1, 0)).x;
            highp vec2 param_7 = sqrt_d;
            highp float param_8 = e1;
            highp float param_9 = e2;
            highp float param_10 = subsampleIndices.y;
            highp vec2 _1216 = SMAAArea(areaTex_1, param_7, param_8, param_9, param_10);
            weights.x = _1216.x;
            weights.y = _1216.y;
            coords.y = texcoord.y;
            highp vec2 param_11 = weights.xy;
            highp vec4 param_12 = coords.xyzy;
            highp vec2 param_13 = d;
            SMAADetectHorizontalCornerPattern(edgesTex, param_11, param_12, param_13);
            weights.x = param_11.x;
            weights.y = param_11.y;
        }
        else
        {
            e.x = 0.0;
        }
    }
    if (e.x > 0.0)
    {
        highp vec2 param_14 = offset_1[1].xy;
        highp float param_15 = offset_1[2].z;
        highp float _1253 = SMAASearchYUp(edgesTex, searchTex_1, param_14, param_15);
        highp vec3 coords_1;
        coords_1.y = _1253;
        coords_1.x = offset_1[0].x;
        highp vec2 d_1;
        d_1.x = coords_1.y;
        highp float e1_1 = textureLod(edgesTex, coords_1.xy, 0.0).y;
        highp vec2 param_16 = offset_1[1].zw;
        highp float param_17 = offset_1[2].w;
        highp float _1275 = SMAASearchYDown(edgesTex, searchTex_1, param_16, param_17);
        coords_1.z = _1275;
        d_1.y = coords_1.z;
        d_1 = abs(round(vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).ww * d_1 + (-pixcoord_1.yy)));
        highp vec2 sqrt_d_1 = sqrt(d_1);
        highp float e2_1 = textureLodOffset(edgesTex, coords_1.xz, 0.0, ivec2(0, 1)).y;
        highp vec2 param_18 = sqrt_d_1;
        highp float param_19 = e1_1;
        highp float param_20 = e2_1;
        highp float param_21 = subsampleIndices.x;
        highp vec2 _1315 = SMAAArea(areaTex_1, param_18, param_19, param_20, param_21);
        weights.z = _1315.x;
        weights.w = _1315.y;
        coords_1.x = texcoord.x;
        highp vec2 param_22 = weights.zw;
        highp vec4 param_23 = coords_1.xyxz;
        highp vec2 param_24 = d_1;
        SMAADetectVerticalCornerPattern(edgesTex, param_22, param_23, param_24);
        weights.z = param_22.x;
        weights.w = param_22.y;
    }
    return weights;
}

void main()
{
    THRESHOLD = params.SMAA_THRESHOLD;
    MAX_SEARCH_STEPS = params.SMAA_MAX_SEARCH_STEPS;
    MAX_SEARCH_STEPS_DIAG = params.SMAA_MAX_SEARCH_STEPS_DIAG;
    CORNER_ROUNDING = params.SMAA_CORNER_ROUNDING;
    highp vec4 subsampleIndices = vec4(0.0);
    highp vec2 param = vTexCoord;
    highp vec2 param_1 = pixcoord;
    highp vec4 param_2[3] = offset;
    highp vec4 param_3 = subsampleIndices;
    FragColor = SMAABlendingWeightCalculationPS(param, param_1, param_2, Source, areaTex, searchTex, param_3);
}

