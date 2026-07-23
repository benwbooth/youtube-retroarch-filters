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
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 FragCoord;

highp float reduce(highp vec3 color)
{
    return dot(color, vec3(65536.0, 256.0, 1.0));
}

highp float GET_RESULT(highp float A, highp float B, highp float C, highp float D)
{
    return sign(abs(A - C) + abs(A - D)) - sign(abs(B - C) + abs(B - D));
}

void main()
{
    highp vec2 OGL2Size = params.SourceSize.xy;
    highp vec2 OGL2InvSize = params.SourceSize.zw;
    highp vec2 OGL2Pos = vTexCoord * OGL2Size;
    highp vec2 fp = fract(OGL2Pos);
    highp vec2 dx = vec2(OGL2InvSize.x, 0.0);
    highp vec2 dy = vec2(0.0, OGL2InvSize.y);
    highp vec2 g1 = vec2(OGL2InvSize.x, OGL2InvSize.y);
    highp vec2 g2 = vec2(-OGL2InvSize.x, OGL2InvSize.y);
    highp vec2 pC4 = (floor(OGL2Pos) / OGL2Size) + (OGL2InvSize * 0.5);
    highp vec2 pC8 = pC4 + g1;
    highp vec3 C0 = texture(Source, pC4 - g1).xyz;
    highp vec3 C1 = texture(Source, pC4 - dy).xyz;
    highp vec3 C2 = texture(Source, pC4 - g2).xyz;
    highp vec3 D3 = texture(Source, (pC4 - g2) + dx).xyz;
    highp vec3 C3 = texture(Source, pC4 - dx).xyz;
    highp vec3 C4 = texture(Source, pC4).xyz;
    highp vec3 C5 = texture(Source, pC4 + dx).xyz;
    highp vec3 D4 = texture(Source, pC8 - g2).xyz;
    highp vec3 C6 = texture(Source, pC4 + g2).xyz;
    highp vec3 C7 = texture(Source, pC4 + dy).xyz;
    highp vec3 C8 = texture(Source, pC8).xyz;
    highp vec3 D5 = texture(Source, pC8 + dx).xyz;
    highp vec3 D0 = texture(Source, (pC4 + g2) + dy).xyz;
    highp vec3 D1 = texture(Source, pC8 + g2).xyz;
    highp vec3 D2 = texture(Source, pC8 + dy).xyz;
    highp vec3 D6 = texture(Source, pC8 + g1).xyz;
    highp vec3 param = C0;
    highp float c0 = reduce(param);
    highp vec3 param_1 = C1;
    highp float c1 = reduce(param_1);
    highp vec3 param_2 = C2;
    highp float c2 = reduce(param_2);
    highp vec3 param_3 = C3;
    highp float c3 = reduce(param_3);
    highp vec3 param_4 = C4;
    highp float c4 = reduce(param_4);
    highp vec3 param_5 = C5;
    highp float c5 = reduce(param_5);
    highp vec3 param_6 = C6;
    highp float c6 = reduce(param_6);
    highp vec3 param_7 = C7;
    highp float c7 = reduce(param_7);
    highp vec3 param_8 = C8;
    highp float c8 = reduce(param_8);
    highp vec3 param_9 = D0;
    highp float d0 = reduce(param_9);
    highp vec3 param_10 = D1;
    highp float d1 = reduce(param_10);
    highp vec3 param_11 = D2;
    highp float d2 = reduce(param_11);
    highp vec3 param_12 = D3;
    highp float d3 = reduce(param_12);
    highp vec3 param_13 = D4;
    highp float d4 = reduce(param_13);
    highp vec3 param_14 = D5;
    highp float d5 = reduce(param_14);
    highp vec3 param_15 = D6;
    highp float d6 = reduce(param_15);
    highp vec3 p11;
    highp vec3 p01;
    if ((c7 == c5) && (c4 != c8))
    {
        p01 = C7;
        p11 = C7;
    }
    else
    {
        if ((c4 == c8) && (c7 != c5))
        {
            p01 = C4;
            p11 = C4;
        }
        else
        {
            if ((c4 == c8) && (c7 == c5))
            {
                highp float param_16 = c5;
                highp float param_17 = c4;
                highp float param_18 = c6;
                highp float param_19 = d1;
                highp float r = GET_RESULT(param_16, param_17, param_18, param_19);
                highp float param_20 = c5;
                highp float param_21 = c4;
                highp float param_22 = c3;
                highp float param_23 = c1;
                r += GET_RESULT(param_20, param_21, param_22, param_23);
                highp float param_24 = c5;
                highp float param_25 = c4;
                highp float param_26 = d2;
                highp float param_27 = d5;
                r += GET_RESULT(param_24, param_25, param_26, param_27);
                highp float param_28 = c5;
                highp float param_29 = c4;
                highp float param_30 = c2;
                highp float param_31 = d4;
                r += GET_RESULT(param_28, param_29, param_30, param_31);
                if (r > 0.0)
                {
                    p01 = C5;
                    p11 = C5;
                }
                else
                {
                    if (r < 0.0)
                    {
                        p01 = C4;
                        p11 = C4;
                    }
                    else
                    {
                        highp vec3 _388 = (C4 + C5) * 0.5;
                        p01 = _388;
                        p11 = _388;
                    }
                }
            }
            else
            {
                if ((((c5 == c8) && (c8 == d1)) && (c7 != d2)) && (c8 != d0))
                {
                    p11 = ((C8 * 3.0) + C7) * 0.25;
                }
                else
                {
                    if ((((c4 == c7) && (c7 == d2)) && (d1 != c8)) && (c7 != d6))
                    {
                        p11 = ((C7 * 3.0) + C8) * 0.25;
                    }
                    else
                    {
                        p11 = (C7 + C8) * 0.5;
                    }
                }
                if ((((c5 == c8) && (c5 == c1)) && (c4 != c2)) && (c5 != c0))
                {
                    p01 = ((C5 * 3.0) + C4) * 0.25;
                }
                else
                {
                    if ((((c4 == c7) && (c4 == c2)) && (c1 != c5)) && (c4 != d3))
                    {
                        p01 = ((C4 * 3.0) + C5) * 0.25;
                    }
                    else
                    {
                        p01 = (C4 + C5) * 0.5;
                    }
                }
            }
        }
    }
    highp vec3 p10;
    if ((((c4 == c8) && (c7 != c5)) && (c3 == c4)) && (c4 != d2))
    {
        p10 = (C7 + C4) * 0.5;
    }
    else
    {
        if ((((c4 == c6) && (c5 == c4)) && (c3 != c7)) && (c4 != d0))
        {
            p10 = (C7 + C4) * 0.5;
        }
        else
        {
            p10 = C7;
        }
    }
    highp vec3 p00;
    if ((((c7 == c5) && (c4 != c8)) && (c6 == c7)) && (c7 != c2))
    {
        p00 = (C7 + C4) * 0.5;
    }
    else
    {
        if ((((c3 == c7) && (c8 == c7)) && (c6 != c4)) && (c7 != c0))
        {
            p00 = (C7 + C4) * 0.5;
        }
        else
        {
            p00 = C4;
        }
    }
    highp vec3 color = vec3(0.0);
    if (fp.x < 0.5)
    {
        if (fp.y < 0.5)
        {
            color = p00;
        }
        else
        {
            color = p10;
        }
    }
    else
    {
        if (fp.y < 0.5)
        {
            color = p01;
        }
        else
        {
            color = p11;
        }
    }
    FragColor = vec4(color, 1.0);
}

