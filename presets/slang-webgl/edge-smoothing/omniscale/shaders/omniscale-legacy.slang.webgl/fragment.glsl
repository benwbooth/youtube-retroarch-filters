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

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp float quickDistance(highp vec4 a, highp vec4 b)
{
    return (abs(a.x - b.x) + abs(a.y - b.y)) + abs(a.z - b.z);
}

highp vec4 omniScale(highp sampler2D image, highp vec2 texCoord)
{
    highp vec2 pixel = (texCoord * params.SourceSize.xy) - vec2(0.5);
    highp vec4 q11 = texture(image, vec2(floor(pixel.x) / params.SourceSize.x, (floor(pixel.y) / params.SourceSize.y) + 0.001000000047497451305389404296875));
    highp vec4 q12 = texture(image, vec2(floor(pixel.x) / params.SourceSize.x, (ceil(pixel.y) / params.SourceSize.y) + 0.001000000047497451305389404296875));
    highp vec4 q21 = texture(image, vec2(ceil(pixel.x) / params.SourceSize.x, (floor(pixel.y) / params.SourceSize.y) + 0.001000000047497451305389404296875));
    highp vec4 q22 = texture(image, vec2(ceil(pixel.x) / params.SourceSize.x, (ceil(pixel.y) / params.SourceSize.y) + 0.001000000047497451305389404296875));
    highp vec2 pos = fract(pixel);
    bool hasDownDiagonal = false;
    bool hasUpDiagonal = false;
    if (all(equal(q12, q21)) && any(notEqual(q11, q22)))
    {
        hasUpDiagonal = true;
    }
    else
    {
        if (any(notEqual(q12, q21)) && all(equal(q11, q22)))
        {
            hasDownDiagonal = true;
        }
        else
        {
            if (all(equal(q12, q21)) && all(equal(q11, q22)))
            {
                if (all(equal(q11, q12)))
                {
                    return q11;
                }
                int diagonalBias = 0;
                for (highp float y = -1.0; y < 3.0; y += 1.0)
                {
                    for (highp float x = -1.0; x < 3.0; x += 1.0)
                    {
                        highp vec4 color = texture(image, (pixel + vec2(x, y)) / params.SourceSize.xy);
                        if (all(equal(color, q11)))
                        {
                            diagonalBias++;
                        }
                        if (all(equal(color, q12)))
                        {
                            diagonalBias--;
                        }
                    }
                }
                if (diagonalBias <= 0)
                {
                    hasDownDiagonal = true;
                }
                if (diagonalBias >= 0)
                {
                    hasUpDiagonal = true;
                }
            }
        }
    }
    if (hasUpDiagonal || hasDownDiagonal)
    {
        highp vec4 upDiagonalResult;
        if (hasUpDiagonal)
        {
            highp float diagonalPos = pos.x + pos.y;
            if (diagonalPos < 0.5)
            {
                upDiagonalResult = q11;
            }
            else
            {
                if (diagonalPos > 1.5)
                {
                    upDiagonalResult = q22;
                }
                else
                {
                    upDiagonalResult = q12;
                }
            }
        }
        highp vec4 downDiagonalResult;
        if (hasDownDiagonal)
        {
            highp float diagonalPos_1 = (1.0 - pos.x) + pos.y;
            if (diagonalPos_1 < 0.5)
            {
                downDiagonalResult = q21;
            }
            else
            {
                if (diagonalPos_1 > 1.5)
                {
                    downDiagonalResult = q12;
                }
                else
                {
                    downDiagonalResult = q11;
                }
            }
        }
        if (!hasUpDiagonal)
        {
            return downDiagonalResult;
        }
        if (!hasDownDiagonal)
        {
            return upDiagonalResult;
        }
        return mix(downDiagonalResult, upDiagonalResult, vec4(0.5));
    }
    highp vec4 r1 = mix(q11, q21, vec4(fract(pos.x)));
    highp vec4 r2 = mix(q12, q22, vec4(fract(pos.x)));
    highp vec4 unquantized = mix(r1, r2, vec4(fract(pos.y)));
    highp vec4 param = unquantized;
    highp vec4 param_1 = q11;
    highp float q11d = quickDistance(param, param_1);
    highp vec4 param_2 = unquantized;
    highp vec4 param_3 = q21;
    highp float q21d = quickDistance(param_2, param_3);
    highp vec4 param_4 = unquantized;
    highp vec4 param_5 = q12;
    highp float q12d = quickDistance(param_4, param_5);
    highp vec4 param_6 = unquantized;
    highp vec4 param_7 = q22;
    highp float q22d = quickDistance(param_6, param_7);
    highp float best = min(q11d, min(q21d, min(q12d, q22d)));
    if (q11d == best)
    {
        return q11;
    }
    if (q21d == best)
    {
        return q21;
    }
    if (q12d == best)
    {
        return q12;
    }
    return q22;
}

highp vec4 scale(highp sampler2D tex, highp vec2 coord)
{
    highp vec2 texCoord = coord;
    highp vec2 pixel = vec2(1.0) / params.OutputSize.xy;
    highp vec2 param = texCoord + (pixel * vec2(-0.25));
    highp vec4 q11 = omniScale(tex, param);
    highp vec2 param_1 = texCoord + (pixel * vec2(0.25, -0.25));
    highp vec4 q21 = omniScale(tex, param_1);
    highp vec2 param_2 = texCoord + (pixel * vec2(-0.25, 0.25));
    highp vec4 q12 = omniScale(tex, param_2);
    highp vec2 param_3 = texCoord + (pixel * vec2(0.25));
    highp vec4 q22 = omniScale(tex, param_3);
    return (((q11 + q21) + q12) + q22) / vec4(4.0);
}

void main()
{
    highp vec2 param = vTexCoord;
    FragColor = scale(Source, param);
}

