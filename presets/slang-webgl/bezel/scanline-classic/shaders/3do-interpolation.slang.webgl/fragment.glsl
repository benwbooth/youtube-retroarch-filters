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
    highp float INTERPOLATION_MODE;
    highp float FAKE_CORNER_WEIGHTS;
    highp float SPECIAL_INTERP_H;
    highp float SPECIAL_INTERP_V;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 nearest_neighbor(highp vec2 tc)
{
    return texture(Source, tc);
}

highp vec4 bilinear_interpolation(highp vec2 tc)
{
    highp vec2 sourceSize = params.SourceSize.xy;
    highp vec2 texelSize = vec2(1.0) / sourceSize;
    highp vec2 f = fract((tc * sourceSize) - vec2(0.5));
    highp vec2 texCoord = (floor((tc * sourceSize) - vec2(0.5)) + vec2(0.5)) / sourceSize;
    highp vec4 p0q0 = texture(Source, texCoord);
    highp vec4 p1q0 = texture(Source, texCoord + vec2(texelSize.x, 0.0));
    highp vec4 p0q1 = texture(Source, texCoord + vec2(0.0, texelSize.y));
    highp vec4 p1q1 = texture(Source, texCoord + vec2(texelSize.x, texelSize.y));
    highp vec4 pq0 = mix(p0q0, p1q0, vec4(f.x));
    highp vec4 pq1 = mix(p0q1, p1q1, vec4(f.x));
    return mix(pq0, pq1, vec4(f.y));
}

void get_pixel_quadrant(highp vec2 f, out int topBottom, out int rightLeft)
{
    topBottom = int(f.y >= 0.5);
    rightLeft = int(f.x < 0.5);
}

highp float get_luminance(highp vec3 color)
{
    return dot(color, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
}

void predict_corner_weights(highp vec2 texCoord, out int topBottom, out int rightLeft)
{
    highp vec2 texelSize = vec2(1.0) / params.SourceSize.xy;
    highp vec3 center = texture(Source, texCoord).xyz;
    highp vec3 left = texture(Source, texCoord + vec2(-texelSize.x, 0.0)).xyz;
    highp vec3 right = texture(Source, texCoord + vec2(texelSize.x, 0.0)).xyz;
    highp vec3 top = texture(Source, texCoord + vec2(0.0, -texelSize.y)).xyz;
    highp vec3 bottom = texture(Source, texCoord + vec2(0.0, texelSize.y)).xyz;
    highp vec3 param = center;
    highp float lumCenter = get_luminance(param);
    highp vec3 param_1 = left;
    highp float lumLeft = get_luminance(param_1);
    highp vec3 param_2 = right;
    highp float lumRight = get_luminance(param_2);
    highp vec3 param_3 = top;
    highp float lumTop = get_luminance(param_3);
    highp vec3 param_4 = bottom;
    highp float lumBottom = get_luminance(param_4);
    highp float horizThreshold = lumCenter + 0.00999999977648258209228515625;
    if ((lumLeft > horizThreshold) && (lumRight <= horizThreshold))
    {
        rightLeft = 1;
    }
    else
    {
        if ((lumRight > horizThreshold) && (lumLeft <= horizThreshold))
        {
            rightLeft = 0;
        }
        else
        {
            rightLeft = int(lumLeft >= lumRight);
        }
    }
    highp float vertThreshold = lumCenter + 0.00999999977648258209228515625;
    if ((lumTop > vertThreshold) && (lumBottom <= vertThreshold))
    {
        topBottom = 0;
    }
    else
    {
        if ((lumBottom > vertThreshold) && (lumTop <= vertThreshold))
        {
            topBottom = 1;
        }
        else
        {
            topBottom = (lumTop >= lumBottom) ? 0 : 1;
        }
    }
}

highp vec4 sample_with_quadrant(highp vec2 texCoord, out int topBottom, out int rightLeft)
{
    highp vec4 color = texture(Source, texCoord);
    if (params.FAKE_CORNER_WEIGHTS > 0.5)
    {
        highp vec2 param = texCoord;
        int param_1;
        int param_2;
        predict_corner_weights(param, param_1, param_2);
        topBottom = param_1;
        rightLeft = param_2;
    }
    else
    {
        int alphaInt = int(color.w * 255.0);
        topBottom = (alphaInt >> 7) & 1;
        rightLeft = (alphaInt >> 6) & 1;
    }
    return color;
}

highp vec2 get_corner_position(highp vec2 pixelCenter, int topBottom, int rightLeft)
{
    highp vec2 texelSize = vec2(1.0) / params.SourceSize.xy;
    highp vec2 cornerOffset;
    if ((topBottom == 0) && (rightLeft == 1))
    {
        cornerOffset = vec2(-0.5) * texelSize;
    }
    else
    {
        if ((topBottom == 0) && (rightLeft == 0))
        {
            cornerOffset = vec2(0.5, -0.5) * texelSize;
        }
        else
        {
            if ((topBottom == 1) && (rightLeft == 1))
            {
                cornerOffset = vec2(-0.5, 0.5) * texelSize;
            }
            else
            {
                cornerOffset = vec2(0.5) * texelSize;
            }
        }
    }
    return pixelCenter + cornerOffset;
}

highp vec4 special_interpolation(highp vec2 tc)
{
    highp vec2 sourceSize = params.SourceSize.xy;
    highp vec2 texelSize = vec2(1.0) / sourceSize;
    highp vec2 f = fract((tc * sourceSize) - vec2(0.5));
    highp vec2 texCoord = (floor((tc * sourceSize) - vec2(0.5)) + vec2(0.5)) / sourceSize;
    highp vec2 param = f;
    int param_1;
    int param_2;
    get_pixel_quadrant(param, param_1, param_2);
    int currentQuadTopBottom = param_1;
    int currentQuadRightLeft = param_2;
    highp vec2 param_3 = texCoord;
    int param_4;
    int param_5;
    highp vec4 _421 = sample_with_quadrant(param_3, param_4, param_5);
    int srcTopBottom = param_4;
    int srcRightLeft = param_5;
    highp vec4 color0 = _421;
    if ((currentQuadTopBottom == srcTopBottom) && (currentQuadRightLeft == srcRightLeft))
    {
        return color0;
    }
    bool doHorizontal = params.SPECIAL_INTERP_H > 0.5;
    bool doVertical = params.SPECIAL_INTERP_V > 0.5;
    if ((!doHorizontal) && (!doVertical))
    {
        return color0;
    }
    highp vec2 offset1;
    highp vec2 offset2;
    highp vec2 offset3;
    if ((currentQuadTopBottom == 0) && (currentQuadRightLeft == 1))
    {
        offset1 = vec2(0.0, -texelSize.y);
        offset2 = vec2(-texelSize.x, 0.0);
        offset3 = vec2(-texelSize.x, -texelSize.y);
    }
    else
    {
        if ((currentQuadTopBottom == 0) && (currentQuadRightLeft == 0))
        {
            offset1 = vec2(0.0, -texelSize.y);
            offset2 = vec2(texelSize.x, 0.0);
            offset3 = vec2(texelSize.x, -texelSize.y);
        }
        else
        {
            if ((currentQuadTopBottom == 1) && (currentQuadRightLeft == 1))
            {
                offset1 = vec2(0.0, texelSize.y);
                offset2 = vec2(-texelSize.x, 0.0);
                offset3 = vec2(-texelSize.x, texelSize.y);
            }
            else
            {
                offset1 = vec2(0.0, texelSize.y);
                offset2 = vec2(texelSize.x, 0.0);
                offset3 = vec2(texelSize.x, texelSize.y);
            }
        }
    }
    int tb1;
    int rl1;
    int tb2;
    int rl2;
    if (doVertical && doHorizontal)
    {
        highp vec2 param_6 = texCoord + offset1;
        int param_7;
        int param_8;
        highp vec4 _546 = sample_with_quadrant(param_6, param_7, param_8);
        tb1 = param_7;
        rl1 = param_8;
        highp vec4 color1 = _546;
        highp vec2 param_9 = texCoord + offset2;
        int param_10;
        int param_11;
        highp vec4 _558 = sample_with_quadrant(param_9, param_10, param_11);
        tb2 = param_10;
        rl2 = param_11;
        highp vec4 color2 = _558;
        highp vec2 param_12 = texCoord + offset3;
        int param_13;
        int param_14;
        highp vec4 _570 = sample_with_quadrant(param_12, param_13, param_14);
        int tb3 = param_13;
        int rl3 = param_14;
        highp vec4 color3 = _570;
        highp vec2 param_15 = texCoord + offset1;
        int param_16 = tb1;
        int param_17 = rl1;
        highp vec2 corner1 = get_corner_position(param_15, param_16, param_17);
        highp vec2 param_18 = texCoord + offset2;
        int param_19 = tb2;
        int param_20 = rl2;
        highp vec2 corner2 = get_corner_position(param_18, param_19, param_20);
        highp vec2 param_21 = texCoord + offset3;
        int param_22 = tb3;
        int param_23 = rl3;
        highp vec2 corner3 = get_corner_position(param_21, param_22, param_23);
        highp float dist1 = distance(tc, corner1);
        highp float dist2 = distance(tc, corner2);
        highp float dist3 = distance(tc, corner3);
        highp float weight1 = 1.0 / (dist1 + 9.9999997473787516355514526367188e-05);
        highp float weight2 = 1.0 / (dist2 + 9.9999997473787516355514526367188e-05);
        highp float weight3 = 1.0 / (dist3 + 9.9999997473787516355514526367188e-05);
        highp float totalWeight = (weight1 + weight2) + weight3;
        weight1 /= totalWeight;
        weight2 /= totalWeight;
        weight3 /= totalWeight;
        highp vec4 blendedColor = ((color1 * weight1) + (color2 * weight2)) + (color3 * weight3);
        return mix(color0, blendedColor, vec4(0.5));
    }
    else
    {
        if (doVertical)
        {
            highp vec2 param_24 = texCoord + offset1;
            int param_25;
            int param_26;
            highp vec4 _671 = sample_with_quadrant(param_24, param_25, param_26);
            tb1 = param_25;
            rl1 = param_26;
            highp vec4 color1_1 = _671;
            highp vec2 param_27 = texCoord + offset1;
            int param_28 = tb1;
            int param_29 = rl1;
            highp vec2 corner1_1 = get_corner_position(param_27, param_28, param_29);
            highp float dist1_1 = distance(tc, corner1_1);
            highp float weight1_1 = 1.0 / (dist1_1 + 9.9999997473787516355514526367188e-05);
            return mix(color0, color1_1, vec4((0.5 * weight1_1) / (1.0 + weight1_1)));
        }
        else
        {
            highp vec2 param_30 = texCoord + offset2;
            int param_31;
            int param_32;
            highp vec4 _710 = sample_with_quadrant(param_30, param_31, param_32);
            tb2 = param_31;
            rl2 = param_32;
            highp vec4 color2_1 = _710;
            highp vec2 param_33 = texCoord + offset2;
            int param_34 = tb2;
            int param_35 = rl2;
            highp vec2 corner2_1 = get_corner_position(param_33, param_34, param_35);
            highp float dist2_1 = distance(tc, corner2_1);
            highp float weight2_1 = 1.0 / (dist2_1 + 9.9999997473787516355514526367188e-05);
            return mix(color0, color2_1, vec4((0.5 * weight2_1) / (1.0 + weight2_1)));
        }
    }
}

void main()
{
    highp vec4 color;
    if (params.INTERPOLATION_MODE < 0.5)
    {
        highp vec2 param = vTexCoord;
        color = nearest_neighbor(param);
    }
    else
    {
        if (params.INTERPOLATION_MODE < 1.5)
        {
            highp vec2 param_1 = vTexCoord;
            color = bilinear_interpolation(param_1);
        }
        else
        {
            if (params.INTERPOLATION_MODE < 2.5)
            {
                highp vec2 param_2 = vTexCoord;
                color = special_interpolation(param_2);
            }
        }
    }
    FragColor = vec4(color.xyz, 1.0);
}

