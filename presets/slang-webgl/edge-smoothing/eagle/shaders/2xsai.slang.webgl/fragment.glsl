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
    highp vec2 g1 = vec2(OGL2InvSize.x, OGL2InvSize.y);
    highp vec2 g2 = vec2(-OGL2InvSize.x, OGL2InvSize.y);
    bool _98 = fp.x >= 0.5;
    bool _104;
    if (_98)
    {
        _104 = fp.y < 0.5;
    }
    else
    {
        _104 = _98;
    }
    if (_104)
    {
        g2 *= (-1.0);
    }
    highp vec2 pC4 = (floor(OGL2Pos) / OGL2Size) + (OGL2InvSize * 0.5);
    highp vec2 pC8 = pC4 + g1;
    highp vec2 pC0 = pC4 - g1;
    highp vec2 p04 = pC4 - (g1 * 0.5);
    highp vec2 pC3 = p04 + (g2 * 0.5);
    highp vec2 pC1 = pC3 - g2;
    highp vec2 pC5 = pC1 + g1;
    highp vec2 pC7 = pC3 + g1;
    highp vec3 C0 = texture(Source, pC0).xyz;
    highp vec3 C1 = texture(Source, pC1).xyz;
    highp vec3 C2 = texture(Source, pC4 - g2).xyz;
    highp vec3 C3 = texture(Source, pC3).xyz;
    highp vec3 C4 = texture(Source, pC4).xyz;
    highp vec3 C5 = texture(Source, pC5).xyz;
    highp vec3 D4 = texture(Source, pC8 - g2).xyz;
    highp vec3 C6 = texture(Source, pC4 + g2).xyz;
    highp vec3 C7 = texture(Source, pC7).xyz;
    highp vec3 C8 = texture(Source, pC8).xyz;
    highp vec3 D5 = texture(Source, pC5 + g1).xyz;
    highp vec3 D0 = texture(Source, pC7 + g2).xyz;
    highp vec3 D1 = texture(Source, pC8 + g2).xyz;
    highp vec3 D2 = texture(Source, pC7 + g1).xyz;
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
    highp vec3 param_12 = D4;
    highp float d4 = reduce(param_12);
    highp vec3 param_13 = D5;
    highp float d5 = reduce(param_13);
    highp vec3 p10;
    highp vec3 p11;
    if (c4 == c8)
    {
        if (c5 != c7)
        {
            bool _308 = (c4 == c3) && (c7 == d2);
            bool _327;
            if (!_308)
            {
                _327 = (((c4 == c5) && (c4 == c6)) && (c3 != c7)) && (c7 == d0);
            }
            else
            {
                _327 = _308;
            }
            if (_327)
            {
                p10 = C4;
            }
            else
            {
                p10 = (C4 + C7) * 0.5;
            }
            p11 = C4;
        }
        else
        {
            if (c4 == c5)
            {
                p10 = C4;
                p11 = C4;
            }
            else
            {
                highp float param_14 = c4;
                highp float param_15 = c5;
                highp float param_16 = c3;
                highp float param_17 = c1;
                highp float r = GET_RESULT(param_14, param_15, param_16, param_17);
                highp float param_18 = c5;
                highp float param_19 = c4;
                highp float param_20 = d4;
                highp float param_21 = c2;
                r -= GET_RESULT(param_18, param_19, param_20, param_21);
                highp float param_22 = c5;
                highp float param_23 = c4;
                highp float param_24 = c6;
                highp float param_25 = d1;
                r -= GET_RESULT(param_22, param_23, param_24, param_25);
                highp float param_26 = c4;
                highp float param_27 = c5;
                highp float param_28 = d5;
                highp float param_29 = d2;
                r += GET_RESULT(param_26, param_27, param_28, param_29);
                if (r > 0.0)
                {
                    p11 = C4;
                }
                else
                {
                    if (r < 0.0)
                    {
                        p11 = C5;
                    }
                    else
                    {
                        p11 = (((C4 + C5) + C7) + C8) * 0.25;
                    }
                }
                p10 = (C4 + C7) * 0.5;
            }
        }
    }
    else
    {
        if (c5 == c7)
        {
            bool _429 = (c7 == c6) && (c4 == c2);
            bool _448;
            if (!_429)
            {
                _448 = (((c7 == c3) && (c7 == c8)) && (c4 != c6)) && (c4 == c0);
            }
            else
            {
                _448 = _429;
            }
            if (_448)
            {
                p10 = C7;
            }
            else
            {
                p10 = (C4 + C7) * 0.5;
            }
            p11 = C5;
        }
        else
        {
            p11 = (((C4 + C5) + C7) + C8) * 0.25;
            if ((((c4 == c5) && (c4 == c6)) && (c3 != c7)) && (c7 == d0))
            {
                p10 = C4;
            }
            else
            {
                if ((((c7 == c3) && (c7 == c8)) && (c4 != c6)) && (c4 == c0))
                {
                    p10 = C7;
                }
                else
                {
                    p10 = (C4 + C7) * 0.5;
                }
            }
        }
    }
    bool _511 = fp.x >= 0.5;
    bool _517;
    if (_511)
    {
        _517 = fp.y >= 0.5;
    }
    else
    {
        _517 = _511;
    }
    highp vec3 color;
    if (_517)
    {
        color = p11;
    }
    else
    {
        bool _525 = fp.x < 0.5;
        bool _531;
        if (_525)
        {
            _531 = fp.y < 0.5;
        }
        else
        {
            _531 = _525;
        }
        if (_531)
        {
            color = C4;
        }
        else
        {
            color = p10;
        }
    }
    FragColor = vec4(color, 1.0);
}

